//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text;

namespace RetroSchematic.Model
{
    /// <summary>
    /// Writes a Verilog test bench from a simulator script (<see cref="SimScript"/>): the script
    /// is run in the simulator first, and the test bench then drives the same connector pins and
    /// forces the same signals at the same times, checks every <c>expect</c> step, and at the end
    /// prints the value of every line, so a Verilog run can be compared line by line with the
    /// simulator.
    /// </summary>
    /// <remarks>
    /// <para>
    /// Switch steps must come first: they are part of the design (a lever joins two lines), so
    /// they go into the Verilog export. A <c>stable</c> step becomes a wait until the time the
    /// simulator reached. Every pin set at one moment changes at one moment; each time the
    /// simulator works things out between steps of the same moment (an <c>expect</c>, a
    /// <c>wait 0</c>), the test bench lets 2 fs pass, so the chips are worked out there too.
    /// </para>
    /// <para>
    /// Output lines: <c>CHECK n target got want ok|FAILED</c> per expect step,
    /// <c>LINE index got</c> per line at the end, then <c>RESULT checks failures</c>.
    /// </para>
    /// </remarks>
    public static class VerilogTestBench
    {
        /// <summary>
        /// Writes the Verilog of a sheet and the test bench of a script.
        /// </summary>
        /// <param name="sheet">
        /// The sheet.
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue.
        /// </param>
        /// <param name="script">
        /// The simulator script.
        /// </param>
        /// <returns>
        /// The design, the test bench, and what the simulator gave.
        /// </returns>
        /// <exception cref="ExportException">
        /// The sheet cannot be exported (OPEN connections).
        /// </exception>
        /// <exception cref="ArgumentException">
        /// A script step cannot be read, or a switch step comes after another step.
        /// </exception>
        public static VerilogTestBenchResult Write(Netlist sheet, ChipCatalog? catalog, string script)
            => Write(sheet, catalog, script, VerilogForm.Simulation);

