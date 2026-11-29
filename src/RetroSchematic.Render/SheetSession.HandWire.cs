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
    /// A wire branch drawn by hand with the mouse (PLAN section 1b): from a pin to another pin of
    /// the same signal, or to a wire of that signal, with square corners. It becomes part of the
    /// signal's fixed path.
    /// </summary>
    public sealed partial class SheetSession
    {
        /// <summary>
        /// Puts a branch drawn by hand into a signal's fixed wire path, in one undo step. The
        /// branch starts at a pin of the signal and ends at another of its pins or on its wire.
        /// The rest of the wire laid now is kept where it still hangs together with the new
        /// branch; the branch the start pin had before is dropped, and any pin that hung only on
        /// it is named in the path's join list, so the layout routes it onto the wire. A result
        /// the layout would not keep (the same check as <see cref="MoveWirePiece"/>) is taken
        /// back and nothing changes.
        /// </summary>
        /// <param name="net">
        /// The signal's key, as in <see cref="SchematicDrawing.WireBranches"/>.
        /// </param>
        /// <param name="branch">
        /// The bend points of the new branch in whole mm, first point at the start pin; every
        /// piece level or upright.
        /// </param>
        /// <exception cref="SheetEditException">
        /// No such signal, the branch does not start at one of its pins, does not end at another
        /// pin or on its wire, or the layout refuses the path (the message says why).
        /// </exception>
        public void DrawWireBranch(string net, List<Point> branch)
        {
            Net? n = null;
            for (int i = 0; i < Netlist.Nets.Count && n == null; i++)
            {
                if (SheetLayout.NetKey(Netlist.Nets[i]) == net)
                    n = Netlist.Nets[i];
            }
            if (n == null)
                throw new SheetEditException($"There is no signal {net}.");
            if (branch.Count < 2)
                throw new SheetEditException("A wire needs two points or more.");
            // every pin end of the signal on this level (its port ends too), on the mm grid
            List<string> pins = PinsOnLevel(n);
            Dictionary<long, string> pinAt = new();
            for (int i = 0; i < pins.Count; i++)
            {
                if (Drawing.Pins.TryGetValue(pins[i], out DrawPoint p))
                    pinAt[Cell(SheetLayout.XToMm(Drawing, p.X), SheetLayout.ToMm(p.Y))] = pins[i];
            }
            long startCell = Cell(branch[0].X, branch[0].Y), endCell = Cell(branch[^1].X, branch[^1].Y);
            if (!pinAt.TryGetValue(startCell, out string? startPin))
                throw new SheetEditException($"The wire does not start at a pin of {net}.");
            pinAt.TryGetValue(endCell, out string? endPin);
            if (endPin == startPin)
                throw new SheetEditException("The wire ends where it starts.");

            // the wire laid now, in mm
            List<List<Point>> old = new();
            if (Drawing.WireBranches.TryGetValue(net, out List<List<DrawPoint>>? laid))
            {
                for (int b = 0; b < laid.Count; b++)
                {
                    List<Point> pts = new();
                    for (int i = 0; i < laid[b].Count; i++)
                        pts.Add(new Point { X = SheetLayout.XToMm(Drawing, laid[b][i].X), Y = SheetLayout.ToMm(laid[b][i].Y) });
                    old.Add(pts);
                }
            }
            // the old branches that do not belong to the start pin: the first branch joins two
            // pins and belongs to both of its ends, a later one belongs to the pin it starts from
            List<List<Point>> others = new();
            List<HashSet<long>> otherCells = new();
            List<string?> otherOwn = new();
            List<long> otherFar = new();
            HashSet<string> wired = new(StringComparer.Ordinal);
            for (int b = 0; b < old.Count; b++)
            {
                long first = Cell(old[b][0].X, old[b][0].Y), last = Cell(old[b][^1].X, old[b][^1].Y);
                pinAt.TryGetValue(first, out string? firstPin);
                pinAt.TryGetValue(last, out string? lastPin);
                string? own = firstPin != null && !wired.Contains(firstPin) ? firstPin : lastPin != null && !wired.Contains(lastPin) ? lastPin : null;
                if (own != null)
                    wired.Add(own);
                long far = own == firstPin ? last : first;
                if (b == 0 && lastPin != null)
                    wired.Add(lastPin);
                bool startsHere = own == startPin || (b == 0 && (firstPin == startPin || lastPin == startPin));
                if (startsHere || own == null)
                    continue;
                // the first old branch joins two pins: both its ends are its own
                if (b == 0)
                {
                    if (firstPin == null || lastPin == null)
                        continue;
                    others.Add(old[b]);
                    otherCells.Add(CellsOf(old[b]));
                    otherOwn.Add(null);
                    otherFar.Add(0);
                    continue;
                }
                others.Add(old[b]);
                otherCells.Add(CellsOf(old[b]));
                otherOwn.Add(own);
                otherFar.Add(far);
            }

            // build the new path in the order the router lays it: first a branch joining two
            // pins, then each branch from a pin not yet wired to the wire laid before it
            List<List<Point>> result = new();
            HashSet<long> tree = new();
            HashSet<string> reached = new(StringComparer.Ordinal);
            bool handPlaced = false;
            if (endPin != null)
            {
                result.Add(branch);
                AddAll(tree, CellsOf(branch));
                reached.Add(startPin);
                reached.Add(endPin);
                handPlaced = true;
            }
            else
            {
                for (int k = 0; k < others.Count && result.Count == 0; k++)
                {
                    if (otherOwn[k] != null)
                        continue;
                    result.Add(others[k]);
                    AddAll(tree, otherCells[k]);
                    reached.Add(pinAt[Cell(others[k][0].X, others[k][0].Y)]);
                    reached.Add(pinAt[Cell(others[k][^1].X, others[k][^1].Y)]);
                    otherOwn[k] = "";
                }
            }
            bool grew = true;
            while (grew)
            {
                grew = false;
                if (!handPlaced && tree.Contains(endCell))
                {
                    result.Add(branch);
                    AddAll(tree, CellsOf(branch));
                    reached.Add(startPin);
                    handPlaced = true;
                    grew = true;
                }
                for (int k = 0; k < others.Count; k++)
                {
                    string? own = otherOwn[k];
                    if (own == null)
                    {
                        // the old first branch, between two pins: it can hang on the new wire
                        // from the end that is already on it, its other pin being new
                        long a = Cell(others[k][0].X, others[k][0].Y), z = Cell(others[k][^1].X, others[k][^1].Y);
                        string pa = pinAt[a], pz = pinAt[z];
                        if (reached.Contains(pa) == reached.Contains(pz))
                            continue;
                        if (!tree.Contains(reached.Contains(pa) ? a : z))
                            continue;
                        own = reached.Contains(pa) ? pz : pa;
                    }
                    else if (own.Length == 0 || reached.Contains(own) || !tree.Contains(otherFar[k]))
                        continue;
                    result.Add(others[k]);
                    AddAll(tree, otherCells[k]);
                    reached.Add(own);
                    otherOwn[k] = "";
                    grew = true;
                }
            }
            if (!handPlaced)
                throw new SheetEditException($"The wire does not end at a pin of {net} or on its wire.");
            List<string> join = new();
            for (int i = 0; i < pins.Count; i++)
            {
                if (!reached.Contains(pins[i]))
                    join.Add(pins[i]);
            }
            Editor.SetWirePath(n.Name, result, n.Active == ActiveLevel.None ? null : n.Active, join);
            // the drawing is laid out again on the change: a path it did not keep is taken back
            if (!Drawing.KeptWires.Contains(net))
            {
                string why = "";
                for (int i = 0; i < Drawing.RerouteReasons.Count; i++)
                {
                    if (Drawing.RerouteReasons[i].StartsWith(net + ": ", StringComparison.Ordinal))
                        why = Drawing.RerouteReasons[i].Substring(net.Length + 2);
                }
                Editor.TakeBack();
                throw new SheetEditException("That wire cannot go there" + (why.Length > 0 ? ": " + why : "") + ". Nothing was changed.");
            }
        }

        // the pins of signal n on the level shown: its own pins and the port ends of the
        // instances that carry it (SheetLayout.PortEnd)
        private List<string> PinsOnLevel(Net n)
        {
            List<string> pins = new();
            for (int i = 0; i < n.Pins.Count; i++)
                pins.Add(n.Pins[i].At);
            ActiveLevel? active = n.Active == ActiveLevel.None ? null : n.Active;
            List<BlockInstance>? instances = Netlist.Instances;
            for (int i = 0; instances != null && i < instances.Count; i++)
            {
                List<PortConnection>? conns = instances[i].Connections;
                for (int c = 0; conns != null && c < conns.Count; c++)
                {
                    for (int k = 0; k < conns[c].Nets.Count; k++)
                    {
                        if (conns[c].Nets[k].Net == n.Name && (conns[c].Nets[k].Active == null || conns[c].Nets[k].Active == active))
                            pins.Add(SheetLayout.PortEnd(instances[i].Name, conns[c].Port));
                    }
                }
            }
            return pins;
        }

        // one grid cell, from a point in mm
        private static long Cell(double x, double y)
            => ((long)Math.Round(x, MidpointRounding.AwayFromZero) << 32) ^ (uint)(int)Math.Round(y, MidpointRounding.AwayFromZero);

        // every grid cell on a branch (a slanted piece adds only its two ends)
        private static HashSet<long> CellsOf(List<Point> branch)
        {
            HashSet<long> cells = new();
            for (int j = 1; j < branch.Count; j++)
            {
                int x1 = (int)Math.Round(branch[j - 1].X, MidpointRounding.AwayFromZero), y1 = (int)Math.Round(branch[j - 1].Y, MidpointRounding.AwayFromZero);
                int x2 = (int)Math.Round(branch[j].X, MidpointRounding.AwayFromZero), y2 = (int)Math.Round(branch[j].Y, MidpointRounding.AwayFromZero);
                if (x1 != x2 && y1 != y2)
                {
                    cells.Add(Cell(x1, y1));
                    cells.Add(Cell(x2, y2));
                    continue;
                }
                int steps = Math.Max(Math.Abs(x2 - x1), Math.Abs(y2 - y1));
                int dx = Math.Sign(x2 - x1), dy = Math.Sign(y2 - y1);
                for (int s = 0; s <= steps; s++)
                    cells.Add(Cell(x1 + (s * dx), y1 + (s * dy)));
            }
            return cells;
        }

        private static void AddAll(HashSet<long> to, HashSet<long> from)
        {
            // a set has no index, so foreach walks it
            foreach (long c in from)
                to.Add(c);
        }
    }
}
