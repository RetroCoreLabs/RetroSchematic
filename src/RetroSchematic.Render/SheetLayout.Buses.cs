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
    /// Virtual buses (layout.buses): a named thick line that a group of signals join. Drawing
    /// only - the nets list is never read differently because of a bus.
    /// </summary>
    public static partial class SheetLayout
    {
        /// <summary>
        /// The signal a bus member names, or null when the sheet has no such signal.
        /// </summary>
        /// <param name="netlist">
        /// The sheet.
        /// </param>
        /// <param name="member">
        /// The member.
        /// </param>
        /// <returns>
        /// The signal, or null.
        /// </returns>
        public static Net? FindMember(Netlist netlist, BusMember member)
        {
            for (int i = 0; i < netlist.Nets.Count; i++)
            {
                Net n = netlist.Nets[i];
                if (n.Name == member.Net && (member.Active == null || member.Active == n.Active))
                    return n;
            }
            return null;
        }

        /// <summary>
        /// The signals that are members of a bus with a path (a bus without one is not drawn, so
        /// its signals are drawn as usual).
        /// </summary>
        /// <param name="netlist">
        /// The sheet.
        /// </param>
        /// <returns>
        /// The member signals.
        /// </returns>
        private static HashSet<Net> BusMembers(Netlist netlist)
        {
            HashSet<Net> set = new(ReferenceEqualityComparer.Instance);
            List<BusLine>? buses = netlist.Layout?.Buses;
            for (int b = 0; buses != null && b < buses.Count; b++)
            {
                if (buses[b].Path.Count < 2)
                    continue;
                for (int m = 0; m < buses[b].Members.Count; m++)
                {
                    Net? n = FindMember(netlist, buses[b].Members[m]);
                    if (n != null)
                        set.Add(n);
                }
            }
            return set;
        }

        /// <summary>
        /// Draws every bus that has a path: the thick line, its name at the start, and for each
        /// drawn pin of each member signal a wire from the pin to a point one grid step beside
        /// the bus, a 45-degree piece onto the bus, and the signal's name with its subscript at
        /// that entry. A stored path through a chip is routed afresh between its two ends. A pin
        /// that cannot reach the bus keeps its ordinary label, and the reason is kept in
        /// <see cref="SchematicDrawing.BusProblems"/>.
        /// </summary>
        /// <param name="d">
        /// The drawing.
        /// </param>
        /// <param name="netlist">
        /// The sheet.
        /// </param>
        /// <param name="router">
        /// The router, already told about every frame, text and label room.
        /// </param>
        /// <param name="netNumber">
        /// Each signal's number on the router.
        /// </param>
        /// <param name="pinPlans">
        /// Every drawn pin.
        /// </param>
        /// <param name="busPins">
        /// Filled with the pins that joined a bus.
        /// </param>
        /// <param name="boxes">
        /// The placed block instances; each bus port marked for a bus is joined to it.
        /// </param>
        private static void DrawBuses(SchematicDrawing d, Netlist netlist, WireRouter router, Dictionary<Net, int> netNumber,
            Dictionary<string, PinPlan> pinPlans, HashSet<string> busPins, List<InstancePlan> boxes)
        {
            List<BusLine>? buses = netlist.Layout?.Buses;
            List<double[]> segments = new();
            for (int b = 0; buses != null && b < buses.Count; b++)
            {
                BusLine bus = buses[b];
                // a number on the router different from every signal's
                int busNumber = netlist.Nets.Count + 1 + b;
                if (bus.Path.Count < 2)
                {
                    d.BusProblems.Add(bus.Name + ": no path is set, so the bus is not drawn");
                    continue;
                }
                List<DrawPoint> points = new();
                bool noLine = false;
                if (d.OnSplitPage)
                {
                    // the stored path is for the whole card page: route the bus again between
                    // its member pins on this page (docs/BUGS.md B18)
                    string? why = SplitPagePath(netlist, router, busNumber, bus, pinPlans, points);
                    if (why != null && why.Length > 0)
                    {
                        d.BusProblems.Add(bus.Name + ": on this part of a split page " + why + ", so the bus is not drawn");
                        continue;
                    }
                    // fewer than two chip pins here: no long line, but the connector pins still
                    // gather into the bus beside their box
                    noLine = why != null;
                }
                else
                {
                    for (int i = 0; i < bus.Path.Count; i++)
                        points.Add(new DrawPoint(FromMm(bus.Path[i].X) + d.ShiftX, FromMm(bus.Path[i].Y)));
                }
                if (!d.OnSplitPage && !router.LayPath(busNumber, points))
                {
                    string why = router.Refusal;
                    List<DrawPoint> fresh = new();
                    if (!router.FindPath(busNumber, points[0], points[^1], fresh) || !router.LayPath(busNumber, fresh))
                    {
                        // its members were left out of the wire list; their pins keep labels
                        d.BusProblems.Add(bus.Name + ": the stored path is not used (" + why + ") and no fresh path was found, so the bus is not drawn");
                        continue;
                    }
                    d.BusProblems.Add(bus.Name + ": the stored path is not used (" + why + "); it was routed afresh between its two ends");
                    points = fresh;
                }
                string owner = "bus:" + bus.Name;
                if (!noLine)
                {
                    d.BusPaths[bus.Name] = points;
                    for (int i = 1; i < points.Count; i++)
                    {
                        d.Items.Add(new DrawItem
                        {
                            Kind = DrawKind.Line, Role = DrawRole.Bus, Confidence = Confidence.Read, Owner = owner,
                            X1 = points[i - 1].X, Y1 = points[i - 1].Y, X2 = points[i].X, Y2 = points[i].Y,
                        });
                    }
                    DrawItem title = Text(d, DrawRole.Bus, Confidence.Read, owner, points[0].X + 3, points[0].Y - 4, bus.Name, SignalFont, TextAnchor.Start);
                    title.Bold = true;
                    router.Block(points[0].X + 3, points[0].Y - 4 - SignalFont, points[0].X + 3 + TextWidth(bus.Name, "", SignalFont), points[0].Y - 2);
                }

                double widest = 0;
                List<PinPlan> pins = new();
                List<Net> pinNet = new();
                List<PinPlan> connectorPins = new();
                List<Net> connectorNets = new();
                for (int m = 0; m < bus.Members.Count; m++)
                {
                    Net? n = FindMember(netlist, bus.Members[m]);
                    if (n == null)
                    {
                        d.BusProblems.Add(bus.Name + ": member " + bus.Members[m].Net + " is not a signal on this sheet");
                        continue;
                    }
                    widest = Math.Max(widest, NameWidth(n, d.NameStyle));
                    for (int j = 0; j < n.Pins.Count; j++)
                    {
                        if (!pinPlans.TryGetValue(n.Pins[j].At, out PinPlan? p))
                            continue;
                        // connector pins are gathered into a short piece of the bus beside the
                        // connector (see ConnectorStubs) instead of each running to the bus
                        if (p.Owner.StartsWith("pin:", StringComparison.Ordinal) && ConnectorPins.IsConnector(PartOfPin(p.At)))
                        {
                            connectorPins.Add(p);
                            connectorNets.Add(n);
                            continue;
                        }
                        pins.Add(p);
                        pinNet.Add(n);
                    }
                }
                List<BusSlot> slots = Slots(points, widest);
                if (noLine && pins.Count > 0)
                    d.BusProblems.Add(bus.Name + ": on this part of a split page only one member pin of a chip is drawn, so the bus line is not drawn; pin " + pins[0].At + " keeps its label");
                for (int i = 0; !noLine && i < pins.Count; i++)
                {
                    if (!JoinBus(d, router, netNumber[pinNet[i]], pinNet[i], pins[i], slots, segments))
                    {
                        d.BusProblems.Add(bus.Name + ": pin " + pins[i].At + " of " + NetKey(pinNet[i]) + " could not reach the bus; it keeps its label");
                        continue;
                    }
                    busPins.Add(pins[i].At);
                }
                int joinedBefore = busPins.Count;
                ConnectorStubs(d, router, bus, connectorPins, connectorNets, pinPlans, busPins);
                if (noLine && pins.Count == 0 && busPins.Count == joinedBefore)
                    d.BusProblems.Add(bus.Name + ": on this part of a split page no member pin of a chip and no connector box with two member pins is drawn, so the bus is not drawn");
                // the bus ports of block instances that carry this bus's signals
                for (int i = 0; i < boxes.Count; i++)
                {
                    for (int k = 0; k < boxes[i].Ports.Count; k++)
                    {
                        PortPlan pp = boxes[i].Ports[k];
                        if (pp.Bus != bus)
                            continue;
                        pp.Joined = JoinBusPort(d, router, busNumber, bus, boxes[i].Instance.Name, pp, slots, segments);
                        if (!pp.Joined)
                            d.BusProblems.Add(bus.Name + ": bus port " + boxes[i].Instance.Name + ":" + pp.Port.Name + " could not reach the bus; it keeps its connection text");
                    }
                }
            }
        }

        /// <summary>
        /// Routes a bus again for one part of a split card page: from beside one member pin drawn
        /// here to beside the member pin farthest from it, round everything on the grid, and lays
        /// it. The ends stand 4, 6 or 8 grid steps out from the pins, the first that gives a free
        /// path. Connector pins are left out (they join the bus beside their box).
        /// </summary>
        /// <param name="netlist">
        /// The level drawn.
        /// </param>
        /// <param name="router">
        /// The router.
        /// </param>
        /// <param name="busNumber">
        /// The bus's own number on the router.
        /// </param>
        /// <param name="bus">
        /// The bus.
        /// </param>
        /// <param name="pinPlans">
        /// Every drawn pin.
        /// </param>
        /// <param name="points">
        /// Filled with the laid path.
        /// </param>
        /// <returns>
        /// Null when the path is laid; empty text when fewer than two member pins of chips are
        /// drawn here (no long line is needed); else why not in plain words.
        /// </returns>
        private static string? SplitPagePath(Netlist netlist, WireRouter router, int busNumber, BusLine bus,
            Dictionary<string, PinPlan> pinPlans, List<DrawPoint> points)
        {
            List<PinPlan> pins = new();
            for (int m = 0; m < bus.Members.Count; m++)
            {
                Net? n = FindMember(netlist, bus.Members[m]);
                for (int j = 0; n != null && j < n.Pins.Count; j++)
                {
                    if (pinPlans.TryGetValue(n.Pins[j].At, out PinPlan? p)
                        && !(p.Owner.StartsWith("pin:", StringComparison.Ordinal) && ConnectorPins.IsConnector(PartOfPin(p.At))))
                    {
                        pins.Add(p);
                    }
                }
            }
            if (pins.Count < 2)
                return "";
            // pairs of member pins, farthest apart first (counted along the grid); the bus runs
            // between free points beside the first pair that gives a free path
            int pairs = pins.Count * (pins.Count - 1) / 2;
            int[] pa = new int[pairs], pb = new int[pairs];
            double[] dist = new double[pairs];
            int k = 0;
            for (int i = 0; i < pins.Count; i++)
            {
                for (int j = i + 1; j < pins.Count; j++, k++)
                {
                    pa[k] = i;
                    pb[k] = j;
                    dist[k] = -(Math.Abs(pins[i].X - pins[j].X) + Math.Abs(pins[i].Y - pins[j].Y));
                }
            }
            int[] order = new int[pairs];
            for (int i = 0; i < pairs; i++)
                order[i] = i;
            Array.Sort(dist, order);
            for (int t = 0; t < pairs && t < 40; t++)
            {
                int q = order[t];
                if (!FreeBeside(router, pins[pa[q]], out DrawPoint from) || !FreeBeside(router, pins[pb[q]], out DrawPoint to))
                    continue;
                if (from.X == to.X && from.Y == to.Y)
                    continue;
                if ((router.FindPath(busNumber, from, to, points) && router.LayPath(busNumber, points))
                    || (router.FindPath(busNumber, to, from, points) && router.LayPath(busNumber, points)))
                {
                    return null;
                }
            }
            points.Clear();
            return "no free path was found between its member pins";
        }

        // the nearest free grid point out from a pin end, the way its wire leaves it: 3 to 12
        // grid steps out, and up to 3 steps to either side of that line
        private static bool FreeBeside(WireRouter router, PinPlan p, out DrawPoint at)
        {
            double s = WireRouter.Step;
            int outward = p.Outward != 0 ? p.Outward : p.Side;
            for (int out1 = 3; out1 <= 12; out1++)
            {
                for (int side = 0; side <= 6; side++)
                {
                    // 0, +1, -1, +2, -2, +3, -3
                    int across = (side + 1) / 2 * (side % 2 == 1 ? 1 : -1);
                    double x = p.X, y = p.Y;
                    if (outward == 1 || outward == -1)
                    {
                        x += outward * out1 * s;
                        y += across * s;
                    }
                    else
                    {
                        y += (outward == 2 ? 1 : -1) * out1 * s;
                        x += across * s;
                    }
                    if (router.IsFree(x, y, x, y))
                    {
                        at = new DrawPoint(x, y);
                        return true;
                    }
                }
            }
            at = new DrawPoint(p.X, p.Y);
            return false;
        }

        /// <summary>
        /// The part reference of a pin reference: "P" for "P.12", "P.A" for "P.A.12", "5C" for "5C.3".
        /// </summary>
        /// <param name="at">
        /// The pin reference.
        /// </param>
        /// <returns>
        /// Everything before the last dot.
        /// </returns>
        private static string PartOfPin(string at)
        {
            int dot = at.LastIndexOf('.');
            return dot < 0 ? at : at.Substring(0, dot);
        }

        /// <summary>
        /// Gathers a bus's pins on a connector box into the bus right there: a box with two or
        /// more member pins gets a short upright piece of bus outside its pin ends, from the first
        /// member row to the last, a short wire from each member pin with a 45-degree entry onto
        /// it, and the bus name beside it. The piece stands far enough out that the labels of the
        /// other signals on rows in between fit before it. It is the same bus as the long line
        /// elsewhere on the sheet, joined by its name the way a net label joins a signal; so the
        /// bus lines do not each make a long run across the sheet. A box with one member pin
        /// keeps that pin's ordinary label.
        /// </summary>
        /// <param name="d">
        /// The drawing.
        /// </param>
        /// <param name="router">
        /// The router; the pieces and entries are closed to every other wire.
        /// </param>
        /// <param name="bus">
        /// The bus.
        /// </param>
        /// <param name="pins">
        /// Its members' pins on connector boxes.
        /// </param>
        /// <param name="nets">
        /// The signal of each of those pins.
        /// </param>
        /// <param name="all">
        /// Every drawn pin, to find the other signals' rows between the members.
        /// </param>
        /// <param name="busPins">
        /// Filled with the pins that joined the bus.
        /// </param>
        private static void ConnectorStubs(SchematicDrawing d, WireRouter router, BusLine bus, List<PinPlan> pins, List<Net> nets,
            Dictionary<string, PinPlan> all, HashSet<string> busPins)
        {
            double s = WireRouter.Step;
            // top to bottom, by box (pin X) first
            int[] order = new int[pins.Count];
            for (int i = 0; i < order.Length; i++)
                order[i] = i;
            Array.Sort(order, (a, b) => pins[a].X != pins[b].X ? pins[a].X.CompareTo(pins[b].X) : pins[a].Y.CompareTo(pins[b].Y));
            int start = 0;
            while (start < order.Length)
            {
                int end = start + 1;
                while (end < order.Length && pins[order[end]].X == pins[order[start]].X)
                    end++;
                if (end - start >= 2)
                {
                    PinPlan first = pins[order[start]], last = pins[order[end - 1]];
                    int side = first.Side;
                    // room for the widest label of another signal on a row between the members
                    HashSet<string> members = new(StringComparer.Ordinal);
                    for (int k = start; k < end; k++)
                        members.Add(pins[order[k]].At);
                    double room = 0;
                    // a dictionary has no index, so foreach walks it
                    foreach (KeyValuePair<string, PinPlan> kv in all)
                    {
                        PinPlan o = kv.Value;
                        if (o.X != first.X || o.Y < first.Y || o.Y > last.Y || o.Net == null || members.Contains(o.At))
                            continue;
                        LabelBox(d, o, out double l, out _, out double r, out _);
                        room = Math.Max(room, r - l);
                    }
                    double x = first.X + (side * Math.Max(3 * s, Snap(room + (2 * s))));
                    double top = first.Y - (2 * s), bottom = last.Y + s;
                    string owner = "bus:" + bus.Name;
                    d.Items.Add(new DrawItem
                    {
                        Kind = DrawKind.Line, Role = DrawRole.Bus, Confidence = Confidence.Read, Owner = owner,
                        X1 = x, Y1 = top, X2 = x, Y2 = bottom,
                    });
                    router.Block(x, top, x, bottom);
                    for (int k = start; k < end; k++)
                    {
                        PinPlan p = pins[order[k]];
                        Net n = nets[order[k]];
                        Confidence c = PinConfidence(n, p.At);
                        string wire = "net:" + NetKey(n);
                        double bend = x - (side * s);
                        router.Block(Math.Min(p.X, x), p.Y - s, Math.Max(p.X, x), p.Y);
                        d.Items.Add(new DrawItem
                        {
                            Kind = DrawKind.Line, Role = DrawRole.Wire, Confidence = c, Owner = wire,
                            X1 = p.X, Y1 = p.Y, X2 = bend, Y2 = p.Y, Dashed = c == Confidence.Open,
                        });
                        // the 45-degree entry onto the bus
                        d.Items.Add(new DrawItem
                        {
                            Kind = DrawKind.Line, Role = DrawRole.Wire, Confidence = c, Owner = wire,
                            X1 = bend, Y1 = p.Y, X2 = x, Y2 = p.Y - s, Dashed = c == Confidence.Open,
                        });
                        busPins.Add(p.At);
                    }
                    // the bus name on the far side of the piece, half way down, read the same way
                    // as at the start of the long bus line
                    double w = TextWidth(bus.Name, "", SignalFont);
                    double ty = Snap((top + bottom) / 2) + (SignalFont / 2);
                    double tx = side > 0 ? x + 4 : x - 4 - w;
                    DrawItem title = Text(d, DrawRole.Bus, Confidence.Read, owner, tx, ty, bus.Name, SignalFont, TextAnchor.Start);
                    title.Bold = true;
                    router.Block(tx - 2, ty - SignalFont - 1, tx + w + 2, ty + 3);
                }
                start = end;
            }
        }

        /// <summary>
        /// The places along a bus where a signal can join it: every two grid steps on an upright
        /// piece, and on a level piece far enough apart for the longest name to fit between.
        /// The first three steps (room for the bus name) and the last two of each piece are left free.
        /// </summary>
        /// <param name="points">
        /// The bus's bend points.
        /// </param>
        /// <param name="widest">
        /// The widest member name with subscript.
        /// </param>
        /// <returns>
        /// The places, each usable once on each side.
        /// </returns>
        private static List<BusSlot> Slots(List<DrawPoint> points, double widest)
        {
            List<BusSlot> slots = new();
            double s = WireRouter.Step;
            for (int i = 1; i < points.Count; i++)
            {
                DrawPoint a = points[i - 1], b = points[i];
                bool upright = a.X == b.X;
                double length = upright ? Math.Abs(b.Y - a.Y) : Math.Abs(b.X - a.X);
                double pitch = upright ? 2 * s : Snap(widest + (3 * s));
                double dir = upright ? Math.Sign(b.Y - a.Y) : Math.Sign(b.X - a.X);
                for (double t = 3 * s; t <= length - (2 * s); t += pitch)
                {
                    slots.Add(new BusSlot
                    {
                        X = upright ? a.X : a.X + (dir * t),
                        Y = upright ? a.Y + (dir * t) : a.Y,
                        Upright = upright,
                    });
                }
            }
            return slots;
        }

        /// <summary>
        /// Routes one pin to the nearest free entry of a bus and draws the wire, the 45-degree
        /// piece and the name. Tries the three nearest entries.
        /// </summary>
        /// <param name="d">
        /// The drawing.
        /// </param>
        /// <param name="router">
        /// The router.
        /// </param>
        /// <param name="number">
        /// The signal's number on the router.
        /// </param>
        /// <param name="net">
        /// The signal.
        /// </param>
        /// <param name="p">
        /// The pin.
        /// </param>
        /// <param name="slots">
        /// The bus's entries; each one tried is marked taken on that side.
        /// </param>
        /// <param name="segments">
        /// Scratch list for the route.
        /// </param>
        /// <returns>
        /// True when the pin joined the bus.
        /// </returns>
        private static bool JoinBus(SchematicDrawing d, WireRouter router, int number, Net net, PinPlan p, List<BusSlot> slots, List<double[]> segments)
        {
            if (!JoinEntry(router, number, p.X, p.Y, p.Outward != 0 ? p.Outward : p.Side, NameWidth(net, d.NameStyle), slots, segments,
                out DrawPoint a, out DrawPoint e, out double tx, out double ty))
            {
                return false;
            }
            string owner = "net:" + NetKey(net);
            Confidence c = PinConfidence(net, p.At);
            for (int i = 0; i < segments.Count; i++)
            {
                double[] g = segments[i];
                d.Items.Add(new DrawItem
                {
                    Kind = DrawKind.Line, Role = DrawRole.Wire, Confidence = c, Owner = owner,
                    X1 = g[0], Y1 = g[1], X2 = g[2], Y2 = g[3], Dashed = c == Confidence.Open,
                });
            }
            // the 45-degree entry onto the bus
            d.Items.Add(new DrawItem
            {
                Kind = DrawKind.Line, Role = DrawRole.Wire, Confidence = c, Owner = owner,
                X1 = a.X, Y1 = a.Y, X2 = e.X, Y2 = e.Y, Dashed = c == Confidence.Open,
            });
            DrawItem t = Text(d, DrawRole.SignalName, c, owner, tx, ty, net.Name, SignalFont, TextAnchor.Start);
            SetName(t, net, d.NameStyle);
            return true;
        }

        /// <summary>
        /// Joins a bus port of a block instance to the bus on this level that carries every
        /// signal the port is connected to: a bus-thick line from the port end to the nearest
        /// free entry, the 45-degree piece onto the bus, and the port's connection text
        /// (/BD0 .. /BD15, 16) at the entry. Tries the three nearest entries.
        /// </summary>
        /// <param name="d">
        /// The drawing.
        /// </param>
        /// <param name="router">
        /// The router.
        /// </param>
        /// <param name="busNumber">
        /// The bus's own number on the router.
        /// </param>
        /// <param name="bus">
        /// The bus.
        /// </param>
        /// <param name="instance">
        /// The instance's name.
        /// </param>
        /// <param name="pp">
        /// The port pin, placed on the sheet.
        /// </param>
        /// <param name="slots">
        /// The bus's entries; each one tried is marked taken on that side.
        /// </param>
        /// <param name="segments">
        /// Scratch list for the route.
        /// </param>
        /// <returns>
        /// True when the port joined the bus.
        /// </returns>
        private static bool JoinBusPort(SchematicDrawing d, WireRouter router, int busNumber, BusLine bus, string instance, PortPlan pp,
            List<BusSlot> slots, List<double[]> segments)
        {
            int outward = pp.Side == PortSide.Left ? -1 : pp.Side == PortSide.Right ? 1 : pp.Side == PortSide.Top ? -2 : 2;
            double w = TextWidth(pp.Connected, "", SignalFont);
            if (!JoinEntry(router, busNumber, pp.EndX, pp.EndY, outward, w, slots, segments, out DrawPoint a, out DrawPoint e, out double tx, out double ty))
                return false;
            string owner = "bus:" + bus.Name;
            for (int i = 0; i < segments.Count; i++)
            {
                double[] g = segments[i];
                d.Items.Add(new DrawItem
                {
                    Kind = DrawKind.Line, Role = DrawRole.Bus, Confidence = Confidence.Read, Owner = owner,
                    X1 = g[0], Y1 = g[1], X2 = g[2], Y2 = g[3],
                });
            }
            // the 45-degree entry onto the bus
            d.Items.Add(new DrawItem
            {
                Kind = DrawKind.Line, Role = DrawRole.Bus, Confidence = Confidence.Read, Owner = owner,
                X1 = a.X, Y1 = a.Y, X2 = e.X, Y2 = e.Y,
            });
            Text(d, DrawRole.SignalName, Confidence.Read, "port:" + instance + ":" + pp.Port.Name, tx, ty, pp.Connected, SignalFont, TextAnchor.Start);
            d.BusPorts[instance + ":" + pp.Port.Name] = bus.Name;
            return true;
        }

        /// <summary>
        /// Finds the nearest free entry of a bus that a route from a pin end reaches, and lays
        /// that route. Tries the three nearest entries; each one tried is marked taken.
        /// </summary>
        /// <param name="router">
        /// The router.
        /// </param>
        /// <param name="number">
        /// The number the route is laid under on the router.
        /// </param>
        /// <param name="px">
        /// The pin end, X.
        /// </param>
        /// <param name="py">
        /// The pin end, Y.
        /// </param>
        /// <param name="outward">
        /// The direction the route leaves the pin end: +1 right, -1 left, +2 down, -2 up.
        /// </param>
        /// <param name="w">
        /// The width of the text written at the entry.
        /// </param>
        /// <param name="slots">
        /// The bus's entries.
        /// </param>
        /// <param name="segments">
        /// Filled with the route.
        /// </param>
        /// <param name="a">
        /// Where the route ends, one step beside the bus.
        /// </param>
        /// <param name="e">
        /// The point on the bus the 45-degree piece reaches.
        /// </param>
        /// <param name="tx">
        /// The text's left edge.
        /// </param>
        /// <param name="ty">
        /// The text's baseline.
        /// </param>
        /// <returns>
        /// True when an entry was reached.
        /// </returns>
        private static bool JoinEntry(WireRouter router, int number, double px, double py, int outward, double w, List<BusSlot> slots,
            List<double[]> segments, out DrawPoint a, out DrawPoint e, out double tx, out double ty)
        {
            double s = WireRouter.Step;
            a = new DrawPoint(px, py);
            e = a;
            tx = 0;
            ty = 0;
            for (int attempt = 0; attempt < 3; attempt++)
            {
                int best = -1, bestSide = 0;
                double bestCost = double.MaxValue;
                for (int i = 0; i < slots.Count; i++)
                {
                    BusSlot slot = slots[i];
                    int side = slot.Upright ? (px < slot.X ? -1 : 1) : (py < slot.Y ? -1 : 1);
                    if (side < 0 ? slot.TakenBefore : slot.TakenAfter)
                        continue;
                    double ax = slot.Upright ? slot.X + (side * s) : slot.X - s;
                    double ay = slot.Upright ? slot.Y - s : slot.Y + (side * s);
                    // the entry point and the room for the name must both still be free
                    NameAt(slot.Upright, side, ax, ay, w, out double nx, out double ny);
                    if (!router.IsFree(ax, ay, ax, ay) || !router.IsFree(nx - 3, ny - SignalFont - 2, nx + w + 3, ny + (0.3 * SignalFont) + 2))
                    {
                        if (side < 0)
                            slot.TakenBefore = true;
                        else
                            slot.TakenAfter = true;
                        continue;
                    }
                    double cost = Math.Abs(px - ax) + Math.Abs(py - ay);
                    if (cost < bestCost)
                    {
                        bestCost = cost;
                        best = i;
                        bestSide = side;
                    }
                }
                if (best < 0)
                    return false;
                BusSlot entry = slots[best];
                // taken whether or not the route works: a failed entry is not tried again
                if (bestSide < 0)
                    entry.TakenBefore = true;
                else
                    entry.TakenAfter = true;
                a = entry.Upright ? new DrawPoint(entry.X + (bestSide * s), entry.Y - s) : new DrawPoint(entry.X - s, entry.Y + (bestSide * s));
                // the name's room (with a little margin) is closed to every wire
                NameAt(entry.Upright, bestSide, a.X, a.Y, w, out tx, out ty);
                router.Block(tx - 3, ty - SignalFont - 2, tx + w + 3, ty + (0.3 * SignalFont) + 2);
                router.Block(entry.X, entry.Y, entry.X, entry.Y);
                if (!router.RouteTo(number, new DrawPoint(px, py), outward, a, 420, segments))
                    continue;
                e = new DrawPoint(entry.X, entry.Y);
                return true;
            }
            return false;
        }

        /// <summary>
        /// Where the name at a bus entry is written: beside the entry on the pin's side, clear of
        /// the row (upright bus) or column (level bus) the wire arrives on.
        /// </summary>
        /// <param name="upright">
        /// True for an upright piece of bus.
        /// </param>
        /// <param name="side">
        /// -1 left of / above the bus, +1 right of / below it.
        /// </param>
        /// <param name="ax">
        /// Entry point X (where the wire ends and the 45-degree piece starts).
        /// </param>
        /// <param name="ay">
        /// Entry point Y.
        /// </param>
        /// <param name="w">
        /// The name's width with its subscript.
        /// </param>
        /// <param name="tx">
        /// The text's left edge.
        /// </param>
        /// <param name="ty">
        /// The text's baseline.
        /// </param>
        private static void NameAt(bool upright, int side, double ax, double ay, double w, out double tx, out double ty)
        {
            if (upright)
            {
                tx = side < 0 ? ax - 4 - w : ax + 4;
                ty = ay - 4;
            }
            else
            {
                tx = ax - 4 - w;
                ty = side < 0 ? ay - 4 : ay + 4 + SignalFont;
            }
        }

        /// <summary>
        /// One place along a bus where a signal can join it, from either side.
        /// </summary>
        private sealed class BusSlot
        {
            public double X, Y;
            public bool Upright;
            public bool TakenBefore, TakenAfter;
        }
    }
}
