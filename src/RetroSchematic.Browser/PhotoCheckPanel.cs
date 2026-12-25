//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System.Collections.Generic;
using System.Globalization;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Interactivity;
using Avalonia.Layout;
using Avalonia.Media;
using RetroSchematic.Desktop;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Model;

namespace RetroSchematic.Browser
{
    /// <summary>
    /// The web page's panel for checking the chips stored on a photo of a board's component
    /// side, one by one: the list of chips with a filter, the picked chip compared with the
    /// drawing, the code, type and comment to type for it, and Accept, Reject, Not checked,
    /// Next, Fix box, Add chip and Clear unchecked.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The same check as the desktop program's on its PCB front view, with the same state, rules
    /// and words (<see cref="PhotoChipCheck"/>). Not here: Find chips, which needs the page
    /// reader, and the picture of the chip's case with its pins.
    /// </para>
    /// </remarks>
    internal sealed class PhotoCheckPanel : DockPanel
    {
        private readonly PhotoChipCheck _check;
        private readonly SelectableTextBlock _summary = new() { TextWrapping = TextWrapping.Wrap };
        private readonly ComboBox _filter = new() { MinWidth = 130, VerticalAlignment = VerticalAlignment.Center };
        private readonly CheckBox _hideAccepted = new() { Content = "Hide accepted", VerticalAlignment = VerticalAlignment.Center };
        private readonly Button _clear = new() { Content = "Clear unchecked", VerticalAlignment = VerticalAlignment.Center };
        private readonly Button _close = new() { Content = "Close", VerticalAlignment = VerticalAlignment.Center };
        private readonly ListBox _list = UiFonts.Mono(new ListBox());
        private readonly SelectableTextBlock _chipText = new() { TextWrapping = TextWrapping.Wrap, FontWeight = FontWeight.Bold };
        private readonly SelectableTextBlock _match = new() { TextWrapping = TextWrapping.Wrap };
        private readonly SelectableTextBlock _warning = new() { TextWrapping = TextWrapping.Wrap, FontWeight = FontWeight.Bold, IsVisible = false };
        private readonly TextBox _code = new() { MinWidth = 70, VerticalAlignment = VerticalAlignment.Center };
        private readonly TextBox _type = new() { MinWidth = 90, VerticalAlignment = VerticalAlignment.Center };
        private readonly TextBox _comment = new() { MinWidth = 220, VerticalAlignment = VerticalAlignment.Center };
        private readonly Button _accept = new() { Content = "Accept (A)" };
        private readonly Button _reject = new() { Content = "Reject (R)" };
        private readonly Button _reset = new() { Content = "Not checked (U)" };
        private readonly Button _next = new() { Content = "Next (N)" };
        private readonly Button _fix = new() { Content = "Fix box (F)" };
        private readonly Button _add = new() { Content = "Add chip" };

        // the chip number (1 = first) of each line of the list, in the list's order
        private readonly List<int> _chipOfRow = new();

        // true while the list is filled, so its selection change is not a pick
        private bool _filling;

        // what the list was last filled from
        private Netlist? _root;
        private int _photoIndex = -1;
        private ChipCatalog? _catalog;

        /// <summary>
        /// Called when the panel's Close button is pressed.
        /// </summary>
        internal delegate void ClosedHandler();

        /// <summary>
        /// Raised when the panel is closed with its button.
        /// </summary>
        internal event ClosedHandler? Closed;

