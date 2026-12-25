//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System.Collections.Generic;
using System.Globalization;
using System.Text;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Input;
using Avalonia.Interactivity;
using Avalonia.Layout;
using Avalonia.Media;
using RetroSchematic.Desktop;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Model;

namespace RetroSchematic.Browser
{
    /// <summary>
    /// The web page's panel for checking the boxes stored on a card's original pages, one by
    /// one: the list of boxes with its filters, the picked box and what was read in it, the
    /// code, type, text and comment to type for it, and Accept, Reject, Not checked, Next, Fix
    /// and the four Add buttons.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The same check as the desktop program's on its Original view, with the same state, rules
    /// and words (<see cref="PageBoxCheck"/>). Not here: what the desktop program shows about
    /// the chip a box stands at (its pins, its picture, the piece of the board photo) and the
    /// guesses of the reader.
    /// </para>
    /// </remarks>
    internal sealed class PageCheckPanel : DockPanel
    {
        private readonly PageBoxCheck _check;
        private readonly IPageBoxCheckHost _host;
        private readonly SelectableTextBlock _summary = new() { TextWrapping = TextWrapping.Wrap };
        private readonly ComboBox _state = new() { MinWidth = 120, VerticalAlignment = VerticalAlignment.Center };
        private readonly ComboBox _kind = new() { MinWidth = 110, VerticalAlignment = VerticalAlignment.Center };
        private readonly CheckBox _hideAccepted = new() { Content = "Hide accepted", VerticalAlignment = VerticalAlignment.Center };
        private readonly CheckBox _leastCertain = new() { Content = "Least certain first", VerticalAlignment = VerticalAlignment.Center };
        private readonly Button _close = new() { Content = "Close", VerticalAlignment = VerticalAlignment.Center };
        private readonly ListBox _list = UiFonts.Mono(new ListBox());
        private readonly SelectableTextBlock _picked = new() { TextWrapping = TextWrapping.Wrap };
        private readonly SelectableTextBlock _warning = new() { TextWrapping = TextWrapping.Wrap, FontWeight = FontWeight.Bold, IsVisible = false };
        private readonly StackPanel _readingRow = new() { Orientation = Orientation.Horizontal, Spacing = 8, IsVisible = false };
        private readonly StackPanel _textRow = new() { Orientation = Orientation.Horizontal, Spacing = 8, IsVisible = false };
        private readonly TextBox _code = new() { MinWidth = 70, VerticalAlignment = VerticalAlignment.Center };
        private readonly TextBox _type = new() { MinWidth = 90, VerticalAlignment = VerticalAlignment.Center };
        private readonly TextBox _text = new() { MinWidth = 90, VerticalAlignment = VerticalAlignment.Center };
        private readonly TextBox _comment = new() { MinWidth = 220, VerticalAlignment = VerticalAlignment.Center };
        private readonly Button _accept = new() { Content = "Accept (A)" };
        private readonly Button _reject = new() { Content = "Reject (R)" };
        private readonly Button _reset = new() { Content = "Not checked (U)" };
        private readonly Button _next = new() { Content = "Next (N)" };
        private readonly Button _fix = new() { Content = "Fix (F)" };
        private readonly Button _addChip = new() { Content = "Add chip (C)" };
        private readonly Button _addGate = new() { Content = "Add gate (G)" };
        private readonly Button _addPin = new() { Content = "Add pin (P)" };
        private readonly Button _addCode = new() { Content = "Add code (K)" };

        // the box number (1 = first) of each line of the list, in the list's order
        private List<int> _rows = new();

