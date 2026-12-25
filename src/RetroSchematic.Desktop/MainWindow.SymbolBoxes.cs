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
    /// Symbol boxes by hand on the Original view (edit mode): with "Draw box" on, a drag on the
    /// page draws a new box, and the box bar asks what it holds (kind, part, gate, the connector
    /// pin a circle names, the signal a diamond names); a drag inside a box moves it, a drag at
    /// its corner sizes it (the far corner stays). A click on a box picks its part, as a click on
    /// the part in the drawing does, and opens the box bar to change its fields. Every stored
    /// change is one undo step (the same as the MCP tool <c>set_symbol_box</c>).
    /// </summary>
    public partial class MainWindow
    {
        private const string NoPart = "(none)";

        // the smallest box a drag draws, page pixels; a smaller drag is taken as a slip
        private const double MinDrawnBox = Controls.PageBoxCheck.MinDrawnBox;

        private string _boxDragMode = "";
        private int _boxDragIndex = -1;
        private int _boxDragCorner;
        private GridPoint _boxDragFrom;
        private SymbolBox? _boxDragOriginal;
        private SymbolBox? _boxDragNow;
        // the box the box bar is for: its place in the list, or -1 for a new one (_newBox)
        private int _barBox = -1;
        private SymbolBox? _newBox;

        /// <summary>
        /// Gets the place (0 first) of the box the box bar shows, or -1 for a new box or none.
        /// </summary>
        public int BoxBarIndex => _barBox;

        /// <summary>
        /// Starts an edit drag on the Original view at a picture point (edit mode): inside a symbol
        /// box it moves the box, at a corner it sizes it; elsewhere, with "Draw box" on, it draws a
        /// new box. Else the drag moves the view.
        /// </summary>
        /// <param name="p">
        /// The point, in the shown picture's pixels.
        /// </param>
        /// <param name="shift">
        /// True when Shift is held (not used: a symbol box is never turned).
        /// </param>
        /// <returns>
        /// True when the drag edits a box.
        /// </returns>
        public bool StartBoxDrag(GridPoint p, bool shift)
        {
            _boxDragMode = "";
            if (_session == null || _session.Editor.ReadOnly || WireAssist.IsChecked == true)
                return false;
            int source = ShownSource;
            double k = ViewScale(ReadDpiOfBoxes(source));
            GridPoint q = new(p.X / k, p.Y / k);
            double near = ImageView.HandleSize / Math.Max(1e-9, OriginalView.ScreenPerPixel) / k;
            List<SymbolBox>? boxes = _session.Editor.Root.SymbolBoxes;
            _boxDragFrom = q;
            // a corner first (a press just outside the box still sizes it), then inside
            for (int i = 0; boxes != null && i < boxes.Count; i++)
            {
                SymbolBox b = boxes[i];
                if (b.Source != source)
                    continue;
                GridPoint[] c = CornersOf(b);
                for (int n = 0; n < 4; n++)
                {
                    if (Math.Abs(c[n].X - q.X) <= near && Math.Abs(c[n].Y - q.Y) <= near)
                    {
                        BeginBoxDrag("size", i, b);
                        _boxDragCorner = n;
                        return true;
                    }
                }
            }
            int inside = SymbolBoxes.IndexAt(_session.Editor.Root, source, q.X, q.Y);
            if (inside >= 0)
            {
                BeginBoxDrag("move", inside, boxes![inside]);
                return true;
            }
            if (DrawBox.IsChecked != true)
                return false;
            _boxDragMode = "draw";
            _boxDragIndex = -1;
            _boxDragOriginal = null;
            _boxDragNow = new SymbolBox { Source = source, X = q.X, Y = q.Y, Width = 0, Height = 0, Dpi = ReadDpiOfBoxes(source), Kind = "chip", By = "hand" };
            return true;
        }

        /// <summary>
        /// The edit drag moved to a picture point: the box follows (shown at once, stored when the
        /// drag ends).
        /// </summary>
        /// <param name="p">
        /// The point, in the shown picture's pixels.
        /// </param>
        public void MoveBoxDrag(GridPoint p)
        {
            if (_boxDragMode.Length == 0 || _boxDragNow == null)
                return;
            double k = ViewScale(ReadDpiOfBoxes(ShownSource));
            GridPoint q = new(p.X / k, p.Y / k);
            SymbolBox now = _boxDragNow;
            if (_boxDragMode == "draw")
            {
                now.X = Math.Min(_boxDragFrom.X, q.X);
                now.Y = Math.Min(_boxDragFrom.Y, q.Y);
                now.Width = Math.Abs(q.X - _boxDragFrom.X);
                now.Height = Math.Abs(q.Y - _boxDragFrom.Y);
            }
            else if (_boxDragMode == "move")
            {
                now.X = _boxDragOriginal!.X + (q.X - _boxDragFrom.X);
                now.Y = _boxDragOriginal.Y + (q.Y - _boxDragFrom.Y);
            }
            else
            {
                // the corner across from the one dragged stays where it is
                GridPoint far = CornersOf(_boxDragOriginal!)[(_boxDragCorner + 2) % 4];
                now.X = Math.Min(far.X, q.X);
                now.Y = Math.Min(far.Y, q.Y);
                now.Width = Math.Max(1, Math.Abs(q.X - far.X));
                now.Height = Math.Max(1, Math.Abs(q.Y - far.Y));
            }
            ShowReading();
        }

        /// <summary>
        /// Ends the edit drag: a moved or sized box is stored (one undo step, drawn by hand now); a
        /// drawn box opens the box bar to say what it holds.
        /// </summary>
        public void EndBoxDrag()
        {
            string mode = _boxDragMode;
            _boxDragMode = "";
            SymbolBox? now = _boxDragNow;
            _boxDragNow = null;
            if (_session == null || mode.Length == 0 || now == null)
                return;
            Round(now);
            if (mode == "draw")
            {
                if (now.Width < MinDrawnBox || now.Height < MinDrawnBox)
                {
                    ReadStatus.Text = "The box drawn is too small; drag a larger box.";
                    ShowReading();
                    return;
                }
                // a part picked in the drawing or the lists is offered for the new box
                string picked = _session.Selected.StartsWith("part:", StringComparison.Ordinal) ? _session.Selected.Substring(5) : "";
                if (picked.Length > 0 && _session.Editor.FindPart(picked) != null)
                    now.Ref = picked;
                _newBox = now;
                ShowBoxBar(-1, now);
                ReadStatus.Text = "Say what the box holds, then Store.";
                return;
            }
            SymbolBox o = _boxDragOriginal!;
            if (now.X == o.X && now.Y == o.Y && now.Width == o.Width && now.Height == o.Height)
            {
                ShowReading();
                return;
            }
            // a box changed by hand is the reader's own now
            now.By = "hand";
            now.Score = null;
            try
            {
                _session.Editor.SetSymbolBox(now, _boxDragIndex);
                ReadStatus.Text = (mode == "move" ? "Moved" : "Sized") + " the box of " + (now.Ref ?? now.Text ?? now.Kind) + ".";
            }
            catch (SheetEditException ex)
            {
                ReadStatus.Text = ex.Message;
            }
            ShowReading();
        }

        /// <summary>
        /// A click on a symbol box: picks its part as a click on the part in the drawing does, and
        /// shows the box bar for it.
        /// </summary>
        /// <param name="x">
        /// Picture x (the shown picture's pixels).
        /// </param>
        /// <param name="y">
        /// Picture y.
        /// </param>
        /// <returns>
        /// The box's place (0 first), or -1 when no box is there.
        /// </returns>
        public int ClickSymbolBox(double x, double y)
        {
            if (_session == null)
                return -1;
            int source = ShownSource;
            double k = ViewScale(ReadDpiOfBoxes(source));
            int at = SymbolBoxes.IndexAt(_session.Editor.Root, source, x / k, y / k);
            if (at < 0)
                return -1;
            SymbolBox b = _session.Editor.Root.SymbolBoxes![at];
            if (b.Ref != null)
                _session.PickChip("part:" + b.Ref);
            FindBar.IsVisible = false;
            _pickedFind = null;
            ShowBoxBar(at, b);
            ReadStatus.Text = _session.Editor.ReadOnly ? "Switch on edit mode to change the box." : "Change the box's fields, then Store.";
            return at;
        }

        /// <summary>
        /// Stores the box in the box bar with the fields there: a new drawn box is added, a picked
        /// one replaced (one undo step).
        /// </summary>
        /// <returns>
        /// The box's place (0 first), or -1 when refused.
        /// </returns>
        public int StoreBarBox()
        {
            if (_session == null)
                return -1;
            List<SymbolBox>? boxes = _session.Editor.Root.SymbolBoxes;
            SymbolBox? from = _barBox < 0 ? _newBox : boxes != null && _barBox < boxes.Count ? boxes[_barBox] : null;
            if (from == null)
                return -1;
            SymbolBox b = NetlistReader.Clone(from);
            b.Kind = BoxKind.SelectedItem as string ?? b.Kind;
            string? part = BoxPart.SelectedItem as string;
            b.Ref = part == null || part == NoPart ? null : part;
            string gate = BoxGate.Text?.Trim() ?? "";
            if (gate.Length == 0)
                b.Gate = null;
            else if (int.TryParse(gate, NumberStyles.None, CultureInfo.InvariantCulture, out int g) && g >= 1)
                b.Gate = g;
            else
            {
                ReadStatus.Text = "The gate is a number, 1 = the part's first gate.";
                return -1;
            }
            b.Text = Blank(BoxPinText.Text);
            b.Net = Blank(BoxNet.Text);
            try
            {
                int at = _session.Editor.SetSymbolBox(b, _barBox);
                ReadStatus.Text = "Stored symbol box " + (at + 1).ToString(CultureInfo.InvariantCulture) + " (" + (b.Ref ?? b.Text ?? b.Net ?? b.Kind) + ").";
                _newBox = null;
                _barBox = -1;
                BoxBar.IsVisible = false;
                ShowReading();
                return at;
            }
            catch (SheetEditException ex)
            {
                ReadStatus.Text = ex.Message;
                return -1;
            }
        }

        /// <summary>
        /// Removes the box the box bar shows (one undo step), or drops a new box not stored yet.
        /// </summary>
        public void RemoveBarBox()
        {
            if (_session == null)
                return;
            try
            {
                if (_barBox >= 0)
                    _session.Editor.RemoveSymbolBox(_barBox);
                ReadStatus.Text = _barBox >= 0 ? "Removed the symbol box." : "Dropped the new box.";
                _newBox = null;
                _barBox = -1;
                BoxBar.IsVisible = false;
                ShowReading();
            }
            catch (SheetEditException ex)
            {
                ReadStatus.Text = ex.Message;
            }
        }

        private void OnStoreBox(object? sender, RoutedEventArgs e) => StoreBarBox();

        private void OnRemoveBox(object? sender, RoutedEventArgs e) => RemoveBarBox();

        private void OnDrawBox(object? sender, RoutedEventArgs e)
        {
            if (DrawBox.IsChecked == true)
            {
                WireAssist.IsChecked = false;
                PinBar.IsVisible = false;
                ReadStatus.Text = _session != null && _session.Editor.ReadOnly ? "Switch on edit mode to draw a box." : "Drag a box round a symbol on the page.";
            }
        }

        private void BeginBoxDrag(string mode, int index, SymbolBox b)
        {
            _boxDragMode = mode;
            _boxDragIndex = index;
            _boxDragOriginal = NetlistReader.Clone(b);
            _boxDragNow = NetlistReader.Clone(b);
        }

        private void ShowBoxBar(int index, SymbolBox b)
        {
            _barBox = index;
            BoxKind.ItemsSource = SymbolBoxes.Kinds;
            BoxKind.SelectedItem = b.Kind;
            List<string> parts = new() { NoPart };
            List<string> refs = new();
            for (int i = 0; i < _session!.Editor.Root.Parts.Count; i++)
                refs.Add(_session.Editor.Root.Parts[i].Ref);
            refs.Sort(StringComparer.Ordinal);
            parts.AddRange(refs);
            BoxPart.ItemsSource = parts;
            BoxPart.SelectedItem = b.Ref ?? NoPart;
            BoxGate.Text = b.Gate?.ToString(CultureInfo.InvariantCulture) ?? "";
            BoxPinText.Text = b.Text ?? "";
            BoxNet.Text = b.Net ?? "";
            BoxBarText.Text = string.Create(CultureInfo.InvariantCulture,
                $"{(index < 0 ? "New box" : "Box " + (index + 1))} at {b.X:0},{b.Y:0} {b.Width:0}x{b.Height:0}, {(b.By == "hand" ? "by hand" : "by the tool")}.");
            BoxBar.IsVisible = true;
            ShowReading();
        }

        // the box's corners clockwise from the top left, page pixels
        private static GridPoint[] CornersOf(SymbolBox b) => new[]
        {
            new GridPoint(b.X, b.Y), new GridPoint(b.X + b.Width, b.Y),
            new GridPoint(b.X + b.Width, b.Y + b.Height), new GridPoint(b.X, b.Y + b.Height),
        };

        // whole page pixels: a hand drag is not more exact than that
        private static void Round(SymbolBox b)
        {
            b.X = Math.Round(b.X);
            b.Y = Math.Round(b.Y);
            b.Width = Math.Round(b.Width);
            b.Height = Math.Round(b.Height);
        }
    }
}
