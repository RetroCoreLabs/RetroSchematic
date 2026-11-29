//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;

namespace RetroSchematic.Model
{
    /// <summary>
    /// Reads the <c>from</c> and <c>to</c> of a chip file's timing entry into exact pins, by the
    /// rules in catalog/chips/FORMAT.md (Timing, "Naming the pins of a timing entry").
    /// </summary>
    /// <remarks>
    /// <para>
    /// A field is <c>any</c>, or a list of terms split by commas. A term is a pin name as the
    /// file writes it (<c>/NAME</c> for a pin drawn with a bar), <c>#N</c> for pin number N, or a
    /// pin name with one <c>*</c> standing for a section number (one or more digits).
    /// </para>
    /// <para>
    /// When the <c>to</c> field holds a <c>*</c>, the entry is one path per section number that
    /// the <c>to</c> terms match, and every <c>*</c> in the <c>from</c> field takes the same
    /// number: <c>*A, *B</c> to <c>*Y</c> on a 7400 is 1A or 1B to 1Y, ..., 4A or 4B to 4Y.
    /// </para>
    /// </remarks>
    public static class TimingPins
    {
        /// <summary>
        /// Resolves one entry's fields into paths.
        /// </summary>
        /// <param name="from">
        /// The entry's <c>from</c> field.
        /// </param>
        /// <param name="to">
        /// The entry's <c>to</c> field.
        /// </param>
        /// <param name="pins">
        /// The chip's pins, in file order.
        /// </param>
        /// <param name="paths">
        /// The paths, one per output pin (or one "any output" path); empty when the entry is loose.
        /// </param>
        /// <returns>
        /// Empty when every term names a pin; else what is wrong, in words.
        /// </returns>
        public static string Resolve(string from, string to, IReadOnlyList<ChipPin> pins, List<TimingPath> paths)
        {
            paths.Clear();
            string[] fromTerms = Split(from);
            string[] toTerms = Split(to);
            if (fromTerms.Length == 0 || toTerms.Length == 0)
                return "empty from or to";
            bool fromStar = HasStar(fromTerms);
            bool toStar = HasStar(toTerms);
            if (fromStar && !toStar)
                return "'*' in from '" + from + "' but not in to '" + to + "'";
            if (IsAny(toTerms) && toStar)
                return "'any' mixed with other terms in to '" + to + "'";
            if (!toStar)
            {
                int[]? f = Pins(fromTerms, null, pins, out string fromProblem);
                if (fromProblem.Length > 0)
                    return fromProblem;
                if (IsAny(toTerms))
                {
                    paths.Add(new TimingPath(f, -1));
                    return "";
                }
                int[]? t = Pins(toTerms, null, pins, out string toProblem);
                if (toProblem.Length > 0)
                    return toProblem;
                if (t == null)
                    return "'any' mixed with other terms in to '" + to + "'";
                for (int i = 0; i < t.Length; i++)
                    paths.Add(new TimingPath(f, t[i]));
                return "";
            }
            // the section numbers: every number for which the first '*' term of to names a pin
            List<string> sections = Sections(FirstStar(toTerms), pins);
            if (sections.Count == 0)
                return "to '" + to + "' matches no pin for any section number";
            for (int s = 0; s < sections.Count; s++)
            {
                int[]? f = Pins(fromTerms, sections[s], pins, out string fromProblem);
                if (fromProblem.Length > 0)
                    return fromProblem + " (section " + sections[s] + ")";
                int[]? t = Pins(toTerms, sections[s], pins, out string toProblem);
                if (toProblem.Length > 0)
                    return toProblem + " (section " + sections[s] + ")";
                for (int i = 0; t != null && i < t.Length; i++)
                    paths.Add(new TimingPath(f, t[i]));
            }
            return "";
        }

        private static string[] Split(string field)
        {
            string[] parts = field.Split(',');
            int n = 0;
            for (int i = 0; i < parts.Length; i++)
            {
                parts[i] = parts[i].Trim();
                if (parts[i].Length > 0)
                    parts[n++] = parts[i];
            }
            Array.Resize(ref parts, n);
            return parts;
        }

        private static bool HasStar(string[] terms)
        {
            for (int i = 0; i < terms.Length; i++)
            {
                if (terms[i].IndexOf('*') >= 0)
                    return true;
            }
            return false;
        }

        private static bool IsAny(string[] terms)
        {
            for (int i = 0; i < terms.Length; i++)
            {
                if (terms[i] == "any")
                    return true;
            }
            return false;
        }

        private static string FirstStar(string[] terms)
        {
            for (int i = 0; i < terms.Length; i++)
            {
                if (terms[i].IndexOf('*') >= 0)
                    return terms[i];
            }
            return "";
        }

        private static List<string> Sections(string pattern, IReadOnlyList<ChipPin> pins)
        {
            List<string> result = new();
            int star = pattern.IndexOf('*');
            string head = pattern.Substring(0, star);
            string tail = pattern.Substring(star + 1);
            for (int i = 0; i < pins.Count; i++)
            {
                string key = pins[i].Key;
                if (key.Length <= head.Length + tail.Length || !key.StartsWith(head, StringComparison.Ordinal) || !key.EndsWith(tail, StringComparison.Ordinal))
                    continue;
                string mid = key.Substring(head.Length, key.Length - head.Length - tail.Length);
                bool digits = true;
                for (int k = 0; k < mid.Length; k++)
                    digits &= mid[k] >= '0' && mid[k] <= '9';
                if (digits && !result.Contains(mid))
                    result.Add(mid);
            }
            return result;
        }

        // the pins the terms name, with '*' replaced by the section number; null for "any"
        private static int[]? Pins(string[] terms, string? section, IReadOnlyList<ChipPin> pins, out string problem)
        {
            problem = "";
            if (terms.Length == 1 && terms[0] == "any")
                return null;
            int[] result = new int[terms.Length];
            for (int i = 0; i < terms.Length; i++)
            {
                string term = terms[i];
                if (term == "any")
                {
                    problem = "'any' mixed with other terms";
                    return null;
                }
                if (term.IndexOf('*') >= 0)
                {
                    if (section == null || term.IndexOf('*') != term.LastIndexOf('*'))
                    {
                        problem = "'" + term + "': '*' is allowed once per term, and only when to has one";
                        return null;
                    }
                    term = term.Replace("*", section, StringComparison.Ordinal);
                }
                int at = Find(term, pins);
                if (at < 0)
                {
                    problem = "'" + term + "' is not a pin name or #number of this chip";
                    return null;
                }
                result[i] = at;
            }
            return result;
        }

        private static int Find(string term, IReadOnlyList<ChipPin> pins)
        {
            if (term.Length > 1 && term[0] == '#' && int.TryParse(term.AsSpan(1), NumberStyles.None, CultureInfo.InvariantCulture, out int number))
            {
                for (int i = 0; i < pins.Count; i++)
                {
                    if (pins[i].Number == number)
                        return i;
                }
                return -1;
            }
            for (int i = 0; i < pins.Count; i++)
            {
                if (pins[i].Key == term)
                    return i;
            }
            return -1;
        }
    }
}
