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
    /// The chip-box review of the sheet (<see cref="Netlist.ReviewBoxes"/>, docs/CARD-LIBRARY.md,
    /// "Checking the chip boxes"). A verdict on a box changes no part, pin or signal, so it is
    /// allowed also when the sheet is open read-only; each change is one undo step.
    /// </summary>
    public sealed partial class SheetEditor
    {
        /// <summary>
        /// Sets what a person said about a review box: not checked, accepted, rejected or fixed
        /// (with the new box), and a comment.
        /// </summary>
        /// <param name="index">
        /// The box, 1 = first.
        /// </param>
        /// <param name="state">
        /// The new state.
        /// </param>
        /// <param name="comment">
        /// The comment, null to keep the one there, empty to remove it.
        /// </param>
        /// <param name="box">
        /// For a fix: the box as it should be; else null.
        /// </param>
        /// <param name="text">
        /// For a pin or code box: the text read, or null to keep the one there.
        /// </param>
        /// <param name="code">
        /// On a chip or gate box: the position code read; null keeps it, empty removes it.
        /// </param>
        /// <param name="type">
        /// On a chip or gate box: the catalogue chip type read; null keeps it, empty removes it.
        /// </param>
        /// <param name="checkedBy">
        /// Who checks when it is not a person in the app (<see cref="ReviewBoxes.ByAiSession"/>), or
        /// null for a person: the box is marked with it and the day (<see cref="ReviewBox.CheckedBy"/>).
        /// </param>
        /// <returns>
        /// What was done, in words.
        /// </returns>
        /// <exception cref="SheetEditException">
        /// The box does not exist, or a fix has no box.
        /// </exception>
        public string SetReviewBox(int index, ReviewState state, string? comment, ReviewRect? box, string? text = null, string? code = null, string? type = null, string? checkedBy = null)
        {
            Netlist test = NetlistReader.Clone(Root);
            string? mark = ReviewBoxes.Stamp(checkedBy, DateTimeOffset.Now);
            int filled;
            try
            {
                if (text != null)
                    ReviewBoxes.SetText(test, index, text);
                if (code != null || type != null)
                {
                    // a reading typed in at the check: who read it says so (a person, or the mark
                    // of whoever checks), and nothing is asked any more
                    CheckType(type);
                    ReviewBoxes.SetReading(test, index, code, type, mark ?? ReviewBoxes.ByPerson + ", " + DateTimeOffset.Now.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture), null);
                }
                ReviewBoxes.Set(test, index, state, comment, box, mark);
                // a box drawn by hand and taken back is gone: nothing to carry
                filled = (test.ReviewBoxes?.Count ?? 0) == Root.ReviewBoxes!.Count ? FillGateTypes(test, index) : 0;
                ReviewBoxes.Check(test);
            }
            catch (Exception e) when (e is ArgumentException or NetlistException)
            {
                throw new SheetEditException(e.Message);
            }
            Snapshot();
            bool removed = Root.ReviewBoxes!.Count > (test.ReviewBoxes?.Count ?? 0);
            Root.ReviewBoxes = test.ReviewBoxes;
            Done();
            if (removed)
                return "Review box " + index + ", drawn by hand, is taken away.";
            ReviewBox b = Root.ReviewBoxes![index - 1];
            return "Review box " + index + " is " + ReviewBoxes.Word(b.State) + (b.Comment != null ? " (" + b.Comment + ")" : "") + "."
                + (filled > 0 ? " " + filled.ToString(CultureInfo.InvariantCulture) + " gate box(es) at " + b.Code + " got the type " + b.Type + " (still to be checked)." : "");
        }

        // a chip box settled by a person (accepted or fixed, with code and type): the gate boxes at the
        // same code that are not checked and have no type get that type, marked as carried over, and
        // stay not checked so a person still looks at each (Ronny, 2026-12-12); a gate box with a type
        // of its own is left alone. Returns how many got it
        private static int FillGateTypes(Netlist n, int index)
        {
            ReviewBox chip = n.ReviewBoxes![index - 1];
            if (chip.Kind != ReviewBoxes.KindChip || (chip.State != ReviewState.Accepted && chip.State != ReviewState.Fixed)
                || string.IsNullOrEmpty(chip.Code) || string.IsNullOrEmpty(chip.Type))
                return 0;
            int filled = 0;
            for (int i = 0; i < n.ReviewBoxes.Count; i++)
            {
                ReviewBox g = n.ReviewBoxes[i];
                if (g.Kind != ReviewBoxes.KindGate || g.State != ReviewState.NotChecked || g.Code != chip.Code || !string.IsNullOrEmpty(g.Type))
                    continue;
                ReviewBoxes.SetReading(n, i + 1, null, chip.Type, "carried from chip box " + index.ToString(CultureInfo.InvariantCulture) + " at " + chip.Code + ", settled by a person", g.Ask);
                filled++;
            }
            return filled;
        }

        /// <summary>
        /// Adds a box a person drew where the finder marked nothing. Allowed read-only, as a
        /// verdict is; one undo step.
        /// </summary>
        /// <param name="source">
        /// The source page, 1 = first.
        /// </param>
        /// <param name="kind">
        /// <c>chip</c> or <c>gate</c>.
        /// </param>
        /// <param name="comment">
        /// A comment, or null.
        /// </param>
        /// <param name="box">
        /// The box, in page pixels.
        /// </param>
        /// <returns>
        /// The number of the new box, 1 = first.
        /// </returns>
        /// <param name="checkedBy">
        /// Who draws the box when it is not a person in the app, or null (<see cref="SetReviewBox"/>).
        /// </param>
        /// <exception cref="SheetEditException">
        /// The page does not exist or the box breaks a rule.
        /// </exception>
        public int AddDrawnReviewBox(int source, string kind, string? comment, ReviewRect box, string? checkedBy = null)
        {
            Netlist test = NetlistReader.Clone(Root);
            int index;
            try
            {
                index = ReviewBoxes.Add(test, source, kind, comment, box, ReviewBoxes.Stamp(checkedBy, DateTimeOffset.Now));
                ReviewBoxes.Check(test);
            }
            catch (Exception e) when (e is ArgumentException or NetlistException)
            {
                throw new SheetEditException(e.Message);
            }
            Snapshot();
            Root.ReviewBoxes = test.ReviewBoxes;
            Done();
            return index;
        }

        /// <summary>
        /// Stores readings on chip and gate boxes given by number. One undo step; nothing is stored
        /// when one reading is refused.
        /// </summary>
        /// <param name="indices">
        /// The box numbers, 1 = first, one per reading.
        /// </param>
        /// <param name="readings">
        /// The readings (code, type, what to ask); their boxes are not used.
        /// </param>
        /// <param name="readBy">
        /// Who read them and when.
        /// </param>
        /// <returns>
        /// How many boxes got a reading.
        /// </returns>
        /// <exception cref="SheetEditException">
        /// A box does not exist or is no chip or gate box, a type is not in the catalogue, or a code
        /// is not a position code.
        /// </exception>
        public int SetChipReadingsAt(List<int> indices, List<ChipReading> readings, string readBy)
        {
            ArgumentNullException.ThrowIfNull(indices);
            ArgumentNullException.ThrowIfNull(readings);
            if (indices.Count != readings.Count)
                throw new SheetEditException("One box number is needed per reading.");
            Netlist test = NetlistReader.Clone(Root);
            try
            {
                for (int r = 0; r < readings.Count; r++)
                {
                    int i = indices[r];
                    if (test.ReviewBoxes == null || i < 1 || i > test.ReviewBoxes.Count || ReviewBoxes.IsText(test.ReviewBoxes[i - 1].Kind))
                        throw new SheetEditException("Review box " + i.ToString(CultureInfo.InvariantCulture) + " is no chip or gate box.");
                    CheckType(readings[r].Type);
                    ReviewBoxes.SetReading(test, i, readings[r].Code, readings[r].Type, readBy, readings[r].Ask);
                }
                ReviewBoxes.Check(test);
            }
            catch (Exception e) when (e is ArgumentException or NetlistException)
            {
                throw new SheetEditException(e.Message);
            }
            Snapshot();
            Root.ReviewBoxes = test.ReviewBoxes;
            Done();
            return readings.Count;
        }

        /// <summary>
        /// Stores the codes and types read on one source page on the page's chip and gate boxes:
        /// each reading goes on the box it overlaps most (at least half of the smaller of the two).
        /// One undo step; nothing is stored when one reading is refused.
        /// </summary>
        /// <param name="source">
        /// The source page, 1 = first.
        /// </param>
        /// <param name="readings">
        /// The readings, boxes in page pixels.
        /// </param>
        /// <param name="readBy">
        /// Who read them and when.
        /// </param>
        /// <returns>
        /// How many boxes got a reading.
        /// </returns>
        /// <exception cref="SheetEditException">
        /// A reading lies on no chip or gate box, two readings lie on one box, a type is not in the
        /// catalogue, or a code is not a position code.
        /// </exception>
        public int SetChipReadings(int source, List<ChipReading> readings, string readBy)
        {
            Netlist test = NetlistReader.Clone(Root);
            List<ReviewBox> boxes = test.ReviewBoxes ?? new List<ReviewBox>();
            int[] taken = new int[boxes.Count];
            try
            {
                for (int r = 0; r < readings.Count; r++)
                {
                    ChipReading g = readings[r];
                    string where = string.Create(CultureInfo.InvariantCulture, $"Reading {r + 1} ({g.Code} {g.Type} at {g.X:0},{g.Y:0})");
                    int best = -1;
                    double bestShare = 0;
                    for (int i = 0; i < boxes.Count; i++)
                    {
                        ReviewBox b = boxes[i];
                        if (b.Source != source || ReviewBoxes.IsText(b.Kind))
                            continue;
                        double w = Math.Min(g.X + g.Width, b.X + b.Width) - Math.Max(g.X, b.X);
                        double h = Math.Min(g.Y + g.Height, b.Y + b.Height) - Math.Max(g.Y, b.Y);
                        if (w <= 0 || h <= 0)
                            continue;
                        double share = w * h / Math.Min(g.Width * g.Height, b.Width * b.Height);
                        if (share > bestShare)
                        {
                            bestShare = share;
                            best = i;
                        }
                    }
                    if (best < 0 || bestShare < 0.5)
                        throw new SheetEditException(where + " lies on no chip or gate box of page " + source.ToString(CultureInfo.InvariantCulture) + ": add the box first.");
                    if (taken[best] != 0)
                        throw new SheetEditException(where + " lies on the same box as reading " + taken[best].ToString(CultureInfo.InvariantCulture) + ".");
                    taken[best] = r + 1;
                    CheckType(g.Type);
                    ReviewBoxes.SetReading(test, best + 1, g.Code, g.Type, readBy, g.Ask);
                }
                ReviewBoxes.Check(test);
            }
            catch (Exception e) when (e is ArgumentException or NetlistException)
            {
                throw new SheetEditException(e.Message);
            }
            Snapshot();
            Root.ReviewBoxes = test.ReviewBoxes;
            Done();
            return readings.Count;
        }

        // a chip type read must be one the catalogue has: a type it lacks is a catalogue file to
        // write from the datasheet first, never a loose name on the box
        private void CheckType(string? type)
        {
            if (string.IsNullOrWhiteSpace(type))
                return;
            if (Catalog == null)
                throw new SheetEditException("No chip catalogue is open, so the type '" + type + "' cannot be checked.");
            if (Catalog.Get(type.Trim()) == null)
                throw new SheetEditException("The chip type '" + type.Trim() + "' is not in the catalogue: add catalog/chips/" + type.Trim() + ".json from its datasheet first.");
        }

        /// <summary>
        /// Adds boxes a later finder pass found on a page that already has boxes (chips drawn side by
        /// side with a chip box), as not checked, in one undo step; no box already there is touched.
        /// </summary>
        /// <param name="boxes">
        /// The new boxes, each with its source page.
        /// </param>
        /// <exception cref="SheetEditException">
        /// A box breaks a rule; nothing is added then.
        /// </exception>
        public void AddFoundReviewBoxes(List<ReviewBox> boxes)
        {
            if (boxes.Count == 0)
                return;
            Netlist test = NetlistReader.Clone(Root);
            test.ReviewBoxes ??= new List<ReviewBox>();
            for (int i = 0; i < boxes.Count; i++)
            {
                boxes[i].State = ReviewState.NotChecked;
                test.ReviewBoxes.Add(boxes[i]);
            }
            try
            {
                ReviewBoxes.Check(test);
            }
            catch (Exception ex) when (ex is ArgumentException or NetlistException)
            {
                throw new SheetEditException(ex.Message);
            }
            Snapshot();
            Root.ReviewBoxes ??= new List<ReviewBox>();
            Root.ReviewBoxes.AddRange(boxes);
            Done();
        }

        /// <summary>
        /// Adds boxes made by the chip finder for one source page, as not checked. A page that
        /// already has review boxes of a kind being added (chip or gate) is refused, so a
        /// person's verdicts are never replaced; boxes of another kind on the page are kept as
        /// they are.
        /// </summary>
        /// <param name="source">
        /// The source page, 1 = first.
        /// </param>
        /// <param name="boxes">
        /// The new boxes (their source is set to <paramref name="source"/>).
        /// </param>
        /// <exception cref="SheetEditException">
        /// The page does not exist or already has review boxes of that kind, or a box breaks a rule.
        /// </exception>
        public void AddReviewBoxes(int source, List<ReviewBox> boxes)
        {
            if (boxes.Count == 0 && HasReviewBoxes(source))
                throw new SheetEditException("Source " + source + " already has review boxes; they are kept.");
            for (int i = 0; i < boxes.Count; i++)
            {
                if (HasReviewBoxes(source, boxes[i].Kind))
                    throw new SheetEditException("Source " + source + " already has " + boxes[i].Kind + " review boxes; they are kept.");
            }
            Netlist test = NetlistReader.Clone(Root);
            test.ReviewBoxes ??= new List<ReviewBox>();
            for (int i = 0; i < boxes.Count; i++)
            {
                boxes[i].Source = source;
                boxes[i].State = ReviewState.NotChecked;
                test.ReviewBoxes.Add(boxes[i]);
            }
            try
            {
                ReviewBoxes.Check(test);
            }
            catch (NetlistException e)
            {
                throw new SheetEditException(e.Message);
            }
            Snapshot();
            Root.ReviewBoxes = test.ReviewBoxes.Count == 0 ? null : test.ReviewBoxes;
            Done();
        }

        /// <summary>
        /// True when a source page has review boxes.
        /// </summary>
        /// <param name="source">
        /// The source page, 1 = first.
        /// </param>
        /// <returns>
        /// True when at least one review box is on that page.
        /// </returns>
        public bool HasReviewBoxes(int source) => HasReviewBoxes(source, null);

        /// <summary>
        /// True when a source page has review boxes of a kind.
        /// </summary>
        /// <param name="source">
        /// The source page, 1 = first.
        /// </param>
        /// <param name="kind">
        /// <c>chip</c> or <c>gate</c>, or null for any kind.
        /// </param>
        /// <returns>
        /// True when at least one such box is on that page.
        /// </returns>
        public bool HasReviewBoxes(int source, string? kind)
        {
            for (int i = 0; Root.ReviewBoxes != null && i < Root.ReviewBoxes.Count; i++)
            {
                if (Root.ReviewBoxes[i].Source == source && (kind == null || Root.ReviewBoxes[i].Kind == kind))
                    return true;
            }
            return false;
        }

        /// <summary>
        /// The box kinds (chip, gate) a source page has no review boxes of yet: the ones a
        /// pre-marking run may still add without touching a verdict.
        /// </summary>
        /// <param name="source">
        /// The source page, 1 = first.
        /// </param>
        /// <returns>
        /// The kinds missing, in the order chip, gate; empty when the page has both.
        /// </returns>
        public List<string> MissingReviewKinds(int source)
        {
            List<string> missing = new();
            if (!HasReviewBoxes(source, ReviewBoxes.KindChip))
                missing.Add(ReviewBoxes.KindChip);
            if (!HasReviewBoxes(source, ReviewBoxes.KindGate))
                missing.Add(ReviewBoxes.KindGate);
            return missing;
        }

        /// <summary>
        /// Runs the two page passes that give pin number boxes a question (the command line's
        /// pin-checks): a number that differs from the same place on the other chips of its type
        /// (<see cref="PinOwners.AskFromSamePlace"/>), and one whose role in the chip file does not fit
        /// where it stands or the label read at it (<see cref="PinOwners.AskFromRoles"/>). Never changes
        /// a number or a verdict; one undo step when anything got a question.
        /// </summary>
        /// <returns>
        /// One line per box that got a question; empty when nothing changed.
        /// </returns>
        /// <exception cref="SheetEditException">
        /// No chip catalogue is loaded.
        /// </exception>
        public List<string> AskPinQuestions()
        {
            // a check, like the box review: allowed in read-only mode too
            if (Catalog == null)
                throw new SheetEditException("No chip catalogue is loaded; the pin roles cannot be read.");
            // run on a copy first, so a run that asks nothing leaves no undo step
            Netlist test = NetlistReader.Clone(Root);
            List<string> lines = PinOwners.AskFromSamePlace(test);
            lines.AddRange(PinOwners.AskFromRoles(test, Catalog));
            if (lines.Count == 0)
                return lines;
            Snapshot();
            lines = PinOwners.AskFromSamePlace(Root);
            lines.AddRange(PinOwners.AskFromRoles(Root, Catalog));
            Done();
            return lines;
        }
    }
}
