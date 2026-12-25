//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System.Globalization;
using Avalonia.Controls;
using Avalonia.Interactivity;
using Avalonia.Layout;
using Avalonia.Media;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Browser
{
    /// <summary>
    /// The web page's read-only board information: the board's description and note, and one row
    /// for every original page and every board photo with a button that shows it.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The desktop program has a Board window where these are also changed (pages and photos
    /// imported from disk, connectors edited). The page has that window's content too, under the
    /// drawing in edit mode (the Board facts button), without the importing: it hands back the
    /// card file alone. This panel is the read-only list with the Show buttons. The short board
    /// facts (machine, card number, size, connectors, switches) are in the Details panel's Board
    /// section above this one.
    /// </para>
    /// </remarks>
    internal sealed class BoardInfoPanel : StackPanel
    {
        private ShowHandler? _show;

        /// <summary>
        /// Called when a row's Show button is pressed.
        /// </summary>
        /// <param name="file">
        /// The original page or photo to show, as the card names it.
        /// </param>
        internal delegate void ShowHandler(string file);

        /// <summary>
        /// Called when the panel's Close button is pressed.
        /// </summary>
        internal delegate void ClosedHandler();

        /// <summary>
        /// Raised when the panel is closed with its button.
        /// </summary>
        internal event ClosedHandler? Closed;

        /// <summary>
        /// Creates the panel, empty and hidden.
        /// </summary>
        internal BoardInfoPanel()
        {
            Spacing = 6;
            IsVisible = false;
        }

        /// <summary>
        /// The number of original-page rows shown.
        /// </summary>
        internal int PageRows { get; private set; }

        /// <summary>
        /// The number of photo rows shown.
        /// </summary>
        internal int PhotoRows { get; private set; }

        /// <summary>
        /// Fills the panel from a card and shows it.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <param name="show">
        /// Called with a page's or photo's file when its Show button is pressed.
        /// </param>
        internal void Show(Netlist n, ShowHandler show)
        {
            _show = show;
            Children.Clear();
            PageRows = 0;
            PhotoRows = 0;

            StackPanel board = Body();
            BoardSection? b = n.Board;
            if (b?.Description != null)
                board.Children.Add(Text(b.Description, "detail-value"));
            if (b?.Note != null)
                board.Children.Add(Text(b.Note, "detail-muted"));
            if (b?.SourceUrl != null)
                board.Children.Add(Text("From " + PcbCatalogue.DocumentName + ", " + b.SourceUrl, "detail-muted"));
            if (board.Children.Count == 0)
                board.Children.Add(Text("The card has no board description.", "detail-muted"));
            Button close = new() { Content = "Close board info", Margin = new Avalonia.Thickness(0, 6, 0, 0) };
            close.Click += OnClose;
            board.Children.Add(close);
            Card("Board info", board);

            StackPanel pages = Body();
            for (int i = 0; n.Sources != null && i < n.Sources.Count; i++)
            {
                SourcePage s = n.Sources[i];
                string title = (i + 1).ToString(CultureInfo.InvariantCulture) + ". " + (s.Title ?? System.IO.Path.GetFileName(s.File))
                    + (s.PdfPage != null ? " (PDF page " + s.PdfPage.Value.ToString(CultureInfo.InvariantCulture) + ")" : "");
                StackPanel row = Row(title, s.File);
                if (s.Original != null)
                    row.Children.Add(Text("from " + s.Original.File + " page " + s.Original.PdfPage?.ToString(CultureInfo.InvariantCulture)
                        + " at " + s.Original.Dpi?.ToString(CultureInfo.InvariantCulture) + " dpi", "detail-muted"));
                if (s.Note != null)
                    row.Children.Add(Text(s.Note, "detail-muted"));
                row.Children.Add(ShowButton(s.File));
                pages.Children.Add(row);
                PageRows++;
            }
            if (PageRows == 0)
                pages.Children.Add(Text("No original page yet.", "detail-muted"));
            Card("Original pages (" + PageRows.ToString(CultureInfo.InvariantCulture) + ")", pages);

            StackPanel photos = Body();
            for (int i = 0; n.Photos != null && i < n.Photos.Count; i++)
            {
                BoardPhoto p = n.Photos[i];
                string title = (i + 1).ToString(CultureInfo.InvariantCulture) + ". " + (p.Side == BoardSide.Component ? "Component side" : "Solder side");
                StackPanel row = Row(title, p.File);
                if (p.Caption != null || p.Variant != null)
                    row.Children.Add(Text((p.Caption ?? "") + (p.Variant != null ? "  (variant: " + p.Variant + ")" : ""), "detail-muted"));
                if (p.Source != null)
                    row.Children.Add(Text("from " + SignalInfo.SourceText(p.Source), "detail-muted"));
                if (p.Note != null)
                    row.Children.Add(Text(p.Note, "detail-muted"));
                row.Children.Add(ShowButton(p.File));
                photos.Children.Add(row);
                PhotoRows++;
            }
            if (PhotoRows == 0)
                photos.Children.Add(Text("No photo yet.", "detail-muted"));
            Card("Photos of the board (" + PhotoRows.ToString(CultureInfo.InvariantCulture) + ")", photos);
            IsVisible = true;
        }

        /// <summary>
        /// Empties and hides the panel.
        /// </summary>
        internal void Hide()
        {
            Children.Clear();
            PageRows = 0;
            PhotoRows = 0;
            IsVisible = false;
        }

        private void OnClose(object? sender, RoutedEventArgs e)
        {
            Hide();
            Closed?.Invoke();
        }

        private void OnShow(object? sender, RoutedEventArgs e)
        {
            if (sender is Button b && b.Tag is string file)
                _show?.Invoke(file);
        }

        private Button ShowButton(string file)
        {
            Button b = new() { Content = "Show", Tag = file, HorizontalAlignment = HorizontalAlignment.Left, Margin = new Avalonia.Thickness(0, 2, 0, 0) };
            b.Click += OnShow;
            return b;
        }

        // one page or photo: its title, then its file
        private static StackPanel Row(string title, string file)
        {
            StackPanel row = new() { Spacing = 2, Margin = new Avalonia.Thickness(0, 0, 0, 8) };
            TextBlock head = Text(title, "detail-value");
            head.FontWeight = FontWeight.SemiBold;
            row.Children.Add(head);
            row.Children.Add(Text(file, "detail-muted"));
            return row;
        }

        // a titled box in the look of the Details panel's sections (the same style classes)
        private void Card(string title, StackPanel body)
        {
            StackPanel inner = new();
            TextBlock head = Text(title, "detail-title");
            head.Margin = new Avalonia.Thickness(10, 6, 10, 0);
            inner.Children.Add(head);
            inner.Children.Add(body);
            Border card = new() { Child = inner };
            card.Classes.Add("detail-card");
            Children.Add(card);
        }

        private static StackPanel Body()
        {
            StackPanel p = new();
            p.Classes.Add("detail-body");
            return p;
        }

        private static TextBlock Text(string text, string cls)
        {
            // selectable, so a fact can be dragged over and copied (Ctrl+C)
            SelectableTextBlock t = new() { Text = text, TextWrapping = TextWrapping.Wrap };
            t.Classes.Add(cls);
            return t;
        }
    }
}
