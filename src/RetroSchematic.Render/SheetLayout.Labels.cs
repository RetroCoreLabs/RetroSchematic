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
    /// <summary>
    /// Name labels placed by hand (<c>layout.labels</c>, docs/FORMAT.md). A stored place is used
    /// when it is free: the label and the line that joins it to its pin cross no chip, block box
    /// or connector box, no text, no other pin end and no other label's room, and the label lies
    /// outwards from its pin. Otherwise the label is drawn at its pin as usual and the reason
    /// goes into <see cref="SchematicDrawing.LabelNotes"/>. The room of a used place is kept free
    /// of other signals' wires, like the room of every label.
    /// </summary>
    public static partial class SheetLayout
    {
        // the stored label places that are free, by pin: where each label starts (drawing units)
        private static Dictionary<string, DrawPoint> PlaceLabels(SchematicDrawing d, Netlist netlist, Dictionary<string, PinPlan> pinPlans)
        {
            Dictionary<string, DrawPoint> placed = new(StringComparer.Ordinal);
            List<LabelPlace>? stored = netlist.Layout?.Labels;
            if (stored == null || stored.Count == 0)
                return placed;
            for (int i = 0; i < stored.Count; i++)
            {
                LabelPlace l = stored[i];
                if (!pinPlans.TryGetValue(l.Pin, out PinPlan? p))
                {
                    d.LabelNotes.Add(l.Pin + ": the pin is not drawn here, so its label place is not used");
                    continue;
                }
                if (p.Net == null || p.Net.Name != l.Net || (l.Active != null && l.Active != p.Net.Active))
                {
                    d.LabelNotes.Add(l.Pin + ": the pin is not on signal " + l.Net + " any more, so its label place is not used");
                    continue;
                }
                double ax = FromMm(l.X) + d.ShiftX, ay = FromMm(l.Y);
                if (ax == p.X && ay == p.Y)
                    continue;
                string? why = LabelRefusal(d, pinPlans, placed, p, ax, ay);
                if (why != null)
                {
                    d.LabelNotes.Add(l.Pin + ": " + why + "; the label is drawn at its pin");
                    continue;
                }
                placed[l.Pin] = new DrawPoint(ax, ay);
            }
            return placed;
        }

        // why a label of pin p cannot start at (ax, ay), or null when it can
        private static string? LabelRefusal(SchematicDrawing d, Dictionary<string, PinPlan> pinPlans, Dictionary<string, DrawPoint> placed, PinPlan p, double ax, double ay)
        {
            if (p.Side * (ax - p.X) < 0)
                return "the place is on the chip's side of the pin end";
            LabelBoxAt(d, p.Net!, p.Side, ax, ay, out double l, out double t, out double r, out double b);
            // the joining line: level from the pin end, then upright to the label
            double lx1 = Math.Min(p.X, ax), lx2 = Math.Max(p.X, ax);
            double uy1 = Math.Min(p.Y, ay), uy2 = Math.Max(p.Y, ay);
            if (l < 0 || t < 0 || r > d.Width || b > d.Height)
                return "the place is off the sheet";
            // a dictionary has no index, so foreach walks it
            foreach (KeyValuePair<string, PartFrame> kv in d.Frames)
            {
                if (Hits(kv.Value, l, t, r, b, lx1, p.Y, lx2, ax, uy1, uy2))
                    return "the place lies on chip " + kv.Key;
            }
            // a dictionary has no index, so foreach walks it
            foreach (KeyValuePair<string, PartFrame> kv in d.InstanceFrames)
            {
                if (Hits(kv.Value, l, t, r, b, lx1, p.Y, lx2, ax, uy1, uy2))
                    return "the place lies on block box " + kv.Key;
            }
            // a dictionary has no index, so foreach walks it
            foreach (KeyValuePair<string, PartFrame> kv in d.ConnectorFrames)
            {
                if (Hits(kv.Value, l, t, r, b, lx1, p.Y, lx2, ax, uy1, uy2))
                    return "the place lies on connector " + kv.Key;
            }
            for (int i = 0; i < d.Items.Count; i++)
            {
                DrawItem it = d.Items[i];
                if (it.Kind != DrawKind.Text)
                    continue;
                SchematicDrawing.Bounds(it, out double tl, out double tt, out double tr, out double tb);
                PartFrame box = new(tl, tt, tr - tl, tb - tt);
                if (Hits(box, l, t, r, b, lx1, p.Y, lx2, ax, uy1, uy2))
                    return "the place lies on the text \"" + it.Text + "\"";
            }
            // the other pins: their ends, and the rooms of their labels
            // a dictionary has no index, so foreach walks it
            foreach (KeyValuePair<string, PinPlan> kv in pinPlans)
            {
                PinPlan o = kv.Value;
                if (o == p)
                    continue;
                PartFrame end = new(o.X - 2, o.Y - 2, 4, 4);
                if (Hits(end, l, t, r, b, lx1, p.Y, lx2, ax, uy1, uy2))
                    return "the place lies on pin " + o.At;
                if (o.Net == null)
                    continue;
                double ox = o.X, oy = o.Y;
                if (placed.TryGetValue(o.At, out DrawPoint at))
                {
                    ox = at.X;
                    oy = at.Y;
                }
                LabelBoxAt(d, o.Net, o.Side, ox, oy, out double ol, out double ot, out double or, out double ob);
                PartFrame room = new(ol, ot, or - ol, ob - ot);
                if (Hits(room, l, t, r, b, lx1, p.Y, lx2, ax, uy1, uy2))
                    return "the place lies on the label of pin " + o.At;
            }
            return null;
        }

        // true when a box overlaps the label box (l, t, r, b), the level line from lx1 to lx2 at
        // y, or the upright line at x from uy1 to uy2
        private static bool Hits(PartFrame f, double l, double t, double r, double b, double lx1, double y, double lx2, double x, double uy1, double uy2)
        {
            double fr = f.X + f.Width, fb = f.Y + f.Height;
            if (l < fr && f.X < r && t < fb && f.Y < b)
                return true;
            if (lx2 > lx1 && lx1 < fr && f.X < lx2 && y > f.Y && y < fb)
                return true;
            return uy2 > uy1 && uy1 < fb && f.Y < uy2 && x > f.X && x < fr;
        }

        // keeps the room of each label placed by hand, and its joining line, free of other wires
        private static void ReservePlacedLabel(WireRouter router, SchematicDrawing d, PinPlan p, DrawPoint at, int net)
        {
            LabelBoxAt(d, p.Net!, p.Side, at.X, at.Y, out double l, out double t, out double r, out double b);
            router.Reserve(Math.Min(l, at.X) - 4, t - 2, Math.Max(r, at.X) + 4, b + 2, net);
            router.Reserve(Math.Min(p.X, at.X) - 1, p.Y - 1, Math.Max(p.X, at.X) + 1, p.Y + 1, net);
            router.Reserve(at.X - 1, Math.Min(p.Y, at.Y) - 1, at.X + 1, Math.Max(p.Y, at.Y) + 1, net);
        }

        /// <summary>
        /// The room a label takes when it starts at a point: from there outwards, the diamond,
        /// the name and, on a page, the off-page marker after it (<see cref="SchematicDrawing.MarkerRooms"/>).
        /// </summary>
        private static void LabelBoxAt(SchematicDrawing d, Net net, double side, double x, double y, out double left, out double top, out double right, out double bottom)
        {
            double w = LabelWidth(net, d.NameStyle) + (d.MarkerRooms.TryGetValue(net, out double marker) ? marker : 0);
            left = side < 0 ? x - w : x;
            right = side < 0 ? x : x + w;
            top = y - SignalFont + 3;
            bottom = y + 3 + (0.3 * SignalFont);
        }
    }
}
