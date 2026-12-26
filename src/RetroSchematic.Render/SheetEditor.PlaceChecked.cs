//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text.RegularExpressions;
using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    /// <summary>
    /// Placing the chips of a card from the boxes a person checked on its original pages
    /// (<see cref="Netlist.ReviewBoxes"/>): every position whose boxes agree on one chip type the
    /// catalogue knows becomes a part, in one undo step. No wire is made: the pins stay
    /// unconnected until the wires are read.
    /// </summary>
    public sealed partial class SheetEditor
    {
        // a date in a check comment, as 2026-12-23: its year is not a chip type
        private static readonly Regex DateInComment = new(@"\b\d{4}-\d{2}-\d{2}\b", RegexOptions.Compiled);

        // a chip type as it is written in a check comment
        private static readonly Regex TypeInComment = new(
            @"\b(?:SN|DM|MC|TMS|AM|N|D)?(?:(?:74|54)(?:ALS|AS|LS|HCT|HC|S|H|L|F)?\d{2,3}A?|\d{4,5}[A-Z]?(?:-\d)?)\b",
            RegexOptions.Compiled | RegexOptions.IgnoreCase);

        /// <summary>
        /// Makes a part for every chip position the checked boxes give a type for, and ties the
        /// boxes of that position to it (as <see cref="AcceptFind"/> does for one find).
        /// </summary>
        /// <remarks>
        /// <para>
        /// A box counts when it is a chip or gate box that a person accepted, fixed or added, and
        /// it has a position code. The boxes of one position must agree on one chip type, and the
        /// catalogue must have that chip with its pins. A position is left alone, and named in
        /// the result, when no box of it has a type, when its boxes name two types, when the
        /// catalogue has no such chip, when the code is not a board position, or when the card
        /// already has another chip type there.
        /// </para>
        /// <para>
        /// A new part is marked inferred, like a part accepted from the page analyser, and is put
        /// on the card page read from the original page of its first box. Running it again places
        /// only what is new: a position that already has the part gets its missing boxes and
        /// nothing else.
        /// </para>
        /// </remarks>
        /// <returns>
        /// What was placed and what was left, position by position.
        /// </returns>
        /// <exception cref="SheetEditException">
        /// The sheet is read-only, a block is open, or no chip catalogue is open.
        /// </exception>
        public PlaceCheckedResult PlaceCheckedChips()
        {
            CheckWritable();
            CheckTopLevel();
            if (Catalog == null)
                throw new SheetEditException("No chip catalogue is open, so no part can be made.");
            PlaceCheckedResult result = new();
            List<ReviewBox>? boxes = Root.ReviewBoxes;
            if (boxes == null || boxes.Count == 0)
                return result;

            // the positions in the order their first box stands in the card, each with its boxes
            List<string> codes = new();
            Dictionary<string, List<ReviewBox>> byCode = new(StringComparer.Ordinal);
            for (int i = 0; i < boxes.Count; i++)
            {
                ReviewBox b = boxes[i];
                if (!Counts(b))
                    continue;
                if (string.IsNullOrWhiteSpace(b.Code))
                {
                    result.BoxesWithoutCode++;
                    continue;
                }
                string code = b.Code.Trim();
                if (!byCode.TryGetValue(code, out List<ReviewBox>? list))
                {
                    list = new List<ReviewBox>();
                    byCode.Add(code, list);
                    codes.Add(code);
                }
                list.Add(b);
            }

            // what to do at each position, decided before anything changes, so a card with
            // nothing to place makes no undo step
            List<ChipInfo?> chips = new(codes.Count);
            // the type each part carries, by position: the type the drawing writes
            Dictionary<string, string> stored = new(StringComparer.Ordinal);
            bool any = false;
            for (int i = 0; i < codes.Count; i++)
            {
                ChipInfo? chip = ChipFor(codes[i], byCode[codes[i]], result, stored);
                chips.Add(chip);
                any |= chip != null;
            }
            if (!any)
                return result;

            Snapshot();
            CardPages.ToVersion3(Root);
            for (int i = 0; i < codes.Count; i++)
            {
                ChipInfo? chip = chips[i];
                if (chip == null)
                    continue;
                string code = codes[i];
                List<ReviewBox> own = byCode[code];
                if (FindPart(code) == null)
                {
                    Netlist.Parts.Add(new Part
                    {
                        Ref = code,
                        Type = stored[code],
                        Confidence = Confidence.Inferred,
                        Note = result.TypedFromComment.Contains(code)
                            ? "Placed from the checked boxes on the original pages; the chip type is the one the check comment names."
                            : "Placed from the checked boxes on the original pages.",
                        Page = PageOfSource(own[0].Source),
                    });
                    for (int g = 0; g < chip.Gates.Count; g++)
                    {
                        Gate from = chip.Gates[g];
                        Netlist.Gates.Add(new Gate
                        {
                            Id = code + "/" + (g + 1).ToString(CultureInfo.InvariantCulture),
                            Part = code,
                            Kind = from.Kind,
                            Inputs = new List<int>(from.Inputs),
                            Output = from.Output,
                            Confidence = Confidence.Inferred,
                        });
                    }
                    result.Placed.Add(code);
                }
                else
                {
                    // a part placed before under the name of the file its pins were read from
                    // (ChipFor listed it in Retyped) gets the type the drawing writes
                    Part there = FindPart(code)!;
                    if (!string.Equals(there.Type, stored[code], StringComparison.OrdinalIgnoreCase))
                        there.Type = stored[code];
                    result.AlreadyThere.Add(code);
                }

                for (int k = 0; k < own.Count; k++)
                {
                    ReviewBox b = own[k];
                    if (HasSymbolBox(b))
                        continue;
                    SymbolBox s = new()
                    {
                        Source = b.Source,
                        X = b.X,
                        Y = b.Y,
                        Width = b.Width,
                        Height = b.Height,
                        Kind = b.Kind,
                        GateKind = b.Kind == ReviewBoxes.KindGate ? b.Gate : null,
                        By = "tool",
                        Score = b.Score,
                        Ref = code,
                    };
                    if (s.Kind == ReviewBoxes.KindGate)
                        s.Gate = NextGateBox(code);
                    CheckBox(s);
                    PutBox(s, -1);
                    result.BoxesTied++;
                }
            }
            Done();
            return result;
        }

        // a chip or gate box a person accepted, fixed or added
        private static bool Counts(ReviewBox b)
        {
            return (b.Kind == ReviewBoxes.KindChip || b.Kind == ReviewBoxes.KindGate)
                && b.State != ReviewState.NotChecked && b.State != ReviewState.Rejected;
        }

        // The chip to place at a position, or null with the reason written into the result.
        private ChipInfo? ChipFor(string code, List<ReviewBox> own, PlaceCheckedResult result, Dictionary<string, string> stored)
        {
            string? type = null;
            for (int k = 0; k < own.Count; k++)
            {
                string? t = own[k].Type;
                if (string.IsNullOrWhiteSpace(t))
                    continue;
                t = t.Trim();
                if (type == null)
                {
                    type = t;
                }
                else if (!string.Equals(type, t, StringComparison.OrdinalIgnoreCase))
                {
                    result.Skipped.Add(code + ": its boxes name two chip types, " + type + " and " + t);
                    return null;
                }
            }
            bool fromComment = false;
            if (type == null)
            {
                // No box carries a type. The person who checked the boxes may have written the
                // type in the comment because the catalogue had no file of that exact name;
                // the catalogue also serves a family part from the plain part's file.
                type = TypeNamedInComments(own, out int named);
                if (type == null)
                {
                    result.Skipped.Add(code + (named > 1 ? ": no box of it has a chip type, and its comments name more than one"
                        : ": no box of it has a chip type"));
                    return null;
                }
                fromComment = true;
            }
            ChipInfo? chip = Catalog!.Get(type);
            if (chip == null)
            {
                result.Skipped.Add(code + ": the catalogue has no chip file with pins for " + type
                    + (fromComment ? " (the type named in the check comment)" : ""));
                return null;
            }

            string carries = StoredType(chip, type);
            stored[code] = carries;
            Part? there = FindPart(code);
            if (there != null)
            {
                // A part this step placed before under the name of the file its pins were read
                // from (7486 for a 74S86, 8820 for an 8820A) gets the type the drawing writes.
                if (!string.Equals(there.Type, carries, StringComparison.OrdinalIgnoreCase)
                    && string.Equals(there.Type, chip.Id, StringComparison.OrdinalIgnoreCase)
                    && there.Note != null && there.Note.StartsWith(PlacedNote, StringComparison.Ordinal))
                {
                    // the part is changed with the others, after the undo step is made
                    result.Retyped.Add(code + ": " + chip.Id + " -> " + carries);
                    return chip;
                }
                if (!string.Equals(there.Type, carries, StringComparison.OrdinalIgnoreCase))
                {
                    result.Skipped.Add(code + ": the card has a " + there.Type + " there, the boxes say " + type);
                    return null;
                }
                return chip;
            }
            try
            {
                BoardPosition.Parse(code);
            }
            catch (FormatException e)
            {
                result.Skipped.Add(code + ": " + e.Message);
                return null;
            }
            if (fromComment)
                result.TypedFromComment.Add(code);
            return chip;
        }

        // The one chip type the comments of a position's boxes name, or null when they name none
        // or more than one. A type is a word with digits as chip types are written: 7400, 74LS253,
        // 74S153, DM8820A, MC75113L, 2147-3. Dates, position codes and counts are not types.
        //
        // A comment is free text, so a type in it is taken only when the comment says outright
        // why the box has no type: that the catalogue has no file for this type ("no 74S86 file",
        // "no catalogue file", "not in the chip catalogue"). A comment that names a type for any
        // other reason ("not 8160", "the pins are those of a 7451", "either type fits") gives
        // nothing: the first run without this rule placed an 8160 where the comment said
        // "HM7685 PROM, not 8160".
        private static string? TypeNamedInComments(List<ReviewBox> own, out int named)
        {
            string? type = OneTypeIn(own, out named);
            if (type == null)
                return null;
            bool lacks = false;
            for (int k = 0; k < own.Count; k++)
            {
                string? comment = own[k].Comment;
                if (string.IsNullOrEmpty(comment) || comment.IndexOf(type, StringComparison.OrdinalIgnoreCase) < 0)
                    continue;
                if (comment.Contains("not " + type, StringComparison.OrdinalIgnoreCase)
                    || comment.Contains("either", StringComparison.OrdinalIgnoreCase))
                    return null;
                lacks |= comment.Contains("no " + type + " file", StringComparison.OrdinalIgnoreCase)
                    || comment.Contains("no " + type + " catalogue file", StringComparison.OrdinalIgnoreCase)
                    || comment.Contains("no catalogue file", StringComparison.OrdinalIgnoreCase)
                    || comment.Contains("(no file", StringComparison.OrdinalIgnoreCase)
                    || comment.Contains("not in the chip catalogue", StringComparison.OrdinalIgnoreCase)
                    || comment.Contains("not in chip catalogue", StringComparison.OrdinalIgnoreCase);
            }
            return lacks ? type : null;
        }

        // the one type word in the comments of a position's boxes, or null
        private static string? OneTypeIn(List<ReviewBox> own, out int named)
        {
            string? type = null;
            named = 0;
            for (int k = 0; k < own.Count; k++)
            {
                string? comment = own[k].Comment;
                if (string.IsNullOrEmpty(comment))
                    continue;
                string text = DateInComment.Replace(comment, " ");
                MatchCollection found = TypeInComment.Matches(text);
                for (int m = 0; m < found.Count; m++)
                {
                    string t = found[m].Value.ToUpperInvariant();
                    if (type == null)
                    {
                        type = t;
                        named = 1;
                    }
                    else if (!string.Equals(type, t, StringComparison.Ordinal))
                    {
                        named++;
                    }
                }
            }
            return named == 1 ? type : null;
        }

        // how the note of a part placed by this step begins
        private const string PlacedNote = "Placed from the checked boxes on the original pages";

        // The type a placed part carries. A chip read from its own file carries the file's name
        // (DM8160 is 8160). A chip served from another file - a family part from the plain
        // part's file (74S86 from 7486), a revision from its part's file (8820A from 8820) -
        // carries the type as the drawing writes it, without a maker's letters in front: with
        // the file's name the part would lose its family or letter, and run with other figures.
        private static string StoredType(ChipInfo chip, string asked)
        {
            if (chip.ReadFrom == null)
                return chip.Id;
            int digit = 0;
            while (digit < asked.Length && !char.IsAsciiDigit(asked[digit]))
                digit++;
            return digit < asked.Length ? asked.Substring(digit).ToUpperInvariant() : chip.Id;
        }

        // true when the card already stores a symbol box at this review box's place
        private bool HasSymbolBox(ReviewBox b)
        {
            List<SymbolBox>? stored = Root.SymbolBoxes;
            for (int i = 0; stored != null && i < stored.Count; i++)
            {
                SymbolBox s = stored[i];
                if (s.Source == b.Source && s.Kind == b.Kind && s.X == b.X && s.Y == b.Y && s.Width == b.Width && s.Height == b.Height)
                    return true;
            }
            return false;
        }
    }
}
