//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using RetroSchematic.Model;

namespace RetroSchematic.Recognition
{
    /// <summary>
    /// Reads the wires of a scanned page down to pins: finds the wires (<see cref="WireFinder"/>),
    /// reads the number beside each wire end on a box (<see cref="PinNumberReader"/>), and settles
    /// which pin of the chip each end is.
    /// </summary>
    /// <remarks>
    /// <para>
    /// A pin is settled only from what is on the page and in the chip file: the numbers read at
    /// all the ends of one part are matched to the pins that chip has, each pin used once, so
    /// that the readings fit best together. An end is settled when the chance of its pin among
    /// the chip's pins is at least <c>sure</c>. On a gate box the settled pins must all belong to
    /// one gate of the chip; if they do not, none of the box's ends is settled.
    /// </para>
    /// <para>
    /// Supply pins are not matched: a drawing does not show them on the symbol.
    /// </para>
    /// </remarks>
    public static class WireReader
    {
        // the chance given to "this end is no pin of the chip": an end fits this better than a
        // pin it reads as with less than this chance
        private const double NoPin = 0.02;

        /// <summary>
        /// The chip and gate boxes of one original page of a card, each with its part and that
        /// part's chip: the boxes tied to parts when the chips were placed.
        /// </summary>
        /// <param name="card">
        /// The card.
        /// </param>
        /// <param name="source">
        /// The original page, 1 = first.
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue.
        /// </param>
        /// <returns>
        /// The boxes, in the order the card stores them.
        /// </returns>
        public static List<WirePart> PartsOf(Netlist card, int source, ChipCatalog catalog)
        {
            Dictionary<string, string> typeOf = new(StringComparer.Ordinal);
            for (int i = 0; i < card.Parts.Count; i++)
                typeOf[card.Parts[i].Ref] = card.Parts[i].Type;
            List<WirePart> parts = new();
            List<SymbolBox>? boxes = card.SymbolBoxes;
            for (int i = 0; boxes != null && i < boxes.Count; i++)
            {
                SymbolBox b = boxes[i];
                if (b.Source != source || (b.Kind != "chip" && b.Kind != "gate"))
                    continue;
                ChipInfo? chip = b.Ref != null && typeOf.TryGetValue(b.Ref, out string? type) ? catalog.Get(type) : null;
                parts.Add(new WirePart(new WireBox((int)b.X, (int)b.Y, (int)b.Width, (int)b.Height), b.Ref, chip, b.Kind == "gate"));
            }
            return parts;
        }

        // how well a second wire end must read a pin number for it to rival the end that got the pin
        private const double Rival = 0.25;

        // how well an end with no number fits any pin
        private const double NoNumber = 0.05;

        // how often a number from 10 to 19 is seen as its last digit alone
        private const double LostOne = 0.1;

        // the chance given to "this gate symbol is no gate of the chip"
        private const double NoGate = 1e-6;

