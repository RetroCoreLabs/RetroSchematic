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
    /// Which symbol set the sheet is drawn with.
    /// </summary>
    public enum SymbolStyle
    {
        /// <summary>
        /// Norsk Data's own symbols, from ND-13.003.01 "Circuit Diagram Symbols" (July 1976):
        /// a plain box is NAND, a box with an X is NOR, a box with a diagonal and a small
        /// triangle is an inverter, a NAND box followed by the inverter's triangle is AND.
        /// </summary>
        NorskData,

        /// <summary>
        /// The usual distinctive-shape symbols (IEEE Std 91 shapes).
        /// </summary>
        Modern,
    }

    /// <summary>
    /// What the layout shows besides the parts, gates and wires.
    /// </summary>
    public sealed class LayoutOptions
    {
        /// <summary>
        /// Write the small pin number beside each pin line.
        /// </summary>
        public bool ShowPinNumbers { get; set; } = true;

        /// <summary>
        /// Write the board position (13D) in front of the chip type on each part label.
        /// </summary>
        public bool ShowBoardPositions { get; set; } = true;

        /// <summary>
        /// The chip catalogue, used to draw every pin of a chip that has no gates; null draws only
        /// the pins that are on a signal.
        /// </summary>
        public ChipCatalog? Catalog { get; set; }

        /// <summary>
        /// Draw an arrow on every port pin of an instance box: into the box for an input, out
        /// for an output, both ways for an inout.
        /// </summary>
        public bool ShowPortArrows { get; set; } = true;

        /// <summary>
        /// Draw the sheet's virtual buses. Off draws every bus member with its own wires and
        /// name tags as if there were no bus; the sheet keeps its buses either way, this only
        /// changes the picture.
        /// </summary>
        public bool ShowBuses { get; set; } = true;

        /// <summary>
        /// On the whole-card plane, put each block port on the frame edge that faces the blocks
        /// it joins (the default). Off uses the fixed rule: inputs left, the others right.
        /// </summary>
        public bool PlanePortsFacePartners { get; set; } = true;

        /// <summary>
        /// Draw the ports of a block that carry only supply lines (GND, +5V, H and other
        /// supplies) on its instance box and on the whole-card plane (the default). Off leaves
        /// those ports out of the drawing only: the block keeps them, and every connection stays
        /// as it is in the sheet.
        /// </summary>
        public bool ShowSupplyPorts { get; set; } = true;

        /// <summary>
        /// The factor every line width is drawn with (the "Line width" setting; 1 = normal).
        /// It changes only how thick lines are, never where anything goes.
        /// </summary>
        public double LineScale { get; set; } = 1;

        /// <summary>
        /// How active-low and active-high signal names are written (default: /NAME).
        /// </summary>
        public SignalNameStyle NameStyle { get; set; } = SignalNames.Default;

        /// <summary>
        /// The bus-signal catalogue for the sheet's bus. Filled by the layout from the chip
        /// catalogue's folder and kept here, so it is read once, not on every drawing.
        /// </summary>
        public BusCatalog? BusSignals { get; set; }

        /// <summary>
        /// The connector catalogue for the sheet's bus; filled and kept like
        /// <see cref="BusSignals"/>.
        /// </summary>
        public ConnectorCatalog? ConnectorTypes { get; set; }

        /// <summary>
        /// The card's drawn pages (format version 3), or null to draw the whole card on one
        /// page. Used only for a level with pages (the top level of a card that has them).
        /// </summary>
        public PageSet? Pages { get; set; }

        /// <summary>
        /// Which of <see cref="Pages"/> to draw (0 = first).
        /// </summary>
        public int Page { get; set; }

        /// <summary>
        /// A copy of these options (the catalogues and other objects are shared, not copied).
        /// </summary>
        /// <returns>
        /// The copy.
        /// </returns>
        public LayoutOptions Copy() => (LayoutOptions)MemberwiseClone();
    }

    /// <summary>
    /// Lays a netlist sheet out as a <see cref="SchematicDrawing"/>, the way the ND drawings do it.
    /// - A chip is a frame round its gate symbols, stacked one under the other.
    /// Every pin is a short line out of the frame; its number is written on that line. A chip with
    /// no gates read is drawn as a box with its pins on two sides (DIP order) and the datasheet pin
    /// names inside.
    /// - A chip sits at its board position (column number, row letter) on a grid
    /// whose columns and rows are as wide as the largest chip in them, with room between them for
    /// wires. A chip with a hand-set <c>position</c> (or whose gates all have one) sits there instead,
    /// pushed down if it would cover another.
    /// - THE WIRE RULE. A signal is drawn as a wire only when it is short and
    /// local: every one of its pins is drawn on this sheet (none on the backplane or front
    /// connector), it has at most <see cref="MaxWiredPins"/> pins, and its pins all lie within
    /// <see cref="WireReach"/> drawing units of each other across and down. Every other signal,
    /// and a short one the router cannot lay, gets at each pin a short stub ending in the ND
    /// net-label diamond with the signal's name and its 0/1 subscript.
    /// - Wires are laid by <see cref="WireRouter"/> on a grid, round every chip
    /// and gate frame, every text, and the room kept for every label, so a wire never crosses a
    /// chip, never runs on top of another wire, and no text overlaps another.
    /// </summary>
    public static partial class SheetLayout
    {
        /// <summary>
        /// Drawing units per millimetre of a measured position. One millimetre is one router grid step.
        /// </summary>
        public const double UnitsPerMm = WireRouter.Step;

        /// <summary>
        /// The empty border round the sheet, in drawing units.
        /// </summary>
        public const double Margin = 48;

        /// <summary>
        /// A signal with more pins than this is never drawn as a wire.
        /// </summary>
        public static int MaxWiredPins => RetroSchematic.Model.ToolSettings.Current.MaxWiredPins; // settings file, layout.maxWiredPins (default 6)

        /// <summary>
        /// A signal whose pins spread further than this (drawing units, across or down) is never
        /// drawn as a wire.
        /// </summary>
        public static double WireReach => RetroSchematic.Model.ToolSettings.Current.WireReach; // settings file, layout.wireReach (default 420)

        /// <summary>
        /// Font size of signal names.
        /// </summary>
        public const double SignalFont = 9;

        /// <summary>
        /// Font size of the sheet's title line.
        /// </summary>
        public const double TitleFont = 16;

        private const double PinFont = 7;
        private const double LabelFont = 10;
        private const double GateWidth = 36;
        private const double AndTail = 12;
        private const double PinPitch = 12;
        private const double PinOut = 12;
        private const double FramePad = 6;
        private const double GateGap = 24;
        private const double Diamond = 8;
        private const double LabelOffset = 3;
        private const double PartGap = 48;

        // the modern AND-OR-INVERT is two AND shapes in front of a NOR, so it is wider
        private const double AoiExtra = 20;

        /// <summary>
        /// The radius of the small ring at a pin end.
        /// </summary>
        public const double PinDotRadius = 2;
        private const double CharWidth = 0.6;

        /// <summary>
        /// Lay out a whole sheet with pin numbers and board positions shown.
        /// </summary>
        /// <param name="netlist">
        /// The sheet.
        /// </param>
        /// <param name="style">
        /// ND 1976 or modern symbols.
        /// </param>
        /// <returns>
        /// The sheet as drawing steps.
        /// </returns>
        public static SchematicDrawing Build(Netlist netlist, SymbolStyle style) => Build(netlist, style, new LayoutOptions());

        /// <summary>
        /// Lay out a whole sheet.
        /// </summary>
        /// <param name="netlist">
        /// The sheet.
        /// </param>
        /// <param name="style">
        /// ND 1976 or modern symbols.
        /// </param>
        /// <param name="options">
        /// What to show.
        /// </param>
        /// <returns>
        /// The sheet as drawing steps.
        /// </returns>
        public static SchematicDrawing Build(Netlist netlist, SymbolStyle style, LayoutOptions options)
        {
            // an instance's port ends take part in the drawing as pins of their signals; a copy
            // of the sheet carries them, so the sheet itself is never changed
            netlist = WithPortEnds(netlist, options.ShowSupplyPorts);
            // a card with pages: only the parts, connector boxes and instances of one drawn page;
            // the signals stay card-wide (docs/FORMAT.md, "Format version 3: pages")
            PageSet? pages = options.Pages;
            int pageNo = options.Page;
            bool paged = pages != null && CardPages.HasPages(netlist) && pageNo >= 0 && pageNo < pages.Pages.Count;
            if (paged)
                netlist = PageView(netlist, pages!.Pages[pageNo]);
            Dictionary<string, Net> netByPin = new(StringComparer.Ordinal);
            Dictionary<string, PinReference> pinRef = new(StringComparer.Ordinal);
            for (int i = 0; i < netlist.Nets.Count; i++)
            {
                Net net = netlist.Nets[i];
                for (int j = 0; j < net.Pins.Count; j++)
                {
                    // a connector pin drawn on other pages only (each page's box has its own pins)
                    string owner = net.Pins[j].At.Substring(0, Math.Max(0, net.Pins[j].At.LastIndexOf('.')));
                    if (paged && ConnectorPins.IsConnector(owner) && !pages!.IsPinOn(net.Pins[j].At, pageNo))
                        continue;
                    netByPin[net.Pins[j].At] = net;
                    pinRef[net.Pins[j].At] = net.Pins[j];
                }
            }

            // 1. measure every chip
            PartPlan[] plans = new PartPlan[netlist.Parts.Count];
            for (int i = 0; i < plans.Length; i++)
            {
                plans[i] = Measure(netlist, netlist.Parts[i], style, options, netByPin);
                // a chip turned round by hand (parts[].turned) is drawn turned whatever the
                // layout would choose
                if (netlist.Parts[i].Turned == true && !PassiveParts.IsPassive(netlist.Parts[i].Type))
                    Mirror(plans[i]);
            }

            // 2. place them; a connector box that goes left of the chips moves the board grid
            // right by its room (chips placed by hand stay where they are)
            LoadBusCatalogues(netlist, options);
            List<ConnectorPlan> connectors = MeasureConnectors(netlist, netByPin, options);
            Place(netlist, plans, 0, style);
            double shift = 0;
            bool anyLeft = ChooseConnectorSides(connectors, plans, 0, options.NameStyle);
            if (anyLeft)
                shift = LeftConnectorRoom(connectors);
            // a chip whose line pins face away from their connector box is drawn turned round
            // (mirrored), so its wires to the box do not loop round it (2A50's 75150 drivers)
            bool turned = FaceConnectors(plans, connectors, shift);
            if (anyLeft || turned)
                Place(netlist, plans, shift, style);
            double right = 400, bottom = 200;
            for (int i = 0; i < plans.Length; i++)
            {
                right = Math.Max(right, plans[i].X + plans[i].Width + plans[i].RightReach);
                bottom = Math.Max(bottom, plans[i].Y + plans[i].Height + 12);
                for (int k = 0; k < plans[i].Apart.Count; k++)
                {
                    // a gate on its own, with room for the label at its output
                    Gate g = plans[i].Apart[k];
                    right = Math.Max(right, FromMm(g.Place!.X) + shift + SymbolWidth(g, style) + PinOut + plans[i].RightReach);
                    bottom = Math.Max(bottom, FromMm(g.Place.Y) + GateHeight(g) + 12);
                }
            }
            // instance boxes: at their position, or in a row below everything else
            List<InstancePlan> boxes = PlaceInstances(netlist, plans, netByPin, bottom, options.NameStyle, shift, style, options.ShowSupplyPorts);
            for (int i = 0; i < boxes.Count; i++)
            {
                right = Math.Max(right, boxes[i].X + boxes[i].Width + boxes[i].RightReach);
                bottom = Math.Max(bottom, boxes[i].Y + boxes[i].Height + boxes[i].BottomReach + 12);
            }
            // the card's connectors, left or right of the chips, level with their chips
            PlaceConnectors(connectors, plans, right, shift);
            for (int i = 0; i < connectors.Count; i++)
            {
                right = Math.Max(right, connectors[i].X + connectors[i].Width);
                bottom = Math.Max(bottom, connectors[i].Y + connectors[i].Height + 12);
            }
            string title = netlist.Sheet.Id + "  " + netlist.Sheet.Title;
            if (paged)
                title += "  - page " + pages!.Pages[pageNo].Id + ": " + pages.Pages[pageNo].Title;
            title += "  (" + (style == SymbolStyle.NorskData ? "ND symbols" : "modern symbols") + ")";
            // the sheet is at least as wide as its title, so Fit to window and the SVG show all of it
            right = Math.Max(right, Margin + TextWidth(title, "", TitleFont));
            SchematicDrawing d = new(Snap(right + Margin), Snap(bottom + Margin));
            d.NameStyle = options.NameStyle;
            d.LineScale = options.LineScale;
            d.ShiftX = shift;
            // a part of a split card page: a bus's stored path is for the whole card page, so
            // the bus is routed again here to fit this page (docs/BUGS.md B18)
            d.OnSplitPage = paged && pages!.Pages[pageNo].Id != pages.Pages[pageNo].CardPage;
            Text(d, DrawRole.Title, Confidence.Read, "", Margin, 24, title, TitleFont, TextAnchor.Start);

            // 3. which signals get a wire
            Dictionary<string, PinPlan> pinPlans = new(StringComparer.Ordinal);
            for (int i = 0; i < plans.Length; i++)
            {
                for (int j = 0; j < plans[i].Pins.Count; j++)
                {
                    PinPlan p = plans[i].Pins[j];
                    p.X += plans[i].X;
                    p.Y += plans[i].Y;
                    pinPlans[p.At] = p;
                }
                // a gate on its own stands at its stored place, moved right with the board grid
                for (int k = 0; k < plans[i].Apart.Count; k++)
                {
                    Point place = plans[i].Apart[k].Place!;
                    DrawPoint at = new(FromMm(place.X) + shift, FromMm(place.Y));
                    plans[i].ApartAt.Add(at);
                    List<PinPlan> pins = plans[i].ApartPins[k];
                    for (int j = 0; j < pins.Count; j++)
                    {
                        pins[j].X += at.X;
                        pins[j].Y += at.Y;
                        pinPlans[pins[j].At] = pins[j];
                    }
                }
            }
            for (int i = 0; i < boxes.Count; i++)
            {
                for (int j = 0; j < boxes[i].Pins.Count; j++)
                    pinPlans[boxes[i].Pins[j].At] = boxes[i].Pins[j];
            }
            for (int i = 0; i < connectors.Count; i++)
            {
                for (int j = 0; j < connectors[i].Pins.Count; j++)
                    pinPlans[connectors[i].Pins[j].At] = connectors[i].Pins[j];
            }
            // signals on a virtual bus join the bus instead of getting their own wire
            HashSet<Net> onBus = options.ShowBuses ? BusMembers(netlist) : new HashSet<Net>(ReferenceEqualityComparer.Instance);
            List<Net> candidates = WireCandidates(netlist, pinPlans);
            for (int i = candidates.Count - 1; i >= 0; i--)
            {
                if (onBus.Contains(candidates[i]))
                    candidates.RemoveAt(i);
            }

            // 4. draw chips (labels for every signal are drawn later, once routing has decided)
            for (int i = 0; i < plans.Length; i++)
            {
                d.Frames[plans[i].Part.Ref] = new PartFrame(plans[i].X, plans[i].Y, plans[i].Width, plans[i].Height);
                DrawPart(d, plans[i], style, options);
            }
            // bus ports whose signals all ride one virtual bus join that bus (PLAN section 7)
            if (options.ShowBuses)
                FindBusPorts(netlist, boxes);
            for (int i = 0; i < boxes.Count; i++)
                DrawInstance(d, netlist, boxes[i], options);
            for (int i = 0; i < connectors.Count; i++)
                DrawConnector(d, connectors[i], options);

            // on a page: the room of each signal's off-page marker, kept beside its labels
            if (paged)
                MeasureMarkers(d, pinPlans, pages!, pageNo);

            // 5. route the short signals round everything drawn so far and every label's room;
            // a label placed by hand keeps its place when that place is free
            Dictionary<string, DrawPoint> placedLabels = PlaceLabels(d, netlist, pinPlans);
            HashSet<string> busPins = new(StringComparer.Ordinal);
            HashSet<string> wired = Route(d, netlist, candidates, pinPlans, busPins, options.ShowBuses, placedLabels, boxes);
            // a bus port that could not reach its bus shows its connection text at its end
            for (int i = 0; i < boxes.Count; i++)
            {
                for (int k = 0; k < boxes[i].Ports.Count; k++)
                {
                    PortPlan pp = boxes[i].Ports[k];
                    if (pp.Bus != null && !pp.Joined)
                        PortText(d, boxes[i].Instance.Name, pp);
                }
            }

            // 6. labels for the rest
            // a dictionary has no index, so foreach walks it
            foreach (KeyValuePair<string, PinPlan> kv in pinPlans)
            {
                PinPlan p = kv.Value;
                if (p.Net == null || wired.Contains(NetKey(p.Net)) || busPins.Contains(p.At))
                {
                    if (placedLabels.ContainsKey(p.At))
                        d.LabelNotes.Add(p.At + ": the signal is drawn as a wire or joins a bus here, so its label place is not used");
                    continue;
                }
                if (p.Passive && SupplyNets.IsSupply(p.Net.Name))
                    DrawSupply(d, p, pinRef[p.At].Confidence);
                else
                {
                    DrawLabel(d, p, pinRef[p.At].Confidence, placedLabels.TryGetValue(p.At, out DrawPoint start) ? start : new DrawPoint(p.X, p.Y));
                    if (paged && !SupplyNets.IsSupply(p.Net.Name))
                        DrawOffPage(d, p, pages!, pageNo, placedLabels.TryGetValue(p.At, out DrawPoint from) ? from : new DrawPoint(p.X, p.Y));
                }
            }

            // 7. a dot wherever a wire branches
            AddJunctions(d);

            // 8. no line runs through a circle: every line stops at a circle's edge
            ClipAtCircles(d);
            return d;
        }

        /// <summary>
        /// Turns a drawing coordinate into millimetres of a measured position (the inverse of
        /// how a position is drawn).
        /// </summary>
        /// <param name="units">
        /// X or Y in drawing units.
        /// </param>
        /// <returns>
        /// The same place in whole millimetres.
        /// </returns>
        public static double ToMm(double units) => Math.Round((units - Margin) / UnitsPerMm, MidpointRounding.AwayFromZero);

        /// <summary>
        /// Turns a drawing X coordinate into millimetres of a stored position, taking away the
        /// room the drawing added on the left for a connector box (<see cref="SchematicDrawing.ShiftX"/>).
        /// Use it for every X read off a drawing and written back to the sheet.
        /// </summary>
        /// <param name="d">
        /// The drawing the coordinate was read from.
        /// </param>
        /// <param name="units">
        /// X in drawing units.
        /// </param>
        /// <returns>
        /// The same place in whole millimetres.
        /// </returns>
        public static double XToMm(SchematicDrawing d, double units) => ToMm(units - d.ShiftX);

        /// <summary>
        /// Turns millimetres of a measured position into a drawing coordinate.
        /// </summary>
        /// <param name="mm">
        /// X or Y in millimetres.
        /// </param>
        /// <returns>
        /// The same place in drawing units.
        /// </returns>
        public static double FromMm(double mm) => Margin + (mm * UnitsPerMm);

        /// <summary>
        /// The numbers of a part's pins that are on a signal, lowest first, each once: the pins
        /// to show for a chip that has no chip file.
        /// </summary>
        /// <param name="netlist">
        /// The level the part is on.
        /// </param>
        /// <param name="reference">
        /// The part, such as 13D.
        /// </param>
        /// <returns>
        /// The pin numbers.
        /// </returns>
        public static List<int> PinsOnSignals(Netlist netlist, string reference)
        {
            List<int> pins = new();
            for (int i = 0; i < netlist.Nets.Count; i++)
            {
                List<PinReference> on = netlist.Nets[i].Pins;
                for (int j = 0; j < on.Count; j++)
                {
                    if (on[j].PartRef == reference && !pins.Contains(on[j].Pin))
                        pins.Add(on[j].Pin);
                }
            }
            pins.Sort();
            return pins;
        }

        /// <summary>
        /// The less sure of two readings: OPEN, then INFERRED, then READ.
        /// </summary>
        /// <param name="a">
        /// One reading.
        /// </param>
        /// <param name="b">
        /// The other.
        /// </param>
        /// <returns>
        /// The less sure one.
        /// </returns>
        public static Confidence Worse(Confidence a, Confidence b)
        {
            if (a == Confidence.Open || b == Confidence.Open)
                return Confidence.Open;
            if (a == Confidence.Inferred || b == Confidence.Inferred)
                return Confidence.Inferred;
            return Confidence.Read;
        }

        /// <summary>
        /// The width of a text as the drawing estimates it (0.6 x font size per character, the
        /// monospace width; a subscript counts 0.7 of a character).
        /// </summary>
        /// <param name="text">
        /// The text.
        /// </param>
        /// <param name="subscript">
        /// The subscript after it, or empty.
        /// </param>
        /// <param name="size">
        /// Font size.
        /// </param>
        /// <returns>
        /// The width in drawing units.
        /// </returns>
        public static double TextWidth(string text, string subscript, double size) => CharWidth * size * (text.Length + (0.7 * subscript.Length));

        private static double Snap(double v) => Math.Ceiling(v / WireRouter.Step) * WireRouter.Step;

        /// <summary>
        /// Size of a chip, where its gates and pins go (relative to the frame), and how far its
        /// labels reach out on each side.
        /// </summary>
        /// <param name="netlist">
        /// The sheet.
        /// </param>
        /// <param name="part">
        /// The chip.
        /// </param>
        /// <param name="style">
        /// The symbol set (the ND AND gate is longer).
        /// </param>
        /// <param name="options">
        /// What to show, and the catalogue.
        /// </param>
        /// <param name="netByPin">
        /// The signal on each pin.
        /// </param>
        /// <returns>
        /// The plan.
        /// </returns>
        private static PartPlan Measure(Netlist netlist, Part part, SymbolStyle style, LayoutOptions options, Dictionary<string, Net> netByPin)
        {
            PartPlan plan = new() { Part = part };
            for (int i = 0; i < netlist.Gates.Count; i++)
            {
                if (netlist.Gates[i].Part != part.Ref)
                    continue;
                // a gate moved by hand to a place of its own is drawn there, not in the frame
                if (netlist.Gates[i].Place != null)
                    plan.Apart.Add(netlist.Gates[i]);
                else
                    plan.Gates.Add(netlist.Gates[i]);
            }
            // the reader keeps at least one gate in the frame; should none be left (a sheet built
            // in memory), every gate is drawn in the frame and the places are not used
            if (plan.Gates.Count == 0 && plan.Apart.Count > 0)
            {
                plan.Gates.AddRange(plan.Apart);
                plan.Apart.Clear();
            }
            for (int i = 0; i < plan.Apart.Count; i++)
            {
                // pins relative to the gate symbol's top left; moved to the sheet in Build
                Gate g = plan.Apart[i];
                double h = GateHeight(g);
                List<PinPlan> pins = new();
                for (int k = 0; k < g.Inputs.Count; k++)
                    pins.Add(ApartPin(part, g.Inputs[k], -1, -PinOut, (k + 1) * PinPitch, "gate:" + g.Id, netByPin));
                pins.Add(ApartPin(part, g.Output, 1, SymbolWidth(g, style) + PinOut, h / 2, "gate:" + g.Id, netByPin));
                plan.ApartPins.Add(pins);
            }

            if (plan.Gates.Count > 0)
            {
                double symbolWidth = 0;
                for (int i = 0; i < plan.Gates.Count; i++)
                    symbolWidth = Math.Max(symbolWidth, SymbolWidth(plan.Gates[i], style));
                plan.Width = Snap((2 * FramePad) + symbolWidth);
                double y = FramePad;
                for (int i = 0; i < plan.Gates.Count; i++)
                {
                    Gate g = plan.Gates[i];
                    double h = GateHeight(g);
                    plan.GateY.Add(y);
                    for (int k = 0; k < g.Inputs.Count; k++)
                        AddPin(plan, part, g.Inputs[k], -1, -PinOut, y + ((k + 1) * PinPitch), "gate:" + g.Id, netByPin);
                    AddPin(plan, part, g.Output, 1, plan.Width + PinOut, y + (h / 2), "gate:" + g.Id, netByPin);
                    y += h + GateGap;
                }
                plan.Height = Snap(y - GateGap + FramePad);
            }
            else if (PassiveParts.IsPassive(part.Type))
            {
                // a resistor, capacitor, switch block ...: its own small symbol (SheetLayout.Passives)
                MeasurePassive(plan, part, netByPin);
            }
            else
            {
                // a box of pins in DIP order: 1..n/2 down the left, the rest up the right
                ChipInfo? chip = options.Catalog?.Get(part.Type);
                List<int> numbers = new();
                List<string> names = new();
                List<string> subs = new();
                if (chip != null)
                {
                    for (int i = 0; i < chip.Pins.Count; i++)
                    {
                        numbers.Add(chip.Pins[i].Number);
                        // an inverted pin in the chosen name style (/1Q, ~1Q, 1Q with a small 0)
                        names.Add(SignalNames.Pin(chip.Pins[i], options.NameStyle, out string sub));
                        subs.Add(sub);
                    }
                }
                else
                {
                    // no chip file: the pins that are on a signal, in number order
                    List<int> onSignals = PinsOnSignals(netlist, part.Ref);
                    for (int i = 0; i < onSignals.Count; i++)
                    {
                        numbers.Add(onSignals[i]);
                        names.Add("");
                        subs.Add("");
                    }
                }
                int left = (numbers.Count + 1) / 2;
                double nameWidth = 0;
                for (int i = 0; i < names.Count; i++)
                    nameWidth = Math.Max(nameWidth, TextWidth(names[i], subs[i], PinFont));
                plan.Width = Snap(Math.Max(48, (2 * nameWidth) + 24));
                plan.Height = Snap((left + 1) * PinPitch);
                for (int i = 0; i < numbers.Count; i++)
                {
                    bool onLeft = i < left;
                    int row = onLeft ? i : numbers.Count - 1 - i;
                    PinPlan p = AddPin(plan, part, numbers[i], onLeft ? -1 : 1, onLeft ? -PinOut : plan.Width + PinOut,
                        (row + 1) * PinPitch, "part:" + part.Ref, netByPin);
                    p.Name = names[i];
                    p.NameSubscript = subs[i];
                }
            }

            // how far the labels reach out of the frame on each side
            plan.LeftReach = PinOut + 4;
            plan.RightReach = PinOut + 4;
            for (int i = 0; i < plan.Pins.Count; i++)
            {
                PinPlan p = plan.Pins[i];
                if (p.Net == null)
                    continue;
                double reach = PinOut + LabelWidth(p.Net, options.NameStyle) + 4;
                if (p.Side < 0)
                    plan.LeftReach = Math.Max(plan.LeftReach, reach);
                else
                    plan.RightReach = Math.Max(plan.RightReach, reach);
            }
            plan.LeftReach = Snap(plan.LeftReach);
            plan.RightReach = Snap(plan.RightReach);
            return plan;
        }

        private static PinPlan AddPin(PartPlan plan, Part part, int pin, int side, double x, double y, string owner, Dictionary<string, Net> netByPin)
        {
            string at = part.Ref + "." + pin.ToString(CultureInfo.InvariantCulture);
            netByPin.TryGetValue(at, out Net? net);
            PinPlan p = new() { At = at, Number = pin, Side = side, X = x, Y = y, Owner = owner, Net = net, Confidence = part.Confidence };
            plan.Pins.Add(p);
            return p;
        }

        // a pin of a gate drawn on its own: like AddPin, but kept out of the chip's own pins, so
        // placing, turning round and lining up the chip never move it
        private static PinPlan ApartPin(Part part, int pin, int side, double x, double y, string owner, Dictionary<string, Net> netByPin)
        {
            string at = part.Ref + "." + pin.ToString(CultureInfo.InvariantCulture);
            netByPin.TryGetValue(at, out Net? net);
            return new PinPlan { At = at, Number = pin, Side = side, X = x, Y = y, Owner = owner, Net = net, Confidence = part.Confidence };
        }

        private static double GateHeight(Gate g) => Math.Max(24, (g.Inputs.Count + 1) * PinPitch);

        private static double SymbolWidth(Gate g, SymbolStyle style)
            => GateWidth + (style == SymbolStyle.NorskData && g.Kind == GateKind.And ? AndTail : 0) + (style == SymbolStyle.Modern ? 6 : 0)
                + (style == SymbolStyle.Modern && g.Kind == GateKind.AndOrInvert ? AoiExtra : 0);

        /// <summary>
        /// Room a label takes beyond the pin end: the diamond, a gap, the name and its subscript.
        /// </summary>
        /// <param name="net">
        /// The signal.
        /// </param>
        /// <param name="style">
        /// How the name is written.
        /// </param>
        /// <returns>
        /// The width in drawing units.
        /// </returns>
        private static double LabelWidth(Net net, SignalNameStyle style) => LabelOffset + Diamond + 3 + NameWidth(net, style);

        /// <summary>
        /// The width of a signal's name as drawn in a style.
        /// </summary>
        private static double NameWidth(Net net, SignalNameStyle style)
        {
            string text = SignalNames.Format(net.Name, net.Active, style, out string sub);
            return TextWidth(text, sub, SignalFont);
        }

        /// <summary>
        /// Writes a signal's name into a text step in a style: its text and subscript.
        /// </summary>
        private static void SetName(DrawItem t, Net net, SignalNameStyle style)
        {
            t.Text = SignalNames.Format(net.Name, net.Active, style, out string sub);
            t.Subscript = sub;
        }

        /// <summary>
        /// Puts every chip on the sheet: first the ones at their board position, on a grid whose
        /// columns and rows are as wide as their largest chip plus <see cref="PartGap"/>; then the
        /// ones placed by hand, each moved down until it covers nothing already placed.
        /// </summary>
        /// <param name="netlist">
        /// The sheet.
        /// </param>
        /// <param name="plans">
        /// The measured chips, given their X and Y here.
        /// </param>
        /// <param name="left">
        /// Extra room left of the board grid, for connector boxes placed left of the chips.
        /// </param>
        /// <param name="style">
        /// The symbol style (the width of a gate drawn on its own).
        /// </param>
        /// <remarks>
        /// A gate drawn on its own (<see cref="Gate.Place"/>) stays at its stored place, and no
        /// chip lands on it (docs/BUGS.md B34): a chip of the board grid that would cover one is
        /// moved down past everything placed, as a chip placed by hand is.
        /// </remarks>
        private static void Place(Netlist netlist, PartPlan[] plans, double left, SymbolStyle style)
        {
            int columns = 0, rows = 0;
            BoardPosition[] pos = new BoardPosition[plans.Length];
            bool[] byHand = new bool[plans.Length];
            // a passive part with no position of its own goes beside the chip it serves, after
            // the chips are placed (its reference is not a board position)
            bool[] nearChip = new bool[plans.Length];
            for (int i = 0; i < plans.Length; i++)
            {
                byHand[i] = HandPosition(netlist, plans[i], out _, out _);
                if (byHand[i])
                    continue;
                // a passive part, or any part whose name is not a board position (an LED LD3, an
                // oscillator OSC1), goes beside the chip it is wired to
                if (PassiveParts.IsPassive(plans[i].Part.Type) || !BoardPosition.TryParse(plans[i].Part.Ref, out pos[i]))
                {
                    nearChip[i] = true;
                    continue;
                }
                columns = Math.Max(columns, pos[i].LastColumn);
                rows = Math.Max(rows, pos[i].LastRow + 1);
            }

            double[] colWidth = new double[columns + 1];
            double[] rowHeight = new double[rows + 1];
            // single-cell chips first, then make spanning chips fit by widening their last column/row
            for (int pass = 0; pass < 2; pass++)
            {
                for (int i = 0; i < plans.Length; i++)
                {
                    if (byHand[i] || nearChip[i])
                        continue;
                    BoardPosition p = pos[i];
                    double w = plans[i].LeftReach + plans[i].Width + plans[i].RightReach + PartGap;
                    double h = 18 + plans[i].Height + PartGap;
                    bool spans = p.LastColumn != p.FirstColumn || p.LastRow != p.FirstRow;
                    if (spans != (pass == 1))
                        continue;
                    double haveW = 0, haveH = 0;
                    for (int c = p.FirstColumn; c <= p.LastColumn; c++)
                        haveW += colWidth[c];
                    for (int r = p.FirstRow; r <= p.LastRow; r++)
                        haveH += rowHeight[r];
                    if (haveW < w)
                        colWidth[p.LastColumn] += w - haveW;
                    if (haveH < h)
                        rowHeight[p.LastRow] += h - haveH;
                }
            }
            double[] colX = new double[columns + 2];
            double[] rowY = new double[rows + 2];
            colX[1] = Margin + left;
            for (int c = 1; c <= columns; c++)
                colX[c + 1] = colX[c] + colWidth[c];
            rowY[0] = Margin + 24;
            for (int r = 0; r < rows; r++)
                rowY[r + 1] = rowY[r] + rowHeight[r];

            // the gates drawn on their own, each as a box that is there before any chip: the
            // symbol, its pin lines on both sides, and its chip's label room on the right
            List<PartPlan> placed = ApartBoxes(plans, left, style);
            int gateBoxes = placed.Count;
            for (int i = 0; i < plans.Length; i++)
            {
                if (byHand[i] || nearChip[i])
                    continue;
                // Columns are drawn left to right in rising order. Which edge of the real board
                // column 1 is on has NOT been checked.
                plans[i].X = Snap(colX[pos[i].FirstColumn] + plans[i].LeftReach);
                plans[i].Y = Snap(rowY[pos[i].FirstRow] + 18);
                placed.Add(plans[i]);
            }
            // a grid chip on a gate drawn on its own is taken off the grid and pushed down past
            // everything placed (the grid's chips never cover each other, so only these move)
            for (int i = gateBoxes; i < placed.Count; i++)
            {
                PartPlan chip = placed[i];
                bool onGate = false;
                for (int j = 0; j < gateBoxes && !onGate; j++)
                    onGate = Covers(chip, placed[j]);
                if (!onGate)
                    continue;
                placed.RemoveAt(i);
                i--;
                PushDown(chip, placed);
                placed.Add(chip);
            }
            for (int i = 0; i < plans.Length; i++)
            {
                if (!byHand[i])
                    continue;
                HandPosition(netlist, plans[i], out double x, out double y);
                // a stored position moves with the board grid: the whole sheet is shifted right
                // by the room of a connector box on the left
                plans[i].X = Math.Max(Snap(x + left), Snap(Margin + plans[i].LeftReach));
                plans[i].Y = Math.Max(Snap(y), Snap(Margin + 42));
                // pushed down past anything it would cover
                PushDown(plans[i], placed);
                placed.Add(plans[i]);
            }
            PlaceNearChips(netlist, plans, nearChip, placed, left);
        }

        // moves a chip down until it covers nothing in the list
        private static void PushDown(PartPlan chip, List<PartPlan> placed)
        {
            for (bool moved = true; moved;)
            {
                moved = false;
                for (int j = 0; j < placed.Count; j++)
                {
                    if (Covers(chip, placed[j]))
                    {
                        chip.Y = Snap(placed[j].Y + placed[j].Height + PartGap + 18);
                        moved = true;
                    }
                }
            }
        }

        // one box per gate drawn on its own, at its stored place moved right by the room on the
        // left (where step 3 draws it); the boxes are only for the covering test
        private static List<PartPlan> ApartBoxes(PartPlan[] plans, double left, SymbolStyle style)
        {
            List<PartPlan> boxes = new();
            for (int i = 0; i < plans.Length; i++)
            {
                for (int k = 0; k < plans[i].Apart.Count; k++)
                {
                    Gate g = plans[i].Apart[k];
                    boxes.Add(new PartPlan
                    {
                        Part = plans[i].Part,
                        X = FromMm(g.Place!.X) + left,
                        Y = FromMm(g.Place.Y),
                        Width = SymbolWidth(g, style),
                        Height = GateHeight(g),
                        LeftReach = PinOut,
                        RightReach = PinOut + plans[i].RightReach,
                    });
                }
            }
            return boxes;
        }

        /// <summary>
        /// Where a chip placed by hand goes: its own position, else the top left of its measured
        /// gates. False when it has neither (it goes on the board grid).
        /// </summary>
        /// <param name="netlist">
        /// The sheet.
        /// </param>
        /// <param name="plan">
        /// The chip.
        /// </param>
        /// <param name="x">
        /// Frame left in drawing units.
        /// </param>
        /// <param name="y">
        /// Frame top in drawing units.
        /// </param>
        /// <returns>
        /// True when the chip is placed by hand.
        /// </returns>
        private static bool HandPosition(Netlist netlist, PartPlan plan, out double x, out double y)
        {
            x = 0;
            y = 0;
            if (plan.Part.Position != null)
            {
                x = FromMm(plan.Part.Position.X);
                y = FromMm(plan.Part.Position.Y);
                return true;
            }
            if (plan.Gates.Count == 0)
                return false;
            double minX = double.MaxValue, minY = double.MaxValue;
            for (int i = 0; i < plan.Gates.Count; i++)
            {
                Point? p = plan.Gates[i].Position;
                if (p == null)
                    return false;
                minX = Math.Min(minX, p.X);
                minY = Math.Min(minY, p.Y);
            }
            x = FromMm(minX);
            y = FromMm(minY);
            return true;
        }

        private static bool Covers(PartPlan a, PartPlan b)
        {
            double gap = PartGap / 2;
            return a.X - a.LeftReach < b.X + b.Width + b.RightReach + gap && b.X - b.LeftReach < a.X + a.Width + a.RightReach + gap
                && a.Y - 18 < b.Y + b.Height + gap && b.Y - 18 < a.Y + a.Height + gap;
        }

        private static List<Net> WireCandidates(Netlist netlist, Dictionary<string, PinPlan> pinPlans)
        {
            List<Net> list = new();
            for (int i = 0; i < netlist.Nets.Count; i++)
            {
                Net net = netlist.Nets[i];
                if (net.Pins.Count < 2)
                    continue;
                // a supply line at a resistor or capacitor gets its supply symbol, not a wire
                if (SupplyNets.IsSupply(net.Name) && HasPassivePin(net, pinPlans))
                    continue;
                double minX = double.MaxValue, minY = double.MaxValue, maxX = double.MinValue, maxY = double.MinValue;
                bool all = true;
                int chipPins = 0;
                bool connector = false;
                for (int j = 0; j < net.Pins.Count && all; j++)
                {
                    if (!pinPlans.TryGetValue(net.Pins[j].At, out PinPlan? p))
                    {
                        all = false;
                        break;
                    }
                    // a connector box stands right of all the chips, so its pin is always far
                    // away: only the chip pins count for the reach, and the connector pin is
                    // joined by a wire whenever one can be routed
                    if (ConnectorPins.IsConnector(net.Pins[j].PartRef))
                    {
                        connector = true;
                        continue;
                    }
                    chipPins++;
                    minX = Math.Min(minX, p.X); maxX = Math.Max(maxX, p.X);
                    minY = Math.Min(minY, p.Y); maxY = Math.Max(maxY, p.Y);
                }
                if (!all || chipPins > MaxWiredPins)
                    continue;
                if (connector || (maxX - minX <= WireReach && maxY - minY <= WireReach))
                    list.Add(net);
            }
            // short ones first: they get the straight routes; signals to a connector come last,
            // since their wires cross the sheet and would otherwise take the room short ones need
            list.Sort((a, b) =>
            {
                int c = ToConnector(a).CompareTo(ToConnector(b));
                if (c != 0)
                    return c;
                c = Spread(a, pinPlans).CompareTo(Spread(b, pinPlans));
                return c != 0 ? c : string.CompareOrdinal(a.Name, b.Name);
            });
            return list;
        }

        /// <summary>
        /// True when one of a signal's pins is a connector pin.
        /// </summary>
        /// <param name="net">
        /// The signal.
        /// </param>
        /// <returns>
        /// True for a signal to a connector.
        /// </returns>
        private static bool ToConnector(Net net)
        {
            for (int j = 0; j < net.Pins.Count; j++)
            {
                if (ConnectorPins.IsConnector(net.Pins[j].PartRef))
                    return true;
            }
            return false;
        }

        private static double Spread(Net net, Dictionary<string, PinPlan> pinPlans)
        {
            double minX = double.MaxValue, minY = double.MaxValue, maxX = double.MinValue, maxY = double.MinValue;
            for (int j = 0; j < net.Pins.Count; j++)
            {
                PinPlan p = pinPlans[net.Pins[j].At];
                minX = Math.Min(minX, p.X); maxX = Math.Max(maxX, p.X);
                minY = Math.Min(minY, p.Y); maxY = Math.Max(maxY, p.Y);
            }
            return (maxX - minX) + (maxY - minY);
        }

        /// <summary>
        /// Lays the wires. The router is told about every frame (with one grid step of margin),
        /// every text already drawn, every pin end, and the room each signal's label would take,
        /// so a signal that cannot be routed can still get its labels without overlapping a wire.
        /// </summary>
        /// <param name="d">
        /// The drawing so far (chips only).
        /// </param>
        /// <param name="netlist">
        /// The sheet.
        /// </param>
        /// <param name="candidates">
        /// The signals that may get a wire, shortest first.
        /// </param>
        /// <param name="pinPlans">
        /// Every drawn pin.
        /// </param>
        /// <param name="busPins">
        /// Filled with the pins that joined a bus (they get no label).
        /// </param>
        /// <param name="showBuses">
        /// False to leave the buses out (see <see cref="LayoutOptions.ShowBuses"/>).
        /// </param>
        /// <returns>
        /// The keys of the signals that got a wire.
        /// </returns>
        /// <param name="placedLabels">
        /// The labels placed by hand that are used, by pin: where each starts.
        /// </param>
        /// <param name="boxes">
        /// The placed block instances, whose bus ports may join a bus.
        /// </param>
        private static HashSet<string> Route(SchematicDrawing d, Netlist netlist, List<Net> candidates, Dictionary<string, PinPlan> pinPlans, HashSet<string> busPins, bool showBuses,
            Dictionary<string, DrawPoint> placedLabels, List<InstancePlan> boxes)
        {
            HashSet<string> wired = new(StringComparer.Ordinal);
            if (candidates.Count == 0 && (!showBuses || netlist.Layout?.Buses == null || netlist.Layout.Buses.Count == 0))
                return wired;
            WireRouter router = new(d.Width, d.Height);
            double m = WireRouter.Step;
            for (int i = 0; i < d.Items.Count; i++)
            {
                DrawItem it = d.Items[i];
                if (it.Kind == DrawKind.GroupStart || it.Kind == DrawKind.GroupEnd || it.Role == DrawRole.PinDot)
                    continue;
                SchematicDrawing.Bounds(it, out double l, out double t, out double r, out double b);
                if (it.Role == DrawRole.PartOutline || (it.Role == DrawRole.Symbol && it.Kind != DrawKind.Text))
                    router.Block(l - m, t - m, r + m, b + m);
                else if (it.Kind == DrawKind.Text)
                    router.Block(l - 3, t - 2, r + 3, b + 2);
            }
            // numbered by place in the file, not by name: two signals may share a name and differ
            // only in their 0/1 level (2A50 has BD0..BD9 both ways), and they must never be
            // taken for one signal
            Dictionary<Net, int> netNumber = new(ReferenceEqualityComparer.Instance);
            for (int i = 0; i < netlist.Nets.Count; i++)
                netNumber[netlist.Nets[i]] = i + 1;
            // a dictionary has no index, so foreach walks it
            foreach (KeyValuePair<string, PinPlan> kv in pinPlans)
            {
                PinPlan p = kv.Value;
                if (p.Net == null)
                {
                    router.Block(p.X - 1, p.Y - 1, p.X + 1, p.Y + 1);
                    continue;
                }
                if (placedLabels.TryGetValue(p.At, out DrawPoint start))
                {
                    ReservePlacedLabel(router, d, p, start, netNumber[p.Net]);
                    continue;
                }
                LabelBox(d, p, out double l, out double t, out double r, out double b);
                // a little room round each label, so a wire passing by does not touch the text
                router.Reserve(Math.Min(l, p.X) - 4, t - 2, Math.Max(r, p.X) + 4, b + 2, netNumber[p.Net]);
            }

            // buses first: their lines and entries claim their room before any wire is laid
            if (showBuses)
                DrawBuses(d, netlist, router, netNumber, pinPlans, busPins, boxes);

            List<DrawPoint> ends = new();
            List<int> outward = new();
            List<double[]> segments = new();
            List<DrawPoint> junctions = new();

            // wire paths fixed by hand come first and are kept as they are while they still obey
            // every routing rule; one that now crosses a chip (or is broken) is dropped, and the
            // signal is routed afresh below like any other
            List<WirePath>? stored = netlist.Layout?.Wires;
            for (int i = 0; stored != null && i < stored.Count; i++)
            {
                WirePath w = stored[i];
                Net? net = null;
                for (int j = 0; j < netlist.Nets.Count && net == null; j++)
                {
                    if (netlist.Nets[j].Name == w.Net && (w.Active == null || w.Active == netlist.Nets[j].Active))
                        net = netlist.Nets[j];
                }
                if (net == null || wired.Contains(NetKey(net)))
                    continue;
                List<PinPlan> pins = new();
                bool all = net.Pins.Count >= 2;
                for (int j = 0; j < net.Pins.Count && all; j++)
                {
                    if (pinPlans.TryGetValue(net.Pins[j].At, out PinPlan? p))
                        pins.Add(p);
                    else
                        all = false;
                }
                ends.Clear();
                for (int j = 0; all && j < pins.Count; j++)
                    ends.Add(new DrawPoint(pins[j].X, pins[j].Y));
                List<List<DrawPoint>> branches = new();
                for (int b = 0; b < w.Branches.Count; b++)
                {
                    List<DrawPoint> points = new();
                    for (int k = 0; k < w.Branches[b].Count; k++)
                        points.Add(new DrawPoint(FromMm(w.Branches[b][k].X) + d.ShiftX, FromMm(w.Branches[b][k].Y)));
                    branches.Add(points);
                }
                // a path kept outside a new block names the pins it does not reach (the block's
                // port end): those are routed onto it, not refused (BUGS.md B33)
                List<int>? leave = null;
                List<bool>? join = null;
                if (all && w.Join != null && w.Join.Count > 0)
                {
                    leave = new List<int>();
                    join = new List<bool>();
                    for (int j = 0; j < pins.Count; j++)
                    {
                        leave.Add(pins[j].Outward != 0 ? pins[j].Outward : pins[j].Side);
                        join.Add(w.Join.Contains(pins[j].At));
                    }
                }
                if (all && router.KeepAndJoin(netNumber[net], ends, leave, join, branches, segments, junctions))
                {
                    wired.Add(NetKey(net));
                    d.KeptWires.Add(NetKey(net));
                    AddWire(d, net, pins, segments, junctions);
                }
                else
                {
                    d.Rerouted.Add(NetKey(net));
                    d.RerouteReasons.Add(NetKey(net) + ": " + (all ? router.Refusal : "not every pin is drawn on the sheet"));
                }
            }

            for (int i = 0; i < candidates.Count; i++)
            {
                Net net = candidates[i];
                if (wired.Contains(NetKey(net)))
                    continue;
                ends.Clear();
                outward.Clear();
                // start from the left-most pin, so a tree grows from one side
                List<PinPlan> pins = new();
                for (int j = 0; j < net.Pins.Count; j++)
                    pins.Add(pinPlans[net.Pins[j].At]);
                pins.Sort((a, b) => a.X != b.X ? a.X.CompareTo(b.X) : a.Y.CompareTo(b.Y));
                for (int j = 0; j < pins.Count; j++)
                {
                    ends.Add(new DrawPoint(pins[j].X, pins[j].Y));
                    outward.Add(pins[j].Outward != 0 ? pins[j].Outward : pins[j].Side);
                }
                if (!router.Route(netNumber[net], ends, outward, 120, segments, junctions))
                    continue;
                wired.Add(NetKey(net));
                AddWire(d, net, pins, segments, junctions);
            }
            return wired;
        }

        /// <summary>
        /// Draws one signal's laid wire and keeps its branches for saving.
        /// </summary>
        /// <param name="d">
        /// The drawing.
        /// </param>
        /// <param name="net">
        /// The signal.
        /// </param>
        /// <param name="pins">
        /// Its pins, in the order the router was given them.
        /// </param>
        /// <param name="segments">
        /// The pieces, as filled by the router.
        /// </param>
        /// <param name="junctions">
        /// The branch points.
        /// </param>
        private static void AddWire(SchematicDrawing d, Net net, List<PinPlan> pins, List<double[]> segments, List<DrawPoint> junctions)
        {
            Confidence worst = Confidence.Read;
            for (int j = 0; j < pins.Count; j++)
                worst = Worse(worst, PinConfidence(net, pins[j].At));
            d.WireBranches[NetKey(net)] = WireRouter.Branches(segments);
            string owner = "net:" + NetKey(net);
            for (int s = 0; s < segments.Count; s++)
            {
                double[] g = segments[s];
                // a branch is as sure as its own pin; the first branch also joins the first pin,
                // so it is as sure as the less sure of those two
                int branch = (int)g[4];
                Confidence c = PinConfidence(net, pins[branch].At);
                if (branch == 1)
                    c = Worse(c, PinConfidence(net, pins[0].At));
                d.Items.Add(new DrawItem
                {
                    Kind = DrawKind.Line, Role = DrawRole.Wire, Confidence = c, Owner = owner,
                    X1 = g[0], Y1 = g[1], X2 = g[2], Y2 = g[3], Dashed = c == Confidence.Open,
                });
            }
            for (int s = 0; s < junctions.Count; s++)
                d.Items.Add(new DrawItem { Kind = DrawKind.Circle, Role = DrawRole.Junction, Confidence = worst, Owner = owner, X1 = junctions[s].X, Y1 = junctions[s].Y, X2 = LineWidths.JunctionRadius });
        }

        private static Confidence PinConfidence(Net net, string at)
        {
            for (int i = 0; i < net.Pins.Count; i++)
            {
                if (net.Pins[i].At == at)
                    return net.Pins[i].Confidence;
            }
            return Confidence.Read;
        }

        /// <summary>
        /// The box a pin's label takes: from the pin end outwards, the diamond, the name and, on
        /// a page, the room of the off-page marker after it.
        /// </summary>
        /// <param name="d">
        /// The drawing (how signal names are written, and the marker rooms).
        /// </param>
        /// <param name="p">
        /// The pin, with a signal.
        /// </param>
        /// <param name="left">
        /// Left edge.
        /// </param>
        /// <param name="top">
        /// Top edge.
        /// </param>
        /// <param name="right">
        /// Right edge.
        /// </param>
        /// <param name="bottom">
        /// Bottom edge.
        /// </param>
        private static void LabelBox(SchematicDrawing d, PinPlan p, out double left, out double top, out double right, out double bottom)
            => LabelBoxAt(d, p.Net!, p.Side, p.X, p.Y, out left, out top, out right, out bottom);

        private static void DrawPart(SchematicDrawing d, PartPlan plan, SymbolStyle style, LayoutOptions options)
        {
            Part part = plan.Part;
            string owner = "part:" + part.Ref;
            d.Items.Add(new DrawItem { Kind = DrawKind.GroupStart, Owner = owner });
            if (PassiveParts.IsPassive(part.Type))
            {
                DrawPassive(d, plan, style, options);
                d.Items.Add(new DrawItem { Kind = DrawKind.GroupEnd, Owner = owner });
                return;
            }
            d.Items.Add(new DrawItem
            {
                Kind = DrawKind.Rect,
                Role = DrawRole.PartOutline,
                Confidence = part.Confidence,
                Owner = owner,
                X1 = plan.X,
                Y1 = plan.Y,
                X2 = plan.Width,
                Y2 = plan.Height,
                Dashed = part.Confidence != Confidence.Read,
            });
            // the board position muted, then the chip type in bold: the type is what a reader
            // looks for, the position is where to find it on the board
            double typeX = plan.X;
            if (options.ShowBoardPositions)
            {
                Text(d, DrawRole.BoardPosition, part.Confidence, owner, plan.X, plan.Y - 5, part.Ref, LabelFont, TextAnchor.Start);
                typeX = plan.X + TextWidth(part.Ref + " ", "", LabelFont);
            }
            DrawItem label = Text(d, DrawRole.PartLabel, part.Confidence, owner, typeX, plan.Y - 5, part.Type, LabelFont, TextAnchor.Start);
            label.Bold = true;
            if (plan.Mirrored)
                d.Turned.Add(part.Ref);

            for (int i = 0; i < plan.Gates.Count; i++)
            {
                Gate g = plan.Gates[i];
                string gateOwner = "gate:" + g.Id;
                double gx = plan.X + FramePad, gy = plan.Y + plan.GateY[i], h = GateHeight(g);
                d.Items.Add(new DrawItem { Kind = DrawKind.GroupStart, Owner = gateOwner });
                int firstItem = d.Items.Count;
                if (style == SymbolStyle.NorskData)
                    NorskDataSymbol(d, g, gateOwner, gx, gy, h, GateOutputType(options.Catalog, part.Type, g.Output), GateEnableInput(options.Catalog, part.Type, g));
                else
                    ModernSymbol(d, g, gateOwner, gx, gy, h);
                // a chip drawn turned round: its symbols mirrored about the middle of its frame
                if (plan.Mirrored)
                    MirrorItems(d, firstItem, plan.X + (plan.Width / 2));
                d.Items.Add(new DrawItem { Kind = DrawKind.GroupEnd, Owner = gateOwner });
                d.GateFrames[g.Id] = new PartFrame(gx, gy, SymbolWidth(g, style), h);
            }
            for (int i = 0; i < plan.Apart.Count; i++)
                DrawApartGate(d, plan, i, style, options);

            for (int i = 0; i < plan.Pins.Count; i++)
            {
                PinPlan p = plan.Pins[i];
                // the pin line runs from the symbol (or the box edge) out to the pin end
                double inner;
                if (p.Owner.StartsWith("gate:", StringComparison.Ordinal))
                {
                    Gate g = FindGate(plan, p.Owner.Substring(5));
                    // turned round, the symbol's input edge is at the right of the frame
                    if (plan.Mirrored)
                        inner = p.Side > 0 ? plan.X + plan.Width - FramePad : plan.X + plan.Width - FramePad - SymbolWidth(g, style);
                    else
                        inner = p.Side < 0 ? plan.X + FramePad : plan.X + FramePad + SymbolWidth(g, style);
                }
                else
                    inner = p.Side < 0 ? plan.X : plan.X + plan.Width;
                Line(d, DrawRole.PinLine, plan.Part.Confidence, p.Owner, inner, p.Y, p.X, p.Y);
                if (options.ShowPinNumbers)
                {
                    string number = p.Number.ToString(CultureInfo.InvariantCulture);
                    // on the part of the pin line outside the frame
                    double nx = p.Side < 0 ? p.X + 1 : plan.X + plan.Width + 1;
                    Text(d, DrawRole.PinNumber, plan.Part.Confidence, p.Owner, nx, p.Y - 2, number, PinFont, TextAnchor.Start);
                }
                if (p.Name.Length > 0)
                {
                    DrawItem pn = Text(d, DrawRole.PinName, plan.Part.Confidence, "pin:" + p.At,
                        p.Side < 0 ? plan.X + 3 : plan.X + plan.Width - 3, p.Y + 2.5, p.Name, PinFont,
                        p.Side < 0 ? TextAnchor.Start : TextAnchor.End);
                    pn.Subscript = p.NameSubscript;
                }
                PinDot(d, p.At, p.X, p.Y);
            }
            d.Items.Add(new DrawItem { Kind = DrawKind.GroupEnd, Owner = owner });
        }

        /// <summary>
        /// Mirrors the drawing items from <paramref name="first"/> to the end left to right about
        /// an upright line: X positions are reflected, a box keeps its width, a text's start and
        /// end anchors swap, and an arc turns the other way.
        /// </summary>
        /// <param name="d">
        /// The drawing.
        /// </param>
        /// <param name="first">
        /// The index of the first item to mirror.
        /// </param>
        /// <param name="centre">
        /// The X of the mirror line.
        /// </param>
        private static void MirrorItems(SchematicDrawing d, int first, double centre)
        {
            double c2 = 2 * centre;
            for (int i = first; i < d.Items.Count; i++)
            {
                DrawItem it = d.Items[i];
                switch (it.Kind)
                {
                    case DrawKind.Line:
                        it.X1 = c2 - it.X1;
                        it.X2 = c2 - it.X2;
                        break;
                    case DrawKind.Rect:
                        // X2 is the width
                        it.X1 = c2 - it.X1 - it.X2;
                        break;
                    case DrawKind.Circle:
                        it.X1 = c2 - it.X1;
                        break;
                    case DrawKind.Text:
                        it.X1 = c2 - it.X1;
                        it.Anchor = it.Anchor == TextAnchor.Start ? TextAnchor.End : it.Anchor == TextAnchor.End ? TextAnchor.Start : it.Anchor;
                        break;
                    case DrawKind.Path:
                        PathSegment[] p = it.Path!;
                        PathSegment[] m = new PathSegment[p.Length];
                        for (int k = 0; k < p.Length; k++)
                        {
                            PathSegment s = p[k];
                            if (s.Op == PathOp.QuadTo)
                                m[k] = new PathSegment(s.Op, c2 - s.X, s.Y, c2 - s.CX, s.CY);
                            else if (s.Op == PathOp.ArcClockwiseTo)
                                m[k] = new PathSegment(PathOp.ArcAnticlockwiseTo, c2 - s.X, s.Y, s.CX, s.CY);
                            else if (s.Op == PathOp.ArcAnticlockwiseTo)
                                m[k] = new PathSegment(PathOp.ArcClockwiseTo, c2 - s.X, s.Y, s.CX, s.CY);
                            else
                                m[k] = new PathSegment(s.Op, c2 - s.X, s.Y, s.CX, s.CY);
                        }
                        it.Path = m;
                        break;
                }
            }
        }

        // a gate moved by hand away from its chip: its symbol at its own place with the chip's
        // board position over it (so a reader knows which chip it is), and its pin lines and
        // pin numbers, the way a gate in the frame has them. It is never turned round.
        private static void DrawApartGate(SchematicDrawing d, PartPlan plan, int index, SymbolStyle style, LayoutOptions options)
        {
            Gate g = plan.Apart[index];
            string gateOwner = "gate:" + g.Id;
            double gx = plan.ApartAt[index].X, gy = plan.ApartAt[index].Y, h = GateHeight(g), w = SymbolWidth(g, style);
            d.Items.Add(new DrawItem { Kind = DrawKind.GroupStart, Owner = gateOwner });
            if (options.ShowBoardPositions)
                Text(d, DrawRole.BoardPosition, plan.Part.Confidence, gateOwner, gx, gy - 3, plan.Part.Ref, PinFont, TextAnchor.Start);
            if (style == SymbolStyle.NorskData)
                NorskDataSymbol(d, g, gateOwner, gx, gy, h, GateOutputType(options.Catalog, plan.Part.Type, g.Output), GateEnableInput(options.Catalog, plan.Part.Type, g));
            else
                ModernSymbol(d, g, gateOwner, gx, gy, h);
            List<PinPlan> pins = plan.ApartPins[index];
            for (int i = 0; i < pins.Count; i++)
            {
                PinPlan p = pins[i];
                double inner = p.Side < 0 ? gx : gx + w;
                Line(d, DrawRole.PinLine, plan.Part.Confidence, p.Owner, inner, p.Y, p.X, p.Y);
                if (options.ShowPinNumbers)
                {
                    double nx = p.Side < 0 ? p.X + 1 : gx + w + 1;
                    Text(d, DrawRole.PinNumber, plan.Part.Confidence, p.Owner, nx, p.Y - 2, p.Number.ToString(CultureInfo.InvariantCulture), PinFont, TextAnchor.Start);
                }
                PinDot(d, p.At, p.X, p.Y);
            }
            d.Items.Add(new DrawItem { Kind = DrawKind.GroupEnd, Owner = gateOwner });
            d.GateFrames[g.Id] = new PartFrame(gx, gy, w, h);
        }

        private static Gate FindGate(PartPlan plan, string id)
        {
            for (int i = 0; i < plan.Gates.Count; i++)
            {
                if (plan.Gates[i].Id == id)
                    return plan.Gates[i];
            }
            // a gate pin is only ever made from one of the plan's own gates
            throw new InvalidOperationException("Pin owner gate:" + id + " is not a gate of " + plan.Part.Ref + ".");
        }

        /// <summary>
        /// The ND net label at a pin end: the diamond (manual page 2) and the signal name with its
        /// subscript, outwards from the chip. It is drawn in the colour of that pin's reading, so an
        /// OPEN connection shows in the OPEN colour.
        /// </summary>
        /// <param name="d">
        /// The drawing to add to.
        /// </param>
        /// <param name="p">
        /// The pin, with a signal.
        /// </param>
        /// <param name="c">
        /// How sure the pin's connection is.
        /// </param>
        /// <param name="start">
        /// Where the label starts: the pin end, or a place set by hand, joined to the pin end by a
        /// level line and then an upright one.
        /// </param>
        private static void DrawLabel(SchematicDrawing d, PinPlan p, Confidence c, DrawPoint start)
        {
            Net net = p.Net!;
            string owner = "net:" + NetKey(net);
            if (start.X != p.X)
                Line(d, DrawRole.PinLine, c, owner, p.X, p.Y, start.X, p.Y);
            if (start.Y != p.Y)
                Line(d, DrawRole.PinLine, c, owner, start.X, p.Y, start.X, start.Y);
            LabelBoxAt(d, net, p.Side, start.X, start.Y, out double bl, out double bt, out double br, out double bb);
            if (d.MarkerRooms.TryGetValue(net, out double marker))
            {
                // the spot is the label itself; the marker after it is not part of what is dragged
                if (p.Side < 0)
                    bl += marker;
                else
                    br -= marker;
            }
            d.Labels[p.At] = new LabelSpot(NetKey(net), start, new PartFrame(bl, bt, br - bl, bb - bt));
            // the diamond starts a little past the label start, so the pin dot stays clear of it
            double s = p.Side, x = start.X + (p.Side * LabelOffset), y = start.Y, half = Diamond / 2;
            d.Items.Add(new DrawItem
            {
                Kind = DrawKind.Path,
                Role = DrawRole.NetLabel,
                Confidence = c,
                Owner = owner,
                Path = new[]
                {
                    new PathSegment(PathOp.MoveTo, x, y),
                    new PathSegment(PathOp.LineTo, x + (s * half), y - half),
                    new PathSegment(PathOp.LineTo, x + (s * Diamond), y),
                    new PathSegment(PathOp.LineTo, x + (s * half), y + half),
                    new PathSegment(PathOp.Close, x, y),
                },
            });
            Line(d, DrawRole.PinLine, c, owner, start.X, y, x, y);
            // A label left of its pin is written from its left edge (the estimated width back from
            // the diamond), never right-aligned: a renderer whose font is narrower than the
            // estimate then leaves a gap, where right alignment without the subscript would run
            // the subscript into the diamond.
            double width = NameWidth(net, d.NameStyle);
            double tx = p.Side < 0 ? x - Diamond - 3 - width : x + Diamond + 3;
            DrawItem t = Text(d, DrawRole.SignalName, c, owner, tx, y + 3, net.Name, SignalFont, TextAnchor.Start);
            SetName(t, net, d.NameStyle);
        }

        /// <summary>
        /// The dot at a pin's end, where its wire or label starts, and the pin's place in
        /// <see cref="SchematicDrawing.Pins"/>.
        /// </summary>
        /// <param name="d">
        /// The drawing to add to.
        /// </param>
        /// <param name="at">
        /// The pin, such as 11D.3.
        /// </param>
        /// <param name="x">
        /// Pin end X.
        /// </param>
        /// <param name="y">
        /// Pin end Y.
        /// </param>
        private static void PinDot(SchematicDrawing d, string at, double x, double y)
        {
            d.Pins[at] = new DrawPoint(x, y);
            d.Items.Add(new DrawItem { Kind = DrawKind.Circle, Role = DrawRole.PinDot, Confidence = Confidence.Read, Owner = "pin:" + at, X1 = x, Y1 = y, X2 = PinDotRadius });
        }

        /// <summary>
        /// ND-13.003.01 pages 2 and 4-6: straight lines only.
        /// </summary>
        /// <param name="d">
        /// The drawing to add to.
        /// </param>
        /// <param name="gate">
        /// The gate.
        /// </param>
        /// <param name="owner">
        /// Owner name for the steps.
        /// </param>
        /// <param name="x">
        /// Left edge of the symbol.
        /// </param>
        /// <param name="y">
        /// Top edge of the symbol.
        /// </param>
        /// <param name="h">
        /// Height of the symbol.
        /// </param>
        /// <param name="outputType">
        /// The output type of the gate's output pin from the chip file (open-collector ...), or
        /// empty when not known.
        /// </param>
        /// <param name="enableInput">
        /// Which input is the enable pin in the chip file, or -1.
        /// </param>
        private static void NorskDataSymbol(SchematicDrawing d, Gate gate, string owner, double x, double y, double h, string outputType, int enableInput)
        {
            double r = x + GateWidth, b = y + h, m = y + (h / 2);
            Confidence c = gate.Confidence;
            d.Items.Add(new DrawItem { Kind = DrawKind.Rect, Role = DrawRole.Symbol, Confidence = c, Owner = owner, X1 = x, Y1 = y, X2 = GateWidth, Y2 = h });
            switch (gate.Kind)
            {
                case GateKind.Nand:
                    break;
                case GateKind.Nor:
                    Line(d, DrawRole.Symbol, c, owner, x, y, r, b);
                    Line(d, DrawRole.Symbol, c, owner, x, b, r, y);
                    break;
                case GateKind.Not:
                    Line(d, DrawRole.Symbol, c, owner, x, b, r, y);
                    Line(d, DrawRole.Symbol, c, owner, x + 5, y + 5, r - 5, m);
                    Line(d, DrawRole.Symbol, c, owner, r - 5, m, x + 5, b - 5);
                    break;
                case GateKind.And:
                    // The NAND box followed by the inverter's triangle (7408).
                    Line(d, DrawRole.Symbol, c, owner, r, y + 3, r + AndTail, m);
                    Line(d, DrawRole.Symbol, c, owner, r + AndTail, m, r, b - 3);
                    break;
                case GateKind.AndOrInvert:
                    // ND-13.003.01 page 12 (PDF page 18), "7450 - 7451 - 7460 2x2 AND-OR-INVERT":
                    // one box split down the middle; the left half split again into the two AND
                    // sections (two inputs each), the right half crossed like the NOR box.
                    double mid = x + (GateWidth / 2);
                    Line(d, DrawRole.Symbol, c, owner, mid, y, mid, b);
                    Line(d, DrawRole.Symbol, c, owner, x, m, mid, m);
                    Line(d, DrawRole.Symbol, c, owner, mid, y, r, b);
                    Line(d, DrawRole.Symbol, c, owner, mid, b, r, y);
                    break;
                case GateKind.Or:
                {
                    // ND-13.003.01 page 10 (PDF page 16), "7432 Quadruple 2-input OR gate": one
                    // box split down the middle, the NOR's X in the left half and a triangle in
                    // the right half, its point on the middle of the right edge.
                    double half = x + (GateWidth / 2);
                    Line(d, DrawRole.Symbol, c, owner, half, y, half, b);
                    Line(d, DrawRole.Symbol, c, owner, x, y, half, b);
                    Line(d, DrawRole.Symbol, c, owner, x, b, half, y);
                    Line(d, DrawRole.Symbol, c, owner, half, y, r, m);
                    Line(d, DrawRole.Symbol, c, owner, r, m, half, b);
                    break;
                }
                case GateKind.Buffer when outputType.StartsWith("open-collector", StringComparison.Ordinal):
                {
                    // ND-13.003.01 page 6 (PDF page 12), "7407 Hex buffer/driver with
                    // open-collector high-voltage output": one box split down the middle, the
                    // left half empty, the right half one diagonal from its bottom left corner to
                    // the middle of the right edge (the open-collector mark, as on the 7409).
                    double half = x + (GateWidth / 2);
                    Line(d, DrawRole.Symbol, c, owner, half, y, half, b);
                    Line(d, DrawRole.Symbol, c, owner, half, b, r, m);
                    break;
                }
                case GateKind.Buffer when outputType == "three-state":
                {
                    // OUR OWN ADDITION, not in ND-13.003.01 (owner, 2026-11-29; BUGS.md B32): the
                    // manual's buffer outline (the 7407 box split down the middle) without the
                    // open-collector diagonal, and a small triangle on the control pin,
                    // pointing into the box, to mark the enable
                    double half = x + (GateWidth / 2);
                    Line(d, DrawRole.Symbol, c, owner, half, y, half, b);
                    if (enableInput >= 0)
                    {
                        double cy = y + ((enableInput + 1) * PinPitch);
                        d.Items.Add(new DrawItem
                        {
                            Kind = DrawKind.Path, Role = DrawRole.Symbol, Confidence = c, Owner = owner,
                            Path = new[]
                            {
                                new PathSegment(PathOp.MoveTo, x, cy - 3),
                                new PathSegment(PathOp.LineTo, x + 5, cy),
                                new PathSegment(PathOp.LineTo, x, cy + 3),
                                new PathSegment(PathOp.Close, x, cy - 3),
                            },
                        });
                    }
                    break;
                }
                default:
                    // Not in ND-13.003.01 (a buffer that is neither open-collector nor
                    // three-state: BUGS.md B32), or not drawn by this layout yet: the kind
                    // is written in the box, so it shows as unfinished instead of looking like a
                    // NAND.
                    Text(d, DrawRole.Symbol, c, owner, x + 3, m + 3, gate.Kind.ToString().ToUpperInvariant(), 8, TextAnchor.Start);
                    break;
            }
        }

        // which of a gate's inputs is an enable pin in the chip file (role "enable"), or -1
        private static int GateEnableInput(ChipCatalog? catalog, string type, Gate g)
        {
            ChipInfo? chip = catalog?.Get(type);
            for (int k = 0; chip != null && k < g.Inputs.Count; k++)
            {
                for (int i = 0; i < chip.Pins.Count; i++)
                {
                    if (chip.Pins[i].Number == g.Inputs[k] && chip.Pins[i].Role == "enable")
                        return k;
                }
            }
            return -1;
        }

        // the output type of one output pin from the chip file, or empty when the chip or the pin
        // is not in the catalogue
        private static string GateOutputType(ChipCatalog? catalog, string type, int output)
        {
            ChipInfo? chip = catalog?.Get(type);
            if (chip == null)
                return "";
            for (int i = 0; i < chip.Pins.Count; i++)
            {
                if (chip.Pins[i].Number == output)
                    return chip.Pins[i].OutputType;
            }
            return "";
        }

        private static void ModernSymbol(SchematicDrawing d, Gate gate, string owner, double x, double y, double h)
        {
            double r = x + GateWidth, b = y + h, m = y + (h / 2);
            Confidence c = gate.Confidence;
            switch (gate.Kind)
            {
                case GateKind.And:
                case GateKind.Nand:
                    Path(d, c, owner, new[]
                    {
                        new PathSegment(PathOp.MoveTo, x, y),
                        new PathSegment(PathOp.LineTo, r - (h / 2), y),
                        new PathSegment(PathOp.ArcClockwiseTo, r - (h / 2), b, h / 2),
                        new PathSegment(PathOp.LineTo, x, b),
                        new PathSegment(PathOp.Close, x, y),
                    });
                    if (gate.Kind == GateKind.Nand)
                        Bubble(d, c, owner, r + 3, m);
                    break;
                case GateKind.Or:
                case GateKind.Nor:
                    Path(d, c, owner, new[]
                    {
                        new PathSegment(PathOp.MoveTo, x, y),
                        new PathSegment(PathOp.QuadTo, r, m, x + 22, y),
                        new PathSegment(PathOp.QuadTo, x, b, x + 22, b),
                        new PathSegment(PathOp.QuadTo, x, y, x + 8, m),
                        new PathSegment(PathOp.Close, x, y),
                    });
                    if (gate.Kind == GateKind.Nor)
                        Bubble(d, c, owner, r + 3, m);
                    break;
                case GateKind.Not:
                case GateKind.Buffer:
                    Path(d, c, owner, new[]
                    {
                        new PathSegment(PathOp.MoveTo, x, y),
                        new PathSegment(PathOp.LineTo, r - 4, m),
                        new PathSegment(PathOp.LineTo, x, b),
                        new PathSegment(PathOp.Close, x, y),
                    });
                    if (gate.Kind == GateKind.Not)
                        Bubble(d, c, owner, r - 1, m);
                    break;
                case GateKind.AndOrInvert:
                    ModernAoi(d, gate, c, owner, x, y, h);
                    break;
                default:
                    d.Items.Add(new DrawItem { Kind = DrawKind.Rect, Role = DrawRole.Symbol, Confidence = c, Owner = owner, X1 = x, Y1 = y, X2 = GateWidth, Y2 = h });
                    Text(d, DrawRole.Symbol, c, owner, x + 3, m + 3, "?", 8, TextAnchor.Start);
                    break;
            }
        }

        // Two AND shapes, one per input pair (the pair's pins sit at y + 12 and y + 24, and
        // y + 36 and y + 48), each joined by a short line to a NOR with its bubble. The NOR ends
        // AoiExtra further right than a plain gate, so the output pin line starts after the bubble.
        private static void ModernAoi(SchematicDrawing d, Gate gate, Confidence c, string owner, double x, double y, double h)
        {
            int pairs = Math.Max(1, gate.Inputs.Count / 2);
            double andW = 18, half = 10;
            double nx = x + andW + 6, nr = x + GateWidth + AoiExtra, m = y + (h / 2);
            double top = y + PinPitch - 2, bottom = y + (pairs * 2 * PinPitch) + 2;
            for (int i = 0; i < pairs; i++)
            {
                double cy = y + PinPitch + (i * 2 * PinPitch) + (PinPitch / 2);
                double ay = cy - half, ab = cy + half;
                Path(d, c, owner, new[]
                {
                    new PathSegment(PathOp.MoveTo, x, ay),
                    new PathSegment(PathOp.LineTo, x + andW - half, ay),
                    new PathSegment(PathOp.ArcClockwiseTo, x + andW - half, ab, half),
                    new PathSegment(PathOp.LineTo, x, ab),
                    new PathSegment(PathOp.Close, x, ay),
                });
                // into the NOR's curved back; nx + 4 is about where that curve is at this height
                Line(d, DrawRole.Symbol, c, owner, x + andW, cy, nx + 4, cy);
            }
            double w = nr - nx;
            Path(d, c, owner, new[]
            {
                new PathSegment(PathOp.MoveTo, nx, top),
                new PathSegment(PathOp.QuadTo, nr, m, nx + (w * 0.6), top),
                new PathSegment(PathOp.QuadTo, nx, bottom, nx + (w * 0.6), bottom),
                new PathSegment(PathOp.QuadTo, nx, top, nx + 8, m),
                new PathSegment(PathOp.Close, nx, top),
            });
            Bubble(d, c, owner, nr + 3, m);
        }

        /// <summary>
        /// A signal's key on the drawing's wire lists: its name, plus "_0" or "_1" when it has an
        /// active level, because two signals may share a name and differ only in that level.
        /// </summary>
        /// <param name="net">
        /// The signal.
        /// </param>
        /// <returns>
        /// BD15_0, BD15_1, or N_9B_2 for a signal without a level.
        /// </returns>
        public static string NetKey(Net net) => net.Active == ActiveLevel.None ? net.Name : net.Name + "_" + Subscript(net);

        /// <summary>
        /// ND's subscript on a signal name: 1 = active high, 0 = active low (manual page 2).
        /// </summary>
        /// <param name="net">
        /// The signal.
        /// </param>
        /// <returns>
        /// "1", "0", or empty when the signal has no active level.
        /// </returns>
        private static string Subscript(Net net)
            => net.Active == ActiveLevel.None ? "" : net.Active == ActiveLevel.High ? "1" : "0";

        private static DrawItem Text(SchematicDrawing d, DrawRole role, Confidence c, string owner, double x, double y,
            string text, double size, TextAnchor anchor)
        {
            DrawItem t = new() { Kind = DrawKind.Text, Role = role, Confidence = c, Owner = owner, X1 = x, Y1 = y, Text = text, FontSize = size, Anchor = anchor };
            d.Items.Add(t);
            return t;
        }

        private static void Line(SchematicDrawing d, DrawRole role, Confidence c, string owner, double x1, double y1, double x2, double y2)
            => d.Items.Add(new DrawItem { Kind = DrawKind.Line, Role = role, Confidence = c, Owner = owner, X1 = x1, Y1 = y1, X2 = x2, Y2 = y2 });

        private static void Path(SchematicDrawing d, Confidence c, string owner, PathSegment[] path)
            => d.Items.Add(new DrawItem { Kind = DrawKind.Path, Role = DrawRole.Symbol, Confidence = c, Owner = owner, Path = path });

        private static void Bubble(SchematicDrawing d, Confidence c, string owner, double cx, double cy)
            => d.Items.Add(new DrawItem { Kind = DrawKind.Circle, Role = DrawRole.Symbol, Confidence = c, Owner = owner, X1 = cx, Y1 = cy, X2 = 3 });

        /// <summary>
        /// One chip as measured before it is placed.
        /// </summary>
        private sealed class PartPlan
        {
            public Part Part = null!;
            public List<Gate> Gates = new();
            public List<double> GateY = new();
            public List<PinPlan> Pins = new();
            // gates drawn on their own (Gate.Place), each with its pins and the top left of its
            // symbol on the sheet (set in Build, once the room on the left is known)
            public List<Gate> Apart = new();
            public List<List<PinPlan>> ApartPins = new();
            public List<DrawPoint> ApartAt = new();
            public double X, Y, Width, Height, LeftReach, RightReach;
            // drawn turned round: inputs on the right, outputs on the left (FaceConnectors)
            public bool Mirrored;
        }

        /// <summary>
        /// One drawn pin: where its end is (first relative to the frame, then on the sheet), which
        /// side it leaves on, and its signal.
        /// </summary>
        private sealed class PinPlan
        {
            public string At = "";
            public int Number;
            public int Side;

            // the direction a wire leaves the pin end when it is not along Side: +2 down, -2 up
            // (a port on the bottom or top edge of a block box); 0 means along Side
            public int Outward;
            public double X, Y;
            public string Owner = "";
            public string Name = "";

            // true for a pin of a passive part: a supply line on it is drawn as a supply symbol
            public bool Passive;

            // the small 0 after an inverted pin's name in subscript style, else empty
            public string NameSubscript = "";
            public Net? Net;
            public Confidence Confidence;
        }
    }
}