        // true while the list or the fields are filled, so their change events are no picks
        private bool _filling;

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
        /// <param name="host">
        /// The page, which draws the boxes on the original page.
        /// </param>
        internal PageCheckPanel(PageBoxCheck check, IPageBoxCheckHost host)
        {
            _check = check;
            _host = host;
            Margin = new Thickness(10, 6);
            // the compact rows of the side lists (Styles/SideList.axaml): the list has little height
            // under the picture, and rows of the standard height left two or three in view
            _list.Classes.Add("side-list");
            _state.ItemsSource = new[] { PageBoxCheck.FilterAll, "not-checked", "accepted", "rejected", "fixed", "added" };
            _state.SelectedIndex = 0;
            _kind.ItemsSource = new[] { PageBoxCheck.KindAll, ReviewBoxes.KindChip, ReviewBoxes.KindGate, PageBoxCheck.KindSettle, ReviewBoxes.KindPin, ReviewBoxes.KindCode };
            _kind.SelectedIndex = 0;
            _warning.Bind(TextBlock.ForegroundProperty, _warning.GetResourceObservable("UiFaultTextBrush"));

            StackPanel top = new() { Orientation = Orientation.Horizontal, Spacing = 8, Margin = new Thickness(0, 4) };
            top.Children.Add(new TextBlock { Text = "Show:", VerticalAlignment = VerticalAlignment.Center });
            top.Children.Add(_state);
            top.Children.Add(_kind);
            top.Children.Add(_hideAccepted);
            top.Children.Add(_leastCertain);
            top.Children.Add(_close);

            _readingRow.Children.Add(new TextBlock { Text = "Code:", VerticalAlignment = VerticalAlignment.Center });
            _readingRow.Children.Add(_code);
            _readingRow.Children.Add(new TextBlock { Text = "Type:", VerticalAlignment = VerticalAlignment.Center });
            _readingRow.Children.Add(_type);
            _textRow.Children.Add(new TextBlock { Text = "Text:", VerticalAlignment = VerticalAlignment.Center });
            _textRow.Children.Add(_text);
            StackPanel fields = new() { Orientation = Orientation.Horizontal, Spacing = 8, Margin = new Thickness(0, 4) };
            fields.Children.Add(_readingRow);
            fields.Children.Add(_textRow);
            fields.Children.Add(new TextBlock { Text = "Comment:", VerticalAlignment = VerticalAlignment.Center });
            fields.Children.Add(_comment);

            WrapPanel buttons = new() { Orientation = Orientation.Horizontal };
            Button[] all = { _accept, _reject, _reset, _next, _fix, _addChip, _addGate, _addPin, _addCode };
            for (int i = 0; i < all.Length; i++)
            {
                all[i].Margin = new Thickness(0, 0, 4, 4);
                buttons.Children.Add(all[i]);
            }
            ToolTip.SetTip(_accept, "The box is right, with the code and type or the text in the fields");
            ToolTip.SetTip(_reject, "Nothing of this kind is in the box");
            ToolTip.SetTip(_reset, "Take the verdict back");
            ToolTip.SetTip(_next, "Pick the next box in the list that is not checked");
            ToolTip.SetTip(_fix, "Then drag on the page: inside the box moves it, at a corner sizes it, elsewhere draws the right box. Esc ends");
            ToolTip.SetTip(_addChip, "Then drag a box round a chip that has none");
            ToolTip.SetTip(_addGate, "Then drag a box round a gate that has none");
            ToolTip.SetTip(_addPin, "Then drag a box round a pin number that has none, and type the number");
            ToolTip.SetTip(_addCode, "Then drag a box round a position code that has none, and type the code");
            ToolTip.SetTip(_text, "The pin number or position code in the box; Enter accepts");
            ToolTip.SetTip(_comment, "What is wrong (stored with the verdict)");

            StackPanel under = new() { Spacing = 2 };
            under.Children.Add(_picked);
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

            _state.SelectionChanged += OnFilter;
            _kind.SelectionChanged += OnFilter;
            _hideAccepted.IsCheckedChanged += OnOrder;
            _leastCertain.IsCheckedChanged += OnOrder;
            _list.SelectionChanged += OnListPicked;
            _text.TextChanged += OnTextChanged;
            _text.KeyDown += OnTextKey;
            _accept.Click += OnAccept;
            _reject.Click += OnReject;
            _reset.Click += OnReset;
            _next.Click += OnNext;
            _fix.Click += OnFix;
            _addChip.Click += OnAddChip;
            _addGate.Click += OnAddGate;
            _addPin.Click += OnAddPin;
            _addCode.Click += OnAddCode;
            _close.Click += OnClose;
        }