        /// <summary>
        /// Reads the wires of a page.
        /// </summary>
        /// <param name="page">
        /// The scanned page.
        /// </param>
        /// <param name="parts">
        /// The chip and gate boxes on the page with their parts.
        /// </param>
        /// <param name="analyser">
        /// The page analyser, for its letter network.
        /// </param>
        /// <param name="sure">
        /// How sure a pin reading must be to be settled, 0..1.
        /// </param>
        /// <param name="options">
        /// The sizes the wire finder works with; null for the defaults.
        /// </param>
        /// <param name="pinNet">
        /// The pin-number network, or null to read the digits one by one with the letter network.
        /// </param>
        /// <returns>
        /// The wires, the ends and the joined pins.
        /// </returns>
        public static WireReading Read(GreyImage page, IReadOnlyList<WirePart> parts, PageAnalyser analyser, double sure = 0.8, WireOptions? options = null, PinNumberNet? pinNet = null)
        {
            List<WireBox> boxes = new(parts.Count);
            for (int i = 0; i < parts.Count; i++)
                boxes.Add(parts[i].Box);
            WireFinding wires = WireFinder.Find(page, boxes, options);
            List<PinNumberReading> numbers = PinNumberReader.Read(page, wires, analyser, pinNet);
            WireReading reading = new(wires);

            // the ends of each part
            Dictionary<string, List<int>> endsOf = new(StringComparer.Ordinal);
            Dictionary<string, List<int>> gateEndsOf = new(StringComparer.Ordinal);
            for (int i = 0; i < numbers.Count; i++)
            {
                PinNumberReading r = numbers[i];
                int box = wires.Wires[r.Wire].Ends[r.End].Box;
                WirePart part = parts[box];
                WirePinEnd end = new() { Wire = r.Wire, End = r.End, Box = box, Part = part.Ref, Text = r.Text };
                reading.Ends.Add(end);
                if (part.Ref == null || part.Chip == null)
                {
                    end.Why = part.Ref == null ? "the box is tied to no part" : "the chip is not in the catalogue";
                    continue;
                }
                // On a gate symbol an end with no number still counts: the other pins of the
                // symbol say which gate it is, and that can leave one pin for it.
                bool gate = part.Gate && part.Chip.Gates.Count > 0;
                if (r.Digits == 0)
                {
                    end.Why = "no number found beside the wire";
                    if (!gate)
                        continue;
                }
                Dictionary<string, List<int>> group = gate ? gateEndsOf : endsOf;
                if (!group.TryGetValue(part.Ref, out List<int>? list))
                {
                    list = new List<int>();
                    group.Add(part.Ref, list);
                }
                list.Add(i);
            }

            // a Dictionary has no index to loop over
            foreach (KeyValuePair<string, List<int>> pair in endsOf)
                Settle(pair.Value, numbers, reading, parts, sure);
            // a Dictionary has no index to loop over
            foreach (KeyValuePair<string, List<int>> pair in gateEndsOf)
                SettleGates(pair.Value, numbers, reading, parts, sure);
            Rivals(reading);

            GateCheck(reading, parts);

            // the pins each wire joins
            List<string>?[] pins = new List<string>?[wires.Wires.Count];
            for (int i = 0; i < reading.Ends.Count; i++)
            {
                WirePinEnd e = reading.Ends[i];
                if (e.Pin == 0 || wires.Wires[e.Wire].HasLoop)
                    continue;
                string pin = e.Part + "." + e.Pin.ToString(System.Globalization.CultureInfo.InvariantCulture);
                pins[e.Wire] ??= new List<string>();
                if (!pins[e.Wire]!.Contains(pin))
                    pins[e.Wire]!.Add(pin);
            }
            for (int i = 0; i < pins.Length; i++)
            {
                if (pins[i] != null && pins[i]!.Count >= 2)
                    reading.Joined.Add(pins[i]!);
            }
            return reading;
        }

