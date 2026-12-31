//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Globalization;
using System.Text;
using ModelContextProtocol;
using ModelContextProtocol.Server;
using RetroSchematic.Model;
using RetroSchematic.Recognition;
using RetroSchematic.Render;

namespace RetroSchematic.Mcp
{
    /// <summary>
    /// The MCP tools for assisted reading of an original page: run the page analyser, accept a
    /// find as a part (or link it to one), set a symbol box by hand, and connect a pin of the part
    /// drawn at a place on the page to a signal. The same steps as the Original view's.
    /// </summary>
    public sealed partial class SheetTools
    {
        // the last analysis of each source page, with the file the page was then, so an analysis
        // is never used for another page after the sources were changed (remove_source renumbers)
        private readonly Dictionary<int, (PageAnalysis Analysis, int? Dpi, string File)> _analyses = new();
        private PageAnalyser? _analyser;

        // the pin-number network of the models folder, loaded at the first wire reading; null
        // when the folder has none (the numbers are then read digit by digit)
        private PinNumberNet? _pinNet;

        /// <summary>
        /// The dpi a PDF source page is rendered at for reading (the boxes then carry it).
        /// </summary>
        public const int ReadDpi = 300;

        /// <summary>
        /// Runs the page analyser on a source page.
        /// </summary>
        /// <param name="source">
        /// The source page (number in list_sources).
        /// </param>
        /// <param name="board">
        /// Board grid: empty for the sheet's bus, else nord-10, nd-100 or nd-500.
        /// </param>
        /// <param name="style">
        /// Drawing style: empty to let the page decide, else hand or cad.
        /// </param>
        /// <param name="again">
        /// True to run the analyser even when a kept analysis fits.
        /// </param>
        /// <returns>
        /// One line per find.
        /// </returns>
        [McpServerTool(Name = "analyse_page"), Description("Run the page analyser (offline symbol finder, models/README.md) on an original page: finds chips and gates with the position code and chip type read for each, passive parts, circled backplane pins (circle), net-label diamonds (offpage) and wire dots. Every find is a guess (inferred); 'sure' = the detector at least 0.6 and a code read at the symbol. Boxes are in the page's pixels (a PDF page: rendered at 300 dpi). A find that already has a symbol box says which part. The result is kept in the sheet's files (analysis/HASH.json, written on the next save_sheet) with the page picture's hash, the model files' hashes and the analyser version; the next call on the same page uses the kept one when all of these still fit (the report says so), else runs again. again=true always runs. Then accept_find, set_symbol_box and connect_pin_on_page. Allowed read-only (changes no part, pin or signal).")]
        public string AnalysePage([Description("The source page: its number in list_sources")] int source = 1,
            [Description("Board grid for position codes: empty = from the sheet's board type file (its numbers, generation and letters; else from the sheet's bus), or nord-10 (1-19, A-E) or nd-100 (1-29, A-H, J)")] string? board = null,
            [Description("Drawing style: empty = the page-style rule decides, or hand or cad")] string? style = null,
            [Description("true = run the analyser even when a kept analysis fits")] bool again = false)
        {
            SheetEditor e = Open();
            byte[] picture;
            int? dpi;
            try
            {
                picture = e.SourcePicture(source, ReadDpi, out dpi);
            }
            catch (SheetEditException ex)
            {
                throw new McpException("Refused: " + ex.Message, ex);
            }

            // the code range comes from the sheet's board type file; a board asked for by name,
            // or a sheet without a board type file, uses the analyser's own range for that grid
            CodeRange range = (string.IsNullOrEmpty(board) ? BoardTemplate.CodeRangeOf(e.Catalog?.Folder, e.Root) : null)
                ?? PageAnalyser.RangeOf(GridOf(e.Root, board));
            PageStyle? st = string.IsNullOrEmpty(style) ? null
                : style == "hand" ? PageStyle.Hand
                : style == "cad" ? PageStyle.Cad
                : throw new McpException("style is hand, cad or empty.");
            HashSet<string> ids = new(StringComparer.Ordinal);
            if (e.Catalog != null)
                ids.UnionWith(e.Catalog.Types());
            SourcePage page = e.Root.Sources![source - 1];
            AnalysisKey key = StoredAnalysis.KeyFor(picture, dpi, range, st, ids, PageAnalyser.DefaultModelsDir, PageAnalyser.DefaultThreshold, true);
            string? why = null, made = null;
            PageAnalysis? a = again ? null : StoredAnalysis.Find(e.Files, key, out why, out made);
            string head = "";
            if (a != null)
            {
                head = "Kept analysis from " + made + " used (same picture, models and analyser; again=true runs it anew)." + "\n";
            }
            else
            {
                _analyser ??= new PageAnalyser(PageAnalyser.DefaultModelsDir);
                a = _analyser.Analyse(GreyImage.FromEncoded(picture), range, ids, st, e.Catalog);
                StoredAnalysis.Keep(e.Files, key, a, page.File, page.PdfPage, DateTimeOffset.Now);
                e.MarkAnalysisKept();
                if (why != null)
                    head = "The kept analysis was not used: " + why + ". Ran it again and kept the new one." + "\n";
            }
            _analyses[source] = (a, dpi, page.File);
            return head + Report(e.Root, source, a);
        }

