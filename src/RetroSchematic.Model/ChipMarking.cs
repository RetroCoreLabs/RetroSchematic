//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text;

namespace RetroSchematic.Model
{
    /// <summary>
    /// One piece of a chip's print and what it means, with how sure that meaning is.
    /// </summary>
    public sealed class MarkingField
    {
        /// <summary>
        /// What the piece is: maker, type, also numbered, family, temperature range, package,
        /// date, made in, not understood.
        /// </summary>
        public string Kind { get; init; } = "";

        /// <summary>
        /// The piece exactly as printed.
        /// </summary>
        public string Printed { get; init; } = "";

        /// <summary>
        /// What it means, in words.
        /// </summary>
        public string Meaning { get; init; } = "";

        /// <summary>
        /// Where the rule comes from, or "not checked" when no source has confirmed it.
        /// </summary>
        public string Source { get; init; } = "";
    }

    /// <summary>
    /// A chip's print decoded: the maker, the type numbers, the family, the package, the date code
    /// and the country, each with the source of the rule that reads it.
    /// </summary>
    /// <remarks>
    /// <para><b>The rules and their sources (researched 2026-12-07)</b></para>
    /// Rules:
    ///  - SN before the number is Texas Instruments; the N after it is a plastic DIP; a 4-digit
    ///    line is year and week, YYWW (7645 = week 45 of 1976). Source: Wikipedia, "7400-series
    ///    integrated circuits", the SN7400N example.
    ///  - National: the first line holds the maker's information (logo, plant, date code, die run),
    ///    the second the part number; a 3-digit date code is YWW, the last digit of the year then the
    ///    week. Source: National Semiconductor application report SNOA039C, "Device Marking
    ///    Conventions". The slash before it (/730) is read as a mark before the date; only a forum
    ///    says so.
    ///  - National printed its own number beside the 74 number it equals (DM8599N DM74189N): a
    ///    National price list pairs "74189 ... (DM8599N)". Both are the same chip.
    ///  - Fairchild 4-digit lines read as YYWW: museum pieces dated 1972 and 1973 carry 7206 and
    ///    7342. The F before the number as Fairchild's mark, and PC as plastic DIP, are not checked.
    ///  - A one-digit year leaves the decade open: it is taken from 4-digit dates on the same board
    ///    when there are any (see <see cref="Decode(string, int)"/>), and said so.
    /// </remarks>
    public sealed class ChipMarking
    {
        private const string SourceTi = "Wikipedia, 7400-series integrated circuits (SN7400N example)";
        private const string SourceNational = "National Semiconductor SNOA039C, Device Marking Conventions";
        private const string SourcePair = "National price list: 74189 paired with DM8599N";
        private const string SourceFairchild = "museum pieces: Fairchild 1972 = 7206, 1973 = 7342";
        private const string NotChecked = "not checked";

        private static readonly string[] s_countries =
        {
            "INDONESIA", "PHILIPPINES", "MALAYSIA", "SINGAPORE", "KOREA", "TAIWAN", "HONG KONG", "MEXICO",
            "JAPAN", "USA", "ENGLAND", "SCOTLAND", "GERMANY", "FRANCE", "ITALY", "PORTUGAL", "EL SALVADOR", "THAILAND",
        };

        /// <summary>
        /// Every piece of the print, in print order.
        /// </summary>
        public List<MarkingField> Fields { get; } = new();

        /// <summary>
        /// The 74 type the chip is (74189), or the maker's own number when it has no 74 number
        /// (8831); empty when none was read.
        /// </summary>
        public string Type { get; private set; } = "";

        /// <summary>
        /// Every type number printed (74189 and 8599 on a National RAM).
        /// </summary>
        public List<string> Types { get; } = new();

        /// <summary>
        /// The maker, or empty.
        /// </summary>
        public string Maker { get; private set; } = "";

        /// <summary>
        /// The year made, or 0.
        /// </summary>
        public int Year { get; private set; }

        /// <summary>
        /// The week made, or 0.
        /// </summary>
        public int Week { get; private set; }

        /// <summary>
        /// True when the print holds two chips (written "A | B"): nothing is decoded.
        /// </summary>
        public bool TwoChips { get; private set; }

