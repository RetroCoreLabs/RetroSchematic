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
    /// The MCP tools for the chip-box review (docs/CARD-LIBRARY.md, "Checking the chip boxes"):
    /// list the boxes the chip finder marked on the original pages, set what a person said about
    /// one, and pre-mark the pages that have none. The same steps as the window's review panel.
    /// </summary>
    public sealed partial class SheetTools
    {
        /// <summary>
        /// Lists the review boxes of the open card.
        /// </summary>
        /// <param name="source">
        /// Only this source page, 0 for all.
        /// </param>
        /// <param name="state">
        /// Only this state, empty for all.
        /// </param>
        /// <param name="kind">
        /// Only this kind (chip or gate), empty for all.
        /// </param>
        /// <returns>
        /// One line per box, after a count.
        /// </returns>
        [McpServerTool(Name = "list_review_boxes"), Description("List the boxes the chip finder marked on the open card's original pages: kind chip (a whole chip) or gate (one gate symbol, with the gate it is: nand, not ...), with what a person said about each: not-checked, accepted, rejected or fixed, and a comment. Each line: the box number (for set_review_box), source page, box in page pixels, kind, the code and chip type the finder read, its score, state and comment; a fixed box also gives the finder's own box. Read-only.")]
        public string ListReviewBoxes([Description("Only this source page (its number in list_sources); 0 = all")] int source = 0,
            [Description("Only this state: not-checked, accepted, rejected or fixed; empty = all")] string? state = null,
            [Description("Only this kind: chip, gate, pin or code; empty = chip and gate")] string? kind = null)
        {
            SheetEditor e = Open();
            ReviewState want = ReviewState.NotChecked;
            bool byState = !string.IsNullOrWhiteSpace(state);
            if (byState && !ReviewBoxes.TryParse(state, out want))
                throw new McpException("state is not-checked, accepted, rejected, fixed, added or empty.");
            string? k = string.IsNullOrWhiteSpace(kind) ? null : kind.Trim().ToLowerInvariant();
            if (k != null && k != ReviewBoxes.KindChip && k != ReviewBoxes.KindGate && !ReviewBoxes.IsText(k))
                throw new McpException("kind is chip, gate, pin, code or empty.");
            return ReviewText(e.Root, source, byState, want, k);
        }

        /// <summary>
        /// Sets what a person said about a review box.
        /// </summary>
        /// <param name="index">
        /// The box number.
        /// </param>
        /// <param name="state">
        /// The new state.
        /// </param>
        /// <param name="comment">
        /// The comment.
        /// </param>
        /// <param name="x">
        /// For a fix: the new left edge.
        /// </param>
        /// <param name="y">
        /// For a fix: the new top edge.
        /// </param>
        /// <param name="width">
        /// For a fix: the new width.
        /// </param>
        /// <param name="height">
        /// For a fix: the new height.
        /// </param>
        /// <param name="text">
        /// For a pin or code box: the text read.
        /// </param>
        /// <param name="code">
        /// A chip or gate box: the position code read; empty keeps it, '-' removes it.
        /// </param>
        /// <param name="type">
        /// A chip or gate box: the catalogue chip type read; empty keeps it, '-' removes it.
        /// </param>
        /// <param name="checkedBy">
        /// Who checks: stored on the box with the day unless it is a person.
        /// </param>
        /// <returns>
        /// What was done.
        /// </returns>
        [McpServerTool(Name = "set_review_box"), Description("Set what a person said about one chip box of the review (list_review_boxes): accepted (the box holds one chip, edge to edge), rejected (no chip there, or not one chip), fixed (there is a chip but the box is wrong: give the right box in page pixels; the finder's own box is kept) or not-checked, and a comment (empty keeps the one there, a single '-' removes it); on a pin or code box its text, on a chip or gate box the position code and chip type read at it (the type must be in the chip catalogue). Allowed read-only: it changes no part, pin or signal. One undo step; written on the next save_sheet. When the running window has the same card open, the verdict is made in the window instead (save it with save_sheet).")]
        public string SetReviewBox([Description("The box number from list_review_boxes")] int index,
            [Description("accepted, rejected, fixed or not-checked")] string state,
            [Description("A comment on what is wrong; empty = keep, '-' = remove")] string? comment = null,
            [Description("fixed only: left edge, page pixels")] double x = 0,
            [Description("fixed only: top edge, page pixels")] double y = 0,
            [Description("fixed only: width, page pixels")] double width = 0,
            [Description("fixed only: height, page pixels")] double height = 0,
            [Description("pin or code box: the text read (13, 5E); empty = keep")] string? text = null,
            [Description("chip or gate box: the position code written at it (13D); empty = keep, '-' = remove")] string? code = null,
            [Description("chip or gate box: the chip type written at it, as the catalogue names it (74LS165); empty = keep, '-' = remove")] string? type = null,
            [Description("Who makes this check. Default 'an AI session': the box is marked with it and the day, so the check can be told from a person's, left out of a training round, or looked over later. 'a person' only when a person made the check and this call just passes it on: no mark")] string checkedBy = ReviewBoxes.ByAiSession)
        {
            // the window owns a card it has open: the verdict goes into the window's memory, so
            // the two never hold different verdicts for the same file
            string? win = _path == null || Window == null ? null : WindowWithFile(_path).GetAwaiter().GetResult();
            if (win != null)
            {
                if (!ReviewBoxes.TryParse(state, out ReviewState ws))
                    throw new McpException("state is accepted, rejected, fixed or not-checked.");
                string arg = string.Create(CultureInfo.InvariantCulture, $"box={index}\nstate={ReviewBoxes.Word(ws)}\ncomment={(comment ?? "").Replace('\n', ' ')}\ntext={(text ?? "").Replace('\n', ' ')}\ncode={(code ?? "").Replace('\n', ' ')}\ntype={(type ?? "").Replace('\n', ' ')}\nx={x}\ny={y}\nwidth={width}\nheight={height}\nby={(checkedBy ?? "").Replace('\n', ' ')}");
                return "The " + win + " has this card open, so the verdict was made there: " + AskOk(win, WindowTopics.ReviewSet, arg).GetAwaiter().GetResult();
            }
            return Run(e =>
            {
                if (!ReviewBoxes.TryParse(state, out ReviewState st))
                    throw new McpException("state is accepted, rejected, fixed or not-checked.");
                ReviewRect? box = st == ReviewState.Fixed ? new ReviewRect { X = x, Y = y, Width = width, Height = height } : null;
                string? c = string.IsNullOrEmpty(comment) ? null : comment.Trim() == "-" ? "" : comment;
                return e.SetReviewBox(index, st, c, box, string.IsNullOrWhiteSpace(text) ? null : text, KeepOrRemove(code), KeepOrRemove(type), checkedBy) + " " + ReviewBoxes.Summary(e.Root) + ".";
            });
        }

        /// <summary>
        /// Adds a box where the finder missed a chip or a gate.
        /// </summary>
        /// <param name="source">
        /// The source page.
        /// </param>
        /// <param name="kind">
        /// chip, gate, pin or code.
        /// </param>
        /// <param name="x">
        /// The left edge.
        /// </param>
        /// <param name="y">
        /// The top edge.
        /// </param>
        /// <param name="width">
        /// The width.
        /// </param>
        /// <param name="height">
        /// The height.
        /// </param>
        /// <param name="comment">
        /// The comment.
        /// </param>
        /// <param name="checkedBy">
        /// Who adds the box: stored on it with the day unless it is a person.
        /// </param>
        /// <returns>
        /// What was done.
        /// </returns>
        [McpServerTool(Name = "add_review_box"), Description("Add a review box where the chip finder missed a chip, a gate symbol, a pin number or a position code (state added): the page, the kind, and the box in page pixels, edge to edge. For a gate, write the symbol in the comment as 'kind: nor'. It is training data like an accepted box. set_review_box with not-checked takes it away again, and later added boxes then move one number down. Allowed read-only: it changes no part, pin or signal. One undo step; written on the next save_sheet. When the running window has the same card open, it is added in the window.")]
        public string AddReviewBox([Description("The source page, its number in list_sources")] int source,
            [Description("chip, gate, pin or code; give a pin or code its text with set_review_box (accepted, text)")] string kind,
            [Description("Left edge, page pixels")] double x,
            [Description("Top edge, page pixels")] double y,
            [Description("Width")] double width,
            [Description("Height")] double height,
            [Description("A comment; for a gate 'kind: nor' names the symbol")] string? comment = null,
            [Description("Who adds the box. Default 'an AI session': the box is marked with it and the day. 'a person' only when a person drew it and this call just passes it on: no mark")] string checkedBy = ReviewBoxes.ByAiSession)
        {
            string k = (kind ?? "").Trim().ToLowerInvariant();
            string? win = _path == null || Window == null ? null : WindowWithFile(_path).GetAwaiter().GetResult();
            if (win != null)
            {
                string arg = string.Create(CultureInfo.InvariantCulture, $"source={source}\nkind={k}\ncomment={(comment ?? "").Replace('\n', ' ')}\nx={x}\ny={y}\nwidth={width}\nheight={height}\nby={(checkedBy ?? "").Replace('\n', ' ')}");
                return "The " + win + " has this card open, so the box was added there: " + AskOk(win, WindowTopics.ReviewAdd, arg).GetAwaiter().GetResult();
            }
            return Run(e =>
            {
                int index = e.AddDrawnReviewBox(source, k, comment, new ReviewRect { X = x, Y = y, Width = width, Height = height }, checkedBy);
                return string.Create(CultureInfo.InvariantCulture, $"Review box {index} is added. ") + ReviewBoxes.Summary(e.Root) + ".";
            });
        }

        /// <summary>
        /// Adds the pin numbers and position codes two readers read on a page.
        /// </summary>
        /// <param name="source">
        /// The source page.
        /// </param>
        /// <param name="path">
        /// The file tools/recognition/scripts/textreview.py wrote.
        /// </param>
        /// <returns>
        /// What was done.
        /// </returns>
        [McpServerTool(Name = "import_read_texts"), Description("Add the pin numbers and position codes of one page as review boxes (kind pin and code), and store the position code and chip type read at each chip and gate box (the file's chips list; each type must be in the chip catalogue), from a texts file (docs/FORMAT.md; textreview.py writes the pins and codes). A box the readers settled is stored as not checked with its text; one they did not settle is stored with why a person is asked. Texts that are no pin number or code, and second boxes round the same text, are left out. Refused when the page already has pin or code boxes. Run it with the card closed in the window, then save_sheet.")]
        public string ImportReadTexts([Description("The source page, its number in list_sources")] int source,
            [Description("The file textreview.py wrote, full path")] string path)
        {
            if (_path != null && Window != null && WindowWithFile(_path).GetAwaiter().GetResult() != null)
                throw new McpException("The window has this card open; close it there first.");
            List<ReviewBox> boxes;
            List<ChipReading> readings;
            try
            {
                boxes = ReadTexts.Load(path, source, DateTimeOffset.Now);
                readings = ReadTexts.LoadChips(path);
            }
            catch (Exception ex) when (ex is System.IO.IOException or UnauthorizedAccessException or System.Text.Json.JsonException or ArgumentException)
            {
                throw new McpException(ex.Message);
            }
            return Run(e =>
            {
                if (boxes.Count > 0)
                    e.AddReviewBoxes(source, boxes);
                int chips = 0;
                if (readings.Count > 0)
                {
                    try
                    {
                        chips = e.SetChipReadings(source, readings, "two readers, " + DateTimeOffset.Now.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture));
                    }
                    catch (SheetEditException)
                    {
                        // nothing of the file is stored: the pin and code boxes just added go again
                        if (boxes.Count > 0)
                            e.Undo();
                        throw;
                    }
                }
                return ReviewBoxes.Summary(e.Root, ReviewBoxes.KindPin) + "; " + ReviewBoxes.Summary(e.Root, ReviewBoxes.KindCode) + "; " + chips.ToString(CultureInfo.InvariantCulture) + " chip and gate boxes got a code and type read.";
            });
        }

        /// <summary>
        /// Makes a part for every chip position of the open card whose checked boxes agree on one
        /// chip type, and ties the boxes to it. No wire is made.
        /// </summary>
        /// <returns>
        /// What was placed, and each position left without a part with the reason.
        /// </returns>
        [McpServerTool(Name = "place_checked_chips"), Description("Make a part for every chip position of the open card whose checked chip and gate boxes on the original pages (accepted, fixed or added, with a position code) agree on one chip type the catalogue has, and tie those boxes to the part (edit mode; undoable, one step). No wire is made: the pins stay unconnected. A position is left alone and listed with the reason when no box of it has a type, its boxes name two types, the catalogue has no such chip, the code is not a board position, or the card already has another type there. Safe to run again: it places only what is new. Also `retroschematic place-checked <sheet>`. Then save_sheet.")]
        public string PlaceCheckedChips()
            => Run(e =>
            {
                PlaceCheckedResult r = e.PlaceCheckedChips();
                StringBuilder sb = new(r.Summary());
                for (int i = 0; i < r.Retyped.Count; i++)
                    sb.Append("\nRetyped ").Append(r.Retyped[i]);
                for (int i = 0; i < r.Skipped.Count; i++)
                    sb.Append("\nLeft ").Append(r.Skipped[i]);
                return sb.ToString();
            });

        /// <summary>
        /// Reads the wires of one original page of the open card and the chip pin at each wire end.
        /// Changes nothing in the card.
        /// </summary>
        /// <param name="source">
        /// The original page, 1 = first.
        /// </param>
        /// <returns>
        /// What was found, and the pins each wire joins.
        /// </returns>
        [McpServerTool(Name = "read_wires"), Description("Find the wires on an original page of the open card (straight lines outside the chip and gate boxes, joined at corners, T joints and dotted crossings) and settle the chip pin at each wire end from the number written beside it, matched against the pins the chip has. Needs the chips placed with their boxes (place_checked_chips). Returns the counts and the pins each wire joins; changes nothing in the card. A first version: on the one scanned page whose connections are known 17 of 22 pin pairs were right, so check what it reports before using it. Also `retroschematic read-wires <sheet> [source]`.")]
        public string ReadWires([Description("The source page: its number in list_sources")] int source = 1)
        {
            SheetEditor e = Open();
            if (e.Catalog == null)
                throw new McpException("Refused: no chip catalogue is open.");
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
            if (dpi != null)
                throw new McpException("Refused: source " + source + " is a PDF page (the boxes hold picture pixels only).");
            List<WirePart> parts = WireReader.PartsOf(e.Root, source, e.Catalog);
            _analyser ??= new PageAnalyser(PageAnalyser.DefaultModelsDir);
            _pinNet ??= PinNumberNet.InModels(PageAnalyser.DefaultModelsDir);
            WireReading r = WireReader.Read(GreyImage.FromEncoded(picture), parts, _analyser, pinNet: _pinNet);
            StringBuilder sb = new();
            sb.Append("Source ").Append(source).Append(": ").Append(parts.Count).Append(" chip and gate boxes, ").Append(r.Summary()).Append('.');
            for (int i = 0; i < r.Joined.Count; i++)
                sb.Append('\n').Append(string.Join(" - ", r.Joined[i]));
            return sb.ToString();
        }

        /// <summary>
        /// Pre-marks the chip and gate boxes of every original page of the open card, for each
        /// kind the page has none of yet.
        /// </summary>
        /// <returns>
        /// The count per page.
        /// </returns>
        [McpServerTool(Name = "premark_review_boxes"), Description("Run the chip finder (the page analyser, models/README.md) on every original page of the open card and store each chip and each gate symbol it finds as a review box, not checked, for each kind (chip, gate) the page has no boxes of yet. Boxes already on a page are left as they are, so no verdict is ever replaced. Nothing is learned. Written on the next save_sheet.")]
        public string PremarkReviewBoxes()
            => Run(e =>
            {
                HashSet<string> ids = new(StringComparer.Ordinal);
                if (e.Catalog != null)
                    ids.UnionWith(e.Catalog.Types());
                CodeRange range = BoardTemplate.CodeRangeOf(e.Catalog?.Folder, e.Root) ?? PageAnalyser.RangeOf(GridOf(e.Root, null));
                int sources = e.Root.Sources?.Count ?? 0;
                StringBuilder sb = new();
                for (int s = 1; s <= sources; s++)
                {
                    List<string> kinds = e.MissingReviewKinds(s);
                    if (kinds.Count == 0)
                    {
                        sb.Append("Source ").Append(s).Append(": has chip and gate review boxes; kept.\n");
                        continue;
                    }
                    byte[] picture = e.SourcePicture(s, ReadDpi, out int? dpi);
                    if (dpi != null)
                    {
                        sb.Append("Source ").Append(s).Append(": a PDF page; left out (review boxes hold picture pixels only).\n");
                        continue;
                    }
                    _analyser ??= new PageAnalyser(PageAnalyser.DefaultModelsDir);
                    List<ReviewBox> boxes = BoxPremark.Run(_analyser, picture, range, ids, s, DateTimeOffset.Now, kinds);
                    if (boxes.Count > 0)
                        e.AddReviewBoxes(s, boxes);
                    sb.Append("Source ").Append(s).Append(": ").Append(boxes.Count).Append(' ').Append(string.Join("/", kinds)).Append(" box(es).\n");
                }
                return sb.Append(ReviewBoxes.Summary(e.Root)).Append('.').ToString();
            });

        /// <summary>
        /// Adds a chip box, not checked, for every chip drawn side by side with a chip box already on a page.
        /// </summary>
        /// <returns>
        /// Per page how many were added, then the box summary.
        /// </returns>
        [McpServerTool(Name = "find_side_by_side"), Description("On every original page of the open card, find the chips drawn side by side with a chip box already there (ND draws a row of memory chips as one long body with a full-height line between each chip, and the chip finder boxes only the first) and add a chip box, not checked, for each one that has no box yet. Offline code, no model. No box already there is changed. One undo step; written on the next save_sheet.")]
        public string FindSideBySide()
            => Run(e =>
            {
                int sources = e.Root.Sources?.Count ?? 0;
                StringBuilder sb = new();
                List<ReviewBox> all = new();
                for (int s = 1; s <= sources; s++)
                {
                    byte[] picture = e.SourcePicture(s, ReadDpi, out int? dpi);
                    if (dpi != null)
                    {
                        sb.Append("Source ").Append(s).Append(": a PDF page; left out (review boxes hold picture pixels only).\n");
                        continue;
                    }
                    List<ReviewBox> found = SideBySide.Boxes(e.Root, s, GreyImage.FromEncoded(picture), DateTimeOffset.Now);
                    all.AddRange(found);
                    sb.Append("Source ").Append(s).Append(": ").Append(found.Count).Append(" chip box(es) side by side.\n");
                }
                e.AddFoundReviewBoxes(all);
                return sb.Append(ReviewBoxes.Summary(e.Root)).Append('.').ToString();
            });

        /// <summary>
        /// The review boxes of a card as text, one line per box.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <param name="source">
        /// Only this source page, 0 for all.
        /// </param>
        /// <param name="byState">
        /// True to list only <paramref name="state"/>.
        /// </param>
        /// <param name="state">
        /// The state to list.
        /// </param>
        /// <param name="kind">
        /// Only this kind, or null for all.
        /// </param>
        /// <returns>
        /// The text.
        /// </returns>
        internal static string ReviewText(Netlist n, int source, bool byState, ReviewState state, string? kind = null)
        {
            StringBuilder sb = new();
            sb.Append(ReviewBoxes.Summary(n, kind)).Append(".\n");
            for (int i = 0; n.ReviewBoxes != null && i < n.ReviewBoxes.Count; i++)
            {
                ReviewBox b = n.ReviewBoxes[i];
                if ((source > 0 && b.Source != source) || (byState && b.State != state) || (kind != null ? b.Kind != kind : ReviewBoxes.IsText(b.Kind)))
                    continue;
                sb.Append(string.Create(CultureInfo.InvariantCulture,
                    $"{i + 1}: source {b.Source}, box {b.X:0},{b.Y:0} {b.Width:0}x{b.Height:0}, {b.Kind}{(b.Gate != null ? " " + b.Gate : "")} {b.Code ?? "(no code read)"} {b.Type ?? "(no type)"}, score {b.Score:0.000}, {ReviewBoxes.Word(b.State)}"));
                if (b.Found != null)
                    sb.Append(string.Create(CultureInfo.InvariantCulture, $", finder's box {b.Found.X:0},{b.Found.Y:0} {b.Found.Width:0}x{b.Found.Height:0}"));
                if (b.Text != null)
                    sb.Append(", text: ").Append(b.Text);
                if (b.Ask != null)
                    sb.Append(", asked: ").Append(b.Ask);
                if (b.Comment != null)
                    sb.Append(", comment: ").Append(b.Comment);
                if (b.CheckedBy != null)
                    sb.Append(", checked by ").Append(b.CheckedBy);
                sb.Append('\n');
            }
            return sb.ToString();
        }
    }
}