        /// <summary>
        /// Creates the panel over a check.
        /// </summary>
        /// <param name="check">
        /// The check's state and rules.
        /// </param>
        internal PhotoCheckPanel(PhotoChipCheck check)
        {
            _check = check;
            Margin = new Thickness(10, 6);
            // the compact rows of the side lists (Styles/SideList.axaml): the list has little height
            // under the picture, and rows of the standard height left two or three in view
            _list.Classes.Add("side-list");
            _filter.ItemsSource = new[] { "all", "not checked", "accepted", "rejected", "fixed", "added" };
            _filter.SelectedIndex = 0;
            _warning.Bind(TextBlock.ForegroundProperty, _warning.GetResourceObservable("UiFaultTextBrush"));

            StackPanel top = new() { Orientation = Orientation.Horizontal, Spacing = 8, Margin = new Thickness(0, 4) };
            top.Children.Add(new TextBlock { Text = "Show:", VerticalAlignment = VerticalAlignment.Center });
            top.Children.Add(_filter);
            top.Children.Add(_hideAccepted);
            top.Children.Add(_clear);
            top.Children.Add(_close);

            StackPanel fields = new() { Orientation = Orientation.Horizontal, Spacing = 8, Margin = new Thickness(0, 4) };
            fields.Children.Add(new TextBlock { Text = "Code:", VerticalAlignment = VerticalAlignment.Center });
            fields.Children.Add(_code);
            fields.Children.Add(new TextBlock { Text = "Type:", VerticalAlignment = VerticalAlignment.Center });
            fields.Children.Add(_type);
            fields.Children.Add(new TextBlock { Text = "Comment:", VerticalAlignment = VerticalAlignment.Center });
            fields.Children.Add(_comment);

            WrapPanel buttons = new() { Orientation = Orientation.Horizontal };
            Button[] all = { _accept, _reject, _reset, _next, _fix, _add };
            for (int i = 0; i < all.Length; i++)
            {
                all[i].Margin = new Thickness(0, 0, 4, 4);
                buttons.Children.Add(all[i]);
            }
            ToolTip.SetTip(_accept, "The box holds one whole chip and the type is right");
            ToolTip.SetTip(_reject, "No chip in the box, or two chips in one box");
            ToolTip.SetTip(_reset, "Take the verdict back");
            ToolTip.SetTip(_next, "Pick the next chip not checked; what you typed is kept");
            ToolTip.SetTip(_fix, "Then drag on the photo: inside the box moves it, at a corner sizes it, elsewhere draws the right box");
            ToolTip.SetTip(_add, "Then drag a box round a chip that has none");
            ToolTip.SetTip(_clear, "Take the boxes not checked off this photo; decided chips stay");
            ToolTip.SetTip(_comment, "What is wrong (stored with the verdict)");

            StackPanel under = new() { Spacing = 2 };
            under.Children.Add(_chipText);
            under.Children.Add(_match);
            under.Children.Add(_warning);
            under.Children.Add(fields);
            under.Children.Add(buttons);

            SetDock(_summary, Dock.Top);
            SetDock(top, Dock.Top);
            SetDock(under, Dock.Bottom);
            Children.Add(_summary);
            Children.Add(top);
            Children.Add(under);
            Children.Add(_list);

            _filter.SelectionChanged += OnFilter;
            _hideAccepted.IsCheckedChanged += OnHide;
            _list.SelectionChanged += OnListPicked;
            _code.LostFocus += OnFieldLeft;
            _type.LostFocus += OnFieldLeft;
            _comment.LostFocus += OnFieldLeft;
            _accept.Click += OnAccept;
            _reject.Click += OnReject;
            _reset.Click += OnReset;
            _next.Click += OnNext;
            _fix.Click += OnFix;
            _add.Click += OnAdd;
            _clear.Click += OnClear;
            _close.Click += OnClose;
        }

        /// <summary>
        /// Gets the code typed for the picked chip.
        /// </summary>
        internal TextBox Code => _code;

        /// <summary>
        /// Gets the type typed for the picked chip.
        /// </summary>
        internal TextBox Type => _type;

        /// <summary>
        /// Gets the comment typed for the picked chip.
        /// </summary>
        internal TextBox Comment => _comment;

        /// <summary>
        /// Gets the list of the photo's chips.
        /// </summary>
        internal ListBox List => _list;

        /// <summary>
        /// Gets the summary line's text.
        /// </summary>
        internal string Summary => _summary.Text ?? "";

        /// <summary>
        /// Gets the line that names the picked chip.
        /// </summary>
        internal string ChipText => _chipText.Text ?? "";

