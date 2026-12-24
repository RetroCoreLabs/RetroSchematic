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
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// Asks for a block made from the picked parts: the block's name, and the ports the
    /// selection will get with their names editable.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The panel holds no logic: the ports come from <see cref="SheetEditor.PlanBlock"/> and the
    /// block is made by <see cref="SheetEditor.MakeBlock"/>. The desktop program shows the panel
    /// in a window, the web page under the drawing.
    /// </para>
    /// </remarks>
    public sealed class MakeBlockPanel : UserControl
    {
        private readonly SheetSession? _session;
        private readonly List<string> _members = new();
        private readonly List<PlannedPort> _ports = new();
        private readonly List<TextBox> _names = new();

        /// <summary>
        /// Raised when the block was made or Cancel was pressed.
        /// </summary>
        public event PanelClosedHandler? Closed;

        /// <summary>
        /// Creates the panel for the chips and instances picked in a session.
        /// </summary>
        /// <param name="session">
        /// The open sheet; null only for the designer, and then nothing can be made.
        /// </param>
        /// <param name="members">
        /// Part references and inst:NAME entries (see <see cref="SheetSession.PickedMembers"/>).
        /// </param>
        public MakeBlockPanel(SheetSession? session, List<string> members)
        {
            _session = session;
            _members.AddRange(members);
            OkButton.Classes.Add("accent");

            TextBlock membersText = new() { TextWrapping = TextWrapping.Wrap };
            StackPanel portList = new() { Spacing = 2, Margin = new Thickness(4) };

            StackPanel top = new() { Spacing = 6 };
            top.Children.Add(new TextBlock { Text = "Block name" });
            top.Children.Add(NameBox);
            top.Children.Add(membersText);
            top.Children.Add(new TextBlock { Text = "Ports (every signal that crosses the edge; rename as you like)" });

            StackPanel buttons = new() { Orientation = Orientation.Horizontal, HorizontalAlignment = HorizontalAlignment.Right, Spacing = 6 };
            buttons.Children.Add(OkButton);
            buttons.Children.Add(CancelButton);
            Border buttonRow = new() { Child = buttons };
            buttonRow.Classes.Add("dialog-buttons");

            ScrollViewer ports = new() { Margin = new Thickness(0, 6), Content = portList };
            ports.Bind(BackgroundProperty, ports.GetResourceObservable("UiPanelBrush"));

            DockPanel all = new() { Margin = new Thickness(10) };
            DockPanel.SetDock(top, Dock.Top);
            DockPanel.SetDock(buttonRow, Dock.Bottom);
            DockPanel.SetDock(ProblemText, Dock.Bottom);
            all.Children.Add(top);
            all.Children.Add(buttonRow);
            all.Children.Add(ProblemText);
            all.Children.Add(ports);
            Content = all;

            if (session == null)
                return;
            membersText.Text = members.Count + " picked: " + string.Join(", ", members);
            _ports.AddRange(session.Editor.PlanBlock(members));
            for (int i = 0; i < _ports.Count; i++)
            {
                TextBox name = new() { Text = _ports[i].Name, Width = 150 };
                string what = _ports[i].ToString();
                what = what.Substring(_ports[i].Name.Length).Trim();
                DockPanel row = new();
                DockPanel.SetDock(name, Dock.Left);
                row.Children.Add(name);
                row.Children.Add(new TextBlock { Text = what, Margin = new Thickness(8, 0, 0, 0), VerticalAlignment = VerticalAlignment.Center });
                portList.Children.Add(row);
                _names.Add(name);
            }
        }

        /// <summary>
        /// The Make block button.
        /// </summary>
        public Button OkButton { get; } = new() { Content = "Make block" };

        /// <summary>
        /// The Cancel button.
        /// </summary>
        public Button CancelButton { get; } = new() { Content = "Cancel" };

        /// <summary>
        /// The box for the block's name.
        /// </summary>
        public TextBox NameBox { get; } = new() { PlaceholderText = "e.g. address-decode" };

        /// <summary>
        /// The line that says why the block was refused.
        /// </summary>
        public TextBlock ProblemText { get; } = new() { TextWrapping = TextWrapping.Wrap };

        /// <summary>
        /// The new instance's name once the block is made; null otherwise.
        /// </summary>
        public string? Created { get; private set; }

        /// <summary>
        /// The name boxes of the ports, in port order.
        /// </summary>
        public IReadOnlyList<TextBox> PortNames => _names;

        /// <summary>
        /// Makes the block with the name and port names typed. On a refusal the reason is shown
        /// and nothing changes.
        /// </summary>
        /// <returns>
        /// True when the block was made.
        /// </returns>
        public bool TryCreate()
        {
            if (_session == null)
                return false;
            for (int i = 0; i < _ports.Count; i++)
                _ports[i].Name = (_names[i].Text ?? "").Trim();
            try
            {
                Created = _session.Editor.MakeBlock((NameBox.Text ?? "").Trim(), null, _members, _ports);
                _session.ClearPicked();
                _session.Select("inst:" + Created);
                return true;
            }
            catch (SheetEditException e)
            {
                ProblemText.Text = e.Message;
                return false;
            }
        }

        /// <summary>
        /// What the Make block button does: makes the block and, when that worked, ends the panel.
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
        /// Puts the panel's own actions on its buttons, for a host without named commands (the
        /// web page). The desktop window puts the main window's named commands there instead.
        /// </summary>
        public void WireButtons()
        {
            OkButton.Click += OnOkClick;
            CancelButton.Click += OnCancelClick;
        }

        private void OnOkClick(object? sender, RoutedEventArgs e) => Ok();

        private void OnCancelClick(object? sender, RoutedEventArgs e) => Cancel();
    }
}
