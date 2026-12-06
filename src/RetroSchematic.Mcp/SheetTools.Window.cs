//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Globalization;
using System.Threading.Tasks;
using ModelContextProtocol;
using ModelContextProtocol.Protocol;
using ModelContextProtocol.Server;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Mcp
{
    /// <summary>
    /// The window tools: ask the RetroSchematic window that hosts this server what it shows.
    /// The server runs inside the window program, so the tools ask the window directly
    /// (<see cref="IWindowHost"/>), on its UI thread. These read the window; the control tools
    /// (SheetTools.ReviewRound.cs) open a card, show a view, drive the box review and save, as
    /// the person's own clicks would.
    /// </summary>
    public sealed partial class SheetTools
    {
        /// <summary>
        /// The window that hosts this server, or null when the tools run without one (tests of
        /// the tools alone). With a window, the window's open sheet is the tools' open sheet.
        /// </summary>
        internal IWindowHost? Window { get; set; }

        /// <summary>
        /// Picks up the window's open sheet before a tool call: when the person opened another
        /// sheet in the window, the tools work on that one from now on. Runs on the UI thread.
        /// </summary>
        internal void BeforeToolCall()
        {
            IWindowHost? w = Window;
            if (w == null)
                return;
            SheetEditor? shown = w.Editor;
            if (!ReferenceEquals(shown, _editor))
            {
                _editor = shown;
                // the page analyses and a simulation belong to the sheet that was open before
                _analyses.Clear();
                _sim = null;
            }
            _path = w.SheetPath;
        }

        /// <summary>
        /// Brings the window up to date after a tool call (menus, lists, title, edit state).
        /// Runs on the UI thread.
        /// </summary>
        internal void AfterToolCall() => Window?.AfterToolCall();

        /// <summary>
        /// Lists the window.
        /// </summary>
        /// <returns>
        /// One line for the window that hosts this server.
        /// </returns>
        [McpServerTool(Name = "window_list"), Description("The RetroSchematic window this MCP server runs in (the server is part of the window program), with its process number and the card file it shows. There is one window per server; window= on the other window_* tools may be left empty.")]
        public Task<string> WindowList()
        {
            IWindowHost? w = Window;
            if (w == null)
                return Task.FromResult(NoWindow());
            WindowReply r = w.Answer(WindowTopics.Hello, "");
            return Task.FromResult("window=" + w.ProcessId.ToString(CultureInfo.InvariantCulture) + ": " + r.Text + "\n");
        }

        /// <summary>
        /// Lists the window's named commands.
        /// </summary>
        /// <param name="window">
        /// The window's process number, or empty.
        /// </param>
        /// <returns>
        /// One command per line.
        /// </returns>
        [McpServerTool(Name = "ui_commands"), Description("Every named command of the running window (ui.thing.verb, as the UI style guide names them): one per menu item and button, with '(off now)' when it cannot be used at the moment, and what it does. Run one with ui_run.")]
        public Task<string> UiCommands([Description("The window's process number from window_list; may be left empty")] string? window = null)
            => AskText(window, WindowTopics.UiCommands);

        /// <summary>
        /// Runs one named command in the window.
        /// </summary>
        /// <param name="name">
        /// The command's name.
        /// </param>
        /// <param name="value">
        /// The command's value when it takes one, such as a block name; otherwise empty.
        /// </param>
        /// <param name="window">
        /// The window's process number, or empty.
        /// </param>
        /// <returns>
        /// The window's answer.
        /// </returns>
        [McpServerTool(Name = "ui_run"), Description("Run one named command in the running window exactly as a click on its menu item or button does (the same code runs; a command that asks a question opens the question in the window). The names are in ui_commands; a command listed with <...> takes a value (which block, which pin number), given in 'value'. A command of a tool window runs only while that window is open; otherwise the answer names the command that opens it.")]
        public Task<string> UiRun([Description("The command's name, for example ui.view.drawing")] string name,
            [Description("The command's value when ui_commands lists one, for example U2 for ui.block.open; otherwise leave empty")] string? value = null,
            [Description("The window's process number from window_list; may be left empty")] string? window = null)
            => AskControl(window, WindowTopics.UiRun, string.IsNullOrWhiteSpace(value) ? name : name + " " + value.Trim());

        /// <summary>
        /// The topics the window answers.
        /// </summary>
        /// <param name="window">
        /// The window's process number, or empty.
        /// </param>
        /// <returns>
        /// One line per topic.
        /// </returns>
        [McpServerTool(Name = "window_topics"), Description("The things the window can tell, one line each (each is its own small answer; ask for more with the matching window_* tool).")]
        public Task<string> WindowTopicsTool([Description("The window's process number from window_list; may be left empty")] string? window = null)
            => AskText(window, WindowTopics.Topics);

        /// <summary>
        /// What the window shows and how.
        /// </summary>
        /// <param name="window">
        /// The window's process number, or empty.
        /// </param>
        /// <returns>
        /// One fact per line.
        /// </returns>
        [McpServerTool(Name = "window_view"), Description("What the window shows and how: card file, view (our drawing, original page N, PCB component or solder side, whole card, overview), level (block) and drawn page, layout, symbol style, zoom, edit mode, unsaved changes yes/no, tool, simulation on/off with its time, every View toggle and the active settings.")]
        public Task<string> WindowView([Description("The window's process number from window_list; may be left empty")] string? window = null)
            => AskText(window, WindowTopics.View);

        /// <summary>
        /// What is picked in the window.
        /// </summary>
        /// <param name="window">
        /// The window's process number, or empty.
        /// </param>
        /// <returns>
        /// The pick, the Details text, the status bar and the warnings.
        /// </returns>
        [McpServerTool(Name = "window_selection"), Description("What is picked in the window: the chip, pin or signal (and its signal), the traced signal, the chip picked on a photo, the hover text, the status bar text, the warnings shown, and the whole Details panel text.")]
        public Task<string> WindowSelection([Description("The window's process number from window_list; may be left empty")] string? window = null)
            => AskText(window, WindowTopics.Selection);

        /// <summary>
        /// The problems for what the window shows.
        /// </summary>
        /// <param name="window">
        /// The window's process number, or empty.
        /// </param>
        /// <returns>
        /// The sheet check and the drawing warnings.
        /// </returns>
        [McpServerTool(Name = "window_problems"), Description("Problems for what the window shows: the sheet check of its open sheet (the same check as check_sheet), and the warnings of the drawing on screen (buses not drawn, rerouted wires, label notes, the bus and photo warnings).")]
        public Task<string> WindowProblems([Description("The window's process number from window_list; may be left empty")] string? window = null)
            => AskText(window, WindowTopics.Problems);

        /// <summary>
        /// A picture of the window's drawing area.
        /// </summary>
        /// <param name="window">
        /// The window's process number, or empty.
        /// </param>
        /// <param name="maxWidth">
        /// The largest width in pixels, or 0 for the size on screen.
        /// </param>
        /// <returns>
        /// A line of text and the PNG.
        /// </returns>
        [McpServerTool(Name = "window_picture"), Description("A PNG picture of the window's drawing area (the drawing, original page, photo or overview shown), drawn by the window itself into a bitmap - never a screen capture, so other windows on the desktop are never in it.")]
        public async Task<CallToolResult> WindowPicture(
            [Description("The window's process number from window_list; may be left empty")] string? window = null,
            [Description("The largest width in pixels (the picture is scaled down to it); 0 for the size on screen")] int maxWidth = 0)
        {
            string name = PickWindow(window);
            WindowReply r = await Ask(name, WindowTopics.Picture, maxWidth > 0 ? maxWidth.ToString(CultureInfo.InvariantCulture) : "").ConfigureAwait(false);
            if (r.Kind != WindowReplyKind.Png)
                throw new McpException("The window did not give a picture: " + r.Text);
            return new CallToolResult
            {
                Content = new List<ContentBlock>
                {
                    new TextContentBlock { Text = "The drawing area of " + name + ", " + r.Data.Length + " bytes of PNG." },
                    ImageContentBlock.FromBytes(r.Data, "image/png"),
                },
            };
        }

        private static string NoWindow()
            => "These tools run without a RetroSchematic window, so there is no window to ask. The MCP server is part of the window program: start RetroSchematic and connect to it.";

        private async Task<string> AskText(string? window, string topic)
        {
            WindowReply r = await Ask(PickWindow(window), topic, "").ConfigureAwait(false);
            if (r.Kind == WindowReplyKind.Error)
                throw new McpException(r.Text);
            return r.Text;
        }

        // the window answers at once: the call already runs on its UI thread
        private Task<WindowReply> Ask(string name, string topic, string argument)
        {
            IWindowHost w = Window ?? throw new McpException(NoWindow());
            try
            {
                return Task.FromResult(w.Answer(topic, argument));
            }
            catch (ArgumentException ex)
            {
                // a control topic refuses a bad argument this way
                throw new McpException(ex.Message, ex);
            }
        }

        // the name of the window asked for; a clear refusal when there is none or another is named
        private string PickWindow(string? window)
        {
            IWindowHost w = Window ?? throw new McpException(NoWindow());
            string number = w.ProcessId.ToString(CultureInfo.InvariantCulture);
            if (!string.IsNullOrWhiteSpace(window) && window.Trim() != number)
                throw new McpException("No window " + window.Trim() + " here: this MCP server runs in window " + number + " (each window program has its own server).");
            return "window " + number;
        }
    }
}
