//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using Avalonia.Interactivity;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// Fix and Add chip in the chip check on the PCB front photo, as in the chip-box check on the
    /// drawing: Fix arms a drag on the photo (inside the picked box moves it, at a corner sizes it,
    /// elsewhere draws the right box); Add chip arms a drag that draws a box round a chip the finder
    /// missed.
    /// </summary>
    public partial class MainWindow
    {
        // the smallest box a drag may leave, in photo pixels
        private const double MinPhotoBox = 8;

        // armed by Fix for the picked chip; armed by Add chip for a new one
        private bool _photoFixArmed;
        private bool _photoAddArmed;

        // the drag going on: "", "move", "size" or "draw"; where it started (for size: the corner
        // that stays), the box before it, the box now
        private string _photoDragMode = "";
        private GridPoint _photoDragFrom;
        private (double X, double Y, double W, double H) _photoDragOriginal;
        private (double X, double Y, double W, double H) _photoDragNow;

        /// <summary>
        /// True while a drag on the front photo fixes or draws a chip box.
        /// </summary>
        public bool PhotoDragging => _photoDragMode.Length > 0;

        /// <summary>
        /// Arms Fix for the chip picked on the photo, as the Fix button does: the next drag on the
        /// photo moves, sizes or redraws its box.
        /// </summary>
        public void ArmPhotoFix()
        {
            if (_photoChipPicked < 0)
            {
                StatusText.Text = "Pick a chip on the photo or in the list first.";
                return;
            }
            _photoFixArmed = true;
            _photoAddArmed = false;
            StatusText.Text = "Drag on the photo: inside the box moves it, at a corner sizes it, elsewhere draws the right box.";
        }

        /// <summary>
        /// Arms Add chip, as the button does: the next drag on the photo draws a new chip box.
        /// </summary>
        public void ArmPhotoAdd()
        {
            if (!PhotoCheckPanel.IsVisible)
                return;
            _photoAddArmed = true;
            _photoFixArmed = false;
            StatusText.Text = "Drag a box round the chip the finder missed, edge to edge of its body.";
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
        public bool StartPhotoDrag(GridPoint p)
        {
            _photoDragMode = "";
            if (!PhotoCheckPanel.IsVisible)
                return false;
            if (_photoAddArmed)
            {
                _photoDragFrom = p;
                _photoDragNow = (p.X, p.Y, 0, 0);
                _photoDragMode = "draw";
                return true;
            }
            (_, BoardPhoto? photo) = FrontPhoto();
            if (!_photoFixArmed || photo?.Chips == null || _photoChipPicked < 0 || _photoChipPicked >= photo.Chips.Count)
                return false;
            PhotoChip c = photo.Chips[_photoChipPicked];
            _photoDragFrom = p;
            _photoDragOriginal = (c.X, c.Y, c.Width, c.Height);
            _photoDragNow = _photoDragOriginal;
            double near = ImageView.HandleSize / Math.Max(1e-9, FrontView.ScreenPerPixel);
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
        public void MovePhotoDrag(GridPoint p)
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
            ShowPhotoDragBox();
        }

        /// <summary>
        /// Ends the drag: Fix stores the box as the fixed box of the picked chip, Add chip stores a
        /// new chip (verdict "added") and picks it.
        /// </summary>
        public void EndPhotoDrag()
        {
            string mode = _photoDragMode;
            _photoDragMode = "";
            if (mode.Length == 0)
                return;
            (double x, double y, double w, double h) = _photoDragNow;
            if (w < MinPhotoBox || h < MinPhotoBox)
            {
                StatusText.Text = "The box is too small; drag a larger box.";
                RefreshPcb();
                return;
            }
            StorePhotoBox(Math.Round(x), Math.Round(y), Math.Round(w), Math.Round(h));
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
        public int StorePhotoBox(double x, double y, double w, double h)
        {
            (int index, BoardPhoto? photo) = FrontPhoto();
            if (_session == null || photo == null || (!_photoFixArmed && !_photoAddArmed))
                return 0;
            bool add = _photoAddArmed;
            int chip = add ? photo.Chips?.Count ?? 0 : _photoChipPicked;
            if (chip < 0)
                return 0;
            // the position the grid gives the new box, and the cells it covers
            string? cells = CellsUnder(x, y, w, h);
            string? code = null;
            if (_pcbTemplate != null && _frontCorners != null)
            {
                GridPoint mm = PcbGrid.FromPhoto(_frontCorners, _pcbTemplate.Size, false, _frontScale, new GridPoint(x + (w / 2), y + (h / 2)));
                code = PhotoCut.CodeAt(_pcbTemplate, _session.Editor.Root.Pcb, mm);
            }
            // a code a person confirmed stays; a grid code follows the box
            PhotoChip? old = add ? null : photo.Chips![chip];
            if (old != null && old.State == ReviewState.Accepted)
                code = null;
            try
            {
                _session.Editor.SetPhotoChip(index, chip, new PhotoChip
                {
                    X = (int)x,
                    Y = (int)y,
                    Width = (int)w,
                    Height = (int)h,
                    Code = code,
                    Cells = cells,
                    Comment = (PhotoChipComment.Text ?? "").Trim(),
                }, add ? null : ReviewState.Fixed);
            }
            catch (SheetEditException ex)
            {
                StatusText.Text = ex.Message;
                return 0;
            }
            // as in the chip-box check on Original: the box stays picked and Fix stays on, since one drag
            // per corner or edge is normal; Accept, Next or picking another chip ends it (Ronny, 2026-12-12)
            _photoFixArmed = !add;
            _photoAddArmed = false;
            ShowEditState();
            StatusText.Text = (add ? "Chip " + (chip + 1).ToString(CultureInfo.InvariantCulture) + " added at " : "Chip " + (chip + 1).ToString(CultureInfo.InvariantCulture) + " fixed at ")
                + (code ?? old?.Code ?? "?") + (add ? "" : ". Drag again to change it; Accept or Next when it is right") + ". Ctrl+S saves.";
            PickPhotoChip(chip);
            return chip + 1;
        }

        // the stored boxes with the one being dragged in its place (or added), drawn as picked
        private void ShowPhotoDragBox()
        {
            List<FindMark> marks = new();
            IReadOnlyList<FindMark>? now = FrontView.Finds;
            (double x, double y, double w, double h) = _photoDragNow;
            FindMark dragged = new() { Id = _photoAddArmed ? 0 : _photoChipPicked + 1, X = x, Y = y, Width = w, Height = h, Label = _photoAddArmed ? "new chip" : "fixing", Sure = false, Picked = true };
            for (int i = 0; now != null && i < now.Count; i++)
            {
                if (!_photoAddArmed && now[i].Id == _photoChipPicked + 1)
                    continue;
                marks.Add(now[i]);
            }
            marks.Add(dragged);
            FrontView.Finds = marks;
            FrontView.ShowBoxes = true;
            FrontView.InvalidateVisual();
        }

        private void OnPhotoChipFix(object? sender, RoutedEventArgs e) => ArmPhotoFix();

        private void OnPhotoChipAdd(object? sender, RoutedEventArgs e) => ArmPhotoAdd();
    }
}