        /// <summary>
        /// Puts the page reader's position code and chip type on each chip and gate box of a page
        /// that nobody has checked or read yet.
        /// </summary>
        /// <remarks>
        /// Each box takes the find of the analysis that covers most of it (at least half of the smaller
        /// of the two, the same kind first). The reading is marked as the page reader's, with its
        /// version, and asks a person to check it. A box a person decided, or whose code and type a
        /// person gave, is left as it is. A type not in the card's chip catalogue is left out.
        /// </remarks>
        /// <param name="source">
        /// The source page, its number in list_sources.
        /// </param>
        /// <returns>
        /// How many boxes got a reading, and how many were left.
        /// </returns>
        [McpServerTool(Name = "read_chip_boxes"), Description("Put the page reader's position code and chip type (analyse_page, the kept analysis when it fits) on each chip and gate review box of a page that is not checked and not read by a person: each box takes the find covering most of it. Marked as read by the page reader and asking a person to check it; a box a person decided or read is left as it is; a type not in the chip catalogue is left out. One undo step; written on the next save_sheet. Allowed read-only.")]
        public string ReadChipBoxes([Description("The source page: its number in list_sources")] int source = 1)
        {
            AnalysePage(source);
            SheetEditor e = Open();
            PageAnalysis a = _analyses[source].Analysis;
            List<ReviewBox> boxes = e.Root.ReviewBoxes ?? new List<ReviewBox>();
            List<ChipReading> readings = new();
            List<int> at = new();
            int left = 0;
            for (int i = 0; i < boxes.Count; i++)
            {
                ReviewBox b = boxes[i];
                if (b.Source != source || (b.Kind != ReviewBoxes.KindChip && b.Kind != ReviewBoxes.KindGate))
                    continue;
                if (b.State != ReviewState.NotChecked || (b.ReadBy != null && (b.ReadBy.StartsWith(ReviewBoxes.ByPerson, StringComparison.Ordinal) || b.ReadBy.StartsWith(ReviewBoxes.ByAiSession, StringComparison.Ordinal))))
                {
                    left++;
                    continue;
                }
                PageFind? best = null;
                double bestScore = 0;
                for (int k = 0; k < a.Finds.Count; k++)
                {
                    PageFind f = a.Finds[k];
                    if (f.Kind != ReviewBoxes.KindChip && f.Kind != ReviewBoxes.KindGate)
                        continue;
                    double w = Math.Min(f.X + f.Width, b.X + b.Width) - Math.Max(f.X, b.X);
                    double h = Math.Min(f.Y + f.Height, b.Y + b.Height) - Math.Max(f.Y, b.Y);
                    if (w <= 0 || h <= 0)
                        continue;
                    double share = w * h / Math.Min((double)f.Width * f.Height, b.Width * b.Height);
                    // the same kind wins over a bigger overlap of the other kind
                    double score = share + (f.Kind == b.Kind ? 1 : 0);
                    if (share >= 0.5 && score > bestScore)
                    {
                        bestScore = score;
                        best = f;
                    }
                }
                string type = best?.TypeId != null && e.Catalog?.Get(best.TypeId) != null ? best.TypeId : "";
                string code = best?.Code ?? "";
                if (code.Length == 0 && type.Length == 0)
                {
                    left++;
                    continue;
                }
                readings.Add(new ChipReading { X = b.X, Y = b.Y, Width = b.Width, Height = b.Height, Code = code, Type = type, Ask = "read by the page reader: check code and type" });
                at.Add(i + 1);
            }
            string by = "page reader version " + StoredAnalysis.AnalyserVersion.ToString(CultureInfo.InvariantCulture) + ", " + DateTimeOffset.Now.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
            int n;
            try
            {
                n = readings.Count == 0 ? 0 : e.SetChipReadingsAt(at, readings, by);
            }
            catch (SheetEditException ex)
            {
                throw new McpException("Refused: " + ex.Message, ex);
            }
            return string.Create(CultureInfo.InvariantCulture, $"Source page {source}: {n} chip and gate boxes got the page reader's code and type ({by}); {left} left as they are (checked, read by a person, or nothing read).");
        }