        /// <summary>
        /// Writes the Verilog of a sheet in the form asked for and the test bench of a script.
        /// </summary>
        /// <remarks>
        /// <para>
        /// For the synthesisable form the test bench drives each connector pin's value and
        /// enable, ties every extra input of the top module (a level the sheet does not give)
        /// to 0, and leaves out each <c>expect</c> of x, and of z on a line (two values have
        /// neither). A script that sets a pin to x is refused.
        /// </para>
        /// </remarks>
        /// <param name="sheet">
        /// The sheet.
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue.
        /// </param>
        /// <param name="script">
        /// The simulator script.
        /// </param>
        /// <param name="form">
        /// Which Verilog form the test bench is for.
        /// </param>
        /// <returns>
        /// The design, the test bench, and what the simulator gave.
        /// </returns>
        /// <exception cref="ExportException">
        /// The sheet cannot be exported (OPEN connections).
        /// </exception>
        /// <exception cref="ArgumentException">
        /// A script step cannot be read, a switch step comes after another step, or (synthesisable
        /// form) a step sets a pin to x.
        /// </exception>
        public static VerilogTestBenchResult Write(Netlist sheet, ChipCatalog? catalog, string script, VerilogForm form)
        {
            ExportDesign.Build(sheet, catalog).ThrowIfNotOk();
            LogicSim run = new(sheet, catalog);
            List<SimScriptStep> steps = new();
            SimScriptResult simResult = SimScript.Run(run, script, steps);
            List<VerilogLever> levers = new();
            for (int i = 0; i < steps.Count; i++)
            {
                if (steps[i].Kind != SimStepKind.Switch)
                    continue;
                int hash = steps[i].Target.LastIndexOf('#');
                levers.Add(new VerilogLever(steps[i].Target.Substring(0, hash), int.Parse(steps[i].Target.AsSpan(hash + 1), NumberStyles.Integer, CultureInfo.InvariantCulture), steps[i].Value == SimValue.High));
            }
            VerilogResult design = VerilogExport.Write(sheet, catalog, levers, form, out LogicSim sim);
            VerilogTestBenchResult r = new() { Design = design, SimFailures = simResult.Failures };
            SimNet[] runNets = run.ExportNets;
            SimNet[] nets = sim.ExportNets;
            if (runNets.Length != nets.Length)
                throw new InvalidOperationException("The script's simulation and the export's have different lines.");
            for (int i = 0; i < runNets.Length; i++)
            {
                if (runNets[i].Key != nets[i].Key)
                    throw new InvalidOperationException("Line " + i + " is " + runNets[i].Key + " in the script's simulation and " + nets[i].Key + " in the export's.");
                r.LineKeys.Add(runNets[i].Key);
                r.LineValues.Add((SimValue)runNets[i].Value);
            }
            if (form == VerilogForm.Synthesis)
            {
                SynthesisBench(r, design, sim, steps);
                return r;
            }

            StringBuilder sb = new();
            sb.Append("// Test bench written by RetroSchematic from a simulator script; run with the sheet's Verilog:\n");
            sb.Append("//   iverilog -g2012 -o tb.vvp sheet.v tb.v && vvp tb.vvp\n");
            sb.Append("`timescale 1ps/1fs\n\nmodule tb;\n");
            List<string> ports = new();
            // a dictionary has no index: copy its entries out, as the coding rules allow
            foreach (KeyValuePair<string, string> kv in design.ExternalPorts)
                ports.Add(kv.Key);
            ports.Sort(StringComparer.Ordinal);
            Dictionary<string, string> regOf = new(StringComparer.Ordinal);
            for (int i = 0; i < ports.Count; i++)
            {
                string reg = "x" + i.ToString(CultureInfo.InvariantCulture);
                regOf[ports[i]] = reg;
                sb.Append("  reg ").Append(reg).Append(" = 1'bz; // ").Append(ports[i]).Append('\n');
            }
            sb.Append("  integer checks = 0;\n  integer fails = 0;\n");
            sb.Append("  ").Append(design.TopModule).Append(" dut (");
            for (int i = 0; i < ports.Count; i++)
                sb.Append(i == 0 ? "\n" : ",\n").Append("    .").Append(design.ExternalPorts[ports[i]]).Append('(').Append(regOf[ports[i]]).Append(')');
            sb.Append("\n  );\n");
            sb.Append("  initial begin\n    // after the power-on work at 1 fs\n    #0.002;\n");
            long cur = 0;
            bool pending = false;
            int check = 0;
            for (int i = 0; i < steps.Count; i++)
            {
                SimScriptStep s = steps[i];
                switch (s.Kind)
                {
                    case SimStepKind.Switch:
                        break;
                    case SimStepKind.Set:
                        GoTo(sb, s.TimePs, ref cur, ref pending);
                        if (regOf.TryGetValue(s.Target, out string? reg))
                            sb.Append("    ").Append(reg).Append(" = ").Append(Literal(s.Value)).Append("; // ").Append(s.Target).Append('\n');
                        else
                        {
                            string wire = "dut." + design.NetWires[sim.ExportNetOf(s.Target)];
                            if (s.Value == SimValue.NotDriven)
                                sb.Append("    release ").Append(wire).Append("; // ").Append(s.Target).Append('\n');
                            else
                                sb.Append("    force ").Append(wire).Append(" = ").Append(Literal(s.Value)).Append("; // ").Append(s.Target).Append('\n');
                        }
                        pending = true;
                        break;
                    case SimStepKind.Settle:
                        if (s.TimePs > cur)
                            GoTo(sb, s.TimePs, ref cur, ref pending);
                        else if (pending)
                        {
                            sb.Append("    #0.002;\n");
                            pending = false;
                        }
                        break;
                    case SimStepKind.Check:
                        {
                            GoTo(sb, s.TimePs, ref cur, ref pending);
                            int d = sim.ExportOutputDriver(s.Target);
                            string value;
                            if (d >= 0)
                                value = "dut." + design.DriverWires[d];
                            else
                            {
                                string wire = "dut." + design.NetWires[sim.ExportNetOf(s.Target)];
                                value = sim.ExportIsChipPin(s.Target) ? "((" + wire + " === 1'bz) ? 1'bx : " + wire + ")" : wire;
                            }
                            string want = Literal(s.Value);
                            sb.Append("    checks = checks + 1;\n");
                            sb.Append("    if (").Append(value).Append(" === ").Append(want).Append(") $display(\"CHECK ").Append(check).Append(' ').Append(s.Target)
                                .Append(" %b ").Append(Letter(s.Value)).Append(" ok\", ").Append(value).Append(");\n");
                            sb.Append("    else begin fails = fails + 1; $display(\"CHECK ").Append(check).Append(' ').Append(s.Target)
                                .Append(" %b ").Append(Letter(s.Value)).Append(" FAILED at %0t\", ").Append(value).Append(", $realtime); end\n");
                            check++;
                            break;
                        }
                    default:
                        throw new InvalidOperationException("Step kind " + s.Kind + " is not known.");
                }
            }
            sb.Append("    #0.002;\n");
            for (int i = 0; i < nets.Length; i++)
                sb.Append("    $display(\"LINE ").Append(i).Append(" %b\", dut.").Append(design.NetWires[i]).Append(");\n");
            sb.Append("    $display(\"RESULT %0d %0d\", checks, fails);\n    $finish;\n  end\nendmodule\n");
            r.Text = sb.ToString();
            r.Checks = check;
            return r;
        }

