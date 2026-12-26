//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Diagnostics;
using System.IO;
using System.Threading.Tasks;
using Avalonia.Headless;
using Avalonia.Headless.NUnit;
using Avalonia.Input;
using Avalonia.Threading;
using ModelContextProtocol;
using NUnit.Framework;
using RetroSchematic.Mcp;
using RetroSchematic.Model;

namespace RetroSchematic.Desktop.Tests
{
    /// <summary>
    /// The whole review step of docs/manual-verify.md against a real (headless) window: the MCP
    /// tools (as the window program serves them) open the next card in the window and start the
    /// review, the person's keys set verdicts, an MCP verdict for the same card goes into the
    /// window, the window saves, and review_finish exports and
    /// names the next card.
    /// </summary>
    [TestFixture]
    public class ReviewControlWindowTests
    {
        private string _root = "";

        [SetUp]
        public void SetUp()
        {
            _root = Path.Combine(TestContext.CurrentContext.WorkDirectory, "review-control-" + Guid.NewGuid().ToString("N"));
            // the two cards as they were before anybody checked their boxes (tests/fixtures/review): the
            // library's own cards are checked further all the time, and "next card: 1001" would not hold
            string from = Path.Combine(TestContext.CurrentContext.TestDirectory, "fixtures", "review", "nord-10");
            string to = Path.Combine(_root, "src", "sheets", "nord-10");
            string[] cards = { "1001-main-arithmetic", "1002-registers" };
            for (int i = 0; i < cards.Length; i++)
            {
                Directory.CreateDirectory(Path.Combine(to, cards[i] + "-files", "sources"));
                File.Copy(Path.Combine(from, cards[i] + ".rsc"), Path.Combine(to, cards[i] + ".rsc"));
                string[] pics = Directory.GetFiles(Path.Combine(from, cards[i] + "-files", "sources"));
                for (int k = 0; k < pics.Length; k++)
                    File.Copy(pics[k], Path.Combine(to, cards[i] + "-files", "sources", Path.GetFileName(pics[k])));
            }
        }

        [TearDown]
        public void TearDown()
        {
            if (Directory.Exists(_root))
                Directory.Delete(_root, true);
        }

        // the window answers on this test's thread: run its jobs until the MCP call is done
        private static T Wait<T>(Task<T> task)
        {
            Stopwatch sw = Stopwatch.StartNew();
            while (!task.IsCompleted && sw.ElapsedMilliseconds < 20000)
                Dispatcher.UIThread.RunJobs();
            Assert.That(task.IsCompleted, Is.True, "no answer within 20 s");
            return task.GetAwaiter().GetResult();
        }

