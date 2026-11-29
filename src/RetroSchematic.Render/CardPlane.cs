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
    /// The whole card on one plane: every block that holds chips is drawn as it is on its own
    /// (all of it, no pages), moved into place inside a labelled frame, and the frames are
    /// packed in rows. A hidden block is folded into a small dashed box with its port names.
    /// Wires between the frames join the port ends that carry the same card signal.
    /// </summary>
    /// <remarks>
    /// Decided 2026-11-28 (docs/PLAN.md, "Whole-card view"):
    ///  - blocks as framed areas, each laid out as on its own page;
    ///  - a hidden block folds into a small box that keeps its port names, so nothing moves;
    ///  - wires join the ports, with name tags for long hops.
    /// <para>
    /// Every name a block brings onto the plane carries that block: an owner <c>part:14D</c>
    /// inside block LO_SCSI becomes <c>part:LO_SCSI/14D</c>, a pin key <c>14D.3</c> becomes
    /// <c>LO_SCSI/14D.3</c>, and so on for gates, signals, buses, instances, ports and
    /// connectors. So a pick tells which block it came from, and a chip used in two blocks
    /// (14D on card 3207) is two different picks. <see cref="Qualify"/> makes such a name.
    /// </para>
    /// <para>
    /// Ports: each frame has a band on its left edge and one on its right edge, one row per
    /// signal (a bus port has a row per signal it carries), in port order. By default each port
    /// end is on the edge that faces the blocks it joins (owner, 2026-11-29); with
    /// <see cref="LayoutOptions.PlanePortsFacePartners"/> off, the fixed rule: inputs left, the
    /// others (output and both ways) right. An end that joins no other block keeps the fixed
    /// rule. Each stub carries a direction arrow when port arrows are shown. Each row ends in a short stub outside the frame: the
    /// port end. A folded block keeps the same bands, so its port names are where its wires end.
    /// The port names, stubs, wires and name tags belong to the card signal
    /// (<see cref="CardSignal"/>, owner <c>net:KEY</c>), so a trace or a pick of it lights them.
    /// </para>
    /// <para>
    /// Wire or name tag, the rule: a card signal with two or more port ends on the plane gets a
    /// wire when the box round its ends is at most <see cref="LongHop"/> wide plus high, and the
    /// router finds a path that stays within <see cref="Reach"/> of that box, round every frame,
    /// crossing other wires only at a right angle. Otherwise each of its ends gets a name tag:
    /// the ND net label (a diamond and the signal's name) beside the stub. A signal with one port
    /// end on the plane gets a name tag when it also goes somewhere off the plane (a card
    /// connector pin, a chip on the top level), and nothing else when it goes nowhere else.
    /// Signals are routed shortest first. The room for every end's name tag is kept free of
    /// other signals' wires until the end is wired, so a tag never lies on a wire.
    /// </para>
    /// <para>
    /// Places: a block named in <c>layout.blocks</c> (top level) has its frame there; the other
    /// frames are packed in rows round those, never on top of one.
    /// </para>
    /// </remarks>
    public static class CardPlane
    {
        /// <summary>
        /// The smallest space between two frames, in drawing units; the space grows when the
        /// name tags need more room (two tags face each other in it, with room for wires).
        /// </summary>
        public const double Gap = 60;

        /// <summary>
        /// The height of a frame's header band.
        /// </summary>
        public const double HeaderHeight = 26;

        /// <summary>
        /// The longest hop drawn as a wire: the width plus the height of the box round a card
        /// signal's port ends, in drawing units. A signal that spreads wider gets name tags.
        /// </summary>
        public static double LongHop => RetroSchematic.Model.ToolSettings.Current.WholeCardLongHop; // settings file, wholeCard.longHop (default 3000)

        /// <summary>
        /// How far a wire between frames may stray outside the box round its ends.
        /// </summary>
        public static double Reach => RetroSchematic.Model.ToolSettings.Current.WholeCardReach; // settings file, wholeCard.reach (default 240)

        /// <summary>
        /// The owner prefix of a frame's on/off switch: a click on an owner
        /// <c>blockswitch:NAME</c> shows or hides block NAME.
        /// </summary>
        public const string SwitchOwner = "blockswitch:";

        /// <summary>
        /// Why a card signal got name tags: its ends lie further apart than <see cref="LongHop"/>.
        /// </summary>
        public const string TagLongHop = "long hop";

        /// <summary>
        /// Why a card signal got name tags: the router found no clean path.
        /// </summary>
        public const string TagNoRoute = "no clean route";

        /// <summary>
        /// Why a card signal got a name tag: it has one end on the plane and goes on off it.
        /// </summary>
        public const string TagOffPlane = "goes off the plane";

        // the font size of a frame's name and of the port names
        private const double NameFont = 16;
        private const double PortFont = 9;

        // the size of the on/off switch in a frame's top right corner
        private const double SwitchSize = 18;

        // the port rows: the first row's distance below the frame top, the distance between two
        // rows (two grid steps, so a wire can pass between two tags), and the stub length
        private const double RowTop = 36;
        private const double Pitch = 12;
        private const double Stub = 12;

        // the free room between two facing rows of name tags, for wires running along a gap
        private const double Channel = 120;

        // the width between the two port bands of a folded block
        private const double FoldMiddle = 24;

        // the name tag: the ND net-label diamond and the gap before it (as SheetLayout draws it)
        private const double Diamond = 8;
        private const double TagOffset = 3;

        /// <summary>
        /// The blocks of a card that hold chips, in the order they are reached from the top
        /// level (depth first, in instance order); each block once.
        /// </summary>
        /// <param name="root">
        /// The whole card.
        /// </param>
        /// <returns>
        /// The blocks.
        /// </returns>
        public static List<BlockDefinition> Areas(Netlist root)
        {
            List<BlockDefinition> found = new();
            HashSet<string> seen = new(StringComparer.Ordinal);
            Walk(root, root.Instances, found, seen);
            return found;
        }

        /// <summary>
        /// The card signals the plane joins: for every port signal of every block on the plane,
        /// the signal it is on the highest level it reaches (see <see cref="CardSignal"/>), with
        /// all its port ends. In the order first met.
        /// </summary>
        /// <param name="root">
        /// The whole card.
        /// </param>
        /// <returns>
        /// The card signals.
        /// </returns>
        public static List<CardSignal> Signals(Netlist root)
            => Collect(root, Areas(root), new Dictionary<string, List<CardPortEnd>>(StringComparer.Ordinal), true);

        /// <summary>
        /// An owner name from a block's own drawing as it is on the plane: the block's name and a
        /// slash go after the kind (<c>part:14D</c> in LO_SCSI gives <c>part:LO_SCSI/14D</c>).
        /// An empty owner stays empty.
        /// </summary>
        /// <param name="block">
        /// The block the drawing step comes from.
        /// </param>
        /// <param name="owner">
        /// The owner name in the block's own drawing.
        /// </param>
        /// <returns>
        /// The owner name on the plane.
        /// </returns>
        public static string Qualify(string block, string owner)
        {
            int colon = owner.IndexOf(':');
            if (owner.Length == 0 || colon < 0)
                return owner;
            return string.Concat(owner.AsSpan(0, colon + 1), block, "/", owner.AsSpan(colon + 1));
        }

        /// <summary>
        /// The instance names from the top level down to a block, along the same way
        /// <see cref="Areas"/> first reaches it (depth first, in instance order).
        /// </summary>
        /// <param name="root">
        /// The whole card.
        /// </param>
        /// <param name="block">
        /// The block's name.
        /// </param>
        /// <returns>
        /// The instance names, or null when no instance reaches the block.
        /// </returns>
        public static List<string>? PathTo(Netlist root, string block)
        {
            List<string> path = new();
            HashSet<string> seen = new(StringComparer.Ordinal);
            return Find(root, root.Instances, block, path, seen) ? path : null;
        }

        /// <summary>
        /// Draws the whole card on one plane.
        /// </summary>
        /// <param name="root">
        /// The whole card.
        /// </param>
        /// <param name="style">
        /// The symbol style.
        /// </param>
        /// <param name="options">
        /// The layout options; the page settings are ignored (each block is drawn whole).
        /// </param>
        /// <param name="hidden">
        /// Names of the blocks folded into a small box, or null to show every block.
        /// </param>
        /// <returns>
        /// The drawing; <see cref="SchematicDrawing.InstanceFrames"/> holds each block's frame
        /// by block name, <see cref="SchematicDrawing.Pins"/> each port end
        /// (<see cref="CardPortEnd.Key"/>), <see cref="SchematicDrawing.WireBranches"/> the wires
        /// between frames and <see cref="SchematicDrawing.NameTags"/> the signals with name tags.
        /// </returns>
        public static SchematicDrawing Build(Netlist root, SymbolStyle style, LayoutOptions options, ISet<string>? hidden)
            => Build(root, style, options, hidden, null);

        /// <summary>
        /// Draws the whole card on one plane, using again each block drawing kept in
        /// <paramref name="cache"/> whose block has not changed since; the wires between the
        /// frames are routed again every time. The result is the same as without a cache.
        /// </summary>
        /// <param name="root">
        /// The whole card.
        /// </param>
        /// <param name="style">
        /// The symbol style.
        /// </param>
        /// <param name="options">
        /// The layout options; the page settings are ignored (each block is drawn whole).
        /// </param>
        /// <param name="hidden">
        /// Names of the blocks folded into a small box, or null to show every block.
        /// </param>
        /// <param name="cache">
        /// The block drawings kept from the last plane, or null to lay out every block.
        /// </param>
        /// <returns>
        /// The drawing, as <see cref="Build(Netlist, SymbolStyle, LayoutOptions, ISet{string})"/> gives it.
        /// </returns>
        public static SchematicDrawing Build(Netlist root, SymbolStyle style, LayoutOptions options, ISet<string>? hidden, CardPlaneCache? cache)
        {
            cache?.BeginPlane();
            List<BlockDefinition> areas = Areas(root);
            Dictionary<string, List<CardPortEnd>> ends = new(StringComparer.Ordinal);
            List<CardSignal> signals = Collect(root, areas, ends, options.ShowSupplyPorts);
            LayoutOptions each = options.Copy();
            each.Pages = null;
            each.Page = 0;

            // draw each block on its own first, to know its size. A hidden block is measured
            // too: its slot keeps the full size, so folding it moves no other block.
            int count = areas.Count;
            SchematicDrawing?[] drawings = new SchematicDrawing?[count];
            double[] widths = new double[count];
            double[] heights = new double[count];
            double[] lefts = new double[count];
            double[] rights = new double[count];
            int[] rows = new int[count];
            SchematicDrawing?[] inner = new SchematicDrawing?[count];
            double zone = 0;
            for (int i = 0; i < count; i++)
            {
                SchematicDrawing d = cache != null ? cache.Get(root, areas[i], style, each) : SheetLayout.Build(Hierarchy.ViewOf(root, areas[i]), style, each);
                if (hidden == null || !hidden.Contains(areas[i].Name))
                    drawings[i] = d;
                List<CardPortEnd> list = ends[areas[i].Name];
                for (int k = 0; k < list.Count; k++)
                {
                    list[k].OnLeft = FixedLeft(list[k]);
                    zone = Math.Max(zone, TagLength(list[k].Signal, options.NameStyle));
                }
                inner[i] = d;
                Bands(list, options.NameStyle, out lefts[i], out rights[i], out rows[i]);
                widths[i] = OnGrid(lefts[i] + d.Width + rights[i]);
                heights[i] = OnGrid(Math.Max(d.Height + HeaderHeight, RowTop + (rows[i] * Pitch)));
            }

            // two stubs and two name tags face each other across the space between frames, with
            // room between them for the wires that run along it
            double gap = OnGrid(Math.Max(Gap, (2 * (Stub + zone)) + Channel));
            double[] xs = new double[count];
            double[] ys = new double[count];
            Place(root.Layout?.Blocks, areas, widths, heights, gap, xs, ys, out double planeWidth, out double planeHeight);

            // each port end on the side that faces the blocks it joins (owner, 2026-11-29), unless
            // the View menu setting asks for the fixed rule. The sides are chosen from the frames
            // placed with the fixed rule; the bands are then measured again and the frames placed
            // once more, so a frame whose bands changed width still keeps the gap.
            if (options.PlanePortsFacePartners && FaceTheirPartners(areas, ends, xs, widths))
            {
                for (int i = 0; i < count; i++)
                {
                    Bands(ends[areas[i].Name], options.NameStyle, out lefts[i], out rights[i], out rows[i]);
                    widths[i] = OnGrid(lefts[i] + inner[i]!.Width + rights[i]);
                    heights[i] = OnGrid(Math.Max(inner[i]!.Height + HeaderHeight, RowTop + (rows[i] * Pitch)));
                }
                Place(root.Layout?.Blocks, areas, widths, heights, gap, xs, ys, out planeWidth, out planeHeight);
            }

            SchematicDrawing plane = new(planeWidth, planeHeight) { NameStyle = options.NameStyle };
            for (int i = 0; i < count; i++)
            {
                string name = areas[i].Name;
                string owner = "block:" + name;
                SchematicDrawing? d = drawings[i];
                double w = widths[i], h = heights[i];
                if (d == null)
                {
                    // folded: the two port bands with a narrow middle, and room for the name
                    double title = SheetLayout.TextWidth(name, "", NameFont) + SwitchSize + 24;
                    w = Math.Min(w, OnGrid(Math.Max(title, lefts[i] + FoldMiddle + rights[i])));
                    h = Math.Min(h, OnGrid(Math.Max(HeaderHeight + 12, RowTop + (rows[i] * Pitch))));
                }
                plane.InstanceFrames[name] = new PartFrame(xs[i], ys[i], w, h);
                plane.Items.Add(new DrawItem { Kind = DrawKind.GroupStart, Owner = owner });
                plane.Items.Add(new DrawItem
                {
                    Kind = DrawKind.Rect, Role = DrawRole.PartOutline, Confidence = Confidence.Read, Owner = owner,
                    X1 = xs[i], Y1 = ys[i], X2 = w, Y2 = h, Dashed = d == null,
                });
                plane.Items.Add(new DrawItem
                {
                    Kind = DrawKind.Rect, Role = DrawRole.BlockHeader, Confidence = Confidence.Read, Owner = owner,
                    X1 = xs[i], Y1 = ys[i], X2 = w, Y2 = HeaderHeight,
                });
                plane.Items.Add(new DrawItem
                {
                    Kind = DrawKind.Text, Role = DrawRole.PartLabel, Confidence = Confidence.Read, Owner = owner,
                    X1 = xs[i] + 8, Y1 = ys[i] + HeaderHeight - 7, Text = name, FontSize = NameFont, Bold = true,
                });
                plane.Items.Add(new DrawItem { Kind = DrawKind.GroupEnd, Owner = owner });
                AddSwitch(plane, name, xs[i] + w - SwitchSize - 5, ys[i] + ((HeaderHeight - SwitchSize) / 2), d != null);
                AddPorts(plane, ends[name], xs[i], ys[i], w, options.NameStyle, options.ShowPortArrows);
                if (d != null)
                    AddShifted(plane, d, name, xs[i] + lefts[i], ys[i] + HeaderHeight);
            }
            Join(plane, signals, options.NameStyle);
            return plane;
        }

        /// <summary>
        /// The card signals and every port end, in block order and port order; the ends of each
        /// block also go into <paramref name="byBlock"/>.
        /// </summary>
        // supplyPorts false: a port whose signals are all supply lines on the level they come
        // from gets no end on the plane (the "show supply ports" setting); the sheet keeps it
        private static List<CardSignal> Collect(Netlist root, List<BlockDefinition> areas, Dictionary<string, List<CardPortEnd>> byBlock, bool supplyPorts)
        {
            List<CardSignal> signals = new();
            Dictionary<string, CardSignal> byKey = new(StringComparer.Ordinal);
            // the instance path of each block on the plane: a flat pin under one of them is drawn
            List<string> drawnPaths = new();
            for (int a = 0; a < areas.Count; a++)
            {
                BlockDefinition block = areas[a];
                List<CardPortEnd> list = new();
                byBlock[block.Name] = list;
                List<string>? path = PathTo(root, block.Name);
                if (path == null)
                    continue;
                drawnPaths.Add(string.Join("/", path) + "/");

                // the levels from the top down to the block: their signals, instances and blocks
                int depth = path.Count;
                List<Net>[] nets = new List<Net>[depth + 1];
                List<BlockInstance>?[] instances = new List<BlockInstance>?[depth + 1];
                BlockDefinition?[] blocks = new BlockDefinition?[depth + 1];
                nets[0] = root.Nets;
                instances[0] = root.Instances;
                for (int d = 1; d <= depth; d++)
                {
                    BlockInstance inst = Hierarchy.FindInstance(instances[d - 1], path[d - 1])!;
                    BlockDefinition b = Hierarchy.FindBlock(root, inst.Block)!;
                    blocks[d] = b;
                    nets[d] = b.Nets;
                    instances[d] = b.Instances;
                }

                for (int p = 0; p < block.Ports.Count; p++)
                {
                    BlockPort port = block.Ports[p];
                    if (!supplyPorts && AllSupply(path, nets, instances, blocks, block, port))
                        continue;
                    for (int k = 0; k < port.Signals.Count; k++)
                    {
                        Net? inner = NetlistReader.FindNet(block.Nets, port.Signals[k]);
                        if (inner == null)
                            continue;
                        Net top = Up(path, nets, instances, blocks, port.Name, k, inner, out int level);
                        string prefix = level == 0 ? "" : string.Join("/", path.GetRange(0, level)) + "/";
                        string key = prefix + SheetLayout.NetKey(top);
                        if (!byKey.TryGetValue(key, out CardSignal? signal))
                        {
                            signal = new CardSignal { Key = key, Path = path.GetRange(0, level), Net = top };
                            byKey[key] = signal;
                            signals.Add(signal);
                        }
                        CardPortEnd end = new() { Block = block.Name, Port = port, Member = k, Inner = inner, Signal = signal };
                        signal.Ends.Add(end);
                        list.Add(end);
                    }
                }
            }

            // does a card signal go anywhere that is not drawn on the plane? The flattened card
            // names each signal as the card signal's key does (docs/FORMAT.md, "The flattened
            // netlist") and lists every pin it reaches
            Netlist flat = Hierarchy.Flatten(root);
            for (int i = 0; i < flat.Nets.Count; i++)
            {
                if (!byKey.TryGetValue(SheetLayout.NetKey(flat.Nets[i]), out CardSignal? signal))
                    continue;
                List<PinReference> pins = flat.Nets[i].Pins;
                for (int k = 0; k < pins.Count && !signal.Elsewhere; k++)
                    signal.Elsewhere = !UnderAny(pins[k].At, drawnPaths);
            }
            TagPrefixes(signals);
            return signals;
        }

        // the shortest end of each signal's instance path that tells its name tag from every
        // other card signal of the same name and level
        private static void TagPrefixes(List<CardSignal> signals)
        {
            for (int s = 0; s < signals.Count; s++)
            {
                CardSignal me = signals[s];
                string key = SheetLayout.NetKey(me.Net);
                for (int n = 0; n <= me.Path.Count; n++)
                {
                    string mine = Suffix(me.Path, n);
                    bool clash = false;
                    for (int o = 0; o < signals.Count && !clash; o++)
                        clash = o != s && SheetLayout.NetKey(signals[o].Net) == key && Suffix(signals[o].Path, n) == mine;
                    me.TagPrefix = mine;
                    if (!clash)
                        break;
                }
            }
        }

        // the last n instance names of a path, each with a slash after it (all of it when shorter)
        private static string Suffix(List<string> path, int n)
        {
            int from = Math.Max(0, path.Count - n);
            string text = "";
            for (int i = from; i < path.Count; i++)
                text += path[i] + "/";
            return text;
        }

        // follows a port signal up through the instance connections to the highest level it
        // reaches; level gets that level's depth (0 = the top level)
        private static Net Up(List<string> path, List<Net>[] nets, List<BlockInstance>?[] instances, BlockDefinition?[] blocks,
            string port, int member, Net net, out int level)
        {
            level = path.Count;
            while (level > 0)
            {
                BlockInstance? inst = Hierarchy.FindInstance(instances[level - 1], path[level - 1]);
                PortConnection? pc = null;
                for (int c = 0; inst?.Connections != null && c < inst.Connections.Count && pc == null; c++)
                {
                    if (inst.Connections[c].Port == port)
                        pc = inst.Connections[c];
                }
                // the port is not connected above: the signal stays on its level
                if (pc == null || member >= pc.Nets.Count)
                    return net;
                Net? outer = NetlistReader.FindNet(nets[level - 1], pc.Nets[member]);
                if (outer == null)
                    return net;
                level--;
                net = outer;
                if (level == 0)
                    return net;
                // is it a port signal of its own level too? Then it goes up once more
                BlockDefinition b = blocks[level]!;
                bool more = false;
                for (int q = 0; q < b.Ports.Count && !more; q++)
                {
                    for (int s = 0; s < b.Ports[q].Signals.Count && !more; s++)
                    {
                        if (NetlistReader.FindNet(b.Nets, b.Ports[q].Signals[s]) == net)
                        {
                            port = b.Ports[q].Name;
                            member = s;
                            more = true;
                        }
                    }
                }
                if (!more)
                    return net;
            }
            return net;
        }

        // a flat pin is drawn on the plane when it is under the instance path of a drawn block
        private static bool UnderAny(string at, List<string> paths)
        {
            for (int i = 0; i < paths.Count; i++)
            {
                if (at.StartsWith(paths[i], StringComparison.Ordinal))
                    return true;
            }
            return false;
        }

        // puts every frame: those in layout.blocks at their place, the rest packed in rows round
        // them, about as wide as the plane is tall, never on or nearer than gap to a placed frame
        private static void Place(List<BlockOffset>? offsets, List<BlockDefinition> areas, double[] widths, double[] heights, double gap,
            double[] xs, double[] ys, out double planeWidth, out double planeHeight)
        {
            int count = areas.Count;
            bool[] fixedHere = new bool[count];
            double total = 0;
            for (int i = 0; i < count; i++)
            {
                total += (widths[i] + gap) * (heights[i] + gap);
                for (int k = 0; offsets != null && k < offsets.Count; k++)
                {
                    if (offsets[k].Block == areas[i].Name)
                    {
                        // the stored place is in mm from the plane's top left (docs/FORMAT.md)
                        xs[i] = offsets[k].X * SheetLayout.UnitsPerMm;
                        ys[i] = offsets[k].Y * SheetLayout.UnitsPerMm;
                        fixedHere[i] = true;
                    }
                }
            }
            double rowLimit = Math.Max(800, Math.Sqrt(total) * 1.4);
            double x = gap, y = gap, rowHeight = 0;
            for (int i = 0; i < count; i++)
            {
                if (fixedHere[i])
                    continue;
                while (true)
                {
                    if (x > gap && x + widths[i] > rowLimit)
                    {
                        x = gap;
                        // a new row; an empty row still goes down by the gap, so a fixed frame in
                        // the way is passed
                        y += rowHeight + gap;
                        rowHeight = 0;
                    }
                    int hit = FirstInTheWay(fixedHere, xs, ys, widths, heights, gap, x, y, widths[i], heights[i]);
                    if (hit < 0)
                        break;
                    x = xs[hit] + widths[hit] + gap;
                }
                xs[i] = x;
                ys[i] = y;
                x += widths[i] + gap;
                rowHeight = Math.Max(rowHeight, heights[i]);
            }
            planeWidth = gap;
            planeHeight = gap;
            for (int i = 0; i < count; i++)
            {
                planeWidth = Math.Max(planeWidth, xs[i] + widths[i] + gap);
                planeHeight = Math.Max(planeHeight, ys[i] + heights[i] + gap);
            }
        }

        // the first fixed frame that a frame at (x, y) would lie on or come nearer than gap to
        private static int FirstInTheWay(bool[] fixedHere, double[] xs, double[] ys, double[] widths, double[] heights, double gap,
            double x, double y, double w, double h)
        {
            for (int k = 0; k < fixedHere.Length; k++)
            {
                if (fixedHere[k] && x < xs[k] + widths[k] + gap && xs[k] < x + w + gap && y < ys[k] + heights[k] + gap && ys[k] < y + h + gap)
                    return k;
            }
            return -1;
        }

        // the port rows of one frame: the name inside the band, the stub out to the port end
        // true when every signal of the port is a supply line where it comes from (a port with
        // no signal found is not a supply port)
        private static bool AllSupply(List<string> path, List<Net>[] nets, List<BlockInstance>?[] instances, BlockDefinition?[] blocks, BlockDefinition block, BlockPort port)
        {
            bool any = false;
            for (int k = 0; k < port.Signals.Count; k++)
            {
                Net? inner = NetlistReader.FindNet(block.Nets, port.Signals[k]);
                if (inner == null)
                    continue;
                Net top = Up(path, nets, instances, blocks, port.Name, k, inner, out _);
                if (!SheetLayout.IsSupplyNet(top))
                    return false;
                any = true;
            }
            return any;
        }

        private static void AddPorts(SchematicDrawing plane, List<CardPortEnd> ends, double left, double top, double width, SignalNameStyle style, bool arrows)
        {
            int leftRow = 0, rightRow = 0;
            for (int i = 0; i < ends.Count; i++)
            {
                CardPortEnd e = ends[i];
                bool onLeft = IsLeft(e);
                int row = onLeft ? leftRow++ : rightRow++;
                double y = OnGrid(top + RowTop + (row * Pitch));
                double edge = onLeft ? left : left + width;
                double end = onLeft ? OnGrid(left - Stub) : OnGrid(left + width + Stub);
                string owner = "net:" + e.Signal.Key;
                plane.Items.Add(new DrawItem
                {
                    Kind = DrawKind.Line, Role = DrawRole.PinLine, Confidence = Confidence.Read, Owner = owner,
                    X1 = edge, Y1 = y, X2 = end, Y2 = y,
                });
                plane.Items.Add(new DrawItem
                {
                    Kind = DrawKind.Text, Role = DrawRole.PinName, Confidence = Confidence.Read, Owner = owner,
                    X1 = onLeft ? left + 6 : left + width - 6, Y1 = y + 3, Text = RowText(e, style), FontSize = PortFont,
                    Anchor = onLeft ? TextAnchor.Start : TextAnchor.End,
                });
                // the direction mark on the stub: into the frame for an input, out of it for an
                // output, both for both ways; the same in both symbol styles
                if (arrows)
                    SheetLayout.PortArrow(plane, owner, e.Port.Direction, edge, y, end, y);
                plane.Pins[e.Key] = new DrawPoint(end, y);
            }
        }

        // the wires between the frames, and the name tags where there is no wire (the rule is in
        // the class remarks)
        private static void Join(SchematicDrawing plane, List<CardSignal> signals, SignalNameStyle style)
        {
            WireRouter router = new(plane.Width, plane.Height);
            // dictionaries with string keys have no index to walk, so foreach is used here
            foreach (KeyValuePair<string, PartFrame> f in plane.InstanceFrames)
                router.Block(f.Value.X, f.Value.Y, f.Value.X + f.Value.Width, f.Value.Y + f.Value.Height);

            // keep each end's stub and tag room for its own signal
            for (int s = 0; s < signals.Count; s++)
            {
                double room = TagLength(signals[s], style);
                for (int e = 0; e < signals[s].Ends.Count; e++)
                    Room(plane, router, signals[s].Ends[e], room, s + 1, true);
            }

            // the signals with two or more ends, shortest first
            List<int> order = new();
            List<double> spans = new();
            for (int s = 0; s < signals.Count; s++)
            {
                if (signals[s].Ends.Count < 2)
                {
                    if (signals[s].Ends.Count == 1 && signals[s].Elsewhere)
                        plane.NameTags[signals[s].Key] = TagOffPlane;
                    continue;
                }
                order.Add(s);
                spans.Add(Span(plane, signals[s]));
            }
            int[] byLength = order.ToArray();
            double[] lengths = spans.ToArray();
            Array.Sort(lengths, byLength);

            List<DrawPoint> pins = new();
            List<int> outward = new();
            List<double[]> segments = new();
            List<DrawPoint> junctions = new();
            for (int i = 0; i < byLength.Length; i++)
            {
                CardSignal signal = signals[byLength[i]];
                if (lengths[i] > LongHop)
                {
                    plane.NameTags[signal.Key] = TagLongHop;
                    continue;
                }
                pins.Clear();
                outward.Clear();
                for (int e = 0; e < signal.Ends.Count; e++)
                {
                    pins.Add(plane.Pins[signal.Ends[e].Key]);
                    outward.Add(IsLeft(signal.Ends[e]) ? -1 : 1);
                }
                if (!router.Route(byLength[i] + 1, pins, outward, Reach, segments, junctions))
                {
                    plane.NameTags[signal.Key] = TagNoRoute;
                    continue;
                }
                AddWire(plane, signal.Key, segments, junctions);
                // wired: its tag room is not needed, other wires may use what the wire left free
                double room = TagLength(signal, style);
                for (int e = 0; e < signal.Ends.Count; e++)
                    Room(plane, router, signal.Ends[e], room, 0, false);
            }

            for (int s = 0; s < signals.Count; s++)
            {
                if (!plane.NameTags.ContainsKey(signals[s].Key))
                    continue;
                for (int e = 0; e < signals[s].Ends.Count; e++)
                    AddTag(plane, signals[s].Ends[e], style);
            }
        }

        // keeps (or gives back) the stub and tag room beside one port end, on the end's row line
        private static void Room(SchematicDrawing plane, WireRouter router, CardPortEnd e, double room, int net, bool keep)
        {
            DrawPoint p = plane.Pins[e.Key];
            // from the cell just outside the frame edge out to the far end of the tag
            double near = IsLeft(e) ? p.X + Stub - WireRouter.Step : p.X - Stub + WireRouter.Step;
            double far = IsLeft(e) ? p.X - room : p.X + room;
            double l = Math.Min(near, far), r = Math.Max(near, far);
            if (keep)
                router.Reserve(l, p.Y - 1, r, p.Y + 1, net);
            else
                router.Release(l, p.Y - 1, r, p.Y + 1);
        }

        // the width plus the height of the box round a signal's port ends
        private static double Span(SchematicDrawing plane, CardSignal signal)
        {
            DrawPoint first = plane.Pins[signal.Ends[0].Key];
            double l = first.X, r = first.X, t = first.Y, b = first.Y;
            for (int e = 1; e < signal.Ends.Count; e++)
            {
                DrawPoint p = plane.Pins[signal.Ends[e].Key];
                l = Math.Min(l, p.X);
                r = Math.Max(r, p.X);
                t = Math.Min(t, p.Y);
                b = Math.Max(b, p.Y);
            }
            return (r - l) + (b - t);
        }

        private static void AddWire(SchematicDrawing plane, string key, List<double[]> segments, List<DrawPoint> junctions)
        {
            plane.WireBranches[key] = WireRouter.Branches(segments);
            string owner = "net:" + key;
            for (int s = 0; s < segments.Count; s++)
            {
                double[] g = segments[s];
                plane.Items.Add(new DrawItem
                {
                    Kind = DrawKind.Line, Role = DrawRole.Wire, Confidence = Confidence.Read, Owner = owner,
                    X1 = g[0], Y1 = g[1], X2 = g[2], Y2 = g[3],
                });
            }
            for (int s = 0; s < junctions.Count; s++)
            {
                plane.Items.Add(new DrawItem
                {
                    Kind = DrawKind.Circle, Role = DrawRole.Junction, Confidence = Confidence.Read, Owner = owner,
                    X1 = junctions[s].X, Y1 = junctions[s].Y, X2 = LineWidths.JunctionRadius,
                });
            }
        }

        // a name tag at a port end: the ND net-label diamond and the card signal's name, outwards
        private static void AddTag(SchematicDrawing plane, CardPortEnd e, SignalNameStyle style)
        {
            DrawPoint p = plane.Pins[e.Key];
            double side = IsLeft(e) ? -1 : 1;
            double x = p.X + (side * TagOffset), y = p.Y, half = Diamond / 2;
            string owner = "net:" + e.Signal.Key;
            plane.Items.Add(new DrawItem
            {
                Kind = DrawKind.Path, Role = DrawRole.NetLabel, Confidence = Confidence.Read, Owner = owner,
                Path = new[]
                {
                    new PathSegment(PathOp.MoveTo, x, y),
                    new PathSegment(PathOp.LineTo, x + (side * half), y - half),
                    new PathSegment(PathOp.LineTo, x + (side * Diamond), y),
                    new PathSegment(PathOp.LineTo, x + (side * half), y + half),
                    new PathSegment(PathOp.Close, x, y),
                },
            });
            plane.Items.Add(new DrawItem
            {
                Kind = DrawKind.Line, Role = DrawRole.PinLine, Confidence = Confidence.Read, Owner = owner,
                X1 = p.X, Y1 = y, X2 = x, Y2 = y,
            });
            string text = TagText(e.Signal, style, out string sub);
            double width = SheetLayout.TextWidth(text, sub, SheetLayout.SignalFont);
            // written from its left edge on both sides, as SheetLayout writes a net label
            double tx = side < 0 ? x - Diamond - 3 - width : x + Diamond + 3;
            plane.Items.Add(new DrawItem
            {
                Kind = DrawKind.Text, Role = DrawRole.SignalName, Confidence = Confidence.Read, Owner = owner,
                X1 = tx, Y1 = y + 3, Text = text, Subscript = sub, FontSize = SheetLayout.SignalFont,
            });
        }

        // the name a tag shows: the signal's name in the sheet's style, with as much of its
        // instance path in front as tells it from another card signal of the same name
        private static string TagText(CardSignal signal, SignalNameStyle style, out string subscript)
        {
            return signal.TagPrefix + SignalNames.Format(signal.Net.Name, signal.Net.Active, style, out subscript);
        }

        // how far a name tag reaches out from its port end
        private static double TagLength(CardSignal signal, SignalNameStyle style)
        {
            string text = TagText(signal, style, out string sub);
            return TagOffset + Diamond + 3 + SheetLayout.TextWidth(text, sub, SheetLayout.SignalFont);
        }

        // the text of a port row: the port's name, and for a bus port also the signal's name
        private static string RowText(CardPortEnd e, SignalNameStyle style)
        {
            if (e.Port.Signals.Count == 1)
                return e.Port.Name;
            return e.Port.Name + " " + SignalNames.Format(e.Inner.Name, e.Inner.Active, style, out _);
        }

        // the edge the plane chose for the end (see FaceTheirPartners)
        private static bool IsLeft(CardPortEnd e) => e.OnLeft;

        // the fixed rule: inputs on the left edge; outputs and both-ways ports on the right
        private static bool FixedLeft(CardPortEnd e) => e.Port.Direction == PortDirection.Input;

        // Each port end goes on the edge that faces the blocks it connects to: left when the
        // middle of the other ends' frames lies left of its own frame's middle, else right. An
        // end with no partner on the plane keeps the fixed rule. Returns true when any end
        // changed side.
        private static bool FaceTheirPartners(List<BlockDefinition> areas, Dictionary<string, List<CardPortEnd>> ends, double[] xs, double[] widths)
        {
            Dictionary<string, int> index = new(StringComparer.Ordinal);
            for (int i = 0; i < areas.Count; i++)
                index[areas[i].Name] = i;
            bool changed = false;
            for (int i = 0; i < areas.Count; i++)
            {
                List<CardPortEnd> list = ends[areas[i].Name];
                double mine = xs[i] + (widths[i] / 2);
                for (int k = 0; k < list.Count; k++)
                {
                    CardPortEnd e = list[k];
                    double sum = 0;
                    int n = 0;
                    for (int o = 0; o < e.Signal.Ends.Count; o++)
                    {
                        CardPortEnd other = e.Signal.Ends[o];
                        if (other.Block == e.Block || !index.TryGetValue(other.Block, out int j))
                            continue;
                        sum += xs[j] + (widths[j] / 2);
                        n++;
                    }
                    if (n == 0)
                        continue;
                    bool left = sum / n < mine;
                    if (left != e.OnLeft)
                    {
                        e.OnLeft = left;
                        changed = true;
                    }
                }
            }
            return changed;
        }

        // the widths of a frame's two port bands and its number of rows
        private static void Bands(List<CardPortEnd> list, SignalNameStyle style, out double lefts, out double rights, out int rows)
        {
            int left = 0, right = 0;
            lefts = 0;
            rights = 0;
            for (int k = 0; k < list.Count; k++)
            {
                double w = SheetLayout.TextWidth(RowText(list[k], style), "", PortFont);
                if (IsLeft(list[k]))
                {
                    left++;
                    lefts = Math.Max(lefts, w);
                }
                else
                {
                    right++;
                    rights = Math.Max(rights, w);
                }
            }
            lefts = OnGrid(lefts + 12);
            rights = OnGrid(rights + 12);
            rows = Math.Max(left, right);
        }

        // a length or place rounded to the routing grid
        private static double OnGrid(double v) => Math.Round(v / WireRouter.Step) * WireRouter.Step;

        // the blocks below one level, depth first; a block with chips is an area
        private static void Walk(Netlist root, List<BlockInstance>? instances, List<BlockDefinition> found, HashSet<string> seen)
        {
            if (instances == null)
                return;
            for (int i = 0; i < instances.Count; i++)
            {
                BlockDefinition? b = Hierarchy.FindBlock(root, instances[i].Block);
                if (b == null || !seen.Add(b.Name))
                    continue;
                if (b.Parts.Count > 0)
                    found.Add(b);
                Walk(root, b.Instances, found, seen);
            }
        }

        // the same walk as Walk, keeping the instance names on the way down to the block
        private static bool Find(Netlist root, List<BlockInstance>? instances, string block, List<string> path, HashSet<string> seen)
        {
            if (instances == null)
                return false;
            for (int i = 0; i < instances.Count; i++)
            {
                BlockDefinition? b = Hierarchy.FindBlock(root, instances[i].Block);
                if (b == null || !seen.Add(b.Name))
                    continue;
                path.Add(instances[i].Name);
                if (b.Name == block || Find(root, b.Instances, block, path, seen))
                    return true;
                path.RemoveAt(path.Count - 1);
            }
            return false;
        }

        // the on/off switch in a frame's corner: a box with a tick (shown) or a dash (hidden);
        // the mark is a text so a click anywhere on it finds the switch before the header
        private static void AddSwitch(SchematicDrawing plane, string block, double left, double top, bool shown)
        {
            string owner = SwitchOwner + block;
            plane.Items.Add(new DrawItem
            {
                Kind = DrawKind.Rect, Role = DrawRole.Symbol, Confidence = Confidence.Read, Owner = owner,
                X1 = left, Y1 = top, X2 = SwitchSize, Y2 = SwitchSize,
            });
            plane.Items.Add(new DrawItem
            {
                Kind = DrawKind.Text, Role = DrawRole.PartLabel, Confidence = Confidence.Read, Owner = owner,
                X1 = left + (SwitchSize / 2), Y1 = top + SwitchSize - 4, Text = shown ? "✓" : "–",
                FontSize = SwitchSize - 2, Bold = true, Anchor = TextAnchor.Middle,
            });
        }

        // one block's drawing moved by (dx, dy): its steps (without its own title line), its pin
        // points and its frames. Every owner and every key gets the block's name (BLOCK/key), so
        // a chip whose gates are drawn in two blocks (14D on card 3207) is two things here.
        private static void AddShifted(SchematicDrawing plane, SchematicDrawing d, string block, double dx, double dy)
        {
            for (int i = 0; i < d.Items.Count; i++)
            {
                DrawItem it = d.Items[i];
                if (it.Role == DrawRole.Title)
                    continue;
                DrawItem c = it.Clone();
                c.Owner = Qualify(block, c.Owner);
                c.X1 += dx;
                c.Y1 += dy;
                // a line's second point is a point; a rectangle's is its size, a circle's its radius
                if (c.Kind == DrawKind.Line)
                {
                    c.X2 += dx;
                    c.Y2 += dy;
                }
                if (c.Path != null)
                {
                    PathSegment[] moved = new PathSegment[c.Path.Length];
                    for (int k = 0; k < moved.Length; k++)
                    {
                        PathSegment s = c.Path[k];
                        // only a curve's CX, CY is a point; an arc's CX is its radius and stays
                        moved[k] = s.Op == PathOp.QuadTo
                            ? new PathSegment(s.Op, s.X + dx, s.Y + dy, s.CX + dx, s.CY + dy)
                            : new PathSegment(s.Op, s.X + dx, s.Y + dy, s.CX, s.CY);
                    }
                    c.Path = moved;
                }
                plane.Items.Add(c);
            }
            // dictionaries with string keys have no index to walk, so foreach is used here
            foreach (KeyValuePair<string, DrawPoint> p in d.Pins)
            {
                plane.Pins[block + "/" + p.Key] = new DrawPoint(p.Value.X + dx, p.Value.Y + dy);
            }
            foreach (KeyValuePair<string, PartFrame> f in d.Frames)
            {
                plane.Frames[block + "/" + f.Key] = new PartFrame(f.Value.X + dx, f.Value.Y + dy, f.Value.Width, f.Value.Height);
            }
            foreach (KeyValuePair<string, PartFrame> f in d.ConnectorFrames)
            {
                plane.ConnectorFrames[block + "/" + f.Key] = new PartFrame(f.Value.X + dx, f.Value.Y + dy, f.Value.Width, f.Value.Height);
            }
        }
    }
}