        // Matches the ends of one part to the pins of its chip, each pin once, so that the
        // readings fit best together, and settles the ends that are sure.
        private static void Settle(List<int> ends, List<PinNumberReading> numbers, WireReading reading, IReadOnlyList<WirePart> parts, double sure)
        {
            ChipInfo chip = parts[reading.Ends[ends[0]].Box].Chip!;
            List<int> pinNumbers = new();
            for (int i = 0; i < chip.Pins.Count; i++)
            {
                string role = chip.Pins[i].Role;
                if (role != "power" && role != "ground")
                    pinNumbers.Add(chip.Pins[i].Number);
            }
            int n = ends.Count, m = pinNumbers.Count;
            if (m == 0)
                return;

            // the chance of each pin at each end, among the chip's pins
            double[,] chance = new double[n, m];
            for (int i = 0; i < n; i++)
            {
                double sum = 0;
                for (int k = 0; k < m; k++)
                {
                    chance[i, k] = numbers[ends[i]].Chance(pinNumbers[k]);
                    sum += chance[i, k];
                }
                for (int k = 0; k < m; k++)
                    chance[i, k] = sum > 0 ? chance[i, k] / sum : 0;
            }

            // columns: the pins, then one "no pin" for every end
            double[,] cost = new double[n, m + n];
            for (int i = 0; i < n; i++)
            {
                for (int k = 0; k < m; k++)
                    cost[i, k] = -Math.Log(Math.Max(chance[i, k], 1e-9));
                for (int k = 0; k < n; k++)
                    cost[i, m + k] = -Math.Log(NoPin);
            }
            int[] pick = Assign(cost, n, m + n);
            for (int i = 0; i < n; i++)
            {
                WirePinEnd end = reading.Ends[ends[i]];
                if (pick[i] >= m)
                {
                    end.Why = "the number read (" + end.Text + ") fits no free pin of the chip";
                    continue;
                }
                end.Sure = chance[i, pick[i]];
                if (end.Sure < sure)
                {
                    end.Why = "the number is not read surely enough (" + end.Text + ")";
                    continue;
                }
                end.Pin = pinNumbers[pick[i]];
            }

            // Two ends that read the same pin number. Each pin is given once, so the matching
            // gave it to one of them, and which one is a toss-up: it must not decide anything.
            // On one wire they are the same pin (the line was found in two pieces) and both
            // get it. On two wires one of the readings is wrong, and neither is settled.
            for (int i = 0; i < n; i++)
            {
                WirePinEnd end = reading.Ends[ends[i]];
                if (pick[i] >= m || end.Sure < sure)
                    continue;
                for (int j = 0; j < n; j++)
                {
                    if (j == i || chance[j, pick[i]] < Rival)
                        continue;
                    WirePinEnd other = reading.Ends[ends[j]];
                    if (other.Wire == end.Wire)
                    {
                        other.Pin = pinNumbers[pick[i]];
                        other.Sure = chance[j, pick[i]];
                        other.Why = "";
                    }
                    else
                    {
                        string why = "two wire ends of this part read pin " + pinNumbers[pick[i]].ToString(System.Globalization.CultureInfo.InvariantCulture);
                        end.Pin = 0;
                        end.Why = why;
                        other.Pin = 0;
                        other.Why = why;
                    }
                }
            }
        }

        // How well a reading fits a pin number. A number from 10 to 19 is often seen as its last
        // digit alone, because the thin 1 runs into the wire or the outline; a reading of one
        // digit fits such a number too, less well. An end with no number fits every pin a little.
        private static double Fits(PinNumberReading reading, int pin)
        {
            if (reading.Digits == 0)
                return NoNumber;
            double chance = reading.Chance(pin);
            if (chance == 0 && reading.Digits == 1 && pin >= 10 && pin <= 19)
                chance = LostOne * reading.Chance(pin - 10);
            return chance;
        }

