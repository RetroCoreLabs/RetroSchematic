//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// Family parts with pins or delays of their own (BUGS.md B26 and the four plain files that held
    /// LS figures): the 74LS51's own pinout, the 3207 card's 23H wiring read again from the drawing,
    /// and plain files that hold the plain part's figures or none.
    /// </summary>
    [TestFixture]
    public class ChipFamilyFileTests
    {
        private static readonly string CatalogFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        private static readonly string Sheet3207 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3207-scsi-floppy.rsc");

        [TestCase(1, "1A")]
        [TestCase(9, "1D")]
        [TestCase(10, "1E")]
        [TestCase(11, "1F")]
        [TestCase(12, "1B")]
        [TestCase(13, "1C")]
        [TestCase(2, "2A")]
        [TestCase(6, "2Y")]
        [TestCase(8, "1Y")]
        public void A74LS51_HasItsOwnPins(int pin, string name)
        {
            // TI 1976 TTL Data Book page 5-16: the 'LS51 is 2-wide 3-input plus 2-wide 2-input;
            // read from 7451.json, pins 11 and 12 were "no connection" and pin 13 was 1B
            ChipInfo chip = new ChipCatalog(CatalogFolder).Get("74LS51")!;
            Assert.That(chip.ReadFrom, Is.Null);
            string found = "";
            for (int i = 0; i < chip.Pins.Count; i++)
            {
                if (chip.Pins[i].Number == pin)
                    found = chip.Pins[i].Key;
            }
            Assert.That(found, Is.EqualTo(name));
        }

        [Test]
        public void A74LS51_Gate1_NeedsAllThreeInputs_AndTakesTheLSDelay()
        {
            // 1Y = NOT(1A 1B 1C + 1D 1E 1F); tPHL typ 12.5 ns (page 6-31, 'LS51)
            Netlist n = OnePart("74LS51", "A:U1.1", "B:U1.12", "C:U1.13", "D:U1.9", "E:U1.10", "F:U1.11", "Y:U1.8", "VCC:U1.14", "GND:U1.7");
            LogicSim s = new(n, new ChipCatalog(CatalogFolder));
            string[] inputs = { "A", "B", "C", "D", "E", "F" };
            for (int i = 0; i < inputs.Length; i++)
                s.Set(inputs[i], SimValue.Low);
            s.Set("A", SimValue.High);
            s.Set("B", SimValue.High);
            Assert.That(s.RunUntilStable(1_000_000), Is.True);
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.High), "two of three inputs high");
            s.Set("C", SimValue.High);
            s.RunFor(12_499);
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.High));
            s.RunFor(1);
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.Low));
        }

        [Test]
        public void Card3207_23H_HasTheDrawingsPinNumbers()
        {
            // ND-350007-A1 page 10, 23H (74LS51): 2MHZ~ on pin 2, 16H pin 2 on pin 3, 1MHZ~ on
            // pin 4, EN5CLK on pin 5, FCLK on pin 6; the sheet had 4 and 5 the other way
            Netlist n = NetlistReader.ReadFile(Sheet3207);
            Assert.That(PinOn(n, "1MHZ"), Is.EqualTo("23H.4"));
            Assert.That(PinOn(n, "EN5CLK"), Is.EqualTo("23H.5"));
            Assert.That(PinOn(n, "2MHZ"), Is.EqualTo("23H.2"));
            Assert.That(PinOn(n, "16H_2"), Is.EqualTo("23H.3"));
            Assert.That(PinOn(n, "FCLK"), Is.EqualTo("23H.6"));
        }

        [Test]
        public void A74125_RunsWithTheSN74125Delay_NotTheLSOne()
        {
            // SDLS044A page 5: SN74125 tPHL typ 12 ns; the file held the SN74LS125A's 7 ns
            Netlist n = OnePart("74125", "G:U1.1", "A:U1.2", "Y:U1.3", "VCC:U1.14", "GND:U1.7");
            LogicSim s = new(n, new ChipCatalog(CatalogFolder));
            s.Set("G", SimValue.Low);
            s.Set("A", SimValue.High);
            Assert.That(s.RunUntilStable(1_000_000), Is.True);
            s.Set("A", SimValue.Low);
            s.RunFor(11_999);
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.High));
            s.RunFor(1);
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.Low));
        }

        [TestCase("7411")]
        [TestCase("74138")]
        [TestCase("74139")]
        public void APlainFile_WithNoPlainPart_HoldsNoTiming(string id)
        {
            // TI makes no SN7411, SN74138 or SN74139 (1976 book pages 5-9, 7-134); the files held
            // LS figures, so a plain part ran with another family's delays
            Assert.That(ChipTimingReader.Read(Path.Combine(CatalogFolder, "chips", id + ".json")), Is.Empty);
        }

        [TestCase("74240")]
        [TestCase("74244")]
        [TestCase("74245")]
        [TestCase("74373")]
        [TestCase("74374")]
        [TestCase("74461")]
        [TestCase("74469")]
        [TestCase("74260")]
        [TestCase("74200")]
        public void B27_APlainFile_WithNoPlainFigures_HoldsNoTiming(string id)
        {
            // B27: these held S, LS or F figures; the 1976 TTL book (pages 5-52 to 5-70) and the
            // MMI 1985 book list no plain part, so the file keeps pins and logic only
            string path = Path.Combine(CatalogFolder, "chips", id + ".json");
            Assert.That(ChipTimingReader.Read(path), Is.Empty);
            using System.Text.Json.JsonDocument doc = System.Text.Json.JsonDocument.Parse(File.ReadAllText(path));
            Assert.That(doc.RootElement.GetProperty("timingLimits").GetArrayLength(), Is.EqualTo(0));
        }

        [TestCase("74S240", 12)]
        [TestCase("74S244", 12)]
        [TestCase("74LS245", 8)]
        [TestCase("74LS373", 8)]
        [TestCase("74LS374", 6)]
        [TestCase("74LS461", 8)]
        [TestCase("74LS469", 8)]
        [TestCase("74F260", 2)]
        [TestCase("74S200", 10)]
        public void B27_TheFamilyFigures_HaveTheirOwnFile(string type, int entries)
        {
            ChipInfo chip = new ChipCatalog(CatalogFolder).Get(type)!;
            Assert.That(chip.ReadFrom, Is.Null, type + " has its own file");
            Assert.That(chip.DelaysNotOwn, Is.False);
            Assert.That(ChipTimingReader.Read(Path.Combine(CatalogFolder, "chips", type + ".json")).Count, Is.EqualTo(entries));
        }

        [Test]
        public void A74S240_RunsWithTheS240Delay()
        {
            // SDLS144D page 6, section 6.8: SN74S240 tPHL typ 4.5 ns (1A1 pin 2 -> 1Y1 pin 18)
            Netlist n = OnePart("74S240", "G:U1.1", "A:U1.2", "Y:U1.18", "VCC:U1.20", "GND:U1.10");
            LogicSim s = new(n, new ChipCatalog(CatalogFolder));
            s.Set("G", SimValue.Low);
            s.Set("A", SimValue.Low);
            Assert.That(s.RunUntilStable(1_000_000), Is.True);
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.High));
            s.Set("A", SimValue.High);
            s.RunFor(4_499);
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.High));
            s.RunFor(1);
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.Low));
        }

        [Test]
        public void A7411_TakesTheUnitDelay_AndSaysSo()
        {
            Netlist n = OnePart("7411", "A:U1.1", "B:U1.2", "C:U1.13", "Y:U1.12", "VCC:U1.14", "GND:U1.7");
            LogicSim s = new(n, new ChipCatalog(CatalogFolder));
            s.Set("A", SimValue.High);
            s.Set("B", SimValue.High);
            s.Set("C", SimValue.Low);
            Assert.That(s.RunUntilStable(1_000_000), Is.True);
            s.Set("C", SimValue.High);
            s.RunFor(1_000);
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.High));
            bool named = false;
            for (int i = 0; i < s.Notes.Count; i++)
                named |= s.Notes[i].StartsWith("Unit delay", StringComparison.Ordinal) && s.Notes[i].Contains("7411", StringComparison.Ordinal);
            Assert.That(named, Is.True, string.Join(Environment.NewLine, s.Notes));
        }

        [TestCase("74LS11", 8_000, "A:U1.1", "B:U1.2", "C:U1.13", "Y:U1.12")]
        public void A74LS11_HasItsOwnFile_WithTheLSFigures(string type, int plhPs, string a, string b, string c, string y)
        {
            // SDLS131 page 3: SN74LS11 tPLH typ 8 ns
            ChipInfo chip = new ChipCatalog(CatalogFolder).Get(type)!;
            Assert.That(chip.ReadFrom, Is.Null);
            Netlist n = OnePart(type, a, b, c, y, "VCC:U1.14", "GND:U1.7");
            LogicSim s = new(n, new ChipCatalog(CatalogFolder));
            s.Set("A", SimValue.High);
            s.Set("B", SimValue.High);
            s.Set("C", SimValue.Low);
            Assert.That(s.RunUntilStable(1_000_000), Is.True);
            s.Set("C", SimValue.High);
            s.RunFor(plhPs - 1);
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.Low));
            s.RunFor(1);
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.High));
        }

        [Test]
        public void A74LS138_HasItsOwnFile()
        {
            ChipInfo chip = new ChipCatalog(CatalogFolder).Get("74LS138")!;
            Assert.That(chip.ReadFrom, Is.Null);
            Assert.That(ChipTimingReader.Read(Path.Combine(CatalogFolder, "chips", "74LS138.json")).Count, Is.EqualTo(8));
        }

        private static string PinOn(Netlist n, string net)
        {
            for (int b = 0; n.Blocks != null && b < n.Blocks.Count; b++)
            {
                for (int i = 0; i < n.Blocks[b].Nets.Count; i++)
                {
                    Net x = n.Blocks[b].Nets[i];
                    if (x.Name != net)
                        continue;
                    for (int p = 0; p < x.Pins.Count; p++)
                    {
                        if (x.Pins[p].At.StartsWith("23H.", StringComparison.Ordinal))
                            return x.Pins[p].At;
                    }
                }
            }
            return "";
        }

        private static Netlist OnePart(string type, params string[] nets)
        {
            Netlist n = new() { Format = "nd-netlist", FormatVersion = 1 };
            n.Parts.Add(new Part { Ref = "U1", Type = type });
            for (int i = 0; i < nets.Length; i++)
            {
                int colon = nets[i].IndexOf(':');
                Net net = new() { Name = nets[i].Substring(0, colon), Active = ActiveLevel.None };
                net.Pins.Add(new PinReference { At = nets[i].Substring(colon + 1), Confidence = Confidence.Read });
                n.Nets.Add(net);
            }
            return n;
        }
    }
}
