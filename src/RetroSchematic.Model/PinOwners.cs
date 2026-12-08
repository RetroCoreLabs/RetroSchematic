//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Text;
using System.Text.Json;

namespace RetroSchematic.Model
{
    /// <summary>
    /// Ties the pin number boxes of a page to the chips drawn there, and says in words what a pin
    /// number is on its chip, so a person can check a reading against the chip's pin list.
    /// </summary>
    public static class PinOwners
    {
        // the words that start every question the same-place pass writes; a box that has them is not asked again
        private const string Mark = "the other";

        // the words at the end of every question the role pass writes
        private const string RoleMark = "by the pin's role";

        /// <summary>
        /// Stores the chip's position code and type on every pin box at a chip's edge. Texts and
        /// verdicts stay as they are.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <param name="source">
        /// The source page, 1 = first.
        /// </param>
        /// <param name="path">
        /// A JSON list of the page's chips and gate symbols: <c>code</c>, <c>type</c> and <c>box</c>
        /// (left, top, right, bottom in page pixels). A type that is not printed but worked out ends
        /// with a question mark.
        /// </param>
        /// <returns>
        /// How many pin boxes have a chip now.
        /// </returns>
        public static int Apply(Netlist n, int source, string path)
        {
            using JsonDocument d = JsonDocument.Parse(File.ReadAllText(path));
            JsonElement chips = d.RootElement;
            int count = 0;
            for (int i = 0; n.ReviewBoxes != null && i < n.ReviewBoxes.Count; i++)
            {
                ReviewBox b = n.ReviewBoxes[i];
                if (b.Source != source || b.Kind != ReviewBoxes.KindPin)
                    continue;
                double cx = b.X + (b.Width / 2), cy = b.Y + (b.Height / 2), best = double.MaxValue;
                for (int c = 0; c < chips.GetArrayLength(); c++)
                {
                    JsonElement box = chips[c].GetProperty("box");
                    double l = box[0].GetDouble(), t = box[1].GetDouble(), r = box[2].GetDouble(), w = box[3].GetDouble();
                    // at the left or right edge (a gate is narrow and has its code over it, so no pins there)
                    bool side = cy >= t - 12 && cy <= w + 12 && ((cx > l - 42 && cx < l + 4) || (cx > r - 4 && cx < r + 42));
                    bool end = r - l >= 45 && cx > l - 6 && cx < r + 6 && ((cy > t - 34 && cy < t + 5) || (cy > w - 5 && cy < w + 34));
                    double far = side ? Math.Min(Math.Abs(cx - l), Math.Abs(cx - r)) : Math.Min(Math.Abs(cy - t), Math.Abs(cy - w));
                    if ((!side && !end) || far >= best)
                        continue;
                    best = far;
                    b.Code = chips[c].GetProperty("code").GetString();
                    b.Type = chips[c].GetProperty("type").GetString();
                }
                count += best < double.MaxValue ? 1 : 0;
            }
            return count;
        }

        /// <summary>
        /// Which chip a pin number stands at and what the number is on that chip, as labels with
        /// their values. The chip's whole pin list is <see cref="Columns"/>.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <param name="index">
        /// The pin box, 1 = first.
        /// </param>
        /// <param name="text">
        /// The text to judge; the one typed, not yet stored.
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue, or null.
        /// </param>
        /// <returns>
        /// The fields in the order to show them; none for a box with no chip.
        /// </returns>
        public static List<(string Label, string Value)> Fields(Netlist n, int index, string text, ChipCatalog? catalog)
        {
            List<(string Label, string Value)> fields = new();
            ReviewBox b = n.ReviewBoxes![index - 1];
            (string code, string full, string how) = ChipAt(n, index, catalog);
            if (code.Length == 0)
                return fields;
            string type = full.TrimEnd('?');
            fields.Add(("Chip", code));
            ChipInfo? chip = ChipOf(n, index, catalog);
            // the type with what it is: "7404 Hex inverter"
            string title = chip == null || chip.Title.Length == 0 ? "" : " " + chip.Title;
            fields.Add(("Type", (type.Length == 0 ? "not known" : type + title) + (full.EndsWith('?') ? " (not printed; worked out)" : "")));
            if (how.Length > 0)
                fields.Add(("How known", how));
            string place = SamePlace(n, index);
            if (chip == null)
            {
                fields.Add(("Pins", "no pin list in the catalogue"));
            }
            else if (b.Kind == ReviewBoxes.KindPin && int.TryParse(text.Trim(), NumberStyles.None, CultureInfo.InvariantCulture, out int pin))
            {
                fields.Add(("Pin " + pin.ToString(CultureInfo.InvariantCulture), PinWords(chip, pin)));
            }
            if (place.Length > 0)
                fields.Add(("Same place", place));
            if (chip != null && chip.Formulas.Count > 0)
                fields.Add(("Inside", string.Join('\n', chip.Formulas)));
            return fields;
        }

