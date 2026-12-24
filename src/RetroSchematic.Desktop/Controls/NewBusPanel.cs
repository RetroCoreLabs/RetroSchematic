//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System.Collections.Generic;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Interactivity;
using Avalonia.Layout;
using Avalonia.Media;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// Asks for a new bus: its name and the signals it carries, ticked one by one or by pattern.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The panel holds no logic: the pattern is matched by <see cref="SheetEditor.MatchSignals"/>
    /// and the bus is made by <see cref="SheetEditor.CreateBus"/>. The desktop program shows the
    /// panel in a window, the web page under the drawing.
    /// </para>
    /// </remarks>
    public sealed class NewBusPanel : UserControl
    {
        private readonly SheetSession? _session;
        private readonly HashSet<string> _ticked = new(System.StringComparer.Ordinal);
        private readonly TextBox _patternBox = new() { PlaceholderText = "pattern" };
        private readonly TextBox _filterBox = new() { PlaceholderText = "Filter the list" };
        private readonly TextBlock _countText = new() { VerticalAlignment = VerticalAlignment.Center, Margin = new Thickness(0, 0, 10, 0) };
        private readonly ListBox _signalList = new() { Margin = new Thickness(0, 6) };

        /// <summary>
        /// Raised when the bus was made or Cancel was pressed.
        /// </summary>
        public event PanelClosedHandler? Closed;

        /// <summary>
        /// Creates the panel for a sheet.
        /// </summary>
        /// <param name="session">
        /// The open sheet; null only for the designer, and then nothing can be made.
        /// </param>
        public NewBusPanel(SheetSession? session)
        {
            _session = session;
            OkButton.Classes.Add("accent");

            DockPanel pattern = new();
            DockPanel.SetDock(PatternButton, Dock.Right);
            pattern.Children.Add(PatternButton);
            pattern.Children.Add(_patternBox);

            StackPanel top = new() { Spacing = 6 };
            top.Children.Add(new TextBlock { Text = "Bus name" });
            top.Children.Add(NameBox);
            top.Children.Add(new TextBlock { Text = "Tick signals by pattern (BD*_0, IDATA0-7)" });
            top.Children.Add(pattern);
            top.Children.Add(_filterBox);

            StackPanel buttons = new() { Orientation = Orientation.Horizontal, HorizontalAlignment = HorizontalAlignment.Right, Spacing = 6 };
            buttons.Children.Add(_countText);
            buttons.Children.Add(OkButton);
            buttons.Children.Add(CancelButton);
            Border buttonRow = new() { Child = buttons };
            buttonRow.Classes.Add("dialog-buttons");

            _signalList.Bind(BackgroundProperty, _signalList.GetResourceObservable("UiPanelBrush"));

            DockPanel all = new() { Margin = new Thickness(10) };
            DockPanel.SetDock(top, Dock.Top);
            DockPanel.SetDock(buttonRow, Dock.Bottom);
            DockPanel.SetDock(ProblemText, Dock.Bottom);
            all.Children.Add(top);
            all.Children.Add(buttonRow);
            all.Children.Add(ProblemText);
            all.Children.Add(_signalList);
            Content = all;

            _filterBox.TextChanged += OnFilter;
            FillList();
        }

        /// <summary>
        /// The button that makes the bus; the path is clicked out on the drawing afterwards.
        /// </summary>
        public Button OkButton { get; } = new() { Content = "OK, then click the path" };

        /// <summary>
        /// The Cancel button.
        /// </summary>
        public Button CancelButton { get; } = new() { Content = "Cancel" };

        /// <summary>
        /// The button that ticks every signal the pattern matches.
        /// </summary>
        public Button PatternButton { get; } = new() { Content = "Tick", Margin = new Thickness(4, 0, 0, 0) };

        /// <summary>
        /// The box for the bus name.
        /// </summary>
        public TextBox NameBox { get; } = new() { PlaceholderText = "e.g. BD_0" };

        /// <summary>
        /// The line that says why the bus was refused.
        /// </summary>
        public TextBlock ProblemText { get; } = new() { TextWrapping = TextWrapping.Wrap };

        /// <summary>
        /// The new bus name once it is made; null otherwise.
        /// </summary>
        public string? Created { get; private set; }

        /// <summary>
        /// The signal keys ticked now.
        /// </summary>
        public IReadOnlyCollection<string> Ticked => _ticked;

        /// <summary>
        /// Ticks every signal a pattern matches (the Tick button does this).
        /// </summary>
        /// <param name="pattern">
        /// The pattern, e.g. <c>BD*_0</c> or <c>IDATA0-7</c>.
        /// </param>
        public void TickPattern(string pattern)
        {
            if (_session == null)
                return;
            List<Net> found = _session.Editor.MatchSignals(pattern);
            for (int i = 0; i < found.Count; i++)
                _ticked.Add(SheetLayout.NetKey(found[i]));
            ProblemText.Text = found.Count == 0 ? "No signal matches \"" + pattern + "\"." : "";
            FillList();
        }

        /// <summary>
        /// Makes the bus with the name typed and the signals ticked. On a refusal the reason is
        /// shown and nothing changes.
        /// </summary>
        /// <returns>
        /// True when the bus was made.
        /// </returns>
        public bool TryCreate()
        {
            if (_session == null)
                return false;
            try
            {
                _session.Editor.CreateBus((NameBox.Text ?? "").Trim(), new List<string>(_ticked), null);
                Created = (NameBox.Text ?? "").Trim();
                return true;
            }
            catch (SheetEditException e)
            {
                ProblemText.Text = e.Message;
                return false;
            }
        }

        /// <summary>
        /// What the main button does: makes the bus and, when that worked, ends the panel.
        /// </summary>
        public void Ok()
        {
            if (TryCreate())
                Closed?.Invoke();
        }

        /// <summary>
        /// What the Cancel button does: ends the panel with nothing made.
        /// </summary>
        public void Cancel() => Closed?.Invoke();

        /// <summary>
        /// What the Tick button does: ticks every signal the pattern typed matches.
        /// </summary>
        public void TickTyped() => TickPattern(_patternBox.Text ?? "");

        /// <summary>
        /// Puts the panel's own actions on its buttons, for a host without named commands (the
        /// web page). The desktop window puts the main window's named commands there instead.
        /// </summary>
        public void WireButtons()
        {
            PatternButton.Click += OnPatternClick;
            OkButton.Click += OnOkClick;
            CancelButton.Click += OnCancelClick;
        }

        private void OnPatternClick(object? sender, RoutedEventArgs e) => TickTyped();

        private void OnOkClick(object? sender, RoutedEventArgs e) => Ok();

        private void OnCancelClick(object? sender, RoutedEventArgs e) => Cancel();

        private void FillList()
        {
            if (_session == null)
                return;
            List<string> keys = _session.SignalKeys(_filterBox.Text ?? "");
            List<CheckBox> boxes = new();
            for (int i = 0; i < keys.Count; i++)
            {
                CheckBox box = new() { Content = keys[i], Tag = keys[i], IsChecked = _ticked.Contains(keys[i]) };
                box.IsCheckedChanged += OnTick;
                boxes.Add(box);
            }
            _signalList.ItemsSource = boxes;
            _countText.Text = _ticked.Count + " ticked";
        }

        private void OnTick(object? sender, RoutedEventArgs e)
        {
            if (sender is not CheckBox box || box.Tag is not string key)
                return;
            if (box.IsChecked == true)
                _ticked.Add(key);
            else
                _ticked.Remove(key);
            _countText.Text = _ticked.Count + " ticked";
        }

        private void OnFilter(object? sender, TextChangedEventArgs e) => FillList();
    }
}
