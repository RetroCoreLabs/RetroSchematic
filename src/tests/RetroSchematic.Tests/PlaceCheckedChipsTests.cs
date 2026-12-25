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
