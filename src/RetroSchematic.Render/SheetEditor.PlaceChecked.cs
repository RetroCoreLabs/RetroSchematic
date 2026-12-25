//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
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
            bool any = false;
            for (int i = 0; i < codes.Count; i++)
            {
                ChipInfo? chip = ChipFor(codes[i], byCode[codes[i]], result);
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
                        Type = chip.Id,
                        Confidence = Confidence.Inferred,
                        Note = "Placed from the checked boxes on the original pages.",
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
        private ChipInfo? ChipFor(string code, List<ReviewBox> own, PlaceCheckedResult result)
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
            if (type == null)
            {
                result.Skipped.Add(code + ": no box of it has a chip type");
                return null;
            }
            ChipInfo? chip = Catalog!.Get(type);
            if (chip == null)
            {
                result.Skipped.Add(code + ": the catalogue has no chip file with pins for " + type);
                return null;
            }
            Part? there = FindPart(code);
            if (there != null)
            {
                if (!string.Equals(there.Type, chip.Id, StringComparison.OrdinalIgnoreCase))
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
            return chip;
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
