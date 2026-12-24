//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Globalization;
using System.IO;
using System.IO.Compression;
using System.Net.Http;
using System.Threading.Tasks;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Interactivity;
using Avalonia.Layout;
using Avalonia.Threading;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Browser
{
    /// <summary>
    /// The one view of the web page: a card picker, a picker for what to show of the card (the
    /// drawing, an original page or a board photo), the desktop program's drawing control and
    /// picture view, and a status line.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The model and layout code read files with the ordinary file calls. In a browser those
    /// work on files held in memory, so this view fetches what is needed from the web server
    /// first and writes it under <see cref="DataRoot"/> with the same folder layout as
    /// <c>src/</c>: the whole catalogue once at the start (one zip file), a card's file when the
    /// card is opened, a picture when it is first shown.
    /// </para>
    /// <para>
    /// The status line gives the time each step took, so the speed in a browser can be read off
    /// the page.
    /// </para>
    /// </remarks>
    internal sealed class MainView : UserControl
    {
        // where the fetched files are kept in the page's in-memory files; data/ on the web server
        // has the same layout under it
        private const string DataRoot = "/data";

        // the first entry of the "show" picker
        private const string DrawingEntry = "Drawing";

        private readonly HttpClient _http = new();
        private readonly ComboBox _cards = new() { MinWidth = 360, PlaceholderText = "Loading the card list ..." };
        private readonly ComboBox _shows = new() { MinWidth = 300 };
        private readonly Button _fit = new() { Content = "Fit" };
        private readonly SchematicCanvas _canvas = new();
        private readonly ImageView _image = new() { IsVisible = false };
        private readonly TextBlock _status = new() { Margin = new Thickness(8, 4), TextWrapping = Avalonia.Media.TextWrapping.Wrap };

        // every card file under data/sheets, with forward slashes, in the order of the card picker
        private readonly List<string> _cardFiles = new();

        // the picture file behind each entry of the "show" picker; null for the drawing
        private readonly List<string?> _showFiles = new();

        private SheetSession? _session;
        private bool _started;

        // the status line of the card opened last (size and times), kept in front of a picture's line
        private string _opened = "";

        // the entry of the "show" picker (1 = the drawing) the page's address asked for; used once,
        // for the card the address named
        private int _showAtStart = 1;

        /// <summary>
        /// Builds the view; the data is fetched once the view is on the page.
        /// </summary>
        public MainView()
        {
            StackPanel top = new() { Orientation = Orientation.Horizontal, Spacing = 8, Margin = new Thickness(8) };
            top.Children.Add(new TextBlock { Text = "Card", VerticalAlignment = VerticalAlignment.Center });
            top.Children.Add(_cards);
            top.Children.Add(new TextBlock { Text = "Show", VerticalAlignment = VerticalAlignment.Center });
            top.Children.Add(_shows);
            top.Children.Add(_fit);

            Panel middle = new();
            middle.Children.Add(_canvas);
            middle.Children.Add(_image);

            DockPanel all = new();
            DockPanel.SetDock(top, Dock.Top);
            DockPanel.SetDock(_status, Dock.Bottom);
            all.Children.Add(top);
            all.Children.Add(_status);
            all.Children.Add(middle);
            Content = all;

            _cards.SelectionChanged += OnCardPicked;
            _shows.SelectionChanged += OnShowPicked;
            _fit.Click += OnFit;
            _canvas.ToolMessage += OnToolMessage;
        }

        /// <summary>
        /// Starts fetching the card list and the catalogue the first time the view is shown.
        /// </summary>
        /// <param name="e">
        /// The event data.
        /// </param>
        protected override async void OnAttachedToVisualTree(VisualTreeAttachmentEventArgs e)
        {
            base.OnAttachedToVisualTree(e);
            if (_started)
                return;
            _started = true;
            try
            {
                await StartAsync();
            }
            catch (Exception ex)
            {
                // reported on the page: there is no other place a web page can say it
                _status.Text = "The data could not be loaded: " + ex.Message;
            }
        }

        // Fetches the file list and the catalogue, then fills the card picker.
        private async Task StartAsync()
        {
            Stopwatch watch = Stopwatch.StartNew();
            _status.Text = "Fetching the card list and the catalogue ...";

            string list = System.Text.Encoding.UTF8.GetString(await FetchAsync("files.txt"));
            string[] lines = list.Split('\n');
            for (int i = 0; i < lines.Length; i++)
            {
                string line = lines[i].Trim().Replace('\\', '/');
                if (line.EndsWith(SheetFile.TextEnding, StringComparison.OrdinalIgnoreCase) || SheetFile.IsZipPath(line))
                    _cardFiles.Add(line);
            }
            _cardFiles.Sort(StringComparer.OrdinalIgnoreCase);

            byte[] zip = await FetchAsync("catalog.zip");
            long fetched = watch.ElapsedMilliseconds;
            using (MemoryStream ms = new(zip, writable: false))
                ZipFile.ExtractToDirectory(ms, DataRoot + "/catalog", overwriteFiles: true);
            long unpacked = watch.ElapsedMilliseconds;

            List<string> names = new(_cardFiles.Count);
            for (int i = 0; i < _cardFiles.Count; i++)
                names.Add(_cardFiles[i]);
            _cards.ItemsSource = names;
            _cards.PlaceholderText = "Pick a card";
            _status.Text = _cardFiles.Count.ToString(CultureInfo.InvariantCulture) + " cards. Catalogue: "
                + (zip.Length / 1024).ToString(CultureInfo.InvariantCulture) + " KB fetched in " + Ms(fetched)
                + ", unpacked in " + Ms(unpacked - fetched) + ".";

            // a card named in the page's address is opened at once; picking it in the picker opens
            // it (OnCardPicked), and its "show" entry is chosen when the card is there
            string? card = QueryValue("card");
            if (card != null)
            {
                int index = _cardFiles.IndexOf(card);
                if (index < 0)
                    _status.Text = "The address names the card " + card + ", which is not in the card list.";
                else
                {
                    _showAtStart = int.TryParse(QueryValue("show"), NumberStyles.None, CultureInfo.InvariantCulture, out int show) ? show : 1;
                    _cards.SelectedIndex = index;
                }
            }
        }

        // One value of the page address's query ("?card=a&show=2"), unescaped, or null when it is not there.
        private static string? QueryValue(string name)
        {
            string[] pairs = Program.Query.TrimStart('?').Split('&');
            for (int i = 0; i < pairs.Length; i++)
            {
                int eq = pairs[i].IndexOf('=');
                if (eq > 0 && string.Equals(pairs[i].Substring(0, eq), name, StringComparison.Ordinal))
                    return Uri.UnescapeDataString(pairs[i].Substring(eq + 1));
            }
            return null;
        }

        // A card was picked in the card picker.
        private async void OnCardPicked(object? sender, SelectionChangedEventArgs e)
        {
            int index = _cards.SelectedIndex;
            if (index < 0 || index >= _cardFiles.Count)
                return;
            try
            {
                await OpenCardAsync(_cardFiles[index]);
            }
            catch (Exception ex)
            {
                _status.Text = "The card could not be opened: " + ex.Message;
            }
        }

        // Fetches the card's file if it is not here yet, lays the card out and shows its drawing.
        private async Task OpenCardAsync(string relative)
        {
            _status.Text = "Opening " + relative + " ...";
            Stopwatch watch = Stopwatch.StartNew();
            string path = DataRoot + "/sheets/" + relative;
            long size = await FetchToFileAsync(path);
            long fetched = watch.ElapsedMilliseconds;

            // let the status line paint before the layout holds the page (a browser page has one thread)
            await Dispatcher.UIThread.InvokeAsync(static () => { }, DispatcherPriority.Background);

            watch.Restart();
            SheetSession session = new(path, SymbolStyle.NorskData, DataRoot + "/catalog");
            long laidOut = watch.ElapsedMilliseconds;

            _session = session;
            _canvas.Session = session;
            ShowDrawing();
            Dispatcher.UIThread.Post(_canvas.FitToWindow, DispatcherPriority.Loaded);

            Netlist n = session.Editor.Root;
            _opened = relative + ": " + (size / 1024).ToString(CultureInfo.InvariantCulture) + " KB, fetched in " + Ms(fetched)
                + ", read and laid out in " + Ms(laidOut) + ", " + session.Drawing.Items.Count.ToString(CultureInfo.InvariantCulture)
                + " drawing steps, " + (n.Sources?.Count ?? 0).ToString(CultureInfo.InvariantCulture) + " original page(s), "
                + (n.Photos?.Count ?? 0).ToString(CultureInfo.InvariantCulture) + " photo(s).";
            _status.Text = _opened;
            // last: picking an entry other than the drawing starts fetching its picture
            FillShows(n);
        }

        // Fills the "show" picker: the drawing, then every original page, then every board photo.
        private void FillShows(Netlist n)
        {
            List<string> names = new();
            _showFiles.Clear();
            names.Add(DrawingEntry);
            _showFiles.Add(null);
            for (int i = 0; n.Sources != null && i < n.Sources.Count; i++)
            {
                SourcePage page = n.Sources[i];
                names.Add("Original " + (i + 1).ToString(CultureInfo.InvariantCulture) + ": " + (string.IsNullOrEmpty(page.Title) ? page.File : page.Title));
                _showFiles.Add(page.File);
            }
            for (int i = 0; n.Photos != null && i < n.Photos.Count; i++)
            {
                BoardPhoto photo = n.Photos[i];
                names.Add((photo.Side == BoardSide.Component ? "PCB front: " : "PCB back: ") + photo.File);
                _showFiles.Add(photo.File);
            }
            _shows.ItemsSource = names;
            _shows.SelectedIndex = Math.Clamp(_showAtStart, 1, names.Count) - 1;
            _showAtStart = 1;
        }

        // An entry was picked in the "show" picker.
        private async void OnShowPicked(object? sender, SelectionChangedEventArgs e)
        {
            int index = _shows.SelectedIndex;
            if (_session == null || index < 0 || index >= _showFiles.Count)
                return;
            string? file = _showFiles[index];
            if (file == null)
            {
                ShowDrawing();
                return;
            }
            try
            {
                await ShowPictureAsync(_session, file);
            }
            catch (Exception ex)
            {
                _status.Text = "The picture could not be shown: " + ex.Message;
            }
        }

        // Fetches one of the card's pictures if it is not here yet and shows it in the picture view.
        private async Task ShowPictureAsync(SheetSession session, string file)
        {
            if (SheetAttachments.IsPdf(file))
            {
                _status.Text = file + " is a PDF page; this page shows pictures only so far.";
                return;
            }
            string? path = session.Editor.Files.PathOf(file);
            if (path == null)
            {
                _status.Text = "The card does not say where " + file + " is.";
                return;
            }
            path = path.Replace('\\', '/');
            _status.Text = "Fetching " + file + " ...";
            Stopwatch watch = Stopwatch.StartNew();
            long size = await FetchToFileAsync(path);
            long fetched = watch.ElapsedMilliseconds;

            watch.Restart();
            _image.SetPicture(File.ReadAllBytes(path), "");
            long decoded = watch.ElapsedMilliseconds;

            _canvas.IsVisible = false;
            _image.IsVisible = true;
            Dispatcher.UIThread.Post(_image.Fit, DispatcherPriority.Loaded);
            _status.Text = _opened + "   |   " + file + ": " + (size / 1024).ToString(CultureInfo.InvariantCulture) + " KB, fetched in " + Ms(fetched)
                + ", decoded in " + Ms(decoded) + (_image.Bitmap == null ? ". " + _image.EmptyText : ", "
                + _image.Bitmap.PixelSize.Width.ToString(CultureInfo.InvariantCulture) + " x "
                + _image.Bitmap.PixelSize.Height.ToString(CultureInfo.InvariantCulture) + " pixels.");
        }

        // Shows the drawing control and hides the picture view.
        private void ShowDrawing()
        {
            _image.IsVisible = false;
            _canvas.IsVisible = true;
        }

        // The Fit button: the whole drawing, or the whole picture, in view.
        private void OnFit(object? sender, RoutedEventArgs e)
        {
            if (_image.IsVisible)
                _image.Fit();
            else
                _canvas.FitToWindow();
        }

        // What the drawing control's tool says (a pick, a refusal) goes to the status line.
        private void OnToolMessage(string message)
        {
            _status.Text = message;
        }

        // Makes sure the file at a path under DataRoot is in the in-memory files, fetching it from the
        // same place under data/ on the web server when it is not. Returns the file's size in bytes.
        private async Task<long> FetchToFileAsync(string path)
        {
            if (File.Exists(path))
                return new FileInfo(path).Length;
            if (!path.StartsWith(DataRoot + "/", StringComparison.Ordinal))
                throw new InvalidOperationException("The file " + path + " is outside the data this page can fetch.");
            byte[] bytes = await FetchAsync(path.Substring(DataRoot.Length + 1));
            Directory.CreateDirectory(Path.GetDirectoryName(path)!);
            File.WriteAllBytes(path, bytes);
            return bytes.Length;
        }

        // Fetches one file from data/ on the web server. Each part of the name is escaped on its own,
        // so a space or a # in a file name does not cut the address short.
        private Task<byte[]> FetchAsync(string relative)
        {
            string[] parts = relative.Split('/');
            for (int i = 0; i < parts.Length; i++)
                parts[i] = Uri.EscapeDataString(parts[i]);
            return _http.GetByteArrayAsync(Program.BaseUrl + "data/" + string.Join('/', parts));
        }

        // A time for the status line.
        private static string Ms(long ms) => ms.ToString(CultureInfo.InvariantCulture) + " ms";
    }
}