        // Settles the ends on the gate symbols of one part. Each symbol is one gate of the chip
        // and each gate is drawn once, so the symbols are matched to the gates as wholes: the
        // numbers at all ends of a symbol together say which gate it is, also when one of them
        // is misread or missing.
        private static void SettleGates(List<int> ends, List<PinNumberReading> numbers, WireReading reading, IReadOnlyList<WirePart> parts, double sure)
        {
            ChipInfo chip = parts[reading.Ends[ends[0]].Box].Chip!;
            List<Gate> gates = chip.Gates;
            // the symbols of the part, in the order their first end was found
            List<int> boxes = new();
            List<List<int>> endsOfBox = new();
            for (int i = 0; i < ends.Count; i++)
            {
                int box = reading.Ends[ends[i]].Box;
                int at = boxes.IndexOf(box);
                if (at < 0)
                {
                    at = boxes.Count;
                    boxes.Add(box);
                    endsOfBox.Add(new List<int>());
                }
                endsOfBox[at].Add(ends[i]);
            }
            int nb = boxes.Count, ng = gates.Count;

            // how well each symbol fits each gate, and which end is which pin then
            double[,] score = new double[nb, ng];
            int[,][] pinOf = new int[nb, ng][];
            for (int b = 0; b < nb; b++)
            {
                List<int> own = endsOfBox[b];
                for (int g = 0; g < ng; g++)
                {
                    List<int> pins = new(gates[g].Inputs) { gates[g].Output };
                    if (own.Count > pins.Count)
                        continue;
                    double[,] cost = new double[own.Count, pins.Count];
                    for (int i = 0; i < own.Count; i++)
                    {
                        for (int k = 0; k < pins.Count; k++)
                            cost[i, k] = -Math.Log(Math.Max(Fits(numbers[own[i]], pins[k]), 1e-9));
                    }
                    int[] pick = Assign(cost, own.Count, pins.Count);
                    double total = 0;
                    int[] chosen = new int[own.Count];
                    for (int i = 0; i < own.Count; i++)
                    {
                        total += cost[i, pick[i]];
                        chosen[i] = pins[pick[i]];
                    }
                    score[b, g] = Math.Exp(-total);
                    pinOf[b, g] = chosen;
                }
            }

            // each symbol its own gate
            double[,] boxCost = new double[nb, ng + nb];
            for (int b = 0; b < nb; b++)
            {
                for (int g = 0; g < ng; g++)
                    boxCost[b, g] = -Math.Log(Math.Max(score[b, g], 1e-300));
                for (int k = 0; k < nb; k++)
                    boxCost[b, ng + k] = -Math.Log(NoGate);
            }
            int[] gateOf = Assign(boxCost, nb, ng + nb);

            for (int b = 0; b < nb; b++)
            {
                List<int> own = endsOfBox[b];
                int g = gateOf[b];
                string? why = null;
                double sum = 0;
                for (int k = 0; k < ng; k++)
                    sum += score[b, k];
                double post = g < ng && sum > 0 ? score[b, g] / sum : 0;
                if (g >= ng || score[b, g] <= 0)
                {
                    int most = 0;
                    for (int k = 0; k < ng; k++)
                        most = Math.Max(most, gates[k].Inputs.Count + 1);
                    why = own.Count > most
                        ? "more wire ends at this gate symbol (" + own.Count.ToString(System.Globalization.CultureInfo.InvariantCulture) + ") than a gate of the chip has pins"
                        : "the numbers on this gate symbol fit no free gate of the chip";
                }
                else if (post < sure)
                {
                    why = "the numbers on this gate symbol fit more than one gate of the chip";
                }
                else
                {
                    // another symbol that reads as the same gate: one of the two is misread
                    for (int o = 0; o < nb && why == null; o++)
                    {
                        if (o != b && score[o, g] >= Rival * score[b, g])
                            why = "two gate symbols of this part read as the same gate";
                    }
                }
                if (why != null)
                {
                    for (int i = 0; i < own.Count; i++)
                    {
                        if (reading.Ends[own[i]].Why.Length == 0)
                            reading.Ends[own[i]].Why = why;
                    }
                    continue;
                }

                // the gate is known: each end is the pin its number says, when that is sure
                List<int> pins = new(gates[g].Inputs) { gates[g].Output };
                int open = -1, opens = 0;
                List<int> left = new(pins);
                for (int i = 0; i < own.Count; i++)
                {
                    WirePinEnd end = reading.Ends[own[i]];
                    PinNumberReading number = numbers[own[i]];
                    int pin = pinOf[b, g][i];
                    double fit = Fits(number, pin), all = 0;
                    for (int k = 0; k < pins.Count; k++)
                        all += Fits(number, pins[k]);
                    bool alone = true;
                    for (int k = 0; k < own.Count && alone; k++)
                        alone = k == i || Fits(numbers[own[k]], pin) < Rival * fit;
                    if (number.Digits > 0 && all > 0 && fit / all >= sure && alone)
                    {
                        end.Pin = pin;
                        end.Sure = Math.Min(fit / all, post);
                        end.Why = "";
                        left.Remove(pin);
                    }
                    else
                    {
                        open = i;
                        opens++;
                        if (end.Why.Length == 0)
                            end.Why = "the number is not read surely enough (" + end.Text + ")";
                    }
                }

                // one end left and one pin of the gate left, every pin of the gate drawn: that end is that pin
                if (opens == 1 && own.Count == pins.Count && left.Count == 1)
                {
                    WirePinEnd end = reading.Ends[own[open]];
                    end.Pin = left[0];
                    end.Sure = post;
                    end.Why = "";
                }
            }
        }

