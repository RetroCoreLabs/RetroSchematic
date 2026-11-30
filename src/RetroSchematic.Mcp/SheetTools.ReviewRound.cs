//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Globalization;
using System.IO;
using System.Text;
using System.Threading.Tasks;
using ModelContextProtocol;
using ModelContextProtocol.Server;
using RetroSchematic.Model;

namespace RetroSchematic.Mcp
{
    /// <summary>
    /// The box review round (docs/manual-verify.md): drive the running window to the next card
    /// and its box review, see how far the review has come, and finish a card (save, export the
    /// checked boxes, train a new detector in the background, measure old and new on the fixed
    /// held-out pages). The window owns the card it has open: verdicts and saves for that card go
    /// through the window.
    /// </summary>
    public sealed partial class SheetTools
    {
        /// <summary>
        /// Gets or sets the repository's <c>src</c> folder the review uses; null finds it beside the
        /// chip catalogue. A test puts in a folder of its own.
        /// </summary>
        internal string? ReviewSrcFolder { get; set; }

        /// <summary>
        /// Gets or sets the training work folder; null for <see cref="ReviewTraining.DefaultWorkFolder"/>.
        /// </summary>
        internal string? ReviewWorkFolder { get; set; }

        /// <summary>
        /// Opens a card file in the running window.
        /// </summary>
        /// <param name="path">
        /// The card file.
        /// </param>
        /// <param name="window">
        /// The window's process number, or empty when only one runs.
        /// </param>
        /// <returns>
        /// The window's answer.
        /// </returns>
        [McpServerTool(Name = "window_open_card"), Description("Open a card file in the running RetroSchematic window (as File > Open). Refused while the window has unsaved changes: save them first with window_save.")]
        public Task<string> WindowOpenCard([Description("The card file (.rsc), full path")] string path,
            [Description("The window's process number from window_list; empty when only one window runs")] string? window = null)
            => AskControl(window, WindowTopics.Open, Path.GetFullPath(path));

        /// <summary>
        /// Shows the Original view in the running window.
        /// </summary>
        /// <param name="page">
        /// The source page, 0 for the one shown.
        /// </param>
        /// <param name="window">
        /// The window's process number, or empty when only one runs.
        /// </param>
        /// <returns>
        /// The window's answer.
        /// </returns>
        [McpServerTool(Name = "window_show_original"), Description("Show the Original view (the scanned page, F6) in the running window, at a source page (its number in list_sources) or the one shown.")]
        public Task<string> WindowShowOriginal([Description("Source page number; 0 = the page shown")] int page = 0,
            [Description("The window's process number from window_list; empty when only one window runs")] string? window = null)
            => AskControl(window, WindowTopics.Original, page > 0 ? page.ToString(CultureInfo.InvariantCulture) : "");

        /// <summary>
        /// Starts the box review in the running window.
        /// </summary>
        /// <param name="kind">
        /// chip, gate or all.
        /// </param>
        /// <param name="window">
        /// The window's process number, or empty when only one runs.
        /// </param>
        /// <returns>
        /// The review state.
        /// </returns>
        [McpServerTool(Name = "window_review_start"), Description("In the running window: show the Original view, turn on 'Check chip boxes', show only one kind of box (chip, gate or all) and pick the first box that is not checked, zoomed in. The person then checks the boxes in the window.")]
        public async Task<string> WindowReviewStart([Description("chip, gate or all")] string kind = "chip",
            [Description("The window's process number from window_list; empty when only one window runs")] string? window = null)
        {
            string pipe = PickWindow(window);
            await AskOk(pipe, WindowTopics.Review, "on").ConfigureAwait(false);
            await AskOk(pipe, WindowTopics.ReviewKind, kind ?? "all").ConfigureAwait(false);
            return await AskOk(pipe, WindowTopics.ReviewPick, "next").ConfigureAwait(false);
        }

        /// <summary>
        /// Picks a review box in the running window.
        /// </summary>
        /// <param name="box">
        /// The box number, or next.
        /// </param>
        /// <param name="window">
        /// The window's process number, or empty when only one runs.
        /// </param>
        /// <returns>
        /// The review state.
        /// </returns>
        [McpServerTool(Name = "window_review_pick"), Description("Pick a review box in the running window (shows its page zoomed to it): a box number from list_review_boxes, or next for the next box not checked in the window's list.")]
        public Task<string> WindowReviewPick([Description("Box number, or next")] string box = "next",
            [Description("The window's process number from window_list; empty when only one window runs")] string? window = null)
            => AskControl(window, WindowTopics.ReviewPick, box ?? "next");

