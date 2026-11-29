//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    // Dragging a name label, a port pin of a block box, and the two moves the whole-card plane
    // allows (a frame by its header, a chip by its body).
    public sealed partial class EditTool
    {
        /// <summary>
        /// While a label, a port, a frame on the plane or a chip on the plane is dragged: the box
        /// it would take if let go now (drawing units), for the window to draw as a faint outline.
        /// </summary>
        /// <param name="box">
        /// Gets the box.
        /// </param>
        /// <returns>
        /// False when no such drag is going on.
        /// </returns>
        public bool DragBox(out PartFrame box)
        {
            box = default;
            double dx = Current.X - Start.X, dy = Current.Y - Start.Y;
            SchematicDrawing d = _session.Drawing;
            switch (Gesture)
            {
                case EditGesture.MoveLabel:
                    if (!d.Labels.TryGetValue(_from, out LabelSpot spot))
                        return false;
                    box = new PartFrame(spot.Box.X + dx, spot.Box.Y + dy, spot.Box.Width, spot.Box.Height);
                    return true;
                case EditGesture.MovePort:
                    // a small square where the port's pin would go
                    box = new PartFrame(Current.X - 4, Current.Y - 4, 8, 8);
                    return true;
                case EditGesture.MoveBlockFrame:
                    if (!d.InstanceFrames.TryGetValue(_from, out PartFrame f))
                        return false;
                    box = new PartFrame(f.X + dx, f.Y + dy, f.Width, f.Height);
                    return true;
                case EditGesture.MovePlaneChip:
                    string whole = SheetSession.WholeOf(_from);
                    if (whole.Length < 5 || !d.Frames.TryGetValue(whole.Substring(5), out PartFrame c))
                        return false;
                    box = new PartFrame(c.X + dx, c.Y + dy, c.Width, c.Height);
                    return true;
                default:
                    return false;
            }
        }

        // a press on the plane: a frame's header band starts a frame move, a chip of a block a
        // chip move; anything else only picks
        private void StartPlaneMove(string hit, double x, double y)
        {
            if (hit.StartsWith("block:", StringComparison.Ordinal))
            {
                string block = hit.Substring(6);
                if (_session.Drawing.InstanceFrames.TryGetValue(block, out PartFrame f) && y >= f.Y && y <= f.Y + CardPlane.HeaderHeight)
                {
                    _from = block;
                    Gesture = EditGesture.MoveBlockFrame;
                    return;
                }
                // inside a chip's frame where nothing of the chip is drawn: the chip still moves
                string prefix = block + "/";
                // a dictionary has no index, so foreach walks it
                foreach (KeyValuePair<string, PartFrame> kv in _session.Drawing.Frames)
                {
                    PartFrame c = kv.Value;
                    if (kv.Key.StartsWith(prefix, StringComparison.Ordinal) && x >= c.X && x <= c.X + c.Width && y >= c.Y && y <= c.Y + c.Height)
                    {
                        _from = "part:" + kv.Key;
                        Gesture = EditGesture.MovePlaneChip;
                        return;
                    }
                }
                return;
            }
            if ((hit.StartsWith("part:", StringComparison.Ordinal) || hit.StartsWith("gate:", StringComparison.Ordinal)) && hit.IndexOf('/') > 0)
            {
                _from = hit;
                Gesture = EditGesture.MovePlaneChip;
            }
        }

        // the pin whose drawn label of a signal holds the point, or empty
        private string LabelAt(string key, double x, double y)
        {
            // a dictionary has no index, so foreach walks it
            foreach (KeyValuePair<string, LabelSpot> kv in _session.Drawing.Labels)
            {
                LabelSpot s = kv.Value;
                if (s.Net == key && x >= s.Box.X && x <= s.Box.X + s.Box.Width && y >= s.Box.Y - 1 && y <= s.Box.Y + s.Box.Height + 1)
                    return kv.Key;
            }
            return "";
        }

        // "U1:BA0" for a press on a port of an instance box (its pin line, name or end), or empty
        private static string PortOf(string hit)
        {
            if (hit.StartsWith("port:", StringComparison.Ordinal))
                return hit.Substring(5);
            if (hit.StartsWith("pin:", StringComparison.Ordinal) && hit.IndexOf(':', 4) >= 0 && hit.EndsWith(".0", StringComparison.Ordinal))
                return hit.Substring(4, hit.Length - 6);
            return "";
        }

        // the label of pin _from let go at (x, y): its start moves by as much as the pointer did
        private void DropLabel(double x, double y)
        {
            if (!_session.Drawing.Labels.TryGetValue(_from, out LabelSpot spot))
                return;
            string pin = _from;
            double sx = spot.Start.X + (x - Start.X), sy = spot.Start.Y + (y - Start.Y);
            Try(() =>
            {
                _session.Editor.SetLabelPlace(pin, SheetLayout.XToMm(_session.Drawing, sx), SheetLayout.ToMm(sy));
                Message = "Moved the label of " + pin + ".";
                List<string> notes = _session.Drawing.LabelNotes;
                for (int i = 0; i < notes.Count; i++)
                {
                    if (notes[i].StartsWith(pin + ":", StringComparison.Ordinal))
                        Message = "The label of " + pin + " cannot go there (" + notes[i].Substring(pin.Length + 2) + ").";
                }
            });
        }

        // the port _from ("U1:BA0") let go at (x, y): the edge of its box nearest the point, and
        // its place among the other ports on that edge
        private void DropPort(double x, double y)
        {
            int colon = _from.IndexOf(':');
            string instance = _from.Substring(0, colon), port = _from.Substring(colon + 1);
            BlockInstance? inst = Hierarchy.FindInstance(_session.Netlist.Instances, instance);
            BlockDefinition? b = inst == null ? null : Hierarchy.FindBlock(_session.Editor.Root, inst.Block);
            if (b == null || !_session.Drawing.InstanceFrames.TryGetValue(instance, out PartFrame f))
                return;
            PortSide side = NearestEdge(f, x, y);
            bool level = side == PortSide.Top || side == PortSide.Bottom;
            // the other ports on that edge drawn before the point
            int index = 0;
            for (int i = 0; i < b.Ports.Count; i++)
            {
                BlockPort p = b.Ports[i];
                if (p.Name == port || SheetLayout.SideOf(p) != side || !_session.Drawing.PortEdges.TryGetValue(instance + ":" + p.Name, out DrawPoint at))
                    continue;
                if (level ? at.X < x : at.Y < y)
                    index++;
            }
            string blockName = b.Name;
            Try(() =>
            {
                _session.Editor.PlacePort(blockName, port, side, index);
                Message = "Port " + port + " is now on the " + side.ToString().ToLowerInvariant() + " edge, place " + (index + 1) + ".";
            });
        }

        // the edge of a box nearest a point
        private static PortSide NearestEdge(PartFrame f, double x, double y)
        {
            double left = Math.Abs(x - f.X), right = Math.Abs(x - (f.X + f.Width));
            double top = Math.Abs(y - f.Y), bottom = Math.Abs(y - (f.Y + f.Height));
            double best = Math.Min(Math.Min(left, right), Math.Min(top, bottom));
            if (best == left)
                return PortSide.Left;
            if (best == right)
                return PortSide.Right;
            return best == top ? PortSide.Top : PortSide.Bottom;
        }
    }
}
