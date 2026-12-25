//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text;
using Avalonia.Collections;
using Avalonia.Controls;
using Avalonia.Interactivity;
using Avalonia.VisualTree;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Model;
using RetroSchematic.Recognition;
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
        private const string FilterAll = PageBoxCheck.FilterAll;
        private const string KindAll = PageBoxCheck.KindAll;
        private const string KindSettle = PageBoxCheck.KindSettle;

        // the check of the boxes on the original pages: which box is picked, the verdicts, Fix and
        // Add, the next box, the list's order and the marks on the page. One copy for this window
        // and the web page (Controls/PageBoxCheck.cs); the members below keep their names and
        // hand on. Made at first use: this part of the class has no constructor of its own.
        private PageBoxCheck? _pageChecks;

        private PageBoxCheck PageChecks => _pageChecks ??= new PageBoxCheck(this);

        // the pin groups' see-through colours from the theme (input, output, power, other), the
        // same ones the pin grid's cells use; looked up when used, so a theme change follows
        private static readonly string[] s_groupFillKeys = { "AppColour.PinInputFill", "AppColour.PinOutputFill", "AppColour.PinPowerFill", "AppColour.PinOtherFill" };

        // the list's lines, each the box number (1 = first) it shows
        private readonly List<int> _reviewRows = new();

        // the grid's rows; the view keeps the column the user sorted by when the rows change
        private readonly List<ReviewRow> _reviewShown = new();
        private DataGridCollectionView? _reviewView;

        private int _reviewPicked
        {
            get => PageChecks.Picked;
            set => PageChecks.Picked = value;
        }

        private bool _reviewFixArmed => PageChecks.FixArmed;

        // the kind of box the next drag adds (chip or gate), empty when none
        private string _reviewAddKind
        {
            get => PageChecks.AddKind;
            set => PageChecks.AddKind = value;
        }

        private string _reviewChipShown = "";
        // the position code, photo and corners the photo piece was cut for, so it is cut once
        private string _reviewPhotoShown = "";

        // the photo file loaded into the review photo view, and the piece last zoomed to
        private string _reviewPhotoFile = "";
        private Avalonia.Rect _reviewPhotoRect;
        private ChipInfo? _reviewChipInfo;
        private string _reviewPinsShown = "";
        private Window? _reviewChipWindow;
        private GridLength _reviewWidth = new(480);
        private double _detailsWidth = 320;
        private double _chipWidth = 400;

        // what the user was warned about and may accept with a second try: box and text
        private string _reviewWarned
        {
            get => PageChecks.Warned;
            set => PageChecks.Warned = value;
        }


        // the picked chip's pins not settled, for the hints in the pin grid
        private List<ShortPin> _reviewOpenPins = new();
        private bool _fillingReview;
        private string _reviewDragMode => PageChecks.DragMode;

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
                for (int i = 0; i < (_reviewView?.Count ?? 0); i++)
                    lines.Add(((ReviewRow)_reviewView!.GetItemAt(i)).Line);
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
        public void PickReviewBox(int index) => PageChecks.Pick(index);

        // The window's part of a pick: the fields, the list and the page follow the box picked.
        void IPageBoxCheckHost.CheckPicked(int index, ReviewBox b)
        {
            ReviewComment.Text = b.Comment ?? "";
            ReviewTextRow.IsVisible = ReviewBoxes.IsText(b.Kind);
            ReviewText.Text = b.Text ?? "";
            // a chip or gate box: the position code and chip type read at it, for the person to
            // keep or correct (stored with the verdict)
            ReviewReadingRow.IsVisible = !ReviewBoxes.IsText(b.Kind);
            ReviewCode.Text = b.Code ?? "";
            ReviewType.Text = b.Type ?? "";
            ShowReviewChip();
            FillTypeGuesses(b);
            FillFields(ReviewPicked, Describe(index, b));
            // the list follows a pick made on the page or by a test
            _fillingReview = true;
            ShowPickedRow();
            _fillingReview = false;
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
        public bool SetPickedReview(ReviewState state) => PageChecks.SetPicked(state);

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
        public bool FixPickedReviewBox(ReviewRect box) => PageChecks.FixPicked(box);

        /// <summary>
        /// Arms Fix for the picked box, as the Fix button does: the next drag on the page sets it.
        /// </summary>
        public void ArmReviewFix() => PageChecks.ArmFix();

        /// <summary>
        /// Arms the next drag on the page to add a box the finder missed.
        /// </summary>
        /// <param name="kind">
        /// <c>chip</c> or <c>gate</c>.
        /// </param>
        public void ArmReviewAdd(string kind) => PageChecks.ArmAdd(kind);

        // The window's part of Add: the list shows the kind of box about to be drawn, the comment
        // is emptied and no line of the list is picked.
        void IPageBoxCheckHost.CheckAdding(string kind)
        {
            // a drawn box must be in the list it is picked from
            if (ReviewBoxes.IsText(kind) != ShowsText)
                FilterReviewKind(ReviewBoxes.IsText(kind) ? KindSettle : null);
            ReviewComment.Text = "";
            FillFields(ReviewPicked, new List<(string, string)> { ("Box", "drawing a new " + kind + " box") });
            _fillingReview = true;
            ReviewList.SelectedItem = null;
            _fillingReview = false;
        }

        /// <inheritdoc/>
        SheetSession? IPageBoxCheckHost.Session => _session;

        /// <inheritdoc/>
        bool IPageBoxCheckHost.CheckOpen => ReviewOn;

        /// <inheritdoc/>
        int IPageBoxCheckHost.ShownSource => ShownSource;

        /// <inheritdoc/>
        double IPageBoxCheckHost.ScreenPerPixel => OriginalView.ScreenPerPixel;

        /// <inheritdoc/>
        string IPageBoxCheckHost.KindFilter => ReviewKindFilter.SelectedItem as string ?? KindAll;

        /// <inheritdoc/>
        string IPageBoxCheckHost.StateFilter => ReviewFilter.SelectedItem as string ?? FilterAll;

        /// <inheritdoc/>
        bool IPageBoxCheckHost.HideAccepted => ReviewHideAccepted.IsChecked == true;

        /// <inheritdoc/>
        bool IPageBoxCheckHost.LeastCertain => ReviewLeastCertain.IsChecked == true;

        /// <inheritdoc/>
        bool IPageBoxCheckHost.SortedByColumn => _reviewView?.SortDescriptions.Count > 0;

        /// <inheritdoc/>
        List<int> IPageBoxCheckHost.ListedBoxes()
        {
            List<int> shown = new();
            for (int i = 0; i < (_reviewView?.Count ?? 0); i++)
                shown.Add(((ReviewRow)_reviewView!.GetItemAt(i)).Box);
            return shown;
        }

        /// <inheritdoc/>
        string? IPageBoxCheckHost.CommentText => ReviewComment.Text;

        /// <inheritdoc/>
        string? IPageBoxCheckHost.TextText => ReviewText.Text;

        /// <inheritdoc/>
        string? IPageBoxCheckHost.CodeText => ReviewCode.Text;

        /// <inheritdoc/>
        string? IPageBoxCheckHost.TypeText => ReviewType.Text;

        /// <inheritdoc/>
        void IPageBoxCheckHost.CheckSay(string text) => ReadStatus.Text = text;

        /// <inheritdoc/>
        void IPageBoxCheckHost.CheckSayMore(string text) => ReadStatus.Text += text;

        /// <inheritdoc/>
        void IPageBoxCheckHost.CheckChanged() => ShowEditState();

        /// <inheritdoc/>
        void IPageBoxCheckHost.CheckList() => FillReviewList();

        /// <inheritdoc/>
        void IPageBoxCheckHost.CheckRedraw() => ShowReading();

        /// <inheritdoc/>
        void IPageBoxCheckHost.CheckFixShown(bool on) => ReviewFix.Content = on ? "Fixing (Esc ends)" : "Fix";

        /// <inheritdoc/>
        void IPageBoxCheckHost.CheckWarning(string text)
        {
            ReviewWarning.Text = text;
            ReviewWarning.IsVisible = text.Length > 0;
        }

        /// <inheritdoc/>
        void IPageBoxCheckHost.CheckFocusText() => ReviewText.Focus();


        /// <summary>
        /// Adds a box a person drew on the shown page and picks it, so its comment can be written.
        /// </summary>
        /// <param name="kind">
        /// <c>chip</c> or <c>gate</c>.
        /// </param>
        /// <param name="box">
        /// The box, in page pixels.
        /// </param>
        /// <returns>
        /// The number of the new box, or 0 when it was refused (the status text says why).
        /// </returns>
        public int AddReviewBox(string kind, ReviewRect box) => PageChecks.AddBox(kind, box);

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
        public bool StartReviewDrag(GridPoint p) => PageChecks.StartDrag(p);

        /// <summary>
        /// Moves the Fix drag to a picture point.
        /// </summary>
        /// <param name="p">
        /// The picture point.
        /// </param>
        public void MoveReviewDrag(GridPoint p) => PageChecks.MoveDrag(p);

        /// <summary>
        /// Ends the Fix drag: the box dragged is stored as the fixed box.
        /// </summary>
        public void EndReviewDrag() => PageChecks.EndDrag();

        private void OnReviewToggle(object? sender, RoutedEventArgs e)
        {
            ShowFixArmed(false);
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
            if (_fillingReview)
                return;
            // another list: the box being fixed is let go
            ShowFixArmed(false);
            FillReviewList();
            ShowReading();
        }

        /// <summary>
        /// Ends Fix for the picked box, as Esc, another button or another pick does: the frame is
        /// drawn as a plain pick again and a drag moves the view.
        /// </summary>
        public void EndReviewFix() => PageChecks.EndFix();

        // Fix on or off, and the Fix button says which; the page is drawn again by the caller
        private void ShowFixArmed(bool on) => PageChecks.SetFix(on);

        // a click on any button but Fix itself ends Fix (Ronny, 2026-12-11)
        private void OnAnyButtonClick(object? sender, RoutedEventArgs e)
        {
            if (_reviewFixArmed && e.Source is Button b && b != ReviewFix)
                EndReviewFix();
        }

        private void OnReviewPicked(object? sender, SelectionChangedEventArgs e)
        {
            if (_fillingReview)
                return;
            if (ReviewList.SelectedItem is ReviewRow row)
                PickReviewBox(row.Box);
        }

        private void OnReviewAccept(object? sender, RoutedEventArgs e) => AcceptPicked();

        private void OnReviewReject(object? sender, RoutedEventArgs e) => SetPickedReview(ReviewState.Rejected);

        private void OnReviewReset(object? sender, RoutedEventArgs e) => SetPickedReview(ReviewState.NotChecked);

        private void OnReviewFix(object? sender, RoutedEventArgs e) => ArmReviewFix();

        private void OnReviewAddChip(object? sender, RoutedEventArgs e) => ArmReviewAdd(ReviewBoxes.KindChip);

        private void OnReviewAddGate(object? sender, RoutedEventArgs e) => ArmReviewAdd(ReviewBoxes.KindGate);

        private void OnReviewAddPin(object? sender, RoutedEventArgs e) => ArmReviewAdd(ReviewBoxes.KindPin);

        private void OnReviewAddCode(object? sender, RoutedEventArgs e) => ArmReviewAdd(ReviewBoxes.KindCode);

        private void OnReviewHideAccepted(object? sender, RoutedEventArgs e) => FillReviewList();

        private void OnReviewLeastCertain(object? sender, RoutedEventArgs e) => FillReviewList();

        // stores a verdict on the picked box and, when moveOn, picks the next box not checked
        private bool StoreReview(ReviewState state, ReviewRect? box, bool moveOn = true) => PageChecks.Store(state, box, moveOn);

        // the next box not checked after this one in the list as shown, else 0
        private int NextListed(int after) => PageChecks.NextListed(after);

        // stable order by the finder's score, lowest first; boxes drawn by hand have no score and
        // come last
        private void SortLeastCertain(List<ReviewBox> boxes) => PageBoxCheck.SortLeastCertain(_reviewRows, boxes);

        private static double ScoreKey(ReviewBox b) => PageBoxCheck.ScoreKey(b);

        // the code and type fields of a chip or gate box: null for a field the person left as
        // stored (so a verdict alone does not mark the reading as a person's), the field as it is
        // when changed (empty removes it)
        private (string? Code, string? Type) ReadingToStore(int index) => PageChecks.ReadingToStore(index);

        // the text field, for a verdict that says the box holds a pin number or a code
        private string? TextToStore(int index, ReviewState state) => PageChecks.TextToStore(index, state);

        private void OnReviewTextChanged(object? sender, TextChangedEventArgs e) => ShowReviewChip();

        // what the number in the Text field is on the chip it stands at
        private void ShowReviewChip()
        {
            bool any = _session != null && _reviewPicked >= 1 && _reviewPicked <= (_session.Editor.Root.ReviewBoxes?.Count ?? 0);
            List<(string Label, string Value)> fields = any ? PinOwners.Fields(_session!.Editor.Root, _reviewPicked, ReviewText.Text ?? "", _session.Editor.Catalog) : new();
            bool known = fields.Count > 0;
            if (!known)
                fields.Add(("Chip", any ? "none known at the box picked: no pin numbers of a chip stand in it, and no code of a known chip was read there" : "none known: pick a box in the list"));
            FillFields(ReviewChip, fields);
            ShowReviewPhoto(any ? _session!.Editor.Root.ReviewBoxes![_reviewPicked - 1] : null);
            // nothing to show: no empty grid, bar and drawing
            ReviewChipSplit.IsVisible = known;
            FillShortlist(known);
            ShowWarning();
            FillPins(known ? PinOwners.Columns(_session!.Editor.Root, _reviewPicked, _session.Editor.Catalog) : null);
            // the pictures of the chip; rebuilt only when the chip changes, so the zoom stays
            string key = "";
            ChipInfo? chip = null;
            ReviewBox? b = known ? _session!.Editor.Root.ReviewBoxes![_reviewPicked - 1] : null;
            if (b != null)
            {
                (string code, string full, _) = PinOwners.ChipAt(_session!.Editor.Root, _reviewPicked, _session.Editor.Catalog);
                string type = full.TrimEnd('?');
                key = code + " " + type;
                chip = type.Length > 0 ? _session!.Editor.Catalog?.Get(type) : null;
            }
            if (key == _reviewChipShown)
                return;
            _reviewChipShown = key;
            _reviewChipInfo = chip;
            Netlist? gates = chip != null && chip.Gates.Count > 0 ? ChipPicture.Of(key.Substring(0, key.LastIndexOf(' ')), key.Substring(key.LastIndexOf(' ') + 1), _session!.Editor.Catalog!) : null;
            ReviewChipPicture.Session = gates == null ? null : new SheetSession(gates, null, _session!.Style, _session.Editor.Catalog!.Folder);
            ReviewGates.IsVisible = gates != null;
            ShowChipPicture();
        }

        // the whole component-side photo (the one the PCB view shows), zoomed in on the box's
        // position code with that cell marked, placed with the board corners the PCB view uses:
        // saved, found in the photo, or the whole picture - the caption says which, and when the
        // rows are not measured (then the whole column is marked)
        private void ShowReviewPhoto(ReviewBox? box)
        {
            string code = (box?.Code ?? "").Trim().ToUpperInvariant();
            Netlist? n = _session?.Editor.Root;
            List<int> mine = n == null ? new List<int>() : PhotosOf(n, BoardSide.Component);
            int which = Math.Clamp(PhotoShown(BoardSide.Component), 0, Math.Max(0, mine.Count - 1));
            BoardPhoto? photo = mine.Count == 0 ? null : n!.Photos![mine[which]];
            Avalonia.Media.Imaging.Bitmap? bitmap = FrontView.Bitmap;
            string key = code + "|" + (photo?.File ?? "") + "|" + _frontCornersFrom + "|" + (_frontCorners == null ? "" : _frontCorners[0].ToString() + _frontCorners[2].ToString());
            if (key == _reviewPhotoShown)
                return;
            _reviewPhotoShown = key;
            if (code.Length == 0 || photo == null || bitmap == null || _frontCorners == null || _pcbTemplate == null)
            {
                ReviewPhotoBox.IsVisible = code.Length > 0;
                ReviewPhotoView.IsVisible = false;
                ReviewPhotoText.Text = code.Length == 0 ? "" : photo == null ? "Board photo at " + code + ": the card has no component-side photo."
                    : "Board photo at " + code + ": the board grid is not known (" + (_pcbProblem.Length > 0 ? _pcbProblem : "no board type") + ").";
                return;
            }
            if (!PhotoCut.AreaMm(_pcbTemplate, n!.Pcb, code, out GridPoint[] mm, out bool rowsKnown)
                || !PhotoCut.Rect(mm, _frontCorners, _pcbTemplate.Size, false, _frontScale, 3, bitmap.PixelSize.Width, bitmap.PixelSize.Height, out int x, out int y, out int w, out int h))
            {
                ReviewPhotoBox.IsVisible = true;
                ReviewPhotoView.IsVisible = false;
                ReviewPhotoText.Text = "Board photo at " + code + ": not a position on this board's grid.";
                return;
            }
            // the photo is loaded once per photo, not per box
            if (_reviewPhotoFile != photo.File)
            {
                _reviewPhotoFile = photo.File;
                ReviewPhotoView.SetPicture(PhotoBytes(n, BoardSide.Component, which, out string? problem), problem ?? "");
            }
            // the cell marked as the picked box
            GridPoint[] px = new GridPoint[mm.Length];
            for (int i = 0; i < mm.Length; i++)
                px[i] = PcbGrid.ToPhoto(_frontCorners, _pcbTemplate.Size, false, _frontScale, mm[i]);
            ReviewPhotoView.Boxes = new List<PcbBox> { new PcbBox { Ref = code, Owner = code, Corners = px, BoardCorners = mm } };
            ReviewPhotoView.ShowBoxes = true;
            // the chip bodies found on the photo, the one at this code in the pick colour
            ReviewPhotoView.Finds = ChipMarks(photo.File, bitmap, _frontCorners, _frontScale, code);
            ReviewPhotoView.PickedRef = code;
            ReviewPhotoView.IsVisible = true;
            _reviewPhotoRect = new Avalonia.Rect(x, y, w, h);
            ReviewPhotoView.ZoomTo(x, y, w, h);
            ReviewPhotoText.Text = "Board photo at " + code + (rowsKnown ? "" : ": the whole column, the rows of this board are not measured yet")
                + " (board outline " + _frontCornersFrom + (_frontCornersFrom == "saved" ? "" : ", may be off") + ")"
                + Environment.NewLine + BoardCheck.ForBox(n, mine[which], code, box?.Type, rowsKnown).Text;
            ReviewPhotoBox.IsVisible = true;
        }

        private void OnReviewPhotoChip(object? sender, RoutedEventArgs e)
            => ReviewPhotoView.ZoomTo(_reviewPhotoRect.X, _reviewPhotoRect.Y, _reviewPhotoRect.Width, _reviewPhotoRect.Height);

        private void OnReviewPhotoAll(object? sender, RoutedEventArgs e) => ReviewPhotoView.Fit();

        // the picture of the kind picked: logical, physical, or the gates (for a chip without gates
        // the logical one stands in, and the pick comes back with the next gate chip)
        private void ShowChipPicture()
        {
            bool gates = ReviewGates.IsChecked == true && ReviewChipPicture.Session != null;
            ChipDiagram? d = _reviewChipInfo == null || gates ? null
                : ReviewPhysical.IsChecked == true ? ChipDiagram.Physical(_reviewChipInfo) : ChipDiagram.Logical(_reviewChipInfo);
            ReviewChipPicture.IsVisible = gates;
            ReviewChipView.IsVisible = !gates && d != null;
            ReviewChipView.Show(d, _reviewChipShown);
            ReviewChipNone.IsVisible = !gates && d == null && _reviewChipInfo != null;
            ReviewChipNone.Text = "The catalogue does not say which case this chip has, so its pins cannot be placed.";
            // the size is known after the next layout
            Avalonia.Threading.Dispatcher.UIThread.Post(FitChipPicture, Avalonia.Threading.DispatcherPriority.Background);
        }

        private void FitChipPicture()
        {
            ReviewChipPicture.FitToWindow();
            ReviewChipView.FitToWindow();
        }

        // a pin group's see-through fill from the theme; nothing when the theme lacks it
        private Avalonia.Media.IBrush? GroupFill(PinGroup g)
            => this.TryFindResource(s_groupFillKeys[(int)g], ActualThemeVariant, out object? v) && v is Avalonia.Media.IBrush b ? b : null;

        private void OnReviewChipWay(object? sender, RoutedEventArgs e) => ShowChipPicture();

        // the pin grid: each row holds the next pin of every group; rebuilt only when it changes, so
        // a click does not move the grid
        private void FillPins(List<(int Number, string Line)>[]? pins)
        {
            List<PinRow> rows = new();
            StringBuilder key = new();
            for (int g = 0; pins != null && g < pins.Length; g++)
            {
                for (int i = 0; i < pins[g].Count; i++)
                {
                    if (i == rows.Count)
                        rows.Add(new PinRow());
                    string line = pins[g][i].Line.Trim();
                    key.Append(g).Append(line).Append('|');
                    rows[i].Numbers[g] = pins[g][i].Number;
                    if (g == 0)
                        rows[i].Input = line;
                    else if (g == 1)
                        rows[i].Output = line;
                    else if (g == 2)
                        rows[i].Power = line;
                    else
                        rows[i].Other = line;
                }
            }
            if (_reviewPinsShown == key.ToString() && ReviewPins.ItemsSource != null)
                return;
            _reviewPinsShown = key.ToString();
            string[] classes = { "pin-in", "pin-out", "pin-power", "pin-other" };
            for (int g = 0; g < classes.Length; g++)
            {
                if (!ReviewPins.Columns[g].CellStyleClasses.Contains(classes[g]))
                    ReviewPins.Columns[g].CellStyleClasses.Add(classes[g]);
            }
            ReviewPins.Columns[3].IsVisible = pins != null && pins[3].Count > 0;
            ReviewPins.IsVisible = rows.Count > 0;
            ReviewPins.ItemsSource = rows;
        }

        // a click on a pin puts its number in the Text field, where Enter accepts it
        // the pin grid's hint is about the cell under the mouse
        private void OnReviewPinMoved(object? sender, Avalonia.Input.PointerEventArgs e)
        {
            DataGridCell? cell = (e.Source as Avalonia.Visual)?.FindAncestorOfType<DataGridCell>(true);
            string hint = "Click a pin: its number goes in the Text field, Enter there accepts it";
            if (cell?.DataContext is PinRow row && cell.Content is TextBlock text)
            {
                int column = text.Text == row.Input ? 0 : text.Text == row.Output ? 1 : text.Text == row.Power ? 2 : 3;
                int number = string.IsNullOrEmpty(text.Text) ? 0 : row.Numbers[column];
                if (number != 0)
                    hint = "Pin " + number.ToString(CultureInfo.InvariantCulture) + " is settled on the page.";
                for (int i = 0; i < _reviewOpenPins.Count; i++)
                {
                    if (_reviewOpenPins[i].Number == number)
                        hint = _reviewOpenPins[i].Hint;
                }
            }
            ToolTip.SetTip(ReviewPins, hint);
        }

        private void OnReviewPinPressed(object? sender, DataGridCellPointerPressedEventArgs e)
        {
            int column = ReviewPins.Columns.IndexOf(e.Column);
            if (e.Row.DataContext is not PinRow row || column < 0 || row.Numbers[column] == 0)
                return;
            string number = row.Numbers[column].ToString(CultureInfo.InvariantCulture);
            // after the grid has taken the click, else it takes the keyboard back
            Avalonia.Threading.Dispatcher.UIThread.Post(() => TakePin(number), Avalonia.Threading.DispatcherPriority.Background);
        }

        // labels with their values, one row each
        private static void FillFields(Grid grid, List<(string Label, string Value)> fields)
        {
            grid.Children.Clear();
            grid.RowDefinitions.Clear();
            for (int i = 0; i < fields.Count; i++)
            {
                grid.RowDefinitions.Add(new RowDefinition(GridLength.Auto));
                TextBlock label = new() { Text = fields[i].Label, FontWeight = Avalonia.Media.FontWeight.SemiBold, Margin = new Avalonia.Thickness(0, 1, 10, 1) };
                TextBlock value = new() { Text = fields[i].Value, TextWrapping = Avalonia.Media.TextWrapping.Wrap, Margin = new Avalonia.Thickness(0, 1) };
                Grid.SetRow(label, i);
                Grid.SetRow(value, i);
                Grid.SetColumn(value, 1);
                grid.Children.Add(label);
                grid.Children.Add(value);
            }
        }

        /// <summary>
        /// Gets the chip fields as shown, one "label: value" line each.
        /// </summary>
        public string ReviewChipText
        {
            get
            {
                StringBuilder sb = new();
                for (int i = 0; i + 1 < ReviewChip.Children.Count; i += 2)
                    sb.Append(((TextBlock)ReviewChip.Children[i]).Text).Append(": ").Append(((TextBlock)ReviewChip.Children[i + 1]).Text).Append('\n');
                return sb.ToString();
            }
        }

        // marks the picked box's row in the list and brings it into view
        private void ShowPickedRow()
        {
            ReviewRow? found = null;
            for (int i = 0; i < _reviewShown.Count; i++)
            {
                if (_reviewShown[i].Box == _reviewPicked)
                    found = _reviewShown[i];
            }
            ReviewList.SelectedItem = found;
            // the grid knows its rows after the next layout
            if (found != null)
                Avalonia.Threading.Dispatcher.UIThread.Post(() => ReviewList.ScrollIntoView(found, null), Avalonia.Threading.DispatcherPriority.Background);
        }

        // the shortlist and the bar change the list's height: the picked row stays in sight
        private void OnReviewListSized(object? sender, SizeChangedEventArgs e)
        {
            Avalonia.Threading.Dispatcher.UIThread.Post(
                () =>
                {
                    if (ReviewList.SelectedItem is ReviewRow row)
                        ReviewList.ScrollIntoView(row, null);
                },
                Avalonia.Threading.DispatcherPriority.Background);
        }

        private bool PickedIsPin() => _session?.Editor.Root.ReviewBoxes is { } boxes && _reviewPicked >= 1 && _reviewPicked <= boxes.Count && boxes[_reviewPicked - 1].Kind == ReviewBoxes.KindPin;

        private void TakePin(string number)
        {
            if (!PickedIsPin())
                return;
            ReviewText.Text = number;
            // the list may be in its own window: Enter must reach the Text field
            if (_reviewChipWindow != null)
                Activate();
            ReviewText.Focus();
            ReviewText.CaretIndex = number.Length;
        }

        /// <summary>
        /// Shows the chip of the picked pin box (its pins and its picture) in a window of its own,
        /// as the "Own window" button does. The window follows the box picked; closing it puts the
        /// chip back in the panel.
        /// </summary>
        /// <returns>
        /// The window.
        /// </returns>
        public Window OpenReviewChipWindow()
        {
            if (_reviewChipWindow != null)
            {
                _reviewChipWindow.Activate();
                return _reviewChipWindow;
            }
            Window w = new()
            {
                Title = "Chip at the picked pin number",
                Icon = new WindowIcon(Avalonia.Platform.AssetLoader.Open(new Uri("avares://RetroSchematic/Assets/RetroSchematic.ico"))),
                Width = 1000,
                Height = 800,
            };
            w.Bind(BackgroundProperty, w.GetResourceObservable("UiWindowBrush"));
            _reviewChipWindow = w;
            ReviewChipHost.Child = null;
            PlaceReviewChip(260, 10);
            w.Content = ReviewChipBox;
            w.Closed += (s, e) =>
            {
                _reviewChipWindow = null;
                w.Content = null;
                ReviewChipHost.Child = ReviewChipBox;
                PlaceReviewChip(220, 0);
                ShowReviewChip();
            };
            // it shows a box of the open sheet: closed when another sheet is shown
            KeepForSheet(w);
            w.Show(this);
            return w;
        }

        // in the panel the fields have less height, and without the chip the list takes its place
        private void PlaceReviewChip(double fieldsHeight, double margin)
        {
            bool inPanel = _reviewChipWindow == null;
            ReviewChipScroll.MaxHeight = fieldsHeight;
            ReviewChipBox.Margin = new Avalonia.Thickness(margin);
            ReviewChipOut.IsVisible = inPanel;
            ReviewPinRows.RowDefinitions[1].Height = inPanel ? new GridLength(0) : new GridLength(2, GridUnitType.Star);
            ReviewShortBar.IsVisible = !inPanel;
            // one over the other in the Details column, side by side in the own window
            ReviewChipSplit.RowDefinitions = new RowDefinitions(inPanel ? "4*,Auto,5*" : "*");
            ReviewChipSplit.ColumnDefinitions = new ColumnDefinitions(inPanel ? "*" : "5*,Auto,4*");
            Grid.SetRow(ReviewChipBar, inPanel ? 1 : 0);
            Grid.SetColumn(ReviewChipBar, inPanel ? 0 : 1);
            Grid.SetRow(ReviewChipDraw, inPanel ? 2 : 0);
            Grid.SetColumn(ReviewChipDraw, inPanel ? 0 : 2);
            ReviewChipBar.Width = inPanel ? double.NaN : 8;
            ReviewChipBar.Height = inPanel ? 8 : double.NaN;
            ReviewChipBar.Margin = inPanel ? new Avalonia.Thickness(0, 4) : new Avalonia.Thickness(4, 0);
            ReviewChipBar.ResizeDirection = inPanel ? GridResizeDirection.Rows : GridResizeDirection.Columns;
            ReviewChipBar.Cursor = new Avalonia.Input.Cursor(inPanel ? Avalonia.Input.StandardCursorType.SizeNorthSouth : Avalonia.Input.StandardCursorType.SizeWestEast);
            ShowChipInDetails();
        }

        // the Details column shows the chip while boxes are checked (unless it has its own window),
        // else the details; each keeps the width the user dragged it to
        private void ShowChipInDetails()
        {
            bool chip = ReviewPanel.IsVisible && _reviewChipWindow == null;
            if (ReviewChipHost.IsVisible == chip)
                return;
            // the right panel of the frame (Details or Chip info): each keeps its own width
            if (chip)
                _detailsWidth = Frame.RightPanelWidth;
            else
                _chipWidth = Frame.RightPanelWidth;
            Frame.RightPanelWidth = chip ? _chipWidth : _detailsWidth;
            ReviewChipHost.IsVisible = chip;
            DetailsBody.IsVisible = !chip;
        }

        private void OnReviewChipOut(object? sender, RoutedEventArgs e) => OpenReviewChipWindow();

        private void OnReviewChipFit(object? sender, RoutedEventArgs e) => FitChipPicture();

        // accepts the picked box; a pin number the chip already has elsewhere is warned about first
        // and accepted only when the user accepts it once more
        private void AcceptPicked() => PageChecks.Accept();

        private string WarningNow() => PageChecks.WarningNow();

        // shown while the text is typed, before anything is accepted
        private void ShowWarning() => PageChecks.ShowWarning();

        // the chip's pins that are not settled yet
        private void FillShortlist(bool known)
        {
            List<ShortPin> list = known ? PinOwners.Shortlist(_session!.Editor.Root, _reviewPicked, _session.Editor.Catalog) : new();
            ReviewChipView.Mark(list);
            ReviewShort.ItemsSource = list;
            // its numbers go in the Text field of a pin box; another box has no use for them
            ReviewShortRow.IsVisible = list.Count > 0 && PickedIsPin();
            _reviewOpenPins = list;
            ReviewShortButtons.Children.Clear();
            DetachAll("ui.review.take-pin");
            ReviewUnsureButtons.Children.Clear();
            for (int i = 0; i < list.Count; i++)
            {
                string number = list[i].Number.ToString(CultureInfo.InvariantCulture);
                Button b = new()
                {
                    Content = number + " " + list[i].Name + (list[i].Found ? " (" + list[i].Status.Replace("unsure: ", "", StringComparison.Ordinal) + ")" : ""),
                    Background = GroupFill(list[i].Group),
                    Padding = new Avalonia.Thickness(6, 2),
                    Margin = new Avalonia.Thickness(0, 2, 4, 2),
                    FontSize = 13,
                };
                ToolTip.SetTip(b, list[i].Hint + "\nClick: puts " + number + " in the Text field");
                Bind("ui.review.take-pin", b, number, (s, e) => TakePin(number));
                (list[i].Found ? ReviewUnsureButtons : ReviewShortButtons).Children.Add(b);
            }
            ReviewShortHead.IsVisible = ReviewShortButtons.Children.Count > 0;
            ReviewUnsureHead.IsVisible = ReviewUnsureButtons.Children.Count > 0;
        }

        // the row in its pin group's colour
        private void OnReviewShortRow(object? sender, DataGridRowEventArgs e)
        {
            if (e.Row.DataContext is ShortPin p)
                e.Row.Background = GroupFill(p.Group);
        }

        private void OnReviewShortPressed(object? sender, DataGridCellPointerPressedEventArgs e)
        {
            if (e.Row.DataContext is not ShortPin p)
                return;
            string number = p.Number.ToString(CultureInfo.InvariantCulture);
            // after the grid has taken the click, else it takes the keyboard back
            Avalonia.Threading.Dispatcher.UIThread.Post(() => TakePin(number), Avalonia.Threading.DispatcherPriority.Background);
        }

        private void OnReviewTextKey(object? sender, Avalonia.Input.KeyEventArgs e)
        {
            if (e.Key != Avalonia.Input.Key.Enter)
                return;
            AcceptPicked();
            e.Handled = true;
        }

        // pin numbers and codes are shown only when asked for: a page has hundreds
        private bool ShowsText => PageChecks.ShowsText;

        // the first box after this one (round to the start) that is not checked, else 0
        private int NextNotChecked(int after) => PageChecks.NextNotChecked(after);

        // the list: every box of the card (or of one state), in page and file order
        private void FillReviewList()
        {
            _fillingReview = true;
            try
            {
                if (ReviewFilter.ItemCount == 0)
                {
                    ReviewFilter.ItemsSource = new[] { FilterAll, "not-checked", "accepted", "rejected", "fixed", "added" };
                    ReviewFilter.SelectedIndex = 0;
                }
                if (ReviewKindFilter.ItemCount == 0)
                {
                    ReviewKindFilter.ItemsSource = new[] { KindAll, ReviewBoxes.KindChip, ReviewBoxes.KindGate, KindSettle, ReviewBoxes.KindPin, ReviewBoxes.KindCode };
                    ReviewKindFilter.SelectedIndex = 0;
                }
                _reviewRows.Clear();
                Netlist? n = _session?.Editor.Root;
                List<ReviewBox>? boxes = n?.ReviewBoxes;
                _reviewRows.AddRange(PageChecks.Rows());
                _reviewShown.Clear();
                for (int i = 0; i < _reviewRows.Count; i++)
                    _reviewShown.Add(RowOf(_reviewRows[i], boxes![_reviewRows[i] - 1]));
                if (_reviewView == null)
                {
                    _reviewView = new DataGridCollectionView(_reviewShown);
                    ReviewList.ItemsSource = _reviewView;
                }
                else
                {
                    _reviewView.Refresh();
                }
                ShowPickedRow();
                ReviewSummary.Text = PageChecks.Summary();
                if (_reviewPicked > (boxes?.Count ?? 0))
                    _reviewPicked = 0;
                if (_reviewPicked == 0)
                {
                    FillFields(ReviewPicked, new List<(string, string)> { ("Box", "pick one in the list") });
                    ReviewComment.Text = "";
                }
            }
            finally
            {
                _fillingReview = false;
            }
        }

        // "Chips side by side": every page of the card through SideBySide (offline, no model); the new
        // boxes go in as not checked, in one undo step, and the box list and Import card section follow
        private void OnSideBySide(object? sender, RoutedEventArgs e)
        {
            if (_session == null)
                return;
            int sources = _session.Editor.Root.Sources?.Count ?? 0;
            List<ReviewBox> all = new();
            try
            {
                for (int s = 1; s <= sources; s++)
                {
                    byte[] picture = _session.Editor.SourcePicture(s, 300, out int? dpi);
                    if (dpi == null)
                        all.AddRange(SideBySide.Boxes(_session.Editor.Root, s, GreyImage.FromEncoded(picture), DateTimeOffset.Now));
                }
                _session.Editor.AddFoundReviewBoxes(all);
            }
            catch (SheetEditException ex)
            {
                ReadStatus.Text = ex.Message;
                return;
            }
            ReadStatus.Text = all.Count.ToString(CultureInfo.InvariantCulture) + " chip box(es) added for chips drawn side by side, not checked.";
            ShowEditState();
            FillReviewList();
            FillImportSteps();
        }

        private void ShowReviewPanel()
        {
            bool on = ReviewOn;
            if (ReviewPanel.IsVisible != on)
            {
                // the width the user dragged it to comes back when it is shown again
                ColumnDefinition column = ViewArea.ColumnDefinitions[2];
                if (!on)
                    _reviewWidth = column.Width;
                column.MinWidth = on ? 320 : 0;
                column.Width = on ? _reviewWidth : new GridLength(0);
                ReviewSideBar.IsVisible = on;
                ReviewPanel.IsVisible = on;
                ShowChipInDetails();
                FillImportSteps();
            }
            if (!on)
            {
                ShowFixArmed(false);
                _reviewAddKind = "";
            }
        }

        // the review boxes of a page as marks: the picked one in the pick colour, a checked one
        // solid, one not checked dashed; the label says the code read and the state
        private List<FindMark> ReviewMarks(int source) => PageChecks.Marks(source);

        // a click on the page while checking: the smallest review box under it is picked
        private void ClickReviewBox(double x, double y) => PageChecks.ClickAt(x, y);

        private static string ShortState(ReviewState s) => PageBoxCheck.ShortState(s);

        private static string Line(int index, ReviewBox b) => PageBoxCheck.Line(index, b);

        private static ReviewRow RowOf(int index, ReviewBox b) => PageBoxCheck.RowOf(index, b);

        // the fields of the picked box in one line, for the control answers
        private static string DescribeLine(int index, ReviewBox b) => PageBoxCheck.DescribeLine(index, b);

        private static List<(string Label, string Value)> Describe(int index, ReviewBox b) => PageBoxCheck.Describe(index, b);
    }
}
