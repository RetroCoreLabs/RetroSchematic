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
    /// What Make block does with the fixed wire path of a signal that crosses the new block's
    /// edge: the path joined pins that are now on two levels, so it is split at the edge. The
    /// branches that join only pins inside the block, and form a whole tree among them, go into
    /// the block. The branches that join only pins outside the block stay on the level above,
    /// with the pins they no longer reach (the new instance's port end, and any outside pin
    /// that hung on a dropped branch) named in <see cref="WirePath.Join"/>: when that level is
    /// drawn, the layout routes only those pins onto the kept part (BUGS.md B33, fixed).
    /// </summary>
    public sealed partial class SheetEditor
    {
        /// <summary>
        /// What the last Make block did with fixed wire paths that crossed the new edge, one
        /// line per signal: which part was kept inside the block and which part was dropped,
        /// and why. Empty when no fixed path crossed the edge.
        /// </summary>
        public List<string> MakeBlockWireNotes { get; } = new();

        // the inside parts kept by the Make block running now: each path, and where its pins
        // were on the level the block was made from (pin, mm)
        private readonly List<WirePath> _splitPaths = new();
        private readonly List<Dictionary<string, Point>> _splitPins = new();

        // the outside parts kept by the Make block running now, with their signal on the level
        // above; their port end is added to Join once the ports are made (JoinOuterWires)
        private readonly List<WirePath> _outerPaths = new();
        private readonly List<Net> _outerNets = new();

        // Splits the fixed path of signal n (still with all its pins, before the inside pins
        // move to the inner signal) at the new block's edge. "before" is the drawing of the level
        // as it was, for the pin ends; null when the level has no fixed path.
        private void SplitWirePath(Net n, HashSet<string> parts, BlockDefinition b, SchematicDrawing? before)
        {
            WirePath? w = WirePathOf(n.Name, n.Active == ActiveLevel.None ? null : n.Active);
            if (w == null)
                return;
            string key = SheetLayout.NetKey(n);
            RemoveWirePath(n.Name, n.Active);
            if (before == null)
            {
                MakeBlockWireNotes.Add(key + ": its fixed wire path is dropped on both levels: the level was not drawn, so its pin ends are not known.");
                return;
            }
            // every pin end of the signal on the grid, in mm (one grid step is one mm)
            Dictionary<long, string> pinAt = new();
            int insidePins = 0;
            for (int i = 0; i < n.Pins.Count; i++)
            {
                if (!before.Pins.TryGetValue(n.Pins[i].At, out DrawPoint p))
                    continue;
                long cell = Cell(SheetLayout.XToMm(before, p.X), SheetLayout.ToMm(p.Y));
                pinAt[cell] = n.Pins[i].At;
                if (parts.Contains(n.Pins[i].PartRef))
                    insidePins++;
            }
            // walk the branches as the router lays them: the first joins two pins, each later
            // one runs from a pin not yet wired to the wire laid before it
            List<HashSet<long>> cellsOf = new();
            List<bool> keep = new();
            // each branch's own pin and the cell of its far end, for the outside walk below
            List<string> ownOf = new();
            List<long> otherOf = new();
            HashSet<string> reached = new(StringComparer.Ordinal);
            HashSet<string> insideReached = new(StringComparer.Ordinal);
            string why = "";
            for (int k = 0; k < w.Branches.Count && why.Length == 0; k++)
            {
                List<Point> branch = w.Branches[k];
                HashSet<long> cells = new();
                for (int j = 1; j < branch.Count; j++)
                    AddCells(branch[j - 1], branch[j], cells);
                if (branch.Count == 1)
                    cells.Add(Cell(branch[0].X, branch[0].Y));
                cellsOf.Add(cells);
                long first = Cell(branch[0].X, branch[0].Y), last = Cell(branch[^1].X, branch[^1].Y);
                pinAt.TryGetValue(first, out string? firstPin);
                pinAt.TryGetValue(last, out string? lastPin);
                string? own = firstPin != null && !reached.Contains(firstPin) ? firstPin : lastPin != null && !reached.Contains(lastPin) ? lastPin : null;
                if (own == null)
                {
                    why = "branch " + (k + 1).ToString(System.Globalization.CultureInfo.InvariantCulture) + " does not start at a pin that is not yet wired";
                    break;
                }
                long other = own == firstPin && first != last ? last : first;
                ownOf.Add(own);
                otherOf.Add(other);
                bool ownInside = parts.Contains(PinPart(own));
                bool kept;
                if (k == 0)
                {
                    // the first branch joins two pins: kept only when both are inside
                    pinAt.TryGetValue(other, out string? otherPin);
                    kept = ownInside && otherPin != null && parts.Contains(PinPart(otherPin));
                    if (otherPin != null)
                        reached.Add(otherPin);
                    if (kept)
                        insideReached.Add(otherPin!);
                }
                else
                {
                    // kept when it joins a branch already kept (a cell of it, or its pin)
                    kept = false;
                    for (int q = 0; ownInside && q < k && !kept; q++)
                        kept = keep[q] && cellsOf[q].Contains(other);
                }
                keep.Add(kept);
                reached.Add(own);
                if (kept)
                    insideReached.Add(own);
            }
            if (why.Length > 0)
            {
                MakeBlockWireNotes.Add(key + ": its fixed wire path is dropped on both levels: " + why + ".");
                return;
            }
            List<List<Point>> inside = new();
            for (int k = 0; k < keep.Count; k++)
            {
                if (keep[k])
                    inside.Add(w.Branches[k]);
            }
            string outsideNote = KeepOuterPart(n, w, parts, pinAt, ownOf, otherOf, cellsOf);
            if (insidePins >= 2 && insideReached.Count == insidePins && inside.Count > 0)
            {
                b.Layout ??= new SheetLayoutSection();
                // a block has no card pages, so the kept part belongs to no page
                WirePath kept = new() { Net = w.Net, Active = w.Active, Branches = inside };
                b.Layout.Wires.Add(kept);
                Dictionary<string, Point> where = new(StringComparer.Ordinal);
                for (int i = 0; i < n.Pins.Count; i++)
                {
                    if (parts.Contains(n.Pins[i].PartRef) && before.Pins.TryGetValue(n.Pins[i].At, out DrawPoint p))
                        where[n.Pins[i].At] = new Point { X = SheetLayout.XToMm(before, p.X), Y = SheetLayout.ToMm(p.Y) };
                }
                _splitPaths.Add(kept);
                _splitPins.Add(where);
                MakeBlockWireNotes.Add(key + ": the part of its fixed wire path inside the block is kept there (" + inside.Count.ToString(System.Globalization.CultureInfo.InvariantCulture) + " branches); " + outsideNote + ".");
                return;
            }
            string insideWhy = insidePins < 2
                ? "only one of its pins is inside, so there is no wire inside to keep"
                : "its branches inside the block do not join all " + insidePins.ToString(System.Globalization.CultureInfo.InvariantCulture) + " inside pins by themselves (they meet through the part outside)";
            MakeBlockWireNotes.Add(key + ": the part inside the block is dropped and routed again: " + insideWhy + "; " + outsideNote + ".");
        }

        // Keeps the branches of path w that join only pins outside the block, walked as the
        // router lays them: the first kept one joins two outside pins, each later one runs from
        // an outside pin to a branch already kept. The pins they do not reach go into Join, and
        // the part goes back on the level (JoinOuterWires adds the port end). Returns the words
        // for the note.
        private string KeepOuterPart(Net n, WirePath w, HashSet<string> parts, Dictionary<long, string> pinAt,
            List<string> ownOf, List<long> otherOf, List<HashSet<long>> cellsOf)
        {
            List<bool> outKeep = new();
            List<List<Point>> outside = new();
            HashSet<string> reached = new(StringComparer.Ordinal);
            for (int k = 0; k < ownOf.Count; k++)
            {
                bool kept = false;
                if (!parts.Contains(PinPart(ownOf[k])))
                {
                    if (outside.Count == 0)
                    {
                        // the first kept branch joins two outside pins
                        kept = pinAt.TryGetValue(otherOf[k], out string? otherPin) && otherPin != ownOf[k] && !parts.Contains(PinPart(otherPin));
                        if (kept)
                            reached.Add(otherPin!);
                    }
                    else
                    {
                        for (int q = 0; q < k && !kept; q++)
                            kept = outKeep[q] && cellsOf[q].Contains(otherOf[k]);
                    }
                }
                outKeep.Add(kept);
                if (kept)
                {
                    outside.Add(w.Branches[k]);
                    reached.Add(ownOf[k]);
                }
            }
            if (outside.Count == 0)
                return "no branch joins only pins outside the block, so the part outside is routed again";
            List<string> join = new();
            for (int i = 0; i < n.Pins.Count; i++)
            {
                if (!parts.Contains(n.Pins[i].PartRef) && !reached.Contains(n.Pins[i].At))
                    join.Add(n.Pins[i].At);
            }
            WirePath outer = new() { Net = w.Net, Active = w.Active, Branches = outside, Page = w.Page, Join = join };
            Netlist.Layout ??= new SheetLayoutSection();
            Netlist.Layout.Wires.Add(outer);
            _outerPaths.Add(outer);
            _outerNets.Add(n);
            return "the part outside is kept (" + outside.Count.ToString(System.Globalization.CultureInfo.InvariantCulture)
                + " branches); the new block port, and any pin it does not reach, is routed onto it when the level is drawn, and the path is routed again only if that cannot be done";
        }

        // Names each kept outside part's port end (the new instance's port that carries its
        // signal) in its Join list. A signal no port carries keeps the list as it is.
        private void JoinOuterWires(BlockInstance inst)
        {
            for (int i = 0; i < _outerPaths.Count; i++)
            {
                Net n = _outerNets[i];
                ActiveLevel? active = n.Active == ActiveLevel.None ? null : n.Active;
                for (int c = 0; inst.Connections != null && c < inst.Connections.Count; c++)
                {
                    List<SignalRef> nets = inst.Connections[c].Nets;
                    for (int k = 0; k < nets.Count; k++)
                    {
                        if (nets[k].Net == n.Name && nets[k].Active == active)
                            _outerPaths[i].Join!.Add(SheetLayout.PortEnd(inst.Name, inst.Connections[c].Port));
                    }
                }
                if (_outerPaths[i].Join!.Count == 0)
                    _outerPaths[i].Join = null;
            }
            _outerPaths.Clear();
            _outerNets.Clear();
        }

        // Draws the new block's own level and moves each inside part kept by SplitWirePath to
        // where its pins are drawn there: the block's level lays its chips out again (the
        // connector room and the other chips are gone), so the pins may stand elsewhere. When
        // every pin moved by the same step the whole path moves by it; otherwise its end pieces
        // stretch to the pins (WireStretch.Follow), as when a chip is moved by hand. The layout
        // keeps the result only when it obeys every routing rule; a path it cannot keep is
        // routed again and the drawing says why (SchematicDrawing.RerouteReasons).
        private void FitInnerWires(BlockDefinition b)
        {
            if (_splitPaths.Count == 0)
                return;
            SchematicDrawing inner = SheetLayout.Build(Hierarchy.ViewOf(Root, b), SymbolStyle.NorskData, new LayoutOptions { Catalog = Catalog });
            for (int i = 0; i < _splitPaths.Count; i++)
            {
                List<Point> from = new(), to = new();
                // a dictionary has no index, so foreach walks it
                foreach (KeyValuePair<string, Point> kv in _splitPins[i])
                {
                    if (!inner.Pins.TryGetValue(kv.Key, out DrawPoint now))
                        continue;
                    from.Add(kv.Value);
                    to.Add(new Point { X = SheetLayout.XToMm(inner, now.X), Y = SheetLayout.ToMm(now.Y) });
                }
                bool same = from.Count > 0;
                double dx = same ? to[0].X - from[0].X : 0, dy = same ? to[0].Y - from[0].Y : 0;
                for (int k = 1; same && k < from.Count; k++)
                    same = to[k].X - from[k].X == dx && to[k].Y - from[k].Y == dy;
                List<List<Point>> branches = _splitPaths[i].Branches;
                if (same)
                {
                    for (int k = 0; k < branches.Count; k++)
                    {
                        for (int q = 0; q < branches[k].Count; q++)
                        {
                            branches[k][q].X += dx;
                            branches[k][q].Y += dy;
                        }
                    }
                }
                else
                    WireStretch.Follow(branches, from, to);
            }
            _splitPaths.Clear();
            _splitPins.Clear();
        }

        // the part reference of a pin reference (everything before the last dot)
        private static string PinPart(string at)
        {
            int dot = at.LastIndexOf('.');
            return dot < 0 ? at : at.Substring(0, dot);
        }

        // one grid cell, from a point in mm
        private static long Cell(double x, double y)
            => ((long)Math.Round(x, MidpointRounding.AwayFromZero) << 32) ^ (uint)(int)Math.Round(y, MidpointRounding.AwayFromZero);

        // every grid cell on a straight piece between two bend points (a slanted piece adds only
        // its two ends; the router refuses such a path when it is drawn)
        private static void AddCells(Point a, Point b, HashSet<long> cells)
        {
            int x1 = (int)Math.Round(a.X, MidpointRounding.AwayFromZero), y1 = (int)Math.Round(a.Y, MidpointRounding.AwayFromZero);
            int x2 = (int)Math.Round(b.X, MidpointRounding.AwayFromZero), y2 = (int)Math.Round(b.Y, MidpointRounding.AwayFromZero);
            if (x1 != x2 && y1 != y2)
            {
                cells.Add(Cell(x1, y1));
                cells.Add(Cell(x2, y2));
                return;
            }
            int steps = Math.Max(Math.Abs(x2 - x1), Math.Abs(y2 - y1));
            int dx = Math.Sign(x2 - x1), dy = Math.Sign(y2 - y1);
            for (int s = 0; s <= steps; s++)
                cells.Add(Cell(x1 + (s * dx), y1 + (s * dy)));
        }
    }
}
