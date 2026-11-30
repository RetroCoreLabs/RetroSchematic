//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.IO;
using Avalonia.Headless.NUnit;
using Avalonia.Threading;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Desktop.Tests
{
    /// <summary>
    /// The window topics with a real (headless) window: the state follows the view and each topic
    /// answers from what is shown (the MCP window tools ask these, see McpInWindowTests).
    /// </summary>
    [TestFixture]
    public class WindowTopicsWindowTests
    {
        private static readonly string Sheet = Path.Combine(TestContext.CurrentContext.TestDirectory,
            "sheets", "nord-10", "1050-sync-modem-buffer.rsc");

        [AvaloniaTest]
        public void State_FollowsTheView_WithoutBeingAsked()
        {
            MainWindow w = new() { Width = 1400, Height = 900 };
            w.Show();
            // the MCP server hooks the state; port 0: a free port, never a running window's
            Assert.That(w.StartMcp(0), Is.Null);
            try
            {
                Assert.That(w.State.CardFile, Is.EqualTo(""));
                w.OpenSheet(Sheet);
                // opening changes the status bar, which queues one refresh
                Dispatcher.UIThread.RunJobs();
                Assert.That(w.State.CardFile, Is.EqualTo(Sheet));
                Assert.That(w.State.View, Is.EqualTo(MainWindow.ViewDrawing));
                Assert.That(w.State.Status, Does.Contain("62 parts"));
                long before = w.State.Version;
                w.ShowView(MainWindow.ViewOriginal);
                w.RefreshState();
                Assert.That(w.State.View, Is.EqualTo(MainWindow.ViewOriginal));
                Assert.That(w.State.ViewText, Does.StartWith("original page 1 of"));
                Assert.That(w.State.Version, Is.GreaterThan(before));
            }
            finally
            {
                w.StopMcp();
                w.Close();
            }
        }

        [AvaloniaTest]
        public void Topics_AnswerFromWhatIsShown()
        {
            MainWindow w = new() { Width = 1400, Height = 900 };
            w.Show();
            w.OpenSheet(Sheet);
            Assert.That(w.Answer(WindowTopics.Topics, "").Text, Does.Contain("picture:"));
            string view = w.Answer(WindowTopics.View, "").Text;
            Assert.That(view, Does.Contain("card file: " + Sheet));
            Assert.That(view, Does.Contain("view: drawing - our drawing"));
            Assert.That(view, Does.Contain("edit mode: off (read-only)"));
            Assert.That(view, Does.Contain("Show pin numbers: on"));
            Assert.That(view, Does.Contain("simulation: off"));

            w.Session!.Select("part:" + w.Session.Netlist.Parts[0].Ref);
            string sel = w.Answer(WindowTopics.Selection, "").Text;
            Assert.That(sel, Does.Contain("picked: part:" + w.Session.Netlist.Parts[0].Ref));
            Assert.That(sel, Does.Contain("details panel:"));

            string problems = w.Answer(WindowTopics.Problems, "").Text;
            Assert.That(problems, Does.Contain("sheet check"));
            Assert.That(problems, Does.Contain("drawing warnings for what is shown"));

            WindowReply unknown = w.Answer("nonsense", "");
            Assert.That(unknown.Kind, Is.EqualTo(WindowReplyKind.Error));
            w.Close();
        }

        [AvaloniaTest]
        public void Picture_IsAPngOfTheDrawingArea()
        {
            MainWindow w = new() { Width = 1400, Height = 900 };
            w.Show();
            w.OpenSheet(Sheet);
            Dispatcher.UIThread.RunJobs();
            WindowReply full = w.Answer(WindowTopics.Picture, "");
            Assert.That(full.Kind, Is.EqualTo(WindowReplyKind.Png), full.Text);
            Assert.That(full.Data[0], Is.EqualTo(0x89));
            Assert.That(full.Data[1], Is.EqualTo((byte)'P'));
            // the width from the PNG header (bytes 16-19, high byte first)
            int width = (full.Data[16] << 24) | (full.Data[17] << 16) | (full.Data[18] << 8) | full.Data[19];
            Assert.That(width, Is.GreaterThan(300).And.LessThan(1400));
            WindowReply small = w.Answer(WindowTopics.Picture, "200");
            int smallWidth = (small.Data[16] << 24) | (small.Data[17] << 16) | (small.Data[18] << 8) | small.Data[19];
            Assert.That(smallWidth, Is.LessThanOrEqualTo(200).And.GreaterThan(150));
            Assert.That(w.Answer(WindowTopics.Picture, "abc").Kind, Is.EqualTo(WindowReplyKind.Error));
            w.Close();
        }
    }
}