        // what a pin is on its chip
        private static string PinWords(ChipInfo chip, int pin)
        {
            for (int i = 0; i < chip.Pins.Count; i++)
            {
                ChipPin p = chip.Pins[i];
                if (p.Number == pin)
                    return p.Key + ", " + Way(p.Role) + (p.Text.Length > 0 ? ": " + p.Text : "");
            }
            return "the chip has no such pin";
        }

        /// <summary>
        /// What the other chips of the same type on the card have in the place of a pin box. A chip
        /// type is mostly drawn the same way each time, so the two chips are laid over each other by
        /// the numbers they share; at least three, and most of them, must fall on each other.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <param name="index">
        /// The pin box, 1 = first.
        /// </param>
        /// <returns>
        /// One sentence, or an empty text when no other chip has a number there.
        /// </returns>
        public static string SamePlace(Netlist n, int index)
        {
            List<ReviewBox> boxes = n.ReviewBoxes!;
            ReviewBox b = boxes[index - 1];
            List<(string Code, ReviewBox There)> others = Others(n, index);
            StringBuilder sb = new();
            for (int i = 0; i < others.Count; i++)
            {
                sb.Append(i == 0 ? "other " + b.Type!.TrimEnd('?') + ": " : ", ").Append(others[i].There.Text).Append(" on ").Append(others[i].Code);
                if (others[i].There.State is ReviewState.Accepted or ReviewState.Fixed or ReviewState.Added)
                    sb.Append(" (you settled it)");
            }
            return sb.ToString();
        }

        /// <summary>
        /// The pin box at the same place on each other chip of the same type on the card (the way
        /// <see cref="SamePlace"/> lays two chips over each other).
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <param name="index">
        /// The pin box, 1 = first.
        /// </param>
        /// <returns>
        /// One entry per other chip that has a number there: its position code and its box.
        /// </returns>
        public static List<(string Code, ReviewBox There)> Others(Netlist n, int index)
        {
            // page pixels two drawings of one chip may differ in a pin's place
            const double Near = 12;
            List<ReviewBox> boxes = n.ReviewBoxes!;
            ReviewBox b = boxes[index - 1];
            if (b.Kind != ReviewBoxes.KindPin || b.Code == null || string.IsNullOrEmpty(b.Type))
                return new List<(string Code, ReviewBox There)>();
            List<string> seen = new();
            List<(string Code, ReviewBox There)> found = new();
            for (int i = 0; i < boxes.Count; i++)
            {
                ReviewBox first = boxes[i];
                if (first.Kind != ReviewBoxes.KindPin || first.Code == null || first.Type != b.Type || (first.Code == b.Code && first.Source == b.Source))
                    continue;
                string chip = first.Code + " " + first.Source.ToString(CultureInfo.InvariantCulture);
                if (seen.Contains(chip))
                    continue;
                seen.Add(chip);
                // how far apart the numbers both chips have are, then the middle value of that
                List<double> dx = new(), dy = new();
                for (int p = 0; p < boxes.Count; p++)
                {
                    if (p == index - 1 || !OnChip(boxes[p], b.Code, b.Source))
                        continue;
                    for (int q = 0; q < boxes.Count; q++)
                    {
                        if (!OnChip(boxes[q], first.Code, first.Source) || boxes[q].Text != boxes[p].Text)
                            continue;
                        dx.Add(MiddleX(boxes[p]) - MiddleX(boxes[q]));
                        dy.Add(MiddleY(boxes[p]) - MiddleY(boxes[q]));
                    }
                }
                if (dx.Count < 3)
                    continue;
                List<double> sx = new(dx), sy = new(dy);
                sx.Sort();
                sy.Sort();
                double mx = sx[sx.Count / 2], my = sy[sy.Count / 2];
                int fits = 0;
                for (int k = 0; k < dx.Count; k++)
                    fits += Math.Abs(dx[k] - mx) <= Near && Math.Abs(dy[k] - my) <= Near ? 1 : 0;
                if (fits < 3 || fits * 2 <= dx.Count)
                    continue;
                ReviewBox? there = null;
                double best = Near;
                for (int q = 0; q < boxes.Count; q++)
                {
                    if (!OnChip(boxes[q], first.Code, first.Source))
                        continue;
                    double far = Math.Max(Math.Abs(MiddleX(b) - mx - MiddleX(boxes[q])), Math.Abs(MiddleY(b) - my - MiddleY(boxes[q])));
                    if (far > best)
                        continue;
                    best = far;
                    there = boxes[q];
                }
                if (there == null)
                    continue;
                found.Add((first.Code, there));
            }
            return found;
        }

