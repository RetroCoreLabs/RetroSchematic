//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Threading.Tasks;
using Avalonia.Controls;
using Avalonia.Controls.Primitives;
using Avalonia.Input;
using Avalonia.Interactivity;
using Avalonia.Layout;
using Avalonia.Media;
using Avalonia.Media.Imaging;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// A card with pages (format version 3): the page tabs above the drawing, Page Up / Page
    /// Down, the card overview (its pages and the board photos), the Original view following
    /// the drawn page, and the menu items that convert a sheet, add a page and move a part to a
    /// page. The pages themselves are worked out in the library (<see cref="PageSet"/>,
    /// <see cref="SheetSession"/>); the window only shows them.
    /// </summary>
    public partial class MainWindow
    {
        /// <summary>
        /// The card overview (F4): the card's pages and the board photos.
        /// </summary>
        public const string ViewOverview = "overview";

        // the width the board photos are decoded to in the overview: small, so a card with many
        // photos does not hold every full-size picture in memory
        private const int OverviewPhotoWidth = 420;

        private SheetSession? _pagesOf;
        private bool _pageKeys;
        private string _overviewFrom = "";
        private readonly System.Collections.Generic.List<string> _tabTitles = new();

        /// <summary>
        /// The page tabs (the overview tab first, then one per drawn page), for tests.
        /// </summary>
        public RetroFrame.Avalonia.Controls.PageTabs PageTabStrip => PageTabs;

        /// <summary>
        /// Gets the texts of the drawing tabs, left to right, for tests and the MCP server.
        /// </summary>
        public System.Collections.Generic.IReadOnlyList<string> PageTabTitles => _tabTitles;

        /// <summary>
        /// The overview's content, for tests.
        /// </summary>
        public Panel Overview => OverviewPanel;

        /// <summary>
        /// True when the Original view is picked by hand and does not follow the drawn page.
        /// </summary>
        public bool OriginalPickedByHand => PageByHand.IsChecked == true;

        /// <summary>
        /// Shows a drawn page and the drawing (a page tab, the overview's page list).
        /// </summary>
        /// <param name="index">
        /// The drawn page's place, 0 = first.
        /// </param>
        public void ShowDrawnPage(int index)
        {
            if (_session == null)
                return;
            _session.SetPage(index);
            ShowView(ViewDrawing);
            FillPageTabs();
            Canvas.Focus();
        }

        // called when a session is shown: listen to its page changes, fill the tabs
        private void AttachPages()
        {
            if (_pagesOf != null)
                _pagesOf.PageChanged -= OnPageChanged;
            _pagesOf = _session;
            if (_session != null)
                _session.PageChanged += OnPageChanged;
            if (!_pageKeys)
            {
                // Page Up / Page Down anywhere a list or a text box has not used them
                AddHandler(KeyDownEvent, OnPageKeys, RoutingStrategies.Bubble);
                // the arrow keys are taken on the way down: otherwise focus moving between
                // buttons uses them up before they reach the window
                AddHandler(KeyDownEvent, OnArrowKeys, RoutingStrategies.Tunnel);
                _pageKeys = true;
            }
            _overviewFrom = "";
            FillPageTabs();
            FollowOriginal();
        }

        private void OnPageKeys(object? sender, KeyEventArgs e)
        {
            if (e.Handled || _session == null || e.KeyModifiers != KeyModifiers.None)
                return;
            if (_session.PageCount < 2)
                return;
            if (e.Key == Key.PageDown || e.Key == Key.PageUp)
            {
                _session.StepPage(e.Key == Key.PageDown ? 1 : -1);
                if (_view == ViewOverview)
                    ShowView(ViewDrawing);
                e.Handled = true;
            }
        }

        // the arrow keys on the photos (turn) and on the Original view (step the pages); a text
        // box or a dropdown keeps its own arrow keys
        private void OnArrowKeys(object? sender, KeyEventArgs e)
        {
            if (e.Handled || _session == null || e.KeyModifiers != KeyModifiers.None)
                return;
            if (e.Source is TextBox || e.Source is ComboBox || e.Source is ComboBoxItem)
                return;
            // on the PCB front: A, R, U and N check the chip picked on the photo
            if (_view == ViewFront && PhotoCheckPanel.IsVisible && (_photoChipPicked >= 0 || e.Key == Key.N) && (e.Key == Key.A || e.Key == Key.R || e.Key == Key.U || e.Key == Key.N || e.Key == Key.F))
            {
                if (e.Key == Key.N)
                    NextPhotoChip();
                else if (e.Key == Key.F)
                    ArmPhotoFix();
                else
                    SetPhotoChipState(e.Key == Key.A ? ReviewState.Accepted : e.Key == Key.R ? ReviewState.Rejected : ReviewState.NotChecked);
                e.Handled = true;
                return;
            }
            // on the PCB photos: Left / Right turn the board a quarter, Up / Down half a turn
            if ((_view == ViewFront || _view == ViewBack) && (e.Key == Key.Left || e.Key == Key.Right || e.Key == Key.Up || e.Key == Key.Down))
            {
                Controls.ImageView photo = _view == ViewFront ? FrontView : BackView;
                photo.Turn(e.Key == Key.Right ? 1 : e.Key == Key.Left ? -1 : 2);
                StatusText.Text = "Photo turned to " + (photo.Turns * 90) + " degrees (arrow keys turn it; the photo file is unchanged).";
                e.Handled = true;
                return;
            }
            // Left / Right step through the original pages on the Original view
            if (_view == ViewOriginal && (e.Key == Key.Left || e.Key == Key.Right))
            {
                StepOriginal(e.Key == Key.Right ? 1 : -1);
                e.Handled = true;
                return;
            }
            // Left / Right step between the shown blocks on the whole-card view
            if (_view == ViewCard && (e.Key == Key.Left || e.Key == Key.Right))
            {
                StepCardBlock(e.Key == Key.Right ? 1 : -1);
                e.Handled = true;
            }
        }

        private void OnPageChanged(SheetSession session)
        {
            FillPageTabs();
            FollowOriginal();
            // another page is another drawing: show all of it
            Canvas.FitToWindow();
            // a page change is a step in the Back / Forward history
            Record(session);
            StatusText.Text = "Page " + (session.CurrentPage?.Id ?? "") + ": " + (session.CurrentPage?.Title ?? "");
            // the scan behind the drawing follows the page's own original page
            if (ScanBehindItem.IsChecked)
                ShowScanBehind(false);
        }

        private void OnNextPage(object? sender, RoutedEventArgs e) => _session?.StepPage(1);

        private void OnPreviousPage(object? sender, RoutedEventArgs e) => _session?.StepPage(-1);

        private void OnPageByHand(object? sender, RoutedEventArgs e) => FollowOriginal();

        private void OnOriginalPrevious(object? sender, RoutedEventArgs e) => StepOriginal(-1);

        private void OnOriginalNext(object? sender, RoutedEventArgs e) => StepOriginal(1);

        /// <summary>
        /// Shows the previous or next original page on the Original view, and keeps it there.
        /// </summary>
        /// <param name="step">
        /// 1 for the next page, -1 for the previous one; the first and last pages do not wrap.
        /// </param>
        public void StepOriginal(int step)
        {
            int to = PagePicker.SelectedIndex + step;
            if (to < 0 || to >= PagePicker.ItemCount)
                return;
            // a page stepped to by hand stays, instead of following the drawn page
            PageByHand.IsChecked = true;
            PagePicker.SelectedIndex = to;
        }

        // the Original view shows the source page the drawn page was read from, unless the
        // page picker is set by hand
        private void FollowOriginal()
        {
            if (_session == null || PageByHand.IsChecked == true)
                return;
            int? source = _session.CurrentPage?.Source;
            if (source == null || source < 1 || source > PagePicker.ItemCount || PagePicker.SelectedIndex == source - 1)
                return;
            PagePicker.SelectedIndex = source.Value - 1;
        }

        /// <summary>
        /// Fills the page tabs and the page menu items for the card shown; hidden for a card
        /// without pages (and inside a block).
        /// </summary>
        public void FillPageTabs()
        {
            PageSet? set = _session?.Pages;
            bool paged = _session != null && CardPages.HasPages(_session.Editor.Root);
            // the tabs are the shared RetroFrame strip: "Card" (the overview) and one per drawn page, or one
            // "Drawing" tab for a sheet without pages; every tab shows the same drawing page, the tab picks which
            // drawn page it draws. The strip stays on the photos too, because the view switch lives at its end.
            _fillingTabs = true;
            try
            {
                System.Collections.Generic.List<string> keep = new() { SettingsKey };
                _tabTitles.Clear();
                string shown;
                if (set == null)
                {
                    keep.Add("drawing");
                    PageTabs.CloseAllExcept(keep);
                    PageTabs.Open("drawing", "Drawing", DrawingPage, userCanClose: false);
                    _tabTitles.Add("Drawing");
                    shown = "drawing";
                }
                else
                {
                    keep.Add("card");
                    for (int i = 0; i < set.Pages.Count; i++)
                        keep.Add("page:" + i.ToString(CultureInfo.InvariantCulture));
                    PageTabs.CloseAllExcept(keep);
                    PageTabs.Open("card", "Card", DrawingPage, userCanClose: false);
                    _tabTitles.Add("Card");
                    for (int i = 0; i < set.Pages.Count; i++)
                    {
                        DrawnPage page = set.Pages[i];
                        string title = page.Title.Length > 28 ? page.Title.Substring(0, 27) + "..." : page.Title;
                        string key = "page:" + i.ToString(CultureInfo.InvariantCulture);
                        PageTabs.Open(key, page.Id + "  " + title, DrawingPage, userCanClose: false);
                        PageTabs.SetTitle(key, page.Id + "  " + title);
                        _tabTitles.Add(page.Id + "  " + title);
                        PageTabs.SetDetail(key, page.Title);
                    }
                    shown = _view == ViewOverview ? "card" : "page:" + _session!.PageIndex.ToString(CultureInfo.InvariantCulture);
                }
                PageTabs.Show(shown);
            }
            finally
            {
                _fillingTabs = false;
            }
            bool editing = _session != null && !_session.Editor.ReadOnly;
            ConvertPagesItem.IsEnabled = editing && !paged && _session!.Editor.LevelPath.Count == 0;
            AddPageItem.IsEnabled = editing && _session!.Editor.LevelPath.Count == 0;
            PartToPageItem.IsEnabled = editing && paged && _session!.Selected.StartsWith("part:", StringComparison.Ordinal);
            NextPageItem.IsEnabled = _session != null && _session.PageCount > 1;
            PreviousPageItem.IsEnabled = NextPageItem.IsEnabled;
            SplitPagesItem.IsEnabled = paged;
            SplitPagesItem.IsChecked = paged && _session!.Editor.Root.PageLayout == PageLayoutMode.Split;
            OverviewItem.IsEnabled = _session != null;
            if (_view == ViewOverview)
                FillOverview();
        }

        private void OnToggleSplitPages(object? sender, RoutedEventArgs e)
        {
            if (_session == null || !CardPages.HasPages(_session.Editor.Root))
                return;
            bool split = _session.Editor.Root.PageLayout != PageLayoutMode.Split;
            _session.SetPageLayout(split ? PageLayoutMode.Split : PageLayoutMode.AsOriginal);
            FillPageTabs();
            StatusText.Text = split
                ? "Crowded pages are split automatically: " + _session.PageCount.ToString(CultureInfo.InvariantCulture) + " drawn pages."
                : "One drawn page per original page.";
        }

        /// <summary>
        /// Fills the card overview: the card's title, its pages (click one to draw it), and its
        /// board photos, small. Filled again only when the card's pages or photos change.
        /// </summary>
        public void FillOverview()
        {
            if (_session == null)
                return;
            Netlist n = _session.Editor.Root;
            PageSet set = PageSet.Of(n);
            string from = Signature(n) + "|" + NetlistReader.ToJson(n.Pages) + "|" + set.Pages.Count.ToString(CultureInfo.InvariantCulture)
                + "|" + n.Parts.Count.ToString(CultureInfo.InvariantCulture);
            if (from == _overviewFrom)
                return;
            _overviewFrom = from;
            OverviewPanel.Children.Clear();
            DetachAll("ui.page.show-drawn");
            OverviewPanel.Children.Add(Text(n.Sheet.Id + "  " + n.Sheet.Title, true));
            if (n.Board?.Title != null || n.Board?.PartNumber != null)
                OverviewPanel.Children.Add(Text("Board: " + (n.Board!.Title ?? "") + (n.Board.PartNumber == null ? "" : "  (part " + n.Board.PartNumber + ")"), false));

            OverviewPanel.Children.Add(Text(CardPages.HasPages(n)
                ? "Pages (" + n.Pages!.Count.ToString(CultureInfo.InvariantCulture) + ")"
                : "Pages: this sheet has no pages list (File > Convert to a card with pages)", true));
            Dictionary<string, string> partPages = CardPages.PartPages(n);
            for (int p = 0; n.Pages != null && p < n.Pages.Count; p++)
            {
                CardPage page = n.Pages[p];
                int chips = 0, parts = 0;
                for (int i = 0; i < n.Parts.Count; i++)
                {
                    if (partPages[n.Parts[i].Ref] != page.Id)
                        continue;
                    parts++;
                    if (!PassiveParts.IsPassive(n.Parts[i].Type))
                        chips++;
                }
                string line = page.Id + ".  " + (page.Title ?? "(no title)");
                if (page.SheetNumber != null)
                    line += "   sheet " + page.SheetNumber;
                line += "   " + chips.ToString(CultureInfo.InvariantCulture) + " chips, " + parts.ToString(CultureInfo.InvariantCulture) + " parts";
                if (page.Source != null && n.Sources != null && page.Source <= n.Sources.Count)
                    line += "   read from " + PageTitle(n.Sources[page.Source.Value - 1], page.Source.Value - 1);
                Button b = new() { Content = line, HorizontalAlignment = HorizontalAlignment.Stretch, HorizontalContentAlignment = HorizontalAlignment.Left };
                int first = set.FirstOfCardPage(page.Id);
                Bind("ui.page.show-drawn", b, page.Id, (s, a) => ShowDrawnPage(Math.Max(0, first)));
                OverviewPanel.Children.Add(b);
                // a split page: its drawn pages under it
                for (int d = 0; d < set.Pages.Count; d++)
                {
                    if (set.Pages[d].CardPage != page.Id || set.Pages[d].Id == page.Id)
                        continue;
                    int index = d;
                    Button sub = new() { Content = "      drawn page " + set.Pages[d].Id + ": " + set.Pages[d].Parts.Count.ToString(CultureInfo.InvariantCulture) + " parts", HorizontalAlignment = HorizontalAlignment.Left };
                    Bind("ui.page.show-drawn", sub, set.Pages[d].Id, (s, a) => ShowDrawnPage(index));
                    OverviewPanel.Children.Add(sub);
                }
            }

            OverviewPanel.Children.Add(Text("Board photos", true));
            WrapPanel photos = new() { Orientation = Orientation.Horizontal };
            for (int i = 0; n.Photos != null && i < n.Photos.Count; i++)
            {
                BoardPhoto ph = n.Photos[i];
                StackPanel cell = new() { Margin = new Avalonia.Thickness(0, 0, 12, 12), Spacing = 4, Width = OverviewPhotoWidth };
                byte[]? bytes = _session.Editor.Files.Read(ph.File);
                Bitmap? bmp = null;
                if (bytes != null)
                {
                    try
                    {
                        using MemoryStream ms = new(bytes);
                        bmp = Bitmap.DecodeToWidth(ms, OverviewPhotoWidth);
                    }
                    catch (Exception ex) when (ex is ArgumentException || ex is InvalidOperationException || ex is IOException || ex is NotSupportedException)
                    {
                        // the photo cannot be decoded: its caption still says which it is
                        bmp = null;
                    }
                }
                if (bmp != null)
                    cell.Children.Add(new Image { Source = bmp, Width = OverviewPhotoWidth, Stretch = Stretch.Uniform });
                else
                    cell.Children.Add(Text("(the photo file " + ph.File + " cannot be shown)", false));
                // the caption usually names the side already
                string side = ph.Side == BoardSide.Component ? "Component side" : "Solder side";
                string caption = PhotoTitle(ph);
                cell.Children.Add(Text(caption.StartsWith(side, StringComparison.OrdinalIgnoreCase) ? caption : side + ": " + caption, false));
                photos.Children.Add(cell);
            }
            if (photos.Children.Count == 0)
                OverviewPanel.Children.Add(Text("No photos (File > Board info... adds them).", false));
            else
                OverviewPanel.Children.Add(photos);
        }

        private static TextBlock Text(string text, bool header)
        {
            TextBlock t = new() { Text = text, TextWrapping = TextWrapping.Wrap };
            if (header)
                t.Classes.Add("section");
            return t;
        }

        private void OnConvertToPages(object? sender, RoutedEventArgs e)
        {
            if (_session == null)
                return;
            try
            {
                StatusText.Text = _session.Editor.ConvertToPages()
                    ? "The card now has pages (format version 3): everything is on page 1. Save to keep it."
                    : "The card has pages already.";
            }
            catch (SheetEditException ex)
            {
                StatusText.Text = ex.Message;
            }
            FillPageTabs();
            ShowEditState();
        }

        private async void OnAddPage(object? sender, RoutedEventArgs e)
        {
            if (_session == null)
                return;
            string? title = await AskLine("New page", "The new page's title, as in its title block:", "");
            if (title == null)
                return;
            try
            {
                string id = _session.Editor.AddPage(title);
                int index = _session.Pages?.FirstOfCardPage(id) ?? -1;
                if (index >= 0)
                    ShowDrawnPage(index);
                StatusText.Text = "Added page " + id + ". Chips placed now go on it.";
            }
            catch (SheetEditException ex)
            {
                StatusText.Text = ex.Message;
            }
            ShowEditState();
        }

        private async void OnPartToPage(object? sender, RoutedEventArgs e)
        {
            if (_session == null || !_session.Selected.StartsWith("part:", StringComparison.Ordinal))
                return;
            string reference = _session.Selected.Substring(5);
            string? page = await AskLine("Put " + reference + " on a page", "The id of the page to put " + reference + " on:", "");
            if (page == null)
                return;
            try
            {
                System.Collections.Generic.List<string> dropped = _session.Editor.SetPartPage(reference, page);
                StatusText.Text = reference + " is on page " + page + " now."
                    + (dropped.Count == 0 ? "" : " Fixed wire paths dropped (they ended on the old page): " + string.Join(", ", dropped) + ".");
            }
            catch (SheetEditException ex)
            {
                StatusText.Text = ex.Message;
            }
            ShowEditState();
        }

        // one line of text from a small dialog, or null when cancelled
        private async Task<string?> AskLine(string title, string question, string start)
        {
            // RetroFrame's text question: centred on this window, Enter and Esc, the main button waits for a text
            return await RetroFrame.Avalonia.Controls.Dialogs.AskTextAsync(this, new RetroFrame.Avalonia.Controls.DialogRequest
            {
                AppName = "RetroSchematic",
                Heading = title,
                Text = question,
                Input = start,
                Buttons = new[] { "OK" },
            });
        }
    }
}