        /// <summary>
        /// Accepts a find of the last analysis of a page.
        /// </summary>
        /// <param name="id">
        /// The find's number.
        /// </param>
        /// <param name="code">
        /// The position code to use, empty for the one read.
        /// </param>
        /// <param name="type">
        /// The chip type, empty for the one read.
        /// </param>
        /// <param name="linkTo">
        /// An existing part to link to instead, or empty.
        /// </param>
        /// <param name="source">
        /// The source page analysed.
        /// </param>
        /// <param name="text">
        /// The connector pin a circle names, or a label's text, or empty.
        /// </param>
        /// <param name="net">
        /// The signal a diamond names, or empty.
        /// </param>
        /// <returns>
        /// What was done.
        /// </returns>
        [McpServerTool(Name = "accept_find"), Description("Accept a find of the last analyse_page of a source page (edit mode; undoable, one step). The find's box is stored as a symbol box drawn by the tool. A chip or gate is tied to a part: link_to an existing part; else the part at the code (read, or as given) when there is one - a second gate of a package goes on its next gate; else a new part of the chip type (read, or as given; it must be in the catalogue) is made there with confidence inferred, on the page read from this source. A circle, diamond or dot is stored without a part: give text for the connector pin a circle names (P.32) and net for the signal a diamond (offpage) names (it must be on the card). A card without pages is converted to format version 3 first.")]
        public string AcceptFind([Description("The find's number from analyse_page")] int id,
            [Description("Position code to use (13D); empty = the code read")] string? code = null,
            [Description("Chip type for a new part (74157); empty = the type read")] string? type = null,
            [Description("An existing part to link the box to instead; empty for none")] string? linkTo = null,
            [Description("The source page that was analysed")] int source = 1,
            [Description("A circle: the connector pin it names (P.32); a label: its text; empty for none")] string? text = null,
            [Description("A diamond (offpage): the signal it names; empty for none")] string? net = null)
            => Run(e =>
            {
                PageFind f = FindOf(e, source, id);
                SymbolBox box = BoxOf(source, f);
                box.Text = string.IsNullOrWhiteSpace(text) ? null : text.Trim();
                box.Net = string.IsNullOrWhiteSpace(net) ? null : net.Trim();
                string? part = e.AcceptFind(box,
                    string.IsNullOrWhiteSpace(code) ? f.Code : code,
                    string.IsNullOrWhiteSpace(type) ? f.TypeId : type,
                    string.IsNullOrWhiteSpace(linkTo) ? null : linkTo);
                if (part == null)
                    return string.Create(CultureInfo.InvariantCulture, $"Stored find {id} ({f.Kind}) as a symbol box without a part{(box.Text != null ? ", text " + box.Text : "")}{(box.Net != null ? ", signal " + box.Net : "")}.");
                SymbolBox stored = e.Root.SymbolBoxes![^1];
                return string.Create(CultureInfo.InvariantCulture,
                    $"Find {id} ({f.Kind}) is now the box of {part}{(stored.Gate != null ? " gate " + stored.Gate.Value.ToString(CultureInfo.InvariantCulture) : "")} ({e.FindPart(part)!.Type}).");
            });

