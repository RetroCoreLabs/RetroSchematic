//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System.Collections.Generic;
using Avalonia.Controls;
using Avalonia.Interactivity;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The New bus dialog: a name, a checkable list of the sheet's signals with a filter box, and
    /// a pattern box that ticks every signal it matches. OK makes the bus through the library
    /// (<see cref="SheetEditor.CreateBus"/>); the window then lets the user click out its path.
    /// The list comes from <see cref="SheetSession.SignalKeys"/> and the pattern from
    /// <see cref="SheetEditor.MatchSignals"/>; only the ticks are kept here.
    /// </summary>
    public partial class NewBusWindow : Window
    {
        private readonly NewBusPanel _panel;

        /// <summary>
        /// For the designer only.
        /// </summary>
        public NewBusWindow()
        {
            InitializeComponent();
            _panel = Host(new NewBusPanel(null));
        }

        /// <summary>
        /// Creates the dialog for a session.
        /// </summary>
        /// <param name="session">
        /// The open sheet.
        /// </param>
        public NewBusWindow(SheetSession session)
        {
            InitializeComponent();
            _panel = Host(new NewBusPanel(session));
        }

        /// <summary>
        /// The button that makes the bus.
        /// </summary>
        public Button OkButton => _panel.OkButton;

        /// <summary>
        /// The Cancel button.
        /// </summary>
        public Button CancelButton => _panel.CancelButton;

        /// <summary>
        /// The button that ticks every signal the pattern matches.
        /// </summary>
        public Button PatternButton => _panel.PatternButton;

        /// <summary>
        /// The new bus name once it is made; null otherwise.
        /// </summary>
        public string? Created => _panel.Created;

        /// <summary>
        /// The signal keys ticked now.
        /// </summary>
        public IReadOnlyCollection<string> Ticked => _panel.Ticked;

        /// <summary>
        /// Ticks every signal a pattern matches (the Tick button does this).
        /// </summary>
        /// <param name="pattern">
        /// The pattern, e.g. <c>BD*_0</c> or <c>IDATA0-7</c>.
        /// </param>
        public void TickPattern(string pattern) => _panel.TickPattern(pattern);

        /// <summary>
        /// Makes the bus with the name typed and the signals ticked. On a refusal the reason is
        /// shown and nothing changes.
        /// </summary>
        /// <returns>
        /// True when the bus was made.
        /// </returns>
        public bool TryCreate() => _panel.TryCreate();

        /// <summary>
        /// The dialog's Tick button; the main window puts it on a named command.
        /// </summary>
        /// <param name="sender">
        /// The button.
        /// </param>
        /// <param name="e">
        /// The event data.
        /// </param>
        internal void OnPattern(object? sender, RoutedEventArgs e) => _panel.TickTyped();

        /// <summary>
        /// The dialog's main button; the main window puts it on a named command.
        /// </summary>
        /// <param name="sender">
        /// The button.
        /// </param>
        /// <param name="e">
        /// The event data.
        /// </param>
        internal void OnOk(object? sender, RoutedEventArgs e) => _panel.Ok();

        /// <summary>
        /// The dialog's Cancel button; the main window puts it on a named command.
        /// </summary>
        /// <param name="sender">
        /// The button.
        /// </param>
        /// <param name="e">
        /// The event data.
        /// </param>
        internal void OnCancel(object? sender, RoutedEventArgs e) => _panel.Cancel();

        // The panel is the window's content. Its boxes keep the names they had when they were
        // written in the XAML, so FindControl still finds them. Enter and Escape press the
        // panel's two buttons here, in a dialog; the web page does not give them those keys.
        private NewBusPanel Host(NewBusPanel panel)
        {
            // the scope the XAML loader left is closed for new names, and it is empty (the XAML
            // names nothing any more), so the window gets a new one for the panel's boxes
            NameScope scope = new();
            NameScope.SetNameScope(this, scope);
            scope.Register("NameBox", panel.NameBox);
            scope.Register("ProblemText", panel.ProblemText);
            scope.Register("OkButton", panel.OkButton);
            scope.Register("CancelButton", panel.CancelButton);
            scope.Register("PatternButton", panel.PatternButton);
            panel.OkButton.IsDefault = true;
            panel.CancelButton.IsCancel = true;
            panel.Closed += Close;
            Content = panel;
            return panel;
        }
    }
}
