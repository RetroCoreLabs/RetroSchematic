//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    /// <summary>
    /// The chip grid on the board photos (the sheet's "pcb" section and each photo's corners).
    /// Every change needs edit mode and can be undone.
    /// </summary>
    public sealed partial class SheetEditor
    {
        /// <summary>
        /// Sets the pcb section (board type, rows, boxes), or null to remove it.
        /// </summary>
        /// <param name="pcb">
        /// The section.
        /// </param>
        public void SetPcb(PcbLayout? pcb)
        {
            CheckWritable();
            for (int i = 0; pcb?.Rows != null && i < pcb.Rows.Count; i++)
            {
                if (pcb.Rows[i].ToMm <= pcb.Rows[i].FromMm)
                    throw new SheetEditException("Row " + pcb.Rows[i].Name + " ends before it starts.");
            }
            Snapshot();
            Root.Pcb = pcb;
            Done();
        }

        /// <summary>
        /// Sets a chip's box by hand (it then wins over the grid cell), replacing an older one.
        /// </summary>
        /// <param name="box">
        /// The box, mm on the component side.
        /// </param>
        public void SetChipBox(ChipBox box)
        {
            CheckWritable();
            if (string.IsNullOrWhiteSpace(box.Ref))
                throw new SheetEditException("A chip box needs the part's position, such as 13D.");
            if (box.WidthMm <= 0 || box.HeightMm <= 0)
                throw new SheetEditException("A chip box needs a width and a height above 0.");
            Snapshot();
            Root.Pcb ??= new PcbLayout();
            Root.Pcb.Boxes ??= new List<ChipBox>();
            int at = IndexOfBox(box.Ref);
            if (at < 0)
                Root.Pcb.Boxes.Add(box);
            else
                Root.Pcb.Boxes[at] = box;
            Done();
        }

        /// <summary>
        /// Removes a chip's hand-set box; the grid cell is used again.
        /// </summary>
        /// <param name="reference">
        /// The part's position.
        /// </param>
        public void RemoveChipBox(string reference)
        {
            CheckWritable();
            int at = IndexOfBox(reference);
            if (at < 0)
                throw new SheetEditException("Part " + reference + " has no box set by hand.");
            Snapshot();
            Root.Pcb!.Boxes!.RemoveAt(at);
            if (Root.Pcb.Boxes.Count == 0)
                Root.Pcb.Boxes = null;
            Done();
        }

        /// <summary>
        /// Sets where the board's four corners are in a photo, or null to let the viewer find
        /// them again.
        /// </summary>
        /// <param name="index">
        /// The photo, 0 first.
        /// </param>
        /// <param name="corners">
        /// Top left, top right, bottom right, bottom left, in the photo's pixels; or null.
        /// </param>
        public void SetPhotoCorners(int index, IReadOnlyList<GridPoint>? corners)
        {
            CheckWritable();
            if (Root.Photos == null || index < 0 || index >= Root.Photos.Count)
                throw new SheetEditException("There is no photo " + (index + 1) + ".");
            if (corners != null && corners.Count != 4)
                throw new SheetEditException("A board outline has four corners.");
            Snapshot();
            if (corners == null)
            {
                Root.Photos[index].Corners = null;
            }
            else
            {
                List<PhotoPoint> list = new();
                for (int i = 0; i < 4; i++)
                    list.Add(new PhotoPoint { X = Math.Round(corners[i].X, 1), Y = Math.Round(corners[i].Y, 1) });
                Root.Photos[index].Corners = list;
            }
            Done();
        }

        /// <summary>
        /// Sets this sheet's correction of where the gold fingers are (finger 0's centre and the
        /// spacing, mm), or null to use the board type's numbers again.
        /// </summary>
        /// <param name="adjust">
        /// The correction, or null.
        /// </param>
        public void SetFingerAdjust(FingerAdjust? adjust)
        {
            CheckWritable();
            if (adjust?.PitchMm is double p && p <= 0)
                throw new SheetEditException("The finger spacing must be more than 0 mm.");
            Snapshot();
            if (adjust == null || (adjust.FirstCentreMm == null && adjust.PitchMm == null))
            {
                if (Root.Pcb != null)
                    Root.Pcb.Fingers = null;
            }
            else
            {
                Root.Pcb ??= new PcbLayout();
                Root.Pcb.Fingers = adjust;
            }
            Done();
        }

        /// <summary>
        /// Puts the chips the finder found on a photo into the sheet, keeping every chip a person
        /// has already decided on (any state but not checked) and replacing only the unchecked ones.
        /// </summary>
        /// <param name="index">
        /// The photo, 0 first.
        /// </param>
        /// <param name="found">
        /// The chips found, not checked.
        /// </param>
        /// <returns>
        /// How many new chips were stored (found ones lying mostly inside a decided chip are left out).
        /// </returns>
        public int StorePhotoChips(int index, IReadOnlyList<PhotoChip> found)
        {
            // a check of the photo, like the box review: allowed in read-only mode too (SetReviewBox)
            BoardPhoto p = PhotoAt(index);
            Snapshot();
            List<PhotoChip> keep = new();
            for (int i = 0; p.Chips != null && i < p.Chips.Count; i++)
            {
                if (p.Chips[i].State != ReviewState.NotChecked)
                    keep.Add(p.Chips[i]);
            }
            int decided = keep.Count;
            for (int i = 0; i < found.Count; i++)
            {
                bool covered = false;
                for (int k = 0; k < decided && !covered; k++)
                    covered = Overlap(found[i], keep[k]) * 2 > found[i].Width * found[i].Height;
                if (covered)
                    continue;
                // the print read on an unchecked chip that is found again is kept: the new box gets
                // the print of an old unchecked one it lies mostly inside, unless that print was
                // read off a box holding two chips ("A | B"), which belongs to neither half alone
                for (int k = 0; p.Chips != null && k < p.Chips.Count && found[i].Print == null; k++)
                {
                    PhotoChip old = p.Chips[k];
                    if (old.State == ReviewState.NotChecked && old.Print != null && !old.Print.Contains('|', StringComparison.Ordinal)
                        && Overlap(found[i], old) * 2 > found[i].Width * found[i].Height)
                    {
                        found[i].Print = old.Print;
                        found[i].PrintBy = old.PrintBy;
                    }
                }
                keep.Add(found[i]);
            }
            // an empty list, not null: null means nobody looked at the photo yet, and the window then
            // shows the finder's guesses again (card 1056 after Clear unchecked, Ronny 2026-12-13)
            p.Chips = keep;
            Done();
            return keep.Count - decided;
        }

        /// <summary>
        /// Changes one chip of a photo: any value given replaces the stored one (an empty text
        /// removes it); the box is changed only when all four numbers are given.
        /// </summary>
        /// <param name="index">
        /// The photo, 0 first.
        /// </param>
        /// <param name="chip">
        /// The chip, 0 first; the count of the photo's chips adds a new one (state added).
        /// </param>
        /// <param name="change">
        /// The values to set; null fields are left as they are (its State is not used).
        /// </param>
        /// <param name="state">
        /// The new verdict, or null to keep it (a new chip is always added).
        /// </param>
        public void SetPhotoChip(int index, int chip, PhotoChip change, ReviewState? state)
        {
            // a check of the photo, like the box review: allowed in read-only mode too (SetReviewBox)
            BoardPhoto p = PhotoAt(index);
            int count = p.Chips?.Count ?? 0;
            if (chip < 0 || chip > count)
                throw new SheetEditException("Photo " + (index + 1) + " has no chip " + (chip + 1) + ".");
            if (chip == count && (change.Width <= 0 || change.Height <= 0))
                throw new SheetEditException("A new chip needs its box: x, y, width and height.");
            Snapshot();
            p.Chips ??= new List<PhotoChip>();
            if (chip == count)
                p.Chips.Add(new PhotoChip { State = ReviewState.Added });
            PhotoChip c = p.Chips[chip];
            if (change.Width > 0 && change.Height > 0)
            {
                c.X = change.X;
                c.Y = change.Y;
                c.Width = change.Width;
                c.Height = change.Height;
            }
            c.Code = Text(change.Code, c.Code);
            c.Cells = Text(change.Cells, c.Cells);
            c.Type = Text(change.Type, c.Type);
            c.Print = Text(change.Print, c.Print);
            c.PrintBy = Text(change.PrintBy, c.PrintBy);
            c.Comment = Text(change.Comment, c.Comment);
            if (state is ReviewState st && chip < count)
                c.State = st;
            Done();
        }

        // null keeps the old value, empty removes it
        private static string? Text(string? given, string? old) => given == null ? old : given.Length == 0 ? null : given;

        private BoardPhoto PhotoAt(int index)
        {
            if (Root.Photos == null || index < 0 || index >= Root.Photos.Count)
                throw new SheetEditException("There is no photo " + (index + 1) + ".");
            return Root.Photos[index];
        }

        // the pixels two boxes share
        private static long Overlap(PhotoChip a, PhotoChip b)
        {
            long w = Math.Min(a.X + a.Width, b.X + b.Width) - Math.Max(a.X, b.X);
            long h = Math.Min(a.Y + a.Height, b.Y + b.Height) - Math.Max(a.Y, b.Y);
            return w <= 0 || h <= 0 ? 0 : w * h;
        }

        private int IndexOfBox(string reference)
        {
            for (int i = 0; Root.Pcb?.Boxes != null && i < Root.Pcb.Boxes.Count; i++)
            {
                if (string.Equals(Root.Pcb.Boxes[i].Ref, reference, StringComparison.OrdinalIgnoreCase))
                    return i;
            }
            return -1;
        }
    }
}