        /// <summary>
        /// Goes through every pin box not checked yet and writes into its "why asked" text what the other chips of
        /// the same type have at that place, when at least two of them have a number there and all agree.
        /// </summary>
        /// <remarks>
        /// <para>
        /// A chip type is nearly always drawn the same way each time, so the others are a strong hint. They are only a
        /// hint: the drawing itself can be wrong (card 1002, chip 1D: an input printed 15 where the 74157 has 13), and
        /// then neither the readers nor this pass can know which is meant. So the pass never changes a number or a
        /// verdict. It only gives the box a question, which puts it in the "to settle" list for a person:
        /// </para>
        ///  - no number read: "not read; the other 74157 have 13 here (8B, 19A)".
        ///  - a different number: "the other 74157 have 13 here (8B, 19A), not 15: misread, or drawn wrong?".
        ///  - the same number, on a box that was asked about already: the old question gets "; the other 74157 have 15 here too".
        /// <para>
        /// A box that already carries the pass's words is left alone, so running it twice changes nothing.
        /// </para>
        /// </remarks>
        /// <param name="n">
        /// The card; its pin boxes get the new questions.
        /// </param>
        /// <returns>
        /// One line per box that got a question or a note, such as "box 283 (1D): ...". Empty when nothing changed.
        /// </returns>
        public static List<string> AskFromSamePlace(Netlist n)
        {
            List<string> done = new();
            List<ReviewBox>? boxes = n.ReviewBoxes;
            if (boxes == null)
                return done;
            // first work out every question from the boxes as they are, then write them, so one box's new question
            // does not change what the next box is compared with
            List<(int Index, string Ask)> asks = new();
            for (int i = 0; i < boxes.Count; i++)
            {
                ReviewBox b = boxes[i];
                if (b.Kind != ReviewBoxes.KindPin || b.State != ReviewState.NotChecked || string.IsNullOrEmpty(b.Type) || (b.Ask != null && b.Ask.Contains(Mark, StringComparison.Ordinal)))
                    continue;
                List<(string Code, ReviewBox There)> others = Others(n, i + 1);
                if (others.Count < 2)
                    continue;
                string value = others[0].There.Text!;
                bool agree = true;
                StringBuilder where = new();
                for (int k = 0; k < others.Count; k++)
                {
                    agree &= others[k].There.Text == value;
                    where.Append(k == 0 ? "" : ", ").Append(others[k].Code);
                }
                if (!agree)
                    continue;
                string them = Mark + " " + b.Type!.TrimEnd('?') + " have " + value + " here";
                string? ask = null;
                if (string.IsNullOrEmpty(b.Text))
                    ask = "not read; " + them + " (" + where + ")";
                else if (b.Text != value)
                    ask = them + " (" + where + "), not " + b.Text + ": misread, or drawn wrong?";
                else if (b.Ask != null)
                    ask = b.Ask + "; " + them + " too";
                if (ask != null)
                    asks.Add((i, b.Ask == null || ask.StartsWith(b.Ask, StringComparison.Ordinal) ? ask : b.Ask + "; " + ask));
            }
            for (int k = 0; k < asks.Count; k++)
            {
                ReviewBox b = boxes[asks[k].Index];
                b.Ask = asks[k].Ask;
                done.Add("box " + (asks[k].Index + 1).ToString(CultureInfo.InvariantCulture) + " (" + b.Code + "): " + b.Ask);
            }
            return done;
        }

