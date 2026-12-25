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

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The exact pin form of a timing entry's from and to (catalog/chips/FORMAT.md, "Naming the
    /// pins of a timing entry"), and that every chip used on a card sheet is written in it.
    /// </summary>
    [TestFixture]
    public class ChipTimingTests
    {
        private static readonly string CatalogFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");
        private static readonly string SheetFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets");

        [Test]
        public void SectionForm_GivesOnePathPerGate_FromThatGatesInputs()
        {
            ChipInfo chip = new ChipCatalog(CatalogFolder).Get("7400")!;
            List<TimingPath> paths = new();
            Assert.That(TimingPins.Resolve("*A, *B", "*Y", chip.Pins, paths), Is.Empty);
            Assert.That(paths.Count, Is.EqualTo(4));
            for (int i = 0; i < paths.Count; i++)
            {
                string to = chip.Pins[paths[i].To].Key;
                string gate = to.Substring(0, 1);
                Assert.That(paths[i].From, Is.Not.Null);
                Assert.That(paths[i].From!.Length, Is.EqualTo(2));
                Assert.That(chip.Pins[paths[i].From![0]].Key, Is.EqualTo(gate + "A"));
                Assert.That(chip.Pins[paths[i].From![1]].Key, Is.EqualTo(gate + "B"));
            }
        }

        [Test]
        public void PinNumbers_BarredNames_AndAny_Resolve()
        {
            ChipInfo chip = new ChipCatalog(CatalogFolder).Get("7474")!;
            List<TimingPath> paths = new();
            // pin 3 is 1CK, pin 6 is /1Q (7474.json)
            Assert.That(TimingPins.Resolve("#3", "/1Q, 1Q", chip.Pins, paths), Is.Empty);
            Assert.That(paths.Count, Is.EqualTo(2));
            Assert.That(chip.Pins[paths[0].From![0]].Number, Is.EqualTo(3));
            Assert.That(chip.Pins[paths[0].To].Number, Is.EqualTo(6));
            Assert.That(TimingPins.Resolve("any", "any", chip.Pins, paths), Is.Empty);
            Assert.That(paths.Count, Is.EqualTo(1));
            Assert.That(paths[0].From, Is.Null);
            Assert.That(paths[0].To, Is.EqualTo(-1));
        }

        [Test]
        public void LooseWords_AreRefused_WithTheReason()
        {
            ChipInfo chip = new ChipCatalog(CatalogFolder).Get("74174")!;
            List<TimingPath> paths = new();
            Assert.That(TimingPins.Resolve("CLOCK", "any Q", chip.Pins, paths), Does.Contain("'any Q' is not a pin"));
            Assert.That(paths, Is.Empty);
            Assert.That(TimingPins.Resolve("*D", "1Q", chip.Pins, paths), Does.Contain("'*'"));
            Assert.That(TimingPins.Resolve("any, CLOCK", "1Q", chip.Pins, paths), Does.Contain("any"));
        }

        // The timing entries that are open in docs/BUGS.md B23 ("Still loose"): the datasheet page
        // does not say which pins they run between, and nothing is guessed. Until 2026-12-25 no
        // card used these chips; the chips placed from the checked boxes brought the 7450 onto 15
        // positions and the 8553 onto 4. The simulator gives these paths its 1 ns unit delay.
        // Only these two entries, by name: any other loose entry fails the test.
        private static readonly string[] OpenInB23 =
        {
            "7450: 7460 expander input -> 1Y",
            "8553: /ENABLE/READ -> IO",
        };

        [Test]
        public void EveryTimingEntry_OfEveryChipOnACardSheet_NamesExactPins()
        {
            ChipCatalog catalog = new(CatalogFolder);
            List<string> problems = new();
            HashSet<string> seen = new();
            List<string> open = new();
            List<TimingPath> paths = new();
            string[] sheets = Directory.GetFiles(SheetFolder, "*.rsc", SearchOption.AllDirectories);
            Assert.That(sheets.Length, Is.GreaterThan(0), "no sheets copied to the test folder");
            for (int s = 0; s < sheets.Length; s++)
            {
                Netlist sheet = NetlistReader.ReadFile(sheets[s]);
                // the sheet's own parts and the parts inside its block definitions (3207)
                List<Part> parts = new(sheet.Parts);
                for (int b = 0; sheet.Blocks != null && b < sheet.Blocks.Count; b++)
                    parts.AddRange(sheet.Blocks[b].Parts);
                for (int p = 0; p < parts.Count; p++)
                {
                    ChipInfo? chip = catalog.Get(parts[p].Type);
                    if (chip == null)
                        continue;
                    string id = chip.ReadFrom ?? chip.Id;
                    string file = Path.Combine(CatalogFolder, "chips", id + ".json");
                    if (!seen.Add(id) || !File.Exists(file))
                        continue;
                    List<TimingArc> arcs = ChipTimingReader.Read(file);
                    for (int a = 0; a < arcs.Count; a++)
                    {
                        string why = TimingPins.Resolve(arcs[a].From, arcs[a].To, chip.Pins, paths);
                        if (why.Length == 0)
                            continue;
                        string entry = id + ": " + arcs[a].From + " -> " + arcs[a].To;
                        if (Array.IndexOf(OpenInB23, entry) >= 0)
                            open.Add(entry);
                        else
                            problems.Add(entry + ": " + why);
                    }
                }
            }
            Assert.That(seen.Count, Is.GreaterThan(50), "the card sheets use more chip files than this");
            Assert.That(problems, Is.Empty, string.Join(Environment.NewLine, problems));
            // the two entries of BUGS.md B23 are still open: 2 lines in the 7450 file, 4 in the 8553
            // file. When one is put right in its chip file this count fails, and the entry is
            // taken out of OpenInB23 and out of B23.
            Assert.That(open.Count, Is.EqualTo(6), string.Join(Environment.NewLine, open));
        }

        [Test]
        public void AFamilyPart_WithNoFileOfItsOwn_DoesNotTakeThePlainPartsDelays()
        {
            // B25: a 74ALS00 has no file and is read from 7400.json (the SN7400's 11/7 ns); those
            // delays are not the 74ALS00's, so it runs with the unit delay, named as such
            ChipInfo chip = new ChipCatalog(CatalogFolder).Get("74ALS00")!;
            Assert.That(chip.ReadFrom, Is.EqualTo("7400"));
            Assert.That(chip.DelaysNotOwn, Is.True);
            LogicSim s = new(Nand("74ALS00"), new ChipCatalog(CatalogFolder));
            s.Set("A", SimValue.High);
            s.Set("B", SimValue.High);
            Assert.That(s.RunUntilStable(1_000_000), Is.True);
            s.Set("A", SimValue.Low);
            s.RunFor(999);
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.Low));
            s.RunFor(1);
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.High));
            bool named = false;
            for (int i = 0; i < s.Notes.Count; i++)
                named |= s.Notes[i].Contains("family delays not known", StringComparison.Ordinal) && s.Notes[i].Contains("74ALS00", StringComparison.Ordinal);
            Assert.That(named, Is.True, string.Join(Environment.NewLine, s.Notes));
        }

        [Test]
        public void AFamilyPart_ReadFromAFileThatNamesIt_KeepsThoseDelays()
        {
            // no plain file holds another family's delays any more (B27): 74LS245 was read from
            // 74245.json here until it got its own file, 74LS245.json, so the rule is checked on
            // the file text alone
            ChipInfo chip = new ChipCatalog(CatalogFolder).Get("74LS245")!;
            Assert.That(chip.ReadFrom, Is.Null, "74LS245 has its own file");
            Assert.That(chip.DelaysNotOwn, Is.False);
            Assert.That(ChipCatalog.NamesPart("{\"sources\":[{\"familyUsed\":\"SN74LS245\"}]}", "74LS245"), Is.True);
            Assert.That(ChipCatalog.NamesPart("{\"sources\":[{\"familyUsed\":\"SN74LS125A\"}]}", "74LS125"), Is.False, "a revision letter is another part");
            Assert.That(ChipCatalog.NamesPart("{\"sources\":[{\"familyUsed\":\"SN74LS245 (J, N)\"}]}", "74LS245"), Is.True);
        }

        [Test]
        public void A74LS00_HasItsOwnFile_WithTheLSFigures()
        {
            // 74LS00.json: SN74LS00 tPLH typ 9 ns (TI SDLS025D page 7); before it was read from
            // 7400.json and ran with the SN7400's 11 ns
            ChipInfo chip = new ChipCatalog(CatalogFolder).Get("74LS00")!;
            Assert.That(chip.ReadFrom, Is.Null);
            LogicSim s = new(Nand("74LS00"), new ChipCatalog(CatalogFolder));
            s.Set("A", SimValue.High);
            s.Set("B", SimValue.High);
            Assert.That(s.RunUntilStable(1_000_000), Is.True);
            s.Set("A", SimValue.Low);
            s.RunFor(8_999);
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.Low));
            s.RunFor(1);
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.High));
        }

        [TestCase("FD1797_02", "/RE", "DRQ", OutputEdge.HighToLow, Description = "TDRR: DRQ goes low on reset (FD179X-02 page 19); was PLH")]
        [TestCase("Z80A_CPU", "PHI", "A0", OutputEdge.DrivenToFloat, Description = "tF(AD) is from the clock (Z80 spec page 9); was from /BUSRQ")]
        [TestCase("AM29864", "T0", "R0", OutputEdge.LowToHigh, Description = "T to R delay (AMD 1985 page 8-62); was missing")]
        [TestCase("75176B", "D", "B", OutputEdge.LowToHigh, Description = "B is a driver output too (SLLS101I page 6, SN75176B: the file's revision B set); was A only")]
        [TestCase("TBP24S41", "/G2", "Q0", OutputEdge.DrivenToFloat, Description = "/G2 disable (TI 1981 page 2-24); was missing")]
        public void DatasheetFix_IsInTheChipFile(string id, string fromPin, string toPin, OutputEdge edge)
        {
            ChipInfo chip = new ChipCatalog(CatalogFolder).Get(id)!;
            List<TimingArc> arcs = ChipTimingReader.Read(Path.Combine(CatalogFolder, "chips", (chip.ReadFrom ?? id) + ".json"), chip.Revision);
            List<TimingPath> paths = new();
            bool found = false;
            for (int a = 0; a < arcs.Count && !found; a++)
            {
                if (arcs[a].Edge != edge || TimingPins.Resolve(arcs[a].From, arcs[a].To, chip.Pins, paths).Length > 0)
                    continue;
                for (int k = 0; k < paths.Count && !found; k++)
                {
                    if (paths[k].To < 0 || chip.Pins[paths[k].To].Key != toPin || paths[k].From == null)
                        continue;
                    for (int f = 0; f < paths[k].From!.Length; f++)
                        found |= chip.Pins[paths[k].From![f]].Key == fromPin;
                }
            }
            Assert.That(found, Is.True, id + ": no " + edge + " entry from " + fromPin + " to " + toPin);
        }

        private static Netlist Nand(string type)
        {
            Netlist n = new() { Format = "nd-netlist", FormatVersion = 1 };
            n.Parts.Add(new Part { Ref = "U1", Type = type });
            string[] nets = { "A:U1.1", "B:U1.2", "Y:U1.3", "VCC:U1.14", "GND:U1.7" };
            for (int i = 0; i < nets.Length; i++)
            {
                int colon = nets[i].IndexOf(':');
                Net net = new() { Name = nets[i].Substring(0, colon), Active = ActiveLevel.None };
                net.Pins.Add(new PinReference { At = nets[i].Substring(colon + 1), Confidence = Confidence.Read });
                n.Nets.Add(net);
            }
            return n;
        }

        [Test]
        public void A74153_DataToY_TakesTheDatasheetsTypicalDelay_NotTheUnitDelay()
        {
            // 74153.json: Data -> Y tPLH typical 12 ns (TI 1976, page 7-167); the entry used to
            // say "Data -> Y", which named no pin, so the simulator took 1 ns
            Netlist n = new() { Format = "nd-netlist", FormatVersion = 1 };
            n.Parts.Add(new Part { Ref = "U1", Type = "74153" });
            string[] nets = { "SA:U1.14", "SB:U1.2", "G:U1.1", "C0:U1.6", "C1:U1.5", "C2:U1.4", "C3:U1.3", "Y:U1.7", "VCC:U1.16", "GND:U1.8" };
            for (int i = 0; i < nets.Length; i++)
            {
                int colon = nets[i].IndexOf(':');
                Net net = new() { Name = nets[i].Substring(0, colon), Active = ActiveLevel.None };
                net.Pins.Add(new PinReference { At = nets[i].Substring(colon + 1), Confidence = Confidence.Read });
                n.Nets.Add(net);
            }
            LogicSim s = new(n, new ChipCatalog(CatalogFolder));
            string[] low = { "SA", "SB", "G", "C0", "C1", "C2", "C3" };
            for (int i = 0; i < low.Length; i++)
                s.Set(low[i], SimValue.Low);
            Assert.That(s.RunUntilStable(1_000_000), Is.True);
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.Low));
            s.Set("C0", SimValue.High);
            s.RunFor(11_999);
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.Low));
            s.RunFor(1);
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.High));
            for (int i = 0; i < s.Notes.Count; i++)
                Assert.That(s.Notes[i], Does.Not.StartWith("Unit delay"), s.Notes[i]);
        }
    }
}
