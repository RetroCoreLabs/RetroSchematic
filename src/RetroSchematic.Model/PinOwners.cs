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
            // page pixels two drawings of one chip may differ in a pin's place
            const double Near = 12;
            List<ReviewBox> boxes = n.ReviewBoxes!;
            ReviewBox b = boxes[index - 1];
            if (b.Kind != ReviewBoxes.KindPin || b.Code == null || string.IsNullOrEmpty(b.Type))
                return "";
            List<string> seen = new();
            StringBuilder sb = new();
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
                sb.Append(sb.Length == 0 ? "other " + b.Type.TrimEnd('?') + ": " : ", ").Append(there.Text).Append(" on ").Append(first.Code);
                if (there.State is ReviewState.Accepted or ReviewState.Fixed or ReviewState.Added)
                    sb.Append(" (you settled it)");
            }
            return sb.ToString();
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
