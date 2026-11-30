//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Threading.Tasks;
using ModelContextProtocol;
using ModelContextProtocol.Protocol;
using NUnit.Framework;
using RetroSchematic.Mcp;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The MCP window tools without a real window: the state text, the tools with no window, and
    /// the tools asking a stand-in window host (the window program hosts the server and answers in
    /// its own process).
    /// </summary>
    [TestFixture]
    public class WindowToolsTests
    {
        private static readonly byte[] Png = { 0x89, (byte)'P', (byte)'N', (byte)'G', 13, 10, 26, 10, 1, 2, 3 };

        /// <summary>
        /// The view answer has its own line for unsaved changes, and it follows the state both ways.
        /// </summary>
        [Test]
        public void ShownState_ViewAnswer_SaysWhetherThereAreUnsavedChanges()
        {
            ShownState s = new();
            Assert.That(s.ViewAnswer(), Does.Contain("unsaved changes: no\n"));
            s.Unsaved = true;
            Assert.That(s.ViewAnswer(), Does.Contain("unsaved changes: yes\n"));
            Assert.That(s.ViewAnswer(), Does.Not.Contain("settings:\n  unsaved"));
        }

        [Test]
        public void ShownState_Text_HasEveryFact()
        {
            ShownState s = new();
            s.BeginFill();
            s.CardFile = "x/2A50.rsc";
            s.View = "original";
            s.ViewText = "original page 2 of 3";
            s.Level = "U2/U5";
            s.Layout = "default";
            s.Symbols = "ND 1976";
            s.Zoom = 1.5;
            s.EditMode = true;
            s.Toggles.Add(new("Show pin numbers", true));
            s.Settings.Add(new("theme", "Dark"));
            s.Picked = "part:11D";
            s.PickedName = "11D 7402";
            s.Details = "11D 7402\npins ...";
            s.Status = "Saved";
            s.Warnings.Add("bus not known");
            s.EndFill();
            Assert.That(s.Version, Is.EqualTo(1));
            string view = s.ViewAnswer();
            Assert.That(view, Does.Contain("card file: x/2A50.rsc"));
            Assert.That(view, Does.Contain("view: original - original page 2 of 3"));
            Assert.That(view, Does.Contain("level: U2/U5"));
            Assert.That(view, Does.Contain("zoom: 1.5"));
            Assert.That(view, Does.Contain("edit mode: on"));
            Assert.That(view, Does.Contain("Show pin numbers: on"));
            Assert.That(view, Does.Contain("theme: Dark"));
            string sel = s.SelectionAnswer();
            Assert.That(sel, Does.Contain("picked: part:11D (11D 7402)"));
            Assert.That(sel, Does.Contain("status bar: Saved"));
            Assert.That(sel, Does.Contain("bus not known"));
            Assert.That(sel, Does.Contain("pins ..."));
            // filled again: the lists start empty
            s.BeginFill();
            s.EndFill();
            Assert.That(s.Toggles, Is.Empty);
            Assert.That(s.Version, Is.EqualTo(2));
        }

        [Test]
        public void McpTools_WithNoWindow_SaySo()
        {
            SheetTools t = new(TestContext.CurrentContext.TestDirectory);
            McpException? ex = Assert.ThrowsAsync<McpException>(async () => await t.WindowView());
            Assert.That(ex!.Message, Does.Contain("without a RetroSchematic window"));
            Assert.That(t.WindowList().Result, Does.Contain("without a RetroSchematic window"));
        }

        [Test]
        public async Task McpTools_AskTheHostWindow_AndRefuseAnotherNumber()
        {
            StandIn host = new();
            SheetTools t = new(TestContext.CurrentContext.TestDirectory) { Window = host };
            Assert.That(await t.WindowView(), Is.EqualTo("topic=view argument="));
            Assert.That(await t.WindowSelection(), Is.EqualTo("topic=selection argument="));
            Assert.That(await t.WindowProblems(), Is.EqualTo("topic=problems argument="));
            Assert.That(await t.WindowTopicsTool(), Is.EqualTo("topic=topics argument="));
            Assert.That(await t.WindowView("4242"), Is.EqualTo("topic=view argument="));

            CallToolResult pic = await t.WindowPicture(maxWidth: 300);
            Assert.That(pic.Content.Count, Is.EqualTo(2));
            ImageContentBlock img = (ImageContentBlock)pic.Content[1];
            Assert.That(img.MimeType, Is.EqualTo("image/png"));
            Assert.That(img.DecodedData.ToArray(), Is.EqualTo(Png));
            Assert.That(host.LastArgument, Is.EqualTo("300"));

            Assert.That(await t.WindowList(), Is.EqualTo("window=4242: stand-in window\n"));
            McpException? other = Assert.ThrowsAsync<McpException>(async () => await t.WindowView("999"));
            Assert.That(other!.Message, Does.Contain("No window 999 here"));
            McpException? refused = Assert.ThrowsAsync<McpException>(async () => await t.WindowReviewState());
            Assert.That(refused!.Message, Does.Contain("No topic called unknown"));
        }

        [Test]
        public void McpTools_WithAHost_OpenAndSaveThroughTheWindow()
        {
            StandIn host = new();
            SheetTools t = new(TestContext.CurrentContext.TestDirectory) { Window = host };
            string said = t.NewSheet("9X99", "made by MCP", "nd-100");
            Assert.That(said, Does.Contain("New sheet 9X99"));
            Assert.That(host.Editor, Is.Not.Null);
            Assert.That(ReferenceEquals(t.Editor, host.Editor), Is.True, "the tools change the window's editor, not a copy");
            Assert.That(host.Editor!.Root.Sheet.Id, Is.EqualTo("9X99"));
            // the person opens another sheet in the window: the next call works on that one
            host.Editor = new SheetEditor(SheetEditor.NewSheet("1A11", "picked in the window"), null);
            t.BeforeToolCall();
            Assert.That(ReferenceEquals(t.Editor, host.Editor), Is.True);
            Assert.That(t.ListParts(), Is.EqualTo("No parts."));
        }

        // a window host that answers every topic with its name and argument
        private sealed class StandIn : IWindowHost
        {
            public string LastArgument { get; private set; } = "";

            public int ProcessId => 4242;

            public SheetEditor? Editor { get; set; }

            public string? SheetPath { get; set; }

            public SheetEditor OpenSheet(string path, bool edit) => throw new InvalidOperationException("not used");

            public SheetEditor NewSheet(Netlist netlist)
            {
                Editor = new SheetEditor(netlist, null) { ReadOnly = false };
                SheetPath = null;
                return Editor;
            }

            public void SaveAs(string path) => SheetPath = path;

            public void AfterToolCall()
            {
            }

            public WindowReply Answer(string topic, string argument)
            {
                LastArgument = argument;
                if (topic == WindowTopics.Picture)
                    return WindowReply.FromPng(Png);
                if (topic == WindowTopics.Hello)
                    return WindowReply.FromText("stand-in window");
                if (topic == WindowTopics.ReviewState)
                    return WindowReply.FromError("No topic called unknown.");
                return WindowReply.FromText("topic=" + topic + " argument=" + argument);
            }
        }
    }
}