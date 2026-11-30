//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Globalization;
using System.Threading.Tasks;
using RetroSchematic.Model;

namespace RetroSchematic.Mcp
{
    /// <summary>
    /// Start-up: an MCP server on a TCP port on 127.0.0.1 (the streamable HTTP transport at
    /// <c>/mcp</c>), with the sheet tools, shared by every client that connects.
    /// </summary>
    internal static class Program
    {
        /// <summary>
        /// Runs the server until it is stopped.
        /// </summary>
        /// <param name="args">
        /// <c>--port N</c> picks the port for this run; without it the port is
        /// <c>mcp.port</c> from the settings file (default 5720).
        /// </param>
        /// <returns>
        /// A task that ends when the server stops; exit code 2 for a bad command line.
        /// </returns>
        public static async Task<int> Main(string[] args)
        {
            // which build this is, on the console and in the server info a client sees at the
            // handshake - from the build stamp, see RetroSchematic.Model/BuildIdentity.cs
            Console.Error.WriteLine(BuildIdentity.Describe("retroschematic-mcp"));
            // the fixed numbers (page split, wire limits, the port) from the same settings file
            // the window and the command-line tool read; a broken file is said on standard error
            string? settingsProblem = ToolSettings.LoadDefaultFile();
            if (settingsProblem != null)
                Console.Error.WriteLine(settingsProblem);
            int port = ToolSettings.Current.McpPort;
            for (int i = 0; i < args.Length; i++)
            {
                if (args[i] == "--port" && i + 1 < args.Length
                    && int.TryParse(args[i + 1], NumberStyles.None, CultureInfo.InvariantCulture, out int p) && p >= 1 && p <= 65535)
                {
                    port = p;
                    i++;
                    continue;
                }
                Console.Error.WriteLine("Usage: retroschematic-mcp [--port N]   (N is 1 to 65535; default from mcp.port in " + ToolSettings.DefaultFile + ")");
                return 2;
            }
            if (port > 65535)
            {
                Console.Error.WriteLine("mcp.port " + port.ToString(CultureInfo.InvariantCulture) + " in " + ToolSettings.DefaultFile + " is not a TCP port (1 to 65535).");
                return 2;
            }
            Console.Error.WriteLine("MCP server at " + McpHttpServer.Url(port) + " (127.0.0.1 only)");
            await McpHttpServer.RunAsync(port, new SheetTools(AppContext.BaseDirectory));
            return 0;
        }
    }
}