        /// <summary>
        /// Gets the kind the list shows.
        /// </summary>
        internal string KindFilter => _kind.SelectedItem as string ?? PageBoxCheck.KindAll;

        /// <summary>
        /// Gets the state the list shows.
        /// </summary>
        internal string StateFilter => _state.SelectedItem as string ?? PageBoxCheck.FilterAll;

        /// <summary>
        /// Gets a value indicating whether accepted boxes are left out of the list.
        /// </summary>
        internal bool HideAccepted => _hideAccepted.IsChecked == true;

        /// <summary>
        /// Gets a value indicating whether the list has the least certain boxes first.
        /// </summary>
        internal bool LeastCertain => _leastCertain.IsChecked == true;

        /// <summary>
        /// Gets the boxes the list shows, in its order (1 = the card's first box).
        /// </summary>
        internal List<int> Rows => _rows;

        /// <summary>
        /// Gets the kind picker.
        /// </summary>
        internal ComboBox Kind => _kind;

        /// <summary>
        /// Gets the list of boxes.
        /// </summary>
        internal ListBox List => _list;

        /// <summary>
        /// Gets the position code field of a chip or gate box.
        /// </summary>
        internal TextBox Code => _code;

        /// <summary>
        /// Gets the chip type field of a chip or gate box.
        /// </summary>
        internal TextBox Type => _type;

        /// <summary>
        /// Gets the text field of a pin number or code box.
        /// </summary>
        internal TextBox Text => _text;

        /// <summary>
        /// Gets the comment field.
        /// </summary>
        internal TextBox Comment => _comment;

        /// <summary>
        /// Gets the summary line's text.
        /// </summary>
        internal string Summary => _summary.Text ?? "";

        /// <summary>
        /// Gets the lines about the picked box.
        /// </summary>
        internal string PickedText => _picked.Text ?? "";

        /// <summary>
        /// Fills the summary and the list from the card and the filters. Called when the panel
        /// opens and after every change.
        /// </summary>
        internal void Fill()
        {
            _filling = true;
            try
            {
                List<ReviewBox>? boxes = _host.Session?.Editor.Root.ReviewBoxes;
                _rows = _check.Rows();
                List<string> lines = new(_rows.Count);
                for (int i = 0; i < _rows.Count; i++)
                {
                    ReviewRow r = PageBoxCheck.RowOf(_rows[i], boxes![_rows[i] - 1]);
                    lines.Add(string.Format(CultureInfo.InvariantCulture, "{0,4}  p{1,-2} {2,-8} {3,-6} {4,-6} {5,-10} {6,-9} {7:0.00}  {8}",
                        r.Box, r.Page, r.Kind, r.Text, r.Chip, r.Type, r.State, r.Score, r.Comment));
                }
                _list.ItemsSource = lines;
                _list.SelectedIndex = _rows.IndexOf(_check.Picked);
                _summary.Text = _check.Counts() ?? "This card has no boxes to check. The desktop program's page reader makes them.";
                if (_check.Picked > (boxes?.Count ?? 0))
                    _check.Picked = 0;
                if (_check.Picked == 0)
                {
                    _picked.Text = "Box: pick one in the list, or click one on the page.";
                    _comment.Text = "";
                }
            }
            finally
            {
                _filling = false;
            }
        }

        /// <summary>
        /// Shows a box that was picked: its fields, what was read in it, and its line in the list.
        /// </summary>
        /// <param name="index">
        /// The box's number (1 = first).
        /// </param>
        /// <param name="b">
        /// The box.
        /// </param>
        internal void ShowPicked(int index, ReviewBox b)
        {
            _filling = true;
            try
            {
                bool text = ReviewBoxes.IsText(b.Kind);
                _comment.Text = b.Comment ?? "";
                _textRow.IsVisible = text;
                _text.Text = b.Text ?? "";
                // a chip or gate box: the position code and chip type read at it, for the person to
                // keep or correct (stored with the verdict)
                _readingRow.IsVisible = !text;
                _code.Text = b.Code ?? "";
                _type.Text = b.Type ?? "";
                List<(string Label, string Value)> fields = PageBoxCheck.Describe(index, b);
                StringBuilder sb = new();
                for (int i = 0; i < fields.Count; i++)
                    sb.Append(i == 0 ? "" : "\n").Append(fields[i].Label).Append(": ").Append(fields[i].Value);
                _picked.Text = sb.ToString();
                _list.SelectedIndex = _rows.IndexOf(index);
            }
            finally
            {
                _filling = false;
            }
            _check.ShowWarning();
        }

