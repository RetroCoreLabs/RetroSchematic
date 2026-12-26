//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Text;

namespace RetroSchematic.Model
{
    /// <summary>
    /// Writes a sheet as Verilog (PLAN.md section 5): one module per chip type, made from the chip
    /// file's behaviour data (output formulas, stored bits with their clocks, set, clear and
    /// at-once rules, output enables, timing entries), and one top module with one instance per
    /// chip and one wire per line. It is built from a <see cref="LogicSim"/> of the sheet, so the
    /// lines, drivers, pull resistors, straps, switch levers and one-shot widths are exactly the
    /// simulator's.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The modules do what the simulator does, step for step, with Verilog's four values (0, 1,
    /// x, z): a chip is worked out once per moment after its input lines have settled, its
    /// stored bits move by the same edge, set, clear and at-once rules (an edge to or from x
    /// gives x unless the new value is the same), and each output changes after the delay the
    /// simulator takes (the largest typical delay of the entries whose input changed, 1 ns where
    /// none matches), keeping only the newest value when it changes again before then. So the
    /// modules are for simulation (Icarus Verilog, 4 values); Verilator runs only 2 values and
    /// is used for the lint check. The form for an FPGA (two values, plain clocked registers, buses as
    /// multiplexers) is <see cref="VerilogForm.Synthesis"/>, written by VerilogExport.Synth.cs.
    /// </para>
    /// <para>
    /// Lines: each chip output is a driver wire. An open-collector output gives 0 or z (lets go),
    /// an open-emitter output 1 or z, a three-state output z while it is disabled. The line is
    /// resolved by <c>rs_net</c> as the simulator resolves it: x when any driver is x or when
    /// one drives 0 and another 1, else the driven level, else the pull resistors (pull-up 1,
    /// pull-down 0, both or a resistor to a non-logic level x), else z. So open-collector lines
    /// are a wired AND with the pull-up giving the 1. A line the simulator holds at x (a part with
    /// no chip file, a lever whose position is not known) is assigned x, with the reason. A
    /// chip input reads z as x.
    /// </para>
    /// <para>
    /// Time: 1 ps units, 1 fs steps. Lines change at whole picoseconds; chips are worked out
    /// 1 fs later, so every change of one moment is seen at once, as in the simulator.
    /// </para>
    /// </remarks>
    public static partial class VerilogExport
    {
        // the helper functions every chip module holds (Verilog-2001 has no shared functions)
        private const string Helpers =
            "  // z on an input reads as x\n" +
            "  function rs_rd(input v);\n" +
            "    rs_rd = (v === 1'bz) ? 1'bx : v;\n" +
            "  endfunction\n" +
            "  // edge from 'from' to 'to': 1 seen, x may have come (one side x), 0 not\n" +
            "  function rs_edge(input was, input now, input from, input to);\n" +
            "    if (was === from && now === to) rs_edge = 1'b1;\n" +
            "    else if ((was === from || was === 1'bx) && (now === to || now === 1'bx) && !(was === 1'bx && now === 1'bx)) rs_edge = 1'bx;\n" +
            "    else rs_edge = 1'b0;\n" +
            "  endfunction\n" +
            "  // does a timing entry of edge kind e fit an output change f -> t\n" +
            "  // e: 0 PLH, 1 PHL, 2 PZH, 3 PZL, 4 PHZ, 5 PLZ, 6 PZX, 7 PXZ\n" +
            "  function rs_fits(input integer e, input f, input t);\n" +
            "    if (f === 1'bx && t === 1'bz) rs_fits = (e == 4 || e == 5 || e == 7);\n" +
            "    else if (f === 1'bz && t === 1'bx) rs_fits = (e == 2 || e == 3 || e == 6);\n" +
            "    else if (f === 1'bx || t === 1'bx) rs_fits = (e == 0 || e == 1);\n" +
            "    else if (f === 1'b0 && t === 1'b1) rs_fits = (e == 0);\n" +
            "    else if (f === 1'b1 && t === 1'b0) rs_fits = (e == 1);\n" +
            "    else if (f === 1'bz && t === 1'b1) rs_fits = (e == 2 || e == 6);\n" +
            "    else if (f === 1'bz && t === 1'b0) rs_fits = (e == 3 || e == 6);\n" +
            "    else if (f === 1'b1 && t === 1'bz) rs_fits = (e == 4 || e == 7);\n" +
            "    else if (f === 1'b0 && t === 1'bz) rs_fits = (e == 5 || e == 7);\n" +
            "    else rs_fits = 1'b0;\n" +
            "  endfunction\n";

        private const string NetModule =
            "// One line: the drivers' values (z = lets go) and the pull resistors, resolved as the\n" +
            "// simulator does: x when a driver is x or two drive 0 and 1, else the driven level, else\n" +
            "// PULL (0 none: z, 1 pull-up: 1, 2 pull-down: 0, 3 not a logic level or both: x).\n" +
            "module rs_net #(parameter integer N = 1, parameter integer PULL = 0) (input wire [N-1:0] d, output wire y);\n" +
            "  function res(input [N-1:0] v);\n" +
            "    integer i;\n" +
            "    reg a0, a1, ax;\n" +
            "    begin\n" +
            "      a0 = 1'b0; a1 = 1'b0; ax = 1'b0;\n" +
            "      for (i = 0; i < N; i = i + 1) begin\n" +
            "        if (v[i] === 1'b0) a0 = 1'b1;\n" +
            "        else if (v[i] === 1'b1) a1 = 1'b1;\n" +
            "        else if (v[i] === 1'bx) ax = 1'b1;\n" +
            "      end\n" +
            "      if (ax || (a0 && a1)) res = 1'bx;\n" +
            "      else if (a0) res = 1'b0;\n" +
            "      else if (a1) res = 1'b1;\n" +
            "      else if (PULL == 1) res = 1'b1;\n" +
            "      else if (PULL == 2) res = 1'b0;\n" +
            "      else if (PULL == 3) res = 1'bx;\n" +
            "      else res = 1'bz;\n" +
            "    end\n" +
            "  endfunction\n" +
            "  assign y = res(d);\n" +
            "endmodule\n\n";

