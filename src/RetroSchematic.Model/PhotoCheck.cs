//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// What a chip on a board photo is compared with the original drawing.
    /// </summary>
    public enum PhotoMatch
    {
        /// <summary>
        /// The drawing has a chip at that place with the same type.
        /// </summary>
        Agrees,

        /// <summary>
        /// The drawing has a chip at that place, of another type.
        /// </summary>
        Differs,

        /// <summary>
        /// The drawing has a chip at that place, but its type is not read yet.
        /// </summary>
        DrawingHasNoType,

        /// <summary>
        /// The photo chip has no type yet: neither confirmed nor read off its print.
        /// </summary>
        PhotoHasNoType,

        /// <summary>
        /// The drawing has no chip at any cell the photo chip covers.
        /// </summary>
        NotOnDrawing,
    }

    /// <summary>
    /// One chip of a board photo held against the drawing: where it is, what type it is and how
    /// sure, and what the drawing has at the same place.
    /// </summary>
    public sealed class PhotoCheckRow
    {
        /// <summary>
        /// The chip's place in the photo's chip list, 0 first.
        /// </summary>
        public int Index { get; init; }

        /// <summary>
        /// The chip as stored.
        /// </summary>
        public PhotoChip Chip { get; init; } = new();

        /// <summary>
        /// The type: the one a person confirmed, else the one read off the print, else empty.
        /// </summary>
        public string Type { get; init; } = "";

        /// <summary>
        /// True when <see cref="Type"/> comes from the print only (not confirmed yet).
        /// </summary>
        public bool TypeFromPrint { get; init; }

        /// <summary>
        /// What the chip catalogue calls the type, or empty.
        /// </summary>
        public string Title { get; init; } = "";

        /// <summary>
        /// The drawing's chips at the cells the photo chip covers: "10C 7485", several joined
        /// with ", ".
        /// </summary>
        public string Drawing { get; init; } = "";

        /// <summary>
        /// The position code of the first drawing chip found there, the name ND gave the chip.
        /// </summary>
        public string DrawingCode { get; init; } = "";

        /// <summary>
        /// The comparison.
        /// </summary>
        public PhotoMatch Match { get; init; }
    }

    /// <summary>
    /// Holds the chips found on a board photo against what the original drawing has read: the
    /// drawn parts and the chip boxes of the drawing check, matched by the board cells they cover.
    /// </summary>
    /// <remarks>
    /// A big chip covers several cells (the 74181 at 1-2B-C on card 1002), and ND named it by one
    /// code that may be any of them; so a drawing chip matches when its code shares a cell with the
    /// cells the photo chip covers (<see cref="PhotoChip.Cells"/>, else its own code).
    /// </remarks>
    public static class PhotoCheck
    {
        /// <summary>
        /// Compares every chip of one photo with the drawing.
        /// </summary>
        /// <param name="n">
        /// The sheet.
        /// </param>
        /// <param name="photo">
        /// The photo, 0 first.
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue for the type titles, or null.
        /// </param>
        /// <returns>
        /// One row per chip, in the photo's order.
        /// </returns>
        public static List<PhotoCheckRow> Compare(Netlist n, int photo, ChipCatalog? catalog)
        {
            List<PhotoCheckRow> rows = new();
            if (n.Photos == null || photo < 0 || photo >= n.Photos.Count || n.Photos[photo].Chips == null)
                return rows;
            List<(string Code, string Type)> drawn = DrawingChips(n);
            List<PhotoChip> chips = n.Photos[photo].Chips!;
            for (int i = 0; i < chips.Count; i++)
            {
                PhotoChip c = chips[i];
                string type = c.Type ?? TypeFromPrint(c.Print, catalog);
                // every number printed counts for the match (the drawing may name 8599 or 74189)
                List<string> printed = c.Type == null ? TypesFromPrint(c.Print) : new List<string> { c.Type };
                bool fromPrint = c.Type == null && type.Length > 0;
                string title = type.Length > 0 ? catalog?.Get(type)?.Title ?? "" : "";
                string place = c.Cells ?? c.Code ?? "";
                List<(string Code, string Type)> here = new();
                for (int k = 0; k < drawn.Count; k++)
                {
                    if (place.Length > 0 && Overlap(place, drawn[k].Code))
                        here.Add(drawn[k]);
                }
                PhotoMatch match;
                if (here.Count == 0)
                    match = PhotoMatch.NotOnDrawing;
                else if (type.Length == 0)
                    match = PhotoMatch.PhotoHasNoType;
                else
                {
                    match = PhotoMatch.DrawingHasNoType;
                    for (int k = 0; k < here.Count; k++)
                    {
                        if (here[k].Type.Length == 0)
                            continue;
                        bool same = SameType(here[k].Type, type);
                        for (int p = 0; p < printed.Count && !same; p++)
                            same = SameType(here[k].Type, printed[p]);
                        if (same)
                        {
                            match = PhotoMatch.Agrees;
                            break;
                        }
                        match = PhotoMatch.Differs;
                    }
                }
                string text = "";
                for (int k = 0; k < here.Count; k++)
                    text += (k > 0 ? ", " : "") + here[k].Code + (here[k].Type.Length > 0 ? " " + here[k].Type : " (type not read)");
                rows.Add(new PhotoCheckRow
                {
                    Index = i,
                    Chip = c,
                    Type = type,
                    TypeFromPrint = fromPrint,
                    Title = title,
                    Drawing = text,
                    DrawingCode = here.Count > 0 ? here[0].Code : "",
                    Match = match,
                });
            }
            return rows;
        }

        /// <summary>
        /// One chip's comparison as one line of text, as the MCP report and the window's state write
        /// it.
        /// </summary>
        /// <param name="r">
        /// The row.
        /// </param>
        /// <returns>
        /// "8: at 8C (cells 8C-D), type 74189 from the print (64-bit register file), drawing 8C
        /// 7485: DIFFERS; not-checked; print "DM8599N DM74189N /750""; and the comment.
        /// </returns>
        public static string Line(PhotoCheckRow r)
        {
            PhotoChip c = r.Chip;
            System.Text.StringBuilder sb = new();
            sb.Append(r.Index + 1).Append(": at ").Append(c.Code ?? "?");
            if (c.Cells != null && c.Cells != c.Code)
                sb.Append(" (cells ").Append(c.Cells).Append(')');
            sb.Append(", type ").Append(r.Type.Length == 0 ? "unknown" : r.Type + (r.TypeFromPrint ? " from the print" : " confirmed"));
            if (r.Title.Length > 0)
                sb.Append(" (").Append(r.Title).Append(')');
            sb.Append(", drawing ").Append(r.Drawing.Length == 0 ? "none" : r.Drawing).Append(": ").Append(Word(r.Match));
            sb.Append("; ").Append(ReviewBoxes.Word(c.State));
            if (c.Print != null)
                sb.Append("; print \"").Append(c.Print).Append('"');
            if (c.Comment != null)
                sb.Append("; comment: ").Append(c.Comment);
            return sb.ToString();
        }

        /// <summary>
        /// The words for a comparison, as the window and the MCP report write it.
        /// </summary>
        /// <param name="m">
        /// The comparison.
        /// </param>
        /// <returns>
        /// "agrees", "DIFFERS", "drawing has no type", "no type on the photo" or "not on the drawing".
        /// </returns>
        public static string Word(PhotoMatch m) => m switch
        {
            PhotoMatch.Agrees => "agrees",
            PhotoMatch.Differs => "DIFFERS",
            PhotoMatch.DrawingHasNoType => "drawing has no type",
            PhotoMatch.PhotoHasNoType => "no type on the photo",
            _ => "not on the drawing",
        };

        /// <summary>
        /// A type read off a chip's print: the first word that holds 74 (or a National DM8 number),
        /// without its maker letters and package letters (SN74161N gives 74161, F 74157PC gives
        /// 74157, SN74151AN gives 74151A, DM8599N gives 8599). Empty when the print holds two chips
        /// (written "A | B") or no such word.
        /// </summary>
        /// <param name="print">
        /// The print as read.
        /// </param>
        /// <returns>
        /// The type, or empty.
        /// </returns>
        /// <remarks>
        /// A National chip carries two numbers (DM8599N DM74189N: its own and the 74 one it equals);
        /// the 74 one is taken, because the drawing names the 74 type.
        /// </remarks>
        public static string TypeFromPrint(string? print) => TypeFromPrint(print, null);

        /// <summary>
        /// A type read off a chip's print, choosing among the numbers printed the first one the
        /// chip catalogue knows (a National DM8599N DM74189N is in the catalogue as 8599).
        /// </summary>
        /// <param name="print">
        /// The print as read.
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue, or null (then the 74 number wins, else the first).
        /// </param>
        /// <returns>
        /// The type, or empty.
        /// </returns>
        public static string TypeFromPrint(string? print, ChipCatalog? catalog)
        {
            List<string> all = TypesFromPrint(print);
            for (int i = 0; catalog != null && i < all.Count; i++)
            {
                if (catalog.Get(all[i]) != null)
                    return all[i];
            }
            for (int i = 0; i < all.Count; i++)
            {
                if (all[i].StartsWith("74", StringComparison.Ordinal))
                    return all[i];
            }
            return all.Count > 0 ? all[0] : "";
        }

        /// <summary>
        /// Every type number printed on a chip, in print order: the 74 numbers without maker and
        /// package letters (SN74161N gives 74161, F 74157PC gives 74157, SN74151AN gives 74151A),
        /// and the National DM8 / DS8 numbers (DM8599N gives 8599, DS8831N gives 8831). Empty when
        /// the print holds two chips (written "A | B").
        /// </summary>
        /// <param name="print">
        /// The print as read.
        /// </param>
        /// <returns>
        /// The numbers.
        /// </returns>
        public static List<string> TypesFromPrint(string? print)
        {
            List<string> list = new();
            if (string.IsNullOrEmpty(print) || print.Contains('|', StringComparison.Ordinal))
                return list;
            string[] words = print.Split(' ', StringSplitOptions.RemoveEmptyEntries);
            for (int i = 0; i < words.Length; i++)
            {
                string w = words[i];
                int at = w.IndexOf("74", StringComparison.Ordinal);
                if (at < 0)
                {
                    if (w.StartsWith("DM8", StringComparison.Ordinal) || w.StartsWith("DS8", StringComparison.Ordinal))
                        list.Add(w.Substring(2).TrimEnd('N', 'J'));
                    continue;
                }
                string t = w.Substring(at);
                // the package letters at the end (N, J, PC); the A of 74151A is part of the type
                if (t.EndsWith("PC", StringComparison.Ordinal))
                    t = t.Substring(0, t.Length - 2);
                else if (t.Length > 4 && (t.EndsWith('N') || t.EndsWith('J')))
                    t = t.Substring(0, t.Length - 1);
                if (t.Length >= 4)
                    list.Add(t);
            }
            return list;
        }

        /// <summary>
        /// The board cells a box covers, in ND's code form: "8C" for one cell, "1-2B-C" for a chip
        /// over two columns and two rows.
        /// </summary>
        /// <param name="topLeft">
        /// The code of the cell at the box's top-left corner.
        /// </param>
        /// <param name="bottomRight">
        /// The code of the cell at its bottom-right corner.
        /// </param>
        /// <returns>
        /// The code, or null when either is not a position code.
        /// </returns>
        public static string? CellsOf(string topLeft, string bottomRight)
        {
            if (!PcbGrid.ParseCode(topLeft, out int c0, out _, out char r0, out _) || !PcbGrid.ParseCode(bottomRight, out int c1, out _, out char r1, out _))
                return null;
            int ca = Math.Min(c0, c1), cb = Math.Max(c0, c1);
            char ra = (char)Math.Min(r0, r1), rb = (char)Math.Max(r0, r1);
            string cols = ca == cb ? ca.ToString(System.Globalization.CultureInfo.InvariantCulture) : ca + "-" + cb;
            string rows = ra == rb ? ra.ToString() : ra + "-" + rb;
            return cols + rows;
        }

        // the chips the drawing has read: the drawn parts with a position code, then the chip boxes
        // of the drawing check that are not rejected (their code and type as read or fixed)
        private static List<(string Code, string Type)> DrawingChips(Netlist n)
        {
            List<(string, string)> list = new();
            for (int i = 0; i < n.Parts.Count; i++)
            {
                if (PcbGrid.ParseCode(n.Parts[i].Ref, out _, out _, out _, out _))
                    list.Add((n.Parts[i].Ref, n.Parts[i].Type));
            }
            for (int i = 0; n.ReviewBoxes != null && i < n.ReviewBoxes.Count; i++)
            {
                ReviewBox b = n.ReviewBoxes[i];
                if (b.Kind != ReviewBoxes.KindChip || b.State == ReviewState.Rejected || string.IsNullOrEmpty(b.Code) || !PcbGrid.ParseCode(b.Code, out _, out _, out _, out _))
                    continue;
                bool known = false;
                for (int k = 0; k < list.Count && !known; k++)
                    known = list[k].Item1 == b.Code && (list[k].Item2 == (b.Type ?? "") || b.Type == null);
                if (!known)
                    list.Add((b.Code, b.Type ?? ""));
            }
            return list;
        }

        // two position codes share at least one cell
        private static bool Overlap(string a, string b)
        {
            if (!PcbGrid.ParseCode(a, out int a0, out int a1, out char ar0, out char ar1) || !PcbGrid.ParseCode(b, out int b0, out int b1, out char br0, out char br1))
                return false;
            return a0 <= b1 && b0 <= a1 && ar0 <= br1 && br0 <= ar1;
        }

        // the same chip type: equal, or equal but for a letter A after the number (74151 and 74151A)
        private static bool SameType(string a, string b)
        {
            string x = a.Trim().ToUpperInvariant(), y = b.Trim().ToUpperInvariant();
            return x == y || x + "A" == y || y + "A" == x;
        }
    }
}
