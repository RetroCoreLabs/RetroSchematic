//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using Avalonia.Controls;
using Avalonia.Interactivity;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The Add passive part dialog (edit mode): type, name or the part it serves, value and
    /// tolerance. The part is made by <see cref="SheetEditor.AddPassive"/>, the same call the MCP
    /// tool <c>add_passive</c> makes; a refusal is shown and the dialog stays open.
    /// </summary>
    public partial class AddPassiveWindow : Window
    {
        private readonly AddPassivePanel _panel;

        /// <summary>
        /// For the designer only.
        /// </summary>
        public AddPassiveWindow()
        {
            InitializeComponent();
            _panel = Host(new AddPassivePanel(null));
        }

        /// <summary>
        /// Creates the dialog for a session.
        /// </summary>
        /// <param name="session">
        /// The open sheet.
        /// </param>
        public AddPassiveWindow(SheetSession session)
        {
            InitializeComponent();
            _panel = Host(new AddPassivePanel(session));
        }

        /// <summary>
        /// The Add button.
        /// </summary>
        public Button OkButton => _panel.OkButton;

        /// <summary>
        /// The Cancel button.
        /// </summary>
        public Button CancelButton => _panel.CancelButton;

        /// <summary>
        /// The new part's reference once it is added; null otherwise.
        /// </summary>
        public string? Added => _panel.Added;

        /// <summary>
        /// The reason the last try was refused; empty when it was not.
        /// </summary>
        public string Problem => _panel.Problem;

        /// <summary>
        /// Fills the fields (the tests and scripts use this).
        /// </summary>
        /// <param name="type">
        /// The catalogue type.
        /// </param>
        /// <param name="name">
        /// The name on the drawing; empty for none.
        /// </param>
        /// <param name="serves">
        /// The part it serves; empty for none.
        /// </param>
        /// <param name="value">
        /// The value as written; empty for none.
        /// </param>
        /// <param name="tolerance">
        /// The tolerance as written; empty for none.
        /// </param>
        public void Fill(string type, string name, string serves, string value, string tolerance)
            => _panel.Fill(type, name, serves, value, tolerance);

        /// <summary>
        /// Adds the part with what is typed. On a refusal the reason is shown and nothing changes.
        /// </summary>
        /// <returns>
        /// True when the part was added.
        /// </returns>
        public bool TryAdd() => _panel.TryAdd();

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
        private AddPassivePanel Host(AddPassivePanel panel)
        {
            // the scope the XAML loader left is closed for new names, and it is empty (the XAML
            // names nothing any more), so the window gets a new one for the panel's boxes
            NameScope scope = new();
            NameScope.SetNameScope(this, scope);
            scope.Register("TypeBox", panel.TypeBox);
            scope.Register("NameBox", panel.NameBox);
            scope.Register("ServesBox", panel.ServesBox);
            scope.Register("ProblemText", panel.ProblemText);
            scope.Register("OkButton", panel.OkButton);
            scope.Register("CancelButton", panel.CancelButton);
            panel.OkButton.IsDefault = true;
            panel.CancelButton.IsCancel = true;
            panel.Closed += Close;
            Content = panel;
            return panel;
        }
    }
}