        private static void SynthesisBench(VerilogTestBenchResult r, VerilogResult design, LogicSim sim, List<SimScriptStep> steps)
        {
            SimNet[] nets = sim.ExportNets;
            StringBuilder sb = new();
            sb.Append("// Test bench written by RetroSchematic from a simulator script, for the synthesisable form:\n");
            sb.Append("//   iverilog -g2012 -o tb.vvp sheet.v tb.v && vvp tb.vvp\n");
            sb.Append("`timescale 1ps/1fs\n\nmodule tb;\n");
            List<string> ports = new();
            // a dictionary has no index: copy its entries out, as the coding rules allow
            foreach (KeyValuePair<string, string> kv in design.ExternalPorts)
                ports.Add(kv.Key);
            ports.Sort(StringComparer.Ordinal);
            Dictionary<string, string> regOf = new(StringComparer.Ordinal);
            for (int i = 0; i < ports.Count; i++)
            {
                string reg = "x" + i.ToString(CultureInfo.InvariantCulture);
                regOf[ports[i]] = reg;
                sb.Append("  reg ").Append(reg).Append(" = 1'b0, ").Append(reg).Append("_en = 1'b0; // ").Append(ports[i]).Append('\n');
            }
            for (int i = 0; i < design.InputPorts.Count; i++)
                sb.Append("  reg k").Append(i).Append(" = 1'b0; // ").Append(design.Inputs[i]).Append('\n');
            sb.Append("  wire clash;\n  integer checks = 0;\n  integer fails = 0;\n");
            sb.Append("  ").Append(design.TopModule).Append(" dut (");
            for (int i = 0; i < ports.Count; i++)
            {
                string p = design.ExternalPorts[ports[i]];
                sb.Append(i == 0 ? "\n" : ",\n").Append("    .").Append(p).Append('(').Append(regOf[ports[i]]).Append("), .").Append(p).Append("_en(").Append(regOf[ports[i]]).Append("_en)");
            }
            for (int i = 0; i < design.InputPorts.Count; i++)
                sb.Append(ports.Count + i == 0 ? "\n" : ",\n").Append("    .").Append(design.InputPorts[i]).Append("(k").Append(i).Append(')');
            sb.Append(ports.Count + design.InputPorts.Count == 0 ? "\n" : ",\n").Append("    .").Append(design.ClashPort).Append("(clash)\n  );\n");
            sb.Append("  always @(posedge clash) $display(\"CLASH at %0t\", $realtime);\n");
            sb.Append("  initial begin\n    #0.002;\n");
            long cur = 0;
            bool pending = false;
            int check = 0;
            for (int i = 0; i < steps.Count; i++)
            {
                SimScriptStep s = steps[i];
                switch (s.Kind)
                {
                    case SimStepKind.Switch:
                        break;
                    case SimStepKind.Set:
                        if (s.Value == SimValue.Unknown)
                            throw new ArgumentException("The synthesisable form has no x: the script sets " + s.Target + " to X.");
                        GoTo(sb, s.TimePs, ref cur, ref pending);
                        if (regOf.TryGetValue(s.Target, out string? reg))
                        {
                            if (s.Value == SimValue.NotDriven)
                                sb.Append("    ").Append(reg).Append("_en = 1'b0; // ").Append(s.Target).Append(" let go\n");
                            else
                                sb.Append("    ").Append(reg).Append(" = ").Append(Literal(s.Value)).Append("; ").Append(reg).Append("_en = 1'b1; // ").Append(s.Target).Append('\n');
                        }
                        else
                        {
                            string wire = "dut." + design.NetWires[sim.ExportNetOf(s.Target)];
                            if (s.Value == SimValue.NotDriven)
                                sb.Append("    release ").Append(wire).Append("; // ").Append(s.Target).Append('\n');
                            else
                                sb.Append("    force ").Append(wire).Append(" = ").Append(Literal(s.Value)).Append("; // ").Append(s.Target).Append('\n');
                        }
                        pending = true;
                        break;
                    case SimStepKind.Settle:
                        if (s.TimePs > cur)
                            GoTo(sb, s.TimePs, ref cur, ref pending);
                        else if (pending)
                        {
                            sb.Append("    #0.002;\n");
                            pending = false;
                        }
                        break;
                    case SimStepKind.Check:
                        {
                            int d = sim.ExportOutputDriver(s.Target);
                            if (s.Value == SimValue.Unknown || (d < 0 && s.Value == SimValue.NotDriven))
                            {
                                r.Skipped++;
                                break;
                            }
                            GoTo(sb, s.TimePs, ref cur, ref pending);
                            string cond;
                            string got;
                            if (d >= 0)
                            {
                                string dw = "dut." + design.DriverWires[d];
                                cond = s.Value == SimValue.NotDriven ? "!" + dw + "_e" : "(" + dw + "_e && " + dw + " == " + Literal(s.Value) + ")";
                                got = "(" + dw + "_e ? (" + dw + " ? \"1\" : \"0\") : \"z\")";
                            }
                            else
                            {
                                string wire = "dut." + design.NetWires[sim.ExportNetOf(s.Target)];
                                cond = "(" + wire + " == " + Literal(s.Value) + ")";
                                got = "(" + wire + " ? \"1\" : \"0\")";
                            }
                            sb.Append("    checks = checks + 1;\n");
                            sb.Append("    if (").Append(cond).Append(") $display(\"CHECK ").Append(check).Append(' ').Append(s.Target)
                                .Append(" %s ").Append(Letter(s.Value)).Append(" ok\", ").Append(got).Append(");\n");
                            sb.Append("    else begin fails = fails + 1; $display(\"CHECK ").Append(check).Append(' ').Append(s.Target)
                                .Append(" %s ").Append(Letter(s.Value)).Append(" FAILED at %0t\", ").Append(got).Append(", $realtime); end\n");
                            check++;
                            break;
                        }
                    default:
                        throw new InvalidOperationException("Step kind " + s.Kind + " is not known.");
                }
            }
            sb.Append("    #0.002;\n");
            for (int i = 0; i < nets.Length; i++)
                sb.Append("    $display(\"LINE ").Append(i).Append(" %b\", dut.").Append(design.NetWires[i]).Append(");\n");
            sb.Append("    $display(\"RESULT %0d %0d\", checks, fails);\n    $finish;\n  end\nendmodule\n");
            r.Text = sb.ToString();
            r.Checks = check;
        }

        private static void GoTo(StringBuilder sb, long ps, ref long cur, ref bool pending)
        {
            if (ps <= cur)
                return;
            // 2 fs after the whole picosecond: after the chips have worked out its line changes
            sb.Append("    #((").Append(ps.ToString(CultureInfo.InvariantCulture)).Append(" + 0.002) - $realtime);\n");
            cur = ps;
            pending = false;
        }

        private static string Literal(SimValue v) => v switch
        {
            SimValue.Low => "1'b0",
            SimValue.High => "1'b1",
            SimValue.Unknown => "1'bx",
            _ => "1'bz",
        };

        private static char Letter(SimValue v) => v switch
        {
            SimValue.Low => '0',
            SimValue.High => '1',
            SimValue.Unknown => 'x',
            _ => 'z',
        };
    }
}