        /// <summary>
        /// Sets a symbol box by hand.
        /// </summary>
        /// <param name="source">
        /// The source page.
        /// </param>
        /// <param name="x">
        /// Left, page pixels.
        /// </param>
        /// <param name="y">
        /// Top, page pixels.
        /// </param>
        /// <param name="width">
        /// Width.
        /// </param>
        /// <param name="height">
        /// Height.
        /// </param>
        /// <param name="kind">
        /// What it holds.
        /// </param>
        /// <param name="reference">
        /// The part, or empty.
        /// </param>
        /// <param name="gate">
        /// The gate of the part, 0 for none.
        /// </param>
        /// <param name="text">
        /// Label text or circled pin, or empty.
        /// </param>
        /// <param name="index">
        /// 0 to add, else the box to replace (1 first).
        /// </param>
        /// <param name="net">
        /// The signal a diamond names, or empty.
        /// </param>
        /// <returns>
        /// What was done.
        /// </returns>
        [McpServerTool(Name = "set_symbol_box"), Description("Set a symbol box drawn by hand on an original page (edit mode; undoable): where a part, a gate of a part, a passive part, a circled pin (text = the connector pin, P.32), a net-label diamond (kind offpage, net = the signal it names) or a label is drawn, in the page's pixels (a PDF page: at 300 dpi). index 0 adds a box, n replaces box n. A card without pages is converted to format version 3 first.")]
        public string SetSymbolBox([Description("The source page: its number in list_sources")] int source,
            [Description("Left edge, page pixels")] double x, [Description("Top edge, page pixels")] double y,
            [Description("Width, page pixels")] double width, [Description("Height, page pixels")] double height,
            [Description("chip, gate, resistor, capacitor, switch, strap, ground, supply, circle, offpage, dot or label")] string kind,
            [Description("The part it is (13D), empty for none")] string? reference = null,
            [Description("Which gate of the part, 1 = first; 0 for none")] int gate = 0,
            [Description("A label's text, or the pin a circle names (P.81)")] string? text = null,
            [Description("0 to add a box; n to replace box n")] int index = 0,
            [Description("A diamond (offpage): the signal it names; empty for none")] string? net = null)
            => Run(e =>
            {
                int? dpi = null;
                if (e.Root.Sources != null && source >= 1 && source <= e.Root.Sources.Count && SheetAttachments.IsPdf(e.Root.Sources[source - 1].File))
                    dpi = ReadDpi;
                int at = e.SetSymbolBox(new SymbolBox
                {
                    Source = source, X = x, Y = y, Width = width, Height = height, Dpi = dpi, Kind = kind,
                    Ref = string.IsNullOrWhiteSpace(reference) ? null : reference.Trim(),
                    Gate = gate > 0 ? gate : null,
                    Text = string.IsNullOrWhiteSpace(text) ? null : text.Trim(),
                    Net = string.IsNullOrWhiteSpace(net) ? null : net.Trim(),
                    By = "hand",
                }, index - 1);
                return string.Create(CultureInfo.InvariantCulture, $"Symbol box {at + 1} set.");
            });

        /// <summary>
        /// Connects a pin of the part drawn at a place on a page to a signal.
        /// </summary>
        /// <param name="source">
        /// The source page.
        /// </param>
        /// <param name="x">
        /// Wire end x, page pixels.
        /// </param>
        /// <param name="y">
        /// Wire end y, page pixels.
        /// </param>
        /// <param name="pin">
        /// The pin number.
        /// </param>
        /// <param name="to">
        /// A pin or a signal name.
        /// </param>
        /// <returns>
        /// What was done, with the part's pinout.
        /// </returns>
        [McpServerTool(Name = "connect_pin_on_page"), Description("Connect a wire end on an original page to a pin (edit mode; undoable): the part is the one whose symbol box holds the point (x, y in the page's pixels) or is within 40 px of it; pin is its pin number (the reply lists the part's pinout from the catalogue, pin number = name); to is another pin (13D.5), making or joining that pin's signal, or a signal's name. Symbol boxes come from accept_find or set_symbol_box.")]
        public string ConnectPinOnPage([Description("The source page: its number in list_sources")] int source,
            [Description("Wire end x, page pixels")] double x, [Description("Wire end y, page pixels")] double y,
            [Description("The pin number on the part")] int pin,
            [Description("Another pin (13D.5) or a signal name")] string to)
            => Run(e =>
            {
                (string p, string net) = e.ConnectPinOnPage(source, x, y, pin, to);
                string part = p.Substring(0, p.LastIndexOf('.'));
                return "Pin " + p + " is on signal " + net + ". Pinout of " + part + ": " + Pinout(e, part);
            });

        private static string Pinout(SheetEditor e, string part)
        {
            List<ChipPin> pins = new(e.PinoutOf(part));
            pins.Sort((a, b) => a.Number.CompareTo(b.Number));
            if (pins.Count == 0)
                return "(no pin table in the catalogue)";
            StringBuilder sb = new();
            for (int i = 0; i < pins.Count; i++)
            {
                if (i > 0)
                    sb.Append(", ");
                sb.Append(pins[i].Number.ToString(CultureInfo.InvariantCulture)).Append('=').Append(pins[i].Inverted ? "/" : "").Append(pins[i].Name);
            }
            return sb.ToString();
        }

