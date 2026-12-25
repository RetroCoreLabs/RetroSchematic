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
        /// <returns>
        /// The wires, the ends and the joined pins.
        /// </returns>
        public static WireReading Read(GreyImage page, IReadOnlyList<WirePart> parts, PageAnalyser analyser, double sure = 0.8, WireOptions? options = null)
        {
            List<WireBox> boxes = new(parts.Count);
            for (int i = 0; i < parts.Count; i++)
                boxes.Add(parts[i].Box);
            WireFinding wires = WireFinder.Find(page, boxes, options);
            List<PinNumberReading> numbers = PinNumberReader.Read(page, wires, analyser);
            WireReading reading = new(wires);

            // the ends of each part
            Dictionary<string, List<int>> endsOf = new(StringComparer.Ordinal);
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
                if (r.Digits == 0)
                {
                    end.Why = "no number found beside the wire";
                    continue;
                }
                if (!endsOf.TryGetValue(part.Ref, out List<int>? list))
                {
                    list = new List<int>();
                    endsOf.Add(part.Ref, list);
                }
                list.Add(i);
            }

            // a Dictionary has no index to loop over
            foreach (KeyValuePair<string, List<int>> pair in endsOf)
                Settle(pair.Value, numbers, reading, parts, sure);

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
