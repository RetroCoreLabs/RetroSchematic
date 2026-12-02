//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Mcp;
using RetroSchematic.Model;
using RetroSchematic.Recognition;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The chip-box review (docs/CARD-LIBRARY.md, "Checking the chip boxes"): the boxes go
    /// through a write and a read unchanged, the reader refuses a broken one, a verdict is set
    /// (a fix keeps the finder's own box, and taking it back puts that box back), the finder's
    /// chip finds become boxes not checked, the MCP tools list and set them, and the NORD-10
    /// library holds the pre-marked boxes.
    /// </summary>
    [TestFixture]
    public class ReviewBoxTests
    {
        private static readonly string Sheets = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets");

        // a card with one source page and two boxes on it, not checked
        private static Netlist Card()
        {
            Netlist n = SheetEditor.NewSheet("T", "t", MachineBus.Nord10);
            n.Sources = new List<SourcePage> { new SourcePage { File = "t-files/sources/p1.png" } };
            n.ReviewBoxes = new List<ReviewBox>
            {
                new ReviewBox { Source = 1, X = 10, Y = 20, Width = 30, Height = 100, Kind = "chip", Code = "13D", Type = "7442", Score = 0.9, Finder = "det-L3, 2026-11-29" },
                new ReviewBox { Source = 1, X = 200, Y = 20, Width = 30, Height = 100, Kind = "chip", Score = 0.4 },
            };
            return n;
        }

        [Test]
        public void ReviewBoxes_GoThroughWriteAndReadUnchanged()
        {
            Netlist n = Card();
            ReviewBoxes.Set(n, 1, ReviewState.Fixed, "box too short", new ReviewRect { X = 11, Y = 18, Width = 31, Height = 120 });
            ReviewBoxes.Set(n, 2, ReviewState.Rejected, "a resistor, not a chip", null);
            string once = NetlistReader.Write(n);
            Assert.That(once, Does.Contain("\"reviewBoxes\""));
            Assert.That(once, Does.Contain("\"state\": \"fixed\""));
            Assert.That(once, Does.Contain("\"state\": \"rejected\""));
            Assert.That(NetlistReader.Write(NetlistReader.Parse(once)), Is.EqualTo(once));
            Netlist back = NetlistReader.Parse(once);
            Assert.That(back.ReviewBoxes![0].Found!.Height, Is.EqualTo(100), "the finder's own box is kept");
            Assert.That(back.ReviewBoxes[0].Height, Is.EqualTo(120));
            Assert.That(back.ReviewBoxes[1].Comment, Is.EqualTo("a resistor, not a chip"));
            // a box not checked writes its state too: the file says nobody looked yet
            Assert.That(NetlistReader.Write(Card()), Does.Contain("\"state\": \"not-checked\""));
        }

        [Test]
        public void TheReader_RefusesBrokenReviewBoxes()
        {
            Netlist n = Card();
            n.ReviewBoxes![0].Source = 2;
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.Write(n)), "a page the card does not have");
            n = Card();
            n.ReviewBoxes![0].Width = 0;
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.Write(n)), "no width");
            n = Card();
            n.ReviewBoxes![0].State = ReviewState.Fixed;
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.Write(n)), "fixed without the finder's box");
            n = Card();
            n.ReviewBoxes![0].Found = new ReviewRect { X = 1, Y = 1, Width = 1, Height = 1 };
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.Write(n)), "a found box on a box not fixed");
            n = Card();
            n.ReviewBoxes![0].Score = 1.5;
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.Write(n)), "a score over 1");
            string bad = NetlistReader.Write(Card()).Replace("\"not-checked\"", "\"maybe\"");
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(bad), "a state that is not one of the five");
        }

        [Test]
        public void Set_FixKeepsTheFindersBox_AndAVerdictAfterItPutsItBack()
        {
            Netlist n = Card();
            ReviewBoxes.Set(n, 1, ReviewState.Fixed, null, new ReviewRect { X = 12, Y = 22, Width = 28, Height = 90 });
            Assert.That((n.ReviewBoxes![0].X, n.ReviewBoxes[0].Found!.X), Is.EqualTo((12.0, 10.0)));
            // fixed again: the finder's box stays the first one
            ReviewBoxes.Set(n, 1, ReviewState.Fixed, null, new ReviewRect { X = 14, Y = 22, Width = 28, Height = 90 });
            Assert.That((n.ReviewBoxes[0].X, n.ReviewBoxes[0].Found!.X), Is.EqualTo((14.0, 10.0)));
            // accepted after all: the verdict is about the finder's own box
            ReviewBoxes.Set(n, 1, ReviewState.Accepted, "ok after all", null);
            Assert.That((n.ReviewBoxes[0].X, n.ReviewBoxes[0].Width, n.ReviewBoxes[0].Found), Is.EqualTo((10.0, 30.0, (ReviewRect?)null)));
            Assert.That(n.ReviewBoxes[0].Comment, Is.EqualTo("ok after all"));
            ReviewBoxes.Set(n, 1, ReviewState.NotChecked, null, null);
            Assert.That(n.ReviewBoxes[0].Comment, Is.EqualTo("ok after all"), "null keeps the comment");
            ReviewBoxes.Set(n, 1, ReviewState.NotChecked, "  ", null);
            Assert.That(n.ReviewBoxes[0].Comment, Is.Null, "an empty comment removes it");
            Assert.Throws<ArgumentException>(() => ReviewBoxes.Set(n, 3, ReviewState.Accepted, null, null));
            Assert.Throws<ArgumentException>(() => ReviewBoxes.Set(n, 1, ReviewState.Fixed, null, null));
            Assert.That(ReviewBoxes.Summary(n), Is.EqualTo("2 boxes (2 chip, 0 gate): 2 not checked, 0 accepted, 0 rejected, 0 fixed"));
        }

        [Test]
        public void TheEditor_SetsAVerdictReadOnly_AsOneUndoStep_AndKeepsAPageThatHasBoxes()
        {
            SheetEditor e = new(Card(), null) { ReadOnly = true };
            Assert.That(e.SetReviewBox(2, ReviewState.Rejected, "no chip", null), Is.EqualTo("Review box 2 is rejected (no chip)."));
            Assert.That(e.Modified, Is.True, "a verdict is saved with the card");
            Assert.Throws<SheetEditException>(() => e.SetReviewBox(5, ReviewState.Accepted, null, null));
            Assert.Throws<SheetEditException>(() => e.AddReviewBoxes(1, new List<ReviewBox>()), "the page already has boxes");
            e.ReadOnly = false;
            e.Undo();
            Assert.That(e.Root.ReviewBoxes![1].State, Is.EqualTo(ReviewState.NotChecked));
        }

        [Test]
        public void AddedBox_IsKeptInTheFile_AndTakingItBackRemovesIt()
        {
            SheetEditor e = new(Card(), null) { ReadOnly = true };
            int index = e.AddDrawnReviewBox(1, "gate", "kind: nor", new ReviewRect { X = 300, Y = 40, Width = 25, Height = 30 });
            Assert.That(index, Is.EqualTo(3));
            string text = NetlistReader.Write(e.Root);
            Assert.That(text, Does.Contain("\"state\": \"added\""));
            ReviewBox b = NetlistReader.Parse(text).ReviewBoxes![2];
            Assert.That((b.State, b.Kind, b.X, b.Comment, b.Finder), Is.EqualTo((ReviewState.Added, "gate", 300.0, "kind: nor", (string?)null)));
            Assert.That(text.Split("\"score\"").Length, Is.EqualTo(4), "the schema needs a score on every box, the added one too");
            Assert.That(ReviewBoxes.Summary(e.Root), Does.EndWith("0 fixed, 1 added"));
            Assert.Throws<SheetEditException>(() => e.AddDrawnReviewBox(2, "chip", null, new ReviewRect { X = 1, Y = 1, Width = 5, Height = 5 }), "a page the card does not have");
            Assert.Throws<SheetEditException>(() => e.AddDrawnReviewBox(1, "resistor", null, new ReviewRect { X = 1, Y = 1, Width = 5, Height = 5 }));
            Assert.Throws<SheetEditException>(() => e.AddDrawnReviewBox(1, "chip", null, new ReviewRect { X = 1, Y = 1 }), "no size");
            Assert.Throws<SheetEditException>(() => e.SetReviewBox(3, ReviewState.Rejected, null, null), "there is no finder's box to reject");
            Assert.Throws<SheetEditException>(() => e.SetReviewBox(1, ReviewState.Added, null, null), "a finder's box is not an added one");
            e.SetReviewBox(3, ReviewState.Fixed, null, new ReviewRect { X = 310, Y = 40, Width = 25, Height = 30 });
            Assert.That((e.Root.ReviewBoxes![2].State, e.Root.ReviewBoxes[2].X), Is.EqualTo((ReviewState.Added, 310.0)));
            Assert.That(e.SetReviewBox(3, ReviewState.NotChecked, null, null), Does.Contain("taken away"));
            Assert.That(e.Root.ReviewBoxes, Has.Count.EqualTo(2));
            e.ReadOnly = false;
            e.Undo();
            Assert.That(e.Root.ReviewBoxes, Has.Count.EqualTo(3));
        }

        [Test]
        public void ReadTexts_BecomeBoxes_OnlyTheUnsettledWait_AndNeverCountAsChips()
        {
            string file = Path.Combine(TestContext.CurrentContext.WorkDirectory, "texts-" + Guid.NewGuid().ToString("N") + ".json");
            File.WriteAllText(file, "{ \"pins\": [ { \"text\": \"13\", \"state\": \"agreed\", \"why\": \"both readers\", \"box\": [5, 6, 15, 19] }, { \"text\": \"5\", \"state\": \"ask\", \"why\": \"pin 5 twice on 12B\", \"box\": [50, 6, 12, 18] }, { \"text\": \"\", \"state\": \"not-text\", \"why\": \"\", \"box\": [9, 9, 9, 9] } ], \"codes\": [ { \"text\": \"5E\", \"state\": \"agreed\", \"why\": \"both readers\", \"box\": [70, 6, 40, 18] } ] }");
            try
            {
                SheetEditor e = new(Card(), null) { ReadOnly = true };
                e.AddReviewBoxes(1, ReadTexts.Load(file, 1, new DateTimeOffset(2026, 12, 2, 0, 0, 0, TimeSpan.Zero)));
                List<ReviewBox> b = e.Root.ReviewBoxes!;
                Assert.That(b, Has.Count.EqualTo(5), "two chips, two pins, one code; no text is left out");
                Assert.That(ReviewBoxes.Waits(b[2]), Is.False, "both readers agreed");
                Assert.That(ReviewBoxes.Waits(b[3]), Is.True);
                Assert.That(ReviewBoxes.Summary(e.Root), Does.StartWith("2 boxes (2 chip, 0 gate)"), "texts are not chips");
                Assert.Throws<SheetEditException>(() => e.SetReviewBox(4, ReviewState.Accepted, null, null, "100"));
                Assert.Throws<SheetEditException>(() => e.SetReviewBox(5, ReviewState.Accepted, null, null, "100"), "a code ends in a letter");
                Assert.Throws<SheetEditException>(() => e.SetReviewBox(1, ReviewState.Accepted, null, null, "5"), "a chip box has no text");
                e.SetReviewBox(4, ReviewState.Accepted, null, null, "15");
                Assert.That((e.Root.ReviewBoxes![3].Text, e.Root.ReviewBoxes[3].State), Is.EqualTo(("15", ReviewState.Accepted)));
                string once = NetlistReader.Write(e.Root);
                Assert.That(NetlistReader.Write(NetlistReader.Parse(once)), Is.EqualTo(once));
                Assert.Throws<SheetEditException>(() => e.AddReviewBoxes(1, ReadTexts.Load(file, 1, DateTimeOffset.Now)), "the page has pin boxes");
            }
            finally
            {
                File.Delete(file);
            }
        }

        [Test]
        public void FromAnalysis_TakesTheChipAndGateFinds_NotChecked()
        {
            PageAnalysis a = new() { Detector = "det-L3" };
            a.Finds.Add(new PageFind { Id = 1, Kind = "chip", X = 5, Y = 6, Width = 40, Height = 200, Score = 0.71234, Code = "9E", TypeId = "74175" });
            a.Finds.Add(new PageFind { Id = 2, Kind = "gate", X = 50, Y = 6, Width = 20, Height = 20, Score = 0.9, GateKind = "nand", Code = "4C" });
            a.Finds.Add(new PageFind { Id = 3, Kind = "resistor", X = 90, Y = 6, Width = 8, Height = 30, Score = 0.9 });
            a.Finds.Add(new PageFind { Id = 4, Kind = "chip", X = 300, Y = 6, Width = 40, Height = 180, Score = 0.35 });
            DateTimeOffset made = new(2026, 11, 29, 12, 0, 0, TimeSpan.Zero);
            List<ReviewBox> boxes = BoxPremark.FromAnalysis(a, 2, made);
            Assert.That(boxes, Has.Count.EqualTo(3), "two chips and one gate; the resistor is not in the review");
            Assert.That((boxes[0].Source, boxes[0].X, boxes[0].Height, boxes[0].Code, boxes[0].Type, boxes[0].Score), Is.EqualTo((2, 5.0, 200.0, "9E", "74175", 0.712)));
            Assert.That(boxes[0].Finder, Is.EqualTo("det-L3, 2026-11-29"));
            Assert.That((boxes[0].Kind, boxes[0].Gate), Is.EqualTo(("chip", (string?)null)));
            Assert.That((boxes[1].Kind, boxes[1].Gate, boxes[1].Code), Is.EqualTo(("gate", "nand", "4C")));
            Assert.That(boxes[2].State, Is.EqualTo(ReviewState.NotChecked));
            Assert.That(boxes[2].Code, Is.Null);
            // one kind only
            List<ReviewBox> gates = BoxPremark.FromAnalysis(a, 2, made, new[] { "gate" });
            Assert.That(gates, Has.Count.EqualTo(1));
            Assert.That(gates[0].Gate, Is.EqualTo("nand"));
        }

        [Test]
        public void GateBoxes_AreAddedBesideTheChipBoxes_AndNoVerdictIsTouched()
        {
            SheetEditor e = new(Card(), null);
            e.SetReviewBox(1, ReviewState.Accepted, "right", null);
            Assert.That(e.MissingReviewKinds(1), Is.EqualTo(new[] { "gate" }));
            List<ReviewBox> gates = new() { new ReviewBox { X = 400, Y = 30, Width = 20, Height = 20, Kind = "gate", Gate = "not", Score = 0.8 } };
            e.AddReviewBoxes(1, gates);
            Assert.That(e.Root.ReviewBoxes, Has.Count.EqualTo(3));
            Assert.That((e.Root.ReviewBoxes![0].State, e.Root.ReviewBoxes[0].Comment), Is.EqualTo((ReviewState.Accepted, "right")));
            Assert.That(e.MissingReviewKinds(1), Is.Empty);
            Assert.Throws<SheetEditException>(() => e.AddReviewBoxes(1, new List<ReviewBox> { new ReviewBox { X = 1, Y = 1, Width = 5, Height = 5, Kind = "chip", Score = 0.5 } }), "the page already has chip boxes");
            Assert.That(ReviewBoxes.Summary(e.Root), Is.EqualTo("3 boxes (2 chip, 1 gate): 2 not checked, 1 accepted, 0 rejected, 0 fixed"));
            Assert.That(ReviewBoxes.Summary(e.Root, "gate"), Is.EqualTo("1 gate boxes: 1 not checked, 0 accepted, 0 rejected, 0 fixed"));
            Netlist back = NetlistReader.Parse(NetlistReader.ToJson(e.Root));
            Assert.That(back.ReviewBoxes![2].Gate, Is.EqualTo("not"));
        }

        [Test]
        public void TheReader_RefusesAnUnknownKind_OrAGateNameOnAChipBox()
        {
            Netlist n = Card();
            n.ReviewBoxes![0].Kind = "resistor";
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.ToJson(n)));
            n = Card();
            n.ReviewBoxes![0].Gate = "nand";
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.ToJson(n)));
        }

        [Test]
        public void TheMcpTools_ListAndSetTheReview()
        {
            SheetTools t = new(TestContext.CurrentContext.TestDirectory);
            string path = Path.Combine(Sheets, "nord-10", "1001-main-arithmetic.rsc");
            t.OpenSheet(path);
            int count = NetlistReader.ReadFile(path).ReviewBoxes!.Count;
            string all = t.ListReviewBoxes();
            Assert.That(all, Does.StartWith(count + " boxes ("));
            Assert.That(all.Split('\n', StringSplitOptions.RemoveEmptyEntries), Has.Length.EqualTo(count + 1));
            // read-only is enough: a verdict changes no part, pin or signal
            Assert.That(t.SetReviewBox(1, "accepted", "right"), Does.StartWith("Review box 1 is accepted (right)."));
            Assert.That(t.SetReviewBox(2, "fixed", null, 100, 200, 50, 300), Does.StartWith("Review box 2 is fixed."));
            Assert.That(t.SetReviewBox(3, "rejected", "two chips in one box"), Does.StartWith("Review box 3 is rejected"));
            Assert.That(t.ListReviewBoxes(state: "accepted"), Does.Contain("1: source 1, ").And.Contain("accepted, comment: right"));
            Assert.That(t.ListReviewBoxes(state: "fixed"), Does.Contain("2: source 1, box 100,200 50x300").And.Contain("finder's box"));
            Assert.That(t.SetReviewBox(1, "accepted", "-"), Does.Not.Contain("(right)"), "'-' removes the comment");
            Assert.Throws<ModelContextProtocol.McpException>(() => t.SetReviewBox(1, "maybe"));
            Assert.That(t.AddReviewBox(1, "chip", 50, 60, 70, 80, "missed"), Does.StartWith("Review box " + (count + 1) + " is added. "));
            Assert.That(t.ListReviewBoxes(state: "added"), Does.Contain("box 50,60 70x80, chip").And.Contain("comment: missed"));
            Assert.Throws<ModelContextProtocol.McpException>(() => t.AddReviewBox(1, "resistor", 1, 1, 5, 5));
            Assert.That(t.SetReviewBox(count + 1, "not-checked"), Does.Contain("taken away"));
            Assert.Throws<ModelContextProtocol.McpException>(() => t.SetReviewBox(2, "fixed"), "a fix needs the box");
            Assert.Throws<ModelContextProtocol.McpException>(() => t.ListReviewBoxes(state: "maybe"));
            Assert.Throws<ModelContextProtocol.McpException>(() => t.ListReviewBoxes(kind: "resistor"));
            string chips = t.ListReviewBoxes(kind: "chip"), gates = t.ListReviewBoxes(kind: "gate");
            Assert.That(chips, Does.Not.Contain(", gate "));
            Assert.That(gates, Does.Not.Contain(", chip "));
            Assert.That(chips.Split('\n', StringSplitOptions.RemoveEmptyEntries).Length + gates.Split('\n', StringSplitOptions.RemoveEmptyEntries).Length, Is.EqualTo(count + 2), "each box in one of the two lists");
            // the page has chip and gate boxes: pre-marking keeps them and runs nothing
            Assert.That(t.PremarkReviewBoxes(), Does.StartWith("Source 1: has chip and gate review boxes; kept."));
        }

        [Test]
        public void EveryNord10Card_HasItsChipBoxesPremarked()
        {
            // the chip finder (det-L3) ran over every stored NORD-10 page on 2026-11-29
            // (retroschematic premark-boxes); nothing is learned until the owner has checked them
            string[] files = Directory.GetFiles(Path.Combine(Sheets, "nord-10"), "*.rsc");
            int cards = 0, boxes = 0, pagesWithout = 0, pages = 0, gates = 0, pagesWithoutGate = 0;
            for (int i = 0; i < files.Length; i++)
            {
                Netlist n = NetlistReader.ReadFile(files[i]);
                cards++;
                int sources = n.Sources?.Count ?? 0;
                pages += sources;
                for (int s = 1; s <= sources; s++)
                {
                    bool has = false, hasGate = false;
                    for (int b = 0; n.ReviewBoxes != null && b < n.ReviewBoxes.Count; b++)
                    {
                        has |= n.ReviewBoxes[b].Source == s && n.ReviewBoxes[b].Kind == "chip";
                        hasGate |= n.ReviewBoxes[b].Source == s && n.ReviewBoxes[b].Kind == "gate";
                    }
                    pagesWithout += has ? 0 : 1;
                    pagesWithoutGate += hasGate ? 0 : 1;
                }
                for (int b = 0; n.ReviewBoxes != null && b < n.ReviewBoxes.Count; b++)
                {
                    ReviewBox r = n.ReviewBoxes[b];
                    if (r.Kind == "gate")
                    {
                        gates++;
                        Assert.That(r.Gate, Is.Not.Null, files[i] + ": a gate box names its gate symbol");
                        continue;
                    }
                    if (ReviewBoxes.IsText(r.Kind))
                    {
                        // read texts are no finder's boxes; one nobody is asked about has its text
                        Assert.That(r.Ask != null || ReviewBoxes.IsTextOf(r.Kind, r.Text), Is.True, files[i] + ": box " + (b + 1));
                        continue;
                    }
                    Assert.That(r.Kind, Is.EqualTo("chip"), files[i]);
                    boxes++;
                }
            }
            Assert.That(cards, Is.EqualTo(166));
            Assert.That(pages, Is.EqualTo(PremarkedPages));
            Assert.That(boxes, Is.EqualTo(PremarkedBoxes));
            Assert.That(pagesWithout, Is.EqualTo(PagesWithNoChipFound), "pages where the finder found no chip");
            Assert.That(gates, Is.EqualTo(PremarkedGateBoxes));
            Assert.That(pagesWithoutGate, Is.EqualTo(0), "the finder found gate symbols on every page");
        }

        // measured from the pre-marking runs of 2026-11-29 (chips) and 2026-11-30 (gates,
        // added beside the chip boxes, which stayed as they were; CARD-LIBRARY.md)
        private const int PremarkedPages = 245;
        private const int PremarkedBoxes = 3371;
        private const int PremarkedGateBoxes = 10513;
        private const int PagesWithNoChipFound = 13;
    }
}
