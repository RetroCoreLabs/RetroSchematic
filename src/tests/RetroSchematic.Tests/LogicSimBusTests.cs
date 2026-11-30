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
    /// The simulator's run modes (with delays, logic only) and its bus steps: the bus named
    /// first, line groups set and read as numbers, strobes, the sheet's own connector pins by
    /// signal name, and IOX actions played only from a cycle a bus catalogue writes down.
    /// </summary>
    [TestFixture]
    public class LogicSimBusTests
    {
        private static readonly string CatalogFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1050-sync-modem-buffer.rsc");
        private static readonly string Sheet3207 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3207-scsi-floppy.rsc");

        private static Netlist Sheet(string[] parts, string[] nets)
        {
            Netlist n = new() { Format = "nd-netlist", FormatVersion = 1 };
            for (int i = 0; i < parts.Length; i++)
            {
                string[] w = parts[i].Split(' ');
                n.Parts.Add(new Part { Ref = w[0], Type = w[1], Value = w.Length > 2 ? w[2] : null });
            }
            for (int i = 0; i < nets.Length; i++)
            {
                int colon = nets[i].IndexOf(':');
                Net net = new() { Name = nets[i].Substring(0, colon), Active = ActiveLevel.None };
                string[] pins = nets[i].Substring(colon + 1).Split(' ', StringSplitOptions.RemoveEmptyEntries);
                for (int k = 0; k < pins.Length; k++)
                    net.Pins.Add(new PinReference { At = pins[k], Confidence = Confidence.Read });
                n.Nets.Add(net);
            }
            return n;
        }

        private static ChipCatalog Catalog() => new(CatalogFolder);

        // a NAND then an inverter: Y = A AND B, two gate delays
        private static Netlist TwoGates() => Sheet(new[] { "U1 7400", "U2 7404" }, new[]
        {
            "A:U1.1 P.1", "B:U1.2 P.2", "N:U1.3 U2.1", "Y:U2.2", "VCC:U1.14 U2.14", "GND:U1.7 U2.7",
        });

        private static long LastChange(LogicSim s, string key)
        {
            long t = -1;
            IReadOnlyList<SimChange> ch = s.Changes;
            for (int i = 0; i < ch.Count; i++)
            {
                if (ch[i].Net == key)
                    t = ch[i].TimePs;
            }
            return t;
        }

        // ---- 1. logic-only mode ----

        [Test]
        public void LogicOnly_EveryGateSwitchesAtTheSameMoment()
        {
            LogicSim s = new(TwoGates(), Catalog(), SimMode.LogicOnly);
            SimScriptResult r = SimScript.Run(s, "set P.1 1\nset P.2 1\nstable\nexpect Y 1\nexpect N 0");
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures));
            Assert.That(LastChange(s, "Y"), Is.EqualTo(0), "no delay: the output changes when the inputs do");
            Assert.That(s.NowPs, Is.EqualTo(0));
            Assert.That(s.Notes, Does.Contain(LogicSim.LogicOnlyRule));
        }

        [Test]
        public void WithDelays_TheSameGatesTakeTheirDatasheetTime()
        {
            LogicSim s = new(TwoGates(), Catalog());
            SimScript.Run(s, "set P.1 1\nset P.2 1\nstable");
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.High));
            Assert.That(LastChange(s, "Y"), Is.GreaterThan(0));
        }

        [Test]
        public void ModeStep_ChoosesLogicOnlyForTheRun()
        {
            LogicSim s = new(TwoGates(), Catalog());
            SimScriptResult r = SimScript.Run(s, "mode logic-only\nset P.1 1\nset P.2 1\nstable\nexpect Y 1");
            Assert.That(r.Failures, Is.Empty);
            Assert.That(s.Mode, Is.EqualTo(SimMode.LogicOnly));
            Assert.That(LastChange(s, "Y"), Is.EqualTo(0));
        }

        [Test]
        public void LogicOnly_AOneShotIsXAndSaysItNeedsDelayMode()
        {
            LogicSim s = new(Sheet(new[] { "U1 74221", "R1 R 10k", "C1 C 100pF" }, new[]
            {
                "A:U1.1 P.1", "B:U1.2 P.2", "CLR:U1.3 P.3", "Q:U1.13", "QN:U1.4",
                "CX:U1.14 C1.1", "RCX:U1.15 C1.2 R1.2", "VCC:U1.16 R1.1", "GND:U1.8",
            }), Catalog(), SimMode.LogicOnly);
            SimScriptResult r = SimScript.Run(s, "set P.1 1\nset P.2 1\nset P.3 0\nstable\nexpect Q 0\nset P.3 1\nstable\nset P.1 0\nstable\nexpect Q X");
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures));
            Assert.That(s.Explain("Q"), Does.Contain("needs delay mode"));
        }

        [Test]
        public void LogicOnly_ADelayLineSaysItNeedsDelayMode()
        {
            LogicSim s = new(Sheet(new[] { "D1 DC1035T" }, new[] { "IN:D1.1 P.1", "OUT:D1.2" }), Catalog(), SimMode.LogicOnly);
            Assert.That(string.Join("\n", s.Notes), Does.Contain("it is a delay line, a length of time, so it needs delay mode"));
        }

        [Test]
        public void LogicOnly_ALoopWithNoDelay_IsStoppedAndNamed()
        {
            // a NAND fed from its own output: with input A high it can never settle
            LogicSim s = new(Sheet(new[] { "U1 7400" }, new[] { "A:U1.1 P.1", "L:U1.2 U1.3", "VCC:U1.14", "GND:U1.7" }), Catalog(), SimMode.LogicOnly);
            ArgumentException e = Assert.Throws<ArgumentException>(() => SimScript.Run(s, "set P.1 0\nstable\nexpect L 1\nset P.1 1\nstable"))!;
            Assert.That(e.Message, Does.Contain("needs delay mode"));
        }

        // ---- 2. the bus is named first ----

        [Test]
        public void AGroupStep_WithNoBusNamed_IsRefused()
        {
            LogicSim s = new(NetlistReader.ReadFile(Sheet2A50), Catalog());
            ArgumentException e = Assert.Throws<ArgumentException>(() => SimScript.Run(s, "set BA = 0o103"))!;
            Assert.That(e.Message, Does.Contain("no bus is named"));
        }

        [Test]
        public void ABusThatIsNotTheSheets_IsRefused()
        {
            LogicSim s = new(NetlistReader.ReadFile(Sheet2A50), Catalog());
            ArgumentException e = Assert.Throws<ArgumentException>(() => SimScript.Run(s, "bus nd-100"))!;
            Assert.That(e.Message, Does.Contain("is for the NORD-10 bus"));
        }

        [Test]
        public void TheBus_PicksItsOwnCatalogue()
        {
            LogicSim a = new(NetlistReader.ReadFile(Sheet2A50), Catalog());
            a.ChooseBus(MachineBus.Nord10);
            Assert.That(a.Bus!.GroupNames, Does.Contain("BA").And.Contain("BD"));
            LogicSim b = new(NetlistReader.ReadFile(Sheet3207), Catalog());
            b.ChooseBus(MachineBus.Nd100);
            // the ND-100 bus has no separate address lines: address and data share BD0-23
            Assert.That(b.Bus!.GroupNames, Does.Contain("BD").And.Not.Contain("BA"));
        }

        // ---- 3. line groups and strobes ----

        [Test]
        public void SetBA_DrivesEveryLineOfTheGroup_ActiveLow()
        {
            LogicSim s = new(NetlistReader.ReadFile(Sheet2A50), Catalog());
            // 103 octal = bits 0, 1, 6; on the active-low NORD-10 bus a 1 bit is a low line
            SimScriptResult r = SimScript.Run(s, "bus nord-10\nset BA = 0o103\nstable\nexpect P.32 0\nexpect P.33 0\nexpect P.34 1\nexpect P.40 0\nexpect P.41 1\nexpect BA = 0o103");
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures));
            Assert.That(r.StepResults[^1].Value!.Value.Value, Is.EqualTo(0x43));
        }

        [Test]
        public void SetBA_HexDecimalOctalAndBinary_AreTheSameLines()
        {
            LogicSim s = new(NetlistReader.ReadFile(Sheet2A50), Catalog());
            SimScriptResult r = SimScript.Run(s, "bus nord-10\nset BA = 0x1C3\nstable\nexpect BA = 451\nexpect BA = 0o703\nexpect BA = 0b111000011");
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures));
        }

        [Test]
        public void AOneBitOnALineTheCardHasNot_IsRefused()
        {
            // the 2A50 has BA0-9 only; BA10 is bit 10 (2000 octal)
            LogicSim s = new(NetlistReader.ReadFile(Sheet2A50), Catalog());
            ArgumentException e = Assert.Throws<ArgumentException>(() => SimScript.Run(s, "bus nord-10\nset BA = 0o2000"))!;
            Assert.That(e.Message, Does.Contain("this card has no pin for BA10"));
        }

        [Test]
        public void ReadBD_NamesTheBitsThatAreZ()
        {
            LogicSim s = new(NetlistReader.ReadFile(Sheet2A50), Catalog());
            SimScriptResult r = SimScript.Run(s, "bus nord-10\nset BD = Z\nread BD");
            SimBusValue v = r.StepResults[^1].Value!.Value;
            Assert.That(v.AllKnown, Is.False);
            Assert.That(r.Steps, Does.Contain("BD = 0o0 (0x0)"));
        }

        [Test]
        public void PulseIOXE_IsAStrobe_ActiveThenNotActive()
        {
            LogicSim s = new(NetlistReader.ReadFile(Sheet2A50), Catalog());
            SimScriptResult r = SimScript.Run(s, "bus nord-10\nwatch P.11\nset IOXE 1\nwait 100 ns\npulse IOXE 500 ns\nstable");
            Assert.That(r.Timing, Does.Contain("100 ns P.11 = 0").And.Contain("600 ns P.11 = 1"), r.Timing);
        }

        [Test]
        public void TheNd100Bus_SetsBDOnPlugC()
        {
            LogicSim s = new(NetlistReader.ReadFile(Sheet3207), Catalog());
            // BD0 is C c3 (ND-06.016.01 Appendix F.2)
            // the card's own BD drivers are X while nothing selects them, so the drive is checked
            SimScriptResult r = SimScript.Run(s, "bus nd-100\nset BD = 1\nstable");
            Assert.That(r.Steps, Does.Contain("BD = 0o1 (0x1) on 24 lines"), r.Steps);
            Assert.That(s.SetValueOf("P.C.c3"), Is.EqualTo(SimValue.Low));
            Assert.That(s.SetValueOf("P.C.a3"), Is.EqualTo(SimValue.High));
        }

        [Test]
        public void TheNd100Bus_AnUndrivenTerminatedLineIsHigh_AnUnterminatedOneStaysZ()
        {
            // ND-100-BUS termination (ND, 880630): BD0 has 220/330 ohm to +5V/GND at each bus end,
            // resting at 3.0 V = high = not active (data bit 0); PA0 is not terminated (owner's
            // decision 2026-11-30, docs/BUGS.md B36)
            LogicSim s = new(NetlistReader.ReadFile(Sheet3207), Catalog());
            SimScriptResult r = SimScript.Run(s, "bus nd-100\nset BD = Z\nstable");
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures));
            string bd0 = s.Bus!.PinOrName("BD0");
            Assert.That(s.Explain(bd0), Does.Contain("bus pull-up 220 ohm to +5V and 330 ohm to GND at each of 2 bus ends, together 110 ohm up / 165 ohm down, resting at 3.0 V"));
            BusSignal pa0 = s.Bus.Signal("PA0")!;
            Assert.That(pa0.IdlePull, Is.Null);
        }

        // ---- 4. the sheet's own connector pins ----

        [Test]
        public void AModemPin_IsSetAndReadByItsSignalName()
        {
            LogicSim s = new(NetlistReader.ReadFile(Sheet2A50), Catalog());
            SimScriptResult r = SimScript.Run(s, "set \"P.RECEIVED DATA\" 1\nstable\nexpect P.87 1\nread \"P.RECEIVED DATA\"\nset P.87 0\nstable\nexpect \"P.RECEIVED DATA\" 0");
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures));
            Assert.That(r.Steps, Does.Contain("Connector pin P.87 (RECEIVED DATA) driven 1"));
        }

        // ---- 5. named bus actions ----

        [Test]
        public void IoxWithACatalogueThatHasNoCycle_IsRefused_NothingIsMadeUp()
        {
            // a catalogue file without a cycles entry: the step is refused and names the document
            BusCatalog c = BusCatalog.Empty(MachineBus.Nord10);
            c.Read("{\"machine\":\"NORD-10\",\"signals\":[{\"name\":\"BA0\",\"group\":\"address\",\"active\":{\"value\":\"low\"},\"pins\":{\"value\":[{\"connector\":\"open\",\"pin\":32}]}}]}");
            LogicSim s = new(NetlistReader.ReadFile(Sheet2A50), Catalog());
            s.ChooseBus(c);
            ArgumentException e = Assert.Throws<ArgumentException>(() => SimScript.Run(s, "iox write 0o103 0o2215"))!;
            Assert.That(e.Message, Does.Contain("holds no IOX write cycle").And.Contain("ND-06.004.01"));
        }

        [Test]
        public void BothBusCatalogues_HoldTheIoxCycles_WithTheirDocuments()
        {
            BusCatalog n10 = BusCatalog.Load(CatalogFolder, MachineBus.Nord10);
            BusCatalog n100 = BusCatalog.Load(CatalogFolder, MachineBus.Nd100);
            Assert.That(n10.Cycle("iox write")!.Source, Does.StartWith("ND-06.004.01"));
            Assert.That(n10.Cycle("iox read")!.Source, Does.StartWith("ND-06.004.01"));
            Assert.That(n100.Cycle("iox write")!.Source, Does.StartWith("ND-06.016.01"));
            Assert.That(n100.Cycle("iox read")!.Source, Does.StartWith("ND-06.016.01"));
            // the timeouts the owner chose: NORD-10 5 us (ND-06.004.01 6-1), ND-100 8 us (ND-06.016.01 II-4-6)
            Assert.That(n10.Cycle("iox write")!.Steps, Does.Contain("await BCON active max 5 us"));
            Assert.That(n100.Cycle("iox write")!.Steps, Does.Contain("await BDRY active max 8 us"));
        }

        [Test]
        public void AnIoxCycleInACatalogue_IsPlayedStepByStep()
        {
            // a catalogue made for this test only, to show the player follows the written steps;
            // its steps are NOT the NORD-10 bus cycle, which no document here gives
            string json = "{\"machine\":\"NORD-10\",\"sources\":[{\"id\":\"T\",\"document\":\"test catalogue\"}],"
                + "\"cycles\":[{\"name\":\"iox read\",\"source\":\"T\",\"page\":\"none\",\"steps\":[\"set BA = {address}\",\"stable\",\"read BA\"]}],"
                + "\"signals\":[";
            for (int i = 0; i < 10; i++)
            {
                int[] pins = { 32, 33, 34, 36, 37, 38, 40, 41, 42, 44 };
                json += (i > 0 ? "," : "") + "{\"name\":\"BA" + i + "\",\"group\":\"address\",\"active\":{\"value\":\"low\"},\"pins\":{\"value\":[{\"connector\":\"open\",\"pin\":" + pins[i] + "}]}}";
            }
            json += "]}";
            BusCatalog c = BusCatalog.Empty(MachineBus.Nord10);
            c.Read(json);
            LogicSim s = new(NetlistReader.ReadFile(Sheet2A50), Catalog());
            s.ChooseBus(c);
            SimScriptResult r = SimScript.Run(s, "iox read 0o105");
            Assert.That(r.StepResults[0].Value!.Value.Value, Is.EqualTo(Convert.ToInt64("105", 8)), r.Steps);
            Assert.That(r.Steps, Does.Contain("cycle from test catalogue"));
        }

        [Test]
        public void RegisterSteps_AreRefused_NoCatalogueHasARegisterList()
        {
            LogicSim s = new(NetlistReader.ReadFile(Sheet2A50), Catalog());
            ArgumentException e = Assert.Throws<ArgumentException>(() => SimScript.Run(s, "bus nord-10\nregister write ICW 0o2215"))!;
            Assert.That(e.Message, Does.Contain("B37"));
        }
    }
}
