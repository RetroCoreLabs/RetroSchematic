//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Threading.Tasks;
using Avalonia.Controls;
using Avalonia.Interactivity;
using Avalonia.Media.Imaging;
using Avalonia.Platform.Storage;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The Board window (File > Board info...): the board facts (machine, board number, print
    /// and ECO versions, size, layers), the card's connectors, and the original schematic pages
    /// and board photos with thumbnails - import, replace and remove. Every change goes through
    /// <see cref="SheetEditor"/>, so it needs edit mode and can be undone. A .rsc links an
    /// imported file where it is; a .rsx (or a sheet not saved yet) keeps it inside.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The window is a frame around <see cref="BoardPanel"/>, which the web page shows too. It
    /// gives the panel what a window has: the main window's named commands for the buttons, the
    /// file picker and the question about a PDF's pages.
    /// </para>
    /// </remarks>
    public sealed class BoardWindow : Window, IBoardPanelHost
    {
        private readonly MainWindow? _main;
        private readonly BoardPanel _panel;

        /// <summary>
        /// Opens the window on a sheet.
        /// </summary>
        /// <param name="session">
        /// The open sheet.
        /// </param>
        /// <param name="main">
        /// The main window, whose named commands the buttons carry (ui.board.*); null leaves the buttons plain.
        /// </param>
        public BoardWindow(SheetSession session, MainWindow? main = null)
        {
            _main = main;
            Closed += (s, e) => _panel!.Release();
            Title = "Board - " + session.Editor.Root.Sheet.Id;
            Icon = new WindowIcon(Avalonia.Platform.AssetLoader.Open(new Uri("avares://RetroSchematic/Assets/RetroSchematic.ico")));
            Width = 760;
            Height = 820;
            this.Bind(BackgroundProperty, this.GetResourceObservable("UiWindowBrush"));
            _panel = new BoardPanel(session, this);
            Content = _panel;
        }

        /// <summary>
        /// The last message: what was done, or why a change was refused.
        /// </summary>
        public string Message => _panel.Message;

        /// <summary>
        /// The thumbnails shown, one per source page then one per photo (null where the file
        /// cannot be read).
        /// </summary>
        public List<Bitmap?> Thumbnails => _panel.Thumbnails;

        /// <summary>
        /// The board-fact fields, for tests: machine, number, print, ECO, width, height, layers.
        /// </summary>
        public (ComboBox System, TextBox Number, TextBox Print, TextBox Eco, TextBox Width, TextBox Height, TextBox Layers) Fields => _panel.Fields;

        /// <summary>
        /// The connector entries shown, in order (a new, unsaved one last).
        /// </summary>
        internal List<BoardPanel.ConnectorRow> ConnectorRows => _panel.ConnectorRows;

        /// <inheritdoc/>
        bool IBoardPanelHost.FilesOnThisComputer => true;

        /// <summary>
        /// Builds the window's content again from the sheet.
        /// </summary>
        public void Refresh() => _panel.Refresh();

        /// <summary>
        /// Saves the board-fact fields into the sheet.
        /// </summary>
        /// <returns>
        /// True when saved.
        /// </returns>
        public bool SaveBoard() => _panel.SaveBoard();

        /// <summary>
        /// Imports original pages from a file: a picture (one page), or the given pages of a PDF
        /// (one entry each).
        /// </summary>
        /// <param name="path">
        /// The file.
        /// </param>
        /// <param name="pdfPages">
        /// For a PDF: the pages, 1 = first. Ignored for a picture.
        /// </param>
        /// <param name="replace">
        /// The entry to replace (only with one page), or -1 to add.
        /// </param>
        /// <returns>
        /// True when imported.
        /// </returns>
        public bool ImportSource(string path, IReadOnlyList<int> pdfPages, int replace = -1) => _panel.ImportSource(path, pdfPages, replace);

        /// <summary>
        /// Imports a photo of one side of the board.
        /// </summary>
        /// <param name="path">
        /// The picture.
        /// </param>
        /// <param name="side">
        /// Which side it shows.
        /// </param>
        /// <param name="replace">
        /// The entry to replace, or -1 to add.
        /// </param>
        /// <returns>
        /// True when imported.
        /// </returns>
        public bool ImportPhoto(string path, BoardSide side, int replace = -1) => _panel.ImportPhoto(path, side, replace);

        /// <summary>
        /// Removes an original page.
        /// </summary>
        /// <param name="index">
        /// 0 first.
        /// </param>
        /// <returns>
        /// True when removed.
        /// </returns>
        public bool RemoveSource(int index) => _panel.RemoveSource(index);

        /// <summary>
        /// Removes a photo.
        /// </summary>
        /// <param name="index">
        /// 0 first.
        /// </param>
        /// <returns>
        /// True when removed.
        /// </returns>
        public bool RemovePhoto(int index) => _panel.RemovePhoto(index);

        /// <summary>
        /// Reads a page list such as "64", "63-65" or "1, 3, 5".
        /// </summary>
        /// <param name="text">
        /// The text.
        /// </param>
        /// <param name="count">
        /// The PDF's page count.
        /// </param>
        /// <param name="pages">
        /// The pages, 1 = first.
        /// </param>
        /// <returns>
        /// True when every page is a number within the PDF.
        /// </returns>
        public static bool ParsePages(string text, int count, out List<int> pages) => BoardPanel.ParsePages(text, count, out pages);

        /// <inheritdoc/>
        bool IBoardPanelHost.BindButton(Button button, string command, string? value, EventHandler<RoutedEventArgs> click)
        {
            if (_main == null)
                return false;
            if (value == null)
                _main.Bind(command, button, (s, e) => click(s, e));
            else
                _main.Bind(command, button, value, (s, e) => click(s, e));
            return true;
        }

        /// <inheritdoc/>
        void IBoardPanelHost.UnbindButtons(Control[] buttons) => _main?.Unbind(buttons);

        /// <inheritdoc/>
        async Task<string?> IBoardPanelHost.PickFileAsync(string title, string[] patterns)
        {
            IReadOnlyList<IStorageFile> files = await StorageProvider.OpenFilePickerAsync(new FilePickerOpenOptions
            {
                Title = title,
                AllowMultiple = false,
                FileTypeFilter = new[] { new FilePickerFileType(title) { Patterns = patterns } },
            });
            return files.Count == 0 ? null : files[0].TryGetLocalPath();
        }

        /// <inheritdoc/>
        async Task<string?> IBoardPanelHost.AskPagesAsync(string file, int count)
        {
            // RetroFrame's text question: centred on this window, Enter and Esc, the main button waits for a text
            return await RetroFrame.Avalonia.Controls.Dialogs.AskTextAsync(this, new RetroFrame.Avalonia.Controls.DialogRequest
            {
                AppName = "RetroSchematic",
                Heading = "Which pages?",
                Text = file + " has " + count.ToString(System.Globalization.CultureInfo.InvariantCulture)
                    + " pages. Which are the original pages of this sheet? For example 64, or 63-65, or 1, 3.",
                Input = string.Empty,
                Buttons = new[] { "Import" },
            });
        }

        /// <summary>
        /// Saves one connector row into the sheet.
        /// </summary>
        /// <param name="r">
        /// The row.
        /// </param>
        /// <returns>
        /// True when saved.
        /// </returns>
        internal bool SaveConnector(BoardPanel.ConnectorRow r) => _panel.SaveConnector(r);
    }
}
