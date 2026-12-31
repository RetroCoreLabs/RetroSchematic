//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Mcp;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// <see cref="SheetEditor.PlaceCheckedChips"/>: the checked chip and gate boxes of a card become
    /// its parts in one undo step, nothing is guessed, and a second run changes nothing.
    /// </summary>
    [TestFixture]
    public class PlaceCheckedChipsTests
    {
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1050-sync-modem-buffer.rsc");

        // a card with one scanned page and no parts, with the given boxes on the page
        private static SheetEditor Card(params ReviewBox[] boxes)
        {
            Netlist n = SheetEditor.NewSheet("T", "t", MachineBus.Nord10);
            n.Sources = new List<SourcePage> { new SourcePage { File = "t-files/sources/p1.png" } };
            n.ReviewBoxes = new List<ReviewBox>(boxes);
            return new SheetEditor(n, new ChipCatalog(ChipCatalog.Find(Sheet2A50)!)) { ReadOnly = false };
        }

        private static ReviewBox Box(string kind, double x, string? code, string? type, ReviewState state)
            => new()
            {
                Source = 1,
                X = x,
                Y = 20,
                Width = 30,
                Height = 100,
                Kind = kind,
                Code = code,
                Type = type,
                Score = 0.9,
                State = state,
                Gate = kind == "gate" ? "nand" : null,
                // a fixed box keeps the finder's own box
                Found = state == ReviewState.Fixed ? new ReviewRect { X = x + 2, Y = 22, Width = 28, Height = 96 } : null,
            };

        [Test]
        public void CheckedBoxesBecomeParts_WithTheirBoxesTied_AndNoWire()
        {
            SheetEditor e = Card(
                Box("chip", 10, "13D", "7442", ReviewState.Accepted),
                Box("gate", 100, "11C", "7404", ReviewState.Fixed),
                Box("gate", 200, "11C", null, ReviewState.Added),
                Box("gate", 300, "11C", "7404", ReviewState.Accepted));
            PlaceCheckedResult r = e.PlaceCheckedChips();

            Assert.That(r.Placed, Is.EqualTo(new List<string> { "13D", "11C" }));
            Assert.That(r.Skipped, Is.Empty);
            Assert.That(r.BoxesTied, Is.EqualTo(4));
            Assert.That(e.Root.Parts.Count, Is.EqualTo(2));
            Part p = e.FindPart("11C")!;
            Assert.That(p.Type, Is.EqualTo("7404"));
            Assert.That(p.Confidence, Is.EqualTo(Confidence.Inferred));
            Assert.That(e.Root.Nets, Is.Empty, "no wire is made");
            // the three gate boxes of 11C are gates 1, 2 and 3 of the part
            Assert.That(e.Root.SymbolBoxes!.Count, Is.EqualTo(4));
            Assert.That(e.Root.SymbolBoxes[1].Ref, Is.EqualTo("11C"));
            Assert.That(e.Root.SymbolBoxes[1].Gate, Is.EqualTo(1));
            Assert.That(e.Root.SymbolBoxes[3].Gate, Is.EqualTo(3));
            Assert.That(e.Root.SymbolBoxes[1].GateKind, Is.EqualTo("nand"));
            // the card still reads back
            Netlist back = NetlistReader.Parse(NetlistReader.ToJson(e.Root));
            Assert.That(back.Parts.Count, Is.EqualTo(2));

            // one undo step takes it all away
            e.Undo();
            Assert.That(e.Root.Parts, Is.Empty);
            Assert.That(e.Root.SymbolBoxes, Is.Null.Or.Empty);
        }

        [Test]
        public void APositionItCannotPlace_IsLeftAndNamed_NeverGuessed()
        {
            SheetEditor e = Card(
                Box("chip", 10, "13D", null, ReviewState.Accepted),
                Box("gate", 100, "11C", "7404", ReviewState.Accepted),
                Box("gate", 200, "11C", "7400", ReviewState.Accepted),
                Box("chip", 300, "9E", "NOSUCHCHIP", ReviewState.Accepted),
                Box("chip", 400, "5B", "7442", ReviewState.Rejected),
                Box("chip", 500, "3A", "7442", ReviewState.NotChecked),
                Box("chip", 600, null, "7442", ReviewState.Accepted));
            PlaceCheckedResult r = e.PlaceCheckedChips();

            Assert.That(r.Placed, Is.Empty);
            Assert.That(e.Root.Parts, Is.Empty);
            Assert.That(e.CanUndo, Is.False, "nothing placed makes no undo step");
            Assert.That(r.BoxesWithoutCode, Is.EqualTo(1));
            Assert.That(r.Skipped, Is.EqualTo(new List<string>
            {
                "13D: no box of it has a chip type",
                "11C: its boxes name two chip types, 7404 and 7400",
                "9E: the catalogue has no chip file with pins for NOSUCHCHIP",
            }), "a rejected and a not checked box are no chip at all");
            Assert.That(r.Summary(), Is.EqualTo("Placed 0 chips from the checked boxes; 3 positions left without a chip; 1 box has no position code."));
        }

        // a box with no type and a check comment
        private static ReviewBox Noted(double x, string code, string comment)
        {
            ReviewBox b = Box("chip", x, code, null, ReviewState.Accepted);
            b.Comment = comment;
            return b;
        }

        [Test]
        public void ATypeInTheCheckComment_IsTakenOnlyWhereTheCommentSaysTheCatalogueLacksIt()
        {
            SheetEditor e = Card(
                // taken: the comment says why the type is not on the box, and the catalogue
                // serves a Schottky part from the plain part's file
                // 2026-12-31: the example was the 74S153 until the catalogue got a 74S153 file of its
                // own; the 74S151 is a Schottky part it still reads from the plain 74151 file
                Noted(10, "4B", "written 74S151 (5 pk in the parts list: 4A, 2A, 2B, 4B, 4C); the chip catalogue has no 74S151 file, so the type is left empty"),
                Noted(100, "22H", "74LS164 shift register (no catalogue file) - checked 2026-12-23"),
                // not taken: each of these was placed wrongly by the first run without the rule
                Noted(200, "16D", "HM7685 PROM, not 8160; type not in the chip catalogue yet"),
                Noted(300, "2A", "inverter drawn with one diagonal; the parts list has only 4 pk 7414 for the four inverter packs, type left empty"),
                Noted(400, "1A", "74161/163 written in the box: either type fits, type left empty"),
                Noted(500, "14B", "the pins 2, 3, 4, 5 to 6 are those of a 7451; no type at the symbol"),
                // not taken: two types named
                Noted(600, "14A", "half of a DM8820A line receiver; the chip catalogue has 8820 but no 8820A file"));
            PlaceCheckedResult r = e.PlaceCheckedChips();

            Assert.That(r.Placed, Is.EqualTo(new List<string> { "4B", "22H" }));
            Assert.That(r.TypedFromComment, Is.EqualTo(new List<string> { "4B", "22H" }));
            // the part carries the type the drawing writes, not the name of the file it is read from
            Assert.That(e.FindPart("4B")!.Type, Is.EqualTo("74S151"));
            Assert.That(e.FindPart("4B")!.Note, Does.Contain("the chip type is the one the check comment names"));
            Assert.That(e.FindPart("22H")!.Type, Is.EqualTo("74LS164"));

            // a part an earlier run placed under the file's name is given the drawing's type
            e.FindPart("4B")!.Type = "74151";
            PlaceCheckedResult again = e.PlaceCheckedChips();
            Assert.That(again.Retyped, Is.EqualTo(new List<string> { "4B: 74151 -> 74S151" }));
            Assert.That(e.FindPart("4B")!.Type, Is.EqualTo("74S151"));
            Assert.That(again.Summary(), Does.Contain("1 given the type the drawing writes"));
            // one undo step takes the type back to what it was before the run
            e.Undo();
            Assert.That(e.FindPart("4B")!.Type, Is.EqualTo("74151"));
            Assert.That(r.Skipped.Count, Is.EqualTo(5));
            Assert.That(r.Skipped[4], Is.EqualTo("14A: no box of it has a chip type, and its comments name more than one"));
            Assert.That(r.Summary(), Does.StartWith("Placed 2 chips from the checked boxes (2 with the chip type the check comment names); 5 positions"));
        }

        [Test]
        public void ASecondRun_PlacesNothingNew_AndAnotherTypeThereIsLeft()
        {
            SheetEditor e = Card(
                Box("chip", 10, "13D", "7442", ReviewState.Accepted),
                Box("gate", 100, "11C", "7404", ReviewState.Accepted));
            Assert.That(e.PlaceCheckedChips().Placed.Count, Is.EqualTo(2));
            int boxes = e.Root.SymbolBoxes!.Count;

            PlaceCheckedResult again = e.PlaceCheckedChips();
            Assert.That(again.Placed, Is.Empty);
            Assert.That(again.AlreadyThere, Is.EqualTo(new List<string> { "13D", "11C" }));
            Assert.That(again.BoxesTied, Is.EqualTo(0));
            Assert.That(e.Root.Parts.Count, Is.EqualTo(2));
            Assert.That(e.Root.SymbolBoxes.Count, Is.EqualTo(boxes));

            // a check that now names another type does not change the part that is there
            e.Root.ReviewBoxes![0].Type = "7400";
            PlaceCheckedResult other = e.PlaceCheckedChips();
            Assert.That(other.Skipped, Is.EqualTo(new List<string> { "13D: the card has a 7442 there, the boxes say 7400" }));
            Assert.That(e.FindPart("13D")!.Type, Is.EqualTo("7442"));
        }

        [Test]
        public void TheMcpTool_SaysWhatWasPlacedAndWhatWasLeft()
        {
            // card 1050 has its drawing and its 93 boxes not checked: the tool finds nothing to place
            SheetTools t = new(TestContext.CurrentContext.TestDirectory);
            t.OpenSheet(Sheet2A50, true);
            Assert.That(t.PlaceCheckedChips(), Is.EqualTo("Placed 0 chips from the checked boxes."));
        }
    }
}
