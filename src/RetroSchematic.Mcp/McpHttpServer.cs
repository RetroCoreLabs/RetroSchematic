//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.Net;
using System.Threading;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Builder;
using Microsoft.AspNetCore.Hosting;
using Microsoft.AspNetCore.Hosting.Server;
using Microsoft.AspNetCore.Hosting.Server.Features;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Logging;
using ModelContextProtocol.Protocol;
using ModelContextProtocol.Server;
using RetroSchematic.Model;

namespace RetroSchematic.Mcp
{
    /// <summary>
    /// The MCP server as a TCP server, hosted inside the RetroSchematic window program: the MCP
    /// streamable HTTP transport on 127.0.0.1 only, at <c>http://127.0.0.1:PORT/mcp</c>. Every
    /// client that connects uses the same <see cref="SheetTools"/>, so all of them see one open
    /// sheet (the window's), one page analysis and one simulation. Tool calls run one at a time,
    /// in the order they arrive, so two clients never change the open sheet at the same moment.
    /// </summary>
    public static class McpHttpServer
    {
        /// <summary>
        /// The URL path of the MCP end point.
        /// </summary>
        public const string EndpointPath = "/mcp";

        /// <summary>
        /// One tool call, ready to run.
        /// </summary>
        /// <returns>
        /// The call's result.
        /// </returns>
        public delegate Task<CallToolResult> ToolCall();

        /// <summary>
        /// Runs a tool call where it must run: the window passes one that runs it on its UI
        /// thread, since the tools change the sheet the window shows.
        /// </summary>
        /// <param name="call">
        /// The call.
        /// </param>
        /// <returns>
        /// The call's result.
        /// </returns>
        public delegate Task<CallToolResult> CallRunner(ToolCall call);

        /// <summary>
        /// Builds the server, not yet started, with tool calls run on the server's own threads
        /// (no window: the tools keep their own open sheet).
        /// </summary>
        /// <param name="port">
        /// The TCP port on 127.0.0.1; 0 lets the system pick a free one (for tests), read it back
        /// with <see cref="BoundPort"/> after start.
        /// </param>
        /// <param name="tools">
        /// The one tool object every client shares.
        /// </param>
        /// <param name="logToConsole">
        /// True to write the web server's log to the console; false keeps it quiet (tests).
        /// </param>
        /// <returns>
        /// The web application; start it with <c>StartAsync</c>.
        /// </returns>
        /// <exception cref="ArgumentOutOfRangeException">
        /// The port is below 0 or above 65535.
        /// </exception>
        public static WebApplication Build(int port, SheetTools tools, bool logToConsole) => Build(port, tools, logToConsole, null);

        /// <summary>
        /// Builds the server, not yet started, with each tool call run by <paramref name="runOn"/>.
        /// </summary>
        /// <param name="port">
        /// The TCP port on 127.0.0.1; 0 lets the system pick a free one.
        /// </param>
        /// <param name="tools">
        /// The one tool object every client shares.
        /// </param>
        /// <param name="logToConsole">
        /// True to write the web server's log to the console.
        /// </param>
        /// <param name="runOn">
        /// Runs each call (the window: on its UI thread); <see cref="SheetTools.BeforeToolCall"/>
        /// and <see cref="SheetTools.AfterToolCall"/> run around the call inside it. Null runs
        /// the call on the server's thread.
        /// </param>
        /// <returns>
        /// The web application; start it with <c>StartAsync</c>.
        /// </returns>
        /// <exception cref="ArgumentOutOfRangeException">
        /// The port is below 0 or above 65535.
        /// </exception>
        public static WebApplication Build(int port, SheetTools tools, bool logToConsole, CallRunner? runOn)
        {
            if (port < 0 || port > 65535)
                throw new ArgumentOutOfRangeException(nameof(port), port, "A TCP port is 0 to 65535.");
            ArgumentNullException.ThrowIfNull(tools);
            WebApplicationBuilder builder = WebApplication.CreateSlimBuilder();
            builder.Logging.ClearProviders();
            if (logToConsole)
                builder.Logging.AddConsole();
            // 127.0.0.1 only: the tools read and write files on this machine, so nothing from
            // the network may reach them
            builder.WebHost.ConfigureKestrel(o => o.Listen(IPAddress.Loopback, port));
            // one lock for every tool call of every client: the tools keep one open sheet and
            // its editor, which are not safe to change from two threads at once
            SemaphoreSlim oneAtATime = new(1, 1);
            builder.Services.AddMcpServer(o =>
                {
                    o.ServerInfo = new Implementation
                    {
                        Name = "retroschematic-mcp",
                        Version = BuildIdentity.Version + "+" + BuildIdentity.Commit + (BuildIdentity.IsDirty ? "+" : ""),
                        Title = BuildIdentity.Describe("RetroSchematic MCP server"),
                    };
                })
                .WithHttpTransport()
                .WithRequestFilters(f => f.AddCallToolFilter(next => async (context, cancel) =>
                {
                    await oneAtATime.WaitAsync(cancel);
                    try
                    {
                        if (runOn == null)
                            return await next(context, cancel);
                        // the window's sheet is picked up before the call and the window is
                        // brought up to date after it, all on the thread runOn gives
                        return await runOn(async () =>
                        {
                            tools.BeforeToolCall();
                            try
                            {
                                return await next(context, cancel);
                            }
                            finally
                            {
                                tools.AfterToolCall();
                            }
                        });
                    }
                    finally
                    {
                        oneAtATime.Release();
                    }
                }))
                .WithTools(tools);
            WebApplication app = builder.Build();
            app.MapMcp(EndpointPath);
            return app;
        }

        /// <summary>
        /// The port the started server listens on.
        /// </summary>
        /// <param name="app">
        /// A server from <see cref="Build(int, SheetTools, bool)"/>, already started.
        /// </param>
        /// <returns>
        /// The port number.
        /// </returns>
        /// <exception cref="InvalidOperationException">
        /// The server has no address yet (it is not started).
        /// </exception>
        public static int BoundPort(WebApplication app)
        {
            IServerAddressesFeature? f = app.Services.GetRequiredService<IServer>().Features.Get<IServerAddressesFeature>();
            if (f != null)
            {
                // a collection with no index; it holds the one address given to Listen
                using IEnumerator<string> e = f.Addresses.GetEnumerator();
                if (e.MoveNext())
                    return new Uri(e.Current).Port;
            }
            throw new InvalidOperationException("The MCP server is not listening yet.");
        }

        /// <summary>
        /// The full URL of the end point for a port.
        /// </summary>
        /// <param name="port">
        /// The port.
        /// </param>
        /// <returns>
        /// Such as <c>http://127.0.0.1:5720/mcp</c>.
        /// </returns>
        public static string Url(int port) => "http://127.0.0.1:" + port.ToString(CultureInfo.InvariantCulture) + EndpointPath;
    }
}