        /// <summary>
        /// Goes through every pin box not checked yet and asks about a number whose role on its chip does not fit
        /// where it stands: an output number among the chip's inputs or the other way round, or a supply pin.
        /// </summary>
        /// <remarks>
        /// <para>
        /// Which side holds the outputs is learned from the chip's own numbers on the page, never assumed: the side
        /// where at least three quarters of its output numbers stand (at least two of them), with the inputs mostly on
        /// the other side. A chip drawn any other way (outputs at the top, mixed sides) is skipped. A supply pin (VCC,
        /// GND) is asked about because the drawings seldom show one, so a box read as one is often a misread digit.
        /// </para>
        /// <para>
        /// Like <see cref="AskFromSamePlace"/> it never changes a number or a verdict; it only gives the box a
        /// question, and a box that already has one of its questions is left alone.
        /// </para>
        /// </remarks>
        /// <param name="n">
        /// The card; its pin boxes get the new questions.
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue.
        /// </param>
        /// <returns>
        /// One line per box that got a question. Empty when nothing changed.
        /// </returns>
        public static List<string> AskFromRoles(Netlist n, ChipCatalog catalog)
        {
            List<string> done = new();
            List<ReviewBox>? boxes = n.ReviewBoxes;
            if (boxes == null)
                return done;
            List<string> chips = new();
            for (int i = 0; i < boxes.Count; i++)
            {
                ReviewBox b = boxes[i];
                string key = b.Source.ToString(CultureInfo.InvariantCulture) + "|" + b.Code;
                if (b.Kind == ReviewBoxes.KindPin && b.Code != null && !string.IsNullOrEmpty(b.Type) && !chips.Contains(key))
                    chips.Add(key);
            }
            for (int c = 0; c < chips.Count; c++)
            {
                int bar = chips[c].IndexOf('|');
                int source = int.Parse(chips[c].AsSpan(0, bar), NumberStyles.None, CultureInfo.InvariantCulture);
                string code = chips[c].Substring(bar + 1);
                List<int> pins = new();
                for (int i = 0; i < boxes.Count; i++)
                {
                    if (OnChip(boxes[i], code, source))
                        pins.Add(i);
                }
                if (pins.Count == 0)
                    continue;
                ChipInfo? chip = catalog.Get(boxes[pins[0]].Type!.TrimEnd('?'));
                if (chip == null)
                    continue;
                double left = double.MaxValue, right = double.MinValue;
                for (int k = 0; k < pins.Count; k++)
                {
                    left = Math.Min(left, MiddleX(boxes[pins[k]]));
                    right = Math.Max(right, MiddleX(boxes[pins[k]]));
                }
                // a number belongs to a side only when it stands in that side's column; the numbers between (at the top
                // and bottom ends of the box, such as the DM8599 ME and WE on card 1002) are neither, and not judged
                const double Column = 15;
                // the chip's numbers by role and side: [0] left, [1] right
                int[] outs = new int[2], ins = new int[2];
                for (int k = 0; k < pins.Count; k++)
                {
                    string role = RoleOf(chip, boxes[pins[k]].Text);
                    int side = SideOf(MiddleX(boxes[pins[k]]), left, right, Column);
                    if (side < 0)
                        continue;
                    if (role == "output")
                        outs[side]++;
                    else if (role is "input" or "clock" or "enable")
                        ins[side]++;
                }
                // the outputs' side: three quarters of at least two outputs, and most inputs on the other side
                int outSide = -1;
                for (int side = 0; side < 2 && right - left >= 40; side++)
                {
                    int o = outs[side], all = outs[0] + outs[1], inOther = ins[1 - side], inAll = ins[0] + ins[1];
                    if (all >= 2 && o * 4 >= all * 3 && inAll >= 2 && inOther * 4 >= inAll * 3)
                        outSide = side;
                }
                for (int k = 0; k < pins.Count; k++)
                {
                    ReviewBox b = boxes[pins[k]];
                    if (b.State != ReviewState.NotChecked || (b.Ask != null && b.Ask.Contains(RoleMark, StringComparison.Ordinal)))
                        continue;
                    string role = RoleOf(chip, b.Text);
                    int side = SideOf(MiddleX(b), left, right, Column);
                    string type = b.Type!.TrimEnd('?');
                    string? why = null;
                    if (role is "power" or "ground")
                        why = "pin " + b.Text + " is the " + type + "'s " + (role == "power" ? "supply" : "ground") + " pin, and the drawings seldom show one: misread? (" + RoleMark + ")";
                    else if (outSide >= 0 && side >= 0 && role == "output" && side != outSide)
                        why = "pin " + b.Text + " is an output of the " + type + ", but it stands on " + code + "'s input side: misread? (" + RoleMark + ")";
                    else if (outSide >= 0 && side >= 0 && role is "input" or "clock" or "enable" && side == outSide)
                        why = "pin " + b.Text + " is an input of the " + type + ", but it stands on " + code + "'s output side: misread? (" + RoleMark + ")";
                    // the text read at the pin (GND, +5V, a signal name) against the pin's role
                    string? said = LabelWhy(b.Label, role, b.Text!, type);
                    if (said != null)
                        why = why == null ? said : why + "; " + said;
                    if (why == null)
                        continue;
                    b.Ask = b.Ask == null ? why : b.Ask + "; " + why;
                    done.Add("box " + (pins[k] + 1).ToString(CultureInfo.InvariantCulture) + " (" + code + "): " + b.Ask);
                }
            }
            return done;
        }

