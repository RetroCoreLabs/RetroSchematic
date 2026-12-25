//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Threading.Tasks;
using Avalonia.Headless.NUnit;
using Avalonia.Interactivity;
using Avalonia.Threading;
using ModelContextProtocol.Client;
using ModelContextProtocol.Protocol;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Desktop.Tests
{
    /// <summary>
    /// The MCP server inside the window program, against a real (headless) window with the server
    /// on a free port: two HTTP clients share the window's one open sheet, an MCP edit shows in
    /// the window and undoes there, and a port already taken is said and not served.
    /// </summary>
    [TestFixture]
    public class McpInWindowTests
    {
        private static readonly string Sheet = Path.Combine(TestContext.CurrentContext.TestDirectory,
            "sheets", "nord-10", "1050-sync-modem-buffer.rsc");

        // the tool calls run on the UI thread, which is this test's thread: run its queued jobs
        // until the client's call is done (or the deadline passes)
        private static T Wait<T>(Task<T> task)
        {
            Stopwatch sw = Stopwatch.StartNew();
            while (!task.IsCompleted && sw.ElapsedMilliseconds < 20000)
                Dispatcher.UIThread.RunJobs();
            Assert.That(task.IsCompleted, Is.True, "no answer within 20 s");
            return task.GetAwaiter().GetResult();
        }

        private static McpClient Connect(int port)
            => Wait(Task.Run(() => McpClient.CreateAsync(new HttpClientTransport(new HttpClientTransportOptions
            {
                Endpoint = new Uri("http://127.0.0.1:" + port.ToString(System.Globalization.CultureInfo.InvariantCulture) + "/mcp"),
            }))));

        private static CallToolResult Call(McpClient c, string tool, Dictionary<string, object?> args)
            => Wait(Task.Run(async () => await c.CallToolAsync(tool, args)));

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

        [AvaloniaTest]
        public void TwoClients_ShareTheWindowsSheet_AndAnMcpEditUndoesInTheWindow()
        {
            MainWindow w = new() { Width = 1400, Height = 900 };
            w.Show();
            Assert.That(w.StartMcp(0), Is.Null, w.McpProblem);
            Assert.That(w.McpPort, Is.GreaterThan(0));
            McpClient a = Connect(w.McpPort);
            McpClient b = Connect(w.McpPort);
            try
            {
                IList<McpClientTool> list = Wait(Task.Run(async () => await b.ListToolsAsync()));
                Assert.That(list.Count, Is.EqualTo(153), "photo_check_report and window_photo_check added 2026-12-07, window_pin_checks 2026-12-08, import_steps and find_side_by_side 2026-12-09, read_chip_boxes 2026-12-10, place_checked_chips and read_wires 2026-12-25");

                // client A opens a sheet: the window shows it
                CallToolResult opened = Call(a, "open_sheet", new Dictionary<string, object?> { ["path"] = Sheet, ["edit"] = true });
                Assert.That(opened.IsError, Is.Not.True, Text(opened));
                Assert.That(w.Session, Is.Not.Null);
                Assert.That(w.Session!.SheetPath, Is.EqualTo(Sheet));
                Assert.That(w.Session.EditMode, Is.True);
                // client B sees the same sheet, and so does the window's own answer
                string part = w.Session.Netlist.Parts[0].Ref;
                CallToolResult parts = Call(b, "list_parts", new Dictionary<string, object?>());
                Assert.That(Text(parts), Does.Contain(part + " "));
                CallToolResult view = Call(b, "window_view", new Dictionary<string, object?>());
                Assert.That(Text(view), Does.Contain("card file: " + Sheet));

                // an MCP edit is in the window's sheet at once, and the window's Undo takes it back
                Assert.That(w.UndoItem.IsEnabled, Is.False);
                CallToolResult moved = Call(b, "move_part", new Dictionary<string, object?> { ["reference"] = part, ["xMm"] = 12.0, ["yMm"] = 34.0 });
                Assert.That(moved.IsError, Is.Not.True, Text(moved));
                Part p = w.Session.Editor.FindPart(part)!;
                Assert.That(p.Position, Is.Not.Null);
                Assert.That(p.Position!.X, Is.EqualTo(12.0));
                Assert.That(p.Position.Y, Is.EqualTo(34.0));
                Assert.That(w.Session.Editor.Modified, Is.True);
                Assert.That(w.UndoItem.IsEnabled, Is.True, "the window's Undo knows the MCP edit");
                Assert.That(w.Title, Does.Contain("(changed)"));
                Press.On(w.UndoItem);
                Dispatcher.UIThread.RunJobs();
                Part back = w.Session.Editor.FindPart(part)!;
                Assert.That(back.Position == null || back.Position.X != 12.0, Is.True, "the move was undone in the window");
                // and client A sees the undone sheet
                CallToolResult after = Call(a, "list_parts", new Dictionary<string, object?>());
                Assert.That(Text(after), Does.Not.Contain(part + " " + p.Type + " at (12, 34) mm"));
            }
            finally
            {
                Wait(Task.Run(async () =>
                {
                    await a.DisposeAsync();
                    await b.DisposeAsync();
                    return 0;
                }));
                w.Close();
            }
            // closing the window stops the server
            Assert.That(w.McpPort, Is.EqualTo(0));
            Assert.That(w.McpTools, Is.Null);
        }

        [AvaloniaTest]
        public void SecondWindow_OnATakenPort_SaysSo_AndDoesNotServe()
        {
            MainWindow first = new() { Width = 800, Height = 600 };
            first.Show();
            Assert.That(first.StartMcp(0), Is.Null, first.McpProblem);
            MainWindow second = new() { Width = 800, Height = 600 };
            second.Show();
            try
            {
                string? why = second.StartMcp(first.McpPort);
                Assert.That(why, Does.Contain("already in use"));
                Assert.That(why, Does.Contain(first.McpPort.ToString(System.Globalization.CultureInfo.InvariantCulture)));
                Assert.That(second.StatusText.Text, Is.EqualTo(why));
                // no other port was picked
                Assert.That(second.McpPort, Is.EqualTo(0));
                Assert.That(second.McpTools, Is.Null);
                // the first window still serves
                McpClient c = Connect(first.McpPort);
                Assert.That(Text(Call(c, "window_list", new Dictionary<string, object?>())), Does.Contain("window=" + Environment.ProcessId));
                Wait(Task.Run(async () =>
                {
                    await c.DisposeAsync();
                    return 0;
                }));
                // the warning is in the window's state too
                second.RefreshState();
                Assert.That(second.State.SelectionAnswer(), Does.Contain("already in use"));
            }
            finally
            {
                second.Close();
                first.Close();
            }
        }
    }
}
