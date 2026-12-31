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

        private const string IoDevicesSource = "nd100-definitions specs/io-devices.json (no source given)";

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
            int nd500 = 0;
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
                if (cards[i].File.Contains(sep + "nd-500" + sep))
                {
                    nd500++;
                    // An ND-500 card file is one board of the ND-500 CPU crate. ND gave several boards the same
                    // card number, so the part number tells them apart: every file has it and is named by it.
                    Assert.That(n.Board?.PartNumber, Is.Not.Null.And.Not.Empty, cards[i].File);
                    Assert.That(Path.GetFileName(cards[i].File), Does.StartWith(n.Board!.PartNumber + "-" + n.Sheet.Id + "-"), cards[i].File);
                    Assert.That(n.Board.NdSystem, Is.EqualTo("ND-500"), cards[i].File);
                    Assert.That(n.Sheet.Bus, Is.EqualTo(MachineBus.Nd500), cards[i].File);
                    Assert.That((n.Sources?.Count ?? 0) > 0 || n.Board.FactSources != null, Is.True, cards[i].File + " has pages or catalogue facts");
                    // The page for the web browser is built without the ND-500 board photos (RetroSchematic.Browser.csproj)
                    // and fetches each from the ND PCB catalogue's site, so every one says where it is there.
                    for (int p = 0; n.Photos != null && p < n.Photos.Count; p++)
                        Assert.That(PcbCatalogue.CatalogueFileProblem(n.Photos[p].CatalogueFile), Is.Null, cards[i].File + ": " + n.Photos[p].File);
                    // The I/O section is what a card does on the NORD-10 or ND-100 bus (IOX addresses, registers,
                    // DMA). An ND-500 CPU board is not on that bus, and nothing is read off its drawing yet, so it
                    // has no I/O section to demand (2026-12-30).
                    continue;
                }
                Assert.That(cards[i].Facts.IoDescribed, Is.True, cards[i].File + " has an I/O section");
            }
            Assert.That(failed.ToString(), Is.Empty);
            // 34 ND-100 files: 31 cards from the emulated-cards research (3207 among them), the CPU cards 3033 and 3095, and the 4-slot backwiring 324409 (2026-11-30); 166 NORD-10
            // cards from the drawings book (2A50 among them)
            Assert.That(nd100, Is.EqualTo(34));
            Assert.That(nord10, Is.EqualTo(166));
            // 2026-12-30: 30 ND-500 boards with a drawing of their own and 17 more from the ND PCB catalogue
            Assert.That(nd500, Is.EqualTo(47));
        }

        // the CPU cards carry the console terminal (300-307) and the real-time clock (10-13) as
        // devices built onto the board (io.builtIn), each with the source that puts it there:
        // 3033 and 3095 from the ND-100 and ND-110 manuals, 3202 from the ND-110/ND-120
        // Microprogrammer's Guide and the catalogue. The CPU card itself has no IOX address
        // (owner, 2026-11-30); the old test held the console address as the card's own.
        [TestCase("3033-n-100-cpu-cx-version.rsc", "322663(91)")]
        [TestCase("3095-n-110-cpu-mm.rsc", "324139")]
        [TestCase("3202-n-120-cx-cpu-mm.rsc", "350002")]
        public void TheCpuCards_CarryTheConsoleAndTheClock_WithSources(string file, string part)
        {
            Netlist n = NetlistReader.ReadFile(Path.Combine(Sheets, "nd-100", file));
            Assert.That(n.Board!.PartNumber, Is.EqualTo(part));
            Assert.That(n.Card!.PhotoLinks!.Count, Is.GreaterThan(0), "photo links from the catalogue");
            Assert.That(n.Io!.Addresses, Is.Null.Or.Empty, "a CPU card answers at no address of its own");
            Assert.That(n.Io.BuiltIn!.Count, Is.EqualTo(2));
            Assert.That((n.Io.BuiltIn[0].Range, n.Io.BuiltIn[1].Range), Is.EqualTo(("300-307", "10-13")));
            for (int i = 0; i < 2; i++)
            {
                Assert.That(n.Io.BuiltIn[i].Source, Is.Not.Empty);
                Assert.That(n.Io.BuiltIn[i].Confidence, Is.EqualTo(IoConfidence.Proven), file);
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
            // 3105 8-terminal telex interface: facts only, no drawing found in the local scans (BUGS.md B51).
            // 3094 was the example until its five ND sheets were stored (2026-12-09), then 3101 PIOC until
            // its five drawing pages and photos were imported (2026-12-23).
            Netlist n = NetlistReader.ReadFile(Path.Combine(Sheets, "nd-100", "3105-n-100-8-term-telex-if.rsc"));
            CardFacts f = CardFacts.Detect(n);
            Assert.That(f.ComponentPhoto, Is.EqualTo(CardHas.Linked));
            Assert.That(f.SolderPhoto, Is.EqualTo(CardHas.Linked));
            Assert.That(f.OriginalPages, Is.EqualTo(CardHas.No));
            Assert.That(f.OurDrawing, Is.False);
            Assert.That(f.IoDescribed, Is.True);
            Assert.That(n.Photos, Is.Null, "a card without our drawing packs no photo");
        }

        [Test]
        public void Detect_3094_HasItsFiveNdSheetsInTheFile_AndNoDrawingOfOurs()
        {
            Netlist n = NetlistReader.ReadFile(Path.Combine(Sheets, "nd-100", "3094-n-100-ethernet-if-ii.rsc"));
            CardFacts f = CardFacts.Detect(n);
            Assert.That(f.OriginalPages, Is.EqualTo(CardHas.InFile));
            Assert.That(f.PagesInFile, Is.EqualTo(5));
            Assert.That(f.OurDrawing, Is.False);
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
        public void Unsourced_IsTrustedBelowManualsSintranAndEmulators_AndAboveUnknown()
        {
            int unsourced = IoTrust.Rank(IoConfidence.Unsourced);
            Assert.That(unsourced, Is.LessThan(IoTrust.Rank(IoConfidence.Proven)), "ND manuals and drawings");
            Assert.That(unsourced, Is.LessThan(IoTrust.Rank(IoConfidence.Inferred)), "SINTRAN source");
            Assert.That(unsourced, Is.LessThan(IoTrust.Rank(IoConfidence.EmulatorOnly)), "emulator code");
            Assert.That(unsourced, Is.GreaterThan(IoTrust.Rank(IoConfidence.Unknown)), "a value is more than no value");
            Assert.That(IoTrust.Rank(IoConfidence.Proven), Is.GreaterThan(IoTrust.Rank(IoConfidence.Inferred)));
            Assert.That(IoTrust.Rank(IoConfidence.Inferred), Is.GreaterThan(IoTrust.Rank(IoConfidence.EmulatorOnly)));
        }

        [Test]
        public void Unsourced_IsWrittenAndReadBack()
        {
            Netlist n = SheetEditor.NewSheet("T", "t", MachineBus.Nd100);
            n.Io = new IoSection { Facts = new() { new IoFact { Text = "f", Source = "nd100-definitions specs/io-devices.json (no source given)", Confidence = IoConfidence.Unsourced } } };
            string once = NetlistReader.Write(n);
            Assert.That(once, Does.Contain("\"unsourced\""));
            Assert.That(NetlistReader.Parse(once).Io!.Facts![0].Confidence, Is.EqualTo(IoConfidence.Unsourced));
        }

        [Test]
        public void IoDevicesJsonFacts_AreAllMarkedUnsourced()
        {
            // Every entry taken from the owner's io-devices.json (docs/IO-DEVICES-COMPARE.md) carries
            // that source; only those upgraded from a named ND manual may be marked higher.
            string[] files = Directory.GetFiles(Path.Combine(Sheets, "nd-100"), "*.rsc");
            int seen = 0;
            for (int i = 0; i < files.Length; i++)
            {
                IoSection? io = NetlistReader.Parse(File.ReadAllText(files[i])).Io;
                if (io == null)
                {
                    continue;
                }
                List<IoRegister> regs = io.Registers ?? new List<IoRegister>();
                List<IoBit> bits = io.Bits ?? new List<IoBit>();
                for (int k = 0; k < regs.Count; k++)
                {
                    if (regs[k].Source == IoDevicesSource)
                    {
                        seen++;
                        Assert.That(regs[k].Confidence, Is.EqualTo(IoConfidence.Unsourced), files[i]);
                    }
                }
                for (int k = 0; k < bits.Count; k++)
                {
                    if (bits[k].Source == IoDevicesSource)
                    {
                        seen++;
                        Assert.That(bits[k].Confidence, Is.EqualTo(IoConfidence.Unsourced), files[i]);
                    }
                }
            }
            Assert.That(seen, Is.GreaterThan(0), "the comparison added entries");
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

        // owner, 2026-11-30: the CPU card is the originator of IOX, not a device waiting for
        // its address to be proven. Each CPU card says so (role cpu), lists the bus signals it
        // drives (every signal the NORD-100 backplane table gives with C, the CPU, as a
        // source) and the cycles it starts, and has no address of its own; the console
        // terminal and the clock are devices built onto the board.
        [TestCase("3002")]
        [TestCase("3033")]
        [TestCase("3095")]
        [TestCase("3202")]
        public void ACpuCard_IssuesIox_AndHasNoAddressOfItsOwn(string card)
        {
            string[] files = Directory.GetFiles(Path.Combine(Sheets, "nd-100"), card + "-*.rsc");
            Assert.That(files.Length, Is.EqualTo(1));
            IoSection io = NetlistReader.ReadFile(files[0]).Io!;
            Assert.That(io.Role, Is.EqualTo(CardRole.Cpu));
            Assert.That(io.Addresses, Is.Null.Or.Empty);
            Assert.That(io.Summary, Does.Contain("issues every IOX cycle"));

            // the catalogue's CPU-driven signals, worked out here from its own table notes
            List<string> want = new();
            using (System.Text.Json.JsonDocument doc = System.Text.Json.JsonDocument.Parse(File.ReadAllText(Path.Combine(Catalog, "signals", "nd-bus-nd100.json"))))
            {
                System.Text.Json.JsonElement sig = doc.RootElement.GetProperty("signals");
                for (int i = 0; i < sig.GetArrayLength(); i++)
                {
                    string note = sig[i].GetProperty("direction").TryGetProperty("note", out System.Text.Json.JsonElement nn) ? nn.GetString()! : "";
                    System.Text.RegularExpressions.Match m = System.Text.RegularExpressions.Regex.Match(note, "source (?:and used both )?([A-Z]+)");
                    if (m.Success && m.Groups[1].Value.Contains('C'))
                        want.Add(sig[i].GetProperty("name").GetString()!);
                }
            }
            List<string> got = new();
            for (int i = 0; i < io.Drives!.Count; i++)
                got.Add(io.Drives[i].Signal);
            Assert.That(got, Is.EquivalentTo(want));
            Assert.That(want, Does.Contain("BIOXE").And.Contain("BAPR").And.Contain("BINACK").And.Contain("BD23"));
            Assert.That(io.Cycles!.Count, Is.EqualTo(2));
            Assert.That(io.Cycles[0].Name + "," + io.Cycles[1].Name, Is.EqualTo("iox write,iox read"));
            // ND-100 CPUs: the NORD-100 manual's own table; ND-110 and ND-120: the same plug is
            // only stated in NDInsight, so inferred
            IoConfidence c = card == "3095" || card == "3202" ? IoConfidence.Inferred : IoConfidence.Proven;
            Assert.That(io.Drives[0].Confidence, Is.EqualTo(c));
            Assert.That(io.BuiltIn!.Count, Is.EqualTo(2));
            Assert.That(io.BuiltIn[0].Name, Does.StartWith("Console terminal 1"));
            Assert.That(io.BuiltIn[0].Range, Is.EqualTo("300-307"));
            Assert.That(io.BuiltIn[1].Name, Is.EqualTo("Real-time clock"));
            Assert.That(io.BuiltIn[1].Range, Is.EqualTo("10-13"));
            Assert.That(io.BuiltIn[0].Confidence, Is.EqualTo(IoConfidence.Proven), "a source puts it on the card");
        }

        // every ND-100 card file says whether it is the CPU or a device
        [Test]
        public void EveryNd100CardFile_HasARole()
        {
            string[] files = Directory.GetFiles(Path.Combine(Sheets, "nd-100"), "*.rsc");
            int cpus = 0;
            List<string> missing = new();
            for (int i = 0; i < files.Length; i++)
            {
                CardRole? r = NetlistReader.ReadFile(files[i]).Io?.Role;
                if (r == null)
                    missing.Add(Path.GetFileName(files[i]));
                else if (r == CardRole.Cpu)
                    cpus++;
            }
            Assert.That(missing, Is.Empty);
            Assert.That(cpus, Is.EqualTo(4), "3002, 3033, 3095, 3202");
        }

        [Test]
        public void TheReader_RefusesACpuWithAddresses_AndADeviceThatStartsCycles()
        {
            Netlist n = SheetEditor.NewSheet("T", "t", MachineBus.Nd100);
            n.Io = new IoSection { Role = CardRole.Cpu, Addresses = new() { new IoAddress { Range = "300-307" } } };
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.Write(n)), "a CPU card with an address of its own");
            n.Io = new IoSection
            {
                Role = CardRole.Cpu,
                BuiltIn = new() { new IoBuiltIn { Name = "Console terminal 1", Range = "300-307" } },
                Registers = new() { new IoRegister { Offset = "0", Iox = "300", Note = "Console terminal 1 - registers" } },
            };
            Netlist back = NetlistReader.Parse(NetlistReader.Write(n));
            Assert.That(back.Io!.Role, Is.EqualTo(CardRole.Cpu), "a register of a built-in device is fine");
            Assert.That(back.Io.BuiltIn![0].Range, Is.EqualTo("300-307"));
            n.Io.Registers[0].Note = "CPU-side registers that answer IOX addresses";
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.Write(n)), "a register that belongs to no built-in device");
            n.Io = new IoSection { Role = CardRole.Device, Cycles = new() { new IoCycle { Name = "iox read" } } };
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.Write(n)), "a device that starts IOX cycles");
            n.Io = new IoSection { Role = CardRole.Cpu, Drives = new() { new IoDrive { Signal = "" } } };
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.Write(n)), "a driven signal without a name");
            n.Io = new IoSection { Role = CardRole.Backplane, Addresses = new() { new IoAddress { Range = "300-307" } } };
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.Write(n)), "a backplane with an IOX address");
            n.Io = new IoSection { Role = CardRole.Backplane, Facts = new() { new IoFact { Text = "4 slots" } } };
            Assert.That(NetlistReader.Parse(NetlistReader.Write(n)).Io!.Role, Is.EqualTo(CardRole.Backplane), "a backplane with only facts reads back");
        }
    }
}
