//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using Avalonia.Controls;
using Avalonia.Interactivity;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The chip-box review on the Original view (docs/CARD-LIBRARY.md, "Checking the chip boxes"):
    /// "Check chip boxes" shows a list of every box the chip finder marked on the card's original
    /// pages. Picking one shows its page zoomed to the box. Accept, Reject and Not checked set the
    /// verdict with the comment typed; Fix arms a drag on the page (inside the box moves it, at a
    /// corner sizes it, elsewhere draws a new one) and the box dragged is stored as fixed. Every
    /// verdict is one undo step and is written into the card file on save.
    /// </summary>
    public partial class MainWindow
    {
        private const string FilterAll = "All boxes";
        private const string KindAll = "All kinds";

        // the list's lines, each the box number (1 = first) it shows
        private readonly List<int> _reviewRows = new();

        private int _reviewPicked;
        private bool _reviewFixArmed;
        private bool _fillingReview;
        private string _reviewDragMode = "";
        private GridPoint _reviewDragFrom;
        private ReviewRect? _reviewDragOriginal;
        private ReviewRect? _reviewDragNow;

        /// <summary>
        /// Gets a value indicating whether the chip-box review is shown (Original view, a sheet
        /// open, "Check chip boxes" on).
        /// </summary>
        public bool ReviewOn => _session != null && _view == ViewOriginal && ReviewToggle.IsChecked == true;

        /// <summary>
        /// Gets the review box picked in the list (1 = first), or 0.
        /// </summary>
        public int ReviewPickedBox => _reviewPicked;

        /// <summary>
        /// Gets the review list's lines as shown.
        /// </summary>
        public IReadOnlyList<string> ReviewLines
        {
            get
            {
                List<string> lines = new();
                for (int i = 0; i < ReviewList.ItemCount; i++)
                {
                    if (ReviewList.Items[i] is string s)
                        lines.Add(s);
                }
                return lines;
            }
        }


        /// <summary>
        /// Shows only the review boxes of one kind in the list, as the kind box does.
        /// </summary>
        /// <param name="kind">
        /// <c>chip</c>, <c>gate</c>, or null for both.
        /// </param>
        public void FilterReviewKind(string? kind)
        {
            FillReviewList();
            ReviewKindFilter.SelectedItem = kind ?? KindAll;
            FillReviewList();
        }

        /// <summary>
        /// Shows or hides the chip-box review, as the "Check chip boxes" box does.
        /// </summary>
        /// <param name="on">
        /// True to show it.
        /// </param>
        public void ShowReview(bool on)
        {
            ReviewToggle.IsChecked = on;
            OnReviewToggle(null, new RoutedEventArgs());
        }

        /// <summary>
        /// Picks a review box: shows its page, zoomed to the box, and its verdict and comment.
        /// </summary>
        /// <param name="index">
        /// The box, 1 = first.
        /// </param>
        public void PickReviewBox(int index)
        {
            List<ReviewBox>? boxes = _session?.Editor.Root.ReviewBoxes;
            if (boxes == null || index < 1 || index > boxes.Count)
                return;
            _reviewPicked = index;
            _reviewFixArmed = false;
            ReviewBox b = boxes[index - 1];
            ReviewComment.Text = b.Comment ?? "";
            ReviewPicked.Text = Describe(index, b);
            // the list follows a pick made on the page or by a test
            int row = _reviewRows.IndexOf(index);
            if (row != ReviewList.SelectedIndex)
            {
                _fillingReview = true;
                ReviewList.SelectedIndex = row;
                _fillingReview = false;
            }
            if (PagePicker.SelectedIndex != b.Source - 1)
            {
                // another page: it is fitted once the bars have their size, then zoomed here
                PagePicker.SelectedIndex = b.Source - 1;
                double x = b.X, y = b.Y, w = b.Width, h = b.Height;
                Avalonia.Threading.Dispatcher.UIThread.Post(() => OriginalView.ZoomTo(x, y, w, h), Avalonia.Threading.DispatcherPriority.Background);
            }
            OriginalView.ZoomTo(b.X, b.Y, b.Width, b.Height);
            ShowReading();
        }

        /// <summary>
        /// Sets the verdict of the picked review box, with the comment in the comment field, and
        /// picks the next box that is not checked.
        /// </summary>
        /// <param name="state">
        /// Accepted, rejected or not checked (a fix is made with <see cref="FixPickedReviewBox"/>).
        /// </param>
        /// <returns>
        /// True when it was stored.
        /// </returns>
        public bool SetPickedReview(ReviewState state)
        {
            if (_session == null || _reviewPicked == 0)
                return false;
            if (state == ReviewState.Fixed)
                throw new ArgumentException("A fix needs the new box: use FixPickedReviewBox.", nameof(state));
            return StoreReview(state, null);
        }

        /// <summary>
        /// Stores the picked review box as fixed, with the box given (picture pixels) and the
        /// comment in the comment field, as the end of a Fix drag does.
        /// </summary>
        /// <param name="box">
        /// The box as it should be.
        /// </param>
        /// <returns>
        /// True when it was stored.
        /// </returns>
        public bool FixPickedReviewBox(ReviewRect box) => _session != null && _reviewPicked != 0 && StoreReview(ReviewState.Fixed, box);

        /// <summary>
        /// Arms Fix for the picked box, as the Fix button does: the next drag on the page sets it.
        /// </summary>
        public void ArmReviewFix()
        {
            if (_reviewPicked == 0)
            {
                ReadStatus.Text = "Pick a box in the list first.";
                return;
            }
            _reviewFixArmed = true;
            ReadStatus.Text = "Drag on the page: inside the box moves it, at a corner sizes it, elsewhere draws the right box.";
        }

        /// <summary>
        /// Starts a Fix drag at a picture point; false when Fix is not armed (the drag then moves
        /// the view or a symbol box).
        /// </summary>
        /// <param name="p">
        /// The picture point.
        /// </param>
        /// <returns>
        /// True when the review takes the drag.
        /// </returns>
        public bool StartReviewDrag(GridPoint p)
        {
            _reviewDragMode = "";
            List<ReviewBox>? boxes = _session?.Editor.Root.ReviewBoxes;
            if (!ReviewOn || !_reviewFixArmed || boxes == null || _reviewPicked < 1 || _reviewPicked > boxes.Count)
                return false;
            ReviewBox b = boxes[_reviewPicked - 1];
            if (b.Source != ShownSource)
                return false;
            _reviewDragFrom = p;
            _reviewDragOriginal = new ReviewRect { X = b.X, Y = b.Y, Width = b.Width, Height = b.Height };
            _reviewDragNow = new ReviewRect { X = b.X, Y = b.Y, Width = b.Width, Height = b.Height };
            double near = ImageView.HandleSize / Math.Max(1e-9, OriginalView.ScreenPerPixel);
            double[] cx = { b.X, b.X + b.Width, b.X + b.Width, b.X };
            double[] cy = { b.Y, b.Y, b.Y + b.Height, b.Y + b.Height };
            for (int n = 0; n < 4; n++)
            {
                if (Math.Abs(cx[n] - p.X) <= near && Math.Abs(cy[n] - p.Y) <= near)
                {
                    // the corner across from the one pressed stays where it is
                    _reviewDragMode = "size";
                    _reviewDragFrom = new GridPoint(cx[(n + 2) % 4], cy[(n + 2) % 4]);
                    return true;
                }
            }
            bool inside = p.X >= b.X && p.X <= b.X + b.Width && p.Y >= b.Y && p.Y <= b.Y + b.Height;
            _reviewDragMode = inside ? "move" : "draw";
            return true;
        }

        /// <summary>
        /// Moves the Fix drag to a picture point.
        /// </summary>
        /// <param name="p">
        /// The picture point.
        /// </param>
        public void MoveReviewDrag(GridPoint p)
        {
            ReviewRect? now = _reviewDragNow;
            if (now == null || _reviewDragMode.Length == 0)
                return;
            if (_reviewDragMode == "move")
            {
                now.X = _reviewDragOriginal!.X + (p.X - _reviewDragFrom.X);
                now.Y = _reviewDragOriginal.Y + (p.Y - _reviewDragFrom.Y);
            }
            else
            {
                // draw and size: the box between the fixed point and the mouse
                now.X = Math.Min(_reviewDragFrom.X, p.X);
                now.Y = Math.Min(_reviewDragFrom.Y, p.Y);
                now.Width = Math.Abs(p.X - _reviewDragFrom.X);
                now.Height = Math.Abs(p.Y - _reviewDragFrom.Y);
            }
            ShowReading();
        }

        /// <summary>
        /// Ends the Fix drag: the box dragged is stored as the fixed box.
        /// </summary>
        public void EndReviewDrag()
        {
            ReviewRect? now = _reviewDragNow;
            _reviewDragMode = "";
            _reviewDragNow = null;
            if (now == null)
                return;
            now.X = Math.Round(now.X);
            now.Y = Math.Round(now.Y);
            now.Width = Math.Round(now.Width);
            now.Height = Math.Round(now.Height);
            if (now.Width < MinDrawnBox || now.Height < MinDrawnBox)
            {
                ReadStatus.Text = "The box is too small; drag a larger box.";
                ShowReading();
                return;
            }
            FixPickedReviewBox(now);
        }

        private void OnReviewToggle(object? sender, RoutedEventArgs e)
        {
            _reviewFixArmed = false;
            if (ReviewToggle.IsChecked == true)
            {
                // A, R, F, U and N work from the first time the review is on (MainWindow.Control.cs)
                HookReviewKeys();
                // the other ways of clicking on the page are off while boxes are checked
                WireAssist.IsChecked = false;
                DrawBox.IsChecked = false;
                PinBar.IsVisible = false;
                FindBar.IsVisible = false;
            }
            FillReviewList();
            ShowReading();
        }

        private void OnReviewFilter(object? sender, SelectionChangedEventArgs e)
        {
            if (!_fillingReview)
                FillReviewList();
        }

        private void OnReviewPicked(object? sender, SelectionChangedEventArgs e)
        {
            if (_fillingReview)
                return;
            int row = ReviewList.SelectedIndex;
            if (row >= 0 && row < _reviewRows.Count)
                PickReviewBox(_reviewRows[row]);
        }

        private void OnReviewAccept(object? sender, RoutedEventArgs e) => SetPickedReview(ReviewState.Accepted);

        private void OnReviewReject(object? sender, RoutedEventArgs e) => SetPickedReview(ReviewState.Rejected);

        private void OnReviewReset(object? sender, RoutedEventArgs e) => SetPickedReview(ReviewState.NotChecked);

        private void OnReviewFix(object? sender, RoutedEventArgs e) => ArmReviewFix();

        // stores a verdict on the picked box and moves on to the next box not checked
        private bool StoreReview(ReviewState state, ReviewRect? box)
        {
            int index = _reviewPicked;
            try
            {
                // the comment field as it is: empty removes a comment
                ReadStatus.Text = _session!.Editor.SetReviewBox(index, state, ReviewComment.Text ?? "", box);
            }
            catch (SheetEditException ex)
            {
                ReadStatus.Text = ex.Message;
                return false;
            }
            _reviewFixArmed = false;
            ShowEditState();
            FillReviewList();
            int next = NextNotChecked(index);
            if (next > 0)
                PickReviewBox(next);
            else
                PickReviewBox(index);
            return true;
        }

        // the first box after this one (round to the start) that is not checked, else 0
        private int NextNotChecked(int after)
        {
            List<ReviewBox>? boxes = _session?.Editor.Root.ReviewBoxes;
            int count = boxes?.Count ?? 0;
            for (int k = 1; k <= count; k++)
            {
                int i = ((after - 1 + k) % count) + 1;
                if (boxes![i - 1].State == ReviewState.NotChecked)
                    return i;
            }
            return 0;
        }

        // the list: every box of the card (or of one state), in page and file order
        private void FillReviewList()
        {
            _fillingReview = true;
            try
            {
                if (ReviewFilter.ItemCount == 0)
                {
                    ReviewFilter.ItemsSource = new[] { FilterAll, "not-checked", "accepted", "rejected", "fixed" };
                    ReviewFilter.SelectedIndex = 0;
                }
                if (ReviewKindFilter.ItemCount == 0)
                {
                    ReviewKindFilter.ItemsSource = new[] { KindAll, ReviewBoxes.KindChip, ReviewBoxes.KindGate };
                    ReviewKindFilter.SelectedIndex = 0;
                }
                _reviewRows.Clear();
                List<string> lines = new();
                Netlist? n = _session?.Editor.Root;
                List<ReviewBox>? boxes = n?.ReviewBoxes;
                string filter = ReviewFilter.SelectedItem as string ?? FilterAll;
                bool byState = ReviewBoxes.TryParse(filter, out ReviewState want);
                string kindPicked = ReviewKindFilter.SelectedItem as string ?? KindAll;
                string? kind = kindPicked == KindAll ? null : kindPicked;
                for (int s = 1; boxes != null && s <= (n!.Sources?.Count ?? 0); s++)
                {
                    for (int i = 0; i < boxes.Count; i++)
                    {
                        ReviewBox b = boxes[i];
                        if (b.Source != s || (byState && b.State != want) || (kind != null && b.Kind != kind))
                            continue;
                        _reviewRows.Add(i + 1);
                        lines.Add(Line(i + 1, b));
                    }
                }
                ReviewList.ItemsSource = lines;
                ReviewList.SelectedIndex = _reviewRows.IndexOf(_reviewPicked);
                ReviewSummary.Text = n == null ? "" : boxes == null || boxes.Count == 0
                    ? "This card has no chip boxes to check (retroschematic premark-boxes, or the MCP tool premark_review_boxes, makes them)."
                    : ReviewBoxes.Summary(n, kind) + ".";
                if (_reviewPicked > (boxes?.Count ?? 0))
                    _reviewPicked = 0;
                if (_reviewPicked == 0)
                {
                    ReviewPicked.Text = "Pick a box in the list.";
                    ReviewComment.Text = "";
                }
            }
            finally
            {
                _fillingReview = false;
            }
        }

        private void ShowReviewPanel()
        {
            bool on = ReviewOn;
            ReviewPanel.IsVisible = on;
            if (!on)
                _reviewFixArmed = false;
        }

        // the review boxes of a page as marks: the picked one in the pick colour, a checked one
        // solid, one not checked dashed; the label says the code read and the state
        private List<FindMark> ReviewMarks(int source)
        {
            List<FindMark> marks = new();
            List<ReviewBox>? boxes = _session?.Editor.Root.ReviewBoxes;
            for (int i = 0; boxes != null && i < boxes.Count; i++)
            {
                ReviewBox b = boxes[i];
                if (b.Source != source)
                    continue;
                bool picked = i + 1 == _reviewPicked;
                double x = b.X, y = b.Y, w = b.Width, h = b.Height;
                if (picked && _reviewDragNow != null)
                {
                    x = _reviewDragNow.X;
                    y = _reviewDragNow.Y;
                    w = _reviewDragNow.Width;
                    h = _reviewDragNow.Height;
                }
                marks.Add(new FindMark
                {
                    Id = i + 1,
                    X = x,
                    Y = y,
                    Width = w,
                    Height = h,
                    Label = (i + 1).ToString(CultureInfo.InvariantCulture) + " " + (b.Code ?? "?") + " " + ShortState(b.State),
                    Sure = b.State != ReviewState.NotChecked,
                    Picked = picked,
                });
            }
            return marks;
        }

        // a click on the page while checking: the smallest review box under it is picked
        private void ClickReviewBox(double x, double y)
        {
            List<ReviewBox>? boxes = _session?.Editor.Root.ReviewBoxes;
            int best = 0;
            double area = double.MaxValue;
            for (int i = 0; boxes != null && i < boxes.Count; i++)
            {
                ReviewBox b = boxes[i];
                if (b.Source != ShownSource || x < b.X || x > b.X + b.Width || y < b.Y || y > b.Y + b.Height)
                    continue;
                if (b.Width * b.Height < area)
                {
                    area = b.Width * b.Height;
                    best = i + 1;
                }
            }
            if (best > 0)
                PickReviewBox(best);
        }

        private static string ShortState(ReviewState s) => s switch
        {
            ReviewState.Accepted => "ok",
            ReviewState.Rejected => "rejected",
            ReviewState.Fixed => "fixed",
            _ => "",
        };

        private static string Line(int index, ReviewBox b)
            => string.Create(CultureInfo.InvariantCulture,
                $"{index}  page {b.Source}  {b.Kind}{(b.Gate != null ? " " + b.Gate : "")}  {b.Code ?? "(no code)"} {b.Type ?? ""}  {b.Score:0.00}  {ReviewBoxes.Word(b.State)}{(b.Comment != null ? "  *" : "")}");

        private static string Describe(int index, ReviewBox b)
            => string.Create(CultureInfo.InvariantCulture,
                $"Box {index} on page {b.Source}: {b.Kind}{(b.Gate != null ? " (" + b.Gate + ")" : "")}, code read {b.Code ?? "none"}, type read {b.Type ?? "none"}, finder score {b.Score:0.00}, {ReviewBoxes.Word(b.State)}.{(b.Found != null ? " The finder's own box is kept." : "")}");
    }
}