        /// <summary>
        /// Sets the kind of box the window's review list shows.
        /// </summary>
        /// <param name="kind">
        /// chip, gate or all.
        /// </param>
        /// <param name="window">
        /// The window's process number, or empty when only one runs.
        /// </param>
        /// <returns>
        /// The review state.
        /// </returns>
        [McpServerTool(Name = "window_review_kind"), Description("Show only chip boxes, only gate boxes, or all, in the running window's review list.")]
        public Task<string> WindowReviewKind([Description("chip, gate or all")] string kind,
            [Description("The window's process number from window_list; empty when only one window runs")] string? window = null)
            => AskControl(window, WindowTopics.ReviewKind, kind);

        /// <summary>
        /// The review as the running window has it.
        /// </summary>
        /// <param name="window">
        /// The window's process number, or empty when only one runs.
        /// </param>
        /// <returns>
        /// One fact per line.
        /// </returns>
        [McpServerTool(Name = "window_review_state"), Description("The box review as the running window has it in memory: card file, unsaved changes yes/no, review on/off, kind shown, the box picked, and the counts (not checked, accepted, rejected, fixed) for all, chip and gate.")]
        public Task<string> WindowReviewState([Description("The window's process number from window_list; empty when only one window runs")] string? window = null)
            => AskControl(window, WindowTopics.ReviewState, "");

        /// <summary>
        /// Saves the running window's card file.
        /// </summary>
        /// <param name="window">
        /// The window's process number, or empty when only one runs.
        /// </param>
        /// <returns>
        /// The window's answer.
        /// </returns>
        [McpServerTool(Name = "window_save"), Description("Save the card file open in the running window (its own File > Save), with every verdict made there. Refused if another program saved the file since the window read it.")]
        public Task<string> WindowSave([Description("The window's process number from window_list; empty when only one window runs")] string? window = null)
            => AskControl(window, WindowTopics.Save, "");

        /// <summary>
        /// How far the box review has come.
        /// </summary>
        /// <param name="all">
        /// True to list every card.
        /// </param>
        /// <returns>
        /// The totals, the next card, and the cards started.
        /// </returns>
        [McpServerTool(Name = "review_progress"), Description("How far the chip and gate box review has come over the whole card library, read from the card files on disk: the totals per state for chip and gate boxes, the next card to check (cards in order of file name, which starts with the card number; finished cards skipped) with its full path, and one line per card started (all=true: every card). Says when a window holds unsaved verdicts.")]
        public async Task<string> ReviewProgressTool([Description("True to list every card, not only the ones started")] bool all = false)
        {
            List<string> problems = new();
            List<ReviewCardCount> cards = ReviewProgress.Scan(Training().LibraryFolder, problems);
            StringBuilder sb = new(ReviewProgress.Report(cards, all));
            for (int i = 0; i < problems.Count; i++)
                sb.Append("Not read: ").Append(problems[i]).Append('\n');
            sb.Append(await UnsavedNote().ConfigureAwait(false));
            return sb.ToString();
        }

        /// <summary>
        /// Opens the next card to check in the running window and starts its review.
        /// </summary>
        /// <param name="kind">
        /// chip, gate or all.
        /// </param>
        /// <param name="window">
        /// The window's process number, or empty when only one runs.
        /// </param>
        /// <returns>
        /// The card and the review state.
        /// </returns>
        [McpServerTool(Name = "review_open_next"), Description("The whole start of a card in one step: find the next card to check (as review_progress), open it in the running window, show the Original view with 'Check chip boxes' on, only the kind asked for (chip, gate or all), and pick the first box not checked. Refused while the window has unsaved changes.")]
        public async Task<string> ReviewOpenNext([Description("chip, gate or all")] string kind = "chip",
            [Description("The window's process number from window_list; empty when only one window runs")] string? window = null)
        {
            List<string> problems = new();
            List<ReviewCardCount> cards = ReviewProgress.Scan(Training().LibraryFolder, problems);
            ReviewCardCount? next = ReviewProgress.Next(cards);
            if (next == null)
                return "Every card is finished; there is nothing left to check.";
            string pipe = PickWindow(window);
            await AskOk(pipe, WindowTopics.Open, next.File).ConfigureAwait(false);
            string state = await WindowReviewStart(kind, window).ConfigureAwait(false);
            return "Next card: " + next.Line() + "\n" + state;
        }