        private PageFind FindOf(SheetEditor e, int source, int id)
        {
            if (!_analyses.TryGetValue(source, out (PageAnalysis Analysis, int? Dpi, string File) a))
                throw new SheetEditException($"Source page {source} has not been analysed; run analyse_page first.");
            List<SourcePage>? sources = e.Root.Sources;
            if (sources == null || source < 1 || source > sources.Count || sources[source - 1].File != a.File)
                throw new SheetEditException($"Source page {source} is not the page that was analysed ({a.File}); run analyse_page again.");
            List<PageFind> finds = a.Analysis.Finds;
            for (int i = 0; i < finds.Count; i++)
            {
                if (finds[i].Id == id)
                    return finds[i];
            }
            throw new SheetEditException($"The analysis of source page {source} has no find {id}.");
        }

        private SymbolBox BoxOf(int source, PageFind f) => new()
        {
            Source = source, X = f.X, Y = f.Y, Width = f.Width, Height = f.Height, Dpi = _analyses[source].Dpi,
            Kind = f.Kind, GateKind = f.GateKind, Score = f.Score, By = "tool",
        };

        private static BoardGrid GridOf(Netlist n, string? board)
        {
            if (board == "nd-100")
                return BoardGrid.Nd100;
            if (board == "nord-10")
                return BoardGrid.Nord10;
            if (board == "nd-500")
                return BoardGrid.Nd500;
            if (!string.IsNullOrEmpty(board))
                throw new McpException("board is nord-10, nd-100, nd-500 or empty.");
            return PageAnalyser.GridOf(n.Sheet.Bus);
        }

        private static string Report(Netlist n, int source, PageAnalysis a)
        {
            StringBuilder sb = new();
            int chips = 0, gates = 0, coded = 0;
            for (int i = 0; i < a.Finds.Count; i++)
            {
                string k = a.Finds[i].Kind;
                chips += k == "chip" ? 1 : 0;
                gates += k == "gate" ? 1 : 0;
                coded += (k == "chip" || k == "gate") && a.Finds[i].Code != null ? 1 : 0;
            }
            sb.Append(CultureInfo.InvariantCulture,
                $"Source page {source}: {a.Finds.Count} finds ({chips} chips, {gates} gates, {coded} with a code), style {(a.Style == PageStyle.Cad ? "cad" : "hand")} ({a.Detector}), turned {a.TurnCw} degrees, scale {a.Scale:0.###}, {a.Milliseconds} ms. All inferred.\n");
            for (int i = 0; i < a.Finds.Count; i++)
            {
                PageFind f = a.Finds[i];
                sb.Append(CultureInfo.InvariantCulture, $"{f.Id}: {f.Kind}");
                if (f.GateKind != null)
                    sb.Append(' ').Append(f.GateKind);
                sb.Append(CultureInfo.InvariantCulture, $" at {f.X},{f.Y} {f.Width}x{f.Height} score {f.Score:0.00}");
                if (f.Code != null)
                    sb.Append(" code ").Append(f.Code).Append(f.CodeFromColumn ? " (from the column)" : "");
                if (f.TypeId != null)
                    sb.Append(" type ").Append(f.TypeId).Append(" (read \"").Append(f.TypeText).Append("\")");
                sb.Append(f.IsSure ? " sure" : " unsure");
                string? boxed = BoxedAs(n, source, f);
                if (boxed != null)
                    sb.Append(" - boxed as ").Append(boxed);
                sb.Append('\n');
            }
            return sb.ToString();
        }

        // the part of a symbol box on the page that covers the find (overlap over half the smaller)
        internal static string? BoxedAs(Netlist n, int source, PageFind f)
        {
            if (n.SymbolBoxes == null)
                return null;
            for (int i = 0; i < n.SymbolBoxes.Count; i++)
            {
                SymbolBox b = n.SymbolBoxes[i];
                if (b.Source != source)
                    continue;
                double ix = Math.Min(b.X + b.Width, f.X + f.Width) - Math.Max(b.X, f.X);
                double iy = Math.Min(b.Y + b.Height, f.Y + f.Height) - Math.Max(b.Y, f.Y);
                if (ix > 0 && iy > 0 && ix * iy > 0.5 * Math.Min(b.Width * b.Height, (double)f.Width * f.Height))
                    return b.Ref ?? b.Kind;
            }
            return null;
        }
    }
}