        // why the text read on the line at a pin does not fit the pin's role, or null when it fits or nothing was
        // read: ground or +5V at an output (a short when the output drives the other level), the wrong supply at a
        // supply pin, a signal name at a supply pin. H (tied high, often through a resistor) is only wrong at ground.
        private static string? LabelWhy(string? label, string role, string number, string type)
        {
            if (string.IsNullOrEmpty(label) || role.Length == 0)
                return null;
            bool ground = label is "GND" or "0V";
            bool high = label is "+5V" or "5V" or "VCC";
            bool tiedHigh = label.Length >= 1 && label[0] == 'H' && (label.Length == 1 || char.IsDigit(label[1]));
            bool supply = ground || high || tiedHigh || CardReadings.Supply.Contains(label);
            string at = "pin " + number + " is ";
            if (role == "output" && (ground || high))
                return at + "an output of the " + type + ", but " + label + " is written at it: misread? (" + RoleMark + ")";
            if (role == "power" && (ground || tiedHigh))
                return at + "the " + type + "'s supply pin, but " + label + " is written at it: misread? (" + RoleMark + ")";
            if (role == "ground" && (high || tiedHigh))
                return at + "the " + type + "'s ground pin, but " + label + " is written at it: misread? (" + RoleMark + ")";
            if ((role == "power" || role == "ground") && !supply)
                return at + "the " + type + "'s " + (role == "power" ? "supply" : "ground") + " pin, but the signal " + label + " is written at it: misread? (" + RoleMark + ")";
            return null;
        }

        // 0 when x is in the left column, 1 in the right column, -1 between them
        private static int SideOf(double x, double left, double right, double column) => x <= left + column ? 0 : x >= right - column ? 1 : -1;

        // the role of a pin number on a chip ("input", "output", "power" ...), or empty when it has no such pin
        private static string RoleOf(ChipInfo chip, string? text)
        {
            if (!int.TryParse(text, NumberStyles.None, CultureInfo.InvariantCulture, out int number))
                return "";
            for (int i = 0; i < chip.Pins.Count; i++)
            {
                if (chip.Pins[i].Number == number)
                    return chip.Pins[i].Role;
            }
            return "";
        }

        private static bool OnChip(ReviewBox b, string code, int source) => b.Kind == ReviewBoxes.KindPin && b.Code == code && b.Source == source && !string.IsNullOrEmpty(b.Text) && b.State != ReviewState.Rejected;

        private static double MiddleX(ReviewBox b) => b.X + (b.Width / 2);

        private static double MiddleY(ReviewBox b) => b.Y + (b.Height / 2);