        [AvaloniaTest]
        public void ReviewStep_FromOpenToFinish_ThroughTheWindow()
        {
            string card = Path.Combine(_root, "src", "sheets", "nord-10", "1001-main-arithmetic.rsc");
            MainWindow w = new() { Width = 1400, Height = 900 };
            w.Show();
            // the tools as the window program serves them: on the window's own sheet
            SheetTools t = new(TestContext.CurrentContext.TestDirectory)
            {
                Window = w,
                ReviewSrcFolder = Path.Combine(_root, "src"),
                ReviewWorkFolder = Path.Combine(_root, "work"),
            };
            try
            {
                // prompt 1: the next card opens in the window with the chip review on
                string progress = Wait(t.ReviewProgressTool());
                Assert.That(progress, Does.Contain("next card: nord-10/1001-main-arithmetic.rsc"));
                string opened = Wait(t.ReviewOpenNext("chip"));
                Assert.That(opened, Does.Contain("Next card: nord-10/1001-main-arithmetic.rsc"));
                Assert.That(w.Session!.SheetPath, Is.EqualTo(card));
                Assert.That(w.ReviewOn, Is.True);
                Assert.That(w.ReviewPickedBox, Is.GreaterThan(0));
                Assert.That(w.Session.Editor.Root.ReviewBoxes![w.ReviewPickedBox - 1].Kind, Is.EqualTo("chip"));
                Assert.That(opened, Does.Contain("kind shown: chip"));

                // the person: A accepts the box picked and moves on, R rejects the next
                int first = w.ReviewPickedBox;
                w.KeyPressQwerty(PhysicalKey.A, RawInputModifiers.None);
                Dispatcher.UIThread.RunJobs();
                Assert.That(w.Session.Editor.Root.ReviewBoxes[first - 1].State, Is.EqualTo(ReviewState.Accepted));
                int second = w.ReviewPickedBox;
                Assert.That(second, Is.Not.EqualTo(first));
                w.KeyPressQwerty(PhysicalKey.R, RawInputModifiers.None);
                Dispatcher.UIThread.RunJobs();
                Assert.That(w.Session.Editor.Root.ReviewBoxes[second - 1].State, Is.EqualTo(ReviewState.Rejected));

                // an MCP verdict on the same card goes into the window: the tools work on the
                // window's sheet (picked up before each call, as the server does)
                t.BeforeToolCall();
                Assert.That(ReferenceEquals(t.Editor, w.Session.Editor), Is.True);
                string set = t.SetReviewBox(3, "fixed", "too narrow", 10, 20, 100, 200);
                Assert.That(set, Does.Contain("verdict was made there"));
                Assert.That(w.Session.Editor.Root.ReviewBoxes[2].State, Is.EqualTo(ReviewState.Fixed));
                Assert.That(w.Session.Editor.Root.ReviewBoxes[2].Comment, Is.EqualTo("too narrow"));
                // the check came through the MCP tool, so the window marks the box as an AI session's;
                // the verdict clicked in the window above carries no mark (owner's decision 2026-12-26)
                Assert.That(w.Session.Editor.Root.ReviewBoxes[2].CheckedBy, Does.StartWith("an AI session, 20"));
                Assert.That(w.Session.Editor.Root.ReviewBoxes[second - 1].CheckedBy, Is.Null);
                // another card may not be opened over the unsaved verdicts, by either open tool
                Assert.That(Assert.Throws<McpException>(() => Wait(t.WindowOpenCard(card)))!.Message, Does.Contain("unsaved changes"));
                Assert.That(Assert.Throws<McpException>(() => t.OpenSheet(card))!.Message, Does.Contain("unsaved changes"));

                // prompt 2: finish saves through the window, exports and names the next card
                string done = Wait(t.ReviewFinish(null, 0));
                Assert.That(done, Does.Contain("Saved " + card + " in the window."));
                Assert.That(done, Does.Contain("No training (iterations 0)."));
                Assert.That(done, Does.Contain("Next card: nord-10/1001-main-arithmetic.rsc"));
                Assert.That(w.Session.Editor.Modified, Is.False);
                Netlist onDisk = NetlistReader.ReadFile(card);
                Assert.That(onDisk.ReviewBoxes![first - 1].State, Is.EqualTo(ReviewState.Accepted));
                Assert.That(onDisk.ReviewBoxes[second - 1].State, Is.EqualTo(ReviewState.Rejected));
                Assert.That(onDisk.ReviewBoxes[2].State, Is.EqualTo(ReviewState.Fixed));
                Assert.That(onDisk.ReviewBoxes[2].Width, Is.EqualTo(100));

                // the state answer and the other control topics
                string state = Wait(t.WindowReviewState());
                Assert.That(state, Does.Contain("unsaved changes: no"));
                Assert.That(state, Does.Contain("review: on"));
                string gates = Wait(t.WindowReviewKind("gate"));
                Assert.That(gates, Does.Contain("kind shown: gate"));
                string picked = Wait(t.WindowReviewPick("5"));
                Assert.That(w.ReviewPickedBox, Is.EqualTo(5));
                Assert.That(picked, Does.Contain("Box 5"));
                string page = Wait(t.WindowShowOriginal(1));
                Assert.That(page, Does.Contain("original page 1"));
                Assert.That(Assert.Throws<McpException>(() => Wait(t.WindowShowOriginal(9)))!.Message, Does.Contain("from 1 to"));
            }
            finally
            {
                w.Close();
            }
        }
    }
}
