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
    /// The card library (docs/CARD-LIBRARY.md): every card file in sheets/ reads and passes the
    /// whole check, what a card has is found from the file, and the card and I/O sections go
    /// through a write and a read unchanged.
    /// </summary>
    [TestFixture]
    public class CardLibraryFilesTests
    {
        private static readonly string Sheets = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets");
        private static readonly string Catalog = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        [Test]
        public void EveryCardFile_ReadsAndPassesTheCheck()
        {
            List<string> problems = new();
            List<CardEntry> cards = CardLibrary.Scan(Sheets, problems);
            Assert.That(problems, Is.Empty);
            ChipCatalog catalog = new(Catalog);
            StringBuilder failed = new();
            int nd100 = 0;
            int nord10 = 0;
            string sep = Path.DirectorySeparatorChar.ToString();
            for (int i = 0; i < cards.Count; i++)
            {
                Netlist n = NetlistReader.ReadFile(cards[i].File);
                SheetCheckResult r = SheetCheck.Run(n, catalog);
                if (!r.Ok)
                    failed.Append(Path.GetFileName(cards[i].File)).Append(": ").Append(SheetCheck.Report(r)).Append('\n');
                if (cards[i].File.Contains(sep + "demo" + sep))
                    continue;
                if (cards[i].File.Contains(sep + "nd-100" + sep))
                    nd100++;
                if (cards[i].File.Contains(sep + "nord-10" + sep))
                {
                    nord10++;
                    // every NORD-10 card file is a card of the drawings book: its pages are in it
                    Assert.That(cards[i].Facts.OriginalPages, Is.EqualTo(CardHas.InFile), cards[i].File);
                }
                Assert.That(cards[i].Facts.IoDescribed, Is.True, cards[i].File + " has an I/O section");
            }
            Assert.That(failed.ToString(), Is.Empty);
            // 33 ND-100 cards: 31 from the emulated-cards research (3207 among them) and the CPU cards 3033 and 3095; 166 NORD-10
            // cards from the drawings book (2A50 among them)
            Assert.That(nd100, Is.EqualTo(33));
            Assert.That(nord10, Is.EqualTo(166));
        }

        // the CPU cards carry the console terminal (300-307) and the real-time clock (10-13);
        // 3033 and 3095 from the ND-100 and ND-110 manuals, 3202 from SINTRAN and the emulators
        // only (no ND-120 hardware manual is in NDInsight)
        [TestCase("3033-n-100-cpu-cx-version.rsc", "322663(91)", IoConfidence.Proven)]
        [TestCase("3095-n-110-cpu-mm.rsc", "324139", IoConfidence.Proven)]
        [TestCase("3202-n-120-cx-cpu-mm.rsc", "350002", IoConfidence.Inferred)]
        public void TheCpuCards_CarryTheConsoleAndTheClock_WithSources(string file, string part, IoConfidence confidence)
        {
            Netlist n = NetlistReader.ReadFile(Path.Combine(Sheets, "nd-100", file));
            Assert.That(n.Board!.PartNumber, Is.EqualTo(part));
            Assert.That(n.Card!.PhotoLinks!.Count, Is.GreaterThan(0), "photo links from the catalogue");
            Assert.That(n.Io!.Addresses!.Count, Is.EqualTo(2));
            Assert.That((n.Io.Addresses[0].Range, n.Io.Addresses[1].Range), Is.EqualTo(("300-307", "10-13")));
            for (int i = 0; i < 2; i++)
            {
                Assert.That(n.Io.Addresses[i].Source, Is.Not.Empty);
                Assert.That(n.Io.Addresses[i].Confidence, Is.EqualTo(confidence), file);
            }
            bool panel = false;
            for (int i = 0; i < n.Io.Facts!.Count; i++)
                panel |= n.Io.Facts[i].Text.Contains("PANS");
            Assert.That(panel, Is.True, "the panel registers are named");
        }

        [Test]
        public void Detect_DrawnCard_HasEverythingInTheFile()
        {
            Netlist n = NetlistReader.ReadFile(Path.Combine(Sheets, "nord-10", "1050-sync-modem-buffer.rsc"));
            CardFacts f = CardFacts.Detect(n);
            Assert.That(f.ComponentPhoto, Is.EqualTo(CardHas.InFile));
            Assert.That(f.SolderPhoto, Is.EqualTo(CardHas.InFile));
            Assert.That(f.OriginalPages, Is.EqualTo(CardHas.InFile));
            Assert.That(f.PagesInFile, Is.EqualTo(1));
            Assert.That(f.OurDrawing, Is.True);
            Assert.That(f.IoDescribed, Is.True);
        }

        [Test]
        public void Detect_FactsOnlyCard_HasLinkedPhotosAndNoDrawing()
        {
            Netlist n = NetlistReader.ReadFile(Path.Combine(Sheets, "nd-100", "3094-n-100-ethernet-if-ii.rsc"));
            CardFacts f = CardFacts.Detect(n);
            Assert.That(f.ComponentPhoto, Is.EqualTo(CardHas.Linked));
            Assert.That(f.SolderPhoto, Is.EqualTo(CardHas.Linked));
            Assert.That(f.OriginalPages, Is.EqualTo(CardHas.No));
            Assert.That(f.OurDrawing, Is.False);
            Assert.That(f.IoDescribed, Is.True);
            Assert.That(n.Photos, Is.Null, "a card without our drawing packs no photo");
        }

        [Test]
        public void Detect_NamedPageOnly_IsLinked()
        {
            Netlist n = SheetEditor.NewSheet("T", "t", MachineBus.Nord10);
            Assert.That(CardFacts.Detect(n).OriginalPages, Is.EqualTo(CardHas.No));
            n.Card = new CardSection { OriginalPages = new() { new CardOriginalPage { Document = "a book", PdfPage = 3 } } };
            CardFacts f = CardFacts.Detect(n);
            Assert.That(f.OriginalPages, Is.EqualTo(CardHas.Linked));
            Assert.That(f.PagesKnown, Is.EqualTo(1));
            Assert.That(f.IoDescribed, Is.False);
        }

        [Test]
        public void CardAndIoSections_GoThroughWriteAndReadUnchanged()
        {
            Netlist n = SheetEditor.NewSheet("T", "t", MachineBus.Nd100);
            n.Card = new CardSection
            {
                OriginalPages = new() { new CardOriginalPage { Document = "d.pdf", PdfPage = 2, SheetNumber = "2A01", Revision = "1001/II", Confidence = IoConfidence.Proven } },
                PhotoLinks = new() { new CardPhotoLink { Url = "http://norsk-data.com/x.jpg", Side = BoardSide.Solder, Version = "A" } },
                Links = new() { new CardLink { Url = "https://example.org/", What = "a page" } },
                Note = "n",
            };
            n.Io = new IoSection
            {
                Summary = "s",
                Addresses = new() { new IoAddress { Range = "300-307", Ident = "1", Levels = "12 in, 10 out", Confidence = IoConfidence.Proven } },
                Registers = new() { new IoRegister { Offset = "2", Iox = "302", Access = IoAccess.Read, Name = "status", Confidence = IoConfidence.Inferred } },
                Bits = new() { new IoBit { Register = "302", Bit = "3", Name = "ready", Access = IoAccess.ReadWrite, Confidence = IoConfidence.EmulatorOnly } },
                Dma = new IoFact { Text = "no DMA", Confidence = IoConfidence.Unknown },
                Facts = new() { new IoFact { Text = "f", Source = "src", Status = "PROVEN" } },
                Conflicts = new() { new IoConflict { What = "ident", Sides = new() { new IoFact { Text = "5", Source = "a" }, new IoFact { Text = "121", Source = "b" } } } },
                Emulators = new() { new IoEmulator { Emulator = "RetroCore", Code = "X.cs", Wired = "yes" } },
                Documents = new() { "a manual" },
            };
            string once = NetlistReader.Write(n);
            Assert.That(once, Does.Contain("\"emulator-only\""));
            Assert.That(once, Does.Contain("\"read-write\""));
            string twice = NetlistReader.Write(NetlistReader.Parse(once));
            Assert.That(twice, Is.EqualTo(once));
        }

        [Test]
        public void TheReader_RefusesBrokenCardFacts()
        {
            Netlist n = SheetEditor.NewSheet("T", "t", MachineBus.Nd100);
            n.Io = new IoSection { Conflicts = new() { new IoConflict { What = "x" } } };
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.Write(n)), "a conflict without sides");
            n.Io = null;
            n.Card = new CardSection { PhotoLinks = new() { new CardPhotoLink { Url = "photos/a.jpg" } } };
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.Write(n)), "a link that is not a web address");
            n.Card = new CardSection { OriginalPages = new() { new CardOriginalPage { Document = "d", Source = 1 } } };
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.Write(n)), "a source place the sheet does not have");
        }

        [Test]
        public void SetCardFacts_IsOneUndoStep_AndRefusesABrokenOne()
        {
            SheetEditor e = new(SheetEditor.NewSheet("T", "t", MachineBus.Nd100), null) { ReadOnly = false };
            e.SetCardFacts(new CardFactsFile { Io = new IoSection { Facts = new() { new IoFact { Text = "f" } } } });
            Assert.That(e.Root.Io!.Facts, Has.Count.EqualTo(1));
            Assert.Throws<SheetEditException>(() => e.SetCardFacts(new CardFactsFile { Card = new CardSection { Links = new() { new CardLink { Url = "" } } } }));
            Assert.That(e.Root.Card, Is.Null, "a refused change leaves the sheet as it was");
            e.Undo();
            Assert.That(e.Root.Io, Is.Null);
        }
    }
}
