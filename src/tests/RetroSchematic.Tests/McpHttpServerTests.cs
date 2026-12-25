//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Builder;
using ModelContextProtocol.Client;
using ModelContextProtocol.Protocol;
using NUnit.Framework;
using RetroSchematic.Mcp;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The MCP server over TCP: two clients on one server share one open sheet, and the tool
    /// list comes over HTTP.
    /// </summary>
    [TestFixture]
    public class McpHttpServerTests
    {
        [Test]
        public async Task TwoClients_ShareOneOpenSheet_AndListEveryTool()
        {
            // port 0: the system picks a free port, so the test never meets a running server
            await using WebApplication app = McpHttpServer.Build(0, new SheetTools(TestContext.CurrentContext.TestDirectory), logToConsole: false);
            await app.StartAsync();
            Uri url = new(McpHttpServer.Url(McpHttpServer.BoundPort(app)));
            await using McpClient a = await McpClient.CreateAsync(new HttpClientTransport(new HttpClientTransportOptions { Endpoint = url }));
            await using McpClient b = await McpClient.CreateAsync(new HttpClientTransport(new HttpClientTransportOptions { Endpoint = url }));

            IList<McpClientTool> list = await b.ListToolsAsync();
            // the same number as EveryPublicToolMethod_IsAnMcpTool_WithADescription counts by reflection
            Assert.That(list.Count, Is.EqualTo(153), "photo_check_report and window_photo_check added 2026-12-07, window_pin_checks 2026-12-08, import_steps and find_side_by_side 2026-12-09, read_chip_boxes 2026-12-10, place_checked_chips and read_wires 2026-12-25");

            CallToolResult opened = await a.CallToolAsync("open_sheet", new Dictionary<string, object?> { ["path"] = DemoSheetLayoutTests.Demo });
            Assert.That(opened.IsError, Is.Not.True, Text(opened));
            // the other client sees the sheet the first one opened
            CallToolResult parts = await b.CallToolAsync("list_parts", new Dictionary<string, object?>());
            Assert.That(parts.IsError, Is.Not.True, Text(parts));
            Assert.That(Text(parts), Does.Contain("1A 7400"));
            await app.StopAsync();
        }

        private static string Text(CallToolResult r)
        {
            string s = "";
            for (int i = 0; i < r.Content.Count; i++)
            {
                if (r.Content[i] is TextContentBlock t)
                    s += t.Text;
            }
            return s;
        }
    }
}
