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
    /// Reads the parts list printed on a drawing page ("2 pk 7402", "1 - 7432") and gives a gate
    /// without a type the one listed type that does that gate's job.
    /// </summary>
    /// <remarks>
    /// <para><b>Why</b></para>
    /// ND drawings write no type at a gate: the parts list in a corner of the page is the only place
    /// that says which chips the card holds. On five NORD-10 cards (2026-12-10) the detector's gate
    /// kind agreed with the hand-read type almost every time: and to 7408, nor to 7402, or to 7432,
    /// not to an inverter, nand to a NAND chip (B40 in docs/BUGS.md).
    /// <para><b>How</b></para>
    /// The list is found as a column of words that each read as a catalogue chip type, their left
    /// edges lined up. A gate gets a type only when exactly one listed type has gates of the
    /// detector's kind and no other kind; with two (7400 and 7438 are both NANDs) it stays empty.
    /// The type text is set to <c>parts list</c> so a reader can see where the type came from.
    /// </remarks>
    public static class PartsListTypes
    {
        // the left edges of one column of the list may differ by this many page pixels
        private const int ColumnSlack = 15;

        // a column holds at least this many types
        private const int MinColumn = 3;

        /// <summary>
        /// The text set as <see cref="PageFind.TypeText"/> on a gate typed from the parts list.
        /// </summary>
        public const string FromList = "parts list";

        /// <summary>
        /// The chip types of the page's parts list, found among the words the letter reader made.
        /// </summary>
        /// <param name="words">
        /// The words of the page (<see cref="PageAnalysis.Words"/>), text in <see cref="PageFind.TypeText"/>.
        /// </param>
        /// <param name="chipIds">
        /// The catalogue chip types.
        /// </param>
        /// <returns>
        /// The types, each once, in the order first met; empty when no column of types is found.
        /// </returns>
        public static List<string> Find(List<PageFind> words, IReadOnlyCollection<string> chipIds)
        {
            ArgumentNullException.ThrowIfNull(words);
            ArgumentNullException.ThrowIfNull(chipIds);

            HashSet<string> known = new HashSet<string>(chipIds, StringComparer.Ordinal);

            // every word that reads as a catalogue type of three digits or more
            List<PageFind> typed = new List<PageFind>();
            List<string> types = new List<string>();
            for (int i = 0; i < words.Count; i++)
            {
                string t = words[i].TypeText ?? "";
                int digits = 0;
                for (int k = 0; k < t.Length; k++)
                {
                    digits += char.IsDigit(t[k]) ? 1 : 0;
                }

                if (digits < 3)
                {
                    continue;
                }

                // a list line can be read as one word, count and "pk" (pieces) and type run
                // together: "2PK7408" on card 1041; the type is what follows the PK
                int pk = t.IndexOf("PK", StringComparison.OrdinalIgnoreCase);
                if (pk > 0 && pk <= 2 && char.IsDigit(t[0]) && pk + 2 < t.Length)
                {
                    t = t.Substring(pk + 2);
                }

                string s = PageAnalyser.Snap(t, chipIds);
                if (known.Contains(s))
                {
                    typed.Add(words[i]);
                    types.Add(s);
                }
            }

            // columns: words whose left edges lie within ColumnSlack of each other
            List<string> result = new List<string>();
            bool[] used = new bool[typed.Count];
            for (int i = 0; i < typed.Count; i++)
            {
                if (used[i])
                {
                    continue;
                }

                List<int> col = new List<int>();
                for (int j = i; j < typed.Count; j++)
                {
                    if (!used[j] && Math.Abs(typed[j].X - typed[i].X) <= ColumnSlack)
                    {
                        col.Add(j);
                    }
                }

                if (col.Count < MinColumn)
                {
                    continue;
                }

                for (int k = 0; k < col.Count; k++)
                {
                    used[col[k]] = true;
                    if (!result.Contains(types[col[k]]))
                    {
                        result.Add(types[col[k]]);
                    }
                }
            }

            return result;
        }

        /// <summary>
        /// Gives each gate find without a type the one parts-list type whose gates are all of the
        /// detector's kind.
        /// </summary>
        /// <param name="analysis">
        /// The page analysis; its gate finds are changed.
        /// </param>
        /// <param name="words">
        /// The words to find the parts list among (the page's words, and words read larger).
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue, for the gates each type holds.
        /// </param>
        /// <param name="chipIds">
        /// The catalogue chip types.
        /// </param>
        /// <returns>
        /// How many gates got a type.
        /// </returns>
        public static int Apply(PageAnalysis analysis, List<PageFind> words, ChipCatalog catalog, IReadOnlyCollection<string> chipIds)
        {
            ArgumentNullException.ThrowIfNull(analysis);
            ArgumentNullException.ThrowIfNull(catalog);
            List<string> list = Find(words, chipIds);
            if (list.Count == 0)
            {
                return 0;
            }

            // the one gate kind of each listed type, or null when it has none or several kinds
            GateKind?[] kindOf = new GateKind?[list.Count];
            for (int i = 0; i < list.Count; i++)
            {
                ChipInfo? info = catalog.Get(list[i]);
                if (info == null)
                {
                    continue;
                }

                // a line driver (8831) has no simple gate in the catalogue (its outputs depend on
                // enable inputs), but ND draws each channel as a buffer gate: on the five hand-read
                // NORD-10 cards the detector calls 31 of 32 drawn 8831 channels a buffer (2026-12-10)
                if (info.Gates.Count == 0)
                {
                    if (info.Title.Contains("line driver", StringComparison.OrdinalIgnoreCase))
                    {
                        kindOf[i] = GateKind.Buffer;
                    }

                    continue;
                }

                GateKind k = info.Gates[0].Kind;
                bool one = true;
                for (int g = 1; g < info.Gates.Count; g++)
                {
                    one &= info.Gates[g].Kind == k;
                }

                kindOf[i] = one ? k : null;
            }

            // a chip type made from two digits ("11" -> 7411) is often a pin number written in the
            // box (B6); when the page has a parts list, such a type counts only if it is on it
            // (card 1026: "11" at 14B gave 7411, the list has no 7411)
            for (int i = 0; i < analysis.Finds.Count; i++)
            {
                PageFind f = analysis.Finds[i];
                if (f.Kind == "chip" && f.TypeId != null && !string.IsNullOrEmpty(f.TypeText) && f.TypeText.Length <= 2 && !list.Contains(f.TypeId))
                {
                    f.TypeId = null;
                    f.TypeText = string.Empty;
                }
            }

            int typed = 0;
            for (int i = 0; i < analysis.Finds.Count; i++)
            {
                PageFind f = analysis.Finds[i];
                if (f.Kind != "gate" || f.TypeId != null)
                {
                    continue;
                }

                GateKind? want = KindOf(f.GateKind);
                if (want == null)
                {
                    continue;
                }

                string? only = null;
                int count = 0;
                for (int t = 0; t < list.Count; t++)
                {
                    if (kindOf[t] == want)
                    {
                        only = list[t];
                        count++;
                    }
                }

                if (count == 1)
                {
                    f.TypeId = only;
                    f.TypeText = FromList;
                    typed++;
                }
            }

            return typed;
        }

        // the detector's gate kind name as a catalogue gate kind; null for kinds this step leaves alone
        private static GateKind? KindOf(string? detectorKind) => detectorKind switch
        {
            "nand" => GateKind.Nand,
            "nor" => GateKind.Nor,
            "not" => GateKind.Not,
            "and" => GateKind.And,
            "or" => GateKind.Or,
            "buffer" => GateKind.Buffer,
            _ => null,
        };
    }
}
