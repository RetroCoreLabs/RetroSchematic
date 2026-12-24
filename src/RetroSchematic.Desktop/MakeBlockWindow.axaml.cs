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
    /// The Make block dialog: the block's name, and the ports the selection will get with
    /// their names editable. The window holds no logic: the ports come from
    /// <see cref="SheetEditor.PlanBlock"/> and the block is made by
    /// <see cref="SheetEditor.MakeBlock"/>.
    /// </summary>
    public partial class MakeBlockWindow : Window
    {
        private readonly MakeBlockPanel _panel;

        /// <summary>
        /// For the designer only.
        /// </summary>
        public MakeBlockWindow()
        {
            InitializeComponent();
            _panel = Host(new MakeBlockPanel(null, new List<string>()));
        }

        /// <summary>
        /// Creates the dialog for the chips and instances picked in a session.
        /// </summary>
        /// <param name="session">
        /// The open sheet.
        /// </param>
        /// <param name="members">
        /// Part references and inst:NAME entries (see <see cref="SheetSession.PickedMembers"/>).
        /// </param>
        public MakeBlockWindow(SheetSession session, List<string> members)
        {
            InitializeComponent();
            _panel = Host(new MakeBlockPanel(session, members));
        }

        /// <summary>
        /// The Make block button.
        /// </summary>
        public Button OkButton => _panel.OkButton;

        /// <summary>
        /// The Cancel button.
        /// </summary>
        public Button CancelButton => _panel.CancelButton;

        /// <summary>
        /// The new instance's name once the block is made; null otherwise.
        /// </summary>
        public string? Created => _panel.Created;

        /// <summary>
        /// The name boxes of the ports, in port order (for tests).
        /// </summary>
        public IReadOnlyList<TextBox> PortNames => _panel.PortNames;

        /// <summary>
        /// Makes the block with the name and port names typed. On a refusal the reason is shown
        /// and nothing changes.
        /// </summary>
        /// <returns>
        /// True when the block was made.
        /// </returns>
        public bool TryCreate() => _panel.TryCreate();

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
        private MakeBlockPanel Host(MakeBlockPanel panel)
        {
            // the scope the XAML loader left is closed for new names, and it is empty (the XAML
            // names nothing any more), so the window gets a new one for the panel's boxes
            NameScope scope = new();
            NameScope.SetNameScope(this, scope);
            scope.Register("NameBox", panel.NameBox);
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
