//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using Avalonia;
using Avalonia.Controls;
using Avalonia.Interactivity;
using Avalonia.Layout;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Render;

namespace RetroSchematic.Browser
{
    /// <summary>
    /// The web page's panel for a card's pages in edit mode: give a sheet a pages list, add a
    /// page, and put the picked part on another page.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The desktop program has these in its File and Edit menus, with a small dialog that asks
    /// for the title or the page; here they are typed in the panel's own fields. The changes
    /// and the words about them are the desktop program's (<see cref="EditActions"/>).
    /// </para>
    /// </remarks>
    internal sealed class PagesPanel : StackPanel
    {
        private readonly SheetSession _session;
        private readonly Button _convert = new() { Content = "Convert to a card with pages", VerticalAlignment = VerticalAlignment.Center };
        private readonly TextBox _title = new() { MinWidth = 260, VerticalAlignment = VerticalAlignment.Center, PlaceholderText = "title, as in the title block" };
        private readonly Button _add = new() { Content = "Add a page", VerticalAlignment = VerticalAlignment.Center };
        private readonly TextBox _page = new() { MinWidth = 80, VerticalAlignment = VerticalAlignment.Center, PlaceholderText = "page id" };
        private readonly Button _move = new() { Content = "Put the picked part on this page", VerticalAlignment = VerticalAlignment.Center };
        private readonly Button _close = new() { Content = "Close", VerticalAlignment = VerticalAlignment.Center };

        /// <summary>
        /// Called with the words about a change, for the status line.
        /// </summary>
        /// <param name="text">
        /// What was done, or why it was refused.
        /// </param>
        /// <param name="drawnPage">
        /// The drawn page to show now, or -1 to stay on the one shown.
        /// </param>
        internal delegate void SaidHandler(string text, int drawnPage);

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
        /// Creates the panel for a sheet.
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        internal PagesPanel(SheetSession session)
        {
            _session = session;
            Spacing = 8;
            Margin = new Thickness(10, 8);
            StackPanel first = new() { Orientation = Orientation.Horizontal, Spacing = 8 };
            first.Children.Add(_convert);
            first.Children.Add(_close);
            Children.Add(first);
            StackPanel add = new() { Orientation = Orientation.Horizontal, Spacing = 8 };
            add.Children.Add(new TextBlock { Text = "New page:", VerticalAlignment = VerticalAlignment.Center });
            add.Children.Add(_title);
            add.Children.Add(_add);
            Children.Add(add);
            StackPanel move = new() { Orientation = Orientation.Horizontal, Spacing = 8 };
            move.Children.Add(new TextBlock { Text = "Page:", VerticalAlignment = VerticalAlignment.Center });
            move.Children.Add(_page);
            move.Children.Add(_move);
            Children.Add(move);
            ToolTip.SetTip(_convert, "Give the sheet a pages list, with everything on page 1");
            ToolTip.SetTip(_add, "Add a page to a card with pages; chips placed after go on it");
            ToolTip.SetTip(_move, "Pick a part on the drawing first; its fixed wire paths that end on the old page are dropped");
            _convert.Click += OnConvert;
            _add.Click += OnAdd;
            _move.Click += OnMove;
            _close.Click += OnClose;
        }

        /// <summary>
        /// Gets the field the new page's title is typed in.
        /// </summary>
        internal TextBox TitleField => _title;

        /// <summary>
        /// Gets the field the id of the page a part goes to is typed in.
        /// </summary>
        internal TextBox PageField => _page;

        private void OnConvert(object? sender, RoutedEventArgs e) => Said?.Invoke(EditActions.ConvertToPages(_session, "Download card"), -1);

        private void OnAdd(object? sender, RoutedEventArgs e)
        {
            string done = EditActions.AddPage(_session, _title.Text ?? "", out int drawnPage);
            Said?.Invoke(done, drawnPage);
        }

        private void OnMove(object? sender, RoutedEventArgs e)
        {
            string done = EditActions.PartToPage(_session, (_page.Text ?? "").Trim());
            Said?.Invoke(done.Length == 0 ? "Pick a part on the drawing first." : done, -1);
        }

        private void OnClose(object? sender, RoutedEventArgs e) => Closed?.Invoke();
    }
}