        // A pin settled at two ends on different wires: one of the two is wrong, and nothing
        // says which, so neither stands. (Two ends on one wire are the same pin.)
        private static void Rivals(WireReading reading)
        {
            Dictionary<string, int> first = new(StringComparer.Ordinal);
            for (int i = 0; i < reading.Ends.Count; i++)
            {
                WirePinEnd e = reading.Ends[i];
                if (e.Pin == 0)
                    continue;
                string pin = e.Part + "." + e.Pin.ToString(System.Globalization.CultureInfo.InvariantCulture);
                if (!first.TryGetValue(pin, out int at))
                {
                    first.Add(pin, i);
                    continue;
                }
                if (at >= 0 && reading.Ends[at].Wire == e.Wire)
                    continue;
                string why = "two wire ends of this part are read as pin " + e.Pin.ToString(System.Globalization.CultureInfo.InvariantCulture);
                if (at >= 0)
                {
                    reading.Ends[at].Pin = 0;
                    reading.Ends[at].Why = why;
                    first[pin] = -1;
                }
                e.Pin = 0;
                e.Why = why;
            }
        }

        // On a gate box the settled pins must belong to one gate of the chip.
        private static void GateCheck(WireReading reading, IReadOnlyList<WirePart> parts)
        {
            Dictionary<int, List<WirePinEnd>> byBox = new();
            for (int i = 0; i < reading.Ends.Count; i++)
            {
                WirePinEnd e = reading.Ends[i];
                if (e.Pin == 0 || !parts[e.Box].Gate || parts[e.Box].Chip!.Gates.Count == 0)
                    continue;
                if (!byBox.TryGetValue(e.Box, out List<WirePinEnd>? list))
                {
                    list = new List<WirePinEnd>();
                    byBox.Add(e.Box, list);
                }
                list.Add(e);
            }
            // a Dictionary has no index to loop over
            foreach (KeyValuePair<int, List<WirePinEnd>> pair in byBox)
            {
                List<Gate> gates = parts[pair.Key].Chip!.Gates;
                bool one = false;
                for (int g = 0; g < gates.Count && !one; g++)
                {
                    one = true;
                    for (int i = 0; i < pair.Value.Count && one; i++)
                        one = pair.Value[i].Pin == gates[g].Output || gates[g].Inputs.Contains(pair.Value[i].Pin);
                }
                if (one)
                    continue;
                for (int i = 0; i < pair.Value.Count; i++)
                {
                    pair.Value[i].Why = "the pins read on this gate box (" + pair.Value[i].Pin.ToString(System.Globalization.CultureInfo.InvariantCulture) + " among them) are not of one gate of the chip";
                    pair.Value[i].Pin = 0;
                }
            }
        }

        // The cheapest way to give each row its own column (rows no more than columns): the
        // Hungarian method with potentials.
        private static int[] Assign(double[,] cost, int rows, int cols)
        {
            double[] u = new double[rows + 1], v = new double[cols + 1];
            int[] p = new int[cols + 1], way = new int[cols + 1];
            double[] minv = new double[cols + 1];
            bool[] used = new bool[cols + 1];
            for (int i = 1; i <= rows; i++)
            {
                p[0] = i;
                int j0 = 0;
                Array.Fill(minv, double.MaxValue);
                Array.Fill(used, false);
                do
                {
                    used[j0] = true;
                    int i0 = p[j0], j1 = 0;
                    double delta = double.MaxValue;
                    for (int j = 1; j <= cols; j++)
                    {
                        if (used[j])
                            continue;
                        double cur = cost[i0 - 1, j - 1] - u[i0] - v[j];
                        if (cur < minv[j])
                        {
                            minv[j] = cur;
                            way[j] = j0;
                        }
                        if (minv[j] < delta)
                        {
                            delta = minv[j];
                            j1 = j;
                        }
                    }
                    for (int j = 0; j <= cols; j++)
                    {
                        if (used[j])
                        {
                            u[p[j]] += delta;
                            v[j] -= delta;
                        }
                        else
                        {
                            minv[j] -= delta;
                        }
                    }
                    j0 = j1;
                }
                while (p[j0] != 0);
                do
                {
                    int j1 = way[j0];
                    p[j0] = p[j1];
                    j0 = j1;
                }
                while (j0 != 0);
            }
            int[] pick = new int[rows];
            for (int j = 1; j <= cols; j++)
            {
                if (p[j] > 0)
                    pick[p[j] - 1] = j - 1;
            }
            return pick;
        }
    }
}
