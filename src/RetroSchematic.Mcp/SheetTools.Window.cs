//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.IO;
using System.Text;
using System.Threading.Tasks;
using ModelContextProtocol;
using ModelContextProtocol.Protocol;
using ModelContextProtocol.Server;
using RetroSchematic.Model;

namespace RetroSchematic.Mcp
{
    /// <summary>
    /// The window tools: ask the running RetroSchematic window what it shows, over the local
    /// window link (a named pipe only this user can open, see <see cref="WindowLinkServer"/>).
    /// These read the window; the control tools (SheetTools.ReviewRound.cs) open a card, show a
    /// view, drive the box review and save, as the person's own clicks would.
    /// </summary>
    public sealed partial class SheetTools
    {
        // how long one question to the window may take
        private const int WindowTimeoutMs = 10000;

        /// <summary>
        /// Finds the running windows; a test puts in a client with its own pipe names.
        /// </summary>
        internal WindowLinkClient WindowClient { get; set; } = new();

        /// <summary>
        /// Lists the running windows.
        /// </summary>
        /// <returns>
        /// One line per window.
        /// </returns>
        [McpServerTool(Name = "window_list"), Description("List the RetroSchematic windows running on this computer for this user, each with its process number and the card file it shows. Pass the process number as window= to the other window_* tools when more than one runs.")]
        public async Task<string> WindowList()
        {
            List<string> names = WindowClient.ListWindows();
            if (names.Count == 0)
                return NoWindow();
            StringBuilder sb = new();
            for (int i = 0; i < names.Count; i++)
                sb.Append(await HelloOf(names[i]).ConfigureAwait(false)).Append('\n');
            return sb.ToString();
        }

        /// <summary>
        /// The topics the window answers.
        /// </summary>
        /// <param name="window">
        /// The window's process number, or empty when only one runs.
        /// </param>
        /// <returns>
        /// One line per topic.
        /// </returns>
        [McpServerTool(Name = "window_topics"), Description("The things the running window can tell, one line each (each is its own small answer; ask for more with the matching window_* tool).")]
        public Task<string> WindowTopicsTool([Description("The window's process number from window_list; empty when only one window runs")] string? window = null)
            => AskText(window, WindowTopics.Topics);

        /// <summary>
        /// What the window shows and how.
        /// </summary>
        /// <param name="window">
        /// The window's process number, or empty when only one runs.
        /// </param>
        /// <returns>
        /// One fact per line.
        /// </returns>
        [McpServerTool(Name = "window_view"), Description("What the running window shows and how: card file, view (our drawing, original page N, PCB component or solder side, whole card, overview), level (block) and drawn page, layout, symbol style, zoom, edit mode and tool, simulation on/off with its time, every View toggle and the active settings.")]
        public Task<string> WindowView([Description("The window's process number from window_list; empty when only one window runs")] string? window = null)
            => AskText(window, WindowTopics.View);

        /// <summary>
        /// What is picked in the window.
        /// </summary>
        /// <param name="window">
        /// The window's process number, or empty when only one runs.
        /// </param>
        /// <returns>
        /// The pick, the Details text, the status bar and the warnings.
        /// </returns>
        [McpServerTool(Name = "window_selection"), Description("What is picked in the running window: the chip, pin or signal (and its signal), the traced signal, the chip picked on a photo, the hover text, the status bar text, the warnings shown, and the whole Details panel text.")]
        public Task<string> WindowSelection([Description("The window's process number from window_list; empty when only one window runs")] string? window = null)
            => AskText(window, WindowTopics.Selection);

        /// <summary>
        /// The problems for what the window shows.
        /// </summary>
        /// <param name="window">
        /// The window's process number, or empty when only one runs.
        /// </param>
        /// <returns>
        /// The sheet check and the drawing warnings.
        /// </returns>
        [McpServerTool(Name = "window_problems"), Description("Problems for what the running window shows: the sheet check of its open sheet as it is in its memory (the same check as check_sheet), and the warnings of the drawing on screen (buses not drawn, rerouted wires, label notes, the bus and photo warnings).")]
        public Task<string> WindowProblems([Description("The window's process number from window_list; empty when only one window runs")] string? window = null)
            => AskText(window, WindowTopics.Problems);