        /// <summary>
        /// Decodes a print as read off a photo.
        /// </summary>
        /// <param name="print">
        /// The print, the lines joined by spaces (SN74161N UK 7827).
        /// </param>
        /// <param name="decade">
        /// The decade for a one-digit year (1970), or 0 when not known: then the year stays open.
        /// </param>
        /// <returns>
        /// The decoded print.
        /// </returns>
        public static ChipMarking Decode(string? print, int decade = 0)
        {
            ChipMarking m = new();
            if (string.IsNullOrWhiteSpace(print))
                return m;
            if (print.Contains('|', StringComparison.Ordinal))
            {
                m.TwoChips = true;
                return m;
            }
            string text = " " + print.ToUpperInvariant() + " ";
            // the country first, since some are two words
            for (int i = 0; i < s_countries.Length; i++)
            {
                int at = text.IndexOf(" " + s_countries[i] + " ", StringComparison.Ordinal);
                if (at < 0)
                    continue;
                m.Fields.Add(new MarkingField { Kind = "made in", Printed = s_countries[i], Meaning = Title(s_countries[i]), Source = "printed in words" });
                text = text.Remove(at, s_countries[i].Length + 1);
            }
            string[] words = text.Split(' ', StringSplitOptions.RemoveEmptyEntries);
            for (int i = 0; i < words.Length; i++)
                m.Word(words[i], decade);
            // the 74 number is the type, because the drawings name 74 types
            for (int i = 0; i < m.Types.Count && m.Type.Length == 0; i++)
            {
                if (m.Types[i].StartsWith("74", StringComparison.Ordinal) || m.Types[i].StartsWith("54", StringComparison.Ordinal))
                    m.Type = m.Types[i];
            }
            if (m.Type.Length == 0 && m.Types.Count > 0)
                m.Type = m.Types[0];
            return m;
        }

        /// <summary>
        /// The decade the 4-digit dates on a board point to, for the 3-digit ones.
        /// </summary>
        /// <param name="prints">
        /// The prints of the board's chips.
        /// </param>
        /// <returns>
        /// The most common decade of the 4-digit dates (1970), or 0 when there are none.
        /// </returns>
        public static int BoardDecade(List<string?> prints)
        {
            int[] count = new int[10];
            for (int i = 0; i < prints.Count; i++)
            {
                ChipMarking m = Decode(prints[i]);
                if (m.Year >= 1960 && m.Year < 2060)
                    count[(m.Year - 1960) / 10 % 10]++;
            }
            int best = -1;
            for (int i = 0; i < count.Length; i++)
            {
                if (count[i] > 0 && (best < 0 || count[i] > count[best]))
                    best = i;
            }
            return best < 0 ? 0 : 1960 + (best * 10);
        }

        /// <summary>
        /// The decoded print as text, one piece per line with its source.
        /// </summary>
        /// <returns>
        /// "maker: SN = Texas Instruments (source)" and so on.
        /// </returns>
        public string Describe()
        {
            if (TwoChips)
                return "The print holds two chips; not decoded.";
            StringBuilder sb = new();
            for (int i = 0; i < Fields.Count; i++)
            {
                MarkingField f = Fields[i];
                sb.Append(f.Kind).Append(": ").Append(f.Printed).Append(" = ").Append(f.Meaning).Append(" (").Append(f.Source).Append(")\n");
            }
            return sb.ToString();
        }

        private static string Title(string s)
        {
            string[] w = s.ToLowerInvariant().Split(' ');
            for (int i = 0; i < w.Length; i++)
                w[i] = char.ToUpperInvariant(w[i][0]) + w[i].Substring(1);
            return string.Join(' ', w);
        }

        private void Word(string w, int decade)
        {
            // a maker's mark standing alone
            if (w == "F")
            {
                SetMaker("F", "Fairchild (its F mark)", NotChecked);
                return;
            }
            // a letter glued to a 4-digit date (TI's G7827): the letter on its own, then the date
            if (w.Length == 5 && char.IsLetter(w[0]) && AllDigits(w.Substring(1)))
            {
                Fields.Add(new MarkingField { Kind = "not understood", Printed = w.Substring(0, 1), Meaning = "a letter before the date: a plant or lot code, or a reading error", Source = NotChecked });
                w = w.Substring(1);
            }
            // a date: 4 digits YYWW, or a mark then 3 digits YWW (National's /730)
            string digits = w.TrimStart('/', ':', '+', '.');
            if (digits.Length == 4 && AllDigits(digits) && Week2(digits, 2) is int wk && wk >= 1 && wk <= 53)
            {
                Year = 1900 + int.Parse(digits.Substring(0, 2), CultureInfo.InvariantCulture);
                Week = wk;
                string src = Maker == "Texas Instruments" ? SourceTi : Maker.StartsWith("Fairchild", StringComparison.Ordinal) ? SourceFairchild : "the usual YYWW, " + NotChecked + " for this maker";
                Fields.Add(new MarkingField { Kind = "date", Printed = w, Meaning = "week " + Week + " of " + Year, Source = src });
                return;
            }
            if (digits.Length == 3 && AllDigits(digits) && Week2(digits, 1) is int wk3 && wk3 >= 1 && wk3 <= 53)
            {
                int y = digits[0] - '0';
                Week = wk3;
                string meaning;
                if (decade > 0)
                {
                    Year = decade + y;
                    meaning = "week " + Week + " of " + Year + " (decade from the 4-digit dates on the same board)";
                }
                else
                {
                    meaning = "week " + Week + " of a year ending in " + y;
                }
                Fields.Add(new MarkingField { Kind = "date", Printed = w, Meaning = meaning, Source = Maker == "National Semiconductor" ? SourceNational : "YWW as National writes it, " + NotChecked + " for this maker" });
                return;
            }
            // a type number: maker letters, 74 or 54, family letters, number, package letters
            int at = w.IndexOf("74", StringComparison.Ordinal);
            if (at < 0)
                at = w.IndexOf("54", StringComparison.Ordinal);
            if (at >= 0 && at <= 3 && Prefix(w.Substring(0, at)))
            {
                TypeWord(w, at);
                return;
            }
            // National's own numbers: DM8xxx (logic), DS8xxx (interface)
            if ((w.StartsWith("DM", StringComparison.Ordinal) || w.StartsWith("DS", StringComparison.Ordinal)) && w.Length >= 6 && char.IsDigit(w[2]))
            {
                SetMaker(w.Substring(0, 2), "National Semiconductor", "National's DM / DS numbers; " + SourcePair);
                string n = w.Substring(2);
                string pack = Tail(ref n);
                Types.Add(n);
                Fields.Add(new MarkingField { Kind = Types.Count > 1 ? "also numbered" : "type", Printed = w.Substring(0, 2) + n, Meaning = "National's own number " + n, Source = SourcePair });
                if (pack.Length > 0)
                    Package(pack);
                return;
            }
            Fields.Add(new MarkingField { Kind = "not understood", Printed = w, Meaning = "a plant, lot or mask code, or a reading error", Source = NotChecked });
        }