        /// <summary>
        /// Finishes a card: saves it, exports the checked boxes, starts a training round and
        /// says which card is next.
        /// </summary>
        /// <param name="card">
        /// The card file, or empty for the card open in the window (else the one open here).
        /// </param>
        /// <param name="iterations">
        /// Training steps, 0 for no training.
        /// </param>
        /// <param name="window">
        /// The window's process number, or empty when only one runs.
        /// </param>
        /// <returns>
        /// What was done and the next card.
        /// </returns>
        [McpServerTool(Name = "review_finish"), Description("Finish a card after the person checked its boxes: 1) save it (through the window when the window has it open, else the sheet open here); 2) export every accepted and fixed box of ALL cards so far as training pages (rejected boxes are taught as 'nothing here' on pages whose boxes of that kind are all checked), the fixed held-out pages apart (tools/recognition/data/review-heldout.json, never trained on); 3) unless iterations is 0, start a training round in the background (Python, scripts/reviewround.py) that rebuilds the detector in use, trains it further, and measures the old and the new detector on the held-out pages - see review_training_status; the new detector is NOT put in use (review_use_model, only on the owner's word); 4) say the next card.")]
        public async Task<string> ReviewFinish([Description("The card file; empty = the card open in the window (else the sheet open here)")] string? card = null,
            [Description("Training steps (batches of 8 page crops); 0 = export only, no training")] int iterations = ReviewTraining.DefaultIterations,
            [Description("The window's process number from window_list; empty when only one window runs")] string? window = null)
        {
            StringBuilder sb = new();
            ReviewTraining t = Training();
            string? pipe = null;
            string? file = string.IsNullOrWhiteSpace(card) ? null : Path.GetFullPath(card);
            if (file == null && WindowClient.ListWindows().Count > 0)
            {
                pipe = PickWindow(window);
                file = CardOf(await AskOk(pipe, WindowTopics.ReviewState, "").ConfigureAwait(false));
            }
            file ??= _path == null ? null : Path.GetFullPath(_path);
            if (string.IsNullOrEmpty(file))
                throw new McpException("No card: give card=, or open the card in the window.");
            pipe ??= await WindowWithFile(file).ConfigureAwait(false);

            // 1) save, by whoever holds the card
            if (pipe != null)
            {
                string st = await AskOk(pipe, WindowTopics.ReviewState, "").ConfigureAwait(false);
                if (st.Contains("unsaved changes: yes", StringComparison.Ordinal))
                {
                    await AskOk(pipe, WindowTopics.Save, "").ConfigureAwait(false);
                    sb.Append("Saved ").Append(file).Append(" in the window.\n");
                }
                else
                {
                    sb.Append(file).Append(": the window has no unsaved changes.\n");
                }
            }
            else if (_editor != null && _path != null && SamePath(_path, file) && _editor.Modified)
            {
                sb.Append(SaveSheet()).Append('\n');
            }
            ReviewCardCount? mine = ReviewProgress.Count(file, t.LibraryFolder);
            if (mine != null)
                sb.Append("This card: ").Append(mine.Line()).Append('\n');

            // 2) export everything checked so far
            List<string> problems = new();
            List<ReviewCardCount> cards = ReviewProgress.Scan(t.LibraryFolder, problems);
            ReviewExportResult ex = t.Export(cards);
            sb.Append("Exported ").Append(ex.Line()).Append(" to ").Append(Path.GetDirectoryName(t.TrainFolder)).Append(".\n");
            sb.Append("Held-out pages are fixed in ").Append(t.HeldOutFile).Append(".\n");
            for (int i = 0; i < ex.Skipped.Count; i++)
                sb.Append("  not exported: ").Append(ex.Skipped[i]).Append('\n');

            // 3) training in the background
            if (iterations <= 0)
            {
                sb.Append("No training (iterations 0).\n");
            }
            else if (ex.TrainPages == 0)
            {
                sb.Append("No training: no page has all its chip or all its gate boxes checked yet.\n");
            }
            else
            {
                try
                {
                    string round = t.Start(iterations, out int pid);
                    sb.Append(CultureInfo.InvariantCulture, $"Training round {round} started in the background ({iterations} steps, Python process {pid}). Watch it with review_training_status; the log is {Path.Combine(t.WorkFolder, "rounds", round, "log.txt")}.\n");
                }
                catch (InvalidOperationException e)
                {
                    sb.Append("Training NOT started: ").Append(e.Message).Append('\n');
                }
            }

            // 4) the next card
            ReviewCardCount? next = ReviewProgress.Next(cards);
            sb.Append("Next card: ").Append(next == null ? "none, every card is finished." : next.Line() + "\n  file: " + next.File).Append('\n');
            return sb.ToString();
        }

