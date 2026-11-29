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
    /// The card's connectors drawn as parts: one box per connector (the backplane P, a front
    /// connector F, or P.A, P.B ... once the letter is known), left or right of the chips, on
    /// the side and at the height where its wires are shortest, or where it was put by hand. The box
    /// has a header with the connector's name, and one row per pin the sheet uses, in pin order:
    /// the pin number, the signal's name in the chosen style and, when the catalogue names that
    /// pin differently, the catalogue's name too (IOXE = BIOXE). Each pin has a pin line and an
    /// end like a chip pin, so its signal gets a net label there and is picked and traced the same
    /// way. A signal that goes to a connector is never drawn as a wire (FORMAT.md, "Wire or label").
    /// </summary>
    public static partial class SheetLayout
    {
        /// <summary>
        /// Space left between the chips and the first connector box, and between two boxes.
        /// </summary>
        private const double ConnectorGap = 150;

        /// <summary>
        /// Fills the bus catalogues in the options for the sheet's bus, read once and kept there
        /// until the bus changes.
        /// </summary>
        /// <param name="netlist">
        /// The sheet.
        /// </param>
        /// <param name="options">
        /// The options; their chip catalogue says where the catalogue folder is.
        /// </param>
        private static void LoadBusCatalogues(Netlist netlist, LayoutOptions options)
        {
            MachineBus bus = netlist.Sheet.Bus ?? MachineBus.Unknown;
            string? folder = options.Catalog?.Folder;
            if (options.BusSignals == null || options.BusSignals.Bus != bus)
                options.BusSignals = BusCatalog.Load(folder, bus);
            if (options.ConnectorTypes == null || options.ConnectorTypes.Bus != bus)
                options.ConnectorTypes = ConnectorCatalog.Load(folder, bus);
        }

        /// <summary>
        /// Measures a box for every connector the sheet's signals use. The boxes are not placed
        /// yet: <see cref="ChooseConnectorSides"/> and <see cref="PlaceConnectors"/> do that.
        /// </summary>
        /// <param name="netlist">
        /// The sheet.
        /// </param>
        /// <param name="netByPin">
        /// The signal on each pin.
        /// </param>
        /// <param name="options">
        /// What to show, with the bus catalogues.
        /// </param>
        /// <returns>
        /// The boxes, in connector order.
        /// </returns>
        private static List<ConnectorPlan> MeasureConnectors(Netlist netlist, Dictionary<string, Net> netByPin, LayoutOptions options)
        {
            // which connectors, and which of their pins, the signals use
            Dictionary<string, List<int>> used = new(StringComparer.Ordinal);
            List<string> refs = new();
            // a dictionary has no index, so foreach walks it
            foreach (KeyValuePair<string, Net> kv in netByPin)
            {
                int dot = kv.Key.LastIndexOf('.');
                if (dot <= 0)
                    continue;
                string reference = kv.Key.Substring(0, dot);
                if (!ConnectorPins.IsConnector(reference))
                    continue;
                if (!used.TryGetValue(reference, out List<int>? pins))
                {
                    pins = new List<int>();
                    used[reference] = pins;
                    refs.Add(reference);
                }
                // the pin key: a row pin (a17) sorts by row, then number (see ConnectorPins)
                if (ConnectorPins.TryParsePin(kv.Key.AsSpan(dot + 1), out int key))
                    pins.Add(key);
            }
            refs.Sort(ConnectorPins.Compare);

            List<ConnectorPlan> plans = new();
            for (int r = 0; r < refs.Count; r++)
            {
                string reference = refs[r];
                List<int> pins = used[reference];
                pins.Sort();
                ConnectorInfo? type = TypeOf(netlist, reference, options);
                ConnectorUse? use = UseOf(netlist, reference);
                // the boxes of their own (connectors[].boxes) take the pins they name, in the
                // order written; the connector's own box keeps the rest
                List<ConnectorBox>? boxes = use?.Boxes;
                int count = boxes == null ? 0 : boxes.Count;
                List<int>[] taken = new List<int>[count];
                List<int> rest = new();
                List<(int First, int Last)>[] ranges = new List<(int First, int Last)>[count];
                for (int b = 0; b < count; b++)
                {
                    taken[b] = new List<int>();
                    // a box whose pins cannot be read takes none; the sheet check names it
                    if (ConnectorBox.TryParseRanges(boxes![b].Pins, out ranges[b]) != null)
                        ranges[b].Clear();
                }
                for (int i = 0; i < pins.Count; i++)
                {
                    int into = -1;
                    for (int b = 0; b < count && into < 0; b++)
                    {
                        if (ConnectorBox.Holds(ranges[b], pins[i]))
                            into = b;
                    }
                    if (into < 0)
                        rest.Add(pins[i]);
                    else
                        taken[into].Add(pins[i]);
                }
                string name = ConnectorPins.Name(reference, netlist.Sheet.Bus);
                if (rest.Count > 0)
                    plans.Add(MeasureBox(netlist, netByPin, options, reference, reference, name, type, use, null, rest));
                for (int b = 0; b < count; b++)
                {
                    if (taken[b].Count == 0)
                        continue;
                    ConnectorBox box = boxes![b];
                    plans.Add(MeasureBox(netlist, netByPin, options, reference, ConnectorBox.KeyOf(reference, box.Name), box.Title ?? name + " " + box.Name, type, use, box, taken[b]));
                }
            }
            return plans;
        }

        // one box: the pins it holds, in pin order, each a row with its number, signal and the
        // catalogue's name
        private static ConnectorPlan MeasureBox(Netlist netlist, Dictionary<string, Net> netByPin, LayoutOptions options, string reference, string key, string title,
            ConnectorInfo? type, ConnectorUse? use, ConnectorBox? box, List<int> pins)
        {
            ConnectorPlan plan = new() { Ref = reference, Key = key, Title = title, TypeTitle = type?.Title, Use = use, Box = box };
            double numberWidth = 0, nameWidth = 0, otherWidth = 0;
            for (int i = 0; i < pins.Count; i++)
            {
                string at = reference + "." + ConnectorPins.PinText(pins[i]);
                Net net = netByPin[at];
                ConnectorRow row = new()
                {
                    Number = ConnectorPins.Letter(reference) == null ? ConnectorPins.PinText(pins[i]) : ConnectorPins.Show(reference, pins[i], netlist.Sheet.Bus),
                    Net = net,
                    Other = CatalogueName(reference, pins[i], net, type, options),
                };
                plan.Rows.Add(row);
                plan.Numbers.Add(pins[i]);
                numberWidth = Math.Max(numberWidth, TextWidth(row.Number, "", PinFont));
                nameWidth = Math.Max(nameWidth, NameWidth(net, options.NameStyle) * PinFont / SignalFont);
                if (row.Other != null)
                    otherWidth = Math.Max(otherWidth, TextWidth(OtherText(row.Other), "", PinFont));
            }
            plan.NameX = Snap(numberWidth + 10);
            plan.OtherX = plan.NameX + nameWidth + 8;
            double width = plan.OtherX + otherWidth + 6;
            width = Math.Max(width, TextWidth(plan.Title, "", LabelFont) + 10);
            plan.Width = Snap(width + 6);
            plan.Height = Snap(HeaderHeight + 8 + (pins.Count * PinPitch) + 6);
            return plan;
        }

        /// <summary>
        /// Picks for every connector box placed automatically whether it goes left or right of the
        /// chips: the side its chips are nearer to, by the mean X of the chip pins its signals go
        /// to. Supply lines and signals with more than <see cref="MaxWiredPins"/> chip pins keep
        /// their tags, so they do not count. The pins go on the side of the box that faces the
        /// chips. A box placed by hand keeps the pin side stored, or gets the pins on the side
        /// that faces the middle of the chips.
        /// </summary>
        /// <param name="connectors">
        /// The measured boxes.
        /// </param>
        /// <param name="plans">
        /// The chips, placed (pin positions relative to their frames).
        /// </param>
        /// <param name="shift">
        /// The room added on the left so far (0 on the first pass).
        /// </param>
        /// <param name="style">
        /// How signal names are written (for the width of a box with its pins on an edge).
        /// </param>
        /// <returns>
        /// True when any box goes left of the chips.
        /// </returns>
        private static bool ChooseConnectorSides(List<ConnectorPlan> connectors, PartPlan[] plans, double shift, SignalNameStyle style)
        {
            double minX = double.MaxValue, maxX = double.MinValue;
            Dictionary<string, double> pinX = new(StringComparer.Ordinal);
            for (int i = 0; i < plans.Length; i++)
            {
                minX = Math.Min(minX, plans[i].X);
                maxX = Math.Max(maxX, plans[i].X + plans[i].Width);
                for (int j = 0; j < plans[i].Pins.Count; j++)
                    pinX[plans[i].Pins[j].At] = plans[i].X + plans[i].Pins[j].X;
                // a gate drawn on its own: its pins are where it stands (docs/BUGS.md B34)
                for (int k = 0; k < plans[i].Apart.Count; k++)
                {
                    List<PinPlan> pins = plans[i].ApartPins[k];
                    for (int j = 0; j < pins.Count; j++)
                        pinX[pins[j].At] = FromMm(plans[i].Apart[k].Place!.X) + shift + pins[j].X;
                }
            }
            double middle = plans.Length == 0 ? 0 : (minX + maxX) / 2;
            bool anyLeft = false;
            for (int c = 0; c < connectors.Count; c++)
            {
                ConnectorPlan plan = connectors[c];
                string? stored = plan.StoredPinSide;
                // a box placed by hand may have its pins on its top or bottom edge: a row of
                // columns, the wires leaving up or down (an automatic box keeps them on a side)
                if (plan.Position != null && (stored == "top" || stored == "bottom"))
                {
                    plan.PinSide = stored == "top" ? -2 : 2;
                    plan.Left = plan.FixedSide != 0 ? plan.FixedSide < 0 : MeanOf(plan, pinX, middle) < middle;
                    anyLeft |= plan.Left;
                    EdgeShape(plan, style);
                    continue;
                }
                // the side is chosen from the chips even for a box moved by hand, so moving the box
                // never changes the room on the left and so never moves the chips
                plan.Left = plan.FixedSide != 0 ? plan.FixedSide < 0 : MeanOf(plan, pinX, middle) < middle;
                anyLeft |= plan.Left;
                if (plan.Position != null)
                {
                    double centre = FromMm(plan.Position.X) + shift + (plan.Width / 2);
                    plan.PinSide = stored == "left" ? -1 : stored == "right" ? 1 : (centre < middle ? 1 : -1);
                    continue;
                }
                plan.PinSide = stored == "left" ? -1 : stored == "right" ? 1 : (plan.Left ? 1 : -1);
            }
            return anyLeft;
        }

        /// <summary>
        /// Measures a box whose pins are on its top or bottom edge: one column per pin, in pin
        /// order, each as wide as the widest of its pin number, signal name, catalogue name and
        /// half the room a net label at its pin needs; under the header, three lines (number,
        /// name, catalogue name) written in the middle of each column.
        /// </summary>
        /// <param name="plan">
        /// The connector box, measured as a side box.
        /// </param>
        /// <param name="style">
        /// How signal names are written.
        /// </param>
        private static void EdgeShape(ConnectorPlan plan, SignalNameStyle style)
        {
            plan.Columns.Clear();
            double x = 0;
            for (int i = 0; i < plan.Rows.Count; i++)
            {
                ConnectorRow row = plan.Rows[i];
                double w = Math.Max(TextWidth(row.Number, "", PinFont), NameWidth(row.Net, style) * PinFont / SignalFont);
                if (row.Other != null)
                    w = Math.Max(w, TextWidth(OtherText(row.Other), "", PinFont));
                // a net label at a top or bottom pin is written to the right of its pin end
                w = Math.Max(w, LabelWidth(row.Net, style) / 2);
                w = Snap(Math.Max(w + 8, 2 * PinPitch));
                // the pin stands in the middle of its column, on the router's grid
                plan.Columns.Add(Snap(x + (w / 2)));
                x += w;
            }
            plan.Width = Snap(Math.Max(x + 6, TextWidth(plan.Title, "", LabelFont) + 16));
            plan.Height = Snap(HeaderHeight + 8 + (3 * (PinFont + 4)) + 6);
        }

        /// <summary>
        /// The mean of a coordinate over the chip pins a connector's wired signals go to.
        /// </summary>
        /// <param name="plan">
        /// The connector box.
        /// </param>
        /// <param name="at">
        /// The coordinate of every chip pin, by pin reference.
        /// </param>
        /// <param name="none">
        /// What to give when no signal of the box reaches a chip pin.
        /// </param>
        /// <returns>
        /// The mean.
        /// </returns>
        private static double MeanOf(ConnectorPlan plan, Dictionary<string, double> at, double none)
        {
            double sum = 0;
            int count = 0;
            for (int r = 0; r < plan.Rows.Count; r++)
            {
                Net net = plan.Rows[r].Net;
                // supply lines and wide signals keep their tags, so they pull nowhere
                if (ChipPinCount(net) > MaxWiredPins)
                    continue;
                for (int k = 0; k < net.Pins.Count; k++)
                {
                    if (at.TryGetValue(net.Pins[k].At, out double v))
                    {
                        sum += v;
                        count++;
                    }
                }
            }
            return count == 0 ? none : sum / count;
        }

        /// <summary>
        /// Turns round (mirrors) every chip whose line pins face away from their connector box.
        /// A line pin is a chip pin whose signal also goes to a connector pin and has at most
        /// <see cref="MaxWiredPins"/> chip pins, so it is drawn as a wire to the box. When all of
        /// a chip's line pins are on one side of it (a line receiver's inputs, a line driver's
        /// outputs) and every box they go to stands on the other side, the chip is drawn turned
        /// round: its pins and symbols mirrored left to right, so the wires leave towards the box
        /// instead of looping round the chip. A chip placed by hand, a passive part, and a box
        /// with its pins on its top or bottom edge are left as they are.
        /// </summary>
        /// <param name="plans">
        /// The chips, placed once (their X is used to tell which side a box is on).
        /// </param>
        /// <param name="connectors">
        /// The measured boxes, sides chosen.
        /// </param>
        /// <param name="shift">
        /// The room added on the left for connector boxes.
        /// </param>
        /// <returns>
        /// True when any chip was turned round (the chips must then be placed again).
        /// </returns>
        private static bool FaceConnectors(PartPlan[] plans, List<ConnectorPlan> connectors, double shift)
        {
            // which box holds each connector pin
            Dictionary<string, ConnectorPlan> boxOf = new(StringComparer.Ordinal);
            for (int c = 0; c < connectors.Count; c++)
            {
                ConnectorPlan plan = connectors[c];
                for (int r = 0; r < plan.Rows.Count; r++)
                    boxOf[plan.Ref + "." + ConnectorPins.PinText(plan.Numbers[r])] = plan;
            }
            bool any = false;
            for (int i = 0; i < plans.Length; i++)
            {
                PartPlan chip = plans[i];
                // a hand choice (parts[].turned, true or false) wins over this one
                if (chip.Mirrored || chip.Part.Turned != null || PassiveParts.IsPassive(chip.Part.Type) || chip.Part.Position != null)
                    continue;
                int side = 0;
                bool mixed = false, awayAll = true;
                double centre = chip.X + (chip.Width / 2) + shift;
                for (int j = 0; j < chip.Pins.Count && !mixed; j++)
                {
                    PinPlan p = chip.Pins[j];
                    if (p.Net == null || ChipPinCount(p.Net) > MaxWiredPins)
                        continue;
                    for (int k = 0; k < p.Net.Pins.Count; k++)
                    {
                        if (!boxOf.TryGetValue(p.Net.Pins[k].At, out ConnectorPlan? box))
                            continue;
                        if (side == 0)
                            side = p.Side;
                        else if (side != p.Side)
                            mixed = true;
                        if (box.PinSide == -2 || box.PinSide == 2)
                        {
                            awayAll = false;
                            continue;
                        }
                        // the box's middle: at its stored place, or left of the chips or right of them
                        bool boxLeft = box.Position != null
                            ? FromMm(box.Position.X) + shift + (box.Width / 2) < centre
                            : box.Left;
                        if ((boxLeft ? -1 : 1) == p.Side)
                            awayAll = false;
                    }
                }
                if (side == 0 || mixed || !awayAll)
                    continue;
                Mirror(chip);
                any = true;
            }
            return any;
        }

        /// <summary>
        /// Turns a measured chip round: every pin goes to the other side of the frame at the
        /// same height, and the room kept for labels on each side swaps.
        /// </summary>
        /// <param name="chip">
        /// The chip, measured (pin X relative to its frame).
        /// </param>
        private static void Mirror(PartPlan chip)
        {
            chip.Mirrored = true;
            for (int j = 0; j < chip.Pins.Count; j++)
            {
                chip.Pins[j].X = chip.Width - chip.Pins[j].X;
                chip.Pins[j].Side = -chip.Pins[j].Side;
            }
            (chip.LeftReach, chip.RightReach) = (chip.RightReach, chip.LeftReach);
        }

        /// <summary>
        /// How much room the boxes left of the chips need: the widest of them, its pin
        /// lines, and the gap for the labels at its pins.
        /// </summary>
        /// <param name="connectors">
        /// The measured boxes, sides chosen.
        /// </param>
        /// <returns>
        /// The room in drawing units, 0 when no box goes left.
        /// </returns>
        private static double LeftConnectorRoom(List<ConnectorPlan> connectors)
        {
            double widest = 0;
            for (int c = 0; c < connectors.Count; c++)
            {
                if (connectors[c].Left)
                    widest = Math.Max(widest, connectors[c].Width);
            }
            return widest == 0 ? 0 : Snap(widest + PinOut + ConnectorGap);
        }

        /// <summary>
        /// Puts every connector box in its place and makes its pins. A box placed by hand goes to
        /// its stored position. An automatic box goes on its side (left of the chips at the margin,
        /// or right of everything), level with the mean height of the chip pins its signals go to,
        /// and boxes on one side are pushed down so none covers another.
        /// </summary>
        /// <param name="connectors">
        /// The measured boxes, sides chosen.
        /// </param>
        /// <param name="plans">
        /// The chips, placed (pin positions relative to their frames).
        /// </param>
        /// <param name="right">
        /// The right edge of everything drawn so far.
        /// </param>
        /// <param name="shift">
        /// The room added on the left for connector boxes; stored positions move with it.
        /// </param>
        private static void PlaceConnectors(List<ConnectorPlan> connectors, PartPlan[] plans, double right, double shift)
        {
            Dictionary<string, double> pinY = new(StringComparer.Ordinal);
            for (int i = 0; i < plans.Length; i++)
            {
                for (int j = 0; j < plans[i].Pins.Count; j++)
                    pinY[plans[i].Pins[j].At] = plans[i].Y + plans[i].Pins[j].Y;
                // a gate drawn on its own: its pins are where it stands (docs/BUGS.md B34)
                for (int k = 0; k < plans[i].Apart.Count; k++)
                {
                    List<PinPlan> pins = plans[i].ApartPins[k];
                    for (int j = 0; j < pins.Count; j++)
                        pinY[pins[j].At] = FromMm(plans[i].Apart[k].Place!.Y) + pins[j].Y;
                }
            }
            double top = Margin + 42;
            List<ConnectorPlan> auto = new();
            for (int c = 0; c < connectors.Count; c++)
            {
                ConnectorPlan plan = connectors[c];
                if (plan.Position != null)
                {
                    plan.X = Snap(FromMm(plan.Position.X) + shift);
                    plan.Y = Snap(FromMm(plan.Position.Y));
                    continue;
                }
                double wanted = MeanOf(plan, pinY, top + (plan.Height / 2)) - (plan.Height / 2);
                plan.Y = Snap(Math.Max(top, wanted));
                plan.X = plan.Left ? Snap(Margin) : Snap(right + ConnectorGap);
                auto.Add(plan);
            }
            // on each side, top to bottom by wanted height, none covering the one above
            auto.Sort(static (a, b) => a.Y.CompareTo(b.Y));
            double leftBottom = 0, rightBottom = 0;
            for (int i = 0; i < auto.Count; i++)
            {
                ConnectorPlan plan = auto[i];
                double bottom = plan.Left ? leftBottom : rightBottom;
                if (plan.Y < bottom)
                    plan.Y = Snap(bottom);
                if (plan.Left)
                    leftBottom = plan.Y + plan.Height + PartGap;
                else
                    rightBottom = plan.Y + plan.Height + PartGap;
            }
            for (int c = 0; c < connectors.Count; c++)
                MakeConnectorPins(connectors[c]);
        }

        /// <summary>
        /// The pin ends of a placed box, on the side its pins face.
        /// </summary>
        /// <param name="plan">
        /// The connector box, placed.
        /// </param>
        private static void MakeConnectorPins(ConnectorPlan plan)
        {
            if (plan.PinSide == -2 || plan.PinSide == 2)
            {
                // a row of pins on the top or bottom edge; the wire leaves up or down, and a net
                // label is written to the right of the pin end, as at a block box's top port
                for (int i = 0; i < plan.Rows.Count; i++)
                {
                    string at = plan.Ref + "." + ConnectorPins.PinText(plan.Numbers[i]);
                    plan.Pins.Add(new PinPlan
                    {
                        At = at, Number = plan.Numbers[i], Side = 1, Outward = plan.PinSide,
                        X = plan.X + plan.Columns[i],
                        Y = plan.PinSide < 0 ? plan.Y - PinOut : plan.Y + plan.Height + PinOut,
                        Owner = "pin:" + at, Name = "", Net = plan.Rows[i].Net, Confidence = Confidence.Read,
                    });
                }
                return;
            }
            for (int i = 0; i < plan.Rows.Count; i++)
            {
                string at = plan.Ref + "." + ConnectorPins.PinText(plan.Numbers[i]);
                plan.Pins.Add(new PinPlan
                {
                    At = at,
                    Number = plan.Numbers[i],
                    Side = plan.PinSide,
                    X = plan.PinSide < 0 ? plan.X - PinOut : plan.X + plan.Width + PinOut,
                    // header 16 + 8 + half a pitch = 30, five grid steps: every pin end is on the
                    // router's grid, so a wire ends exactly at the pin
                    Y = plan.Y + HeaderHeight + 8 + ((i + 0.5) * PinPitch),
                    Owner = "pin:" + at,
                    Name = "",
                    Net = plan.Rows[i].Net,
                    Confidence = Confidence.Read,
                });
            }
        }

        /// <summary>
        /// How many chip pins (not connector pins) a signal has.
        /// </summary>
        /// <param name="net">
        /// The signal.
        /// </param>
        /// <returns>
        /// The count.
        /// </returns>
        private static int ChipPinCount(Net net)
        {
            int n = 0;
            for (int k = 0; k < net.Pins.Count; k++)
            {
                string at = net.Pins[k].At;
                int dot = at.LastIndexOf('.');
                if (dot > 0 && !ConnectorPins.IsConnector(at.Substring(0, dot)))
                    n++;
            }
            return n;
        }

        /// <summary>
        /// The sheet's <c>connectors</c> entry for a connector, or null.
        /// </summary>
        /// <param name="netlist">
        /// The sheet.
        /// </param>
        /// <param name="reference">
        /// The connector, such as P.
        /// </param>
        /// <returns>
        /// The entry, or null.
        /// </returns>
        private static ConnectorUse? UseOf(Netlist netlist, string reference)
        {
            List<ConnectorUse>? uses = netlist.Connectors;
            for (int i = 0; uses != null && i < uses.Count; i++)
            {
                if (uses[i].Ref == reference)
                    return uses[i];
            }
            return null;
        }

        /// <summary>
        /// The catalogue entry the sheet names for a connector (its <c>connectors</c> section),
        /// when that entry is for the sheet's bus; else null.
        /// </summary>
        private static ConnectorInfo? TypeOf(Netlist netlist, string reference, LayoutOptions options)
        {
            List<ConnectorUse>? uses = netlist.Connectors;
            for (int i = 0; uses != null && i < uses.Count; i++)
            {
                if (uses[i].Ref == reference && uses[i].Catalog != null)
                    return options.ConnectorTypes?.Get(uses[i].Catalog!);
            }
            return null;
        }

        /// <summary>
        /// The catalogue's name for a connector pin when it differs from the signal's name on the
        /// sheet: the bus-signal catalogue by pin for the backplane (pin 11 is BIOXE where the card
        /// says IOXE), the connector catalogue for any connector. Null when they agree or neither
        /// knows the pin.
        /// </summary>
        private static string? CatalogueName(string reference, int pin, Net net, ConnectorInfo? type, LayoutOptions options)
        {
            string? name = null;
            BusSignal? bus = null;
            if (ConnectorPins.Kind(reference) == 'P' && options.BusSignals != null)
            {
                bus = options.BusSignals.ByPin(ConnectorPins.Letter(reference), pin);
                name = bus?.Name;
            }
            if (name == null && type != null && type.PinNames.TryGetValue(pin, out string? n))
                name = n;
            if (name == null || string.Equals(name, net.Name, StringComparison.OrdinalIgnoreCase))
                return null;
            // "RECEIVER TIMING (V.24 17)" on a pin the sheet calls RECEIVER TIMING: show only
            // what the catalogue adds
            if (name.StartsWith(net.Name + " ", StringComparison.OrdinalIgnoreCase))
                return name.Substring(net.Name.Length + 1);
            // a bus line is written with its level in the chosen name style, like every signal:
            // the sheet's BD~01 is the bus's active-low BD1, so "= ~BD1" (or /BD1, BD1_0), never
            // a bare "= BD1", which would read as the active-high line
            if (bus != null)
                return SignalNames.Bus(bus, options.NameStyle);
            return name;
        }

        /// <summary>
        /// The catalogue's text on a row: "= BIOXE" for another name, as it is for an addition
        /// in brackets such as "(V.24 17)".
        /// </summary>
        private static string OtherText(string other) => other.StartsWith('(') ? other : "= " + other;

        /// <summary>
        /// Draws a connector box: outline, header band with its name, the catalogue's title above
        /// it, and per pin the number, the signal name, the catalogue's name, the pin line and the
        /// pin dot.
        /// </summary>
        private static void DrawConnector(SchematicDrawing d, ConnectorPlan plan, LayoutOptions options)
        {
            string owner = "conn:" + plan.Key;
            d.Items.Add(new DrawItem { Kind = DrawKind.GroupStart, Owner = owner });
            d.Items.Add(new DrawItem
            {
                Kind = DrawKind.Rect, Role = DrawRole.PartOutline, Confidence = Confidence.Read, Owner = owner,
                X1 = plan.X, Y1 = plan.Y, X2 = plan.Width, Y2 = plan.Height,
            });
            d.Items.Add(new DrawItem
            {
                Kind = DrawKind.Rect, Role = DrawRole.BlockHeader, Confidence = Confidence.Read, Owner = owner,
                X1 = plan.X, Y1 = plan.Y, X2 = plan.Width, Y2 = HeaderHeight,
            });
            DrawItem title = Text(d, DrawRole.PartLabel, Confidence.Read, owner, plan.X + 4, plan.Y + HeaderHeight - 4, plan.Title, LabelFont, TextAnchor.Start);
            title.Bold = true;
            if (plan.TypeTitle != null)
                Text(d, DrawRole.Note, Confidence.Read, owner, plan.X, plan.Y - 5, plan.TypeTitle, PinFont, TextAnchor.Start);
            if (plan.PinSide == -2 || plan.PinSide == 2)
            {
                DrawEdgePins(d, plan, options);
                d.ConnectorFrames[plan.Key] = new PartFrame(plan.X, plan.Y, plan.Width, plan.Height);
                d.Items.Add(new DrawItem { Kind = DrawKind.GroupEnd, Owner = owner });
                return;
            }
            bool right = plan.PinSide > 0;
            double edge = right ? plan.X + plan.Width : plan.X;
            TextAnchor anchor = right ? TextAnchor.End : TextAnchor.Start;
            for (int i = 0; i < plan.Pins.Count; i++)
            {
                PinPlan p = plan.Pins[i];
                ConnectorRow row = plan.Rows[i];
                double baseLine = p.Y + 2.5;
                Line(d, DrawRole.PinLine, Confidence.Read, p.Owner, edge, p.Y, p.X, p.Y);
                // the columns run from the pin side inwards: number, signal name, catalogue name.
                // The number is the pin's name on a connector, so it stays when pin numbers are hidden
                Text(d, DrawRole.PinName, Confidence.Read, p.Owner, right ? edge - 4 : edge + 4, baseLine, row.Number, PinFont, anchor);
                DrawItem name = Text(d, DrawRole.PinName, Confidence.Read, "pin:" + p.At, right ? edge - plan.NameX : edge + plan.NameX, baseLine, row.Net.Name, PinFont, anchor);
                SetName(name, row.Net, options.NameStyle);
                if (row.Other != null)
                    Text(d, DrawRole.Note, Confidence.Read, "pin:" + p.At, right ? edge - plan.OtherX : edge + plan.OtherX, baseLine, OtherText(row.Other), PinFont, anchor);
                PinDot(d, p.At, p.X, p.Y);
            }
            d.ConnectorFrames[plan.Key] = new PartFrame(plan.X, plan.Y, plan.Width, plan.Height);
            d.Items.Add(new DrawItem { Kind = DrawKind.GroupEnd, Owner = owner });
        }

        /// <summary>
        /// The pins of a box with its pins on the top or bottom edge: per column the pin line out
        /// of the edge, and under the header the pin number, the signal name and the catalogue's
        /// name, each in the middle of the column.
        /// </summary>
        private static void DrawEdgePins(SchematicDrawing d, ConnectorPlan plan, LayoutOptions options)
        {
            double edge = plan.PinSide < 0 ? plan.Y : plan.Y + plan.Height;
            double line = PinFont + 4;
            double first = plan.Y + HeaderHeight + 4 + PinFont;
            for (int i = 0; i < plan.Pins.Count; i++)
            {
                PinPlan p = plan.Pins[i];
                ConnectorRow row = plan.Rows[i];
                Line(d, DrawRole.PinLine, Confidence.Read, p.Owner, p.X, edge, p.X, p.Y);
                Text(d, DrawRole.PinName, Confidence.Read, p.Owner, p.X, first, row.Number, PinFont, TextAnchor.Middle);
                DrawItem name = Text(d, DrawRole.PinName, Confidence.Read, "pin:" + p.At, p.X, first + line, row.Net.Name, PinFont, TextAnchor.Middle);
                SetName(name, row.Net, options.NameStyle);
                if (row.Other != null)
                    Text(d, DrawRole.Note, Confidence.Read, "pin:" + p.At, p.X, first + (2 * line), OtherText(row.Other), PinFont, TextAnchor.Middle);
                PinDot(d, p.At, p.X, p.Y);
            }
        }

        /// <summary>
        /// One connector box as measured and placed.
        /// </summary>
        private sealed class ConnectorPlan
        {
            // the connector (pin references start with it)
            public string Ref = "";
            // the box's name in owners and frames: the connector, or P#modem for a box of its own
            public string Key = "";
            // the box of its own this plan draws, or null for the connector's own box
            public ConnectorBox? Box;
            public string Title = "";
            public string? TypeTitle;
            public List<PinPlan> Pins = new();
            public List<ConnectorRow> Rows = new();
            public List<int> Numbers = new();
            // for pins on the top or bottom edge: each pin's X from the box's left edge
            public List<double> Columns = new();
            public ConnectorUse? Use;
            public bool Left;
            // -1 pins on the left, 1 on the right, -2 on the top edge, 2 on the bottom edge
            public int PinSide = -1;
            public double X, Y, Width, Height, NameX, OtherX;

            // where the box was put by hand: a box of its own keeps its own place
            public Point? Position => Box != null ? Box.Position : Use?.Position;

            // the pin side stored for the box, or null
            public string? StoredPinSide => Box != null ? Box.PinSide : Use?.PinSide;

            // the side of the chips the sheet asks for: -1 left, 1 right, 0 chosen from the chips
            public int FixedSide => Box?.Side == "left" ? -1 : Box?.Side == "right" ? 1 : 0;
        }

        /// <summary>
        /// The text of one connector row.
        /// </summary>
        private sealed class ConnectorRow
        {
            public string Number = "";
            public Net Net = null!;
            public string? Other;
        }
    }
}
