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
    /// The MCP server as a TCP server: the MCP streamable HTTP transport on 127.0.0.1 only, at
    /// <c>http://127.0.0.1:PORT/mcp</c>. Every client that connects uses the same
    /// <see cref="SheetTools"/>, so all of them see one open sheet, one page analysis, one
    /// simulation and the same window link. Tool calls run one at a time, in the order they
    /// arrive, so two clients never change the open sheet at the same moment.
    /// </summary>
    public static class McpHttpServer
    {
        /// <summary>
        /// The URL path of the MCP end point.
        /// </summary>
        public const string EndpointPath = "/mcp";

        /// <summary>
        /// Builds the server, not yet started.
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
        /// The web application; start it with <c>StartAsync</c> or <c>RunAsync</c>.
        /// </returns>
        /// <exception cref="ArgumentOutOfRangeException">
        /// The port is below 0 or above 65535.
        /// </exception>
        public static WebApplication Build(int port, SheetTools tools, bool logToConsole)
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
                        return await next(context, cancel);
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
        /// A server from <see cref="Build"/>, already started.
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

        /// <summary>
        /// Runs the server until it is stopped (Ctrl+C or the process is ended).
        /// </summary>
        /// <param name="port">
        /// The TCP port on 127.0.0.1.
        /// </param>
        /// <param name="tools">
        /// The tools every client shares.
        /// </param>
        /// <returns>
        /// A task that ends when the server stops.
        /// </returns>
        public static Task RunAsync(int port, SheetTools tools)
        {
            WebApplication app = Build(port, tools, logToConsole: true);
            return app.RunAsync();
        }
    }
}
