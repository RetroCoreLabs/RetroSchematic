//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;

namespace RetroSchematic.Render
{
    /// <summary>
    /// Drawing a wire path by hand with the mouse (PLAN section 1b): the clicks go to
    /// <see cref="SheetSession.DrawWireBranch"/>, which keeps the result as the signal's fixed
    /// path, or refuses it with the reason.
    /// </summary>
    public sealed partial class EditTool
    {
        private readonly List<DrawPoint> _handPoints = new();

        /// <summary>
        /// The signal a wire is being drawn for by hand (its key), or null before the first
        /// click on a pin and when no wire is being drawn.
        /// </summary>
        public string? HandWireFor { get; private set; }

        /// <summary>
        /// The points clicked so far for the wire drawn by hand (drawing units, on the grid),
        /// the start pin first.
        /// </summary>
        public IReadOnlyList<DrawPoint> HandWirePoints => _handPoints;

        /// <summary>
        /// Starts drawing a wire by hand: the next click must be on a pin with a signal, each
        /// later click adds a bend point (a corner is put in where the click is not level or
        /// upright from the point before), and a click on another pin of the same signal, or on
        /// its wire, finishes it. Escape (<see cref="Cancel"/>) drops it.
        /// </summary>
        public void StartHandWire()
        {
            Message = "";
            if (_session.Editor.ReadOnly || _session.WholeCard)
            {
                Message = "The sheet is open read-only; switch to edit mode first.";
                return;
            }
            StopHandWire();
            Gesture = EditGesture.HandWire;
            Message = "Click the pin the wire starts at, then each corner, then a pin or the wire of the same signal; Esc to stop.";
        }

        // drops the wire being drawn by hand
        private void StopHandWire()
        {
            HandWireFor = null;
            _handPoints.Clear();
            if (Gesture == EditGesture.HandWire)
                Gesture = EditGesture.None;
        }

        private void AddHandWirePoint(double x, double y)
        {
            double step = WireRouter.Step;
            string hit = _session.Drawing.HitTest(x, y);
            if (HandWireFor == null)
            {
                string pin = hit.StartsWith("pin:", StringComparison.Ordinal) ? hit.Substring(4) : "";
                string net = pin.Length == 0 ? "" : SignalAt(pin);
                if (net.Length == 0 || !_session.Drawing.Pins.TryGetValue(pin, out DrawPoint p))
                {
                    Message = "Click a pin that is on a signal to start the wire.";
                    return;
                }
                HandWireFor = net;
                _handPoints.Add(new DrawPoint(Math.Round(p.X / step) * step, Math.Round(p.Y / step) * step));
                Current = _handPoints[0];
                Message = "Drawing a wire for " + net + ": click each corner, then a pin or the wire of " + net + ".";
                return;
            }
            DrawPoint last = _handPoints[^1];
            // the end: another pin of the same signal, or its wire
            if (hit.StartsWith("pin:", StringComparison.Ordinal) && SignalAt(hit.Substring(4)) == HandWireFor
                && _session.Drawing.Pins.TryGetValue(hit.Substring(4), out DrawPoint end))
            {
                Square(last, new DrawPoint(Math.Round(end.X / step) * step, Math.Round(end.Y / step) * step));
                FinishHandWire();
                return;
            }
            if (hit == "net:" + HandWireFor
                && _session.Drawing.WireBranches.TryGetValue(HandWireFor, out List<List<DrawPoint>>? wire)
                && WireStretch.FindPiece(wire, x, y, WireReach, out int b, out int k)
                && !OfStartPin(wire, b))
            {
                // onto the piece clicked: level piece -> its height, upright piece -> its x
                DrawPoint a = wire[b][k], z = wire[b][k + 1];
                double gx = Math.Round(x / step) * step, gy = Math.Round(y / step) * step;
                DrawPoint on = a.Y == z.Y ? new DrawPoint(gx, a.Y) : new DrawPoint(a.X, gy);
                Square(last, on);
                FinishHandWire();
                return;
            }
            // a bend point, level or upright from the last point (the larger of the two moves)
            double px = Math.Round(x / step) * step, py = Math.Round(y / step) * step;
            if (Math.Abs(px - last.X) >= Math.Abs(py - last.Y))
                py = last.Y;
            else
                px = last.X;
            if (px == last.X && py == last.Y)
                return;
            _handPoints.Add(new DrawPoint(px, py));
            Current = _handPoints[^1];
        }

        // true when branch b of the laid wire belongs to the pin the hand wire starts at (that
        // branch is replaced by the new one, so the new one cannot end on it): a branch starts at
        // its own pin, and the first branch belongs to both of its ends
        private bool OfStartPin(List<List<DrawPoint>> wire, int b)
        {
            double half = WireRouter.Step / 2;
            DrawPoint s0 = _handPoints[0], first = wire[b][0], last = wire[b][^1];
            bool atFirst = Math.Abs(first.X - s0.X) <= half && Math.Abs(first.Y - s0.Y) <= half;
            bool atLast = Math.Abs(last.X - s0.X) <= half && Math.Abs(last.Y - s0.Y) <= half;
            return atFirst || (b == 0 && atLast);
        }

        // adds the point, with a corner first when it is not level or upright from the last one
        private void Square(DrawPoint last, DrawPoint to)
        {
            if (last.X != to.X && last.Y != to.Y)
                _handPoints.Add(new DrawPoint(to.X, last.Y));
            if (to.X != _handPoints[^1].X || to.Y != _handPoints[^1].Y)
                _handPoints.Add(to);
        }

        private void FinishHandWire()
        {
            string net = HandWireFor!;
            List<RetroSchematic.Model.Point> mm = new();
            for (int i = 0; i < _handPoints.Count; i++)
                mm.Add(new RetroSchematic.Model.Point { X = SheetLayout.XToMm(_session.Drawing, _handPoints[i].X), Y = SheetLayout.ToMm(_handPoints[i].Y) });
            StopHandWire();
            Try(() =>
            {
                _session.DrawWireBranch(net, mm);
                _session.Select("net:" + net);
                Message = "Wire of " + net + " drawn and fixed.";
            });
        }

        // the key of the signal on a chip or connector pin of this level, or empty (an
        // instance's port end is not in the level's own signal list, so a hand wire cannot
        // start or end on one)
        private string SignalAt(string pin)
        {
            for (int i = 0; i < _session.Netlist.Nets.Count; i++)
            {
                RetroSchematic.Model.Net n = _session.Netlist.Nets[i];
                for (int j = 0; j < n.Pins.Count; j++)
                {
                    if (n.Pins[j].At == pin)
                        return SheetLayout.NetKey(n);
                }
            }
            return "";
        }
    }
}
