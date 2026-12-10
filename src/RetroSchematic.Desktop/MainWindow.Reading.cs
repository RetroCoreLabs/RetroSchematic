//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.Threading.Tasks;
using Avalonia.Interactivity;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Model;
using RetroSchematic.Recognition;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// Assisted reading on the Original view: "Analyse page" runs the page analyser (offline) and
    /// draws its finds, solid when sure and dashed when not, with the code read. Clicking a find
    /// shows it in the find bar: accept it as a part (code and type filled in from the reading and
    /// the catalogue, both editable) or link it to an existing part. The accepted box is stored as
    /// the part's symbol box on the page. Wire assist: click a wire end next to a part's box, pick
    /// the pin from the chip's pinout, and the pin goes on the signal named in the pin bar (another
    /// pin makes or joins that pin's signal). Every change is one undo step.
    /// </summary>
    public partial class MainWindow
    {

        /// <summary>
        /// The dpi a PDF source page is rendered at for the analyser (boxes carry it).
        /// </summary>
        private const int ReadDpi = 300;

        private const string NewPart = "(new part)";

        private static PageAnalyser? s_analyser;

        private PageAnalysis? _analysis;
        private int _analysedSource;
        private int? _analysedDpi;
        private PageFind? _pickedFind;
        private string? _wirePart;
        private bool _readingWired;

        /// <summary>
        /// Gets the last analysis of the page shown, or null.
        /// </summary>
        public PageAnalysis? Analysis => _analysis;

        /// <summary>
        /// Gets the find picked in the Original view, or null.
        /// </summary>
        public PageFind? PickedFind => _pickedFind;

        /// <summary>
        /// Gets the part wire assist picked (the pin bar is for it), or null.
        /// </summary>
        public string? WirePart => _wirePart;

        /// <summary>
        /// Gets the source page (1 = first) the Original view shows, or 0.
        /// </summary>
        public int ShownSource => PagePicker.SelectedIndex + 1;

        /// <summary>
        /// Runs the page analyser on the page the Original view shows and draws the finds. Waits for
        /// the result (the button runs it in the background).
        /// </summary>
        public void AnalyseShownPage()
        {
            AnalysisJob? job = MakeJob();
            if (job == null)
                return;
            s_analyser ??= new PageAnalyser(PageAnalyser.DefaultModelsDir);
            PageAnalysis a = s_analyser.Analyse(GreyImage.FromEncoded(job.Picture), job.Grid, job.Ids, null, job.Catalog);
            TakeAnalysis(a, job, true);
        }

        /// <summary>
        /// Shows the analysis kept in the sheet's files for the page shown, when there is one that
        /// fits the page picture, the models and the analyser now (docs/FORMAT.md, "Kept page
        /// analyses"). A kept one that does not fit is refused, and the status line says why.
        /// </summary>
        /// <returns>
        /// True when a kept analysis is shown.
        /// </returns>
        public bool ShowKeptAnalysis()
        {
            AnalysisJob? job = MakeJob(quiet: true);
            if (job == null)
                return false;
            PageAnalysis? a = StoredAnalysis.Find(_session!.Editor.Files, job.Key, out string? why, out string? made);
            if (a == null)
            {
                if (why != null)
                    ReadStatus.Text = "The kept analysis of this page is not used: " + why + ". Analyse page runs it again.";
                return false;
            }
            TakeAnalysis(a, job, false);
            ReadStatus.Text = "Kept analysis from " + made + ": " + ReadStatus.Text;
            return true;
        }

        /// <summary>
        /// Picks a find to accept, as a click on it does.
        /// </summary>
        /// <param name="id">
        /// The find's number.
        /// </param>
        public void PickFind(int id)
        {
            for (int i = 0; _analysis != null && i < _analysis.Finds.Count; i++)
            {
                if (_analysis.Finds[i].Id == id)
                {
                    ShowFind(_analysis.Finds[i]);
                    return;
                }
            }
        }

        /// <summary>
        /// Accepts the picked find with the code, type and link in the find bar.
        /// </summary>
        /// <returns>
        /// The part the box is tied to, or null (nothing picked, refused, or a box without a part).
        /// </returns>
        public string? AcceptPickedFind()
        {
            if (_session == null || _pickedFind == null)
                return null;
            PageFind f = _pickedFind;
            string? link = FindLink.SelectedItem as string;
            SymbolBox box = new()
            {
                Source = _analysedSource, X = f.X, Y = f.Y, Width = f.Width, Height = f.Height, Dpi = _analysedDpi,
                Kind = f.Kind, GateKind = f.GateKind, Score = f.Score, By = "tool",
                // a circle's connector pin (P.32) or a label's text, and a diamond's signal
                Text = Blank(FindPinText.Text), Net = Blank(FindNet.Text),
            };
            try
            {
                string? part = _session.Editor.AcceptFind(box, Blank(FindCode.Text), Blank(FindType.Text), link == null || link == NewPart ? null : link);
                ReadStatus.Text = part == null ? "Stored the " + f.Kind + " as a symbol box." : "Accepted as the box of " + part + ".";
                _pickedFind = null;
                FindBar.IsVisible = false;
                ShowReading();
                return part;
            }
            catch (SheetEditException ex)
            {
                ReadStatus.Text = ex.Message;
                return null;
            }
        }

        /// <summary>
        /// Wire assist: a click at a picture point (the shown picture's pixels) picks the part whose
        /// symbol box holds it or is near it and offers its pins.
        /// </summary>
        /// <param name="x">
        /// Picture x.
        /// </param>
        /// <param name="y">
        /// Picture y.
        /// </param>
        /// <returns>
        /// The part, or null when no box is there.
        /// </returns>
        public string? PickWireEnd(double x, double y)
        {
            if (_session == null)
                return null;
            int source = ShownSource;
            double k = ViewScale(ReadDpiOfBoxes(source));
            SymbolBox? b = SymbolBoxes.PartBoxAt(_session.Editor.Root, source, x / k, y / k, SheetEditor.WireEndMargin);
            if (b == null)
            {
                ReadStatus.Text = "No accepted part's box is near that point; accept the part first.";
                PinBar.IsVisible = false;
                _wirePart = null;
                return null;
            }
            _wirePart = b.Ref;
            List<ChipPin> pins = new(_session.Editor.PinoutOf(b.Ref!));
            pins.Sort((p, q) => p.Number.CompareTo(q.Number));
            List<string> items = new(pins.Count);
            for (int i = 0; i < pins.Count; i++)
                items.Add(pins[i].Number.ToString(CultureInfo.InvariantCulture) + "  " + (pins[i].Inverted ? "/" : "") + pins[i].Name);
            PinPicker.ItemsSource = items;
            PinPicker.SelectedIndex = items.Count > 0 ? 0 : -1;
            PinText.Text = "Pin of " + b.Ref;
            PinBar.IsVisible = true;
            ReadStatus.Text = items.Count == 0 ? b.Ref + " has no pin table in the catalogue." : "Pick the pin the wire ends on.";
            return b.Ref;
        }

        /// <summary>
        /// Wire assist: puts the pin picked in the pin bar on the signal (or pin) named there. The
        /// signal it ends on is kept in the bar, so the next pin joins the same signal.
        /// </summary>
        /// <returns>
        /// The signal, or null when refused.
        /// </returns>
        public string? ConnectPickedPin()
        {
            if (_session == null || _wirePart == null || PinPicker.SelectedItem is not string item)
                return null;
            string pin = _wirePart + "." + item.Substring(0, item.IndexOf(' '));
            try
            {
                string target = PinTarget.Text?.Trim() ?? "";
                string signal = target.Length == 0 ? throw new SheetEditException("Name the signal (or a pin) the wire is on.") : _session.Editor.ConnectTo(pin, target);
                PinTarget.Text = signal;
                ReadStatus.Text = "Pin " + pin + " is on signal " + signal + ".";
                return signal;
            }
            catch (SheetEditException ex)
            {
                ReadStatus.Text = ex.Message;
                return null;
            }
        }

        private async void OnAnalysePage(object? sender, RoutedEventArgs e)
        {
            // the sheet the run is for: another sheet opened while it runs does not get its finds
            SheetSession? session = _session;
            AnalyseButton.IsEnabled = false;
            try
            {
                // inside the try: a page picture that cannot be decoded is reported too
                AnalysisJob? job = MakeJob();
                if (job == null)
                    return;
                ReadStatus.Text = "Analysing the page...";
                PageAnalysis a = await Task.Run(() =>
                {
                    s_analyser ??= new PageAnalyser(PageAnalyser.DefaultModelsDir);
                    return s_analyser.Analyse(GreyImage.FromEncoded(job.Picture), job.Grid, job.Ids, null, job.Catalog);
                });
                if (_session == session && ShownSource == job.Source)
                    TakeAnalysis(a, job, true);
            }
            catch (Exception ex) when (ex is InvalidOperationException || ex is System.IO.IOException || ex is Microsoft.ML.OnnxRuntime.OnnxRuntimeException)
            {
                ReadStatus.Text = "The page could not be analysed: " + ex.Message;
            }
            finally
            {
                AnalyseButton.IsEnabled = true;
            }
        }

        private void OnAcceptFind(object? sender, RoutedEventArgs e) => AcceptPickedFind();

        private void OnConnectPin(object? sender, RoutedEventArgs e) => ConnectPickedPin();

        private void OnWireAssist(object? sender, RoutedEventArgs e)
        {
            FindBar.IsVisible = false;
            _pickedFind = null;
            if (WireAssist.IsChecked != true)
                PinBar.IsVisible = false;
            ReadStatus.Text = WireAssist.IsChecked == true ? "Click a wire end next to an accepted part." : "";
            ShowReading();
        }

        // the picture, board grid, catalogue names and key for one run, or null with the reason
        // shown (quiet: no reason shown, for the look for a kept run when a page is shown)
        private AnalysisJob? MakeJob(bool quiet = false)
        {
            if (_session == null)
                return null;
            int source = ShownSource;
            byte[] bytes;
            int? dpi;
            try
            {
                bytes = _session.Editor.SourcePicture(source, ReadDpi, out dpi);
            }
            catch (SheetEditException ex)
            {
                if (!quiet)
                    ReadStatus.Text = ex.Message;
                return null;
            }
            HashSet<string> ids = new(StringComparer.Ordinal);
            if (_session.Editor.Catalog != null)
                ids.UnionWith(_session.Editor.Catalog.Types());
            // the code range from the sheet's board type file, else the analyser's own for the bus
            CodeRange grid = BoardTemplate.CodeRangeOf(_session.Editor.Catalog?.Folder, _session.Editor.Root)
                ?? PageAnalyser.RangeOf(_session.Editor.Root.Sheet.Bus == MachineBus.Nd100 ? BoardGrid.Nd100 : BoardGrid.Nord10);
            AnalysisKey key = StoredAnalysis.KeyFor(bytes, dpi, grid, null, ids, PageAnalyser.DefaultModelsDir, PageAnalyser.DefaultThreshold, true);
            SourcePage page = _session.Editor.Root.Sources![source - 1];
            return new AnalysisJob(bytes, grid, ids, source, dpi, key, page.File, page.PdfPage, _session.Editor.Catalog);
        }

        // a new run is kept in the sheet's files (written on the next save)
        private void TakeAnalysis(PageAnalysis a, AnalysisJob job, bool keep)
        {
            if (keep && _session != null)
            {
                StoredAnalysis.Keep(_session.Editor.Files, job.Key, a, job.File, job.PdfPage, DateTimeOffset.Now);
                _session.Editor.MarkAnalysisKept();
                ShowEditState();
            }
            _analysis = a;
            _analysedSource = job.Source;
            _analysedDpi = job.Dpi;
            _pickedFind = null;
            FindBar.IsVisible = false;
            int chips = 0, gates = 0, sure = 0;
            for (int i = 0; i < a.Finds.Count; i++)
            {
                chips += a.Finds[i].Kind == "chip" ? 1 : 0;
                gates += a.Finds[i].Kind == "gate" ? 1 : 0;
                sure += a.Finds[i].IsSure ? 1 : 0;
            }
            ReadStatus.Text = string.Create(CultureInfo.InvariantCulture,
                $"{a.Finds.Count} finds: {chips} chips, {gates} gates, {sure} sure (solid), the rest unsure (dashed). Guesses until accepted; click one. {a.Milliseconds / 1000.0:0.0} s{(keep ? ", kept in the sheet (saved with it)" : "")}.");
            ShowReading();
        }

        private void WireReading()
        {
            if (_readingWired)
                return;
            _readingWired = true;
            OriginalView.PictureClicked += p =>
            {
                if (ReviewOn)
                    ClickReviewBox(p.X, p.Y);
                else if (WireAssist.IsChecked == true)
                    PickWireEnd(p.X, p.Y);
                else if (!ClickFind(p.X, p.Y))
                    ClickSymbolBox(p.X, p.Y);
            };
            // the chip-box review's fix drag comes first; it takes the drag only while Fix is armed
            OriginalView.EditStart = (p, shift) => StartReviewDrag(p) || StartBoxDrag(p, shift);
            OriginalView.EditMove = p =>
            {
                if (_reviewDragMode.Length > 0)
                    MoveReviewDrag(p);
                else
                    MoveBoxDrag(p);
            };
            OriginalView.EditEnd = () =>
            {
                if (_reviewDragMode.Length > 0)
                    EndReviewDrag();
                else
                    EndBoxDrag();
            };
        }

        // a click on the picture: the smallest open find under it; false when there is none
        private bool ClickFind(double x, double y)
        {
            if (_analysis == null)
                return false;
            double k = ViewScale(_analysedDpi);
            PageFind? best = null;
            for (int i = 0; i < _analysis.Finds.Count; i++)
            {
                PageFind f = _analysis.Finds[i];
                if (x < f.X * k || x > (f.X + f.Width) * k || y < f.Y * k || y > (f.Y + f.Height) * k || Accepted(f))
                    continue;
                if (best == null || (double)f.Width * f.Height < (double)best.Width * best.Height)
                    best = f;
            }
            if (best == null)
                return false;
            ShowFind(best);
            return true;
        }

        private void ShowFind(PageFind f)
        {
            if (_session == null)
                return;
            _pickedFind = f;
            FindText.Text = string.Create(CultureInfo.InvariantCulture,
                $"Find {f.Id}: {f.Kind}{(f.GateKind != null ? " " + f.GateKind : "")}, score {f.Score:0.00}{(f.IsSure ? ", sure" : ", unsure")}{(f.CodeFromColumn ? ", code from the column" : "")}{(f.TypeText.Length > 0 ? ", type read \"" + f.TypeText + "\"" : "")}.");
            FindCode.Text = f.Code ?? "";
            FindPinText.Text = "";
            FindNet.Text = "";
            BoxBar.IsVisible = false;
            _barBox = -1;
            _newBox = null;
            Part? existing = f.Code == null ? null : _session.Editor.FindPart(f.Code);
            FindType.Text = existing?.Type ?? f.TypeId ?? "";
            List<string> parts = new() { NewPart };
            List<string> refs = new();
            for (int i = 0; i < _session.Editor.Root.Parts.Count; i++)
                refs.Add(_session.Editor.Root.Parts[i].Ref);
            refs.Sort(StringComparer.Ordinal);
            parts.AddRange(refs);
            FindLink.ItemsSource = parts;
            FindLink.SelectedIndex = 0;
            FindBar.IsVisible = true;
            ReadStatus.Text = _session.Editor.ReadOnly ? "Switch on edit mode to accept a find." : "Check the code and type, then Accept.";
            ShowReading();
        }

        // true when an accepted symbol box on the page covers the find
        private bool Accepted(PageFind f)
        {
            List<SymbolBox>? boxes = _session?.Editor.Root.SymbolBoxes;
            for (int i = 0; boxes != null && i < boxes.Count; i++)
            {
                SymbolBox b = boxes[i];
                if (b.Source != _analysedSource)
                    continue;
                double ix = Math.Min(b.X + b.Width, f.X + f.Width) - Math.Max(b.X, f.X);
                double iy = Math.Min(b.Y + b.Height, f.Y + f.Height) - Math.Max(b.Y, f.Y);
                if (ix > 0 && iy > 0 && ix * iy > 0.5 * Math.Min(b.Width * b.Height, (double)f.Width * f.Height))
                    return true;
            }
            return false;
        }

        // shown picture pixels per box pixel: a PDF page is shown at ShowDpi, boxes are at their dpi
        private static double ViewScale(int? boxDpi) => boxDpi == null ? 1.0 : ShowDpi / (double)boxDpi.Value;

        // the dpi of boxes on a source: a PDF source is read at ReadDpi, a picture at its own pixels
        private int? ReadDpiOfBoxes(int source)
        {
            List<SourcePage>? s = _session?.Editor.Root.Sources;
            return s != null && source >= 1 && source <= s.Count && SheetAttachments.IsPdf(s[source - 1].File) ? ReadDpi : null;
        }

        /// <summary>
        /// Draws the accepted symbol boxes of the shown page and the open finds of its analysis,
        /// and shows the reading bar in the Original view.
        /// </summary>
        private void ShowReading()
        {
            WireReading();
            ReadBar.IsVisible = _session != null && _view == ViewOriginal;
            int source = ShownSource;
            List<PcbBox> boxes = new();
            List<SymbolBox>? stored = _session?.Editor.Root.SymbolBoxes;
            int count = stored?.Count ?? 0;
            // a box being dragged is drawn where it is now: in place of its stored one, or (a new
            // box being drawn, or one waiting in the box bar) after the stored ones
            SymbolBox? extra = _boxDragNow != null && _boxDragIndex < 0 ? _boxDragNow : _barBox < 0 && BoxBar.IsVisible ? _newBox : null;
            for (int i = 0; i < count + (extra != null ? 1 : 0); i++)
            {
                SymbolBox b = i == count ? extra! : _boxDragNow != null && i == _boxDragIndex ? _boxDragNow : stored![i];
                if (b.Source != source || !(b.Width > 0) || !(b.Height > 0))
                    continue;
                double k = ViewScale(b.Dpi);
                string name = b.Ref ?? b.Text ?? b.Net ?? b.Kind;
                if (b.Gate != null)
                    name += "/" + b.Gate.Value.ToString(CultureInfo.InvariantCulture);
                boxes.Add(new PcbBox
                {
                    Ref = name,
                    Owner = b.Ref == null ? "" : "part:" + b.Ref,
                    ByHand = b.By == "hand",
                    Corners = new[]
                    {
                        new GridPoint(b.X * k, b.Y * k), new GridPoint((b.X + b.Width) * k, b.Y * k),
                        new GridPoint((b.X + b.Width) * k, (b.Y + b.Height) * k), new GridPoint(b.X * k, (b.Y + b.Height) * k),
                    },
                });
            }
            OriginalView.Boxes = boxes;
            OriginalView.ShowBoxes = true;
            List<FindMark> marks = new();
            if (_analysis != null && _analysedSource == source)
            {
                double k = ViewScale(_analysedDpi);
                for (int i = 0; i < _analysis.Finds.Count; i++)
                {
                    PageFind f = _analysis.Finds[i];
                    if (Accepted(f))
                        continue;
                    marks.Add(new FindMark
                    {
                        Id = f.Id, X = f.X * k, Y = f.Y * k, Width = f.Width * k, Height = f.Height * k,
                        Label = f.Code ?? "", Sure = f.IsSure, Picked = f == _pickedFind,
                    });
                }
            }
            // the chip-box review draws its own boxes in place of the analyser's finds
            OriginalView.Finds = ReviewOn ? ReviewMarks(source) : marks;
            ShowReviewPanel();
            OriginalView.InvalidateVisual();
        }

        private static string? Blank(string? s) => string.IsNullOrWhiteSpace(s) ? null : s.Trim();

        // one run of the analyser on the page shown: what it reads and its key
        private sealed record AnalysisJob(byte[] Picture, CodeRange Grid, HashSet<string> Ids, int Source, int? Dpi, AnalysisKey Key, string File, int? PdfPage, ChipCatalog? Catalog);
    }
}