        /// <summary>
        /// Writes the Verilog of a sheet with the switch levers as the sheet sets them.
        /// </summary>
        /// <param name="sheet">
        /// The sheet; a sheet with blocks is flattened.
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue.
        /// </param>
        /// <returns>
        /// The text and what it could not model.
        /// </returns>
        /// <exception cref="ExportException">
        /// The sheet has an OPEN connection or another export problem; every one is listed.
        /// </exception>
        public static VerilogResult Write(Netlist sheet, ChipCatalog? catalog)
            => Write(sheet, catalog, Array.Empty<VerilogLever>());

        /// <summary>
        /// Writes the Verilog of a sheet with some switch levers set, as a script's switch steps
        /// set them (a lever joins its two lines when on).
        /// </summary>
        /// <param name="sheet">
        /// The sheet; a sheet with blocks is flattened.
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue.
        /// </param>
        /// <param name="levers">
        /// The levers to set.
        /// </param>
        /// <returns>
        /// The text and what it could not model.
        /// </returns>
        /// <exception cref="ExportException">
        /// The sheet has an OPEN connection or another export problem; every one is listed.
        /// </exception>
        public static VerilogResult Write(Netlist sheet, ChipCatalog? catalog, IReadOnlyList<VerilogLever> levers)
            => Write(sheet, catalog, levers, out _);

        /// <summary>
        /// Writes the Verilog of a sheet in the form asked for, with the switch levers as the
        /// sheet sets them.
        /// </summary>
        /// <param name="sheet">
        /// The sheet; a sheet with blocks is flattened.
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue.
        /// </param>
        /// <param name="form">
        /// For simulation (four values, delays) or for an FPGA tool (two values, no delays).
        /// </param>
        /// <returns>
        /// The text and what it could not model.
        /// </returns>
        /// <exception cref="ExportException">
        /// The sheet has an OPEN connection or another export problem; every one is listed.
        /// </exception>
        public static VerilogResult Write(Netlist sheet, ChipCatalog? catalog, VerilogForm form)
            => Write(sheet, catalog, Array.Empty<VerilogLever>(), form, out _);

        /// <summary>
        /// Writes the Verilog of a sheet in the form asked for, with some switch levers set.
        /// </summary>
        /// <param name="sheet">
        /// The sheet; a sheet with blocks is flattened.
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue.
        /// </param>
        /// <param name="levers">
        /// The levers to set.
        /// </param>
        /// <param name="form">
        /// For simulation (four values, delays) or for an FPGA tool (two values, no delays).
        /// </param>
        /// <returns>
        /// The text and what it could not model.
        /// </returns>
        /// <exception cref="ExportException">
        /// The sheet has an OPEN connection or another export problem; every one is listed.
        /// </exception>
        public static VerilogResult Write(Netlist sheet, ChipCatalog? catalog, IReadOnlyList<VerilogLever> levers, VerilogForm form)
            => Write(sheet, catalog, levers, form, out _);

        internal static VerilogResult Write(Netlist sheet, ChipCatalog? catalog, IReadOnlyList<VerilogLever> levers, out LogicSim sim)
            => Write(sheet, catalog, levers, VerilogForm.Simulation, out sim);

        internal static VerilogResult Write(Netlist sheet, ChipCatalog? catalog, IReadOnlyList<VerilogLever> levers, VerilogForm form, out LogicSim sim)
        {
            ExportDesign design = ExportDesign.Build(sheet, catalog);
            design.ThrowIfNotOk();
            sim = new LogicSim(sheet, catalog);
            for (int i = 0; i < levers.Count; i++)
                sim.SetSwitch(levers[i].Ref, levers[i].Lever, levers[i].On);
            string id = string.IsNullOrEmpty(sheet.Sheet.Id) ? "sheet" : sheet.Sheet.Id;
            return form == VerilogForm.Synthesis ? WriteSynthesis(sim, id) : Write(sim, id);
        }

