//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using System.Text;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The helpers the window, the command-line tool and the MCP server share: the sheet check,
    /// the SVG drawing, the page measures, the library folder and the bus use of every card.
    /// </summary>
    [TestFixture]
    public class SharedHelperTests
    {
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1050-sync-modem-buffer.rsc");

        private static ChipCatalog Catalog() => new(DemoSheetLayoutTests.Catalog);

        [Test]
        public void SheetCheck_TheRealSheets_HaveNoProblems_AndListTheirMissingChips()
        {
            SheetCheckResult a = SheetCheck.Run(NetlistReader.ReadFile(Sheet2A50), Catalog());
            Assert.That(a.Ok, Is.True, SheetCheck.Report(a));
            Assert.That(a.Levels, Is.EqualTo(1));
            Assert.That(a.Parts, Is.EqualTo(62));
            Assert.That(a.Pins, Is.EqualTo(612));
            // DM8160 reads 8160.json, the file read from the DM8160 datasheet (ChipCatalog.Get, 2026-11-29)
            // and VP12/12 reads VP12.json by the slash form (ChipCatalog.NameForms, 2026-11-29)
            Assert.That(a.Missing, Is.Empty);
            SheetCheckResult b = SheetCheck.Run(NetlistReader.ReadFile(CardReadingsTests.Sheet3207), Catalog());
            Assert.That(b.Ok, Is.True, SheetCheck.Report(b));
            Assert.That(b.Levels, Is.EqualTo(11), "the top level and ten blocks");
            Assert.That(b.Missing, Does.Contain("HY5010_100"));
            Assert.That(b.MissingParts["HY5010_100"][0], Does.StartWith("F_ND_INT/"));
            Assert.That(SheetCheck.Report(b), Does.EndWith("0 problem(s)\n"));
        }

        [Test]
        public void SheetCheck_FindsAPinTheChipHasNot_AndASupplyPinOffTheSupply()
        {
            Netlist n = NetlistReader.ReadFile(Sheet2A50);
            // 13D is a 7442 (16 pins): pin 40 does not exist, pin 16 is its power pin
            n.Nets[0].Pins.Add(new PinReference { At = "13D.40", Confidence = Confidence.Read });
            Net ba0 = null!;
            for (int i = 0; i < n.Nets.Count; i++)
            {
                if (n.Nets[i].Name == "BA0")
                    ba0 = n.Nets[i];
            }
            ba0.Pins.Add(new PinReference { At = "13D.16", Confidence = Confidence.Read });
            SheetCheckResult r = SheetCheck.Run(n, Catalog());
            Assert.That(r.Ok, Is.False);
            string all = string.Join("\n", r.Problems);
            Assert.That(all, Does.Contain("top: 13D.40 on " + n.Nets[0].Name + ": a 7442 has no pin 40"));
            Assert.That(all, Does.Contain("top: 13D.16 is a power pin of 7442 but is on signal BA0"));
        }

        [Test]
        public void SheetCheck_LeavesTheSheetAsItWas()
        {
            // the check writes the sheet out to read it back; that must not change the format
            // version of the sheet in memory
            Netlist n = NetlistReader.ReadFile(Sheet2A50);
            n.FormatVersion = 1;
            SheetCheckResult r = SheetCheck.Run(n, Catalog());
            Assert.That(n.FormatVersion, Is.EqualTo(1));
            Assert.That(r.Invalid, Is.Null, r.Invalid);
        }

        [Test]
        public void SheetRender_DrawsThePageAsked_AndRefusesAPageThatIsNot()
        {
            Netlist n = NetlistReader.ReadFile(Sheet2A50);
            List<SvgPage> pages = SheetRender.Svg(n, Catalog(), new SvgRequest());
            Assert.That(pages.Count, Is.EqualTo(1));
            Assert.That(pages[0].Id, Is.EqualTo("1"));
            Assert.That(pages[0].Svg, Does.Contain("<svg"));
            List<SvgPage> split = SheetRender.Svg(n, Catalog(), new SvgRequest { Page = "all", Mode = PageLayoutMode.Split });
            Assert.That(split.Count, Is.EqualTo(3), "40 chips are more than one split page");
            Assert.Throws<System.ArgumentException>(() => SheetRender.Svg(n, Catalog(), new SvgRequest { Page = "9" }));
        }

        [Test]
        public void PageStats_ReportBoth_MeasuresACardWithoutPages_WithoutChangingIt()
        {
            Netlist demo = NetlistReader.ReadFile(DemoSheetLayoutTests.Demo);
            Assert.That(CardPages.HasPages(demo), Is.False);
            string report = PageStats.ReportBoth(demo, Catalog(), PageSet.DefaultChipLimit);
            Assert.That(report, Does.StartWith("As the original: 1 drawn page(s)"));
            Assert.That(report, Does.Contain("Split automatically (limit 16 chips)"));
            Assert.That(CardPages.HasPages(demo), Is.False, "measured on a copy");
        }

        [Test]
        public void TheLibrary_IsBesideTheCatalogue_AndBusUseReadsEveryCard()
        {
            string? folder = CardLibrary.FolderBeside(DemoSheetLayoutTests.Catalog);
            Assert.That(folder, Is.EqualTo(Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets")));
            Assert.That(CardLibrary.FolderBeside(null), Is.Null);
            StringBuilder note = new();
            List<BusSignalUse> all = BusUse.OfLibrary(folder, Catalog(), null, null, note, out int cards);
            Assert.That(cards, Is.EqualTo(247), "every card file of the library (34 ND-100 with the 4-slot backwiring, 166 NORD-10, and since 2026-12-30 the 47 ND-500 boards); the demo has no bus");
            Assert.That(note.ToString(), Is.Empty, "one card, one file (owner rule 2026-11-28)");
            bool seen2A50 = false, seen3207 = false;
            for (int i = 0; i < all.Count; i++)
            {
                seen2A50 |= all[i].Card == "2A50";
                seen3207 |= all[i].Card == "3207";
            }
            Assert.That(seen2A50 && seen3207, Is.True);
            // the open sheet stands in for its file
            Netlist open = NetlistReader.ReadFile(Sheet2A50);
            open.Sheet.Id = "2A50";
            List<BusSignalUse> withOpen = BusUse.OfLibrary(folder, Catalog(), open, "open.rsc", new StringBuilder(), out int again);
            Assert.That(again, Is.EqualTo(247));
            bool fromOpen = false;
            for (int i = 0; i < withOpen.Count; i++)
                fromOpen |= withOpen[i].SheetFile == "open.rsc";
            Assert.That(fromOpen, Is.True);
        }

        [Test]
        public void BusUse_TwoCardsWithOneSheetNumber_AreTwoCards()
        {
            // cards 1111 and 1211 both have sheet number 3A11: two cards, not one card stored
            // twice (owner rule 2026-11-29); a card is known by its card number
            string folder = Path.Combine(TestContext.CurrentContext.TestDirectory, "bususe-same-sheet");
            if (Directory.Exists(folder))
                Directory.Delete(folder, true);
            Directory.CreateDirectory(folder);
            try
            {
                string nord10 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10");
                File.Copy(Path.Combine(nord10, "1111-floppy-disc-control.rsc"), Path.Combine(folder, "1111-floppy-disc-control.rsc"));
                File.Copy(Path.Combine(nord10, "1211-mpm-data-buffer-line-driver.rsc"), Path.Combine(folder, "1211-mpm-data-buffer-line-driver.rsc"));
                Assert.That(NetlistReader.ReadFile(Path.Combine(folder, "1111-floppy-disc-control.rsc")).Sheet.Id, Is.EqualTo("3A11"));
                Assert.That(NetlistReader.ReadFile(Path.Combine(folder, "1211-mpm-data-buffer-line-driver.rsc")).Sheet.Id, Is.EqualTo("3A11"));
                StringBuilder note = new();
                BusUse.OfLibrary(folder, Catalog(), null, null, note, out int cards);
                Assert.That(cards, Is.EqualTo(2));
                Assert.That(note.ToString(), Is.Empty, "no card is reported as in two files");
            }
            finally
            {
                Directory.Delete(folder, true);
            }
        }

        [Test]
        public void BusUse_ReadsCardsKeptAsRsx_AndCountsACardInBothKindsOnce()
        {
            // BUGS.md B13: only .rsc files were read, so a card kept as .rsx was left out
            string folder = Path.Combine(TestContext.CurrentContext.TestDirectory, "bususe-rsx");
            if (Directory.Exists(folder))
                Directory.Delete(folder, true);
            Directory.CreateDirectory(folder);
            try
            {
                SheetFile.WriteText(Path.Combine(folder, "a2a50" + SheetFile.ZipEnding), File.ReadAllText(Sheet2A50));
                string text3207 = File.ReadAllText(CardReadingsTests.Sheet3207);
                SheetFile.WriteText(Path.Combine(folder, "b3207" + SheetFile.TextEnding), text3207);
                SheetFile.WriteText(Path.Combine(folder, "b3207" + SheetFile.ZipEnding), text3207);
                StringBuilder note = new();
                List<BusSignalUse> all = BusUse.OfLibrary(folder, Catalog(), null, null, note, out int cards);
                Assert.That(cards, Is.EqualTo(2), "2A50 from its .rsx, 3207 once");
                Assert.That(note.ToString(), Is.EqualTo("Card 3207 is in two files; b3207.rsc is used. "));
                bool seen2A50 = false, rsx3207 = false;
                for (int i = 0; i < all.Count; i++)
                {
                    seen2A50 |= all[i].Card == "2A50";
                    rsx3207 |= all[i].Card == "3207" && SheetFile.IsZipPath(all[i].SheetFile);
                }
                Assert.That(seen2A50, Is.True, "the card kept only as .rsx is in the report");
                Assert.That(rsx3207, Is.False, "the .rsc file of 3207 is the one used");
            }
            finally
            {
                Directory.Delete(folder, true);
            }
        }
    }
}
