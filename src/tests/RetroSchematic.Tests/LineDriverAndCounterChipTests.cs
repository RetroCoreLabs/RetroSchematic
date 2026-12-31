//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The chip files made for the types that cards 1162 and 1304 print and the catalogue lacked
    /// (26LS31, 26LS32, 7492A, 7493A, 2102-1), each held to the tables of the data sheet it names.
    /// </summary>
    [TestFixture]
    public class LineDriverAndCounterChipTests
    {
        private static readonly string CatalogFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        private static ChipInfo Chip(string type) => new ChipCatalog(CatalogFolder).Get(type)!;

        [TestCase("7492A", "7492")]
        [TestCase("7493A", "7493")]
        [TestCase("26LS31", "26LS31")]
        [TestCase("26LS32", "26LS32")]
        [TestCase("2102-1", "2102-1")]
        public void TheTypeTheCardPrints_FindsItsFile(string printed, string id)
        {
            Assert.That(Chip(printed), Is.Not.Null, printed);
            Assert.That(Chip(printed).Id, Is.EqualTo(id));
        }

        [Test]
        public void The7492_CountsTwelveAndResets_AsTheDatasheetsTables()
        {
            // TI 1976 page 7-73, '92A count sequence with QA joined to input B (note C): QD QC QB QA
            // for counts 0 to 11, counting on the falling edge of A; reset: both R0 inputs high
            string[] want = { "LLLL", "LLLH", "LLHL", "LLHH", "LHLL", "LHLH", "HLLL", "HLLH", "HLHL", "HLHH", "HHLL", "HHLH" };
            ChipStepper s = new(Chip("7492"));
            Step(s, a: true, reset: true);
            Assert.That(Count(s), Is.EqualTo(want[0]), "both resets high");
            for (int i = 1; i <= 25; i++)
            {
                Step(s, a: false, reset: false);
                Assert.That(Count(s), Is.EqualTo(want[i % 12]), "count " + i);
                Step(s, a: true, reset: false);
                Assert.That(Count(s), Is.EqualTo(want[i % 12]), "a rising A does not count");
            }
        }

        // QA is joined to B from outside, so B is set from QA until nothing moves
        private static void Step(ChipStepper s, bool a, bool reset)
        {
            s.Set("A", a);
            s.Set("R0(1)", reset);
            s.Set("R0(2)", reset);
            for (int i = 0; i < 6; i++)
            {
                string qa = s.Output("QA");
                if (qa is "H" or "L")
                    s.Set("B", qa == "H");
                s.Step();
            }
        }

        private static string Count(ChipStepper s) => s.Output("QD") + s.Output("QC") + s.Output("QB") + s.Output("QA");

        [Test]
        public void The26LS31_DrivesBothOutputs_WhenEitherEnableIsActive()
        {
            // TI SLLS114N table 7-1, and the OR gate on the AMD 1979 connection diagram (4-36):
            // G high or /G low drives; only G low with /G high floats
            ChipStepper s = new(Chip("26LS31"));
            foreach ((bool g, bool gBar, bool a) in Levels())
            {
                s.Set("G", g);
                s.Set("/G", gBar);
                for (int i = 1; i <= 4; i++)
                    s.Set(i + "A", a);
                s.Step();
                bool drives = g || !gBar;
                for (int i = 1; i <= 4; i++)
                {
                    string where = $"driver {i}, G {g}, /G {gBar}, A {a}";
                    Assert.That(s.Output(i + "Y"), Is.EqualTo(!drives ? "Z" : a ? "H" : "L"), where);
                    Assert.That(s.Output(i + "Z"), Is.EqualTo(!drives ? "Z" : a ? "L" : "H"), where);
                }
            }
        }

        [Test]
        public void The26LS32_GivesTheSignOfTheLine_WhenEitherEnableIsActive()
        {
            // TI SLLS115G table 8-1, and the OR gate on the AMD 1979 connection diagram (4-40)
            ChipStepper s = new(Chip("26LS32"));
            foreach ((bool g, bool gBar, bool plus) in Levels())
            {
                s.Set("G", g);
                s.Set("/G", gBar);
                for (int i = 1; i <= 4; i++)
                    s.Set("DIFF" + i, plus);
                s.Step();
                for (int i = 1; i <= 4; i++)
                    Assert.That(s.Output(i + "Y"), Is.EqualTo(!g && gBar ? "Z" : plus ? "H" : "L"), $"receiver {i}, G {g}, /G {gBar}, + above -: {plus}");
            }
        }

        // every level of the two enables and the input
        private static IEnumerable<(bool G, bool GBar, bool In)> Levels()
        {
            for (int i = 0; i < 8; i++)
                yield return ((i & 1) != 0, (i & 2) != 0, (i & 4) != 0);
        }

        [Test]
        public void The2102_KeepsABit_AndFloatsWhenNotEnabled()
        {
            // Intel Data Catalog 1975 pages 2-33 and 2-38: a low pulse on R/W with /CE low writes, the
            // bit comes back with the same polarity, and /CE high lets the output float
            Netlist n = new() { Format = "nd-netlist", FormatVersion = 1 };
            n.Parts.Add(new Part { Ref = "U1", Type = "2102-1" });
            string[] nets = { "A0:8", "A1:4", "A2:5", "A3:6", "A4:7", "A5:2", "A6:1", "A7:16", "A8:15", "A9:14", "RW:3", "CE:13", "DIN:11", "DOUT:12", "+5V:10", "GND:9" };
            foreach (string s in nets)
            {
                string[] p = s.Split(':');
                Net net = new() { Name = p[0], Active = ActiveLevel.None };
                net.Pins.Add(new PinReference { At = "U1." + p[1], Confidence = Confidence.Read });
                n.Nets.Add(net);
            }
            LogicSim sim = new(n, new ChipCatalog(CatalogFolder));
            sim.Set("RW", SimValue.High);
            sim.Set("CE", SimValue.Low);
            // two addresses that differ in one row bit and one column bit hold opposite data
            Write(sim, 0x155, true);
            Write(sim, 0x374, false);
            Address(sim, 0x155);
            Assert.That(sim.Read("DOUT"), Is.EqualTo(SimValue.High));
            Address(sim, 0x374);
            Assert.That(sim.Read("DOUT"), Is.EqualTo(SimValue.Low));
            Put(sim, "CE", SimValue.High);
            Assert.That(sim.Read("DOUT"), Is.EqualTo(SimValue.NotDriven));
        }

        private static void Write(LogicSim sim, int address, bool bit)
        {
            Address(sim, address);
            Put(sim, "DIN", bit ? SimValue.High : SimValue.Low);
            Put(sim, "RW", SimValue.Low);
            Put(sim, "RW", SimValue.High);
        }

        private static void Address(LogicSim sim, int address)
        {
            for (int i = 0; i < 10; i++)
                sim.Set("A" + i, (address >> i & 1) != 0 ? SimValue.High : SimValue.Low);
            Assert.That(sim.RunUntilStable(10_000_000), Is.True);
        }

        private static void Put(LogicSim sim, string net, SimValue v)
        {
            sim.Set(net, v);
            Assert.That(sim.RunUntilStable(10_000_000), Is.True);
        }
    }
}
