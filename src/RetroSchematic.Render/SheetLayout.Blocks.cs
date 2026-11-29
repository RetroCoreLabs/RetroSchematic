//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    /// <summary>
    /// Instances of blocks (format version 2), drawn the way Logisim draws a subcircuit: a box
    /// with the instance and block names, and a pin per port on its edges with the port name
    /// inside and, when switched on, an arrow for its direction. A single port on the left or
    /// right edge is a pin like a chip's: its signal gets a wire or a label. A bus port is drawn
    /// bus-thick and names the signals it is connected to.
    /// </summary>
    public static partial class SheetLayout
    {
        /// <summary>
        /// The height of the band across the top of an instance box that holds its name.
        /// </summary>
        private const double HeaderHeight = 16;

        /// <summary>
        /// The edge a port is drawn on: its own choice, else inputs left, outputs and inouts
        /// right, bus inputs on top and other bus ports at the bottom.
        /// </summary>
        /// <param name="port">
        /// The port.
        /// </param>
        /// <returns>
        /// The edge.
        /// </returns>
        public static PortSide SideOf(BlockPort port)
        {
            if (port.Side != null)
                return port.Side.Value;
            if (port.Signals.Count > 1)
                return port.Direction == PortDirection.Input ? PortSide.Top : PortSide.Bottom;
            return port.Direction == PortDirection.Input ? PortSide.Left : PortSide.Right;
        }

        /// <summary>
        /// The name a port end has in the drawing's pin list: instance, colon, port, ".0" (so
        /// it reads as a pin reference whose part is "U1:BA0").
        /// </summary>
        /// <param name="instance">
        /// The instance.
        /// </param>
        /// <param name="port">
        /// The port.
        /// </param>
        /// <returns>
        /// The name, such as U1:BA0.0.
        /// </returns>
        public static string PortEnd(string instance, string port) => instance + ":" + port + ".0";

        /// <summary>
        /// The direction arrow for a port pin as drawing steps: a filled-looking triangle half
        /// way along the pin line, pointing into the box for an input, out of it for an output,
        /// one each way for an inout.
        /// </summary>
        /// <param name="d">
        /// The drawing.
        /// </param>
        /// <param name="owner">
        /// Owner name for the steps.
        /// </param>
        /// <param name="direction">
        /// The port's direction.
        /// </param>
        /// <param name="edgeX">
        /// Where the pin line meets the box, X.
        /// </param>
        /// <param name="edgeY">
        /// Where the pin line meets the box, Y.
        /// </param>
        /// <param name="endX">
        /// The pin end, X.
        /// </param>
        /// <param name="endY">
        /// The pin end, Y.
        /// </param>
        public static void PortArrow(SchematicDrawing d, string owner, PortDirection direction, double edgeX, double edgeY, double endX, double endY)
        {
            double len = Math.Sqrt(((edgeX - endX) * (edgeX - endX)) + ((edgeY - endY) * (edgeY - endY)));
            if (len == 0)
                return;
            // unit step from the pin end towards the box
            double ux = (edgeX - endX) / len, uy = (edgeY - endY) / len;
            double mx = (edgeX + endX) / 2, my = (edgeY + endY) / 2;
            if (direction == PortDirection.Input || direction == PortDirection.Inout)
                Arrowhead(d, owner, mx + (ux * 3), my + (uy * 3), ux, uy);
            if (direction == PortDirection.Output || direction == PortDirection.Inout)
                Arrowhead(d, owner, mx - (ux * 3), my - (uy * 3), -ux, -uy);
        }

        private static void Arrowhead(SchematicDrawing d, string owner, double tipX, double tipY, double ux, double uy)
        {
            const double length = 4, half = 2.5;
            double bx = tipX - (ux * length), by = tipY - (uy * length);
            d.Items.Add(new DrawItem
            {
                Kind = DrawKind.Path,
                Role = DrawRole.PortArrow,
                Confidence = Confidence.Read,
                Owner = owner,
                Path = new[]
                {
                    new PathSegment(PathOp.MoveTo, tipX, tipY),
                    new PathSegment(PathOp.LineTo, bx - (uy * half), by + (ux * half)),
                    new PathSegment(PathOp.LineTo, bx + (uy * half), by - (ux * half)),
                    new PathSegment(PathOp.Close, tipX, tipY),
                },
            });
        }

        /// <summary>
        /// A copy of the sheet in which every connected single port of an instance, on any edge,
        /// is one more pin of the signal it is connected to (named by
        /// <see cref="PortEnd"/>), so the router and the labels treat it like a chip pin. The
        /// sheet itself is returned when it has no instances.
        /// </summary>
        /// <param name="netlist">
        /// The sheet.
        /// </param>
        /// <param name="supplyPorts">
        /// False leaves out the ports that carry only supply lines (<see cref="IsSupplyPort"/>):
        /// they are not drawn, so they get no pin either.
        /// </param>
        /// <returns>
        /// The sheet, or the copy.
        /// </returns>
        private static Netlist WithPortEnds(Netlist netlist, bool supplyPorts)
        {
            if (netlist.Instances == null || netlist.Instances.Count == 0)
                return netlist;
            Netlist copy = NetlistReader.Clone(netlist);
            for (int i = 0; i < copy.Instances!.Count; i++)
            {
                BlockInstance inst = copy.Instances[i];
                BlockDefinition? b = Hierarchy.FindBlock(copy, inst.Block);
                for (int c = 0; b != null && inst.Connections != null && c < inst.Connections.Count; c++)
                {
                    PortConnection pc = inst.Connections[c];
                    BlockPort? port = FindPort(b, pc.Port);
                    if (port == null || port.Signals.Count != 1 || pc.Nets.Count != 1)
                        continue;
                    if (!supplyPorts && IsSupplyPort(copy, inst, port))
                        continue;
                    // a single port on any edge: left and right leave sideways, top and bottom
                    // leave up and down (PLAN section 7, done 2026-11-29)
                    Net? n = NetlistReader.FindNet(copy.Nets, pc.Nets[0]);
                    n?.Pins.Add(new PinReference { At = PortEnd(inst.Name, port.Name), Confidence = Confidence.Read });
                }
            }
            return copy;
        }

        /// <summary>
        /// True when a port of an instance carries only supply lines: every signal it is
        /// connected to on the instance's level is a supply (<see cref="SupplyNets.IsSupply"/>,
        /// or a signal marked as one). A port with no connection is not a supply port.
        /// </summary>
        /// <param name="netlist">
        /// The level the instance is on.
        /// </param>
        /// <param name="inst">
        /// The instance.
        /// </param>
        /// <param name="port">
        /// One of its block's ports.
        /// </param>
        /// <returns>
        /// True for a supply port.
        /// </returns>
        public static bool IsSupplyPort(Netlist netlist, BlockInstance inst, BlockPort port)
        {
            bool any = false;
            for (int c = 0; inst.Connections != null && c < inst.Connections.Count; c++)
            {
                PortConnection pc = inst.Connections[c];
                if (pc.Port != port.Name)
                    continue;
                for (int k = 0; k < pc.Nets.Count; k++)
                {
                    Net? n = NetlistReader.FindNet(netlist.Nets, pc.Nets[k]);
                    if (n == null || !IsSupplyNet(n))
                        return false;
                    any = true;
                }
            }
            return any;
        }

        /// <summary>
        /// True for a supply line: marked as one in the sheet, or named as one
        /// (<see cref="SupplyNets.IsSupply"/>).
        /// </summary>
        /// <param name="net">
        /// The signal.
        /// </param>
        /// <returns>
        /// True for a supply.
        /// </returns>
        public static bool IsSupplyNet(Net net) => net.Supply == true || SupplyNets.IsSupply(net.Name);

        private static BlockPort? FindPort(BlockDefinition b, string name)
        {
            for (int i = 0; i < b.Ports.Count; i++)
            {
                if (b.Ports[i].Name == name)
                    return b.Ports[i];
            }
            return null;
        }

        /// <summary>
        /// Measures and places every instance box: at its position (pushed down past any chip or
        /// gate drawn on its own that it would cover), or, without one, in a row below everything
        /// else. A stored position is moved right by <paramref name="shift"/>, the room left for a
        /// connector box.
        /// </summary>
        private static List<InstancePlan> PlaceInstances(Netlist netlist, PartPlan[] parts, Dictionary<string, Net> netByPin, double bottom, SignalNameStyle style, double shift,
            SymbolStyle symbols, bool supplyPorts)
        {
            List<InstancePlan> list = new();
            double rowX = Margin, rowY = bottom + PartGap;
            for (int i = 0; netlist.Instances != null && i < netlist.Instances.Count; i++)
            {
                BlockInstance inst = netlist.Instances[i];
                BlockDefinition? b = Hierarchy.FindBlock(netlist, inst.Block);
                if (b == null)
                    continue;
                InstancePlan plan = Measure(inst, b, netlist, netByPin, style, supplyPorts);
                if (inst.Position != null)
                {
                    plan.X = Snap(Math.Max(FromMm(inst.Position.X) + shift, Margin + plan.LeftReach));
                    plan.Y = Snap(Math.Max(FromMm(inst.Position.Y), Margin + 42 + plan.TopReach));
                    for (bool moved = true; moved;)
                    {
                        moved = false;
                        for (int j = 0; j < parts.Length; j++)
                        {
                            PartPlan p = parts[j];
                            if (plan.X - plan.LeftReach < p.X + p.Width + p.RightReach + PartGap && p.X - p.LeftReach < plan.X + plan.Width + plan.RightReach + PartGap
                                && plan.Y - plan.TopReach < p.Y + p.Height + PartGap && p.Y - 18 < plan.Y + plan.Height + plan.BottomReach + PartGap)
                            {
                                plan.Y = Snap(p.Y + p.Height + PartGap + plan.TopReach);
                                moved = true;
                            }
                            // a gate drawn on its own counts like a chip (the B34 follow-up)
                            for (int k = 0; k < p.Apart.Count; k++)
                            {
                                Gate g = p.Apart[k];
                                double gx = FromMm(g.Place!.X) + shift, gy = FromMm(g.Place.Y);
                                double gw = SymbolWidth(g, symbols) + PinOut + p.RightReach, gh = GateHeight(g);
                                if (plan.X - plan.LeftReach < gx + gw + PartGap && gx - PinOut < plan.X + plan.Width + plan.RightReach + PartGap
                                    && plan.Y - plan.TopReach < gy + gh + PartGap && gy - 18 < plan.Y + plan.Height + plan.BottomReach + PartGap)
                                {
                                    plan.Y = Snap(gy + gh + PartGap + plan.TopReach);
                                    moved = true;
                                }
                            }
                        }
                    }
                }
                else
                {
                    plan.X = Snap(rowX + plan.LeftReach);
                    plan.Y = Snap(rowY + plan.TopReach);
                    rowX = plan.X + plan.Width + plan.RightReach + PartGap;
                }
                // pin ends were measured from the box's top left
                for (int k = 0; k < plan.Ports.Count; k++)
                {
                    PortPlan pp = plan.Ports[k];
                    pp.EdgeX += plan.X;
                    pp.EdgeY += plan.Y;
                    pp.EndX += plan.X;
                    pp.EndY += plan.Y;
                    if (pp.Pin != null)
                    {
                        pp.Pin.X = pp.EndX;
                        pp.Pin.Y = pp.EndY;
                        plan.Pins.Add(pp.Pin);
                    }
                }
                list.Add(plan);
            }
            return list;
        }

        private static InstancePlan Measure(BlockInstance inst, BlockDefinition b, Netlist netlist, Dictionary<string, Net> netByPin, SignalNameStyle style, bool supplyPorts)
        {
            InstancePlan plan = new() { Instance = inst, Block = b };
            List<BlockPort>[] bySide = { new(), new(), new(), new() };
            for (int i = 0; i < b.Ports.Count; i++)
            {
                // a supply port is left out of the drawing when supply ports are hidden; the
                // block and the sheet keep it
                if (!supplyPorts && IsSupplyPort(netlist, inst, b.Ports[i]))
                    continue;
                bySide[(int)SideOf(b.Ports[i])].Add(b.Ports[i]);
            }
            for (int s = 0; s < 4; s++)
            {
                List<BlockPort> ports = bySide[s];
                // a port's own place first, then the rest in port order
                ports.Sort((x, y) => (x.Order ?? int.MaxValue).CompareTo(y.Order ?? int.MaxValue));
            }
            double nameWidth = TextWidth(inst.Name + "  " + b.Name, "", LabelFont);
            double leftNames = 0, rightNames = 0;
            for (int i = 0; i < bySide[0].Count; i++)
                leftNames = Math.Max(leftNames, TextWidth(PortLabel(bySide[0][i], style), "", PinFont));
            for (int i = 0; i < bySide[1].Count; i++)
                rightNames = Math.Max(rightNames, TextWidth(PortLabel(bySide[1][i], style), "", PinFont));
            // top and bottom pins: each gets room for the wider of its name inside the box and
            // the connection text outside, so neighbours never write over each other
            double[][] along = { new double[] { 0 }, new double[] { 0 }, Slots(inst, netlist, bySide[2], style), Slots(inst, netlist, bySide[3], style) };
            double across = Math.Max(along[2][^1], along[3][^1]);
            plan.Width = Snap(Math.Max(Math.Max(72, nameWidth + 12), Math.Max(leftNames + rightNames + 24, across)));
            // the header band across the top holds the instance and block name; the side pins
            // start below it
            plan.Height = Snap(HeaderHeight + Math.Max(48, (Math.Max(bySide[0].Count, bySide[1].Count) + 1) * PinPitch + 12));
            plan.LeftReach = PinOut + 4;
            plan.RightReach = PinOut + 4;
            plan.TopReach = 6;
            plan.BottomReach = 6;
            for (int s = 0; s < 4; s++)
            {
                for (int i = 0; i < bySide[s].Count; i++)
                {
                    BlockPort port = bySide[s][i];
                    PortSide side = (PortSide)s;
                    PortPlan pp = new() { Port = port, Side = side };
                    switch (side)
                    {
                        case PortSide.Left:
                            pp.EdgeX = 0; pp.EdgeY = HeaderHeight + 12 + ((i + 1) * PinPitch); pp.EndX = -PinOut; pp.EndY = pp.EdgeY;
                            break;
                        case PortSide.Right:
                            pp.EdgeX = plan.Width; pp.EdgeY = HeaderHeight + 12 + ((i + 1) * PinPitch); pp.EndX = plan.Width + PinOut; pp.EndY = pp.EdgeY;
                            break;
                        case PortSide.Top:
                            pp.EdgeX = Snap(along[2][i]); pp.EdgeY = 0; pp.EndX = pp.EdgeX; pp.EndY = -PinOut;
                            break;
                        default:
                            pp.EdgeX = Snap(along[3][i]); pp.EdgeY = plan.Height; pp.EndX = pp.EdgeX; pp.EndY = plan.Height + PinOut;
                            break;
                    }
                    pp.Connected = Connected(inst, netlist, port, style);
                    Net? single = null;
                    if (port.Signals.Count == 1)
                        netByPin.TryGetValue(PortEnd(inst.Name, port.Name), out single);
                    if (single != null)
                    {
                        string at = PortEnd(inst.Name, port.Name);
                        // a top or bottom pin's wire leaves up or down; its label, when it gets
                        // one, is written to the right of the pin end, as a label is written on
                        // ND's drawings
                        pp.Pin = new PinPlan
                        {
                            At = at, Number = 0, Side = side == PortSide.Left ? -1 : 1, Owner = "inst:" + inst.Name, Net = single, Confidence = Confidence.Read,
                            Outward = side == PortSide.Top ? -2 : side == PortSide.Bottom ? 2 : 0,
                        };
                        double reach = PinOut + LabelWidth(single, style) + 4;
                        if (side == PortSide.Left)
                            plan.LeftReach = Math.Max(plan.LeftReach, reach);
                        else if (side == PortSide.Right)
                            plan.RightReach = Math.Max(plan.RightReach, reach);
                        else if (side == PortSide.Top)
                            plan.TopReach = Math.Max(plan.TopReach, PinOut + 4 + SignalFont + 6);
                        else
                            plan.BottomReach = Math.Max(plan.BottomReach, PinOut + 6 + SignalFont);
                    }
                    else if (side == PortSide.Top)
                        plan.TopReach = Math.Max(plan.TopReach, PinOut + 4 + SignalFont + 6);
                    else if (side == PortSide.Bottom)
                        plan.BottomReach = Math.Max(plan.BottomReach, PinOut + 6 + SignalFont);
                    plan.Ports.Add(pp);
                }
            }
            plan.LeftReach = Snap(plan.LeftReach);
            plan.RightReach = Snap(plan.RightReach);
            plan.TopReach = Snap(plan.TopReach);
            plan.BottomReach = Snap(plan.BottomReach);
            return plan;
        }

        /// <summary>
        /// A port's name as written inside its box, in the chosen name style: a port named for
        /// an active-low signal (CL_0, BA_0) is /CL, ~CL or CL_0; a bus port adds [n:0]. The
        /// port's own name in the file never changes.
        /// </summary>
        /// <param name="port">
        /// The port.
        /// </param>
        /// <param name="style">
        /// How names are written.
        /// </param>
        /// <returns>
        /// The text.
        /// </returns>
        private static string PortLabel(BlockPort port, SignalNameStyle style)
        {
            string name = port.Name;
            ActiveLevel? level = SignalNames.Parse(name, out string bare);
            // a port named without a level mark takes the level of the signal it carries
            if (level == null && port.Signals.Count > 0 && port.Signals[0].Active != null && port.Signals[0].Active != ActiveLevel.None)
            {
                level = port.Signals[0].Active;
                if (style == SignalNameStyle.Subscript)
                    name = bare + (level == ActiveLevel.High ? "_1" : "_0");
            }
            if (level != null && style != SignalNameStyle.Subscript)
                name = SignalNames.Format(bare, level.Value, style, out _);
            if (port.Signals.Count > 1)
                name += "[" + (port.Signals.Count - 1).ToString(CultureInfo.InvariantCulture) + ":0]";
            return name;
        }

        /// <summary>
        /// What a port is connected to on this level, as short text in the chosen name style: one
        /// signal's name, or for a bus port the first and last and the count (/BD0 .. /BD15, 16);
        /// empty when not connected.
        /// </summary>
        private static string Connected(BlockInstance inst, Netlist netlist, BlockPort port, SignalNameStyle style)
        {
            for (int c = 0; inst.Connections != null && c < inst.Connections.Count; c++)
            {
                PortConnection pc = inst.Connections[c];
                if (pc.Port != port.Name || pc.Nets.Count == 0)
                    continue;
                Net? first = NetlistReader.FindNet(netlist.Nets, pc.Nets[0]);
                Net? last = NetlistReader.FindNet(netlist.Nets, pc.Nets[^1]);
                if (first == null || last == null)
                    return "";
                // one line of text, in the chosen name style
                return pc.Nets.Count == 1 ? SignalNames.Line(first, style)
                    : SignalNames.Line(first, style) + " .. " + SignalNames.Line(last, style) + ", " + pc.Nets.Count.ToString(CultureInfo.InvariantCulture);
            }
            return "";
        }

        // the one signal a single port is connected to on this level, or null
        private static Net? SingleNet(BlockInstance inst, Netlist netlist, BlockPort port)
        {
            for (int c = 0; inst.Connections != null && c < inst.Connections.Count; c++)
            {
                PortConnection pc = inst.Connections[c];
                if (pc.Port == port.Name && pc.Nets.Count == 1)
                    return NetlistReader.FindNet(netlist.Nets, pc.Nets[0]);
            }
            return null;
        }

        /// <summary>
        /// Where the pins along the top or bottom edge go: the middle of each one's room, and,
        /// as the last entry, the width all of them need. Each pin's room is the wider of its
        /// name (inside the box) and its connection text (outside), plus a gap.
        /// </summary>
        private static double[] Slots(BlockInstance inst, Netlist netlist, List<BlockPort> ports, SignalNameStyle style)
        {
            double[] at = new double[ports.Count + 1];
            double x = 12;
            for (int i = 0; i < ports.Count; i++)
            {
                BlockPort p = ports[i];
                string name = PortLabel(p, style);
                double room = Math.Max(TextWidth(name, "", PinFont), TextWidth(Connected(inst, netlist, p, style), "", SignalFont)) + 12;
                // a single port connected to one signal may get a label written to the right of
                // its pin end: the right half of its room must hold that label
                Net? single = p.Signals.Count == 1 ? SingleNet(inst, netlist, p) : null;
                if (single != null)
                    room = Math.Max(room, (2 * (LabelWidth(single, style) + LabelOffset)) + 12);
                at[i] = x + (room / 2);
                x += room;
            }
            at[ports.Count] = ports.Count == 0 ? 0 : x + 12;
            return at;
        }

        private static void DrawInstance(SchematicDrawing d, Netlist netlist, InstancePlan plan, LayoutOptions options)
        {
            string owner = "inst:" + plan.Instance.Name;
            d.InstanceFrames[plan.Instance.Name] = new PartFrame(plan.X, plan.Y, plan.Width, plan.Height);
            d.Items.Add(new DrawItem { Kind = DrawKind.GroupStart, Owner = owner });
            d.Items.Add(new DrawItem
            {
                Kind = DrawKind.Rect, Role = DrawRole.PartOutline, Confidence = Confidence.Read, Owner = owner,
                X1 = plan.X, Y1 = plan.Y, X2 = plan.Width, Y2 = plan.Height,
            });
            // the header band with the title in it
            d.Items.Add(new DrawItem
            {
                Kind = DrawKind.Rect, Role = DrawRole.BlockHeader, Confidence = Confidence.Read, Owner = owner,
                X1 = plan.X, Y1 = plan.Y, X2 = plan.Width, Y2 = HeaderHeight,
            });
            DrawItem title = Text(d, DrawRole.PartLabel, Confidence.Read, owner, plan.X + 4, plan.Y + HeaderHeight - 4,
                plan.Instance.Name + "  " + plan.Block.Name, LabelFont, TextAnchor.Start);
            title.Bold = true;
            for (int i = 0; i < plan.Ports.Count; i++)
            {
                PortPlan pp = plan.Ports[i];
                string portOwner = "port:" + plan.Instance.Name + ":" + pp.Port.Name;
                d.PortEdges[plan.Instance.Name + ":" + pp.Port.Name] = new DrawPoint(pp.EdgeX, pp.EdgeY);
                bool bus = pp.Port.Signals.Count > 1;
                d.Items.Add(new DrawItem
                {
                    Kind = DrawKind.Line, Role = bus ? DrawRole.Bus : DrawRole.PinLine, Confidence = Confidence.Read, Owner = portOwner,
                    X1 = pp.EdgeX, Y1 = pp.EdgeY, X2 = pp.EndX, Y2 = pp.EndY,
                });
                if (options.ShowPortArrows)
                    PortArrow(d, portOwner, pp.Port.Direction, pp.EdgeX, pp.EdgeY, pp.EndX, pp.EndY);
                // the port name inside the box, beside its pin
                string name = PortLabel(pp.Port, d.NameStyle);
                switch (pp.Side)
                {
                    case PortSide.Left:
                        Text(d, DrawRole.PinName, Confidence.Read, portOwner, pp.EdgeX + 3, pp.EdgeY + 2.5, name, PinFont, TextAnchor.Start);
                        break;
                    case PortSide.Right:
                        Text(d, DrawRole.PinName, Confidence.Read, portOwner, pp.EdgeX - 3, pp.EdgeY + 2.5, name, PinFont, TextAnchor.End);
                        break;
                    case PortSide.Top:
                        Text(d, DrawRole.PinName, Confidence.Read, portOwner, pp.EdgeX, pp.EdgeY + HeaderHeight + 3 + PinFont, name, PinFont, TextAnchor.Middle);
                        break;
                    default:
                        Text(d, DrawRole.PinName, Confidence.Read, portOwner, pp.EdgeX, pp.EdgeY - 4, name, PinFont, TextAnchor.Middle);
                        break;
                }
                if (pp.Pin != null)
                {
                    PinDot(d, pp.Pin.At, pp.EndX, pp.EndY);
                    continue;
                }
                // a bus port that joins a bus on this level gets its text where it meets the bus
                // (or, when it cannot reach the bus, at its end after the wires are laid)
                if (pp.Bus != null)
                    continue;
                PortText(d, plan.Instance.Name, pp);
            }
            d.Items.Add(new DrawItem { Kind = DrawKind.GroupEnd, Owner = owner });
        }

        // a bus port or an unconnected port: what it is connected to, written at its end
        private static void PortText(SchematicDrawing d, string instance, PortPlan pp)
        {
            if (pp.Connected.Length == 0)
                return;
            string portOwner = "port:" + instance + ":" + pp.Port.Name;
            double ty = pp.Side == PortSide.Top ? pp.EndY - 4 : pp.Side == PortSide.Bottom ? pp.EndY + 4 + SignalFont : pp.EndY - 3;
            TextAnchor a = pp.Side == PortSide.Left ? TextAnchor.End : pp.Side == PortSide.Right ? TextAnchor.Start : TextAnchor.Middle;
            double tx = pp.Side == PortSide.Left ? pp.EndX - 3 : pp.Side == PortSide.Right ? pp.EndX + 3 : pp.EndX;
            Text(d, DrawRole.SignalName, Confidence.Read, portOwner, tx, ty, pp.Connected, SignalFont, a);
        }

        /// <summary>
        /// Marks each bus port of the instances whose signals are all members of one virtual bus
        /// with a path on this level: that port is joined to the bus instead of only showing its
        /// connection text.
        /// </summary>
        /// <param name="netlist">
        /// The sheet.
        /// </param>
        /// <param name="boxes">
        /// The placed instances.
        /// </param>
        private static void FindBusPorts(Netlist netlist, List<InstancePlan> boxes)
        {
            List<BusLine>? buses = netlist.Layout?.Buses;
            if (buses == null || buses.Count == 0)
                return;
            HashSet<Net> members = new(ReferenceEqualityComparer.Instance);
            for (int i = 0; i < boxes.Count; i++)
            {
                BlockInstance inst = boxes[i].Instance;
                for (int k = 0; k < boxes[i].Ports.Count; k++)
                {
                    PortPlan pp = boxes[i].Ports[k];
                    PortConnection? pc = null;
                    for (int c = 0; inst.Connections != null && c < inst.Connections.Count; c++)
                    {
                        if (inst.Connections[c].Port == pp.Port.Name)
                            pc = inst.Connections[c];
                    }
                    if (pp.Port.Signals.Count < 2 || pc == null || pc.Nets.Count < 2)
                        continue;
                    for (int b = 0; pp.Bus == null && b < buses.Count; b++)
                    {
                        if (buses[b].Path.Count < 2)
                            continue;
                        members.Clear();
                        for (int m = 0; m < buses[b].Members.Count; m++)
                        {
                            Net? n = FindMember(netlist, buses[b].Members[m]);
                            if (n != null)
                                members.Add(n);
                        }
                        bool all = true;
                        for (int j = 0; all && j < pc.Nets.Count; j++)
                        {
                            Net? n = NetlistReader.FindNet(netlist.Nets, pc.Nets[j]);
                            all = n != null && members.Contains(n);
                        }
                        if (all)
                            pp.Bus = buses[b];
                    }
                }
            }
        }

        /// <summary>
        /// One instance box as measured and placed.
        /// </summary>
        private sealed class InstancePlan
        {
            public BlockInstance Instance = null!;
            public BlockDefinition Block = null!;
            public List<PortPlan> Ports = new();
            public List<PinPlan> Pins = new();
            public double X, Y, Width, Height, LeftReach, RightReach, TopReach, BottomReach;
        }

        /// <summary>
        /// One port pin of an instance box: where it meets the box and where it ends.
        /// </summary>
        private sealed class PortPlan
        {
            public BlockPort Port = null!;
            public PortSide Side;
            public double EdgeX, EdgeY, EndX, EndY;
            public string Connected = "";
            public PinPlan? Pin;

            // the virtual bus on this level that carries every signal of this bus port, or null;
            // such a port is joined to its bus when the wires are laid
            public BusLine? Bus;
            public bool Joined;
        }
    }
}
