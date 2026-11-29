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

        [Test]
        public void EveryTimingEntry_OfEveryChipOnACardSheet_NamesExactPins()
        {
            ChipCatalog catalog = new(CatalogFolder);
            List<string> problems = new();
            HashSet<string> seen = new();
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
                        if (why.Length > 0)
                            problems.Add(id + ": " + arcs[a].From + " -> " + arcs[a].To + ": " + why);
                    }
                }
            }
            Assert.That(seen.Count, Is.GreaterThan(50), "the card sheets use more chip files than this");
            Assert.That(problems, Is.Empty, string.Join(Environment.NewLine, problems));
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