        /// <summary>
        /// Makes ready for a box about to be drawn: the list shows that kind, the comment is
        /// emptied and no line is picked.
        /// </summary>
        /// <param name="kind">
        /// The kind of box.
        /// </param>
        internal void Adding(string kind)
        {
            // a drawn box must be in the list it is picked from
            if (ReviewBoxes.IsText(kind) != _check.ShowsText)
            {
                _filling = true;
                _kind.SelectedItem = ReviewBoxes.IsText(kind) ? PageBoxCheck.KindSettle : PageBoxCheck.KindAll;
                _filling = false;
                Fill();
            }
            _filling = true;
            _comment.Text = "";
            _picked.Text = "Box: drawing a new " + kind + " box";
            _list.SelectedIndex = -1;
            _filling = false;
        }

        /// <summary>
        /// Shows whether Fix is on.
        /// </summary>
        /// <param name="on">
        /// True while the next drag fixes the picked box.
        /// </param>
        internal void ShowFix(bool on) => _fix.Content = on ? "Fixing (Esc ends)" : "Fix (F)";

        /// <summary>
        /// Shows a warning about the text typed, or takes it away.
        /// </summary>
        /// <param name="text">
        /// The warning; empty for none.
        /// </param>
        internal void ShowWarning(string text)
        {
            _warning.Text = text;
            _warning.IsVisible = text.Length > 0;
        }

        /// <summary>
        /// Puts the keyboard in the text field.
        /// </summary>
        internal void FocusText() => _text.Focus();

        /// <summary>
        /// Picks the next box in the list that is not checked, and says so when there is none.
        /// </summary>
        internal void Next()
        {
            if (_check.PickNextUnchecked(_rows) == 0)
                _host.CheckSay("Every box in the list is checked.");
        }

        // another list: the box being fixed is let go
        private void OnFilter(object? sender, SelectionChangedEventArgs e)
        {
            if (_filling)
                return;
            _check.SetFix(false);
            Fill();
            _host.CheckRedraw();
        }

        private void OnOrder(object? sender, RoutedEventArgs e) => Fill();

        private void OnListPicked(object? sender, SelectionChangedEventArgs e)
        {
            int i = _list.SelectedIndex;
            if (_filling || i < 0 || i >= _rows.Count)
                return;
            _check.Pick(_rows[i]);
        }

        private void OnTextChanged(object? sender, TextChangedEventArgs e)
        {
            if (!_filling)
                _check.ShowWarning();
        }

        private void OnTextKey(object? sender, KeyEventArgs e)
        {
            if (e.Key != Key.Enter)
                return;
            _check.Accept();
            e.Handled = true;
        }

        private void OnAccept(object? sender, RoutedEventArgs e) => _check.Accept();

        private void OnReject(object? sender, RoutedEventArgs e) => _check.SetPicked(ReviewState.Rejected);

        private void OnReset(object? sender, RoutedEventArgs e) => _check.SetPicked(ReviewState.NotChecked);

        private void OnNext(object? sender, RoutedEventArgs e) => Next();

        private void OnFix(object? sender, RoutedEventArgs e) => _check.ArmFix();

        private void OnAddChip(object? sender, RoutedEventArgs e) => _check.ArmAdd(ReviewBoxes.KindChip);

        private void OnAddGate(object? sender, RoutedEventArgs e) => _check.ArmAdd(ReviewBoxes.KindGate);

        private void OnAddPin(object? sender, RoutedEventArgs e) => _check.ArmAdd(ReviewBoxes.KindPin);

        private void OnAddCode(object? sender, RoutedEventArgs e) => _check.ArmAdd(ReviewBoxes.KindCode);

        private void OnClose(object? sender, RoutedEventArgs e) => Closed?.Invoke();
    }
}
