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
    /// tools open the next card in the window and start the review over the window link, the
    /// person's keys set verdicts, an MCP verdict for the same card goes into the window, the MCP
    /// server cannot save the window's card, the window saves, and review_finish exports and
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
            string from = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10");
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
            string prefix = "retroschematic-test-" + Guid.NewGuid().ToString("N") + "-";
            string card = Path.Combine(_root, "src", "sheets", "nord-10", "1001-main-arithmetic.rsc");
            MainWindow w = new() { Width = 1400, Height = 900 };
            w.Show();
            w.StartLink(prefix + "1");
            SheetTools t = new(TestContext.CurrentContext.TestDirectory)
            {
                WindowClient = new WindowLinkClient(prefix),
                ReviewSrcFolder = Path.Combine(_root, "src"),
                ReviewWorkFolder = Path.Combine(_root, "work"),
            };
            try
            {
                // prompt 1: the next card opens in the window with the chip review on
                string progress = Wait(Task.Run(() => t.ReviewProgressTool()));
                Assert.That(progress, Does.Contain("next card: nord-10/1001-main-arithmetic.rsc"));
                string opened = Wait(Task.Run(() => t.ReviewOpenNext("chip")));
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

                // an MCP verdict on the same card goes into the window, not into a second copy
                t.OpenSheet(card);
                string set = Wait(Task.Run(() => t.SetReviewBox(3, "fixed", "too narrow", 10, 20, 100, 200)));
                Assert.That(set, Does.Contain("verdict was made there"));
                Assert.That(w.Session.Editor.Root.ReviewBoxes[2].State, Is.EqualTo(ReviewState.Fixed));
                Assert.That(w.Session.Editor.Root.ReviewBoxes[2].Comment, Is.EqualTo("too narrow"));
                // and the MCP server may not save the window's card
                McpException refused = Assert.Throws<McpException>(() => Wait(Task.Run(() => t.SaveSheet())))!;
                Assert.That(refused.Message, Does.Contain("use window_save"));
                // nor may another card be opened over the unsaved verdicts
                Assert.That(Assert.Throws<McpException>(() => Wait(Task.Run(() => t.WindowOpenCard(card))))!.Message, Does.Contain("unsaved changes"));

                // prompt 2: finish saves through the window, exports and names the next card
                string done = Wait(Task.Run(() => t.ReviewFinish(null, 0)));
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
                string state = Wait(Task.Run(() => t.WindowReviewState()));
                Assert.That(state, Does.Contain("unsaved changes: no"));
                Assert.That(state, Does.Contain("review: on"));
                string gates = Wait(Task.Run(() => t.WindowReviewKind("gate")));
                Assert.That(gates, Does.Contain("kind shown: gate"));
                string picked = Wait(Task.Run(() => t.WindowReviewPick("5")));
                Assert.That(w.ReviewPickedBox, Is.EqualTo(5));
                Assert.That(picked, Does.Contain("Box 5"));
                string page = Wait(Task.Run(() => t.WindowShowOriginal(1)));
                Assert.That(page, Does.Contain("original page 1"));
                Assert.That(Assert.Throws<McpException>(() => Wait(Task.Run(() => t.WindowShowOriginal(9))))!.Message, Does.Contain("from 1 to"));
            }
            finally
            {
                w.Close();
            }
        }
    }
}
