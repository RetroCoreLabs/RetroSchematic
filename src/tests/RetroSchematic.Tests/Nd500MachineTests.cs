//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Recognition;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The ND-500 as a card's machine: the bus value in the file, the board type
    /// (catalog/boards/nd500-card.json) with the grid printed on the boards, the catalogue's
    /// machine code, and the places that pick a grid or a catalogue from the machine.
    /// </summary>
    [TestFixture]
    public class Nd500MachineTests
    {
        private static readonly string Catalog = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        private static BoardTemplate Nd500() => BoardTemplate.Find(Catalog, "nd500-card")!;

        [Test]
        public void TheBus_IsWrittenAsNd500_AndReadBack()
        {
            Netlist n = SheetEditor.NewSheet("5106", "Sequencer", MachineBus.Nd500);
            string json = NetlistReader.Write(n);
            Assert.That(json, Does.Contain("\"bus\": \"nd-500\""));
            Assert.That(NetlistReader.Parse(json).Sheet.Bus, Is.EqualTo(MachineBus.Nd500));
            Assert.That(SheetSession.BusText(MachineBus.Nd500), Is.EqualTo("ND-500"));
            Assert.That(SimBus.BusWord(MachineBus.Nd500), Is.EqualTo("ND-500"));
            Assert.That(SimBus.TryParseBus("ND-500", out MachineBus b), Is.True);
            Assert.That(b, Is.EqualTo(MachineBus.Nd500));
        }

        [Test]
        public void TheOlderBusValues_KeepTheirNumbers()
        {
            // the new value was added last: nothing that stored a number changes meaning
            Assert.That((int)MachineBus.Unknown, Is.EqualTo(0));
            Assert.That((int)MachineBus.Nord10, Is.EqualTo(1));
            Assert.That((int)MachineBus.Nd100, Is.EqualTo(2));
            Assert.That((int)MachineBus.Nd500, Is.EqualTo(3));
        }

        [Test]
        public void TheBoardType_HasThePrintedGrid()
        {
            BoardTemplate t = Nd500();
            Assert.That((t.Size.WidthMm, t.Size.HeightMm), Is.EqualTo((405.0, 280.0)), "the ND PCB catalogue's size");
            Assert.That(t.NdSystem, Is.EqualTo("ND-500"));
            GridColumns c = t.ColumnsFor(null)!;
            Assert.That((c.First, c.Last, c.PitchMm), Is.EqualTo((1, 34, 11.43)));
            Assert.That(c.CountFrom, Is.EqualTo("right"), "number 1 is at the plug-D corner");
            Assert.That(t.CodeRangeFor(null, null)!.ToString(), Is.EqualTo("1-34 ABCDEFGH"));
            // the bands lie edge to edge from the plug edge to the far edge
            Assert.That(t.Rows![0].FromMm, Is.EqualTo(0));
            for (int i = 1; i < t.Rows.Count; i++)
                Assert.That(t.Rows[i].FromMm, Is.EqualTo(t.Rows[i - 1].ToMm), t.Rows[i].Name);
            Assert.That(t.Rows[t.Rows.Count - 1].ToMm, Is.EqualTo(t.Size.HeightMm));
        }

        [Test]
        public void ACode_GivesItsCell_CountedFromThePlugDCorner()
        {
            BoardTemplate t = Nd500();
            Assert.That(PcbGrid.Cell(t, null, t.Rows, "1A", out double x1, out double y1, out double w1, out double h1), Is.True);
            // number 1 is centred 12.9 mm from the right edge of the 405 mm board
            Assert.That(x1 + (w1 / 2), Is.EqualTo(405 - 12.9).Within(1e-9));
            Assert.That(w1, Is.EqualTo(11.43).Within(1e-9));
            Assert.That((y1, h1), Is.EqualTo((0.0, 51.3)));
            Assert.That(PcbGrid.Cell(t, null, t.Rows, "34H", out double x34, out _, out _, out _), Is.True);
            Assert.That(x34 + (11.43 / 2), Is.EqualTo(405 - 12.9 - (33 * 11.43)).Within(1e-9));
            Assert.That(PcbGrid.Cell(t, null, t.Rows, "35A", out _, out _, out _, out _), Is.False, "34 is the last number");
            Assert.That(PcbGrid.Cell(t, null, t.Rows, "5J", out _, out _, out _, out _), Is.False, "H is the last letter");
        }

        [Test]
        public void TheBoardType_IsPickedFromTheBoardFacts_OrTheBus()
        {
            Netlist byBus = SheetEditor.NewSheet("5106", "Sequencer", MachineBus.Nd500);
            Assert.That(BoardTemplate.IdForBoard(byBus), Is.Null, "the board facts name no machine yet");
            Assert.That(BoardTemplate.IdFor(byBus), Is.EqualTo("nd500-card"));
            Assert.That(BoardTemplate.CodeRangeOf(Catalog, byBus)!.ToString(), Is.EqualTo("1-34 ABCDEFGH"));
            Netlist byBoard = SheetEditor.NewSheet("5106", "Sequencer");
            byBoard.Board = new BoardSection { NdSystem = "ND-500" };
            Assert.That(BoardTemplate.IdForBoard(byBoard), Is.EqualTo("nd500-card"));
            Assert.That(BoardTemplate.IdFor(byBoard), Is.EqualTo("nd500-card"));
            // the two older machines as before
            Assert.That(BoardTemplate.IdFor(SheetEditor.NewSheet("x", "x", MachineBus.Nd100)), Is.EqualTo("nd100-card"));
            Assert.That(BoardTemplate.IdFor(SheetEditor.NewSheet("x", "x", MachineBus.Nord10)), Is.EqualTo("nord10-card"));
            Assert.That(BoardTemplate.IdFor(SheetEditor.NewSheet("x", "x")), Is.Null);
        }

        [Test]
        public void TheCatalogueCode500_IsNd500_AndOtherMachinesStayEmpty()
        {
            Assert.That(PcbCatalogue.MachineName("500"), Is.EqualTo("ND-500"));
            Assert.That(PcbCatalogue.MachineName("5000"), Is.Null);
            Assert.That(PcbCatalogue.MachineName("other"), Is.Null);
        }

        [Test]
        public void ThePageReader_ReadsCodesInTheNd500Range()
        {
            Assert.That(PageAnalyser.GridOf(MachineBus.Nd500), Is.EqualTo(BoardGrid.Nd500));
            Assert.That(PageAnalyser.GridOf(MachineBus.Nd100), Is.EqualTo(BoardGrid.Nd100));
            Assert.That(PageAnalyser.GridOf(MachineBus.Nord10), Is.EqualTo(BoardGrid.Nord10));
            Assert.That(PageAnalyser.GridOf(null), Is.EqualTo(BoardGrid.Nord10), "as before for a card that does not say");
            Assert.That(PageAnalyser.RangeOf(BoardGrid.Nd500).ToString(), Is.EqualTo("1-34 ABCDEFGH"));
            // the fixed range and the board type file say the same
            Assert.That(Nd500().CodeRangeFor(null, null), Is.EqualTo(PageAnalyser.RangeOf(BoardGrid.Nd500)));

            // the ND-500 drawings draw chips in columns, one part per chip: the board type says so, and
            // the range handed to the page reader carries it; the older machines' types do not
            Assert.That(Nd500().StackedChips, Is.True);
            Assert.That(Nd500().CodeRangeFor(null, null)!.StackedChips, Is.True);
            Assert.That(BoardTemplate.Find(Catalog, "nd100-card")!.CodeRangeFor(null, null)!.StackedChips, Is.False);
            Assert.That(BoardTemplate.Find(Catalog, "nord10-card")!.StackedChips, Is.False);
            Assert.That(PageAnalyser.RangeOf(BoardGrid.Nd100).StackedChips, Is.False);
            Assert.That(PageAnalyser.RangeOf(BoardGrid.Nord10).StackedChips, Is.False);

            // the ND-500 drawings are read with the letter network taught their hand; the older machines
            // keep the program's first one
            Assert.That(Nd500().LetterNetwork, Is.EqualTo("letters-B"));
            Assert.That(Nd500().CodeRangeFor(null, null)!.LetterNetwork, Is.EqualTo("letters-B"));
            Assert.That(BoardTemplate.Find(Catalog, "nd100-card")!.CodeRangeFor(null, null)!.LetterNetwork, Is.Null);
            Assert.That(BoardTemplate.Find(Catalog, "nord10-card")!.LetterNetwork, Is.Null);
            Assert.That(PageAnalyser.RangeOf(BoardGrid.Nd100).LetterNetwork, Is.Null);
            Assert.That(PageAnalyser.RangeOf(BoardGrid.Nord10).LetterNetwork, Is.Null);
            Assert.That(File.Exists(Path.Combine(PageAnalyser.DefaultModelsDir, PageAnalyser.LetterNetworkFile("letters-B"))), Is.True);
        }

        /// <summary>
        /// A letter network's name is a plain file name stem; a stored reading remembers the named
        /// network's file beside the three every run has; a name with no file is said plainly.
        /// </summary>
        [Test]
        public void ANamedLetterNetwork_IsAPlainName_IsInTheStoredReadingsKey_AndMustBeThere()
        {
            Assert.That(PageAnalyser.LetterNetworkFile("letters-B"), Is.EqualTo("letters-B.onnx"));
            Assert.Throws<ArgumentException>(() => PageAnalyser.LetterNetworkFile("../letters-B"));
            Assert.Throws<ArgumentException>(() => PageAnalyser.LetterNetworkFile("a.b"));
            Assert.Throws<ArgumentException>(() => PageAnalyser.LetterNetworkFile(""));

            byte[] picture = { 1, 2, 3 };
            HashSet<string> ids = new() { "7400" };
            string models = PageAnalyser.DefaultModelsDir;
            AnalysisKey old = StoredAnalysis.KeyFor(picture, 300, new CodeRange(1, 34, "ABCDEFGH"), null, ids, models, 0.3, true);
            AnalysisKey nd500 = StoredAnalysis.KeyFor(picture, 300, Nd500().CodeRangeFor(null, null)!, null, ids, models, 0.3, true);
            AnalysisKey byGrid = StoredAnalysis.KeyFor(picture, 300, BoardGrid.Nd500, null, ids, models, 0.3, true);
            Assert.That(old.Models.Length, Is.EqualTo(StoredAnalysis.ModelFiles.Length));
            // 2026-12-31: the ND-500 type's drawings stack chips, so the network their chip type notes
            // are read with (notes-A) is in the key as well, after the letter network
            Assert.That(nd500.Models.Length, Is.EqualTo(old.Models.Length + 2));
            Assert.That(nd500.Models[^2], Does.StartWith("letters-B.onnx:"));
            Assert.That(nd500.Models[^1], Does.StartWith(PageAnalyser.NoteNetworkFile + ":"));
            Assert.That(File.Exists(Path.Combine(models, PageAnalyser.NoteNetworkFile)), Is.True);
            Assert.That(byGrid.Models, Is.EqualTo(nd500.Models));
            Assert.That(StoredAnalysis.KeyFor(picture, 300, BoardGrid.Nd100, null, ids, models, 0.3, true).Models.Length, Is.EqualTo(old.Models.Length));

            using PageAnalyser analyser = new(models);
            GreyImage page = new(64, 64, new byte[64 * 64]);
            Assert.Throws<FileNotFoundException>(() => analyser.Analyse(page, new CodeRange(1, 34, "ABCDEFGH") { LetterNetwork = "letters-none" }, ids));
        }

        [Test]
        public void TheCatalogues_AreEmptyForNd500_AndNeverBorrowAnotherMachines()
        {
            // no signal or connector file is written for the ND-500 CPU crate yet
            Assert.That(BusCatalog.IsFor("ND-500", MachineBus.Nd500), Is.True);
            Assert.That(BusCatalog.IsFor("ND-500 CPU crate", MachineBus.Nd500), Is.True);
            Assert.That(BusCatalog.IsFor("ND-100", MachineBus.Nd500), Is.False);
            Assert.That(BusCatalog.IsFor("NORD-10", MachineBus.Nd500), Is.False);
            Assert.That(BusCatalog.IsFor("ND-500", MachineBus.Nd100), Is.False);
            Assert.That(BusCatalog.IsFor("ND-500", MachineBus.Nord10), Is.False);
            Assert.That(BusCatalog.Load(Catalog, MachineBus.Nd500).Signals.Count, Is.EqualTo(0));
        }

        [Test]
        public void TwoBoardsWithOneCardNumber_AreTwoCards()
        {
            // ND gave card number 5110 to both 324310 (Cache Control) and 324164 (Memory Channel Control)
            string folder = Path.Combine(TestContext.CurrentContext.TestDirectory, "nd500-two-boards");
            if (Directory.Exists(folder))
                Directory.Delete(folder, true);
            Directory.CreateDirectory(folder);
            try
            {
                Netlist a = SheetEditor.NewSheet("5110", "CACHE CONTROL", MachineBus.Nd500);
                a.Board = new BoardSection { Number = "5110", PartNumber = "324310" };
                Netlist b = SheetEditor.NewSheet("5110", "MEMORY CHANNEL CONTROL", MachineBus.Nd500);
                b.Board = new BoardSection { Number = "5110", PartNumber = "324164" };
                SheetFile.WriteText(Path.Combine(folder, "324310.rsc"), NetlistReader.Write(a));
                SheetFile.WriteText(Path.Combine(folder, "324164.rsc"), NetlistReader.Write(b));
                // the same board twice is still one card
                SheetFile.WriteText(Path.Combine(folder, "324164-copy.rsc"), NetlistReader.Write(b));
                System.Text.StringBuilder note = new();
                BusUse.OfLibrary(folder, new ChipCatalog(Catalog), null, null, note, out int cards);
                Assert.That(cards, Is.EqualTo(2));
                Assert.That(note.ToString(), Is.EqualTo("Card 5110 is in two files; 324164.rsc is used. "));
            }
            finally
            {
                Directory.Delete(folder, true);
            }
        }

        [Test]
        public void TheSimulator_RefusesTheNd500Bus_UntilItHasACatalogue()
        {
            Netlist n = SheetEditor.NewSheet("5106", "Sequencer", MachineBus.Nd500);
            LogicSim sim = new(n, new ChipCatalog(Catalog));
            Assert.That(() => sim.ChooseBus(MachineBus.Nd500), Throws.ArgumentException.With.Message.Contains("No bus catalogue for ND-500"));
            Assert.That(SimScript.NoCycle(MachineBus.Nd500, "write"), Does.Contain("no IOX cycle"));
        }
    }
}
