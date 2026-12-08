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
    /// The logic simulator (Model/Sim/LogicSim) on small sheets made here: a 7474 and a 74161
    /// against their datasheet function tables, a 74221 one-shot timed from its R and C, and
    /// the line rules (wired AND, conflicts, open connections, parts with no model).
    /// </summary>
    [TestFixture]
    public class LogicSimTests
    {
        private static readonly string CatalogFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        /// <summary>
        /// A sheet with the given parts and signals; each signal is "NAME:REF.PIN REF.PIN ...",
        /// a pin with a trailing ? has an open connection.
        /// </summary>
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
                {
                    bool open = pins[k].EndsWith('?');
                    net.Pins.Add(new PinReference { At = open ? pins[k].TrimEnd('?') : pins[k], Confidence = open ? Confidence.Open : Confidence.Read });
                }
                n.Nets.Add(net);
            }
            return n;
        }

        private static LogicSim Sim(string[] parts, string[] nets) => new(Sheet(parts, nets), new ChipCatalog(CatalogFolder));

        // a 7489 16 x 4 RAM (National 1976 TTL Data Book pages 2-28, 2-29): write while ME and WE are low, the
        // open-collector outputs give the addressed word inverted while ME is low and WE high
        private static LogicSim A7489() => Sim(new[] { "U1 7489" }, new[]
        {
            "A:U1.1 P.1", "B:U1.15 P.2", "C:U1.14 P.3", "D:U1.13 P.4", "ME:U1.2 P.5", "WE:U1.3 P.6",
            "D1:U1.4 P.7", "D2:U1.6 P.8", "D3:U1.10 P.9", "D4:U1.12 P.10",
            "S1:U1.5", "S2:U1.7", "S3:U1.9", "S4:U1.11", "VCC:U1.16", "GND:U1.8",
        });

        /// <summary>
        /// A RAM holds what is written: unknown at power-on, the word written comes back at its address, another
        /// address keeps its own word, and a write with an unknown address bit spoils only the words it could mean.
        /// </summary>
        [Test]
        public void ARam_HoldsTheWordsWrittenToIt()
        {
            string[] steps =
            {
                // power-on: nothing written, so the word is not known
                "set P.1 1", "set P.2 0", "set P.3 1", "set P.4 0", "set P.5 0", "set P.6 1", "stable",
                "expect S1 X",
                // write 1010 (D1 = 1, D2 = 0, D3 = 1, D4 = 0) at address A=1 C=1
                "set P.7 1", "set P.8 0", "set P.9 1", "set P.10 0", "set P.6 0", "stable", "set P.6 1", "stable",
                // read: the outputs give the word inverted; an open collector letting go reads Z
                "expect S1 0", "expect S2 Z", "expect S3 0", "expect S4 Z",
                // another address: still not written
                "set P.1 0", "stable", "expect S1 X",
                // write 0110 there, then the first word is still 1010
                "set P.7 0", "set P.8 1", "set P.9 1", "set P.10 0", "set P.6 0", "stable", "set P.6 1", "stable",
                "expect S1 Z", "expect S2 0",
                "set P.1 1", "stable", "expect S1 0", "expect S2 Z",
                // a write with A unknown: both words it could mean keep only the bits they share with 1111
                "set P.7 1", "set P.8 1", "set P.9 1", "set P.10 1", "set P.1 X", "set P.6 0", "stable", "set P.6 1", "stable",
                "set P.1 1", "stable", "expect S1 0", "expect S2 X", "expect S3 0", "expect S4 X",
            };
            SimScriptResult r = SimScript.Run(A7489(), string.Join("\n", steps));
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures) + "\n" + r.Steps);
        }

        /// <summary>
        /// The 74170 register file follows its write and read function tables, and reads one word while it writes
        /// another.
        /// </summary>
        [Test]
        public void The74170_FollowsItsWriteAndReadTables()
        {
            // TI 1976, 7-238 (PDF page 237). Write: GW L writes D1..D4 into word WB WA (L L = 0 ... H H = 3), the
            // other words keep Q0; GW H keeps all. Read: GR L gives word RB RA on Q1..Q4; GR H gives H H H H.
            // Q1..Q4 are open collector, so a high output lets go and reads Z here
            LogicSim sim = Sim(new[] { "U1 74170" }, new[]
            {
                "D1:U1.15 P.1", "D2:U1.1 P.2", "D3:U1.2 P.3", "D4:U1.3 P.4", "WA:U1.14 P.5", "WB:U1.13 P.6",
                "GW:U1.12 P.7", "RA:U1.5 P.8", "RB:U1.4 P.9", "GR:U1.11 P.10",
                "Q1:U1.10", "Q2:U1.9", "Q3:U1.7", "Q4:U1.6", "VCC:U1.16", "GND:U1.8",
            });
            int[] words = { 0x9, 0x6, 0xF, 0x2 };
            System.Collections.Generic.List<string> steps = new() { "set P.7 1", "set P.10 0" };
            for (int w = 0; w < 4; w++)
            {
                steps.Add("set P.5 " + (w & 1));
                steps.Add("set P.6 " + ((w >> 1) & 1));
                for (int i = 0; i < 4; i++)
                    steps.Add("set P." + (i + 1) + " " + ((words[w] >> i) & 1));
                steps.Add("stable");
                steps.Add("set P.7 0");
                steps.Add("stable");
                steps.Add("set P.7 1");
                steps.Add("stable");
            }
            // GW H: new data on the inputs changes nothing
            for (int i = 0; i < 4; i++)
                steps.Add("set P." + (i + 1) + " " + (1 - ((words[3] >> i) & 1)));
            for (int r = 0; r < 4; r++)
            {
                steps.Add("set P.8 " + (r & 1));
                steps.Add("set P.9 " + ((r >> 1) & 1));
                steps.Add("stable");
                AddRead170(steps, words[r]);
            }
            // GR H: all four outputs off
            steps.Add("set P.10 1");
            steps.Add("stable");
            AddRead170(steps, 0xF);
            // write word 1 while reading word 2
            steps.Add("set P.10 0");
            steps.Add("set P.8 0");
            steps.Add("set P.9 1");
            steps.Add("set P.5 1");
            steps.Add("set P.6 0");
            for (int i = 0; i < 4; i++)
                steps.Add("set P." + (i + 1) + " " + ((0xC >> i) & 1));
            steps.Add("set P.7 0");
            steps.Add("stable");
            AddRead170(steps, words[2]);
            steps.Add("set P.7 1");
            steps.Add("set P.8 1");
            steps.Add("set P.9 0");
            steps.Add("stable");
            AddRead170(steps, 0xC);
            SimScriptResult res = SimScript.Run(sim, string.Join("\n", steps));
            Assert.That(res.Failures, Is.Empty, string.Join("\n", res.Failures) + "\n" + res.Steps);
        }

        private static void AddRead170(System.Collections.Generic.List<string> steps, int word)
        {
            for (int i = 0; i < 4; i++)
                steps.Add("expect Q" + (i + 1) + " " + (((word >> i) & 1) != 0 ? "Z" : "0"));
        }

        /// <summary>
        /// The 3101 RAM follows its truth table: a write and an unselected chip hold the outputs high, a read gives
        /// the complement of the word written.
        /// </summary>
        [Test]
        public void The3101_FollowsItsTruthTable()
        {
            // Intel 1976 Data Catalog 2-87 (PDF page 97): CS L, WE L -> write, output HIGH; CS L, WE H -> read,
            // output the complement of the written data; CS H -> output HIGH. Open collector, so HIGH reads Z here
            LogicSim sim = Sim(new[] { "U1 3101" }, new[]
            {
                "A0:U1.1 P.1", "A1:U1.15 P.2", "A2:U1.14 P.3", "A3:U1.13 P.4", "CS:U1.2 P.5", "WE:U1.3 P.6",
                "D1:U1.4 P.7", "D2:U1.6 P.8", "D3:U1.10 P.9", "D4:U1.12 P.10",
                "O1:U1.5", "O2:U1.7", "O3:U1.9", "O4:U1.11", "VCC:U1.16", "GND:U1.8",
            });
            int[] addresses = { 0x0, 0x5, 0xA, 0xF };
            int[] words = { 0x3, 0x9, 0xC, 0x6 };
            System.Collections.Generic.List<string> steps = new() { "set P.5 0", "set P.6 1" };
            for (int n = 0; n < addresses.Length; n++)
            {
                for (int i = 0; i < 4; i++)
                {
                    steps.Add("set P." + (i + 1) + " " + ((addresses[n] >> i) & 1));
                    steps.Add("set P." + (i + 7) + " " + ((words[n] >> i) & 1));
                }
                steps.Add("set P.6 0");
                steps.Add("stable");
                // writing: the outputs are high
                AddRead3101(steps, 0x0);
                steps.Add("set P.6 1");
                steps.Add("stable");
            }
            for (int n = 0; n < addresses.Length; n++)
            {
                for (int i = 0; i < 4; i++)
                    steps.Add("set P." + (i + 1) + " " + ((addresses[n] >> i) & 1));
                steps.Add("stable");
                AddRead3101(steps, words[n]);
            }
            // not selected: high, whatever WE does; other data on the inputs
            steps.Add("set P.5 1");
            for (int i = 0; i < 4; i++)
                steps.Add("set P." + (i + 7) + " " + (1 - ((words[3] >> i) & 1)));
            steps.Add("stable");
            AddRead3101(steps, 0x0);
            steps.Add("set P.6 0");
            steps.Add("stable");
            AddRead3101(steps, 0x0);
            // a write while not selected stores nothing: the last address still reads its own word
            steps.Add("set P.6 1");
            steps.Add("set P.5 0");
            steps.Add("stable");
            AddRead3101(steps, words[3]);
            SimScriptResult r = SimScript.Run(sim, string.Join("\n", steps));
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures) + "\n" + r.Steps);
        }

        // a 3101 output is low for a stored 1 (the complement) and lets go (Z) for a stored 0
        private static void AddRead3101(System.Collections.Generic.List<string> steps, int word)
        {
            for (int i = 0; i < 4; i++)
                steps.Add("expect O" + (i + 1) + " " + (((word >> i) & 1) != 0 ? "0" : "Z"));
        }

        /// <summary>
        /// The TMM2063 static RAM writes while CS1 is low, CS2 high and WE low, reads when OE is low too, and leaves
        /// its data pins free whenever the datasheet says the output leaks only.
        /// </summary>
        [Test]
        public void TheTmm2063_WritesReadsAndFloatsAsTheDatasheetSays()
        {
            // Toshiba 1987 MOS Memory B-35 (PDF page 264): block diagram, CE = CS1 low AND CS2 high; B-36 (PDF page
            // 265), output leakage condition: CS1 high, or CS2 low, or WE low, or OE high -> outputs high impedance
            string[] addr = { "U1.10", "U1.9", "U1.8", "U1.7", "U1.6", "U1.5", "U1.4", "U1.3", "U1.25", "U1.24", "U1.21", "U1.23", "U1.2" };
            string[] io = { "U1.11", "U1.12", "U1.13", "U1.15", "U1.16", "U1.17", "U1.18", "U1.19" };
            System.Collections.Generic.List<string> nets = new()
            {
                "CS1:U1.20 P.20", "CS2:U1.26 P.21", "OE:U1.22 P.22", "WE:U1.27 P.23", "VCC:U1.28", "GND:U1.14",
            };
            for (int i = 0; i < addr.Length; i++)
                nets.Add("A" + i + ":" + addr[i] + " P." + i);
            for (int i = 0; i < io.Length; i++)
                nets.Add("IO" + (i + 1) + ":" + io[i] + " P." + (30 + i));
            LogicSim sim = Sim(new[] { "U1 TMM2063P_10" }, nets.ToArray());
            int[] addresses = { 0x0000, 0x1FFF, 0x0A5A, 0x1234 };
            int[] words = { 0x5A, 0xC3, 0x0F, 0xF0 };
            System.Collections.Generic.List<string> steps = new() { "set P.20 1", "set P.21 1", "set P.22 1", "set P.23 1" };
            for (int n = 0; n < addresses.Length; n++)
            {
                for (int i = 0; i < 13; i++)
                    steps.Add("set P." + i + " " + ((addresses[n] >> i) & 1));
                for (int i = 0; i < 8; i++)
                    steps.Add("set P." + (30 + i) + " " + ((words[n] >> i) & 1));
                steps.Add("set P.20 0");
                steps.Add("set P.23 0");
                steps.Add("stable");
                steps.Add("set P.23 1");
                steps.Add("set P.20 1");
                steps.Add("stable");
            }
            for (int i = 0; i < 8; i++)
                steps.Add("set P." + (30 + i) + " Z");
            steps.Add("set P.20 0");
            steps.Add("set P.22 0");
            for (int n = 0; n < addresses.Length; n++)
            {
                for (int i = 0; i < 13; i++)
                    steps.Add("set P." + i + " " + ((addresses[n] >> i) & 1));
                steps.Add("stable");
                for (int i = 0; i < 8; i++)
                    steps.Add("expect IO" + (i + 1) + " " + ((words[n] >> i) & 1));
            }
            // each of the four leakage conditions frees the pins
            string[] off = { "set P.20 1", "set P.21 0", "set P.23 0", "set P.22 1" };
            string[] on = { "set P.20 0", "set P.21 1", "set P.23 1", "set P.22 0" };
            for (int k = 0; k < off.Length; k++)
            {
                // WE low while selected is a write: the test drives the word already stored there, so the pins
                // read as that word (driven from outside), not Z; the chip's own output must still be off
                if (k == 2)
                {
                    for (int i = 0; i < 8; i++)
                        steps.Add("set P." + (30 + i) + " " + ((words[3] >> i) & 1));
                }
                steps.Add(off[k]);
                steps.Add("stable");
                for (int i = 0; i < 8; i++)
                    steps.Add("expect IO" + (i + 1) + " " + (k == 2 ? ((words[3] >> i) & 1).ToString() : "Z"));
                if (k == 2)
                {
                    steps.Add(on[k]);
                    steps.Add("stable");
                    for (int i = 0; i < 8; i++)
                        steps.Add("set P." + (30 + i) + " Z");
                    steps.Add("stable");
                    steps.Add("expect IO1 " + (words[3] & 1));
                    continue;
                }
                steps.Add(on[k]);
                steps.Add("stable");
                steps.Add("expect IO1 " + (words[3] & 1));
            }
            SimScriptResult r = SimScript.Run(sim, string.Join("\n", steps));
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures) + "\n" + r.Steps);
        }

        /// <summary>
        /// The 2764 EPROM follows its mode table in a circuit: read drives the outputs (with the contents unknown, X),
        /// output disable and standby leave them in high impedance.
        /// </summary>
        [Test]
        public void The2764_FollowsItsModeSelectionTable()
        {
            // Intel 1983 Memory Components Handbook 4-19 (PDF page 401), mode selection: Read CE L, OE L, PGM H ->
            // DOUT; Output Disable CE L, OE H -> High Z; Standby CE H -> High Z. The card's contents are not read, so
            // a read gives X, not a level
            LogicSim sim = Sim(new[] { "U1 2764_2" }, new[]
            {
                "A0:U1.10 P.1", "CE:U1.20 P.2", "OE:U1.22 P.3", "PGM:U1.27 P.4",
                "O0:U1.11", "O1:U1.12", "O2:U1.13", "O3:U1.15", "O4:U1.16", "O5:U1.17", "O6:U1.18", "O7:U1.19",
                "VPP:U1.1", "VCC:U1.28", "GND:U1.14",
            });
            string[] o = { "O0", "O1", "O2", "O3", "O4", "O5", "O6", "O7" };
            System.Collections.Generic.List<string> steps = new() { "set P.1 0", "set P.4 1", "set P.2 0", "set P.3 0", "stable" };
            for (int i = 0; i < o.Length; i++)
                steps.Add("expect " + o[i] + " X");
            steps.Add("set P.3 1");
            steps.Add("stable");
            for (int i = 0; i < o.Length; i++)
                steps.Add("expect " + o[i] + " Z");
            steps.Add("set P.3 0");
            steps.Add("set P.2 1");
            steps.Add("stable");
            for (int i = 0; i < o.Length; i++)
                steps.Add("expect " + o[i] + " Z");
            SimScriptResult r = SimScript.Run(sim, string.Join("\n", steps));
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures) + "\n" + r.Steps);
        }

        /// <summary>
        /// The DM8599 RAM follows its truth table: a write (ME and WE low) and a hold (ME high) leave the
        /// three-state outputs in high impedance; a read (ME low, WE high) gives the stored word inverted.
        /// </summary>
        [Test]
        public void TheDm8599_FollowsItsTruthTable()
        {
            // National 1976 TTL Databook, printed 3-127 (PDF page 472): ME WE -> operation, outputs: L L -> write,
            // Hi-Z; L H -> read, the complement of the data stored; H X -> hold, Hi-Z. Same pin-out as the 7489
            LogicSim sim = Sim(new[] { "U1 8599" }, new[]
            {
                "A:U1.1 P.1", "B:U1.15 P.2", "C:U1.14 P.3", "D:U1.13 P.4", "ME:U1.2 P.5", "WE:U1.3 P.6",
                "D1:U1.4 P.7", "D2:U1.6 P.8", "D3:U1.10 P.9", "D4:U1.12 P.10",
                "S1:U1.5", "S2:U1.7", "S3:U1.9", "S4:U1.11", "VCC:U1.16", "GND:U1.8",
            });
            string[] steps =
            {
                "set P.1 1", "set P.2 0", "set P.3 1", "set P.4 0", "set P.5 0", "set P.6 1",
                // write 1010 (D1 = 1, D2 = 0, D3 = 1, D4 = 0): the outputs are in high impedance while writing
                "set P.7 1", "set P.8 0", "set P.9 1", "set P.10 0", "set P.6 0", "stable",
                "expect S1 Z", "expect S2 Z", "expect S3 Z", "expect S4 Z",
                // read: the word inverted, driven both ways (three-state, not open collector)
                "set P.6 1", "stable", "expect S1 0", "expect S2 1", "expect S3 0", "expect S4 1",
                // hold: ME high, high impedance
                "set P.5 1", "stable", "expect S1 Z", "expect S2 Z", "expect S3 Z", "expect S4 Z",
            };
            SimScriptResult r = SimScript.Run(sim, string.Join("\n", steps));
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures) + "\n" + r.Steps);
        }

        /// <summary>
        /// The whole-card simulator runs the 74193 through TI's own illustrated sequence (book page 7-310):
        /// clear, load 13, count up to 14, 15, 0, 1, 2 with carry low during the pulse at 15, then down to
        /// 1, 0, 15, 14, 13 with borrow low during the pulse at 0.
        /// </summary>
        [Test]
        public void The74193_RunsTheDatasheetsIllustratedSequence()
        {
            LogicSim sim = Sim(new[] { "U1 74193" }, new[]
            {
                "A:U1.15 P.1", "B:U1.1 P.2", "C:U1.10 P.3", "D:U1.9 P.4", "LD:U1.11 P.5", "CLR:U1.14 P.6",
                "UP:U1.5 P.7", "DN:U1.4 P.8", "QA:U1.3", "QB:U1.2", "QC:U1.6", "QD:U1.7", "CY:U1.12", "BW:U1.13",
                "VCC:U1.16", "GND:U1.8",
            });
            System.Collections.Generic.List<string> steps = new()
            {
                "set P.7 1", "set P.8 1", "set P.5 1", "set P.1 0", "set P.2 0", "set P.3 0", "set P.4 0",
                "set P.6 1", "stable", "set P.6 0", "stable",
                // load 13 (D C B A = 1 1 0 1) with a low pulse on LOAD
                "set P.1 1", "set P.3 1", "set P.4 1", "set P.5 0", "stable", "set P.5 1", "stable",
            };
            AddCount(steps, 13);
            int[] up = { 14, 15, 0, 1, 2 };
            for (int i = 0; i < up.Length; i++)
            {
                int now = (up[i] + 15) % 16;
                steps.Add("set P.7 0");
                steps.Add("stable");
                steps.Add("expect CY " + (now == 15 ? "0" : "1"));
                steps.Add("set P.7 1");
                steps.Add("stable");
                AddCount(steps, up[i]);
                steps.Add("expect CY 1");
            }
            int[] down = { 1, 0, 15, 14, 13 };
            for (int i = 0; i < down.Length; i++)
            {
                int now = (down[i] + 1) % 16;
                steps.Add("set P.8 0");
                steps.Add("stable");
                steps.Add("expect BW " + (now == 0 ? "0" : "1"));
                steps.Add("set P.8 1");
                steps.Add("stable");
                AddCount(steps, down[i]);
                steps.Add("expect BW 1");
            }
            SimScriptResult r = SimScript.Run(sim, string.Join("\n", steps));
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures) + "\n" + r.Steps);
        }

        private static void AddCount(System.Collections.Generic.List<string> steps, int n)
        {
            steps.Add("expect QA " + (n & 1));
            steps.Add("expect QB " + ((n >> 1) & 1));
            steps.Add("expect QC " + ((n >> 2) & 1));
            steps.Add("expect QD " + ((n >> 3) & 1));
        }

        /// <summary>
        /// A line receiver's analog input level is X until a script holds it on or off; then its output follows,
        /// and x gives the level back to unknown. Datasheet: 75154, Y = NOT A (chip file 75154.json).
        /// </summary>
        [Test]
        public void AnAnalogCondition_IsXUntilAScriptHoldsIt()
        {
            LogicSim s = Sim(new[] { "U1 75154" }, new[] { "IN1:U1.4", "OUT1:U1.13", "OUT2:U1.12", "VCC:U1.15", "GND:U1.8" });
            SimScriptResult r = SimScript.Run(s, string.Join("\n", new[]
            {
                "stable", "expect OUT1 X",
                "condition U1.1HI on", "stable", "expect OUT1 0", "expect OUT2 X",
                "condition U1.1HI off", "stable", "expect OUT1 1",
                "condition U1.1HI x", "stable", "expect OUT1 X",
            }));
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures) + "\n" + r.Steps);
            Assert.That(() => s.SetCondition("U1", "9HI", true), Throws.ArgumentException.With.Message.Contains("1HI, 2HI"));
        }

        /// <summary>
        /// A ripple counter counts through all sixteen states: each stage clocks from the one before.
        /// TI 1976 TTL Data Book page 7-490: '393 count sequence, counting on the falling edge of A.
        /// </summary>
        [Test]
        public void ARippleCounter_CountsThroughEveryState()
        {
            LogicSim s = Sim(new[] { "U1 74LS393" }, new[]
            {
                "A:U1.1 P.1", "CLR:U1.2 P.2", "QA:U1.3", "QB:U1.4", "QC:U1.5", "QD:U1.6", "VCC:U1.14", "GND:U1.7",
            });
            System.Collections.Generic.List<string> steps = new() { "set P.1 1", "set P.2 1", "stable", "set P.2 0", "stable" };
            for (int count = 1; count <= 17; count++)
            {
                int n = count % 16;
                steps.Add("set P.1 0");
                steps.Add("stable");
                steps.Add("expect QA " + (n & 1));
                steps.Add("expect QB " + ((n >> 1) & 1));
                steps.Add("expect QC " + ((n >> 2) & 1));
                steps.Add("expect QD " + ((n >> 3) & 1));
                steps.Add("set P.1 1");
                steps.Add("stable");
            }
            SimScriptResult r = SimScript.Run(s, string.Join("\n", steps));
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures));
        }

        private static LogicSim A7474()
            => Sim(new[] { "U1 7474" }, new[]
            {
                "CLR:U1.1 P.1", "D:U1.2 P.2", "CK:U1.3 P.3", "PR:U1.4 P.4", "Q:U1.5", "QN:U1.6",
                "VCC:U1.14", "GND:U1.7",
            });

        private static void Set(LogicSim s, string pin, int v)
        {
            s.Set(pin, v == 1 ? SimValue.High : SimValue.Low);
            Assert.That(s.RunUntilStable(1_000_000), Is.True);
        }

        // ---- 7474: TI TTL Data Book, function table (chip file 7474.json, 5-22) ----

        [Test]
        public void A7474_FollowsItsFunctionTable()
        {
            LogicSim s = A7474();
            // power-up: the stored bit is X, as a real chip's is
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Unknown));
            Set(s, "P.3", 0);
            Set(s, "P.2", 0);
            // PR low, CLR high: Q = H, Q' = L
            Set(s, "P.1", 1);
            Set(s, "P.4", 0);
            Assert.That((s.Read("Q"), s.Read("QN")), Is.EqualTo((SimValue.High, SimValue.Low)));
            // PR high, CLR low: Q = L, Q' = H
            Set(s, "P.4", 1);
            Set(s, "P.1", 0);
            Assert.That((s.Read("Q"), s.Read("QN")), Is.EqualTo((SimValue.Low, SimValue.High)));
            // PR low, CLR low: Q = H and Q' = H
            Set(s, "P.4", 0);
            Assert.That((s.Read("Q"), s.Read("QN")), Is.EqualTo((SimValue.High, SimValue.High)));
            // both high again at the same moment: the bit left is not given by the datasheet, so X
            s.Set("P.4", SimValue.High);
            s.Set("P.1", SimValue.High);
            Assert.That(s.RunUntilStable(1_000_000), Is.True);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Unknown));
            // rising CK with D high: Q = H; with D low: Q = L
            Set(s, "P.2", 1);
            Set(s, "P.3", 1);
            Assert.That((s.Read("Q"), s.Read("QN")), Is.EqualTo((SimValue.High, SimValue.Low)));
            Set(s, "P.3", 0);
            Set(s, "P.2", 0);
            // CK low, D changes: hold
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.High));
            Set(s, "P.3", 1);
            Assert.That((s.Read("Q"), s.Read("QN")), Is.EqualTo((SimValue.Low, SimValue.High)));
            // CK falls: hold
            Set(s, "P.2", 1);
            Set(s, "P.3", 0);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Low));
            Assert.That(s.Conflicts, Is.Empty);
        }

        [Test]
        public void A7474_ClockToQ_TakesTheDatasheetsTypicalDelay()
        {
            LogicSim s = A7474();
            Set(s, "P.1", 1);
            Set(s, "P.4", 1);
            Set(s, "P.3", 0);
            Set(s, "P.2", 0);
            Set(s, "P.3", 1);
            Set(s, "P.3", 0);
            Set(s, "P.2", 1);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Low));
            // 1CK -> 1Q tPLH typical 14 ns (7474.json timing)
            s.Set("P.3", SimValue.High);
            s.RunFor(13_999);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Low));
            s.RunFor(1);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.High));
            // and tPHL typical 20 ns
            Set(s, "P.3", 0);
            Set(s, "P.2", 0);
            s.Set("P.3", SimValue.High);
            s.RunFor(19_999);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.High));
            s.RunFor(1);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Low));
        }

        // ---- 74161: TI TTL Data Book, function description and typical sequence (7-190) ----

        private static LogicSim A74161()
            => Sim(new[] { "U1 74161" }, new[]
            {
                "CLR:U1.1 P.1", "CK:U1.2 P.2", "A:U1.3 P.3", "B:U1.4 P.4", "C:U1.5 P.5", "D:U1.6 P.6",
                "ENP:U1.7 P.7", "ENT:U1.10 P.10", "LOAD:U1.9 P.9",
                "QA:U1.14", "QB:U1.13", "QC:U1.12", "QD:U1.11", "RCO:U1.15", "VCC:U1.16", "GND:U1.8",
            });

        private static int Count(LogicSim s)
        {
            string[] q = { "QA", "QB", "QC", "QD" };
            int v = 0;
            for (int i = 0; i < 4; i++)
            {
                SimValue b = s.Read(q[i]);
                Assert.That(b, Is.Not.EqualTo(SimValue.Unknown), q[i] + " is X: " + s.Explain(q[i]));
                v |= (b == SimValue.High ? 1 : 0) << i;
            }
            return v;
        }

        private static void Clock(LogicSim s)
        {
            Set(s, "P.2", 1);
            Set(s, "P.2", 0);
        }

        [Test]
        public void A74161_ClearsLoadsCountsAndHolds_AsItsFunctionTableSays()
        {
            LogicSim s = A74161();
            Set(s, "P.2", 0);
            Set(s, "P.9", 1);
            Set(s, "P.7", 1);
            Set(s, "P.10", 1);
            // CLEAR low: all outputs low at once, without a clock
            Set(s, "P.1", 0);
            Assert.That(Count(s), Is.EqualTo(0));
            Set(s, "P.1", 1);
            // LOAD low: D,C,B,A = 1,1,0,0 taken at the clock edge (the sequence's preset to 12)
            Set(s, "P.3", 0);
            Set(s, "P.4", 0);
            Set(s, "P.5", 1);
            Set(s, "P.6", 1);
            Set(s, "P.9", 0);
            Assert.That(Count(s), Is.EqualTo(0), "LOAD acts only at the clock edge");
            Clock(s);
            Assert.That(Count(s), Is.EqualTo(12));
            Set(s, "P.9", 1);
            // counts 13, 14, 15; at 15 with ENABLE T high the ripple carry is high; then 0, 1, 2
            int[] want = { 13, 14, 15, 0, 1, 2 };
            for (int i = 0; i < want.Length; i++)
            {
                Clock(s);
                Assert.That(Count(s), Is.EqualTo(want[i]));
                Assert.That(s.Read("RCO"), Is.EqualTo(want[i] == 15 ? SimValue.High : SimValue.Low), "ripple carry at " + want[i]);
            }
            // ENABLE P low: hold
            Set(s, "P.7", 0);
            Clock(s);
            Assert.That(Count(s), Is.EqualTo(2));
            // ENABLE T low: hold
            Set(s, "P.7", 1);
            Set(s, "P.10", 0);
            Clock(s);
            Assert.That(Count(s), Is.EqualTo(2));
            Set(s, "P.10", 1);
            Clock(s);
            Assert.That(Count(s), Is.EqualTo(3));
        }

        // ---- 74221: pulse width from Rext and Cext (TI 6-68: tw = Cext Rext ln2) ----

        [Test]
        public void A74221_PulseIsCextRextLn2_FromTheSheetsPassives()
        {
            // datasheet table: Cext 100 pF, Rext 10 kohm give 650/700/750 ns; the formula gives 693 ns
            LogicSim s = Sim(new[] { "U1 74221", "R1 R 10k", "C1 C 100pF" }, new[]
            {
                "A:U1.1 P.1", "B:U1.2 P.2", "CLR:U1.3 P.3", "Q:U1.13", "QN:U1.4",
                "CX:U1.14 C1.1", "RCX:U1.15 C1.2 R1.2", "VCC:U1.16 R1.1", "GND:U1.8",
            });
            // at power-up the one-shot is X, as nothing says where it starts; CLR low makes it 0
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Unknown));
            Set(s, "P.1", 1);
            Set(s, "P.2", 1);
            Set(s, "P.3", 0);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Low));
            Set(s, "P.3", 1);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Low), "clear rising with A high gives no pulse");
            s.Set("P.1", SimValue.Low);
            s.RunFor(200_000);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.High));
            s.RunFor(400_000);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.High));
            Assert.That(s.RunUntilStable(10_000_000), Is.True);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Low), s.Explain("Q"));
            // the pulse began at 0 ns of this trigger, so it ended after 693 ns plus the output delay
            long rise = -1;
            long fall = -1;
            for (int i = 0; i < s.Changes.Count; i++)
            {
                if (s.Changes[i].Net != "Q")
                    continue;
                if (s.Changes[i].Value == SimValue.High)
                    rise = s.Changes[i].TimePs;
                else if (s.Changes[i].Value == SimValue.Low && rise >= 0)
                    fall = s.Changes[i].TimePs;
            }
            Assert.That(fall - rise, Is.InRange(693_000 - 100_000, 693_000 + 100_000), "pulse from rise to fall");
            Assert.That(string.Join("\n", s.Notes), Does.Contain("693.1 ns = 0.6931 x C1 100 pF x (R1 10000 ohm"));
        }

        [Test]
        public void A74221_FollowsItsFunctionTable()
        {
            // TI 6-68 (PDF page 68), each one-shot: CLEAR L -> Q L; A H or B L -> Q L (no trigger);
            // A L, B rising, CLEAR H -> pulse; A falling, B H, CLEAR H -> pulse; CLEAR rising, A L, B H -> pulse.
            // "Overriding clear terminates output pulse" (features). Cext 100 pF, Rext 10 kohm: 693 ns
            LogicSim s = Sim(new[] { "U1 74221", "R1 R 10k", "C1 C 100pF" }, new[]
            {
                "A:U1.1 P.1", "B:U1.2 P.2", "CLR:U1.3 P.3", "Q:U1.13", "QN:U1.4",
                "CX:U1.14 C1.1", "RCX:U1.15 C1.2 R1.2", "VCC:U1.16 R1.1", "GND:U1.8",
            });
            Set(s, "P.1", 0);
            Set(s, "P.2", 0);
            Set(s, "P.3", 0);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Low), "clear");
            Assert.That(s.Read("QN"), Is.EqualTo(SimValue.High), "clear, Q-bar");
            Set(s, "P.3", 1);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Low), "clear rising with B low: no pulse");
            // B rising with A low
            s.Set("P.2", SimValue.High);
            s.RunFor(200_000);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.High), "B rising, A low: pulse");
            Assert.That(s.Read("QN"), Is.EqualTo(SimValue.Low), "B rising, A low: Q-bar pulse");
            Assert.That(s.RunUntilStable(10_000_000), Is.True);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Low), "the pulse ends");
            // clear rising with A low and B high
            Set(s, "P.3", 0);
            s.Set("P.3", SimValue.High);
            s.RunFor(200_000);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.High), "clear rising, A low, B high: pulse");
            // clear low ends it at once
            s.Set("P.3", SimValue.Low);
            s.RunFor(100_000);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Low), "clear terminates the pulse");
            Set(s, "P.3", 1);
            Assert.That(s.RunUntilStable(10_000_000), Is.True);
            // B rising while A is high: no trigger
            Set(s, "P.2", 0);
            Set(s, "P.1", 1);
            s.Set("P.2", SimValue.High);
            s.RunFor(200_000);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Low), "B rising with A high: no pulse");
            // A falling while B is low: no trigger
            Set(s, "P.2", 0);
            s.Set("P.1", SimValue.Low);
            s.RunFor(200_000);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Low), "A falling with B low: no pulse");
        }

        [Test]
        public void A74221_WithNoCapacitor_GivesAnUnknownPulse_AndSaysWhy()
        {
            LogicSim s = Sim(new[] { "U1 74221", "R1 R 10k" }, new[]
            {
                "A:U1.1 P.1", "B:U1.2 P.2", "CLR:U1.3 P.3", "Q:U1.13",
                "RCX:U1.15 R1.2", "VCC:U1.16 R1.1", "GND:U1.8",
            });
            Set(s, "P.1", 1);
            Set(s, "P.2", 1);
            Set(s, "P.3", 0);
            Set(s, "P.3", 1);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Low));
            Set(s, "P.1", 0);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Unknown));
            Assert.That(s.Explain("Q"), Does.Contain("found 0 capacitors between 1Cext and 1Rext/Cext"));
        }

        [Test]
        public void A74123_Pulse_UsesKRtCext_WithTheDatasheetsTerm()
        {
            // SN54122 datasheet: Cext 1000 pF... the formula holds only above 1000 pF; 2200 pF, 10 kohm:
            // tw = 0.28 x 2200 x (10 + 0.7) ns = 6591.2 ns
            LogicSim s = Sim(new[] { "U1 74123", "R1 R 10k", "C1 C 2200pF" }, new[]
            {
                "A:U1.1 P.1", "B:U1.2 P.2", "CLR:U1.3 P.3", "Q:U1.13",
                "CX:U1.14 C1.1", "RCX:U1.15 C1.2 R1.2", "VCC:U1.16 R1.1", "GND:U1.8",
            });
            Assert.That(string.Join("\n", s.Notes), Does.Contain("pulse 6591.2 ns"));
        }

        [Test]
        public void A74LS123_Below1uF_TakesKReadFromTheGraph()
        {
            // TI SDLS043 page 9, Figure 7: K 0.365 at 1000 pF (read from graph); tw = K RT Cext:
            // 0.365 x 1000 pF x 10 kohm = 3650 ns
            LogicSim s = Sim(new[] { "U1 74LS123", "R1 R 10k", "C1 C 1000pF" }, new[]
            {
                "A:U1.1 P.1", "B:U1.2 P.2", "CLR:U1.3 P.3", "Q:U1.13",
                "CX:U1.14 C1.1", "RCX:U1.15 C1.2 R1.2", "VCC:U1.16 R1.1", "GND:U1.8",
            });
            string notes = string.Join("\n", s.Notes);
            Assert.That(notes, Does.Contain("pulse 3650 ns = 0.365 x C1 1000 pF"));
            Assert.That(notes, Does.Contain("K read from graph"));
        }

        [Test]
        public void A74LS123_K_IsTakenBetweenTwoReadPointsOnly()
        {
            ChipInfo chip = new ChipCatalog(CatalogFolder).Get("74LS123")!;
            PulseFormula pf = chip.Behaviour!.Stored[0].PulseFormula!;
            // between 1000 pF (0.365) and 3160 pF (0.34), on the log of Cext
            Assert.That(pf.TryKFromGraph(2000, out double k), Is.True);
            double t = (Math.Log10(2000) - 3) / (Math.Log10(3160) - 3);
            Assert.That(k, Is.EqualTo(0.365 + t * (0.34 - 0.365)));
            Assert.That(pf.TryKFromGraph(99, out _), Is.False);
            Assert.That(pf.TryKFromGraph(1_000_001, out _), Is.False);
        }

        [Test]
        public void A74LS123_BelowTheGraph_GivesAnUnknownPulse_AndSaysWhy()
        {
            LogicSim s = Sim(new[] { "U1 74LS123", "R1 R 10k", "C1 C 47pF" }, new[]
            {
                "A:U1.1 P.1", "B:U1.2 P.2", "CLR:U1.3 P.3", "Q:U1.13",
                "CX:U1.14 C1.1", "RCX:U1.15 C1.2 R1.2", "VCC:U1.16 R1.1", "GND:U1.8",
            });
            Assert.That(string.Join("\n", s.Notes), Does.Contain("capacitor C1 47 pF is outside the points read from the graph (100 to 1000000 pF"));
            Set(s, "P.2", 0);
            Set(s, "P.1", 0);
            Set(s, "P.3", 1);
            Set(s, "P.2", 1);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Unknown));
        }

        // ---- the line rules ----

        [Test]
        public void OpenCollectors_AreWiredAnd_WithTheirPullUp_AndLetGoIsZWithoutOne()
        {
            LogicSim s = Sim(new[] { "U1 7438", "R1 R 1k" }, new[]
            {
                "A1:U1.1 P.1", "B1:U1.2 P.2", "A2:U1.4 P.4", "B2:U1.5 P.5",
                "W:U1.3 U1.6 R1.2", "VCC:U1.14 R1.1", "GND:U1.7",
            });
            Set(s, "P.1", 0);
            Set(s, "P.2", 0);
            Set(s, "P.4", 0);
            Set(s, "P.5", 0);
            // both let go: the pull-up makes it 1; no conflict although both "drive" a 1
            Assert.That(s.Read("W"), Is.EqualTo(SimValue.High));
            Set(s, "P.4", 1);
            Set(s, "P.5", 1);
            Assert.That(s.Read("W"), Is.EqualTo(SimValue.Low));
            Assert.That(s.Conflicts, Is.Empty);
            // without the pull-up the line floats
            LogicSim f = Sim(new[] { "U1 7438" }, new[] { "A1:U1.1 P.1", "B1:U1.2 P.2", "W:U1.3", "VCC:U1.14", "GND:U1.7" });
            Set(f, "P.1", 0);
            Set(f, "P.2", 0);
            Assert.That(f.Read("W"), Is.EqualTo(SimValue.NotDriven));
            Assert.That(f.Explain("W"), Does.Contain("nothing drives it"));
        }

        [Test]
        public void TwoTotemPoleOutputs_Fighting_GiveXAndAConflict()
        {
            LogicSim s = Sim(new[] { "U1 7404" }, new[] { "A1:U1.1 P.1", "A2:U1.3 P.3", "Y:U1.2 U1.4", "VCC:U1.14", "GND:U1.7" });
            Set(s, "P.1", 0);
            Set(s, "P.3", 0);
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.High));
            Assert.That(s.Conflicts, Is.Empty);
            Set(s, "P.3", 1);
            Assert.That(s.Read("Y"), Is.EqualTo(SimValue.Unknown));
            Assert.That(s.Conflicts.Count, Is.EqualTo(1));
            Assert.That(s.Conflicts[0].ToString(), Does.Contain("Conflict on Y").And.Contain("U1.2 (1Y) 1").And.Contain("U1.4 (2Y) 0"));
        }

        [Test]
        public void AnOpenConnection_AFloatingInput_AndAPartWithNoFile_AllGiveX()
        {
            LogicSim s = Sim(new[] { "U1 7404", "U2 NOSUCHCHIP" }, new[]
            {
                "A1:U1.1? P.1", "Y1:U1.2", "A2:U1.3", "Y2:U1.4", "A3:U1.5 U2.3", "Y3:U1.6", "VCC:U1.14", "GND:U1.7",
            });
            Set(s, "P.1", 0);
            Assert.That(s.Read("Y1"), Is.EqualTo(SimValue.Unknown), "the input's connection is open");
            Assert.That(s.Read("Y2"), Is.EqualTo(SimValue.Unknown), "the input floats");
            Assert.That(s.Read("Y3"), Is.EqualTo(SimValue.Unknown), "an unknown part sits on the input");
            Assert.That(s.Explain("A3"), Does.Contain("NOSUCHCHIP) has no chip file"));
            Assert.That(s.Explain("U1.2"), Does.Contain("connection open"));
        }

        [Test]
        public void AMemoryChip_DrivesXWhileEnabled_AndZWhileNot()
        {
            // TBP18S030 PROM: Q0 (pin 1) drives while /G (pin 15) is low; its contents are not known
            LogicSim s = Sim(new[] { "U1 TBP18S030" }, new[]
            {
                "A0:U1.10 P.10", "A1:U1.11 P.11", "A2:U1.12 P.12", "A3:U1.13 P.13", "A4:U1.14 P.14",
                "G:U1.15 P.15", "Q0:U1.1", "VCC:U1.16", "GND:U1.8",
            });
            for (int pin = 10; pin <= 14; pin++)
                Set(s, "P." + pin, 0);
            Set(s, "P.15", 1);
            Assert.That(s.Read("Q0"), Is.EqualTo(SimValue.NotDriven));
            Set(s, "P.15", 0);
            Assert.That(s.Read("Q0"), Is.EqualTo(SimValue.Unknown));
            Assert.That(s.Explain("Q0"), Does.Contain("the contents of memory U1 (TBP18S030) are not known"));
        }
    }
}