        /// <summary>
        /// How a training round is going or how it ended.
        /// </summary>
        /// <param name="round">
        /// The round name, or empty for the last one.
        /// </param>
        /// <returns>
        /// The stage, the old and new numbers when done, and the last log lines.
        /// </returns>
        [McpServerTool(Name = "review_training_status"), Description("How a training round from review_finish is going: its stage (rebuilding, training, exporting, measuring, done or failed), whether its Python process still runs, and when done the old and the new detector's numbers on the held-out pages (chip and gate: found of all, extra, precision, recall, F1). Also the last lines of its log.")]
        public string ReviewTrainingStatus([Description("Round name such as R001; empty = the last round")] string? round = null)
        {
            try
            {
                return Training().Status(round);
            }
            catch (ArgumentException e)
            {
                throw new McpException(e.Message, e);
            }
        }

        /// <summary>
        /// Puts a round's detector in use, on the owner's word only.
        /// </summary>
        /// <param name="round">
        /// The round name.
        /// </param>
        /// <returns>
        /// What was done.
        /// </returns>
        [McpServerTool(Name = "review_use_model"), Description("ONLY WHEN THE OWNER SAYS SO: put a finished round's new detector in use as models/det-L3.onnx. The one in use now is kept as models/det-L3-before-<round>.onnx and the round's line in models/README.md is marked in use. Rebuild the window and the MCP server afterwards so they load it.")]
        public string ReviewUseModel([Description("Round name such as R001")] string round)
        {
            try
            {
                return Training().UseModel(round);
            }
            catch (Exception e) when (e is InvalidOperationException || e is IOException)
            {
                throw new McpException(e.Message, e);
            }
        }

        /// <summary>
        /// The window that has a card file open, or null.
        /// </summary>
        /// <param name="file">
        /// The card file.
        /// </param>
        /// <returns>
        /// The window's pipe name, or null when no window has it open.
        /// </returns>
        internal async Task<string?> WindowWithFile(string file)
        {
            List<string> names = WindowClient.ListWindows();
            for (int i = 0; i < names.Count; i++)
            {
                try
                {
                    WindowLinkReply r = await WindowClient.AskAsync(names[i], WindowTopics.ReviewState, "", WindowTimeoutMs).ConfigureAwait(false);
                    string? open = r.Kind == WindowLinkReplyKind.Text ? CardOf(r.Text) : null;
                    if (open != null && SamePath(open, file))
                        return names[i];
                }
                catch (Exception ex) when (ex is IOException || ex is TimeoutException || ex is UnauthorizedAccessException)
                {
                    // a window that does not answer holds nothing we can reach; it is left out
                }
            }
            return null;
        }

        private static string? CardOf(string reviewState)
        {
            const string Head = "card file: ";
            int at = reviewState.IndexOf(Head, StringComparison.Ordinal);
            if (at < 0)
                return null;
            int end = reviewState.IndexOf('\n', at);
            string f = reviewState.Substring(at + Head.Length, (end < 0 ? reviewState.Length : end) - at - Head.Length).Trim();
            return f.Length == 0 ? null : f;
        }

        private static bool SamePath(string a, string b)
            => string.Equals(Path.GetFullPath(a), Path.GetFullPath(b), StringComparison.OrdinalIgnoreCase);

        private ReviewTraining Training()
        {
            string src = ReviewSrcFolder ?? Path.GetDirectoryName(LibraryFolder())!;
            return new ReviewTraining(src, ReviewWorkFolder);
        }

        private async Task<string> UnsavedNote()
        {
            StringBuilder sb = new();
            List<string> names = WindowClient.ListWindows();
            for (int i = 0; i < names.Count; i++)
            {
                try
                {
                    WindowLinkReply r = await WindowClient.AskAsync(names[i], WindowTopics.ReviewState, "", WindowTimeoutMs).ConfigureAwait(false);
                    if (r.Kind == WindowLinkReplyKind.Text && r.Text.Contains("unsaved changes: yes", StringComparison.Ordinal))
                        sb.Append("Note: the window ").Append(names[i]).Append(" has unsaved verdicts on ").Append(CardOf(r.Text) ?? "its sheet").Append("; they are not in these counts until saved (window_save).\n");
                }
                catch (Exception ex) when (ex is IOException || ex is TimeoutException || ex is UnauthorizedAccessException)
                {
                    sb.Append("Note: the window ").Append(names[i]).Append(" did not answer: ").Append(ex.Message).Append('\n');
                }
            }
            return sb.ToString();
        }

        private async Task<string> AskControl(string? window, string topic, string argument)
            => await AskOk(PickWindow(window), topic, argument).ConfigureAwait(false);

        private async Task<string> AskOk(string pipe, string topic, string argument)
        {
            WindowLinkReply r = await Ask(pipe, topic, argument).ConfigureAwait(false);
            if (r.Kind == WindowLinkReplyKind.Error)
                throw new McpException(r.Text);
            return r.Text;
        }
    }
}