        private void TypeWord(string w, int at)
        {
            string prefix = w.Substring(0, at);
            if (prefix == "SN")
                SetMaker("SN", "Texas Instruments", SourceTi);
            else if (prefix == "DM")
                SetMaker("DM", "National Semiconductor", SourcePair);
            else if (prefix.Length > 0)
                SetMaker(prefix, "maker letters " + prefix, NotChecked);
            string rest = w.Substring(at + 2);
            string family = "";
            int k = 0;
            while (k < rest.Length && char.IsLetter(rest[k]))
                k++;
            family = rest.Substring(0, k);
            string num = rest.Substring(k);
            string pack = Tail(ref num);
            // an A after the number belongs to the type (74151A)
            if (pack.StartsWith('A') && pack.Length > 1)
            {
                num += "A";
                pack = pack.Substring(1);
            }
            string range = w.Substring(at, 2);
            string type = range + family + num;
            Types.Add(type);
            Fields.Add(new MarkingField { Kind = Types.Count > 1 ? "also numbered" : "type", Printed = w, Meaning = type, Source = "the 74 number" });
            Fields.Add(new MarkingField
            {
                Kind = "temperature range",
                Printed = range,
                Meaning = range == "74" ? "commercial, 0 to 70 C" : "military, -55 to 125 C",
                Source = "Wikipedia, 7400-series integrated circuits",
            });
            Fields.Add(new MarkingField { Kind = "family", Printed = family.Length == 0 ? "(none)" : family, Meaning = family.Length == 0 ? "standard TTL" : family + " family", Source = family.Length == 0 ? "Wikipedia, 7400-series integrated circuits" : NotChecked });
            if (pack.Length > 0)
                Package(pack);
        }

        private void Package(string pack)
        {
            bool ti = pack == "N" && Maker == "Texas Instruments";
            Fields.Add(new MarkingField
            {
                Kind = "package",
                Printed = pack,
                Meaning = pack == "N" || pack == "PC" ? "plastic DIP" : pack == "J" || pack == "DC" ? "ceramic DIP" : "package letters " + pack,
                Source = ti ? SourceTi : NotChecked,
            });
        }

        private void SetMaker(string printed, string maker, string source)
        {
            if (Maker.Length > 0)
                return;
            Maker = maker;
            Fields.Add(new MarkingField { Kind = "maker", Printed = printed, Meaning = maker, Source = source });
        }

        // the letters at the end of a number (N, PC, AN), taken off it
        private static string Tail(ref string n)
        {
            int k = 0;
            while (k < n.Length && char.IsDigit(n[k]))
                k++;
            string tail = n.Substring(k);
            n = n.Substring(0, k);
            return tail;
        }

        private static bool Prefix(string p)
        {
            for (int i = 0; i < p.Length; i++)
            {
                if (!char.IsLetter(p[i]))
                    return false;
            }
            return true;
        }

        private static bool AllDigits(string s)
        {
            for (int i = 0; i < s.Length; i++)
            {
                if (!char.IsDigit(s[i]))
                    return false;
            }
            return true;
        }

        private static int? Week2(string s, int from) => int.Parse(s.Substring(from, 2), CultureInfo.InvariantCulture);
    }
}
