//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System;
using System.Globalization;
using System.IO;
using System.Threading.Tasks;
using Avalonia.Threading;
using Microsoft.AspNetCore.Builder;
using ModelContextProtocol.Protocol;
using RetroSchematic.Desktop.Themes;
using RetroSchematic.Mcp;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The MCP server inside the window program: started with the program on
    /// 127.0.0.1:<c>mcp.port</c> (default 5720), stopped when the window closes. Every tool call
    /// runs on the UI thread on the window's own open sheet, so what a client opens or changes
    /// shows in the window at once and goes through the window's undo. All clients share this
    /// one state; tool calls run one at a time. When the port is taken (a second window program,
    /// or another program) the window says so in its status bar and does not serve.
    /// </summary>
    public partial class MainWindow : IWindowHost
    {
        // how long closing the window waits for the server to stop
        private const int McpStopMs = 5000;

        private WebApplication? _mcp;
        private string _mcpProblem = "";

        /// <summary>
        /// The tools the MCP server serves, or null when the server is not started.
        /// </summary>
        public SheetTools? McpTools { get; private set; }

        /// <summary>
        /// The port the MCP server listens on, or 0 when it does not serve.
        /// </summary>
        public int McpPort { get; private set; }

        /// <summary>
        /// Why the MCP server does not serve (such as the port being taken), or empty.
        /// </summary>
        public string McpProblem => _mcpProblem;

        /// <inheritdoc/>
        int IWindowHost.ProcessId => Environment.ProcessId;

        /// <inheritdoc/>
        SheetEditor? IWindowHost.Editor => _session?.Editor;

        /// <inheritdoc/>
        string? IWindowHost.SheetPath => _session?.SheetPath;

        /// <summary>
        /// Starts the MCP server on 127.0.0.1. A port that is taken is said in the status bar and
        /// the server is not started; no other port is tried.
        /// </summary>
        /// <param name="port">
        /// The TCP port (1 to 65535), or 0 for a free one the system picks (tests).
        /// </param>
        /// <returns>
        /// Null when the server serves, else why not.
        /// </returns>
        public string? StartMcp(int port)
        {
            if (_mcp != null)
                return null;
            HookState();
            if (port < 0 || port > 65535)
                return McpFailed("MCP server not started: mcp.port " + port.ToString(CultureInfo.InvariantCulture) + " in " + ToolSettings.DefaultFile + " is not a TCP port (1 to 65535).");
            SheetTools tools = new(AppContext.BaseDirectory) { Window = this };
            WebApplication app = McpHttpServer.Build(port, tools, logToConsole: false, RunOnUiThread);
            try
            {
                // Kestrel starts on its own threads; waiting here does not need the UI thread
                Task.Run(() => app.StartAsync()).GetAwaiter().GetResult();
            }
            catch (IOException ex)
            {
                // the address is in use (another RetroSchematic window, or another program)
                Task.Run(() => app.DisposeAsync().AsTask()).Wait(McpStopMs);
                return McpFailed("MCP server NOT started: port " + port.ToString(CultureInfo.InvariantCulture)
                    + " on 127.0.0.1 is already in use (another RetroSchematic window, or another program). This window does not serve MCP. (" + ex.Message + ")");
            }
            _mcp = app;
            McpTools = tools;
            McpPort = McpHttpServer.BoundPort(app);
            _mcpProblem = "";
            Closed += OnMcpWindowClosed;
            return null;
        }

        /// <summary>
        /// Stops the MCP server, if it runs.
        /// </summary>
        public void StopMcp()
        {
            WebApplication? app = _mcp;
            _mcp = null;
            McpTools = null;
            McpPort = 0;
            _stateTimer?.Stop();
            if (app == null)
                return;
            // a call that waits for the UI thread cannot run now; the stop gives up after a while
            Task.Run(async () =>
            {
                await app.StopAsync().ConfigureAwait(false);
                await app.DisposeAsync().ConfigureAwait(false);
            }).Wait(McpStopMs);
        }

        /// <inheritdoc/>
        SheetEditor IWindowHost.OpenSheet(string path, bool edit)
        {
            OpenSheet(path);
            if (edit)
                SetEditMode(true);
            return _session!.Editor;
        }

        /// <inheritdoc/>
        SheetEditor IWindowHost.NewSheet(Netlist netlist)
        {
            SymbolStyle style = UiSettings.Instance.NdSymbols ? SymbolStyle.NorskData : SymbolStyle.Modern;
            Show(new SheetSession(netlist, null, style, ChipCatalog.Find(AppContext.BaseDirectory)));
            SetEditMode(true);
            StatusText.Text = "New sheet " + netlist.Sheet.Id + " from MCP.";
            return _session!.Editor;
        }

        /// <inheritdoc/>
        void IWindowHost.SaveAs(string path)
        {
            if (_session == null)
                throw new InvalidOperationException("No sheet is open in the window.");
            _session.SaveAs(path);
            StatusText.Text = "Saved " + path;
            ShowEditState();
        }

        /// <inheritdoc/>
        void IWindowHost.AfterToolCall()
        {
            ShowEditState();
            RefreshState();
        }

        // every tool call runs on the UI thread: the tools change the sheet the window shows
        private Task<CallToolResult> RunOnUiThread(McpHttpServer.ToolCall call)
            => Dispatcher.UIThread.InvokeAsync(new Func<Task<CallToolResult>>(() => call()));

        private string McpFailed(string why)
        {
            _mcpProblem = why;
            StatusText.Text = why;
            return why;
        }

        private void OnMcpWindowClosed(object? sender, EventArgs e) => StopMcp();
    }
}
