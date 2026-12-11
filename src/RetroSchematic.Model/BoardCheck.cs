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
    /// What the board photo has at the position code of a chip box on the original drawing.
    /// </summary>
    public enum BoxPhotoMatch
    {
        /// <summary>
        /// The card has no component-side photo, or the box has no position code.
        /// </summary>
        NoPhoto,

        /// <summary>
        /// The photo chip found at the code has the same type as the box.
        /// </summary>
        Agrees,

        /// <summary>
        /// The photo chip found at the code has another type.
        /// </summary>
        Differs,

        /// <summary>
        /// A chip was found at the code, but its type is not known (neither confirmed nor read off the print).
        /// </summary>
        PhotoHasNoType,

        /// <summary>
        /// The board rows are not set, so only the column could be matched: chips were found in that column.
        /// </summary>
        ColumnOnly,

        /// <summary>
        /// No chip was found on the photo at the code.
        /// </summary>
        NoChipThere,
    }

    /// <summary>
    /// The board photo's answer for one drawing chip box: the result and the photo chips it is based on.
    /// </summary>
    public sealed class BoxPhotoRow
    {
        /// <summary>
        /// The result.
        /// </summary>
        public BoxPhotoMatch Match { get; init; }

        /// <summary>
        /// The photo chips (0 first) at the code, or in its column when the rows are not set.
        /// </summary>
        public List<int> Chips { get; init; } = new();

        /// <summary>
        /// The answer in plain words, as the window and the MCP tools write it.
        /// </summary>
        public string Text { get; init; } = "";
    }

    /// <summary>
    /// Lets the chips read on the original drawing and the chips found on the board photo check each
    /// other: the photo's answer for a drawing chip box, and board rows suggested from the drawing's codes.
    /// </summary>
    /// <remarks>
    /// <see cref="PhotoCheck"/> holds each photo chip against the drawing. This class is the other way
    /// round. Ronny asked for both, 2026-12-11: the chips with a code on the drawing and on the PCB front
    /// must be checked against each other, and each side must help decide whether a chip is real.
    /// </remarks>
    public static class BoardCheck
    {
        /// <summary>
        /// The board photo's answer for a drawing chip box at <paramref name="code"/>.
        /// </summary>
        /// <param name="n">
        /// The sheet.
        /// </param>
        /// <param name="photo">
        /// The component-side photo, 0 first, or -1 when the card has none.
        /// </param>
        /// <param name="code">
        /// The box's position code, such as "6B".
        /// </param>
        /// <param name="type">
        /// The box's chip type, or null when not read.
        /// </param>
        /// <param name="rowsKnown">
        /// True when the card's board rows are stored, so the photo chips carry full codes.
        /// </param>
        /// <returns>
        /// The answer.
        /// </returns>
        public static BoxPhotoRow ForBox(Netlist n, int photo, string code, string? type, bool rowsKnown)
        {
            if (n.Photos == null || photo < 0 || photo >= n.Photos.Count || !PcbGrid.ParseCode(code, out int c0, out int c1, out _, out _))
                return new BoxPhotoRow { Match = BoxPhotoMatch.NoPhoto, Text = "" };
            List<PhotoChip> chips = n.Photos[photo].Chips ?? new List<PhotoChip>();
            List<int> found = new();
            for (int i = 0; i < chips.Count; i++)
            {
                PhotoChip c = chips[i];
                if (c.State == ReviewState.Rejected)
                    continue;
                string place = c.Cells ?? c.Code ?? "";
                if (rowsKnown)
                {
                    if (PhotoCheck.Overlap(place, code))
                        found.Add(i);
                }
                else if (ColumnOf(c.Code, out int col) && col >= c0 && col <= c1)
                    found.Add(i);
            }
            if (found.Count == 0)
                return new BoxPhotoRow { Match = BoxPhotoMatch.NoChipThere, Text = "No chip found on the board photo at " + code + (rowsKnown ? "" : " (not even in its column)") + ": check the box, or the photo chip finder missed it." };
            if (!rowsKnown)
                return new BoxPhotoRow { Match = BoxPhotoMatch.ColumnOnly, Chips = found, Text = found.Count + " chip(s) found in column " + c0.ToString(CultureInfo.InvariantCulture) + " of the photo; the board rows are not set, so which one is " + code + " is not known." };
            List<string> types = new();
            for (int k = 0; k < found.Count; k++)
            {
                PhotoChip c = chips[found[k]];
                string t = c.Type ?? ChipMarking.Decode(c.Print).Type;
                if (t.Length > 0)
                    types.Add(t);
            }
            string at = "Board photo chip " + (found[0] + 1).ToString(CultureInfo.InvariantCulture) + " is at " + code;
            if (types.Count == 0)
                return new BoxPhotoRow { Match = BoxPhotoMatch.PhotoHasNoType, Chips = found, Text = at + "; its type is not read yet." };
            if (string.IsNullOrEmpty(type))
                return new BoxPhotoRow { Match = BoxPhotoMatch.PhotoHasNoType, Chips = found, Text = at + ": it is a " + types[0] + "; the box has no type yet." };
            for (int k = 0; k < types.Count; k++)
            {
                if (PhotoCheck.SameType(types[k], type))
                    return new BoxPhotoRow { Match = BoxPhotoMatch.Agrees, Chips = found, Text = at + ": " + types[k] + ", the photo agrees." };
            }
            return new BoxPhotoRow { Match = BoxPhotoMatch.Differs, Chips = found, Text = at + ": the photo says " + types[0] + ", the box says " + type + "." };
        }

        /// <summary>
        /// Suggests the board rows from the drawing's chip codes and where the photo chips sit.
        /// </summary>
        /// <remarks>
        /// In each column where the drawing has as many one-row chips as the photo has chips, they are
        /// paired top to bottom (row A is the top row). A straight line through those pairs gives evenly
        /// spaced rows (a pair more than a quarter row off its row is dropped and the line fitted again): row i has its middle at <c>a + b * i</c> mm and is <c>b</c> mm high. A column where
        /// the counts differ is left out rather than guessed.
        /// </remarks>
        /// <param name="drawingCodes">
        /// The position codes of the drawing's chips (see <see cref="DrawingCodes"/>).
        /// </param>
        /// <param name="photoChips">
        /// Each photo chip's column and the mm of its middle from the board's top edge.
        /// </param>
        /// <param name="letters">
        /// The board's row letters, top first ("ABCDE").
        /// </param>
        /// <param name="used">
        /// How many chips the suggestion rests on.
        /// </param>
        /// <param name="worstMm">
        /// The largest distance, mm, from a paired chip to the middle of its suggested row.
        /// </param>
        /// <param name="outside">
        /// When the rows found leave a photo chip outside every row: that chip ("19? at 120 mm"), and null
        /// is returned. Empty otherwise.
        /// </param>
        /// <returns>
        /// The rows, or null when fewer than two rows have a chip to go on or a chip falls outside them.
        /// </returns>
        public static List<GridRow>? RowsFromDrawing(IReadOnlyList<string> drawingCodes, IReadOnlyList<(int Column, double YMm)> photoChips, string letters, out int used, out double worstMm, out string outside)
        {
            outside = "";
            used = 0;
            worstMm = 0;
            List<(int Row, double Y)> pairs = new();
            for (int col = 1; col <= 40; col++)
            {
                List<int> rows = new();
                for (int i = 0; i < drawingCodes.Count; i++)
                {
                    if (!PcbGrid.ParseCode(drawingCodes[i], out int a, out int b, out char r0, out char r1) || a != col || b != col || r0 != r1)
                        continue;
                    int idx = letters.IndexOf(r0, StringComparison.Ordinal);
                    if (idx >= 0 && !rows.Contains(idx))
                        rows.Add(idx);
                }
                List<double> ys = new();
                for (int i = 0; i < photoChips.Count; i++)
                {
                    if (photoChips[i].Column == col)
                        ys.Add(photoChips[i].YMm);
                }
                if (rows.Count == 0 || rows.Count != ys.Count)
                    continue;
                rows.Sort();
                ys.Sort();
                for (int i = 0; i < rows.Count; i++)
                    pairs.Add((rows[i], ys[i]));
            }
            // fit, then drop the pair furthest from its row and fit again while any pair sits more than a
            // quarter row from its row middle: one chip paired with the wrong code (the photo finder
            // missed a chip in that column) must not pull every row off (card 1056, 2026-12-11: one pair
            // 23 mm off a 20 mm row)
            double step, first;
            while (true)
            {
                if (DistinctRows(pairs, letters.Length) < 2)
                    return null;
                Fit(pairs, out step, out first);
                if (!(step > 1))
                    return null;
                int worst = 0;
                worstMm = 0;
                for (int i = 0; i < pairs.Count; i++)
                {
                    double d = Math.Abs(pairs[i].Y - (first + (step * pairs[i].Row)));
                    if (d > worstMm)
                    {
                        worstMm = d;
                        worst = i;
                    }
                }
                if (worstMm <= step / 4)
                    break;
                pairs.RemoveAt(worst);
            }
            // every chip found must fall in a row: rows that leave a chip outside them are wrong, however
            // well they fit the pairs (card 1056, 2026-12-11: three pairs put row E above the bottom
            // row of chips)
            double top = first - (step / 2), bottom = first + (step * (letters.Length - 0.5));
            for (int i = 0; i < photoChips.Count; i++)
            {
                if (photoChips[i].YMm < top - (step / 4) || photoChips[i].YMm > bottom + (step / 4))
                {
                    outside = photoChips[i].Column.ToString(CultureInfo.InvariantCulture) + "? at " + photoChips[i].YMm.ToString("0", CultureInfo.InvariantCulture) + " mm";
                    return null;
                }
            }
            int m = pairs.Count;
            used = m;
            List<GridRow> result = new();
            for (int r = 0; r < letters.Length; r++)
            {
                double mid = first + (step * r);
                result.Add(new GridRow { Name = letters[r].ToString(), FromMm = Math.Round(Math.Max(0, mid - (step / 2)), 1), ToMm = Math.Round(mid + (step / 2), 1) });
            }
            return result;
        }

        // how many rows have at least one pair
        private static int DistinctRows(List<(int Row, double Y)> pairs, int rows)
        {
            int distinct = 0;
            for (int r = 0; r < rows; r++)
            {
                for (int i = 0; i < pairs.Count; i++)
                {
                    if (pairs[i].Row == r)
                    {
                        distinct++;
                        break;
                    }
                }
            }
            return distinct;
        }

        // least squares through the pairs: y = first + step * row
        private static void Fit(List<(int Row, double Y)> pairs, out double step, out double first)
        {
            double sx = 0, sy = 0, sxx = 0, sxy = 0;
            for (int i = 0; i < pairs.Count; i++)
            {
                sx += pairs[i].Row;
                sy += pairs[i].Y;
                sxx += (double)pairs[i].Row * pairs[i].Row;
                sxy += pairs[i].Row * pairs[i].Y;
            }
            int m = pairs.Count;
            step = ((m * sxy) - (sx * sy)) / ((m * sxx) - (sx * sx));
            first = (sy - (step * sx)) / m;
        }

        /// <summary>
        /// The position codes of the chips the drawing has read: drawn parts and chip and gate boxes not rejected.
        /// </summary>
        /// <param name="n">
        /// The sheet.
        /// </param>
        /// <returns>
        /// The codes.
        /// </returns>
        public static List<string> DrawingCodes(Netlist n)
        {
            List<(string Code, string Type)> all = PhotoCheck.DrawingChips(n);
            List<string> codes = new(all.Count);
            for (int i = 0; i < all.Count; i++)
                codes.Add(all[i].Code);
            return codes;
        }

        /// <summary>
        /// The column number at the start of a position code: 7 for "7?", "7C" or "7-8C-D".
        /// </summary>
        /// <param name="code">
        /// The code, or null.
        /// </param>
        /// <param name="column">
        /// The column.
        /// </param>
        /// <returns>
        /// True when the code starts with a number.
        /// </returns>
        public static bool ColumnOf(string? code, out int column)
        {
            column = 0;
            int i = 0;
            while (code != null && i < code.Length && i < 2 && char.IsAsciiDigit(code[i]))
            {
                column = (column * 10) + (code[i] - '0');
                i++;
            }
            return i > 0;
        }
    }
}