        /// <summary>
        /// The pin list of the chip a pin box stands at, in four groups: inputs (clock and enable
        /// pins too, marked so), outputs, power (supply and ground), and the rest (analog and not
        /// connected). A tick marks a settled pin, the word unsure one
        /// read but not certain, a * one no box has.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <param name="index">
        /// The pin box, 1 = first.
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue, or null.
        /// </param>
        /// <returns>
        /// Four lists, one entry per pin (its number and its line); all empty when the chip is not
        /// known.
        /// </returns>
        public static List<(int Number, string Line)>[] Columns(Netlist n, int index, ChipCatalog? catalog)
        {
            List<(int Number, string Line)>[] groups = { new(), new(), new(), new() };
            ChipInfo? chip = ChipOf(n, index, catalog);
            List<ChipPin> pins = chip == null ? new() : new(chip.Pins);
            pins.Sort((p, q) => p.Number.CompareTo(q.Number));
            List<ShortPin> open = Shortlist(n, index, catalog);
            for (int i = 0; i < pins.Count; i++)
            {
                string role = pins[i].Role;
                int g = (int)ChipDiagram.GroupOf(role);
                string line = (MarkOf(open, pins[i].Number) == "unsure" ? "" : MarkOf(open, pins[i].Number) + " ") + pins[i].Number.ToString(CultureInfo.InvariantCulture) + "  " + pins[i].Key;
                // before the role: a narrow column cuts off the end
                if (MarkOf(open, pins[i].Number) == "unsure")
                    line += " unsure";
                // the group's heading says input, output or power, and ground is named GND; the other words are worth showing
                if (role is not ("input" or "output" or "power" or "ground"))
                    line += " (" + role + ")";
                groups[g].Add((pins[i].Number, line));
            }
            return groups;
        }

        /// <summary>
        /// The pins of a pin box's chip that are not settled on the page: not found at all, or found
        /// only in boxes that wait to be settled. Pins both readers agreed on are settled. Supply and
        /// ground pins come last; they are seldom drawn.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <param name="index">
        /// The pin box, 1 = first.
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue, or null.
        /// </param>
        /// <returns>
        /// The pins, by number; none when the chip is not known.
        /// </returns>
        public static List<ShortPin> Shortlist(Netlist n, int index, ChipCatalog? catalog)
        {
            List<ShortPin> list = new(), power = new();
            ChipInfo? chip = ChipOf(n, index, catalog);
            List<ChipPin> pins = chip == null ? new() : new(chip.Pins);
            pins.Sort((p, q) => p.Number.CompareTo(q.Number));
            for (int i = 0; i < pins.Count; i++)
            {
                List<int> boxes = Holding(n, index, pins[i].Number.ToString(CultureInfo.InvariantCulture));
                bool settled = false;
                string waits = "";
                for (int k = 0; k < boxes.Count; k++)
                {
                    settled |= !ReviewBoxes.Waits(n.ReviewBoxes![boxes[k] - 1]);
                    string box = boxes[k] == index ? "this box" : "box " + boxes[k].ToString(CultureInfo.InvariantCulture);
                    waits += (waits.Length == 0 ? "unsure: " : ", ") + box;
                }
                if (settled)
                    continue;
                PinGroup group = ChipDiagram.GroupOf(pins[i].Role);
                (group == PinGroup.Power ? power : list).Add(new ShortPin
                {
                    Number = pins[i].Number,
                    Name = pins[i].Key,
                    Group = group,
                    Found = waits.Length > 0,
                    Status = waits.Length == 0 ? "no box yet" : waits,
                });
            }
            list.AddRange(power);
            return list;
        }

        /// <summary>
        /// The warning to give before a pin number is accepted that another box of the same chip
        /// already holds.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <param name="index">
        /// The pin box, 1 = first.
        /// </param>
        /// <param name="text">
        /// The text to accept.
        /// </param>
        /// <returns>
        /// The warning, or an empty text.
        /// </returns>
        public static string TwiceWarning(Netlist n, int index, string text)
        {
            ReviewBox b = n.ReviewBoxes![index - 1];
            string want = text.Trim();
            if (b.Kind != ReviewBoxes.KindPin || b.Code == null || want.Length == 0)
                return "";
            List<int> boxes = Holding(n, index, want);
            string where = "";
            for (int k = 0; k < boxes.Count; k++)
            {
                if (boxes[k] == index)
                    continue;
                ReviewBox o = n.ReviewBoxes[boxes[k] - 1];
                string state = ReviewBoxes.Waits(o) ? "not settled" : o.State == ReviewState.NotChecked ? "both readers agreed" : "you settled it";
                where += (where.Length == 0 ? "" : "; ") + "box " + boxes[k].ToString(CultureInfo.InvariantCulture) + " (" + state + ")";
            }
            return where.Length == 0 ? "" : "Pin " + want + " is already on chip " + b.Code + ": " + where + ".";
        }

