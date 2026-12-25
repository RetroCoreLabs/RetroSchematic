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
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Render;

namespace RetroSchematic.Browser
{
    /// <summary>
    /// The web page's panel for a sheet's layouts: pick the one to show, add an empty one, and
    /// copy, rename or delete the one shown.
    /// </summary>
    /// <remarks>
    /// <para>
    /// A layout is one set of places for the parts and wires of a sheet; the connections are the
    /// same in all of them. The desktop program has these in its Layout menu, with a small
    /// dialog that asks for a name; here the name is typed in the panel's own field. The changes
    /// and the words about them are the desktop program's (<see cref="LayoutActions"/>).
    /// </para>
    /// </remarks>
    internal sealed class LayoutsPanel : StackPanel
    {
        private readonly SheetSession _session;
        private readonly ComboBox _shown = new() { MinWidth = 180, VerticalAlignment = VerticalAlignment.Center };
        private readonly TextBox _name = new() { MinWidth = 180, VerticalAlignment = VerticalAlignment.Center, PlaceholderText = "name" };
        private readonly Button _add = new() { Content = "New empty layout", VerticalAlignment = VerticalAlignment.Center };
        private readonly Button _copy = new() { Content = "Copy this layout", VerticalAlignment = VerticalAlignment.Center };
        private readonly Button _rename = new() { Content = "Rename this layout", VerticalAlignment = VerticalAlignment.Center };
        private readonly Button _delete = new() { Content = "Delete this layout", VerticalAlignment = VerticalAlignment.Center };
        private readonly Button _close = new() { Content = "Close", VerticalAlignment = VerticalAlignment.Center };

        // true while the list is filled, so that does not count as a pick
        private bool _filling;

        /// <summary>
        /// Called with the words about a change, for the status line.
        /// </summary>
        /// <param name="text">
        /// What was done, or why it was refused.
        /// </param>
        internal delegate void SaidHandler(string text);

        /// <summary>
        /// Called when the panel's Close button is pressed.
        /// </summary>
        internal delegate void ClosedHandler();

        /// <summary>
        /// Raised after each change that was tried.
        /// </summary>
        internal event SaidHandler? Said;

        /// <summary>
        /// Raised when the panel is closed with its button.
        /// </summary>
        internal event ClosedHandler? Closed;

        /// <summary>
        /// Creates the panel for a sheet and fills it.
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        internal LayoutsPanel(SheetSession session)
        {
            _session = session;
            Spacing = 8;
            Margin = new Thickness(10, 8);
            StackPanel pick = new() { Orientation = Orientation.Horizontal, Spacing = 8 };
            pick.Children.Add(new TextBlock { Text = "Layout shown:", VerticalAlignment = VerticalAlignment.Center });
            pick.Children.Add(_shown);
            pick.Children.Add(_delete);
            pick.Children.Add(_close);
            Children.Add(pick);
            StackPanel named = new() { Orientation = Orientation.Horizontal, Spacing = 8 };
            named.Children.Add(new TextBlock { Text = "Name:", VerticalAlignment = VerticalAlignment.Center });
            named.Children.Add(_name);
            named.Children.Add(_add);
            named.Children.Add(_copy);
            named.Children.Add(_rename);
            Children.Add(named);
            Children.Add(new SelectableTextBlock
            {
                Text = "A layout is one set of places for the parts and wires; the connections are the same in all of them. A new empty layout starts with every place drawn automatically.",
                TextWrapping = Avalonia.Media.TextWrapping.Wrap,
            });
            ToolTip.SetTip(_delete, "Delete the layout shown and show its neighbour; a sheet keeps at least one layout");
            _shown.SelectionChanged += OnPicked;
            _add.Click += OnAdd;
            _copy.Click += OnCopy;
            _rename.Click += OnRename;
            _delete.Click += OnDelete;
            _close.Click += OnClose;
            Fill();
        }

        /// <summary>
        /// Gets the picker of the layout shown.
        /// </summary>
        internal ComboBox Shown => _shown;

        /// <summary>
        /// Gets the field the name of a new layout, a copy or a rename is typed in.
        /// </summary>
        internal TextBox NameField => _name;

        /// <summary>
        /// Fills the picker again from the sheet's layouts, with the one shown picked.
        /// </summary>
        internal void Fill()
        {
            List<string> names = _session.Editor.LayoutNames;
            _filling = true;
            _shown.ItemsSource = names;
            _shown.SelectedIndex = names.IndexOf(_session.Editor.ShownLayout);
            _filling = false;
            _delete.IsEnabled = names.Count > 1;
        }

        private void OnPicked(object? sender, SelectionChangedEventArgs e)
        {
            if (_filling || _shown.SelectedItem is not string name)
                return;
            Done(LayoutActions.Choose(_session, name));
        }

        private void OnAdd(object? sender, RoutedEventArgs e) => Done(LayoutActions.Add(_session, _name.Text ?? ""));

        private void OnCopy(object? sender, RoutedEventArgs e) => Done(LayoutActions.Copy(_session, _name.Text ?? ""));

        private void OnRename(object? sender, RoutedEventArgs e) => Done(LayoutActions.Rename(_session, _name.Text ?? ""));

        private void OnDelete(object? sender, RoutedEventArgs e) => Done(LayoutActions.Delete(_session));

        private void OnClose(object? sender, RoutedEventArgs e) => Closed?.Invoke();

        private void Done(string text)
        {
            Fill();
            Said?.Invoke(text);
        }
    }
}
