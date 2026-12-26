//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using System.Text.Json;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The box review round (docs/manual-verify.md): progress over the library, the fixed
    /// held-out pages, the training page format, and the save guard that keeps the window and
    /// the MCP server from writing over each other.
    /// </summary>
    [TestFixture]
    public class ReviewRoundTests
    {
        private string _root = "";

        private string Src => Path.Combine(_root, "src");

        private string Lib => Path.Combine(Src, "sheets");

        [SetUp]
        public void SetUp()
        {
            _root = Path.Combine(TestContext.CurrentContext.WorkDirectory, "review-round-" + Guid.NewGuid().ToString("N"));
            string from = Path.Combine(TestContext.CurrentContext.TestDirectory, "fixtures", "review", "nord-10");
            string to = Path.Combine(Lib, "nord-10");
            string[] cards = { "1001-main-arithmetic", "1002-registers" };
            for (int i = 0; i < cards.Length; i++)
            {
                Directory.CreateDirectory(Path.Combine(to, cards[i] + "-files", "sources"));
                File.Copy(Path.Combine(from, cards[i] + ".rsc"), Path.Combine(to, cards[i] + ".rsc"));
                // every file the card links (page pictures in sources/, board photos in photos/), or
                // saving the copy fails on a linked file that is not there
                string files = Path.Combine(from, cards[i] + "-files");
                string[] pics = Directory.GetFiles(files, "*", SearchOption.AllDirectories);
                for (int k = 0; k < pics.Length; k++)
                {
                    string target = Path.Combine(to, cards[i] + "-files", Path.GetRelativePath(files, pics[k]));
                    Directory.CreateDirectory(Path.GetDirectoryName(target)!);
                    File.Copy(pics[k], target);
                }
            }
        }

        [TearDown]
        public void TearDown()
        {
            if (Directory.Exists(_root))
                Directory.Delete(_root, true);
        }

        private string Card(string name) => Path.Combine(Lib, "nord-10", name + ".rsc");

        // sets every box of one kind on a card (or every box when kind is null) and saves
        private static void SetAll(string file, string? kind, ReviewState state, string? comment = null)
        {
            SheetEditor e = new(NetlistReader.ReadFile(file), null) { Files = SheetAttachments.Load(file), OpenedFile = file };
            List<ReviewBox> boxes = e.Root.ReviewBoxes!;
            for (int i = 0; i < boxes.Count; i++)
            {
                if (kind == null || boxes[i].Kind == kind)
                    e.SetReviewBox(i + 1, state, comment, null);
            }
            e.Save(file);
        }

        [Test]
        public void Progress_CountsEachState_AndTheNextCardSkipsFinishedOnes()
        {
            List<string> problems = new();
            List<ReviewCardCount> cards = ReviewProgress.Scan(Lib, problems);
            Assert.That(problems, Is.Empty);
            Assert.That(cards.Count, Is.EqualTo(2));
            Assert.That(cards[0].Key, Is.EqualTo("nord-10/1001-main-arithmetic.rsc"));
            Assert.That(cards[0].Chip[0], Is.EqualTo(30));
            Assert.That(cards[0].Gate[0], Is.EqualTo(14));
            Assert.That(ReviewProgress.Next(cards)!.Key, Is.EqualTo(cards[0].Key));

            SetAll(Card("1001-main-arithmetic"), null, ReviewState.Accepted);
            cards = ReviewProgress.Scan(Lib, problems);
            Assert.That(cards[0].Finished, Is.True);
            Assert.That(cards[0].Chip[(int)ReviewState.Accepted], Is.EqualTo(30));
            Assert.That(ReviewProgress.Next(cards)!.Key, Is.EqualTo("nord-10/1002-registers.rsc"));
            string report = ReviewProgress.Report(cards, true);
            Assert.That(report, Does.Contain("0 fixed, 0 added"));
            Assert.That(report, Does.Contain("2 card(s) with boxes: 1 finished, 0 started, 1 not started."));
            Assert.That(report, Does.Contain("next card: nord-10/1002-registers.rsc"));

            SetAll(Card("1002-registers"), null, ReviewState.Rejected);
            Assert.That(ReviewProgress.Next(ReviewProgress.Scan(Lib, problems)), Is.Null);
        }

        [Test]
        public void HeldOut_IsDecidedOnce_AndAStoredDecisionNeverChanges()
        {
            string file = Path.Combine(_root, "heldout.json");
            ReviewHeldOut h = ReviewHeldOut.Load(file);
            // the test page 2A50 is always held out
            Assert.That(h.IsHeldOut("nord-10/1050-sync-modem-buffer.rsc", 1, "2A50"), Is.True);
            bool[] first = new bool[40];
            for (int i = 0; i < first.Length; i++)
                first[i] = h.IsHeldOut("nord-10/card" + i + ".rsc", 1, "X");
            h.Save();
            ReviewHeldOut again = ReviewHeldOut.Load(file);
            Assert.That(again.Count, Is.EqualTo(41));
            for (int i = 0; i < first.Length; i++)
                Assert.That(again.IsHeldOut("nord-10/card" + i + ".rsc", 1, "X"), Is.EqualTo(first[i]));

            // a stored decision wins over the rule: it is never changed afterwards
            File.WriteAllText(file, "{ \"rule\": \"x\", \"pages\": [ { \"page\": \"nord-10/1050-sync-modem-buffer.rsc#1\", \"heldOut\": false } ] }");
            Assert.That(ReviewHeldOut.Load(file).IsHeldOut("nord-10/1050-sync-modem-buffer.rsc", 1, "2A50"), Is.False);
        }

        [Test]
        public void HeldOut_TheStoredFileOfTheRepository_FollowsItsRule()
        {
            // src/tests/RetroSchematic.Tests/bin/Debug/net11.0 -> src
            string src = Path.GetFullPath(Path.Combine(TestContext.CurrentContext.TestDirectory, "..", "..", "..", "..", ".."));
            string file = Path.Combine(src, "tools", "recognition", "data", "review-heldout.json");
            Assert.That(File.Exists(file), Is.True, file);
            using JsonDocument d = JsonDocument.Parse(File.ReadAllText(file));
            JsonElement pages = d.RootElement.GetProperty("pages");
            // 245 pages when the list was made (2026-11-30). The first training round run on a
            // machine that had the cards imported after that day (round R001, 2026-12-26) wrote
            // their 98 pages into the list by the same rule, 6 of them held out: 343 and 34.
            // No earlier line changed; the loop below proves every line still follows the rule.
            Assert.That(pages.GetArrayLength(), Is.EqualTo(343));
            ReviewHeldOut fresh = ReviewHeldOut.Load(Path.Combine(_root, "none.json"));
            int held = 0;
            for (int i = 0; i < pages.GetArrayLength(); i++)
            {
                string key = pages[i].GetProperty("page").GetString()!;
                int cut = key.LastIndexOf('#');
                string sheet = key.Contains("1050-sync-modem-buffer", StringComparison.Ordinal) ? "2A50" : "";
                bool stored = pages[i].GetProperty("heldOut").GetBoolean();
                Assert.That(fresh.IsHeldOut(key.Substring(0, cut), int.Parse(key.Substring(cut + 1), System.Globalization.CultureInfo.InvariantCulture), sheet), Is.EqualTo(stored), key);
                if (stored)
                    held++;
            }
            Assert.That(held, Is.EqualTo(34));
        }

        [Test]
        public void Export_WritesThePictureAndTheDetectorForm_OnlyForKindsFullyChecked()
        {
            // 1001: chips all accepted, gates still open -> only chip is labelled
            SetAll(Card("1001-main-arithmetic"), ReviewBoxes.KindChip, ReviewState.Accepted);
            // 1002: everything checked; gates rejected but one gate accepted with its kind put right
            SetAll(Card("1002-registers"), ReviewBoxes.KindChip, ReviewState.Accepted);
            SetAll(Card("1002-registers"), ReviewBoxes.KindGate, ReviewState.Rejected);
            string f2 = Card("1002-registers");
            SheetEditor e = new(NetlistReader.ReadFile(f2), null) { Files = SheetAttachments.Load(f2), OpenedFile = f2 };
            int gate = 0;
            for (int i = 0; i < e.Root.ReviewBoxes!.Count; i++)
            {
                if (e.Root.ReviewBoxes[i].Kind == ReviewBoxes.KindGate)
                {
                    gate = i + 1;
                    break;
                }
            }
            Assert.That(gate, Is.GreaterThan(0));
            e.SetReviewBox(gate, ReviewState.Accepted, "kind: nor", null);
            // its position code and chip type as the person left them go into the export
            e.Root.ReviewBoxes[gate - 1].Code = "7B";
            e.Root.ReviewBoxes[gate - 1].Type = "7402";
            // a gate the finder missed, drawn by hand: one more thing to find
            e.AddDrawnReviewBox(1, ReviewBoxes.KindGate, "kind: nor", new ReviewRect { X = 11, Y = 12, Width = 33, Height = 44 });
            e.Save(f2);

            ReviewHeldOut h = ReviewHeldOut.Load(Path.Combine(_root, "heldout.json"));
            List<string> problems = new();
            string train = Path.Combine(_root, "train"), held = Path.Combine(_root, "held");
            ReviewExportResult r = ReviewExport.Run(ReviewProgress.Scan(Lib, problems), h, train, held);
            Assert.That(r.TrainPages + r.HeldOutPages, Is.EqualTo(2));
            Assert.That(File.Exists(Path.Combine(_root, "heldout.json")), Is.True);

            // 1001 page 1 is a held-out page by the rule, 1002 page 1 a training page
            bool h1 = h.IsHeldOut("nord-10/1001-main-arithmetic.rsc", 1, "2A01");
            string p1 = Path.Combine(h1 ? held : train, "1001-main-arithmetic-s1");
            Assert.That(File.Exists(p1 + ".png"), Is.True);
            using (JsonDocument d = JsonDocument.Parse(File.ReadAllText(p1 + ".json")))
            {
                JsonElement root = d.RootElement;
                Assert.That(root.GetProperty("labelled").GetArrayLength(), Is.EqualTo(1));
                Assert.That(root.GetProperty("labelled")[0].GetString(), Is.EqualTo("chip"));
                Assert.That(root.GetProperty("objects").GetArrayLength(), Is.EqualTo(30));
                JsonElement o = root.GetProperty("objects")[0];
                Assert.That(o.GetProperty("cls").GetString(), Is.EqualTo("chip"));
                Assert.That(o.GetProperty("box").GetArrayLength(), Is.EqualTo(4));
                Assert.That(root.GetProperty("heldOut").GetBoolean(), Is.EqualTo(h1));
            }
            bool h2 = h.IsHeldOut("nord-10/1002-registers.rsc", 1, "2A02");
            string p2 = Path.Combine(h2 ? held : train, "1002-registers-s1");
            using (JsonDocument d = JsonDocument.Parse(File.ReadAllText(p2 + ".json")))
            {
                JsonElement root = d.RootElement;
                // chips and gates as set above; the pin number and code boxes of 1002 page 1 are all
                // settled (by the owner where the readers asked, else the two readers agreed), so
                // the page is labelled for those as well
                Assert.That(root.GetProperty("labelled").GetRawText(), Is.EqualTo("[\"chip\", \"gate\", \"pinnum\", \"poscode\"]"));
                int pins = 0;
                int pinsByPerson = 0;
                JsonElement all = root.GetProperty("objects");
                for (int i = 0; i < all.GetArrayLength(); i++)
                {
                    if (all[i].GetProperty("cls").GetString() != "pinnum")
                        continue;
                    pins++;
                    Assert.That(ReviewBoxes.IsTextOf(ReviewBoxes.KindPin, all[i].GetProperty("text").GetString()), Is.True, all[i].GetRawText());
                    if (all[i].GetProperty("textBy").GetString() == "person")
                        pinsByPerson++;
                }
                Assert.That(pins, Is.EqualTo(404));
                Assert.That(pinsByPerson, Is.EqualTo(72));
                int gates = 0;
                JsonElement objs = root.GetProperty("objects");
                for (int i = 0; i < objs.GetArrayLength(); i++)
                {
                    if (objs[i].GetProperty("cls").GetString() == "gate")
                    {
                        gates++;
                        Assert.That(objs[i].GetProperty("kind").GetString(), Is.EqualTo("nor"));
                    }
                }
                Assert.That(gates, Is.EqualTo(2), "the accepted gate and the added one");
                Assert.That(objs.GetRawText(), Does.Contain("\"code\": \"7B\", \"type\": \"7402\""));
                Assert.That(objs.GetRawText(), Does.Contain("[11, 12, 33, 44]"));
                Assert.That(root.GetProperty("rejected").GetArrayLength(), Is.GreaterThan(0));
            }

            // one chip box of 1002 marked as checked by an AI session: the normal export takes the
            // page as before; an export of a person's checks only leaves the page's chips out
            // (owner's decision 2026-12-26: such a check counts, and can be left out)
            SheetEditor ai = new(NetlistReader.ReadFile(f2), null) { Files = SheetAttachments.Load(f2), OpenedFile = f2 };
            int chip = ai.Root.ReviewBoxes!.FindIndex(b => b.Kind == ReviewBoxes.KindChip && b.Source == 1) + 1;
            ai.SetReviewBox(chip, ReviewState.Accepted, null, null, checkedBy: ReviewBoxes.ByAiSession);
            Assert.That(ai.Root.ReviewBoxes[chip - 1].CheckedBy, Does.StartWith("an AI session, 20"));
            ai.Save(f2);
            ReviewExport.Run(ReviewProgress.Scan(Lib, problems), h, train, held);
            using (JsonDocument d = JsonDocument.Parse(File.ReadAllText(p2 + ".json")))
                Assert.That(d.RootElement.GetProperty("labelled").GetRawText(), Is.EqualTo("[\"chip\", \"gate\", \"pinnum\", \"poscode\"]"));
            ReviewExport.Run(ReviewProgress.Scan(Lib, problems), h, train, held, personOnly: true);
            using (JsonDocument d = JsonDocument.Parse(File.ReadAllText(p2 + ".json")))
                Assert.That(d.RootElement.GetProperty("labelled").GetRawText(), Is.EqualTo("[\"gate\", \"pinnum\", \"poscode\"]"));

            // a verdict taken back is gone from the next export
            SetAll(Card("1002-registers"), null, ReviewState.NotChecked);
            ReviewExport.Run(ReviewProgress.Scan(Lib, problems), h, train, held);
            Assert.That(File.Exists(p2 + ".json"), Is.False);
        }

        [Test]
        public void GateKind_ComesFromTheCommentFirst_ElseTheFinder()
        {
            Assert.That(ReviewExport.GateKind(new ReviewBox { Kind = "gate", Gate = "nand" }), Is.EqualTo("nand"));
            Assert.That(ReviewExport.GateKind(new ReviewBox { Kind = "gate", Gate = "and-or-invert" }), Is.EqualTo("aoi"));
            Assert.That(ReviewExport.GateKind(new ReviewBox { Kind = "gate", Gate = "nand", Comment = "box ok, kind: NOR" }), Is.EqualTo("nor"));
            Assert.That(ReviewExport.GateKind(new ReviewBox { Kind = "gate", Gate = "nand", Comment = "kind: flipflop" }), Is.Null);
        }

        [Test]
        public void Save_IsRefused_WhenAnotherProgramSavedTheFileSinceItWasRead()
        {
            string f = Card("1001-main-arithmetic");
            SheetEditor window = new(NetlistReader.ReadFile(f), null) { Files = SheetAttachments.Load(f), OpenedFile = f, ReadOnly = false };
            SheetEditor mcp = new(NetlistReader.ReadFile(f), null) { Files = SheetAttachments.Load(f), OpenedFile = f };
            window.SetReviewBox(1, ReviewState.Accepted, null, null);
            window.Save(f);
            mcp.SetReviewBox(2, ReviewState.Rejected, null, null);
            SheetEditException ex = Assert.Throws<SheetEditException>(() => mcp.Save(f))!;
            Assert.That(ex.Message, Does.Contain("was saved by another program"));
            // the window's verdict is still on disk, the refused one is not
            Netlist n = NetlistReader.ReadFile(f);
            Assert.That(n.ReviewBoxes![0].State, Is.EqualTo(ReviewState.Accepted));
            Assert.That(n.ReviewBoxes[1].State, Is.EqualTo(ReviewState.NotChecked));
            // the window may save again (its copy is the one on disk), and an undo does not break that
            window.SetReviewBox(3, ReviewState.Accepted, null, null);
            window.Undo();
            window.SetReviewBox(3, ReviewState.Rejected, null, null);
            window.Save(f);
            Assert.That(NetlistReader.ReadFile(f).ReviewBoxes![2].State, Is.EqualTo(ReviewState.Rejected));
        }
    }
}