        // the boxes of the chip of a pin box (itself too) that hold a number and are not rejected
        private static List<int> Holding(Netlist n, int index, string number)
        {
            ReviewBox b = n.ReviewBoxes![index - 1];
            string code = ChipAt(n, index, null).Code;
            List<int> boxes = new();
            for (int i = 0; i < n.ReviewBoxes.Count; i++)
            {
                ReviewBox o = n.ReviewBoxes[i];
                if (o.Kind == ReviewBoxes.KindPin && o.Source == b.Source && o.Code == code && o.Text == number && o.State != ReviewState.Rejected)
                    boxes.Add(i + 1);
            }
            return boxes;
        }

        /// <summary>
        /// The chip a box of any kind belongs to: a pin box knows it, a code box names it, and for a
        /// chip or gate box it is worked out from the pin numbers there and from what the finder read.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <param name="index">
        /// The box, 1 = first.
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue, or null.
        /// </param>
        /// <returns>
        /// The position code and type, empty when not known, and how it is known (empty for a pin box).
        /// </returns>
        public static (string Code, string Type, string How) ChipAt(Netlist n, int index, ChipCatalog? catalog)
        {
            ReviewBox b = n.ReviewBoxes![index - 1];
            if (b.Kind == ReviewBoxes.KindPin)
                return (b.Code ?? "", b.Type ?? "", "");
            string named = (b.Kind == ReviewBoxes.KindCode ? b.Text : b.Code) ?? "";
            string namedType = "";
            string most = "", mostType = "";
            int best = 0;
            // page pixels outside the box a pin number may stand
            const double Edge = 12;
            List<string> codes = new();
            List<int> counts = new();
            for (int i = 0; i < n.ReviewBoxes.Count; i++)
            {
                ReviewBox p = n.ReviewBoxes[i];
                if (p.Source != b.Source || p.Code == null || !OnChip(p, p.Code, b.Source))
                    continue;
                if (p.Code == named && namedType.Length == 0)
                    namedType = p.Type ?? "";
                double x = MiddleX(p), y = MiddleY(p);
                if (x < b.X - Edge || x > b.X + b.Width + Edge || y < b.Y - Edge || y > b.Y + b.Height + Edge)
                    continue;
                int at = codes.IndexOf(p.Code);
                if (at < 0)
                {
                    at = codes.Count;
                    codes.Add(p.Code);
                    counts.Add(0);
                }
                counts[at]++;
                if (counts[at] > best)
                {
                    best = counts[at];
                    most = p.Code;
                    mostType = p.Type ?? "";
                }
            }
            string read = named.Length == 0 && string.IsNullOrEmpty(b.Type) ? "" : "The finder read " + (named + " " + b.Type).Trim() + ", not checked.";
            // a chip box holds several of its own pins; a gate box or a code may stand beside another chip's
            if (b.Kind == ReviewBoxes.KindChip && best >= 2)
                return (most, mostType, (best.ToString(CultureInfo.InvariantCulture) + " pin numbers at this box belong to it. " + read).Trim());
            if (namedType.Length > 0)
                return (named, namedType, b.Kind == ReviewBoxes.KindCode ? "The code in this box." : read);
            if (b.Kind == ReviewBoxes.KindGate && best > 0)
                return (most, mostType, (best.ToString(CultureInfo.InvariantCulture) + " pin number(s) at this box belong to it. " + read).Trim());
            if (!string.IsNullOrEmpty(b.Type) && catalog?.Get(b.Type) != null)
                return (named.Length > 0 ? named : "code not read", b.Type, read);
            return ("", "", "");
        }

        // the chip of a box with a known type
        private static ChipInfo? ChipOf(Netlist n, int index, ChipCatalog? catalog)
        {
            string type = ChipAt(n, index, catalog).Type.TrimEnd('?');
            return type.Length == 0 ? null : catalog?.Get(type);
        }

        // input and output in capitals, so they stand out from clock, enable and supply pins
        private static string Way(string role) => role switch
        {
            "input" => "INPUT",
            "output" => "OUTPUT",
            _ => role,
        };

        // a tick for a settled pin, else the shortlist's mark
        private static string MarkOf(List<ShortPin> open, int pin)
        {
            for (int i = 0; i < open.Count; i++)
            {
                if (open[i].Number == pin)
                    return open[i].Mark;
            }
            return "✓";
        }
    }
}
