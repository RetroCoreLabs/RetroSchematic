//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// The check of the chips stored on a photo of a board's component side: which chip is
    /// picked, its verdict (accepted, rejected, not checked) with the type, code and comment
    /// typed for it, the next chip not checked, taking the boxes not checked off, and the Fix
    /// and Add chip drags (inside the picked box moves it, at a corner sizes it, elsewhere draws
    /// the right box; Add chip draws a box round a chip the finder missed).
    /// </summary>
    /// <remarks>
    /// <para>
    /// One copy for the desktop window and the web page. The window or page it works for gives
    /// it the card, the photo, the typed fields and the places it writes to through
    /// <see cref="IPhotoChipCheckHost"/>.
    /// </para>
    /// </remarks>
    public sealed class PhotoChipCheck
    {
        private readonly IPhotoChipCheckHost _host;

        /// <summary>
        /// Makes the check for a window or page.
        /// </summary>
        /// <param name="host">
        /// The window or page.
        /// </param>
        public PhotoChipCheck(IPhotoChipCheckHost host)
        {
            _host = host;
        }

        /// <summary>
        /// Gets or sets the chip picked on the photo, -1 for none.
        /// </summary>
        public int Picked { get; set; } = -1;

        /// <summary>
        /// The count of chips stored on a photo and how many are not checked, accepted and rejected.
        /// </summary>
        /// <param name="photo">
        /// The photo.
        /// </param>
        /// <returns>
        /// The sentence, such as <c>62 chips: 3 not checked, 58 accepted, 1 rejected.</c>
        /// </returns>
        public static string Counts(BoardPhoto photo)
        {
            int all = photo.Chips?.Count ?? 0, left = 0, accepted = 0, rejected = 0;
            for (int i = 0; i < all; i++)
            {
                ReviewState st = photo.Chips![i].State;
                left += st == ReviewState.NotChecked ? 1 : 0;
                accepted += st == ReviewState.Accepted ? 1 : 0;
                rejected += st == ReviewState.Rejected ? 1 : 0;
            }
            return all + " chips: " + left + " not checked, " + accepted + " accepted, " + rejected + " rejected.";
        }

        /// <summary>
        /// The line that names the picked chip: its number, position, the cells it covers and its verdict.
        /// </summary>
        /// <param name="index">
        /// The chip, 0 = first.
        /// </param>
        /// <param name="c">
        /// The chip.
        /// </param>
        /// <returns>
        /// The line.
        /// </returns>
        public static string ChipLine(int index, PhotoChip c)
            => "Chip " + (index + 1) + " at " + (c.Code ?? "?") + (c.Cells != null && c.Cells != c.Code ? " (covers " + c.Cells + ")" : "") + ": " + ReviewBoxes.Word(c.State);

        /// <summary>
        /// The line that says what type the chip is, how sure that is, and what the drawing has at its cells.
        /// </summary>
        /// <param name="row">
        /// The chip compared with the drawing.
        /// </param>
        /// <returns>
        /// The line.
        /// </returns>
        public static string MatchLine(PhotoCheckRow row)
            => (row.Type.Length == 0 ? "Type unknown" : row.Type + (row.TypeFromPrint ? " (read off the print, not confirmed)" : " (confirmed)"))
                + (row.Title.Length > 0 ? ": " + row.Title : "") + ". Drawing: " + (row.Drawing.Length == 0 ? "no chip at these cells" : row.Drawing) + ".";

        /// <summary>
        /// The warning when the photo shows another chip than the drawing has at that place.
        /// </summary>
        /// <param name="row">
        /// The chip compared with the drawing.
        /// </param>
        /// <returns>
        /// The warning, or empty when the two do not differ.
        /// </returns>
        public static string WarningLine(PhotoCheckRow row)
            => row.Match == PhotoMatch.Differs ? "DIFFERS: the photo shows " + row.Type + ", the drawing has " + row.Drawing + " at this place." : "";

        /// <summary>
        /// The heading over the picked chip in the Details panel.
        /// </summary>
        /// <param name="index">
        /// The chip, 0 = first.
        /// </param>
        /// <param name="c">
        /// The chip.
        /// </param>
        /// <returns>
        /// The heading.
        /// </returns>
        public static string DetailsTitle(int index, PhotoChip c) => "Photo chip " + (index + 1) + " at " + (c.Code ?? "?");

        /// <summary>
        /// The picked chip for the Details panel, as a picked chip on the drawing is shown: where it
        /// is, the print read, the type, what the catalogue says the type is, and the drawn part at
        /// that place.
        /// </summary>
        /// <param name="c">
        /// The chip.
        /// </param>
        /// <param name="row">
        /// The chip compared with the drawing.
        /// </param>
        /// <returns>
        /// The lines of text.
        /// </returns>
        public static string DetailsBody(PhotoChip c, PhotoCheckRow row)
        {
            System.Text.StringBuilder sb = new();
            sb.Append("Position: ").Append(c.Code ?? "?").Append('\n');
            sb.Append("Verdict: ").Append(ReviewBoxes.Word(c.State)).Append('\n');
            sb.Append("Type confirmed: ").Append(c.Type ?? "none yet").Append('\n');
            if (c.Print != null)
                sb.Append("Print on the chip: ").Append(c.Print).Append("\n  read by ").Append(c.PrintBy ?? "?").Append('\n');
            if (c.Cells != null)
                sb.Append("Covers the cells: ").Append(c.Cells).Append('\n');
            if (row.Type.Length > 0)
                sb.Append('\n').Append(row.Type).Append(": ").Append(row.Title.Length > 0 ? row.Title : "not in the chip catalogue").Append('\n');
            sb.Append("\nOn the drawing at these cells: ").Append(row.Drawing.Length == 0 ? "no chip read yet" : row.Drawing).Append('\n');
            sb.Append("Photo against drawing: ").Append(PhotoCheck.Word(row.Match)).Append('\n');
            sb.Append("\nBox on the photo: ").Append(c.X).Append(", ").Append(c.Y).Append(", ").Append(c.Width).Append(" x ").Append(c.Height).Append(" px");
            if (c.Comment != null)
                sb.Append("\nComment: ").Append(c.Comment);
            return sb.ToString();
        }

        /// <summary>
        /// The rows of the check list: the photo's chips after the filter, each compared with the drawing.
        /// </summary>
        /// <param name="root">
        /// The card.
        /// </param>
        /// <param name="index">
        /// The photo's place in the card's photo list.
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue, or null.
        /// </param>
        /// <param name="filter">
        /// One of all, not checked, accepted, rejected, fixed, added.
        /// </param>
        /// <param name="hide">
        /// True to leave the accepted chips out.
        /// </param>
        /// <param name="picked">
        /// The chip picked, 0 = first; -1 for none.
        /// </param>
        /// <param name="pick">
        /// Gets the row of the picked chip, or null when it is filtered out or none is picked.
        /// </param>
        /// <returns>
        /// The rows.
        /// </returns>
        public static List<PhotoChipRow> Rows(Netlist root, int index, ChipCatalog? catalog, string filter, bool hide, int picked, out PhotoChipRow? pick)
        {
            List<PhotoChipRow> rows = new();
            pick = null;
            List<PhotoCheckRow> check = PhotoCheck.Compare(root, index, catalog);
            for (int i = 0; i < check.Count; i++)
            {
                PhotoChip c = check[i].Chip;
                string word = ReviewBoxes.Word(c.State).Replace('-', ' ');
                if ((filter != "all" && word != filter) || (hide && c.State == ReviewState.Accepted))
                    continue;
                string code = c.Code ?? "";
                string key = code.Length > 1 && char.IsLetter(code[^1]) ? code[^1] + code.Substring(0, code.Length - 1).PadLeft(3) : code;
                PhotoCheckRow k = check[i];
                PhotoChipRow r = new()
                {
                    Chip = i + 1,
                    Code = code,
                    CodeKey = key,
                    Cells = c.Cells ?? "",
                    Type = k.Type + (k.TypeFromPrint ? "?" : ""),
                    Title = k.Title,
                    Drawing = k.Drawing,
                    Match = PhotoCheck.Word(k.Match),
                    Print = c.Print ?? "",
                    State = word,
                    Comment = c.Comment ?? "",
                };
                rows.Add(r);
                if (i == picked)
                    pick = r;
            }
            return rows;
        }

        /// <summary>
        /// The chips stored on a photo as marks, each labelled with its position and its confirmed
        /// type; rejected chips are left out, and the picked one is marked as picked.
        /// </summary>
        /// <param name="stored">
        /// The photo's chips.
        /// </param>
        /// <param name="pickedCode">
        /// The position to mark as picked; empty marks the chip picked in the check.
        /// </param>
        /// <returns>
        /// The marks.
        /// </returns>
        public List<FindMark> StoredMarks(List<PhotoChip> stored, string pickedCode)
        {
            List<FindMark> marks = new();
            for (int i = 0; i < stored.Count; i++)
            {
                PhotoChip c = stored[i];
                if (c.State == ReviewState.Rejected)
                    continue;
                // on the photo only the position and the confirmed type: the print is long and would cover
                // the chips beside it; it is in the check list and in Details
                string label = (c.Code ?? "?") + (c.Type != null ? " " + c.Type : "");
                marks.Add(new FindMark { Id = i + 1, X = c.X, Y = c.Y, Width = c.Width, Height = c.Height, Label = label, Sure = c.State != ReviewState.NotChecked, Picked = (pickedCode.Length > 0 && c.Code == pickedCode) || (pickedCode.Length == 0 && i == Picked) });
            }
            return marks;
        }

        private SheetSession? Session => _host.Session;

        private (int Index, BoardPhoto? Photo) FrontPhoto() => (_host.CheckPhotoIndex, _host.CheckPhoto);

        // the smallest box a drag may leave, in photo pixels
        private const double MinPhotoBox = 8;

        // armed by Fix for the picked chip; armed by Add chip for a new one
        /// <summary>
        /// Gets or sets a value indicating whether a drag on the photo fixes the picked chip's box.
        /// </summary>
        public bool FixArmed { get; set; }

        /// <summary>
        /// Gets or sets a value indicating whether a drag on the photo draws the box of a new chip.
        /// </summary>
        public bool AddArmed { get; set; }

        // the drag going on: "", "move", "size" or "draw"; where it started (for size: the corner
        // that stays), the box before it, the box now
        private string _photoDragMode = "";
        private GridPoint _photoDragFrom;
        private (double X, double Y, double W, double H) _photoDragOriginal;
        private (double X, double Y, double W, double H) _photoDragNow;

        /// <summary>
        /// True while a drag on the front photo fixes or draws a chip box.
        /// </summary>
        public bool Dragging => _photoDragMode.Length > 0;

        /// <summary>
        /// Arms Fix for the chip picked on the photo, as the Fix button does: the next drag on the
        /// photo moves, sizes or redraws its box.
        /// </summary>
        public void ArmFix()
        {
            if (Picked < 0)
            {
                _host.CheckSay("Pick a chip on the photo or in the list first.");
                return;
            }
            FixArmed = true;
            AddArmed = false;
            _host.CheckSay("Drag on the photo: inside the box moves it, at a corner sizes it, elsewhere draws the right box.");
        }

        /// <summary>
        /// Arms Add chip, as the button does: the next drag on the photo draws a new chip box.
        /// </summary>
        public void ArmAdd()
        {
            if (!_host.CheckOpen)
                return;
            AddArmed = true;
            FixArmed = false;
            _host.CheckSay("Drag a box round the chip the finder missed, edge to edge of its body.");
        }

        /// <summary>
        /// Starts a drag on the front photo; false when neither Fix nor Add chip is armed (the drag
        /// then moves the view).
        /// </summary>
        /// <param name="p">
        /// The photo point.
        /// </param>
        /// <returns>
        /// True when the check takes the drag.
        /// </returns>
        public bool StartDrag(GridPoint p)
        {
            _photoDragMode = "";
            if (!_host.CheckOpen)
                return false;
            if (AddArmed)
            {
                _photoDragFrom = p;
                _photoDragNow = (p.X, p.Y, 0, 0);
                _photoDragMode = "draw";
                return true;
            }
            (_, BoardPhoto? photo) = FrontPhoto();
            if (!FixArmed || photo?.Chips == null || Picked < 0 || Picked >= photo.Chips.Count)
                return false;
            PhotoChip c = photo.Chips[Picked];
            _photoDragFrom = p;
            _photoDragOriginal = (c.X, c.Y, c.Width, c.Height);
            _photoDragNow = _photoDragOriginal;
            double near = ImageView.HandleSize / Math.Max(1e-9, _host.ScreenPerPixel);
            double[] cx = { c.X, c.X + c.Width, c.X + c.Width, c.X };
            double[] cy = { c.Y, c.Y, c.Y + c.Height, c.Y + c.Height };
            for (int n = 0; n < 4; n++)
            {
                if (Math.Abs(cx[n] - p.X) <= near && Math.Abs(cy[n] - p.Y) <= near)
                {
                    // the corner across from the one pressed stays where it is
                    _photoDragMode = "size";
                    _photoDragFrom = new GridPoint(cx[(n + 2) % 4], cy[(n + 2) % 4]);
                    return true;
                }
            }
            bool inside = p.X >= c.X && p.X <= c.X + c.Width && p.Y >= c.Y && p.Y <= c.Y + c.Height;
            _photoDragMode = inside ? "move" : "draw";
            return true;
        }

        /// <summary>
        /// Moves the drag to a photo point; the box is drawn where it is now.
        /// </summary>
        /// <param name="p">
        /// The photo point.
        /// </param>
        public void MoveDrag(GridPoint p)
        {
            if (_photoDragMode.Length == 0)
                return;
            if (_photoDragMode == "move")
            {
                _photoDragNow = (_photoDragOriginal.X + (p.X - _photoDragFrom.X), _photoDragOriginal.Y + (p.Y - _photoDragFrom.Y), _photoDragOriginal.W, _photoDragOriginal.H);
            }
            else
            {
                // draw and size: the box between the fixed point and the mouse
                _photoDragNow = (Math.Min(_photoDragFrom.X, p.X), Math.Min(_photoDragFrom.Y, p.Y), Math.Abs(p.X - _photoDragFrom.X), Math.Abs(p.Y - _photoDragFrom.Y));
            }
            ShowDragBox();
        }

        /// <summary>
        /// Ends the drag: Fix stores the box as the fixed box of the picked chip, Add chip stores a
        /// new chip (verdict "added") and picks it.
        /// </summary>
        public void EndDrag()
        {
            string mode = _photoDragMode;
            _photoDragMode = "";
            if (mode.Length == 0)
                return;
            (double x, double y, double w, double h) = _photoDragNow;
            if (w < MinPhotoBox || h < MinPhotoBox)
            {
                _host.CheckSay("The box is too small; drag a larger box.");
                _host.CheckRedraw();
                return;
            }
            StoreBox(Math.Round(x), Math.Round(y), Math.Round(w), Math.Round(h));
        }

        /// <summary>
        /// Stores a box on the front photo: for the picked chip when Fix is armed (verdict "fixed"),
        /// else as a new chip when Add chip is armed (verdict "added"), as the end of a drag does.
        /// </summary>
        /// <param name="x">
        /// Left, photo pixels.
        /// </param>
        /// <param name="y">
        /// Top, photo pixels.
        /// </param>
        /// <param name="w">
        /// Width, photo pixels.
        /// </param>
        /// <param name="h">
        /// Height, photo pixels.
        /// </param>
        /// <returns>
        /// The chip number stored (1 first), or 0 when nothing was stored.
        /// </returns>
        public int StoreBox(double x, double y, double w, double h)
        {
            (int index, BoardPhoto? photo) = FrontPhoto();
            if (Session == null || photo == null || (!FixArmed && !AddArmed))
                return 0;
            bool add = AddArmed;
            int chip = add ? photo.Chips?.Count ?? 0 : Picked;
            if (chip < 0)
                return 0;
            // the position the grid gives the new box, and the cells it covers
            string? cells = _host.CellsUnder(x, y, w, h);
            string? code = null;
            if (_host.Template != null && _host.Corners != null)
            {
                GridPoint mm = PcbGrid.FromPhoto(_host.Corners, _host.Template.Size, false, _host.Scale, new GridPoint(x + (w / 2), y + (h / 2)));
                code = PhotoCut.CodeAt(_host.Template, Session.Editor.Root.Pcb, mm);
            }
            // a code a person confirmed stays; a grid code follows the box
            PhotoChip? old = add ? null : photo.Chips![chip];
            if (old != null && old.State == ReviewState.Accepted)
                code = null;
            try
            {
                Session.Editor.SetPhotoChip(index, chip, new PhotoChip
                {
                    X = (int)x,
                    Y = (int)y,
                    Width = (int)w,
                    Height = (int)h,
                    Code = code,
                    Cells = cells,
                    Comment = _host.CommentText.Trim(),
                }, add ? null : ReviewState.Fixed);
            }
            catch (SheetEditException ex)
            {
                _host.CheckSay(ex.Message);
                return 0;
            }
            // as in the chip-box check on Original: the box stays picked and Fix stays on, since one drag
            // per corner or edge is normal; Accept, Next or picking another chip ends it (Ronny, 2026-12-12)
            FixArmed = !add;
            AddArmed = false;
            _host.CheckChanged();
            _host.CheckSay((add ? "Chip " + (chip + 1).ToString(CultureInfo.InvariantCulture) + " added at " : "Chip " + (chip + 1).ToString(CultureInfo.InvariantCulture) + " fixed at ")
                + (code ?? old?.Code ?? "?") + (add ? "" : ". Drag again to change it; Accept or Next when it is right") + ". Ctrl+S saves.");
            Pick(chip);
            return chip + 1;
        }

        // the stored boxes with the one being dragged in its place (or added), drawn as picked
        private void ShowDragBox()
        {
            List<FindMark> marks = new();
            IReadOnlyList<FindMark>? now = _host.Marks;
            (double x, double y, double w, double h) = _photoDragNow;
            FindMark dragged = new() { Id = AddArmed ? 0 : Picked + 1, X = x, Y = y, Width = w, Height = h, Label = AddArmed ? "new chip" : "fixing", Sure = false, Picked = true };
            for (int i = 0; now != null && i < now.Count; i++)
            {
                if (!AddArmed && now[i].Id == Picked + 1)
                    continue;
                marks.Add(now[i]);
            }
            marks.Add(dragged);
            _host.ShowMarks(marks);
        }

        // picks the smallest stored chip under a point of the front photo
        /// <summary>
        /// Picks the smallest stored chip under a point of the photo.
        /// </summary>
        /// <param name="p">
        /// The point, in photo pixels.
        /// </param>
        /// <returns>
        /// True when a chip is there.
        /// </returns>
        public bool PickAt(GridPoint p)
        {
            (_, BoardPhoto? photo) = FrontPhoto();
            if (photo?.Chips == null)
                return false;
            int best = -1;
            long bestArea = long.MaxValue;
            for (int i = 0; i < photo.Chips.Count; i++)
            {
                PhotoChip c = photo.Chips[i];
                long area = (long)c.Width * c.Height;
                if (p.X >= c.X && p.X <= c.X + c.Width && p.Y >= c.Y && p.Y <= c.Y + c.Height && area < bestArea)
                {
                    best = i;
                    bestArea = area;
                }
            }
            if (best < 0)
                return false;
            Pick(best);
            return true;
        }

        // picks one stored chip of the front photo: the bar shows it, the photo marks it
        /// <summary>
        /// Picks one stored chip of the photo, or none: what was typed for the chip before is kept first.
        /// </summary>
        /// <param name="index">
        /// The chip, 0 = first; -1 for none.
        /// </param>
        public void Pick(int index)
        {
            KeepEdits();
            (_, BoardPhoto? photo) = FrontPhoto();
            int now = photo?.Chips != null && index >= 0 && index < photo.Chips.Count ? index : -1;
            // Fix stays on for the chip being fixed, and ends when another chip is picked
            if (now != Picked)
                FixArmed = false;
            Picked = now;
            _host.CheckBar();
            _host.CheckRedraw();
        }

        // zooms the front photo on the picked chip
        /// <summary>
        /// Zooms the photo on the picked chip.
        /// </summary>
        public void Zoom()
        {
            (_, BoardPhoto? photo) = FrontPhoto();
            if (photo?.Chips == null || Picked < 0)
                return;
            PhotoChip c = photo.Chips[Picked];
            _host.ZoomTo(c.X, c.Y, c.Width, c.Height);
        }

        /// <summary>
        /// Gives the picked chip its verdict, with the type, code and comment typed for it, and goes on to the next chip not checked.
        /// </summary>
        /// <param name="state">
        /// Accepted, rejected, or not checked again.
        /// </param>
        public void SetState(ReviewState state)
        {
            (int index, BoardPhoto? photo) = FrontPhoto();
            if (Session == null || photo?.Chips == null || Picked < 0)
                return;
            string type = _host.TypeText.Trim();
            string code = _host.CodeText.Trim();
            try
            {
                Session.Editor.SetPhotoChip(index, Picked, new PhotoChip { Type = state == ReviewState.Accepted && type.Length > 0 ? type : null, Code = state == ReviewState.Accepted && code.Length > 0 ? code : null, Comment = _host.CommentText.Trim() }, state);
            }
            catch (SheetEditException ex)
            {
                _host.CheckSay(ex.Message);
                return;
            }
            Shown = -1;
            _host.CheckChanged();
            if (state == ReviewState.NotChecked)
                Pick(Picked);
            else
            {
                // the photo follows to the next chip, as a pick in the list does (Ronny, 2026-12-14:
                // Reject went on in the list but the photo stayed where it was)
                Next();
                Zoom();
            }
        }

        // the chip the panel shows and the texts it was filled with (-1: none)
        /// <summary>
        /// Gets or sets the chip the fields were last filled for, -1 for none.
        /// </summary>
        public int Shown { get; set; } = -1;

        /// <summary>
        /// Gets or sets the type the fields were filled with.
        /// </summary>
        public string? ShownType { get; set; }

        /// <summary>
        /// Gets or sets the code the fields were filled with.
        /// </summary>
        public string? ShownCode { get; set; }

        /// <summary>
        /// Gets or sets the comment the fields were filled with.
        /// </summary>
        public string? ShownComment { get; set; }

        // a code, type or comment typed into the panel is stored on the chip when the person moves on
        // (Next, another chip, Save, leaving the box) without a verdict; the verdict stays as it was.
        // Before, only Accept stored them and Next threw them away (Ronny lost his edits, 2026-12-14)
        /// <summary>
        /// Stores a type, code or comment typed for the chip shown when it differs from what the fields were filled with; the verdict stays.
        /// </summary>
        public void KeepEdits()
        {
            (int index, BoardPhoto? photo) = FrontPhoto();
            int chip = Shown;
            if (Session == null || photo?.Chips == null || chip < 0 || chip >= photo.Chips.Count)
                return;
            string type = _host.TypeText.Trim();
            string code = _host.CodeText.Trim();
            string comment = _host.CommentText.Trim();
            bool typeChanged = type != (ShownType ?? "").Trim();
            bool codeChanged = code != (ShownCode ?? "").Trim();
            bool commentChanged = comment != (ShownComment ?? "").Trim();
            if (!typeChanged && !codeChanged && !commentChanged)
                return;
            // null keeps the stored value, empty removes it
            Session.Editor.SetPhotoChip(index, chip, new PhotoChip { Type = typeChanged ? type : null, Code = codeChanged ? code : null, Comment = commentChanged ? comment : null }, null);
            ShownType = _host.TypeText;
            ShownCode = _host.CodeText;
            ShownComment = _host.CommentText;
            _host.CheckChanged();
            _host.CheckSay("Kept what was typed for chip " + (chip + 1).ToString(System.Globalization.CultureInfo.InvariantCulture) + " (its verdict is unchanged). Ctrl+Z takes it back.");
        }

        // the next chip not checked after the one picked, round to the start
        /// <summary>
        /// Picks the next chip not checked after the one picked, round to the start; none when all are checked.
        /// </summary>
        public void Next()
        {
            (_, BoardPhoto? photo) = FrontPhoto();
            int all = photo?.Chips?.Count ?? 0;
            for (int k = 1; k <= all; k++)
            {
                int i = (Picked + k + all) % all;
                if (photo!.Chips![i].State == ReviewState.NotChecked)
                {
                    Pick(i);
                    return;
                }
            }
            Pick(-1);
        }

        // the finder's boxes that miss the chips (card 1056: all 15 on bare board, Ronny 2026-12-12) are
        // taken off so the person starts clean with Add chip; decided chips stay
        /// <summary>
        /// Takes the boxes not checked off the photo; decided chips stay. One undo step.
        /// </summary>
        public void Clear()
        {
            (int index, BoardPhoto? photo) = FrontPhoto();
            if (index < 0 || photo == null || Session == null)
                return;
            int before = photo.Chips?.Count ?? 0;
            Session.Editor.StorePhotoChips(index, new List<PhotoChip>());
            int gone = before - (Session.Editor.Root.Photos![index].Chips?.Count ?? 0);
            _host.CheckChanged();
            Pick(-1);
            _host.CheckRedraw();
            _host.CheckSay("Removed " + gone.ToString(System.Globalization.CultureInfo.InvariantCulture) + " boxes not checked from this photo; Add chip draws the chips. Ctrl+Z takes it back, Ctrl+S saves.");
        }
    }
}