        /// <summary>
        /// A picture of the window's drawing area.
        /// </summary>
        /// <param name="window">
        /// The window's process number, or empty when only one runs.
        /// </param>
        /// <param name="maxWidth">
        /// The largest width in pixels, or 0 for the size on screen.
        /// </param>
        /// <returns>
        /// A line of text and the PNG.
        /// </returns>
        [McpServerTool(Name = "window_picture"), Description("A PNG picture of the running window's drawing area (the drawing, original page, photo or overview shown), drawn by the window itself into a bitmap - never a screen capture, so other windows on the desktop are never in it.")]
        public async Task<CallToolResult> WindowPicture(
            [Description("The window's process number from window_list; empty when only one window runs")] string? window = null,
            [Description("The largest width in pixels (the picture is scaled down to it); 0 for the size on screen")] int maxWidth = 0)
        {
            string pipe = PickWindow(window);
            WindowLinkReply r = await Ask(pipe, WindowTopics.Picture, maxWidth > 0 ? maxWidth.ToString(System.Globalization.CultureInfo.InvariantCulture) : "").ConfigureAwait(false);
            if (r.Kind != WindowLinkReplyKind.Png)
                throw new McpException("The window did not give a picture: " + r.Text);
            return new CallToolResult
            {
                Content = new List<ContentBlock>
                {
                    new TextContentBlock { Text = "The drawing area of " + pipe + ", " + r.Data.Length + " bytes of PNG." },
                    ImageContentBlock.FromBytes(r.Data, "image/png"),
                },
            };
        }

        private static string NoWindow()
            => "No RetroSchematic window is running on this computer for this user, so there is nothing to ask. Start the window (RetroSchematic) and ask again.";

        private async Task<string> AskText(string? window, string topic)
        {
            WindowLinkReply r = await Ask(PickWindow(window), topic, "").ConfigureAwait(false);
            if (r.Kind == WindowLinkReplyKind.Error)
                throw new McpException(r.Text);
            return r.Text;
        }

        private async Task<WindowLinkReply> Ask(string pipe, string topic, string argument)
        {
            try
            {
                return await WindowClient.AskAsync(pipe, topic, argument, WindowTimeoutMs).ConfigureAwait(false);
            }
            catch (Exception ex) when (ex is IOException || ex is TimeoutException || ex is UnauthorizedAccessException)
            {
                throw new McpException("Could not ask the window " + pipe + " for " + topic + ": " + ex.Message, ex);
            }
        }

        private async Task<string> HelloOf(string pipe)
        {
            string number = pipe.Substring(Math.Min(pipe.Length, WindowClient.Prefix.Length));
            try
            {
                WindowLinkReply r = await WindowClient.AskAsync(pipe, WindowTopics.Hello, "", WindowTimeoutMs).ConfigureAwait(false);
                return "window=" + number + ": " + r.Text;
            }
            catch (Exception ex) when (ex is IOException || ex is TimeoutException || ex is UnauthorizedAccessException)
            {
                // listed but not answering: said, not left out
                return "window=" + number + ": does not answer (" + ex.Message + ")";
            }
        }

        // the pipe of the window asked for; a clear refusal when none or several run
        private string PickWindow(string? window)
        {
            List<string> names = WindowClient.ListWindows();
            if (names.Count == 0)
                throw new McpException(NoWindow());
            if (!string.IsNullOrWhiteSpace(window))
            {
                string w = window.Trim();
                for (int i = 0; i < names.Count; i++)
                {
                    if (names[i] == w || names[i] == WindowClient.Prefix + w)
                        return names[i];
                }
                throw new McpException("No window " + w + " is running. Running: " + Numbers(names) + ".");
            }
            if (names.Count > 1)
                throw new McpException(names.Count + " windows are running: " + Numbers(names) + ". Say which with window= (window_list shows the card each one has open).");
            return names[0];
        }

        private string Numbers(List<string> names)
        {
            StringBuilder sb = new();
            for (int i = 0; i < names.Count; i++)
                sb.Append(i > 0 ? ", " : "").Append(names[i].Substring(Math.Min(names[i].Length, WindowClient.Prefix.Length)));
            return sb.ToString();
        }
    }
}
