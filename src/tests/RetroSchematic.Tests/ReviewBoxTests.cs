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

        // cards 1001 and 1002 as they were before anybody checked their boxes (tests/fixtures/review,
        // taken 2026-12-23): the tests that need a card nobody has looked at read these, since the
        // library's own cards are checked further all the time
        private static readonly string Unchecked = Path.Combine(TestContext.CurrentContext.TestDirectory, "fixtures", "review");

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
        public void IsTextOf_TakesTheCodeFormsNDWrites()
        {
            // 2026-12-10: card 1020's reader gave 5-6C-D, the way the drawing writes it, and the box refused it
            string[] good = { "5E", "13D", "4-5CD", "7-8C-D", "5-6C-D", "10J" };
            for (int i = 0; i < good.Length; i++)
                Assert.That(ReviewBoxes.IsTextOf(ReviewBoxes.KindCode, good[i]), Is.True, good[i]);
            string[] bad = { "5", "E5", "5I", "4-5C-", "4-5-CD", "100A" };
            for (int i = 0; i < bad.Length; i++)
                Assert.That(ReviewBoxes.IsTextOf(ReviewBoxes.KindCode, bad[i]), Is.False, bad[i]);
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
        public void ASettledChipBox_GivesItsTypeToTheGateBoxesAtItsCode_LeftToBeChecked()
        {
            Netlist n = Card();
            n.ReviewBoxes!.Add(new ReviewBox { Source = 1, X = 50, Y = 20, Width = 20, Height = 20, Kind = "gate", Code = "13D", Score = 0.5 });
            n.ReviewBoxes.Add(new ReviewBox { Source = 1, X = 80, Y = 20, Width = 20, Height = 20, Kind = "gate", Code = "13D", Type = "7400", Score = 0.5 });
            n.ReviewBoxes.Add(new ReviewBox { Source = 1, X = 110, Y = 20, Width = 20, Height = 20, Kind = "gate", Code = "9A", Score = 0.5 });
            SheetEditor e = new(n, null) { ReadOnly = false };
            // not settled yet: nothing is carried
            e.SetReviewBox(1, ReviewState.NotChecked, null, null);
            Assert.That(e.Root.ReviewBoxes![2].Type, Is.Null);
            string said = e.SetReviewBox(1, ReviewState.Accepted, null, null);
            Assert.That(said, Does.Contain("1 gate box(es) at 13D got the type 7442"));
            ReviewBox g = e.Root.ReviewBoxes![2];
            Assert.That((g.Type, g.State), Is.EqualTo(("7442", ReviewState.NotChecked)), "filled, still to be checked");
            Assert.That(g.ReadBy, Does.Contain("carried from chip box 1"));
            Assert.That(e.Root.ReviewBoxes[3].Type, Is.EqualTo("7400"), "a gate box with its own type is left alone");
            Assert.That(e.Root.ReviewBoxes[4].Type, Is.Null, "another code is left alone");
            e.Undo();
            Assert.That(e.Root.ReviewBoxes![2].Type, Is.Null, "one undo step takes the verdict and the filling back");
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
        public void PinOwners_SayWhatThePinIsOnItsChip_AndKeepTheVerdicts()
        {
            Netlist n = Card();
            int first = n.ReviewBoxes!.Count + 1;
            n.ReviewBoxes.Add(new ReviewBox { Source = 1, X = 85, Y = 120, Width = 10, Height = 18, Kind = "pin", Text = "1" });
            n.ReviewBoxes.Add(new ReviewBox { Source = 1, X = 135, Y = 120, Width = 10, Height = 18, Kind = "pin", Text = "2", State = ReviewState.Accepted });
            n.ReviewBoxes.Add(new ReviewBox { Source = 1, X = 900, Y = 120, Width = 10, Height = 18, Kind = "pin", Text = "7" });
            string file = Path.Combine(TestContext.CurrentContext.WorkDirectory, "chips-" + Guid.NewGuid().ToString("N") + ".json");
            File.WriteAllText(file, "[ { `code`: `17A`, `type`: `7404?`, `box`: [100, 100, 130, 160] } ]".Replace('`', (char)34));
            try
            {
                Assert.That(PinOwners.Apply(n, 1, file), Is.EqualTo(2));
            }
            finally
            {
                File.Delete(file);
            }
            Assert.That(n.ReviewBoxes[first].State, Is.EqualTo(ReviewState.Accepted));
            ChipCatalog catalog = new(ChipCatalog.Find(Sheets)!);
            Assert.That(PinOwners.Fields(n, first + 1, "2", catalog), Does.Contain(("Chip", "17A")).And.Contain(("Type", "7404 Hex inverter (not printed; worked out)")));
            string said = string.Join(" | ", PinOwners.Fields(n, first + 1, "2", catalog));
            Assert.That(said, Does.Contain("(Pin 2, 1Y, OUTPUT").And.Contain("1Y = NOT 1A"));
            System.Collections.Generic.List<(int Number, string Line)>[] pins = PinOwners.Columns(n, first + 1, catalog);
            Assert.That(pins[0], Has.Count.EqualTo(6));
            Assert.That(pins[0][0], Is.EqualTo((1, "✓ 1  1A")));
            Assert.That(pins[1], Has.Count.EqualTo(6));
            Assert.That(pins[1][0], Is.EqualTo((2, "✓ 2  1Y")));
            Assert.That(pins[2], Is.EqualTo(new[] { (7, "* 7  GND"), (14, "* 14  VCC") }));
            Assert.That(pins[3], Is.Empty);
            Assert.That(PinOwners.Fields(n, first + 1, "22", catalog), Does.Contain(("Pin 22", "the chip has no such pin")));
            Assert.That(PinOwners.Fields(n, first + 2, "7", catalog), Is.Empty, "no chip there");
        }

        [Test]
        public void AskFromSamePlace_PointsAtTheMisdrawnPin_AndNeverChangesANumber()
        {
            Netlist n = NetlistReader.ReadFile(Path.Combine(Unchecked, "nord-10", "1002-registers.rsc"));
            // the card as settled has nothing to ask (2026-12-07): every box not checked agrees with its chip type
            Assert.That(PinOwners.AskFromSamePlace(n), Is.Empty);
            // box 283 as the readers left it before the owner settled it: chip 1D (74157) has an input PRINTED 15
            // where the chip has 13; 19A, 8B and 1A (also 74157) have 13 there
            n.ReviewBoxes![282].Text = "15";
            n.ReviewBoxes[282].State = ReviewState.NotChecked;
            List<string> texts = new();
            for (int i = 0; i < n.ReviewBoxes.Count; i++)
                texts.Add(n.ReviewBoxes[i].Text + "|" + n.ReviewBoxes[i].State);
            List<string> lines = PinOwners.AskFromSamePlace(n);
            for (int i = 0; i < lines.Count; i++)
                TestContext.Out.WriteLine(lines[i]);
            Assert.That(lines, Has.Count.EqualTo(1));
            Assert.That(n.ReviewBoxes[282].Ask, Does.Contain("the other 74157 have 13 here (19A, 8B, 1A), not 15: misread, or drawn wrong?"));
            for (int i = 0; i < n.ReviewBoxes.Count; i++)
                Assert.That(n.ReviewBoxes[i].Text + "|" + n.ReviewBoxes[i].State, Is.EqualTo(texts[i]), "box " + (i + 1) + " keeps its number and verdict");
            Assert.That(PinOwners.AskFromSamePlace(n), Is.Empty, "a second run changes nothing");
        }

        [Test]
        public void AskFromRoles_AsksAboutASupplyPin_AndAnOutputOnTheInputSide()
        {
            ChipCatalog catalog = new(ChipCatalog.Find(Sheets)!);
            Netlist n = NetlistReader.ReadFile(Path.Combine(Unchecked, "nord-10", "1002-registers.rsc"));
            // the card as read has nothing to ask: the DM8599 ME and WE stand at the bottom end of the box, between the
            // side columns, and are not judged (they were false alarms before that rule, 2026-12-07)
            Assert.That(PinOwners.AskFromRoles(n, catalog), Is.Empty);
            // chip 10D (DM8599): inputs 4, 6, 10, 12 in the left column, outputs 5, 7, 9, 11 in the right one; make two
            // left-column boxes wrong: 4 -> 5 (an output) and 6 -> 8 (the chip's ground)
            Assert.That(n.ReviewBoxes![30].Code + " " + n.ReviewBoxes[30].Text + " " + n.ReviewBoxes[43].Text, Is.EqualTo("10D 4 6"));
            n.ReviewBoxes[30].Text = "5";
            n.ReviewBoxes[43].Text = "8";
            List<string> lines = PinOwners.AskFromRoles(n, catalog);
            for (int i = 0; i < lines.Count; i++)
                TestContext.Out.WriteLine(lines[i]);
            Assert.That(lines, Has.Count.EqualTo(2));
            Assert.That(n.ReviewBoxes[30].Ask, Is.EqualTo("pin 5 is an output of the DM8599, but it stands on 10D's input side: misread? (by the pin's role)"));
            Assert.That(n.ReviewBoxes[43].Ask, Is.EqualTo("pin 8 is the DM8599's ground pin, and the drawings seldom show one: misread? (by the pin's role)"));
            Assert.That(n.ReviewBoxes[30].Text + n.ReviewBoxes[43].Text, Is.EqualTo("58"), "the numbers stay as read");
            Assert.That(PinOwners.AskFromRoles(n, catalog), Is.Empty, "a second run changes nothing");
        }

        [Test]
        public void AskFromRoles_AsksWhenTheLabelAtAPin_DoesNotFitItsRole()
        {
            ChipCatalog catalog = new(ChipCatalog.Find(Sheets)!);
            Netlist n = NetlistReader.ReadFile(Path.Combine(Unchecked, "nord-10", "1002-registers.rsc"));
            Assert.That(PinOwners.AskFromRoles(n, catalog), Is.Empty);
            // chip 10D (DM8599): pin 4 an input, pin 5 an output, pin 7 an output
            int input = -1, output = -1, other = -1;
            for (int i = 0; i < n.ReviewBoxes!.Count; i++)
            {
                ReviewBox b = n.ReviewBoxes[i];
                if (b.Code != "10D" || b.Kind != ReviewBoxes.KindPin || b.State != ReviewState.NotChecked)
                    continue;
                if (b.Text == "4")
                    input = i;
                else if (b.Text == "5")
                    output = i;
                else if (b.Text == "7")
                    other = i;
            }
            Assert.That(input >= 0 && output >= 0 && other >= 0, Is.True, "10D has not-checked boxes for pins 4, 5 and 7");
            // GND at an input is a tied input and fits; GND at an output does not; a signal name at an output fits
            n.ReviewBoxes[input].Label = "GND";
            n.ReviewBoxes[output].Label = "GND";
            n.ReviewBoxes[other].Label = "S2";
            List<string> lines = PinOwners.AskFromRoles(n, catalog);
            for (int i = 0; i < lines.Count; i++)
                TestContext.Out.WriteLine(lines[i]);
            Assert.That(lines, Has.Count.EqualTo(1));
            Assert.That(n.ReviewBoxes[output].Ask, Is.EqualTo("pin 5 is an output of the DM8599, but GND is written at it: misread? (by the pin's role)"));
            Assert.That(n.ReviewBoxes[input].Ask, Is.Null);
            Assert.That(n.ReviewBoxes[other].Ask, Is.Null);
            Assert.That(PinOwners.AskFromRoles(n, catalog), Is.Empty, "a second run changes nothing");
            // the label goes through a write and a read
            Netlist back = NetlistReader.Parse(NetlistReader.Write(n));
            Assert.That(back.ReviewBoxes![output].Label, Is.EqualTo("GND"));
        }

        [Test]
        public void TrainingLine_SaysPerPageWhichKindsCountForTraining()
        {
            Netlist n = NetlistReader.ReadFile(Path.Combine(Unchecked, "nord-10", "1002-registers.rsc"));
            // card 1002 page 1: 20 chip boxes and 10 gate boxes, none checked (2026-12-07)
            Assert.That(ReviewBoxes.TrainingLine(n), Is.EqualTo("page 1: chip 20 of 20 left (counts when all are checked), gate 10 of 10 left (counts when all are checked)"));
            for (int i = 0; i < n.ReviewBoxes!.Count; i++)
            {
                if (n.ReviewBoxes[i].Kind == ReviewBoxes.KindChip)
                    n.ReviewBoxes[i].State = i % 2 == 0 ? ReviewState.Accepted : ReviewState.Rejected;
            }
            Assert.That(ReviewBoxes.TrainingLine(n), Is.EqualTo("page 1: chip counts for training, gate 10 of 10 left (counts when all are checked)"));
            Assert.That(ReviewBoxes.TrainingLine(new Netlist()), Is.Empty, "no boxes, no line");
        }

        [Test]
        public void SamePlace_SaysWhatTheOtherChipsOfTheTypeHaveThere()
        {
            Netlist n = NetlistReader.ReadFile(Path.Combine(Unchecked, "nord-10", "1002-registers.rsc"));
            Assert.That(n.ReviewBoxes![282].Code, Is.EqualTo("1D"));
            Assert.That(PinOwners.SamePlace(n, 283), Does.StartWith("other 74157: ").And.Contain("13 on 19A").And.Contain("13 on 8B").And.Not.Contain("15 on"));
            Assert.That(PinOwners.SamePlace(n, 318), Does.StartWith("other 74181: 6 on 1-2BC"));
            Assert.That(PinOwners.SamePlace(n, 1), Is.Empty, "not a pin box");
            int lone = n.ReviewBoxes.FindIndex(b => b.Code == "3A") + 1;
            Assert.That(PinOwners.SamePlace(n, lone), Is.Empty, "the only 7475");
        }

        [Test]
        public void Shortlist_HoldsPinsNotFoundOrWaiting_AndAPinTwiceIsWarnedAbout()
        {
            Netlist n = Card();
            int first = n.ReviewBoxes!.Count + 1;
            n.ReviewBoxes.Add(new ReviewBox { Source = 1, Kind = "pin", Text = "1", Code = "17A", Type = "7404", State = ReviewState.Accepted });
            n.ReviewBoxes.Add(new ReviewBox { Source = 1, Kind = "pin", Text = "2", Code = "17A", Type = "7404" });
            n.ReviewBoxes.Add(new ReviewBox { Source = 1, Kind = "pin", Text = "5", Code = "17A", Type = "7404", Ask = "unsure" });
            n.ReviewBoxes.Add(new ReviewBox { Source = 1, Kind = "pin", Text = "6", Code = "17A", Type = "7404", Ask = "unsure" });
            n.ReviewBoxes.Add(new ReviewBox { Source = 1, Kind = "pin", Text = "3", Code = "17A", Type = "7404", State = ReviewState.Rejected });
            ChipCatalog catalog = new(ChipCatalog.Find(Sheets)!);
            System.Collections.Generic.List<ShortPin> list = PinOwners.Shortlist(n, first + 2, catalog);
            string said = "";
            for (int i = 0; i < list.Count; i++)
                said += list[i].Number + " " + list[i].Status + "|";
            Assert.That(said, Is.EqualTo("3 no box yet|4 no box yet|5 unsure: this box|6 unsure: box " + (first + 3) + "|8 no box yet|9 no box yet|10 no box yet|11 no box yet|12 no box yet|13 no box yet|7 no box yet|14 no box yet|"), "1 accepted, 2 agreed; power last");
            Assert.That(PinOwners.TwiceWarning(n, first + 2, "5"), Is.Empty, "only this box holds it");
            Assert.That(PinOwners.TwiceWarning(n, first + 2, "3"), Is.Empty, "the other is rejected");
            Assert.That(PinOwners.TwiceWarning(n, first + 2, "1"), Is.EqualTo("Pin 1 is already on chip 17A: box " + first + " (you settled it)."));
            Assert.That(PinOwners.TwiceWarning(n, first + 2, "2"), Does.Contain("(both readers agreed)"));
            Assert.That(PinOwners.TwiceWarning(n, first + 2, "6"), Does.Contain("(not settled)"));
        }

        [Test]
        public void ChipAt_WorksForChipGateAndCodeBoxes()
        {
            Netlist n = Card();
            n.ReviewBoxes!.Clear();
            for (int i = 0; i < 3; i++)
                n.ReviewBoxes.Add(new ReviewBox { Source = 1, Kind = "pin", X = 100, Y = 100 + (20 * i), Width = 10, Height = 10, Text = (i + 1).ToString(System.Globalization.CultureInfo.InvariantCulture), Code = "1D", Type = "74157" });
            n.ReviewBoxes.Add(new ReviewBox { Source = 1, Kind = "chip", X = 90, Y = 90, Width = 60, Height = 80, Code = "3C", Type = "7413" });
            n.ReviewBoxes.Add(new ReviewBox { Source = 1, Kind = "code", X = 500, Y = 500, Width = 20, Height = 10, Text = "1D" });
            n.ReviewBoxes.Add(new ReviewBox { Source = 1, Kind = "gate", X = 700, Y = 500, Width = 20, Height = 20, Code = "1D" });
            n.ReviewBoxes.Add(new ReviewBox { Source = 1, Kind = "chip", X = 900, Y = 900, Width = 20, Height = 20 });
            n.ReviewBoxes.Add(new ReviewBox { Source = 1, Kind = "chip", X = 900, Y = 600, Width = 20, Height = 20, Code = "9E", Type = "7404" });
            ChipCatalog catalog = new(ChipCatalog.Find(Sheets)!);
            Assert.That(PinOwners.ChipAt(n, 4, catalog), Is.EqualTo(("1D", "74157", "3 pin numbers at this box belong to it. The finder read 3C 7413, not checked.")), "the pins there count more than the finder's reading");
            Assert.That(PinOwners.ChipAt(n, 5, catalog).Type, Is.EqualTo("74157"));
            Assert.That(PinOwners.ChipAt(n, 6, catalog).Type, Is.EqualTo("74157"));
            Assert.That(PinOwners.ChipAt(n, 7, catalog).Code, Is.Empty);
            Assert.That(PinOwners.Fields(n, 7, "", catalog), Is.Empty);
            Assert.That(PinOwners.ChipAt(n, 8, catalog).Type, Is.EqualTo("7404"), "only what the finder read");
            Assert.That(PinOwners.Columns(n, 4, catalog)[0], Is.Not.Empty);
            Assert.That(PinOwners.Shortlist(n, 4, catalog), Has.Count.EqualTo(13), "16 pins, 3 settled");
        }

        [Test]
        public void ChipDiagram_PhysicalFollowsTheCase_LogicalSortsByUse()
        {
            ChipCatalog catalog = new(ChipCatalog.Find(Sheets)!);
            ChipInfo mux = catalog.Get("74157")!;
            ChipDiagram d = ChipDiagram.Logical(mux);
            Assert.That(Labels(d, PinEdge.Left), Is.EqualTo("1A 1B 2A 2B 3A 3B 4A 4B SELECT /STROBE"));
            Assert.That(Labels(d, PinEdge.Right), Is.EqualTo("1Y 2Y 3Y 4Y"));
            Assert.That(Labels(d, PinEdge.Bottom), Is.EqualTo("VCC GND"));
            Assert.That(Labels(ChipDiagram.Logical(catalog.Get("74150")!), PinEdge.Left), Does.Contain("E9 E10"), "numbers by size");
            Assert.That(Labels(ChipDiagram.Logical(catalog.Get("74161")!), PinEdge.Right), Is.EqualTo("QA QB QC QD RIPPLE CARRY OUTPUT"));
            ChipDiagram p = ChipDiagram.Physical(mux)!;
            Assert.That((p.IsPhysical, p.Rows, p.Pins.Count), Is.EqualTo((true, 8.0, 16)));
            Assert.That(Labels(p, PinEdge.Left), Is.EqualTo("SELECT 1A 1B 1Y 2A 2B 2Y GND"), "pins 1 to 8, down");
            DiagramPin last = p.Pins[15], nine = p.Pins[8];
            Assert.That((last.Number, last.Label, last.Edge, last.Place), Is.EqualTo((16, "VCC", PinEdge.Right, 0.0)), "pin 16 across from pin 1");
            Assert.That((nine.Number, nine.Edge, nine.Place), Is.EqualTo((9, PinEdge.Right, 7.0)));
            Assert.That(ChipDiagram.Physical(catalog.Get("VP12")!), Is.Null, "not a DIP case");
        }

        private static string Labels(ChipDiagram d, PinEdge edge)
        {
            System.Collections.Generic.List<string> names = new();
            for (int i = 0; i < d.Pins.Count; i++)
            {
                if (d.Pins[i].Edge == edge)
                    names.Add(d.Pins[i].Label);
            }
            return string.Join(' ', names);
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
        public void ChipReadings_GoOnTheBoxTheyLieOn_WithTheirType_AndBadOnesAreRefusedWhole()
        {
            // the code and the type written at a chip on the page both go on its chip box; a type the
            // catalogue lacks, a reading on no box and two readings on one box are refused, and then
            // nothing is stored (Ronny, 2026-12-09: store the chip type, never half a reading)
            string file = Path.Combine(TestContext.CurrentContext.WorkDirectory, "chips-" + Guid.NewGuid().ToString("N") + ".json");
            string sheet = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1050-sync-modem-buffer.rsc");
            ChipCatalog catalog = new(ChipCatalog.Find(sheet)!);
            try
            {
                SheetEditor e = new(Card(), catalog) { ReadOnly = false };
                File.WriteAllText(file, "{ \"chips\": [ { \"box\": [12, 25, 26, 90], \"code\": \"21c\", \"type\": \"74LS240\", \"state\": \"agreed\" }, { \"box\": [195, 15, 40, 110], \"code\": \"8G\", \"type\": \"74LS175\", \"state\": \"ask\", \"why\": \"8G or 8C\" } ] }");
                Assert.That(e.SetChipReadings(1, ReadTexts.LoadChips(file), "by eye, 2026-12-09"), Is.EqualTo(2));
                ReviewBox a = e.Root.ReviewBoxes![0], b = e.Root.ReviewBoxes[1];
                Assert.That((a.Code, a.Type, a.ReadBy, a.Ask), Is.EqualTo(("21C", "74LS240", "by eye, 2026-12-09", (string?)null)), "the finder's 13D 7442 replaced by the reading");
                Assert.That((b.Code, b.Type, b.Ask), Is.EqualTo(("8G", "74LS175", "8G or 8C")));
                string once = NetlistReader.Write(e.Root);
                Assert.That(once, Does.Contain("\"readBy\": \"by eye, 2026-12-09\""));
                Assert.That(NetlistReader.Write(NetlistReader.Parse(once)), Is.EqualTo(once));

                string[] bad =
                {
                    "{ \"chips\": [ { \"box\": [12, 25, 26, 90], \"code\": \"5A\", \"type\": \"74LS999\", \"state\": \"agreed\" } ] }",
                    "{ \"chips\": [ { \"box\": [600, 600, 30, 90], \"code\": \"5A\", \"type\": \"7400\", \"state\": \"agreed\" } ] }",
                    "{ \"chips\": [ { \"box\": [12, 25, 26, 90], \"code\": \"5A\", \"type\": \"7400\", \"state\": \"agreed\" }, { \"box\": [10, 20, 30, 100], \"code\": \"5B\", \"type\": \"7400\", \"state\": \"agreed\" } ] }",
                    "{ \"chips\": [ { \"box\": [12, 25, 26, 90], \"code\": \"55\", \"type\": \"7400\", \"state\": \"agreed\" } ] }",
                };
                string[] why = { "not in the catalogue", "on no box", "two on one box", "not a position code" };
                for (int i = 0; i < bad.Length; i++)
                {
                    File.WriteAllText(file, bad[i]);
                    Assert.Throws<SheetEditException>(() => e.SetChipReadings(1, ReadTexts.LoadChips(file), "x"), why[i]);
                    Assert.That((e.Root.ReviewBoxes![0].Code, e.Root.ReviewBoxes[0].Type), Is.EqualTo(("21C", "74LS240")), why[i] + ": nothing stored");
                }

                // a person corrects one box: its reading is theirs, the question is gone
                e.SetReviewBox(2, ReviewState.Accepted, null, null, null, "8C", "");
                Assert.That((b = e.Root.ReviewBoxes![1]).Code, Is.EqualTo("8C"));
                Assert.That((b.Type, b.Ask, b.ReadBy!.StartsWith("a person", StringComparison.Ordinal)), Is.EqualTo(((string?)null, (string?)null, true)));
                Assert.Throws<SheetEditException>(() => e.SetReviewBox(2, ReviewState.Accepted, null, null, null, null, "NOPE123"), "the type must be in the catalogue");
                Assert.Throws<SheetEditException>(() => new SheetEditor(Card(), null).SetChipReadings(1, ReadTexts.LoadChips(file), "x"), "no catalogue, no type check");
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
            string path = Path.Combine(Unchecked, "nord-10", "1001-main-arithmetic.rsc");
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
            // a check through the MCP tools is marked as an AI session's unless the caller says a person made it
            Assert.That(t.ListReviewBoxes(state: "accepted"), Does.Contain("checked by an AI session, "));
            Assert.That(t.SetReviewBox(1, "accepted", "right", checkedBy: "a person"), Does.Not.Contain("not by a person").Or.Contain("; 2 of the checked not by a person"));
            Assert.That(t.ListReviewBoxes(state: "accepted"), Does.Not.Contain("checked by"));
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
                        // a box a person added (state added) is not one the finder found, so it does not
                        // make the page one where the finder found a chip or a gate: card 1034's page had no
                        // finder chip box, got its three 8097 added by hand on 2026-12-24, and this count
                        // dropped from 13 to 12 while the finder had found nothing more
                        if (n.ReviewBoxes[b].Source != s || n.ReviewBoxes[b].State == ReviewState.Added)
                            continue;
                        has |= n.ReviewBoxes[b].Kind == "chip";
                        hasGate |= n.ReviewBoxes[b].Kind == "gate";
                    }
                    pagesWithout += has ? 0 : 1;
                    pagesWithoutGate += hasGate ? 0 : 1;
                }
                for (int b = 0; n.ReviewBoxes != null && b < n.ReviewBoxes.Count; b++)
                {
                    ReviewBox r = n.ReviewBoxes[b];
                    if (r.Kind == "gate")
                    {
                        // a gate box a person added (state added) is not a premarked one either
                        // and it has no finder's symbol: add_review_box keeps the symbol a person named in
                        // the comment (kind: nor), which is where the training reads it (cards 1003 and
                        // 1005 got such boxes on 2026-12-24, and the build went red on the old check)
                        if (r.State != ReviewState.Added)
                        {
                            gates++;
                            Assert.That(r.Gate, Is.Not.Null, files[i] + ": a gate box names its gate symbol");
                        }
                        else
                            Assert.That(ReviewExport.GateKind(r), Is.Not.Null, files[i] + ": box " + (b + 1) + ", an added gate box names its gate symbol in the comment");
                        continue;
                    }
                    if (ReviewBoxes.IsText(r.Kind))
                    {
                        // read texts are no finder's boxes; one nobody is asked about has its text
                        Assert.That(r.Ask != null || ReviewBoxes.IsTextOf(r.Kind, r.Text), Is.True, files[i] + ": box " + (b + 1));
                        continue;
                    }
                    Assert.That(r.Kind, Is.EqualTo("chip"), files[i]);
                    // a chip box a person added where the finder missed a chip (state added) is not one
                    // the finder premarked: it is left out of the count (card 1002 got seven on 2026-12-23)
                    if (r.State == ReviewState.Added)
                        continue;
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

        // Owner's decision 2026-12-26: a check by an AI session counts like a person's, but is
        // marked on the box, so it can be told apart, left out of a training round or looked over.
        [Test]
        public void ACheckNotByAPerson_IsMarkedOnTheBox_AndAPersonsCheckTakesTheMarkAway()
        {
            Netlist n = Card();
            DateTimeOffset day = new(2026, 12, 26, 9, 0, 0, TimeSpan.Zero);
            Assert.That(ReviewBoxes.Stamp(ReviewBoxes.ByAiSession, day), Is.EqualTo("an AI session, 2026-12-26"));
            Assert.That(ReviewBoxes.Stamp(ReviewBoxes.ByPerson, day), Is.Null, "a person leaves no mark");
            Assert.That(ReviewBoxes.Stamp("", day), Is.Null);
            Assert.That(ReviewBoxes.Stamp(null, day), Is.Null);

            ReviewBoxes.Set(n, 1, ReviewState.Accepted, null, null, "an AI session, 2026-12-26");
            ReviewBoxes.Set(n, 2, ReviewState.Rejected, "a resistor", null);
            Assert.That((n.ReviewBoxes![0].CheckedBy, n.ReviewBoxes[1].CheckedBy), Is.EqualTo(("an AI session, 2026-12-26", (string?)null)));
            Assert.That(ReviewBoxes.Summary(n), Is.EqualTo("2 boxes (2 chip, 0 gate): 0 not checked, 1 accepted, 1 rejected, 0 fixed; 1 of the checked not by a person"));

            // the mark is in the file and comes back
            string json = NetlistReader.Write(n);
            Assert.That(json, Does.Contain("\"checkedBy\": \"an AI session, 2026-12-26\""));
            Assert.That(NetlistReader.Parse(json).ReviewBoxes![0].CheckedBy, Is.EqualTo("an AI session, 2026-12-26"));

            // a person looks at it in the app: the mark goes
            ReviewBoxes.Set(n, 1, ReviewState.Accepted, null, null);
            Assert.That(n.ReviewBoxes[0].CheckedBy, Is.Null);
            Assert.That(ReviewBoxes.Summary(n), Does.Not.Contain("not by a person"));

            // un-checking takes the mark away, and a mark on a box not checked is refused
            ReviewBoxes.Set(n, 1, ReviewState.Accepted, null, null, "an AI session, 2026-12-26");
            ReviewBoxes.Set(n, 1, ReviewState.NotChecked, null, null, "an AI session, 2026-12-26");
            Assert.That(n.ReviewBoxes[0].CheckedBy, Is.Null);
            n.ReviewBoxes[0].CheckedBy = "an AI session, 2026-12-26";
            Assert.Throws<NetlistException>(() => ReviewBoxes.Check(n));
            n.ReviewBoxes[0].CheckedBy = null;

            // a box drawn by an AI session is marked too
            int added = ReviewBoxes.Add(n, 1, "chip", null, new ReviewRect { X = 200, Y = 10, Width = 30, Height = 90 }, "an AI session, 2026-12-26");
            Assert.That(n.ReviewBoxes[added - 1].CheckedBy, Is.EqualTo("an AI session, 2026-12-26"));
        }

    }
}
