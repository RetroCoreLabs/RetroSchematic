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
        // The drags, the armed states and the storing of a box are Controls/PhotoChipCheck.cs, the
        // one copy the web page uses too; the members here keep their names and hand on to it.
        private bool _photoFixArmed
        {
            get => PhotoChecks.FixArmed;
            set => PhotoChecks.FixArmed = value;
        }

        private bool _photoAddArmed
        {
            get => PhotoChecks.AddArmed;
            set => PhotoChecks.AddArmed = value;
        }

        /// <summary>
        /// Gets a value indicating whether a Fix or Add chip drag is going on on the front photo.
        /// </summary>
        public bool PhotoDragging => PhotoChecks.Dragging;

        /// <inheritdoc/>
        SheetSession? IPhotoChipCheckHost.Session => _session;

        /// <inheritdoc/>
        int IPhotoChipCheckHost.CheckPhotoIndex => FrontPhoto().Index;

        /// <inheritdoc/>
        BoardPhoto? IPhotoChipCheckHost.CheckPhoto => FrontPhoto().Photo;

        /// <inheritdoc/>
        bool IPhotoChipCheckHost.CheckOpen => PhotoCheckPanel.IsVisible;

        /// <inheritdoc/>
        BoardTemplate? IPhotoChipCheckHost.Template => _pcbTemplate;

        /// <inheritdoc/>
        GridPoint[]? IPhotoChipCheckHost.Corners => _frontCorners;

        /// <inheritdoc/>
        PhotoScale? IPhotoChipCheckHost.Scale => _frontScale;

        /// <inheritdoc/>
        double IPhotoChipCheckHost.ScreenPerPixel => FrontView.ScreenPerPixel;

        /// <inheritdoc/>
        string IPhotoChipCheckHost.TypeText => PhotoChipType.Text ?? "";

        /// <inheritdoc/>
        string IPhotoChipCheckHost.CodeText => PhotoChipCode.Text ?? "";

        /// <inheritdoc/>
        string IPhotoChipCheckHost.CommentText => PhotoChipComment.Text ?? "";

        /// <inheritdoc/>
        IReadOnlyList<FindMark>? IPhotoChipCheckHost.Marks => FrontView.Finds;

        /// <summary>
        /// Arms Fix for the picked chip: the next drag on the photo moves, sizes or draws its box.
        /// </summary>
        public void ArmPhotoFix() => PhotoChecks.ArmFix();

        /// <summary>
        /// Arms Add chip: the next drag on the photo draws the box of a chip the finder missed.
        /// </summary>
        public void ArmPhotoAdd() => PhotoChecks.ArmAdd();

        /// <summary>
        /// Starts a Fix or Add chip drag at a point of the front photo.
        /// </summary>
        /// <param name="p">
        /// The point, in photo pixels.
        /// </param>
        /// <returns>
        /// True when the drag is taken.
        /// </returns>
        public bool StartPhotoDrag(GridPoint p) => PhotoChecks.StartDrag(p);

        /// <summary>
        /// Moves the drag going on to a point of the front photo.
        /// </summary>
        /// <param name="p">
        /// The point, in photo pixels.
        /// </param>
        public void MovePhotoDrag(GridPoint p) => PhotoChecks.MoveDrag(p);

        /// <summary>
        /// Ends the drag going on and stores its box.
        /// </summary>
        public void EndPhotoDrag() => PhotoChecks.EndDrag();

        /// <summary>
        /// Stores a box for the chip being fixed, or for a new chip when Add chip is armed.
        /// </summary>
        /// <param name="x">
        /// Left edge, photo pixels.
        /// </param>
        /// <param name="y">
        /// Top edge, photo pixels.
        /// </param>
        /// <param name="w">
        /// Width, photo pixels.
        /// </param>
        /// <param name="h">
        /// Height, photo pixels.
        /// </param>
        /// <returns>
        /// The chip's number (1 = first), or 0 when nothing was stored.
        /// </returns>
        public int StorePhotoBox(double x, double y, double w, double h) => PhotoChecks.StoreBox(x, y, w, h);

        /// <inheritdoc/>
        string? IPhotoChipCheckHost.CellsUnder(double x, double y, double w, double h) => CellsUnder(x, y, w, h);

        /// <inheritdoc/>
        void IPhotoChipCheckHost.ShowMarks(List<FindMark> marks)
        {
            FrontView.Finds = marks;
            FrontView.ShowBoxes = true;
            FrontView.InvalidateVisual();
        }

        /// <inheritdoc/>
        void IPhotoChipCheckHost.ZoomTo(double x, double y, double w, double h) => FrontView.ZoomTo(x, y, w, h);

        /// <inheritdoc/>
        void IPhotoChipCheckHost.CheckSay(string text) => StatusText.Text = text;

        /// <inheritdoc/>
        void IPhotoChipCheckHost.CheckChanged() => ShowEditState();

        /// <inheritdoc/>
        void IPhotoChipCheckHost.CheckBar() => ShowPhotoChipBar();

        /// <inheritdoc/>
        void IPhotoChipCheckHost.CheckRedraw() => RefreshPcb();

        private void OnPhotoChipFix(object? sender, RoutedEventArgs e) => ArmPhotoFix();

        private void OnPhotoChipAdd(object? sender, RoutedEventArgs e) => ArmPhotoAdd();
    }
}
