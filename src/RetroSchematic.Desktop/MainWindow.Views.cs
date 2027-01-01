//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using System.Net.Http;
using System.Threading.Tasks;
using Avalonia.Controls;
using Avalonia.Controls.Primitives;
using Avalonia.Interactivity;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The views of the middle of the window: the drawing, the whole card on one plane, the card
    /// overview, the original schematic page(s), and photos of the board's component side (front)
    /// and solder side (back). Each picture view zooms and pans like the drawing and keeps its own
    /// zoom. The pictures come from the sheet's
    /// "sources" and "photos" (docs/FORMAT.md), held inside a .rsx or linked from a .rsc. A card with no
    /// photo of a side in its files shows the photos it links in the ND PCB catalogue (card.photoLinks with
    /// a catalogueFile), fetched from the catalogue's web site when the view is shown.
    /// </summary>
    public partial class MainWindow
    {
        /// <summary>
        /// The drawing (F5).
        /// </summary>
        public const string ViewDrawing = "drawing";

        /// <summary>
        /// The original schematic page (F6).
        /// </summary>
        public const string ViewOriginal = "original";

        /// <summary>
        /// The photo of the component side (F7).
        /// </summary>
        public const string ViewFront = "front";

        /// <summary>
        /// The photo of the solder side (F8).
        /// </summary>
        public const string ViewBack = "back";

        // the resolution a PDF source page is shown at (packing a .rsx uses 300 dpi)
        private const int ShowDpi = 150;

        private string _view = ViewDrawing;

        // the files the pictures were loaded from, so an edit that does not touch them does
        // not decode them again
        private string _picturesFrom = "";
        private bool _fillingPages;

        // which photo of each side is shown, among that side's photos (0 = the first)
        private int _frontPick;
        private int _backPick;

        // the one web client of the window, made at the first fetch
        private static HttpClient? s_web;

        // the linked photos fetched so far, by web address: a photo is fetched once while the window is open
        private readonly Dictionary<string, byte[]> _webPhotos = new(StringComparer.Ordinal);

        // the address each photo view shows or is fetching a linked photo from; "" when it shows none
        private string _frontLinked = "";
        private string _backLinked = "";

        /// <summary>
        /// Fetches a file from the web by its full address.
        /// </summary>
        /// <param name="address">
        /// The file's web address.
        /// </param>
        /// <returns>
        /// The file's bytes.
        /// </returns>
        public delegate Task<byte[]> WebFetcher(string address);

        /// <summary>
        /// How the window fetches a linked board photo from the ND PCB catalogue's web site. A
        /// test puts its own in place, so no test touches the network.
        /// </summary>
        public WebFetcher FetchFromWeb { get; set; } = FetchOverHttpAsync;

        /// <summary>
        /// The fetch of a linked photo that is under way, or the last one; a test waits for it.
        /// </summary>
        public Task LinkedPhotoFetch { get; private set; } = Task.CompletedTask;

        /// <summary>
        /// The view shown now: drawing, card, overview, original, front or back.
        /// </summary>
        public string CurrentView => _view;

        /// <summary>
        /// The picture view of the original page.
        /// </summary>
        public ImageView Original => OriginalView;

        /// <summary>
        /// The picture view of the component side.
        /// </summary>
        public ImageView Front => FrontView;

        /// <summary>
        /// The picture view of the solder side.
        /// </summary>
        public ImageView Back => BackView;

        /// <summary>
        /// The page picker for a sheet with several original pages.
        /// </summary>
        public ComboBox Pages => PagePicker;

        /// <summary>
        /// Shows one of the views. Each keeps its own zoom and place.
        /// </summary>
        /// <param name="view">
        /// drawing, card, overview, original, front or back (the View constants).
        /// </param>
        /// <exception cref="ArgumentException">
        /// No view has that name.
        /// </exception>
        public void ShowView(string view)
        {
            if (view != ViewDrawing && view != ViewOriginal && view != ViewFront && view != ViewBack && view != ViewOverview && view != ViewCard)
                throw new ArgumentException("No view called " + view + ".", nameof(view));
            if (_session == null && view != ViewDrawing)
                return;
            _view = view;
            _contextBarClosed = false;
            ShowWholeCard(view == ViewCard);
            Canvas.IsVisible = view == ViewDrawing || view == ViewCard;
            OriginalView.IsVisible = view == ViewOriginal;
            FrontView.IsVisible = view == ViewFront;
            BackView.IsVisible = view == ViewBack;
            OverviewView.IsVisible = view == ViewOverview;
            if (view == ViewOverview)
                FillOverview();
            FillPageTabs();
            PagePickerBar.IsVisible = view == ViewOriginal && PagePicker.ItemCount > 1;
            if (view == ViewOriginal)
                Avalonia.Threading.Dispatcher.UIThread.Post(OriginalView.FitUnlessZoomedTo, Avalonia.Threading.DispatcherPriority.Loaded);
            ReadBar.IsVisible = _session != null && view == ViewOriginal;
            ShowReviewPanel();
            FillPhotoPicker();
            // a linked photo is fetched when its view is first looked at, not when the card opens
            if (view == ViewFront || view == ViewBack)
                FetchLinkedPhoto(view == ViewFront ? BoardSide.Component : BoardSide.Solder);
            ShowContextBar();
            TbViewDrawing.IsChecked = view == ViewDrawing;
            TbViewCard.IsChecked = view == ViewCard;
            TbViewOriginal.IsChecked = view == ViewOriginal;
            TbViewFront.IsChecked = view == ViewFront;
            TbViewBack.IsChecked = view == ViewBack;
            UpdatePhotoMarkButtons();
            ShowDrawingHelp();
        }

        // a card with nothing to draw: say what has been read and what is still to do, over the empty drawing
        private void ShowDrawingHelp()
        {
            string? text = _session != null && _view == ViewDrawing ? EmptyDrawingHelp.Text(_session.Editor.Root) : null;
            DrawingEmptyHelp.IsVisible = text != null;
            DrawingEmptyHelpText.Text = text ?? "";
        }

        private void OnViewButton(object? sender, RoutedEventArgs e)
        {
            if (sender is ToggleButton b && b.Tag is string view)
                ShowView(view);
        }

        private void OnViewItem(object? sender, RoutedEventArgs e)
        {
            if (sender is MenuItem m && m.Tag is string view)
                ShowView(view);
        }

        private void OnPagePicked(object? sender, SelectionChangedEventArgs e)
        {
            if (!_fillingPages)
                ShowPage(PagePicker.SelectedIndex);
        }

        /// <summary>
        /// Which original page the Original view shows (0 = first), or -1.
        /// </summary>
        public int OriginalPageShown => PagePicker.SelectedIndex;

        /// <summary>
        /// Loads the original pages and the photos of the open sheet into their views (again
        /// only when the files named have changed).
        /// </summary>
        public void LoadPictures()
        {
            bool open = _session != null;
            TbViewOriginal.IsEnabled = open;
            TbViewCard.IsEnabled = open;
            TbViewFront.IsEnabled = open;
            TbViewBack.IsEnabled = open;
            BoardInfoItem.IsEnabled = open;
            ImportCatalogueItem.IsEnabled = open;
            if (_session == null)
                return;
            Netlist n = _session.Editor.Root;
            string from = Signature(n) + "|" + _session.Editor.Files.Folder;
            if (from == _picturesFrom)
            {
                // the parts or the grid may have changed even when the pictures did not
                RefreshPcb();
                return;
            }
            _picturesFrom = from;

            _fillingPages = true;
            List<string> titles = new();
            for (int i = 0; n.Sources != null && i < n.Sources.Count; i++)
                titles.Add(PageTitle(n.Sources[i], i));
            PagePicker.ItemsSource = titles;
            PagePicker.SelectedIndex = titles.Count > 0 ? 0 : -1;
            _fillingPages = false;
            ShowPage(titles.Count > 0 ? 0 : -1);
            // the original page of the drawn page shown, unless picked by hand
            FollowOriginal();
            _frontPick = 0;
            _backPick = 0;
            _photoChipPicked = -1;
            ShowPhoto(BoardSide.Component);
            ShowPhoto(BoardSide.Solder);
            PagePickerBar.IsVisible = _view == ViewOriginal && titles.Count > 1;
            FillPhotoPicker();
            RefreshPcb();
        }

        /// <summary>
        /// The photo picker for a side with several photos (the old and the new board, say).
        /// </summary>
        public ComboBox PhotoChoice => PhotoPicker;

        /// <summary>
        /// Which photo of a side its view shows: 0 = the first photo of that side in the sheet.
        /// </summary>
        /// <param name="side">
        /// The side.
        /// </param>
        /// <returns>
        /// The place among that side's photos.
        /// </returns>
        public int PhotoShown(BoardSide side) => side == BoardSide.Component ? _frontPick : _backPick;

        /// <summary>
        /// Shows another photo of a side in its view.
        /// </summary>
        /// <param name="side">
        /// The side.
        /// </param>
        /// <param name="which">
        /// The place among that side's photos, 0 first.
        /// </param>
        public void PickPhoto(BoardSide side, int which)
        {
            if (_session == null || which < 0)
                return;
            int own = PhotosOf(_session.Editor.Root, side).Count;
            // a side with no photo in the card's files picks among its linked photos
            if (which >= (own > 0 ? own : LinkedPhotos.Of(_session.Editor.Root, side).Count))
                return;
            if (side == BoardSide.Component)
            {
                _frontPick = which;
                _photoChipPicked = -1;
            }
            else
                _backPick = which;
            ShowPhoto(side);
            FillPhotoPicker();
            RefreshPcb();
        }

        /// <summary>
        /// The name of a photo in the picker: its caption, else its file, and the variant.
        /// </summary>
        /// <param name="p">
        /// The photo.
        /// </param>
        /// <returns>
        /// The text.
        /// </returns>
        public static string PhotoTitle(BoardPhoto p)
        {
            string t = p.Caption ?? Path.GetFileName(p.File);
            if (p.Variant != null && p.Caption == null)
                t += " (" + p.Variant + ")";
            return t;
        }

        // the places in the sheet's list of the photos of one side
        private static List<int> PhotosOf(Netlist n, BoardSide side)
        {
            List<int> list = new();
            for (int i = 0; n.Photos != null && i < n.Photos.Count; i++)
            {
                if (n.Photos[i].Side == side)
                    list.Add(i);
            }
            return list;
        }

        private void ShowPhoto(BoardSide side)
        {
            ImageView view = side == BoardSide.Component ? FrontView : BackView;
            Netlist n = _session!.Editor.Root;
            if (side == BoardSide.Component)
                _frontLinked = "";
            else
                _backLinked = "";
            if (PhotosOf(n, side).Count == 0 && LinkedPhotos.Of(n, side).Count > 0)
            {
                ShowLinkedPhoto(side);
                return;
            }
            byte[]? b = PhotoBytes(n, side, PhotoShown(side), out string? problem);
            view.SetPicture(b, problem ?? (side == BoardSide.Component
                ? "This sheet has no photo of the component side (File > Board info...)"
                : "This sheet has no photo of the solder side (File > Board info...)"));
        }

        // The card has no photo of this side in its files and links one or more in the ND PCB catalogue:
        // the one picked is shown from what was fetched before, else the view says where it will come
        // from and the fetch starts when the view is the one looked at.
        private void ShowLinkedPhoto(BoardSide side)
        {
            ImageView view = side == BoardSide.Component ? FrontView : BackView;
            List<CardPhotoLink> links = LinkedPhotos.Of(_session!.Editor.Root, side);
            string address = LinkedPhotos.Address(links[Math.Clamp(PhotoShown(side), 0, links.Count - 1)]);
            if (side == BoardSide.Component)
                _frontLinked = address;
            else
                _backLinked = address;
            if (_webPhotos.TryGetValue(address, out byte[]? have))
            {
                view.SetPicture(have, "");
                return;
            }
            view.SetPicture(null, "This card's photo is not in its files. It is fetched from " + address + " when this view is shown.");
            if (_view == (side == BoardSide.Component ? ViewFront : ViewBack))
                FetchLinkedPhoto(side);
        }

        // Starts the fetch of the linked photo a side's view is waiting for, when there is one.
        private void FetchLinkedPhoto(BoardSide side)
        {
            string address = side == BoardSide.Component ? _frontLinked : _backLinked;
            if (address.Length == 0 || _webPhotos.ContainsKey(address))
                return;
            (side == BoardSide.Component ? FrontView : BackView).SetPicture(null, "Fetching the photo from " + address + " ...");
            LinkedPhotoFetch = FetchLinkedPhotoAsync(side, address);
        }

        // Fetches one linked photo and shows it, unless another card or photo was picked meanwhile.
        // A fetch that fails is said in the view and in the status line, with the address and the
        // setting that holds the site's address; nothing is shown in the photo's place.
        private async Task FetchLinkedPhotoAsync(BoardSide side, string address)
        {
            byte[]? bytes = null;
            string problem = "";
            try
            {
                bytes = await FetchFromWeb(address);
            }
            catch (Exception ex) when (ex is HttpRequestException || ex is IOException || ex is TaskCanceledException)
            {
                problem = "The photo could not be fetched from " + address + ": " + ex.Message
                    + " (the site's address is catalogue.webAddress in the settings)";
            }
            if (bytes != null)
                _webPhotos[address] = bytes;
            if ((side == BoardSide.Component ? _frontLinked : _backLinked) != address)
                return;
            ImageView view = side == BoardSide.Component ? FrontView : BackView;
            view.SetPicture(bytes, problem);
            if (bytes == null)
                StatusText.Text = problem;
            else
                Avalonia.Threading.Dispatcher.UIThread.Post(view.Fit, Avalonia.Threading.DispatcherPriority.Loaded);
        }

        // The window's own fetch: one web client for the program's life.
        private static Task<byte[]> FetchOverHttpAsync(string address)
        {
            s_web ??= new HttpClient { Timeout = TimeSpan.FromSeconds(60) };
            return s_web.GetByteArrayAsync(address);
        }

        // the picker lists the photos of the side shown; hidden when it has one or none
        private void FillPhotoPicker()
        {
            // the photo check bar follows the view too (PCB front only)
            ShowPhotoChipBar();
            if (_session == null || (_view != ViewFront && _view != ViewBack))
            {
                PhotoPickerBar.IsVisible = false;
                return;
            }
            BoardSide side = _view == ViewFront ? BoardSide.Component : BoardSide.Solder;
            Netlist n = _session.Editor.Root;
            List<int> mine = PhotosOf(n, side);
            List<string> titles = new();
            for (int i = 0; i < mine.Count; i++)
                titles.Add(PhotoTitle(n.Photos![mine[i]]));
            if (mine.Count == 0)
            {
                // no photo of the side in the card's files: its linked photos
                List<CardPhotoLink> links = LinkedPhotos.Of(n, side);
                for (int i = 0; i < links.Count; i++)
                    titles.Add(LinkedPhotos.Title(links[i]));
            }
            _fillingPages = true;
            PhotoPicker.ItemsSource = titles;
            PhotoPicker.SelectedIndex = titles.Count == 0 ? -1 : PhotoShown(side);
            _fillingPages = false;
            PhotoPickerBar.IsVisible = titles.Count > 1;
        }

        private void OnPhotoPicked(object? sender, SelectionChangedEventArgs e)
        {
            if (_fillingPages || PhotoPicker.SelectedIndex < 0)
                return;
            PickPhoto(_view == ViewFront ? BoardSide.Component : BoardSide.Solder, PhotoPicker.SelectedIndex);
            // the keyboard goes to the photo picked: left in the dropdown, the arrow keys changed the
            // photo instead of turning it (Ronny, 2026-12-09)
            (_view == ViewFront ? FrontView : BackView).Focus();
        }

        /// <summary>
        /// The title of a source page in the picker: its own title, else its file and page.
        /// </summary>
        /// <param name="s">
        /// The page.
        /// </param>
        /// <param name="index">
        /// Its place in the list, 0 first.
        /// </param>
        /// <returns>
        /// The text.
        /// </returns>
        public static string PageTitle(SourcePage s, int index) => Controls.BoardPanel.PageTitle(s, index); // the one copy is the board panel's, which the web page has too

        private void ShowPage(int index)
        {
            Netlist? n = _session?.Editor.Root;
            if (n?.Sources == null || index < 0 || index >= n.Sources.Count)
            {
                OriginalView.SetPicture(null, "This sheet has no original page (File > Board info... adds one)");
                return;
            }
            string? problem = null;
            byte[]? bytes = PictureOf(n.Sources[index], ref problem);
            OriginalView.SetPicture(bytes, problem ?? "");
            // a run kept in the sheet for this page is shown at once (refused when stale)
            if (bytes != null && (_analysis == null || _analysedSource != index + 1))
                ShowKeptAnalysis();
            ShowReading();
            // another page is another picture: show all of it, once the bars above have their
            // final size (the page tabs hide and show with the view)
            Avalonia.Threading.Dispatcher.UIThread.Post(OriginalView.FitUnlessZoomedTo, Avalonia.Threading.DispatcherPriority.Loaded);
        }

        // a source page as picture bytes: a PDF page is rendered, a picture is used as it is
        private byte[]? PictureOf(SourcePage s, ref string? problem)
        {
            byte[]? data = _session!.Editor.Files.Read(s.File);
            if (data == null)
            {
                problem = "The page file " + s.File + " cannot be found.";
                return null;
            }
            if (!SheetAttachments.IsPdf(s.File))
                return data;
            if (SheetEditor.Pdf == null || s.PdfPage == null)
            {
                problem = "The PDF page of " + s.File + " cannot be shown.";
                return null;
            }
            try
            {
                return SheetEditor.Pdf(data, s.PdfPage.Value, ShowDpi);
            }
            catch (IOException ex)
            {
                problem = ex.Message;
                return null;
            }
        }

        // one photo of a side (0 = its first), or null with the reason
        private byte[]? PhotoBytes(Netlist n, BoardSide side, int which, out string? problem)
        {
            problem = null;
            List<int> mine = PhotosOf(n, side);
            if (mine.Count == 0)
                return null;
            BoardPhoto p = n.Photos![mine[Math.Clamp(which, 0, mine.Count - 1)]];
            byte[]? b = _session!.Editor.Files.Read(p.File);
            if (b == null)
                problem = "The photo file " + p.File + " cannot be found.";
            return b;
        }

        private static string Signature(Netlist n)
        {
            System.Text.StringBuilder sb = new();
            for (int i = 0; n.Sources != null && i < n.Sources.Count; i++)
                sb.Append(n.Sources[i].File).Append('#').Append(n.Sources[i].PdfPage).Append('#').Append(n.Sources[i].Title).Append(';');
            for (int i = 0; n.Photos != null && i < n.Photos.Count; i++)
                sb.Append(n.Photos[i].File).Append('@').Append(n.Photos[i].Side).Append('#').Append(n.Photos[i].Caption).Append(';');
            return sb.ToString();
        }

        // the zoom buttons and Fit act on the view shown
        private ImageView? ShownPicture()
            => _view == ViewOriginal ? OriginalView : _view == ViewFront ? FrontView : _view == ViewBack ? BackView : null;
    }
}