        /// <summary>
        /// Fills the panel from the photo: the counts, the list, and the picked chip with the
        /// fields to type in. Called when the panel opens and after every pick and change.
        /// </summary>
        /// <param name="root">
        /// The card.
        /// </param>
        /// <param name="photoIndex">
        /// The photo's place in the card's photo list.
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue, or null.
        /// </param>
        /// <returns>
        /// The picked chip compared with the drawing, or null when none is picked.
        /// </returns>
        internal PhotoCheckRow? Fill(Netlist root, int photoIndex, ChipCatalog? catalog)
        {
            _root = root;
            _photoIndex = photoIndex;
            _catalog = catalog;
            BoardPhoto photo = root.Photos![photoIndex];
            int all = photo.Chips?.Count ?? 0;
            _summary.Text = all == 0
                ? "No chips stored on this photo yet. Add chip draws them; the desktop program's Find chips looks for them."
                : PhotoChipCheck.Counts(photo) + " Click a chip on the photo or in the list; A accepts, R rejects, F fixes the box, U takes it back, N goes to the next. Download card keeps it.";
            FillList();
            int picked = _check.Picked;
            bool one = picked >= 0 && picked < all;
            _accept.IsEnabled = one;
            _reject.IsEnabled = one;
            _reset.IsEnabled = one;
            _fix.IsEnabled = one;
            if (!one)
            {
                _check.Picked = -1;
                _chipText.Text = all > 0 ? "No chip picked." : "";
                _match.Text = "";
                _warning.IsVisible = false;
                _type.Text = "";
                _code.Text = "";
                _comment.Text = "";
                _check.Shown = -1;
                return null;
            }
            PhotoChip c = photo.Chips![picked];
            PhotoCheckRow row = PhotoCheck.Compare(root, photoIndex, catalog)[picked];
            _chipText.Text = PhotoChipCheck.ChipLine(picked, c);
            _match.Text = PhotoChipCheck.MatchLine(row);
            _warning.IsVisible = row.Match == PhotoMatch.Differs;
            _warning.Text = PhotoChipCheck.WarningLine(row);
            _type.Text = c.Type ?? row.Type;
            // the code ND gave the chip: the drawing's, when the drawing has a chip at these cells
            _code.Text = c.State != ReviewState.NotChecked || row.DrawingCode.Length == 0 ? c.Code ?? "" : row.DrawingCode;
            _comment.Text = c.Comment ?? "";
            // what the fields were filled with, so a change typed into them is known and kept on leaving
            _check.Shown = picked;
            _check.ShownType = _type.Text;
            _check.ShownCode = _code.Text;
            _check.ShownComment = _comment.Text;
            return row;
        }

        // the list of the photo's chips after the filter, one line each, the picked one selected
        private void FillList()
        {
            if (_root == null || _photoIndex < 0)
                return;
            _filling = true;
            try
            {
                string filter = _filter.SelectedItem as string ?? "all";
                List<PhotoChipRow> rows = PhotoChipCheck.Rows(_root, _photoIndex, _catalog, filter, _hideAccepted.IsChecked == true, _check.Picked, out PhotoChipRow? pick);
                List<string> lines = new(rows.Count);
                _chipOfRow.Clear();
                int at = -1;
                for (int i = 0; i < rows.Count; i++)
                {
                    PhotoChipRow r = rows[i];
                    if (ReferenceEquals(r, pick))
                        at = i;
                    _chipOfRow.Add(r.Chip);
                    lines.Add(string.Format(CultureInfo.InvariantCulture, "{0,3}  {1,-5} {2,-12} {3,-12} {4,-18} {5}",
                        r.Chip, r.Code, r.Type, r.State, r.Match, r.Drawing));
                }
                _list.ItemsSource = lines;
                _list.SelectedIndex = at;
            }
            finally
            {
                _filling = false;
            }
        }

        private void OnFilter(object? sender, SelectionChangedEventArgs e)
        {
            if (!_filling)
                FillList();
        }

        private void OnHide(object? sender, RoutedEventArgs e) => FillList();

        private void OnListPicked(object? sender, SelectionChangedEventArgs e)
        {
            int i = _list.SelectedIndex;
            // the list marks the picked line itself when it is filled: that is no new pick
            if (_filling || i < 0 || i >= _chipOfRow.Count || _chipOfRow[i] - 1 == _check.Picked)
                return;
            _check.Pick(_chipOfRow[i] - 1);
            _check.Zoom();
        }

        private void OnFieldLeft(object? sender, RoutedEventArgs e) => _check.KeepEdits();

        private void OnAccept(object? sender, RoutedEventArgs e) => _check.SetState(ReviewState.Accepted);

        private void OnReject(object? sender, RoutedEventArgs e) => _check.SetState(ReviewState.Rejected);

        private void OnReset(object? sender, RoutedEventArgs e) => _check.SetState(ReviewState.NotChecked);

        private void OnNext(object? sender, RoutedEventArgs e)
        {
            _check.Next();
            _check.Zoom();
        }

        private void OnFix(object? sender, RoutedEventArgs e) => _check.ArmFix();

        private void OnAdd(object? sender, RoutedEventArgs e) => _check.ArmAdd();

        private void OnClear(object? sender, RoutedEventArgs e) => _check.Clear();

        private void OnClose(object? sender, RoutedEventArgs e) => Closed?.Invoke();
    }
}
