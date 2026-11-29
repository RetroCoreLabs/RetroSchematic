//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Threading.Tasks;
using ModelContextProtocol;
using ModelContextProtocol.Protocol;
using NUnit.Framework;
using RetroSchematic.Mcp;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The window link without a window: the pipe round trip with a stand-in answerer, the list of
    /// windows, the state text, and the MCP window_* tools. Each test uses its own pipe names, so
    /// a real window running on the same computer is never seen.
    /// </summary>
    [TestFixture]
    public class WindowLinkTests
    {
        private static readonly byte[] Png = { 0x89, (byte)'P', (byte)'N', (byte)'G', 13, 10, 26, 10, 1, 2, 3 };

        private static string NewPrefix() => "retroschematic-test-" + Guid.NewGuid().ToString("N") + "-";

        private static Task<WindowLinkReply> Answerer(string topic, string argument)
        {
            if (topic == WindowTopics.Picture)
                return Task.FromResult(WindowLinkReply.FromPng(Png));
            if (topic == WindowTopics.Hello)
                return Task.FromResult(WindowLinkReply.FromText("stand-in window"));
            if (topic == "boom")
                throw new InvalidOperationException("broken on purpose");
            if (topic == "unknown")
                return Task.FromResult(WindowLinkReply.FromError("No topic called unknown."));
            return Task.FromResult(WindowLinkReply.FromText("topic=" + topic + " argument=" + argument));
        }

        [Test]
        public async Task RoundTrip_CarriesTopicArgumentTextAndPicture()
        {
            string prefix = NewPrefix();
            using WindowLinkServer server = new(prefix + "1", Answerer);
            server.Start();
            WindowLinkClient client = new(prefix);

            WindowLinkReply text = await client.AskAsync(prefix + "1", "view", "øæå 42", 5000);
            Assert.That(text.Kind, Is.EqualTo(WindowLinkReplyKind.Text));
            Assert.That(text.Text, Is.EqualTo("topic=view argument=øæå 42"));

            WindowLinkReply pic = await client.AskAsync(prefix + "1", WindowTopics.Picture, "", 5000);
            Assert.That(pic.Kind, Is.EqualTo(WindowLinkReplyKind.Png));
            Assert.That(pic.Data, Is.EqualTo(Png));

            WindowLinkReply refused = await client.AskAsync(prefix + "1", "unknown", "", 5000);
            Assert.That(refused.Kind, Is.EqualTo(WindowLinkReplyKind.Error));

            // a fault inside the answerer comes back said, and the server goes on answering
            WindowLinkReply fault = await client.AskAsync(prefix + "1", "boom", "", 5000);
            Assert.That(fault.Kind, Is.EqualTo(WindowLinkReplyKind.Error));
            Assert.That(fault.Text, Does.Contain("broken on purpose"));
            WindowLinkReply after = await client.AskAsync(prefix + "1", "selection", "", 5000);
            Assert.That(after.Text, Is.EqualTo("topic=selection argument="));
            Assert.That(server.Answered, Is.EqualTo(5));
        }

        [Test]
        public async Task ManyRequestsInARow_AreAllAnswered()
        {
            string prefix = NewPrefix();
            using WindowLinkServer server = new(prefix + "1", Answerer);
            server.Start();
            WindowLinkClient client = new(prefix);
            for (int i = 0; i < 20; i++)
            {
                WindowLinkReply r = await client.AskAsync(prefix + "1", "n", i.ToString(System.Globalization.CultureInfo.InvariantCulture), 5000);
                Assert.That(r.Text, Is.EqualTo("topic=n argument=" + i.ToString(System.Globalization.CultureInfo.InvariantCulture)));
            }
        }

        [Test]
        public void ListWindows_SeesRunningServers_AndForgetsStoppedOnes()
        {
            string prefix = NewPrefix();
            WindowLinkClient client = new(prefix);
            Assert.That(client.ListWindows(), Is.Empty);
            WindowLinkServer a = new(prefix + "11", Answerer);
            WindowLinkServer b = new(prefix + "22", Answerer);
            a.Start();
            b.Start();
            List<string> both = client.ListWindows();
            Assert.That(both, Is.EqualTo(new[] { prefix + "11", prefix + "22" }));
            a.Dispose();
            Assert.That(client.ListWindows(), Is.EqualTo(new[] { prefix + "22" }));
            b.Dispose();
            Assert.That(client.ListWindows(), Is.Empty);
        }

        [Test]
        public void AskingAWindowThatIsNotThere_TimesOut()
        {
            WindowLinkClient client = new(NewPrefix());
            Assert.ThrowsAsync<TimeoutException>(async () => await client.AskAsync(client.Prefix + "none", "view", "", 200));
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
            SheetTools t = new(TestContext.CurrentContext.TestDirectory) { WindowClient = new WindowLinkClient(NewPrefix()) };
            McpException? ex = Assert.ThrowsAsync<McpException>(async () => await t.WindowView());
            Assert.That(ex!.Message, Does.Contain("No RetroSchematic window is running"));
            Assert.That(t.WindowList().Result, Does.Contain("No RetroSchematic window is running"));
        }

        [Test]
        public async Task McpTools_AskTheOneWindow_AndRefuseToGuessAmongSeveral()
        {
            string prefix = NewPrefix();
            SheetTools t = new(TestContext.CurrentContext.TestDirectory) { WindowClient = new WindowLinkClient(prefix) };
            using WindowLinkServer a = new(prefix + "101", Answerer);
            a.Start();
            Assert.That(await t.WindowView(), Is.EqualTo("topic=view argument="));
            Assert.That(await t.WindowSelection(), Is.EqualTo("topic=selection argument="));
            Assert.That(await t.WindowProblems(), Is.EqualTo("topic=problems argument="));
            Assert.That(await t.WindowTopicsTool(), Is.EqualTo("topic=topics argument="));

            CallToolResult pic = await t.WindowPicture(maxWidth: 300);
            Assert.That(pic.Content.Count, Is.EqualTo(2));
            ImageContentBlock img = (ImageContentBlock)pic.Content[1];
            Assert.That(img.MimeType, Is.EqualTo("image/png"));
            Assert.That(img.DecodedData.ToArray(), Is.EqualTo(Png));

            using WindowLinkServer b = new(prefix + "202", Answerer);
            b.Start();
            McpException? several = Assert.ThrowsAsync<McpException>(async () => await t.WindowView());
            Assert.That(several!.Message, Does.Contain("2 windows are running: 101, 202"));
            Assert.That(await t.WindowView("202"), Is.EqualTo("topic=view argument="));
            string list = await t.WindowList();
            Assert.That(list, Does.Contain("window=101: stand-in window"));
            Assert.That(list, Does.Contain("window=202: stand-in window"));
            McpException? none = Assert.ThrowsAsync<McpException>(async () => await t.WindowView("999"));
            Assert.That(none!.Message, Does.Contain("No window 999"));
        }
    }
}