        /// <summary>
        /// A Verilog name made from any text: letters and digits kept, everything else _.
        /// </summary>
        /// <param name="text">
        /// The text.
        /// </param>
        /// <returns>
        /// The name.
        /// </returns>
        public static string Name(string text)
        {
            StringBuilder sb = new(text.Length);
            for (int i = 0; i < text.Length; i++)
            {
                char c = text[i];
                sb.Append((c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') ? c : '_');
            }
            return sb.ToString();
        }

        internal static VerilogResult Write(LogicSim sim, string sheetId)
        {
            VerilogResult r = new();
            ChipCatalog? catalog = sim.ExportCatalog;
            SimNet[] nets = sim.ExportNets;
            SimChip[] chips = sim.ExportChips;
            int[] driverNet = sim.ExportDriverNet;
            byte[] driverType = sim.ExportDriverType;
            string[] driverName = sim.ExportDriverName;
            StringBuilder sb = new();
            sb.Append("// Verilog of sheet ").Append(sheetId).Append(", written by RetroSchematic from the chip files' behaviour data.\n");
            sb.Append("// Values: 0, 1, x (not known), z (not driven), as in the RetroSchematic simulator; run with 4 values\n");
            sb.Append("// (iverilog -g2012). Time: 1 ps units; lines change at whole ps, chips are worked out 1 fs later.\n");
            sb.Append("// What this file cannot model is listed in comments marked NO MODEL and X.\n");
            sb.Append("`timescale 1ps/1fs\n\n");
            sb.Append(NetModule);

            // one module per chip type
            Dictionary<string, string> moduleOf = new(StringComparer.Ordinal);
            HashSet<string> used = new(StringComparer.Ordinal) { "rs_net" };
            for (int c = 0; c < chips.Length; c++)
            {
                SimChip chip = chips[c];
                if (moduleOf.ContainsKey(chip.Type))
                    continue;
                ChipInfo info = catalog!.Get(chip.Type)!;
                string name = Unique("rs_" + Name(chip.Type), used);
                moduleOf[chip.Type] = name;
                ChipBehaviour? b = info.Behaviour;
                if (b == null || b.Kind != "logic")
                {
                    string why = b == null ? "its chip file has no behaviour" : "its chip file says: " + (b.Reason.Length > 0 ? b.Reason : "no logic behaviour");
                    r.Stubs.Add(chip.Type + ": no model, " + why + "; its outputs are x");
                    StubModule(sb, name, info, why);
                }
                else
                {
                    ChipModule(sb, name, info, b, chip, r);
                }
            }

            // the top module
            string top = Unique("sheet_" + Name(sheetId), used);
            r.TopModule = top;
            HashSet<string> wires = new(StringComparer.Ordinal);
            r.NetWires = new string[nets.Length];
            for (int i = 0; i < nets.Length; i++)
                r.NetWires[i] = Unique("n_" + Name(nets[i].Key), wires);
            r.DriverWires = new string[driverNet.Length];
            for (int d = 0; d < driverNet.Length; d++)
                r.DriverWires[d] = "d" + d.ToString(CultureInfo.InvariantCulture);
            List<string> ext = new();
            // a dictionary has no index: copy its keys out, as the coding rules allow
            foreach (KeyValuePair<string, int> kv in sim.ExportExternalByPin)
                ext.Add(kv.Key);
            ext.Sort(StringComparer.Ordinal);
            sb.Append("// Sheet ").Append(sheetId).Append(": every connector pin has an input (what the outside drives, z when it\n");
            sb.Append("// lets go) and an output (the line's value).\n");
            sb.Append("module ").Append(top).Append(" (");
            for (int i = 0; i < ext.Count; i++)
            {
                string port = Unique(Name(ext[i]), wires);
                r.ExternalPorts[ext[i]] = port + "_drive";
                sb.Append(i == 0 ? "\n" : ",\n").Append("  input wire ").Append(port).Append("_drive, output wire ").Append(port);
                sb.Append(" /* ").Append(ext[i]).Append(" */");
            }
            sb.Append("\n);\n");
            for (int i = 0; i < nets.Length; i++)
                sb.Append("  wire ").Append(r.NetWires[i]).Append("; // ").Append(Comment(string.Join(", ", nets[i].Keys))).Append('\n');
            for (int d = 0; d < driverNet.Length; d++)
                sb.Append("  wire ").Append(r.DriverWires[d]).Append("; // ").Append(Comment(driverName[d])).Append('\n');
            for (int i = 0; i < ext.Count; i++)
            {
                int d = sim.ExportExternalByPin[ext[i]];
                string port = r.ExternalPorts[ext[i]];
                sb.Append("  assign ").Append(r.DriverWires[d]).Append(" = ").Append(port).Append(";\n");
                sb.Append("  assign ").Append(port.Substring(0, port.Length - 6)).Append(" = ").Append(r.NetWires[driverNet[d]]).Append(";\n");
            }
            sb.Append('\n');
            for (int i = 0; i < nets.Length; i++)
                NetCode(sb, i, nets[i], r, r.NetWires[i], r.DriverWires, driverType);
            sb.Append('\n');
            HashSet<string> instances = new(StringComparer.Ordinal);
            for (int c = 0; c < chips.Length; c++)
                Instance(sb, chips[c], catalog!.Get(chips[c].Type)!, moduleOf[chips[c].Type], Unique("u_" + Name(chips[c].Ref), instances), r);
            sb.Append("endmodule\n");
            Warnings(sim, r);
            for (int i = 0; i < sim.Notes.Count; i++)
            {
                // a part with no chip file has no module: its lines are held at x (XLines)
                if (sim.Notes[i].StartsWith("part ", StringComparison.Ordinal) && sim.Notes[i].Contains("has no chip file", StringComparison.Ordinal))
                    r.Stubs.Add(sim.Notes[i].TrimEnd('.') + "; no module, its lines are x");
            }
            r.Text = sb.ToString();
            return r;
        }

        private static void NetCode(StringBuilder sb, int index, SimNet net, VerilogResult r, string wire, string[] driverWires, byte[] driverType)
        {
            if (net.Supply >= 0)
            {
                sb.Append("  assign ").Append(wire).Append(" = ").Append(net.Supply == 1 ? "1'b1" : net.Supply == 0 ? "1'b0" : "1'bx")
                    .Append("; // supply ").Append(Comment(net.SupplyText)).Append(net.Supply == 2 ? ", not a logic level" : "").Append('\n');
                return;
            }
            if (net.StrictUnknown.Count > 0)
            {
                string why = string.Join("; ", net.StrictUnknown);
                sb.Append("  assign ").Append(wire).Append(" = 1'bx; // X: ").Append(Comment(why)).Append('\n');
                r.XLines.Add(net.Key + ": " + why);
                return;
            }
            int pull = net.WeakUp.Count > 0 && net.WeakDown.Count > 0 ? 3 : net.WeakUp.Count > 0 ? 1 : net.WeakDown.Count > 0 ? 2 : net.WeakUnknown.Count > 0 ? 3 : 0;
            string pullText = pull == 1 ? string.Join(", ", net.WeakUp) : pull == 2 ? string.Join(", ", net.WeakDown)
                : pull == 3 ? string.Join(", ", net.WeakUp) + " " + string.Join(", ", net.WeakDown) + " " + string.Join(", ", net.WeakUnknown) : "";
            if (net.Drivers.Count == 0)
            {
                sb.Append("  assign ").Append(wire).Append(" = ").Append(pull == 1 ? "1'b1" : pull == 2 ? "1'b0" : pull == 3 ? "1'bx" : "1'bz")
                    .Append("; // no driver").Append(pullText.Length > 0 ? ": " + Comment(pullText.Trim()) : "").Append('\n');
                return;
            }
            bool wired = false;
            sb.Append("  rs_net #(.N(").Append(net.Drivers.Count).Append("), .PULL(").Append(pull).Append(")) r").Append(index).Append(" (.d({");
            for (int k = 0; k < net.Drivers.Count; k++)
            {
                if (k > 0)
                    sb.Append(", ");
                sb.Append(driverWires[net.Drivers[k]]);
                wired |= driverType[net.Drivers[k]] == LogicSim.OpenCollector;
            }
            sb.Append("}), .y(").Append(wire).Append("));");
            if (wired || pullText.Length > 0)
                sb.Append(" //").Append(wired ? " wired AND of open-collector outputs" : "").Append(pullText.Length > 0 ? "; " + Comment(pullText.Trim()) : "");
            sb.Append('\n');
        }

        private static void Instance(StringBuilder sb, SimChip c, ChipInfo info, string module, string name, VerilogResult r)
        {
            sb.Append("  ").Append(module);
            bool first = true;
            for (int i = 0; i < c.Bits.Length; i++)
            {
                if (!c.Bits[i].OneShot)
                    continue;
                sb.Append(first ? " #(" : ", ").Append(".PW").Append(i).Append('(').Append(c.Bits[i].PulsePs < 0 ? "-64'sd1" : "64'sd" + c.Bits[i].PulsePs.ToString(CultureInfo.InvariantCulture)).Append(')');
                first = false;
            }
            if (!first)
                sb.Append(')');
            sb.Append(' ').Append(name).Append(" ( // ").Append(Comment(c.Ref + " " + c.Type)).Append('\n');
            r.Instances[c.Ref] = name;
            List<string> ports = new();
            for (int i = 0; i < c.PinKeys.Length; i++)
            {
                string num = info.Pins[i].Number.ToString(CultureInfo.InvariantCulture);
                string line = c.PinNet[i] >= 0 ? r.NetWires[c.PinNet[i]] : "1'bx";
                if (c.PinRoles[i] == "output")
                {
                    string drv = "";
                    for (int k = 0; k < c.Outs.Length; k++)
                    {
                        if (c.Outs[k].Pin == i)
                            drv = r.DriverWires[c.Outs[k].Driver];
                    }
                    ports.Add("    .p" + num + "(" + drv + "), .l" + num + "(" + line + ")");
                }
                else
                {
                    ports.Add("    .p" + num + "(" + line + ")");
                }
            }
            sb.Append(string.Join(",\n", ports)).Append("\n  );\n");
        }

        private static void Ports(StringBuilder sb, string name, ChipInfo info)
        {
            sb.Append("module ").Append(name);
            HashSet<int> numbers = new();
            List<string> ports = new();
            for (int i = 0; i < info.Pins.Count; i++)
            {
                ChipPin p = info.Pins[i];
                if (!numbers.Add(p.Number))
                    throw new InvalidDataException("Chip " + info.Id + ": pin " + p.Number + " is in its chip file twice.");
                string num = p.Number.ToString(CultureInfo.InvariantCulture);
                ports.Add(p.Role == "output"
                    ? "  output wire p" + num + ", input wire l" + num + " /* " + Comment(p.Key) + ", output; l" + num + " is its line */"
                    : "  input wire p" + num + " /* " + Comment(p.Key) + ", " + p.Role + " */");
            }
            sb.Append(" (\n").Append(string.Join(",\n", ports)).Append("\n);\n");
        }

        private static void StubModule(StringBuilder sb, string name, ChipInfo info, string why)
        {
            sb.Append("// ").Append(Comment(info.Id + " " + info.Title)).Append('\n');
            sb.Append("// NO MODEL: ").Append(Comment(why)).Append(". The pins are right; every output is x (not known).\n");
            Ports(sb, name, info);
            for (int i = 0; i < info.Pins.Count; i++)
            {
                if (info.Pins[i].Role == "output")
                    sb.Append("  assign p").Append(info.Pins[i].Number.ToString(CultureInfo.InvariantCulture)).Append(" = 1'bx;\n");
            }
            sb.Append("endmodule\n\n");
        }

        private static void ChipModule(StringBuilder sb, string name, ChipInfo info, ChipBehaviour b, SimChip sample, VerilogResult r)
        {
            int pc = info.Pins.Count;
            int nb = b.Stored.Count;
            List<string> keys = ChipTruthTables.PinKeys(info);
            List<string> names = b.Names(keys);
            Dictionary<string, FormulaNode> internals = ChipTruthTables.Internals(b, names);
            // the same slots as the simulator: pins by key (a later pin of the same key wins), then stored bits
            Dictionary<string, int> slots = new(StringComparer.Ordinal);
            for (int i = 0; i < pc; i++)
                slots[keys[i]] = i;
            for (int i = 0; i < nb; i++)
                slots[b.Stored[i].Name] = pc + i;
            Dictionary<string, string> unknown = new(StringComparer.Ordinal);
            for (int i = 0; i < b.Conditions.Count; i++)
                unknown[b.Conditions[i].Name] = "analog condition " + b.Conditions[i].Name + " has no level: " + b.Conditions[i].Meaning;
            if (b.Memory != null)
            {
                for (int i = 1; i <= b.Memory.Width; i++)
                    unknown[b.Memory.Name + i.ToString(CultureInfo.InvariantCulture)] = "the contents of memory " + b.Memory.Name + " are not known";
            }
            Expr ex = new(slots, internals, unknown, pc, names);

            // outputs: the behaviour entries, then output pins with none (x)
            List<BehaviourOutput> outs = new();
            List<int> outPin = new();
            for (int i = 0; i < b.Outputs.Count; i++)
            {
                outs.Add(b.Outputs[i]);
                outPin.Add(slots[b.Outputs[i].Pin]);
            }
            List<int> noEntry = new();
            for (int i = 0; i < pc; i++)
            {
                if (info.Pins[i].Role == "output" && !outPin.Contains(i))
                    noEntry.Add(i);
            }

            StringBuilder body = new();
            body.Append("  reg [0:").Append(pc - 1).Append("] s; // pin levels when worked out\n");
            body.Append("  reg [0:").Append(pc - 1).Append("] o; // pin levels the time before\n");
            body.Append("  reg started;\n  reg kick;\n");
            if (nb > 0)
            {
                body.Append("  reg [0:").Append(nb - 1).Append("] b;  // stored bits:");
                for (int i = 0; i < nb; i++)
                    body.Append(' ').Append(i).Append(' ').Append(Comment(b.Stored[i].Name));
                body.Append("\n  reg [0:").Append(nb - 1).Append("] pk; // each bit's clock the time before\n");
                body.Append("  reg [0:").Append(nb - 1).Append("] ck, fi, nx;\n");
                body.Append("  integer gb [0:").Append(nb - 1).Append("];\n");
            }
            for (int k = 0; k < outs.Count; k++)
            {
                string kk = k.ToString(CultureInfo.InvariantCulture);
                body.Append("  reg v").Append(kk).Append(", t").Append(kk).Append("; integer g").Append(kk).Append("; reg [32:0] e").Append(kk)
                    .Append("; // ").Append(Comment(outs[k].Pin)).Append(": value driven, newest target, generation, change on its way\n");
            }
            for (int i = 0; i < nb; i++)
            {
                if (b.Stored[i].Kind == "one-shot")
                    body.Append("  reg [31:0] eb").Append(i).Append("; // end of the pulse of ").Append(Comment(b.Stored[i].Name)).Append('\n');
            }
            body.Append(Helpers);

            // the output pins
            for (int k = 0; k < outs.Count; k++)
            {
                string num = info.Pins[outPin[k]].Number.ToString(CultureInfo.InvariantCulture);
                string v = "v" + k.ToString(CultureInfo.InvariantCulture);
                string t = outs[k].Type;
                body.Append("  assign p").Append(num).Append(" = ");
                if (t == "open-collector-pull-up")
                    body.Append(v).Append(" ? 1'bz : 1'b0; // open collector, lets go for a 1\n  assign (weak1, highz0) p").Append(num).Append(" = 1'b1; // its pull-up resistor inside the chip\n");
                else if (t == "open-collector" || t == "open-collector-high-voltage")
                    body.Append("(").Append(v).Append(" === 1'b1) ? 1'bz : ").Append(v).Append("; // open collector: lets go for a 1\n");
                else if (t == "open-emitter")
                    body.Append("(").Append(v).Append(" === 1'b0) ? 1'bz : ").Append(v).Append("; // open emitter: lets go for a 0\n");
                else if (t == "totem-pole" || t == "three-state")
                    body.Append(v).Append(";\n");
                else
                    throw new InvalidDataException("Chip " + info.Id + ": output type " + t + " is not known.");
            }
            for (int k = 0; k < noEntry.Count; k++)
            {
                body.Append("  assign p").Append(info.Pins[noEntry[k]].Number.ToString(CultureInfo.InvariantCulture))
                    .Append(" = 1'bx; // X: output ").Append(Comment(keys[noEntry[k]])).Append(" has no behaviour entry\n");
                ex.Why.Add("output " + keys[noEntry[k]] + " has no behaviour entry");
            }
            for (int k = 0; k < outs.Count; k++)
            {
                string kk = k.ToString(CultureInfo.InvariantCulture);
                body.Append("  always @(e").Append(kk).Append(") if (e").Append(kk).Append("[32:1] == g").Append(kk).Append("[31:0] && v").Append(kk)
                    .Append(" !== e").Append(kk).Append("[0]) v").Append(kk).Append(" = e").Append(kk).Append("[0];\n");
            }
            for (int i = 0; i < nb; i++)
            {
                if (b.Stored[i].Kind == "one-shot")
                    body.Append("  always @(eb").Append(i).Append(") if (eb").Append(i).Append(" == gb[").Append(i).Append("]) begin b[").Append(i)
                        .Append("] = 1'b0; kick = ~kick; end\n");
            }

            // the work of one moment
            body.Append("  task work;\n    reg vv, nv, st, cl, w, av, on, val, nd, done, changed, fin;\n    integer best, dly, pass;\n    time base;\n    begin\n");
            body.Append("      base = $time;\n");
            for (int i = 0; i < pc; i++)
                body.Append("      s[").Append(i).Append("] = rs_rd(").Append(info.Pins[i].Role == "output" ? "l" : "p").Append(info.Pins[i].Number.ToString(CultureInfo.InvariantCulture)).Append(");\n");
            if (nb > 0)
            {
                bool readsStored = sample.ClockReadsStored;
                body.Append("      fin = 1'b0;\n");
                body.Append("      for (pass = 0; pass < 64 && !fin; pass = pass + 1) begin\n");
                for (int i = 0; i < nb; i++)
                    BitCode(body, b.Stored[i], i, ex, slots, info.Id);
                body.Append("        changed = 1'b0;\n");
                for (int i = 0; i < nb; i++)
                {
                    body.Append("        pk[").Append(i).Append("] = ck[").Append(i).Append("];\n");
                    body.Append("        if (b[").Append(i).Append("] !== nx[").Append(i).Append("]) begin b[").Append(i).Append("] = nx[").Append(i).Append("]; changed = 1'b1; end\n");
                }
                body.Append("        if (!changed").Append(readsStored ? "" : " || 1'b1").Append(") fin = 1'b1;\n");
                body.Append("      end\n");
                body.Append("      if (!fin) begin $display(\"").Append(Comment(info.Id)).Append(": its stored bits do not settle\"); $finish; end\n");
            }
            for (int k = 0; k < outs.Count; k++)
                OutputCode(body, outs[k], k, outPin[k], ex, slots, sample, info.Id);
            body.Append("      o = s;\n      started = 1'b1;\n    end\n  endtask\n");

            // power on, then once per moment that a line it reads changes
            List<string> sens = new();
            for (int i = 0; i < pc; i++)
            {
                string role = info.Pins[i].Role;
                if (role == "power" || role == "ground" || role == "nc")
                    continue;
                sens.Add((role == "output" ? "l" : "p") + info.Pins[i].Number.ToString(CultureInfo.InvariantCulture));
            }
            sens.Add("kick");
            body.Append("  initial begin : run\n    integer i;\n    s = {").Append(pc).Append("{1'bx}}; o = {").Append(pc).Append("{1'bx}}; started = 1'b0; kick = 1'b0;\n");
            if (nb > 0)
                body.Append("    b = {").Append(nb).Append("{1'bx}}; pk = {").Append(nb).Append("{1'bx}};\n    for (i = 0; i < ").Append(nb).Append("; i = i + 1) gb[i] = 0;\n");
            for (int k = 0; k < outs.Count; k++)
                body.Append("    v").Append(k).Append(" = 1'bx; t").Append(k).Append(" = 1'bx; g").Append(k).Append(" = 0;\n");
            body.Append("    #0.001 work;\n    forever begin\n      @(").Append(string.Join(" or ", sens)).Append(");\n      #0.001 work;\n    end\n  end\n");

            sb.Append("// ").Append(Comment(info.Id + " " + info.Title)).Append('\n');
            if (b.Source.Length > 0)
                sb.Append("// behaviour from ").Append(Comment(b.Source)).Append('\n');
            for (int i = 0; i < ex.Why.Count; i++)
                sb.Append("// X: ").Append(Comment(ex.Why[i])).Append('\n');
            if (ex.Why.Count > 0)
                r.Stubs.Add(info.Id + ": modelled, but " + string.Join("; ", ex.Why) + " (x)");
            Ports(sb, name, info);
            if (nb > 0)
            {
                bool any = false;
                for (int i = 0; i < nb; i++)
                {
                    if (b.Stored[i].Kind != "one-shot")
                        continue;
                    sb.Append(any ? ", " : "  // pulse width of each one-shot in ps (-1: not known, the pulse is x)\n  parameter signed [63:0] ").Append("PW").Append(i).Append(" = -64'sd1");
                    any = true;
                }
                if (any)
                    sb.Append(";\n");
            }
            sb.Append(body).Append("endmodule\n\n");
        }

        // one stored bit's step of a pass: its clock, whether it fires, its next value
        private static void BitCode(StringBuilder body, StoredBit s, int i, Expr ex, Dictionary<string, int> slots, string chip)
        {
            string ii = i.ToString(CultureInfo.InvariantCulture);
            body.Append("        // ").Append(Comment(s.Name + " (" + s.Kind + ")")).Append('\n');
            string clock = "1'bx";
            int edge = -1;
            if (s.Clock != null)
            {
                edge = s.Clock.Edge switch
                {
                    "rising" => 0,
                    "falling" => 1,
                    "level-high" => 2,
                    "level-low" => 3,
                    _ => throw new InvalidDataException("Chip " + chip + ": clock edge " + s.Clock.Edge + " is not known."),
                };
                clock = s.Clock.When.Length > 0 ? ex.Of(s.Clock.When, chip) : ex.Slot(slots[s.Clock.Pin]);
            }
            body.Append("        ck[").Append(ii).Append("] = ").Append(clock).Append(";\n");
            string fires = edge switch
            {
                0 => "rs_edge(pk[" + ii + "], ck[" + ii + "], 1'b0, 1'b1)",
                1 => "rs_edge(pk[" + ii + "], ck[" + ii + "], 1'b1, 1'b0)",
                2 => "ck[" + ii + "]",
                3 => "~ck[" + ii + "]",
                _ => "1'b0",
            };
            body.Append("        fi[").Append(ii).Append("] = ").Append(fires).Append(";\n");
            string clear = s.Clear == null ? "1'b0" : Acting(ex.Slot(slots[s.Clear.Pin]), s.Clear.Active == "low");
            body.Append("        cl = ").Append(clear).Append(";\n");
            if (s.Kind == "one-shot")
            {
                string schedule = "begin gb[" + ii + "] = gb[" + ii + "] + 1; if (PW" + ii + " < 0) nx[" + ii + "] = 1'bx; else begin eb" + ii
                    + " <= #((base + PW" + ii + ") - $realtime) gb[" + ii + "]; nx[" + ii + "] = 1'b1; end end";
                string hold = s.Retriggerable ? "1'b0" : "(b[" + ii + "] === 1'b1)";
                body.Append("        if (cl === 1'b1) begin gb[").Append(ii).Append("] = gb[").Append(ii).Append("] + 1; nx[").Append(ii).Append("] = 1'b0; end\n");
                body.Append("        else if (cl === 1'bx) begin gb[").Append(ii).Append("] = gb[").Append(ii).Append("] + 1; nx[").Append(ii).Append("] = (b[").Append(ii).Append("] === 1'b0) ? 1'b0 : 1'bx; end\n");
                body.Append("        else if (fi[").Append(ii).Append("] === 1'b1) begin if (").Append(hold).Append(") nx[").Append(ii).Append("] = 1'b1; else ").Append(schedule).Append(" end\n");
                body.Append("        else if (fi[").Append(ii).Append("] === 1'bx) begin if (").Append(hold).Append(") nx[").Append(ii).Append("] = 1'b1; else begin gb[").Append(ii).Append("] = gb[").Append(ii).Append("] + 1; nx[").Append(ii).Append("] = 1'bx; end end\n");
                body.Append("        else nx[").Append(ii).Append("] = b[").Append(ii).Append("];\n");
                return;
            }
            body.Append("        vv = b[").Append(ii).Append("];\n");
            if (s.Next.Length > 0)
            {
                string next = ex.Of(s.Next, chip, true);
                body.Append("        if (fi[").Append(ii).Append("] === 1'b1) vv = ").Append(next).Append(";\n");
                body.Append("        else if (fi[").Append(ii).Append("] === 1'bx) begin nv = ").Append(next).Append("; vv = (nv === b[").Append(ii).Append("]) ? b[").Append(ii).Append("] : 1'bx; end\n");
            }
            string set = s.Set == null ? "1'b0" : Acting(ex.Slot(slots[s.Set.Pin]), s.Set.Active == "low");
            body.Append("        st = ").Append(set).Append(";\n");
            string both = s.WhenSetAndClear.StartsWith("set wins", StringComparison.Ordinal) ? "1'b1"
                : s.WhenSetAndClear.StartsWith("clear wins", StringComparison.Ordinal) ? "1'b0" : "1'bx";
            body.Append("        if (st === 1'b1 && cl === 1'b1) nx[").Append(ii).Append("] = ").Append(both).Append(";\n");
            body.Append("        else begin\n");
            body.Append("          if (st === 1'b1) vv = (cl === 1'bx) ? 1'bx : 1'b1;\n");
            body.Append("          else if (cl === 1'b1) vv = (st === 1'bx) ? 1'bx : 1'b0;\n");
            body.Append("          else if (st === 1'bx && cl === 1'bx) vv = 1'bx;\n");
            body.Append("          else if (st === 1'bx) vv = (vv === 1'b1) ? vv : 1'bx;\n");
            body.Append("          else if (cl === 1'bx) vv = (vv === 1'b0) ? vv : 1'bx;\n");
            body.Append("          done = 1'b0;\n");
            for (int k = 0; k < s.Async.Count; k++)
            {
                body.Append("          if (!done) begin w = ").Append(ex.Of(s.Async[k].When, chip)).Append("; av = ").Append(ex.Of(s.Async[k].Value, chip)).Append(";\n");
                body.Append("            if (w === 1'b1) begin vv = av; done = 1'b1; end else if (w === 1'bx) begin vv = (av === vv) ? vv : 1'bx; done = 1'b1; end end\n");
            }
            body.Append("          nx[").Append(ii).Append("] = vv;\n        end\n");
        }

        private static void OutputCode(StringBuilder body, BehaviourOutput bo, int k, int pin, Expr ex, Dictionary<string, int> slots, SimChip sample, string chip)
        {
            string kk = k.ToString(CultureInfo.InvariantCulture);
            body.Append("      // output ").Append(Comment(bo.Formula)).Append('\n');
            body.Append("      val = ").Append(ex.Of(bo.Formula, chip, true)).Append(";\n");
            if (bo.OutputEnable != null)
            {
                OutputEnable oe = bo.OutputEnable;
                body.Append("      on = 1'b1");
                for (int i = 0; i < oe.Pins.Count; i++)
                    body.Append(" & ").Append(Acting(ex.Slot(slots[oe.Pins[i].Pin]), oe.Pins[i].Active == "low"));
                if (oe.When.Length > 0)
                    body.Append(" & ").Append(ex.Of(oe.When, chip));
                body.Append(";\n");
                string dis = oe.Disabled == "0" ? "1'b0" : oe.Disabled == "1" ? "1'b1" : "1'bz";
                body.Append("      if (on === 1'b0) nd = ").Append(dis).Append("; else if (on === 1'bx) nd = (").Append(dis).Append(" === val) ? val : 1'bx; else nd = val;\n");
            }
            else
            {
                body.Append("      nd = val;\n");
            }
            body.Append("      if (nd !== t").Append(kk).Append(") begin\n        g").Append(kk).Append(" = g").Append(kk).Append(" + 1; t").Append(kk).Append(" = nd;\n");
            body.Append("        if (nd !== v").Append(kk).Append(") begin\n          best = -1;\n");
            // the simulator's delay rule (LogicSim.Delay): every entry that names this output
            for (int a = 0; a < sample.Arcs.Count; a++)
            {
                TimingArc arc = sample.Arcs[a];
                int e = (int)arc.Edge;
                if (e > (int)OutputEdge.DrivenToFloat)
                    continue;
                double ns = arc.Delay.Typ ?? arc.Delay.Max ?? -1;
                long ps = ns > 0 ? Math.Max(1, (long)Math.Round(ns * 1000)) : ns == 0 ? 0 : -1;
                if (ps <= 0)
                    continue;
                List<TimingPath> paths = sample.ArcPaths[a];
                for (int p = 0; p < paths.Count; p++)
                {
                    if (paths[p].To != pin && paths[p].To != -1)
                        continue;
                    string from = "1'b1";
                    int[]? fp = paths[p].From;
                    if (fp != null)
                    {
                        StringBuilder f = new("(!started");
                        for (int q = 0; q < fp.Length; q++)
                            f.Append(" || o[").Append(fp[q]).Append("] !== s[").Append(fp[q]).Append(']');
                        from = f.Append(')').ToString();
                    }
                    body.Append("          if (rs_fits(").Append(e).Append(", v").Append(kk).Append(", nd) && ").Append(from).Append(" && ").Append(ps).Append(" > best) best = ")
                        .Append(ps).Append("; // ").Append(Comment(arc.From + " -> " + arc.To + " " + arc.Edge)).Append('\n');
                }
            }
            body.Append("          dly = (best > 0) ? best : 1000;\n");
            body.Append("          e").Append(kk).Append(" <= #((base + dly) - $realtime) {g").Append(kk).Append("[31:0], nd};\n        end\n      end\n");
        }

        private static string Acting(string level, bool low) => low ? "(~" + level + ")" : level;

        private static void Warnings(LogicSim sim, VerilogResult r)
        {
            SimChip[] chips = sim.ExportChips;
            byte[] driverType = sim.ExportDriverType;
            string[] driverName = sim.ExportDriverName;
            SimNet[] nets = sim.ExportNets;
            for (int c = 0; c < chips.Length; c++)
            {
                SimChip chip = chips[c];
                ChipBehaviour? b = sim.ExportCatalog?.Get(chip.Type)?.Behaviour;
                if (b == null || b.Kind != "logic")
                    continue;
                for (int i = 0; i < b.Stored.Count; i++)
                {
                    StoredBit s = b.Stored[i];
                    string who = chip.Ref + " (" + chip.Type + ") " + s.Name;
                    if (s.Clock != null && s.Clock.Pin.Length > 0)
                    {
                        int pin = PinIndex(chip, s.Clock.Pin);
                        int net = pin >= 0 ? chip.PinNet[pin] : -1;
                        if (net >= 0)
                        {
                            for (int k = 0; k < nets[net].Drivers.Count; k++)
                            {
                                int d = nets[net].Drivers[k];
                                if (driverType[d] != LogicSim.External)
                                    r.Warnings.Add("clock from a gate: " + who + " is clocked by " + s.Clock.Pin + " on " + nets[net].Key + ", driven by " + driverName[d]);
                            }
                        }
                    }
                    if (s.Set != null)
                        r.Warnings.Add("at-once set: " + who + " by " + s.Set.Pin + " (active " + s.Set.Active + ")");
                    if (s.Clear != null)
                        r.Warnings.Add("at-once clear: " + who + " by " + s.Clear.Pin + " (active " + s.Clear.Active + ")");
                    for (int k = 0; k < s.Async.Count; k++)
                        r.Warnings.Add("at-once rule: " + who + " takes " + s.Async[k].Value + " while " + s.Async[k].When);
                    if (s.Kind == "one-shot" && chip.Bits[i].PulsePs < 0)
                        r.Warnings.Add("one-shot pulse not known (x): " + chip.Bits[i].PulseWhy);
                }
            }
        }

        private static int PinIndex(SimChip c, string key)
        {
            for (int i = 0; i < c.PinKeys.Length; i++)
            {
                if (c.PinKeys[i] == key)
                    return i;
            }
            return -1;
        }

        private static string Unique(string name, HashSet<string> used)
        {
            string n = name;
            for (int i = 2; !used.Add(n); i++)
                n = name + "_" + i.ToString(CultureInfo.InvariantCulture);
            return n;
        }

        // text inside a // or /* */ comment: no line breaks, no end of comment
        private static string Comment(string text) => text.Replace("\r", " ", StringComparison.Ordinal).Replace("\n", " ", StringComparison.Ordinal).Replace("*/", "* /", StringComparison.Ordinal);

        /// <summary>
        /// Writes a chip file formula as a Verilog expression over the module's slots: pins
        /// s[i], stored bits b[j], internal steps written out where they are read, and x for a
        /// name with no value (an analog condition, a memory bit), with the reason kept.
        /// </summary>
        private sealed class Expr
        {
            private readonly Dictionary<string, int> _slots;
            private readonly Dictionary<string, FormulaNode> _internals;
            private readonly Dictionary<string, string> _unknown;
            private readonly int _pins;
            private readonly List<string> _names;

            public Expr(Dictionary<string, int> slots, Dictionary<string, FormulaNode> internals, Dictionary<string, string> unknown, int pins, List<string> names)
            {
                _slots = slots;
                _internals = internals;
                _unknown = unknown;
                _pins = pins;
                _names = names;
            }

            public List<string> Why { get; } = new();

            public string Slot(int slot) => slot < _pins ? "s[" + slot.ToString(CultureInfo.InvariantCulture) + "]" : "b[" + (slot - _pins).ToString(CultureInfo.InvariantCulture) + "]";

            // an expression with no target is read against the first name, as the simulator does
            public string Of(string text, string chip, bool hasTarget = false)
            {
                string formula = hasTarget ? text : _names[0] + " = " + text;
                if (!ChipFormula.TryParse(formula, _names, out ChipFormula? f, out string? error))
                    throw new InvalidDataException("Chip " + chip + ": formula " + formula + " is not read: " + error);
                StringBuilder sb = new();
                Write(f!.Expression, sb, 0);
                return sb.ToString();
            }

            private void Write(FormulaNode node, StringBuilder sb, int nest)
            {
                if (nest > 64)
                    throw new InvalidOperationException("The internal steps read each other in a loop.");
                switch (node.Kind)
                {
                    case FormulaKind.Pin:
                        if (_internals.TryGetValue(node.Pin, out FormulaNode? step))
                        {
                            sb.Append('(');
                            Write(step, sb, nest + 1);
                            sb.Append(')');
                            return;
                        }
                        if (_slots.TryGetValue(node.Pin, out int slot))
                        {
                            sb.Append(Slot(slot));
                            return;
                        }
                        string why = _unknown.TryGetValue(node.Pin, out string? w) ? w : node.Pin + " has no value";
                        if (!Why.Contains(why))
                            Why.Add(why);
                        sb.Append("1'bx");
                        return;
                    case FormulaKind.Constant:
                        sb.Append(node.Value ? "1'b1" : "1'b0");
                        return;
                    case FormulaKind.Not:
                        sb.Append("(~");
                        Write(node.Children[0], sb, nest);
                        sb.Append(')');
                        return;
                    case FormulaKind.And:
                    case FormulaKind.Or:
                    case FormulaKind.Xor:
                        string op = node.Kind == FormulaKind.And ? " & " : node.Kind == FormulaKind.Or ? " | " : " ^ ";
                        sb.Append('(');
                        for (int i = 0; i < node.Children.Count; i++)
                        {
                            if (i > 0)
                                sb.Append(op);
                            Write(node.Children[i], sb, nest);
                        }
                        sb.Append(')');
                        return;
                    default:
                        // a new kind must be taught here, never written as some other kind
                        throw new InvalidOperationException("Formula step kind " + node.Kind + " cannot be written as Verilog.");
                }
            }
        }
    }
}
