//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Globalization;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The Verilog export (PLAN.md section 5) and its test bench. The tests marked
    /// <c>VerilogTools</c> run the Verilog with Icarus Verilog (and lint it with Verilator) under
    /// WSL; they are skipped only when that tool is not installed there, and must pass when it is.
    /// </summary>
    [TestFixture]
    public class VerilogExportTests
    {
        private static readonly string CatalogFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1050-sync-modem-buffer.rsc");
        private static readonly string Sheet3207 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3207-scsi-floppy.rsc");

        [Test]
        public void TwoA50_HasAModulePerChipType_AndListsWhatItCannotModel()
        {
            VerilogResult r = VerilogExport.Write(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(CatalogFolder));
            Assert.That(r.Text, Does.Contain("module rs_7474 ("));
            Assert.That(r.Text, Does.Contain("module " + r.TopModule + " ("));
            // the UART has no model: its module has the right pins and x outputs, and it is listed
            Assert.That(r.Text, Does.Contain("module rs_COM2601 ("));
            Assert.That(string.Join("\n", r.Stubs), Does.Contain("COM2601: no model"));
            // the part with no chip file is listed; a lever with no setting holds its lines at x, named
            Assert.That(string.Join("\n", r.Stubs), Does.Contain("VP12/12: no model"));
            Assert.That(string.Join("\n", r.XLines), Does.Contain("lever 1 of switch 15E: its position is not known"));
            // every clock from a gate and every at-once set and clear is listed
            Assert.That(string.Join("\n", r.Warnings), Does.Contain("clock from a gate: 3C (7474)"));
            Assert.That(string.Join("\n", r.Warnings), Does.Contain("at-once clear: 3C (7474)"));
            // one module per type, not per chip
            Assert.That(Count(r.Text, "module rs_7474 ("), Is.EqualTo(1));
            Assert.That(Count(r.Text, "  rs_7474 "), Is.GreaterThan(1));
        }

        [Test]
        public void ThreeTwoZeroSeven_IsWritten()
        {
            VerilogResult r = VerilogExport.Write(NetlistReader.ReadFile(Sheet3207), new ChipCatalog(CatalogFolder));
            Assert.That(r.Text, Does.Contain("module " + r.TopModule + " ("));
            Assert.That(r.Text, Does.EndWith("endmodule\n"));
        }

        [Test]
        public void AnOpenConnection_RefusesTheExport_AndIsListed()
        {
            Netlist n = new() { Format = "nd-netlist", FormatVersion = 1 };
            n.Parts.Add(new Part { Ref = "U1", Type = "7400" });
            Net a = new() { Name = "A", Active = ActiveLevel.None };
            a.Pins.Add(new PinReference { At = "U1.1", Confidence = Confidence.Read });
            a.Pins.Add(new PinReference { At = "U1.4", Confidence = Confidence.Open });
            n.Nets.Add(a);
            ExportException e = Assert.Throws<ExportException>(() => VerilogExport.Write(n, new ChipCatalog(CatalogFolder)))!;
            Assert.That(e.Lines, Is.EqualTo(new[] { "OPEN: A: U1.4" }));
        }

        [Test]
        public void ATestBench_NeedsTheSwitchStepsFirst()
        {
            Netlist sheet = NetlistReader.ReadFile(Sheet2A50);
            Assert.Throws<ArgumentException>(() => VerilogTestBench.Write(sheet, new ChipCatalog(CatalogFolder), "set P.11 1\nswitch 15E 1 off\n"));
        }

        [Test]
        public void TheTestBench_HasACheckPerExpect_AndTheSimulatorsTimes()
        {
            string script = LogicSim2A50Tests.IoxWrite(0x43, Convert.ToInt32("2215", 8)) + "expect IRFTIE_1 1\nexpect HALF_1 0\n";
            VerilogTestBenchResult r = VerilogTestBench.Write(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(CatalogFolder), script);
            Assert.That(r.SimFailures, Is.Empty);
            Assert.That(r.Checks, Is.EqualTo(2));
            Assert.That(r.Text, Does.Contain("x0 = 1'b0;"));
            Assert.That(r.LineKeys.Count, Is.EqualTo(r.LineValues.Count));
        }

        [Test]
        [Category("VerilogTools")]
        public void TwoA50IoxWrite_RunInIcarus_GivesTheSimulatorsValues()
        {
            RequireTool("iverilog");
            // the IOX write of LogicSim2A50Tests, then the checks of its first test
            string script = LogicSim2A50Tests.IoxWrite(0x43, Convert.ToInt32("2215", 8))
                + "expect IRFTIE_1 1\nexpect IERRIE_1 0\nexpect IACTIVE_1 1\nexpect TEST_1 1\nexpect SCEE_1 0\nexpect CARREN_1 0\nexpect HALF_1 0\n";
            VerilogTestBenchResult r = VerilogTestBench.Write(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(CatalogFolder), script);
            Assert.That(r.SimFailures, Is.Empty, "the simulator itself");
            string output = RunIcarus(r.Design.Text, r.Text);
            CompareWithSimulator(r, output);
        }

        [Test]
        [Category("VerilogTools")]
        public void TwoA50AnotherModemsAddress_RunInIcarus_GivesTheSimulatorsValues()
        {
            RequireTool("iverilog");
            // the latches stay x: the x values must match too
            string script = LogicSim2A50Tests.IoxWrite(0x4B, Convert.ToInt32("2215", 8)) + "expect DEQL_1 0\nexpect IRFTIE_1 X\nexpect TEST_1 X\n";
            VerilogTestBenchResult r = VerilogTestBench.Write(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(CatalogFolder), script);
            Assert.That(r.SimFailures, Is.Empty, "the simulator itself");
            CompareWithSimulator(r, RunIcarus(r.Design.Text, r.Text));
        }

        [TestCase("nord-10/1050-sync-modem-buffer.rsc")]
        [TestCase("nd-100/3207-scsi-floppy.rsc")]
        [Category("VerilogTools")]
        public void TheExport_PassesVerilatorLint(string sheet)
        {
            RequireTool("verilator");
            VerilogResult r = VerilogExport.Write(NetlistReader.ReadFile(Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", sheet)), new ChipCatalog(CatalogFolder));
            string dir = TempDir();
            try
            {
                File.WriteAllText(Path.Combine(dir, "sheet.v"), r.Text);
                (int code, string output) = Wsl(dir, "verilator --lint-only --timing -Wno-fatal -Wno-DECLFILENAME -Wno-UNUSEDSIGNAL --top-module " + r.TopModule + " sheet.v 2>&1");
                TestContext.Out.WriteLine(output);
                Assert.That(code, Is.EqualTo(0), output);
                // double drivers, undriven signals and combinational loops are real faults
                Assert.That(output, Does.Not.Contain("MULTIDRIVEN").And.Not.Contain("UNDRIVEN").And.Not.Contain("UNOPTFLAT"), output);
            }
            finally
            {
                Directory.Delete(dir, true);
            }
        }

        [TestCase("nord-10/1050-sync-modem-buffer.rsc")]
        [TestCase("nd-100/3207-scsi-floppy.rsc")]
        public void TheSynthesisableForm_HasNoDelaysNoXNoZ(string sheet)
        {
            VerilogResult r = VerilogExport.Write(NetlistReader.ReadFile(Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", sheet)), new ChipCatalog(CatalogFolder), VerilogForm.Synthesis);
            Assert.That(r.Form, Is.EqualTo(VerilogForm.Synthesis));
            Assert.That(r.Text, Does.Not.Contain("1'bx").And.Not.Contain("1'bz").And.Not.Contain("===").And.Not.Contain("!==")
                .And.Not.Contain("#").And.Not.Contain("$time").And.Not.Contain("$realtime").And.Not.Contain("timescale").And.Not.Contain("initial"));
            Assert.That(r.Text, Does.Contain("always @(posedge").Or.Contain("always @(negedge"));
            Assert.That(r.Text, Does.Contain("module " + r.TopModule + " ("));
            Assert.That(r.Text, Does.EndWith("endmodule\n"));
            // the gate clocks and the at-once set and clear are in the notes
            Assert.That(string.Join("\n", r.Warnings), Does.Contain("at-once clear:"));
        }

        [Test]
        public void TheSynthesisableForm_OfTwoA50_NamesWhatItLeavesOutAndWhy()
        {
            VerilogResult r = VerilogExport.Write(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(CatalogFolder), VerilogForm.Synthesis);
            string stubs = string.Join("\n", r.Stubs);
            // the UART has no behaviour, the one-shot has a time: both are empty modules, named
            Assert.That(stubs, Does.Contain("COM2601: no synthesisable model"));
            Assert.That(stubs, Does.Contain("is a one-shot"));
            Assert.That(r.Text, Does.Contain("module rs_COM2601 ("));
            // their outputs, and the lever whose position is not known, are inputs of the top module
            Assert.That(string.Join("\n", r.Inputs), Does.Contain("has no synthesisable model"));
            Assert.That(string.Join("\n", r.Inputs), Does.Contain("lever 1 of switch 15E: its position is not known"));
            Assert.That(string.Join("\n", r.Warnings), Does.Contain("clock from a gate: 3C (7474)"));
            // 7474 set and clear together: set wins on the stored bit, named
            Assert.That(string.Join("\n", r.Warnings), Does.Contain("set and clear together:"));
            // open-collector lines are a wired AND
            Assert.That(r.Text, Does.Contain("wired AND of open-collector outputs"));
        }

        [Test]
        public void ASynthesisTestBench_RefusesAnXOnAPin()
        {
            Netlist sheet = NetlistReader.ReadFile(Sheet2A50);
            string script = "switch 15E 1 off\nswitch 15E 2 off\nswitch 15E 3 off\nswitch 15E 4 off\nset P.11 X\n";
            Assert.Throws<ArgumentException>(() => VerilogTestBench.Write(sheet, new ChipCatalog(CatalogFolder), script, VerilogForm.Synthesis));
        }

        [TestCase("nord-10/1050-sync-modem-buffer.rsc")]
        [TestCase("nd-100/3207-scsi-floppy.rsc")]
        [Category("VerilogTools")]
        public void TheSynthesisableForm_PassesVerilatorLint(string sheet)
        {
            RequireTool("verilator");
            VerilogResult r = VerilogExport.Write(NetlistReader.ReadFile(Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", sheet)), new ChipCatalog(CatalogFolder), VerilogForm.Synthesis);
            string dir = TempDir();
            try
            {
                File.WriteAllText(Path.Combine(dir, "sheet.v"), r.Text);
                // no --timing: there are no delays to time
                (int code, string output) = Wsl(dir, "verilator --lint-only -Wno-fatal -Wno-DECLFILENAME -Wno-UNUSEDSIGNAL -Wno-PINCONNECTEMPTY --top-module " + r.TopModule + " sheet.v 2>&1");
                TestContext.Out.WriteLine(output);
                Assert.That(code, Is.EqualTo(0), output);
                Assert.That(output, Does.Not.Contain("MULTIDRIVEN").And.Not.Contain("UNDRIVEN").And.Not.Contain("%Error"), output);
            }
            finally
            {
                Directory.Delete(dir, true);
            }
        }

        // the scripts whose lines the Verilog runs are compared on: the 2A50 IOX writes of
        // LogicSim2A50Tests (every lever set; lines the simulator leaves at x or z are not compared)
        private static string[] SynthScripts() => new[]
        {
            LogicSim2A50Tests.IoxWrite(0x43, Convert.ToInt32("2215", 8))
                + "expect IRFTIE_1 1\nexpect IERRIE_1 0\nexpect IACTIVE_1 1\nexpect TEST_1 1\nexpect SCEE_1 0\nexpect CARREN_1 0\nexpect HALF_1 0\n",
            LogicSim2A50Tests.IoxWrite(0x4B, Convert.ToInt32("2215", 8)) + "expect DEQL_1 0\n",
            // LogicSim2A50Tests.AfterTheWrite_Level12_FollowsIrftieAndTheReceiverFlag without its x and z
            // expects (two values have no x or z); IRFT and IERR are test inputs, the COM 2601 has no model
            LogicSim2A50Tests.IoxWrite(0x43, Convert.ToInt32("2215", 8))
                + "set IRFT_1 0\nset IERR_1 0\nstable 1 ms\nexpect LEV12_1 0\n"
                + "set IRFT_1 1\nstable 1 ms\nexpect LEV12_1 1\nexpect LEV12_0 0\n"
                + "set IRFT_1 0\nset IERR_1 1\nstable 1 ms\nexpect LEV12_1 0\n",
        };

        [TestCase(0)]
        [TestCase(1)]
        [TestCase(2)]
        [Category("VerilogTools")]
        public void TheSynthesisableForm_RunInIcarus_GivesTheSimulatorsValues(int script)
        {
            RequireTool("iverilog");
            VerilogTestBenchResult r = VerilogTestBench.Write(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(CatalogFolder), SynthScripts()[script], VerilogForm.Synthesis);
            Assert.That(r.SimFailures, Is.Empty, "the simulator itself");
            CompareKnownLines(r, RunIcarus(r.Design.Text, r.Text));
        }

        [TestCase(0)]
        [TestCase(1)]
        [TestCase(2)]
        [Category("VerilogTools")]
        public void TheSynthesisableForm_RunInVerilator_GivesTheSimulatorsValues(int script)
        {
            RequireTool("verilator");
            VerilogTestBenchResult r = VerilogTestBench.Write(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(CatalogFolder), SynthScripts()[script], VerilogForm.Synthesis);
            Assert.That(r.SimFailures, Is.Empty, "the simulator itself");
            string dir = TempDir();
            try
            {
                File.WriteAllText(Path.Combine(dir, "sheet.v"), r.Design.Text);
                File.WriteAllText(Path.Combine(dir, "tb.v"), r.Text);
                (int code, string output) = Wsl(dir, "verilator --binary --timing -CFLAGS -fcoroutines --timescale 1ps/1fs -Wno-fatal -Wno-lint -Wno-style -Wno-TIMESCALEMOD --top-module tb -o tb sheet.v tb.v >build.log 2>&1 && ./obj_dir/tb 2>&1 || cat build.log");
                Assert.That(code, Is.EqualTo(0), output);
                CompareKnownLines(r, output);
            }
            finally
            {
                Directory.Delete(dir, true);
            }
        }

        [TestCase("nord-10/1050-sync-modem-buffer.rsc")]
        [TestCase("nd-100/3207-scsi-floppy.rsc")]
        [Category("VerilogTools")]
        public void TheSynthesisableForm_IsBuiltByYosys(string sheet)
        {
            RequireTool("yosys");
            VerilogResult r = VerilogExport.Write(NetlistReader.ReadFile(Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", sheet)), new ChipCatalog(CatalogFolder), VerilogForm.Synthesis);
            string dir = TempDir();
            try
            {
                File.WriteAllText(Path.Combine(dir, "sheet.v"), r.Text);
                (int code, string output) = Wsl(dir, "yosys -q -p 'read_verilog sheet.v; synth -top " + r.TopModule + "; stat' 2>&1");
                TestContext.Out.WriteLine(output);
                Assert.That(code, Is.EqualTo(0), output);
                Assert.That(output, Does.Not.Contain("ERROR"), output);
            }
            finally
            {
                Directory.Delete(dir, true);
            }
        }

        // TI 1976 TTL Data Book page 5-22 (74) and page 5-34 (112), function tables: PRESET L,
        // CLEAR L gives Q H and Q-bar H ("nonstable"), read from the page images 2026-11-29
        private static Netlist PresetAndClear()
        {
            Netlist n = new() { Format = "nd-netlist", FormatVersion = 1 };
            n.Parts.Add(new Part { Ref = "U1", Type = "7474" });
            n.Parts.Add(new Part { Ref = "U2", Type = "74LS112" });
            string[] nets =
            {
                "PR:U1.4 U2.4 P.1", "CLR:U1.1 U2.15 P.2", "D:U1.2 U2.3 U2.2 P.3", "CK:U1.3 U2.1 P.4",
                "Q74:U1.5", "QB74:U1.6", "Q112:U2.5", "QB112:U2.6", "VCC:U1.14 U2.16", "GND:U1.7 U2.8",
            };
            for (int i = 0; i < nets.Length; i++)
            {
                int colon = nets[i].IndexOf(':');
                Net net = new() { Name = nets[i].Substring(0, colon), Active = ActiveLevel.None };
                string[] pins = nets[i].Substring(colon + 1).Split(' ');
                for (int k = 0; k < pins.Length; k++)
                    net.Pins.Add(new PinReference { At = pins[k], Confidence = Confidence.Read });
                n.Nets.Add(net);
            }
            return n;
        }

        private const string BothActScript = "set P.3 0\nset P.4 0\nset P.1 1\nset P.2 1\nstable\nset P.1 0\nset P.2 0\nstable\n"
            + "expect Q74 1\nexpect QB74 1\nexpect Q112 1\nexpect QB112 1\n";

        [Test]
        public void PresetAndClearTogether_TheSimulatorGivesBothOutputsHigh()
        {
            VerilogTestBenchResult r = VerilogTestBench.Write(PresetAndClear(), new ChipCatalog(CatalogFolder), BothActScript);
            Assert.That(r.SimFailures, Is.Empty);
            Assert.That(r.Checks, Is.EqualTo(4));
        }

        [TestCase(VerilogForm.Simulation)]
        [TestCase(VerilogForm.Synthesis)]
        [Category("VerilogTools")]
        public void PresetAndClearTogether_RunInIcarus_GivesBothOutputsHigh(VerilogForm form)
        {
            RequireTool("iverilog");
            VerilogTestBenchResult r = VerilogTestBench.Write(PresetAndClear(), new ChipCatalog(CatalogFolder), BothActScript, form);
            Assert.That(r.SimFailures, Is.Empty, "the simulator itself");
            string output = RunIcarus(r.Design.Text, r.Text);
            if (form == VerilogForm.Synthesis)
                CompareKnownLines(r, output);
            else
                CompareWithSimulator(r, output);
        }

        // two buffers of one 74125 (TI page 1: Y = A while G is low, off while G is high) drive the same line
        private static Netlist TwoDriversOnOneLine()
        {
            Netlist n = new() { Format = "nd-netlist", FormatVersion = 1 };
            n.Parts.Add(new Part { Ref = "U1", Type = "74125" });
            string[] nets =
            {
                "G1:U1.1 P.1", "A1:U1.2 P.2", "G2:U1.4 P.3", "A2:U1.5 P.4", "Y:U1.3 U1.6 P.5",
                "VCC:U1.14", "GND:U1.7",
            };
            for (int i = 0; i < nets.Length; i++)
            {
                int colon = nets[i].IndexOf(':');
                Net net = new() { Name = nets[i].Substring(0, colon), Active = ActiveLevel.None };
                string[] pins = nets[i].Substring(colon + 1).Split(' ');
                for (int k = 0; k < pins.Length; k++)
                    net.Pins.Add(new PinReference { At = pins[k], Confidence = Confidence.Read });
                n.Nets.Add(net);
            }
            return n;
        }

        /// <summary>
        /// Two enabled buffers driving 0 and 1 onto one line: the simulator gives x, the FPGA form raises its
        /// clash output (BUGS.md B30); the same two driving 1 and 1 raise nothing.
        /// </summary>
        [Test]
        [Category("VerilogTools")]
        public void TwoDriversAtOnce_RaiseTheClashOutput_OnlyWhenTheyDisagree()
        {
            RequireTool("iverilog");
            const string agree = "set P.1 0\nset P.3 0\nset P.2 1\nset P.4 1\nstable\nexpect Y 1\n";
            VerilogTestBenchResult same = VerilogTestBench.Write(TwoDriversOnOneLine(), new ChipCatalog(CatalogFolder), agree, VerilogForm.Synthesis);
            Assert.That(same.SimFailures, Is.Empty, "the simulator itself");
            string quiet = RunIcarus(same.Design.Text, same.Text);
            Assert.That(quiet, Does.Not.Contain("CLASH"), quiet);
            Assert.That(quiet, Does.Contain("RESULT"), quiet);

            const string disagree = "set P.1 0\nset P.3 0\nset P.2 1\nset P.4 1\nstable\nset P.2 0\nstable\n";
            VerilogTestBenchResult r = VerilogTestBench.Write(TwoDriversOnOneLine(), new ChipCatalog(CatalogFolder), disagree, VerilogForm.Synthesis);
            int y = r.LineKeys.IndexOf("Y");
            Assert.That(y, Is.GreaterThanOrEqualTo(0));
            Assert.That(r.LineValues[y], Is.EqualTo(SimValue.Unknown), "the simulator gives x for 0 against 1");
            string output = RunIcarus(r.Design.Text, r.Text);
            Assert.That(output, Does.Contain("CLASH"), output);
        }

        // compares the lines the simulator knows (0 or 1); x and z lines have no two-value form
        private static void CompareKnownLines(VerilogTestBenchResult r, string output)
        {
            string[] lines = output.Replace("\r", "", StringComparison.Ordinal).Split('\n');
            int checks = 0;
            int compared = 0;
            List<string> differ = new();
            bool result = false;
            for (int i = 0; i < lines.Length; i++)
            {
                string[] w = lines[i].Split(' ', StringSplitOptions.RemoveEmptyEntries);
                if (w.Length == 0)
                    continue;
                Assert.That(w[0], Is.Not.EqualTo("CLASH"), lines[i]);
                if (w[0] == "CHECK")
                {
                    checks++;
                    Assert.That(w[5], Is.EqualTo("ok"), lines[i]);
                }
                else if (w[0] == "LINE")
                {
                    int index = int.Parse(w[1], CultureInfo.InvariantCulture);
                    SimValue v = r.LineValues[index];
                    if (v != SimValue.Low && v != SimValue.High)
                        continue;
                    string want = v == SimValue.High ? "1" : "0";
                    if (w[2] != want)
                        differ.Add(r.LineKeys[index] + ": Verilog " + w[2] + ", simulator " + want);
                    compared++;
                }
                else if (w[0] == "RESULT")
                {
                    result = true;
                    Assert.That(w[2], Is.EqualTo("0"), lines[i]);
                }
            }
            Assert.That(result, Is.True, "the test bench did not finish:\n" + output);
            Assert.That(checks, Is.EqualTo(r.Checks));
            Assert.That(compared, Is.GreaterThan(0));
            TestContext.Out.WriteLine(compared + " of " + r.LineKeys.Count + " lines compared (the others x or z in the simulator), " + r.Checks + " checks, " + r.Skipped + " left out");
            Assert.That(differ, Is.Empty, string.Join("\n", differ));
        }

        private static void CompareWithSimulator(VerilogTestBenchResult r, string output)
        {
            string[] lines = output.Replace("\r", "", StringComparison.Ordinal).Split('\n');
            int checks = 0;
            int compared = 0;
            List<string> differ = new();
            bool result = false;
            for (int i = 0; i < lines.Length; i++)
            {
                string[] w = lines[i].Split(' ', StringSplitOptions.RemoveEmptyEntries);
                if (w.Length == 0)
                    continue;
                if (w[0] == "CHECK")
                {
                    checks++;
                    Assert.That(w[5], Is.EqualTo("ok"), lines[i]);
                }
                else if (w[0] == "LINE")
                {
                    int index = int.Parse(w[1], CultureInfo.InvariantCulture);
                    string want = char.ToLowerInvariant(SimValues.Letter(r.LineValues[index])).ToString();
                    if (w[2] != want)
                        differ.Add(r.LineKeys[index] + ": Verilog " + w[2] + ", simulator " + want);
                    compared++;
                }
                else if (w[0] == "RESULT")
                {
                    result = true;
                    Assert.That(w[2], Is.EqualTo("0"), lines[i]);
                }
            }
            Assert.That(result, Is.True, "the test bench did not finish:\n" + output);
            Assert.That(checks, Is.EqualTo(r.Checks));
            Assert.That(compared, Is.EqualTo(r.LineKeys.Count));
            Assert.That(differ, Is.Empty, string.Join("\n", differ));
        }

        private static string RunIcarus(string design, string bench)
        {
            string dir = TempDir();
            try
            {
                File.WriteAllText(Path.Combine(dir, "sheet.v"), design);
                File.WriteAllText(Path.Combine(dir, "tb.v"), bench);
                (int code, string output) = Wsl(dir, "iverilog -g2012 -o tb.vvp sheet.v tb.v 2>&1 && vvp -n tb.vvp 2>&1");
                Assert.That(code, Is.EqualTo(0), output);
                return output;
            }
            finally
            {
                Directory.Delete(dir, true);
            }
        }

        private static void RequireTool(string tool)
        {
            (int code, string _) = Wsl(null, "which " + tool);
            if (code != 0)
                Assert.Ignore(tool + " is not installed in WSL (docs/PLAN.md section 5 says what to install).");
        }

        private static string TempDir()
        {
            string dir = Path.Combine(Path.GetTempPath(), "retroschematic-verilog-" + Guid.NewGuid().ToString("N"));
            Directory.CreateDirectory(dir);
            return dir;
        }

        // runs a shell command in WSL, in a Windows folder; -1 when WSL itself cannot be started
        private static (int Code, string Output) Wsl(string? dir, string command)
        {
            string cd = dir == null ? "" : "cd '" + WslPath(dir) + "' && ";
            ProcessStartInfo psi = new("wsl.exe")
            {
                RedirectStandardOutput = true,
                RedirectStandardError = true,
                UseShellExecute = false,
                CreateNoWindow = true,
            };
            psi.ArgumentList.Add("-e");
            psi.ArgumentList.Add("sh");
            psi.ArgumentList.Add("-c");
            psi.ArgumentList.Add(cd + command);
            try
            {
                using Process p = Process.Start(psi)!;
                string output = p.StandardOutput.ReadToEnd() + p.StandardError.ReadToEnd();
                p.WaitForExit();
                return (p.ExitCode, output);
            }
            catch (System.ComponentModel.Win32Exception e)
            {
                return (-1, e.Message);
            }
        }

        private static string WslPath(string windows)
        {
            string full = Path.GetFullPath(windows);
            return "/mnt/" + char.ToLowerInvariant(full[0]) + full.Substring(2).Replace('\\', '/');
        }

        private static int Count(string text, string part)
        {
            int n = 0;
            for (int i = text.IndexOf(part, StringComparison.Ordinal); i >= 0; i = text.IndexOf(part, i + 1, StringComparison.Ordinal))
                n++;
            return n;
        }
    }
}
