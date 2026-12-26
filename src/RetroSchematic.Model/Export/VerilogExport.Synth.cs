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
    // The synthesisable form (VerilogForm.Synthesis, docs/BUGS.md B30), written from the same
    // behaviour data and the same built simulation as the simulation form:
    //  - two values only, no delays, no x, no z, no ===;
    //  - every driver is a pair: its value dN and dN_e, 1 while it drives the line;
    //  - a line is a multiplexer of its enabled drivers, an open-collector line an AND of its
    //    drivers with the pull-up giving the 1;
    //  - a level the sheet does not give (a line nothing drives and nothing pulls, a supply that
    //    is not a logic level, an output of a part with no synthesisable model, an open pin) is
    //    an extra input of the top module, named with the reason, never a guessed value;
    //  - a clocked stored bit is an always @(posedge ...) register; its at-once set, clear and
    //    rules act at once and as long as they act, as in the simulator (see SynthBit).
    public static partial class VerilogExport
    {
        internal static VerilogResult WriteSynthesis(LogicSim sim, string sheetId)
        {
            VerilogResult r = new() { Form = VerilogForm.Synthesis };
            ChipCatalog? catalog = sim.ExportCatalog;
            SimNet[] nets = sim.ExportNets;
            SimChip[] chips = sim.ExportChips;
            int[] driverNet = sim.ExportDriverNet;
            byte[] driverType = sim.ExportDriverType;
            string[] driverName = sim.ExportDriverName;
            StringBuilder sb = new();
            sb.Append("// Verilog of sheet ").Append(sheetId).Append(", written by RetroSchematic from the chip files' behaviour data.\n");
            sb.Append("// Synthesisable form: two values, no delays. Each driver is a value and an enable (1 while it\n");
            sb.Append("// drives); each line a multiplexer of its enabled drivers. A level the sheet does not give is an\n");
            sb.Append("// input of the top module; parts with no synthesisable model are empty modules (NO MODEL).\n\n");

            // one module per chip type; null in synth means the type is an empty module
            Dictionary<string, string> moduleOf = new(StringComparer.Ordinal);
            Dictionary<string, bool> modelled = new(StringComparer.Ordinal);
            HashSet<string> used = new(StringComparer.Ordinal);
            for (int c = 0; c < chips.Length; c++)
            {
                SimChip chip = chips[c];
                if (moduleOf.ContainsKey(chip.Type))
                    continue;
                ChipInfo info = catalog!.Get(chip.Type)!;
                string name = Unique("rs_" + Name(chip.Type), used);
                moduleOf[chip.Type] = name;
                ChipBehaviour? b = info.Behaviour;
                string why;
                if (b == null)
                    why = "its chip file has no behaviour";
                else if (b.Kind != "logic")
                    why = "its chip file says: " + (b.Reason.Length > 0 ? b.Reason : "no logic behaviour");
                else
                    why = SynthChipModule(sb, name, info, b);
                modelled[chip.Type] = why.Length == 0;
                if (why.Length > 0)
                {
                    r.Stubs.Add(chip.Type + ": no synthesisable model, " + why + "; an empty module, its outputs are inputs of the top module");
                    SynthStubModule(sb, name, info, why);
                }
            }

            string top = Unique("sheet_" + Name(sheetId), used);
            r.TopModule = top;
            HashSet<string> wires = new(StringComparer.Ordinal);
            r.NetWires = new string[nets.Length];
            for (int i = 0; i < nets.Length; i++)
                r.NetWires[i] = Unique("n_" + Name(nets[i].Key), wires);
            r.DriverWires = new string[driverNet.Length];
            for (int d = 0; d < driverNet.Length; d++)
            {
                r.DriverWires[d] = "d" + d.ToString(CultureInfo.InvariantCulture);
                wires.Add(r.DriverWires[d]);
                wires.Add(r.DriverWires[d] + "_e");
            }
            List<string> ext = new();
            // a dictionary has no index: copy its keys out, as the coding rules allow
            foreach (KeyValuePair<string, int> kv in sim.ExportExternalByPin)
                ext.Add(kv.Key);
            ext.Sort(StringComparer.Ordinal);
            List<string> portNames = new();
            for (int i = 0; i < ext.Count; i++)
            {
                string port = Unique(Name(ext[i]), wires);
                wires.Add(port + "_drive");
                wires.Add(port + "_drive_en");
                portNames.Add(port);
                r.ExternalPorts[ext[i]] = port + "_drive";
            }
            r.ClashPort = Unique("rs_clash", wires);

            // the body first: it finds the extra inputs, which go into the port list
            StringBuilder body = new();
            bool[] fromChip = new bool[driverNet.Length];
            for (int i = 0; i < ext.Count; i++)
            {
                int d = sim.ExportExternalByPin[ext[i]];
                fromChip[d] = true;
                body.Append("  assign ").Append(r.DriverWires[d]).Append(" = ").Append(portNames[i]).Append("_drive;\n");
                body.Append("  assign ").Append(r.DriverWires[d]).Append("_e = ").Append(portNames[i]).Append("_drive_en;\n");
                body.Append("  assign ").Append(portNames[i]).Append(" = ").Append(r.NetWires[driverNet[d]]).Append(";\n");
            }
            body.Append('\n');
            HashSet<string> instances = new(StringComparer.Ordinal);
            StringBuilder inst = new();
            for (int c = 0; c < chips.Length; c++)
            {
                SimChip chip = chips[c];
                SynthInstance(inst, chip, catalog!.Get(chip.Type)!, moduleOf[chip.Type], modelled[chip.Type],
                    Unique("u_" + Name(chip.Ref), instances), r, wires, fromChip);
            }
            // every driver no synthesisable chip and no connector gives: its value and enable are inputs
            for (int d = 0; d < driverNet.Length; d++)
            {
                if (fromChip[d])
                    continue;
                string p = AddInput(r, wires, "nm_" + Name(driverName[d]), "output " + driverName[d] + " has no synthesisable model (its value)");
                string pe = AddInput(r, wires, p + "_en", "output " + driverName[d] + " has no synthesisable model (1 while it drives)");
                body.Append("  assign ").Append(r.DriverWires[d]).Append(" = ").Append(p).Append(";\n");
                body.Append("  assign ").Append(r.DriverWires[d]).Append("_e = ").Append(pe).Append(";\n");
            }
            List<string> clash = new();
            for (int i = 0; i < nets.Length; i++)
                SynthNetCode(body, nets[i], r, wires, r.NetWires[i], r.DriverWires, driverType, clash);
            body.Append("  // 1 while two enabled drivers of one line drive 0 and 1 (the simulator gives x there)\n");
            body.Append("  assign ").Append(r.ClashPort).Append(" = ").Append(clash.Count == 0 ? "1'b0" : string.Join(" | ", clash)).Append(";\n\n");
            body.Append(inst);

            sb.Append("// Sheet ").Append(sheetId).Append(": every connector pin has a value and an enable (what the outside\n");
            sb.Append("// drives, enable 0 when it lets go) and an output (the line's value).\n");
            sb.Append("module ").Append(top).Append(" (");
            for (int i = 0; i < ext.Count; i++)
            {
                sb.Append(i == 0 ? "\n" : ",\n").Append("  input wire ").Append(portNames[i]).Append("_drive, input wire ").Append(portNames[i])
                    .Append("_drive_en, output wire ").Append(portNames[i]).Append(" /* ").Append(Comment(ext[i])).Append(" */");
            }
            for (int i = 0; i < r.InputPorts.Count; i++)
                sb.Append(ext.Count + i == 0 ? "\n" : ",\n").Append("  input wire ").Append(r.InputPorts[i]).Append(" /* ").Append(Comment(r.Inputs[i])).Append(" */");
            sb.Append(ext.Count + r.InputPorts.Count == 0 ? "\n" : ",\n").Append("  output wire ").Append(r.ClashPort).Append("\n);\n");
            for (int i = 0; i < nets.Length; i++)
                sb.Append("  wire ").Append(r.NetWires[i]).Append("; // ").Append(Comment(string.Join(", ", nets[i].Keys))).Append('\n');
            for (int d = 0; d < driverNet.Length; d++)
                sb.Append("  wire ").Append(r.DriverWires[d]).Append(", ").Append(r.DriverWires[d]).Append("_e; // ").Append(Comment(driverName[d])).Append('\n');
            sb.Append('\n').Append(body).Append("endmodule\n");

            Warnings(sim, r);
            r.Warnings.Add("two drivers at once: a line is a multiplexer of its enabled drivers, the first enabled one wins; " + r.ClashPort + " is 1 while two drive 0 and 1");
            for (int i = 0; i < sim.Notes.Count; i++)
            {
                if (sim.Notes[i].StartsWith("part ", StringComparison.Ordinal) && sim.Notes[i].Contains("has no chip file", StringComparison.Ordinal))
                    r.Stubs.Add(sim.Notes[i].TrimEnd('.') + "; no module, its lines are inputs of the top module");
            }
            AddSetAndClearNotes(sim, r);
            r.Text = sb.ToString();
            return r;
        }

        // where the chip file says neither set nor clear wins, set wins on the stored bit (owner
        // decision 2026-11-29, as in the Logisim export, BUGS.md B31); each one is named
        private static void AddSetAndClearNotes(LogicSim sim, VerilogResult r)
        {
            SimChip[] chips = sim.ExportChips;
            for (int c = 0; c < chips.Length; c++)
            {
                ChipBehaviour? b = sim.ExportCatalog?.Get(chips[c].Type)?.Behaviour;
                if (b == null || b.Kind != "logic")
                    continue;
                for (int i = 0; i < b.Stored.Count; i++)
                {
                    StoredBit s = b.Stored[i];
                    if (s.Set != null && s.Clear != null && BothRule(s) == 0)
                        r.Warnings.Add("set and clear together: " + chips[c].Ref + " (" + chips[c].Type + ") " + s.Name + ": set wins on the stored bit (the simulator gives x; chip file: " + s.WhenSetAndClear + ")");
                }
            }
        }

        // 1 set wins, 2 clear wins, 0 neither (the same reading as the simulation form)
        private static int BothRule(StoredBit s)
            => s.WhenSetAndClear.StartsWith("set wins", StringComparison.Ordinal) ? 1
                : s.WhenSetAndClear.StartsWith("clear wins", StringComparison.Ordinal) ? 2 : 0;

        private static string AddInput(VerilogResult r, HashSet<string> wires, string name, string why)
        {
            string p = Unique(name, wires);
            r.InputPorts.Add(p);
            r.Inputs.Add(p + ": " + why);
            return p;
        }

        private static bool CanLetGo(byte type) => type != LogicSim.TotemPole;

        private static void SynthNetCode(StringBuilder sb, SimNet net, VerilogResult r, HashSet<string> wires, string wire, string[] driverWires, byte[] driverType, List<string> clash)
        {
            if (net.Supply == 0 || net.Supply == 1)
            {
                sb.Append("  assign ").Append(wire).Append(" = ").Append(net.Supply == 1 ? "1'b1" : "1'b0").Append("; // supply ").Append(Comment(net.SupplyText)).Append('\n');
                return;
            }
            if (net.Supply == 2)
            {
                string p = AddInput(r, wires, "in_" + wire, "line " + net.Key + " is on supply " + net.SupplyText + ", not a logic level");
                sb.Append("  assign ").Append(wire).Append(" = ").Append(p).Append("; // supply ").Append(Comment(net.SupplyText)).Append(", not a logic level\n");
                return;
            }
            if (net.StrictUnknown.Count > 0)
            {
                string why = string.Join("; ", net.StrictUnknown);
                string p = AddInput(r, wires, "in_" + wire, "line " + net.Key + " is not known: " + why);
                sb.Append("  assign ").Append(wire).Append(" = ").Append(p).Append("; // not known: ").Append(Comment(why)).Append('\n');
                r.XLines.Add(net.Key + ": " + why);
                return;
            }
            int pull = net.WeakUp.Count > 0 && net.WeakDown.Count > 0 ? 3 : net.WeakUp.Count > 0 ? 1 : net.WeakDown.Count > 0 ? 2 : net.WeakUnknown.Count > 0 ? 3 : 0;
            string pullText = pull == 1 ? string.Join(", ", net.WeakUp) : pull == 2 ? string.Join(", ", net.WeakDown)
                : pull == 3 ? (string.Join(", ", net.WeakUp) + " " + string.Join(", ", net.WeakDown) + " " + string.Join(", ", net.WeakUnknown)).Trim() : "";
            bool letGo = net.Drivers.Count == 0;
            bool allOc = net.Drivers.Count > 0;
            for (int k = 0; k < net.Drivers.Count; k++)
            {
                letGo |= CanLetGo(driverType[net.Drivers[k]]);
                allOc &= driverType[net.Drivers[k]] == LogicSim.OpenCollector;
            }
            // the level while no driver drives: the pull, else an input of the top module
            string rest = "";
            if (letGo)
            {
                if (pull == 1)
                    rest = "1'b1";
                else if (pull == 2)
                    rest = "1'b0";
                else
                    rest = AddInput(r, wires, "fl_" + wire, "line " + net.Key + " while no driver drives it: "
                        + (pull == 3 ? "its pull is not a logic level (" + pullText + ")" : "no pull resistor"));
            }
            if (net.Drivers.Count == 0)
            {
                sb.Append("  assign ").Append(wire).Append(" = ").Append(rest).Append("; // no driver").Append(pullText.Length > 0 ? ": " + Comment(pullText) : "").Append('\n');
                return;
            }
            if (net.Drivers.Count > 1)
            {
                StringBuilder lo = new();
                StringBuilder hi = new();
                for (int k = 0; k < net.Drivers.Count; k++)
                {
                    string d = driverWires[net.Drivers[k]];
                    lo.Append(k > 0 ? " | " : "").Append('(').Append(d).Append("_e & ~").Append(d).Append(')');
                    hi.Append(k > 0 ? " | " : "").Append('(').Append(d).Append("_e & ").Append(d).Append(')');
                }
                clash.Add("((" + lo + ") & (" + hi + "))");
            }
            sb.Append("  assign ").Append(wire).Append(" = ");
            if (allOc)
            {
                // wired AND: any enabled open-collector output pulls the line to 0
                for (int k = 0; k < net.Drivers.Count; k++)
                    sb.Append(k > 0 ? " & " : "").Append("(~").Append(driverWires[net.Drivers[k]]).Append("_e)");
                if (rest != "1'b1")
                    sb.Append(" & ").Append(rest);
                sb.Append("; // wired AND of open-collector outputs").Append(pullText.Length > 0 ? "; " + Comment(pullText) : "").Append('\n');
                return;
            }
            // a multiplexer of the enabled drivers; the last totem-pole output is the default
            int last = net.Drivers.Count;
            if (!letGo)
                last--;
            for (int k = 0; k < last; k++)
            {
                string d = driverWires[net.Drivers[k]];
                sb.Append(d).Append("_e ? ").Append(d).Append(" : ");
            }
            sb.Append(letGo ? rest : driverWires[net.Drivers[last]]).Append(';');
            if (pullText.Length > 0)
                sb.Append(" // ").Append(Comment(pullText));
            sb.Append('\n');
        }

        private static void SynthInstance(StringBuilder sb, SimChip c, ChipInfo info, string module, bool modelled, string name, VerilogResult r, HashSet<string> wires, bool[] fromChip)
        {
            sb.Append("  ").Append(module).Append(' ').Append(name).Append(" ( // ").Append(Comment(c.Ref + " " + c.Type)).Append(modelled ? "" : ", NO MODEL").Append('\n');
            r.Instances[c.Ref] = name;
            List<string> ports = new();
            for (int i = 0; i < c.PinKeys.Length; i++)
            {
                string num = info.Pins[i].Number.ToString(CultureInfo.InvariantCulture);
                string line;
                if (c.PinNet[i] >= 0)
                    line = r.NetWires[c.PinNet[i]];
                else
                    line = AddInput(r, wires, "open_" + Name(c.Ref) + "_" + num, "pin " + c.Ref + "." + num + " is on no line");
                if (c.PinRoles[i] == "output")
                {
                    int drv = -1;
                    for (int k = 0; k < c.Outs.Length; k++)
                    {
                        if (c.Outs[k].Pin == i)
                            drv = c.Outs[k].Driver;
                    }
                    if (modelled && drv >= 0)
                    {
                        fromChip[drv] = true;
                        ports.Add("    .p" + num + "(" + r.DriverWires[drv] + "), .p" + num + "_e(" + r.DriverWires[drv] + "_e), .l" + num + "(" + line + ")");
                    }
                    else if (modelled)
                    {
                        ports.Add("    .p" + num + "(), .p" + num + "_e(), .l" + num + "(" + line + ")");
                    }
                    else
                    {
                        ports.Add("    .l" + num + "(" + line + ")");
                    }
                }
                else
                {
                    ports.Add("    .p" + num + "(" + line + ")");
                }
            }
            sb.Append(string.Join(",\n", ports)).Append("\n  );\n");
        }

        private static void SynthPorts(StringBuilder sb, string name, ChipInfo info, bool stub)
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
                if (p.Role != "output")
                    ports.Add("  input wire p" + num + " /* " + Comment(p.Key) + ", " + p.Role + " */");
                else if (stub)
                    ports.Add("  input wire l" + num + " /* " + Comment(p.Key) + ", output; its line */");
                else
                    ports.Add("  output wire p" + num + ", output wire p" + num + "_e, input wire l" + num + " /* " + Comment(p.Key) + ", output: value, 1 while it drives, its line */");
            }
            sb.Append(" (\n").Append(string.Join(",\n", ports)).Append("\n);\n");
        }

        private static void SynthStubModule(StringBuilder sb, string name, ChipInfo info, string why)
        {
            sb.Append("// ").Append(Comment(info.Id + " " + info.Title)).Append('\n');
            sb.Append("// NO MODEL: ").Append(Comment(why)).Append(".\n");
            sb.Append("// An empty module: the pins are right, and what its outputs drive comes in as inputs of the top module.\n");
            SynthPorts(sb, name, info, true);
            sb.Append("endmodule\n\n");
        }

        // writes the module of one chip type, or returns why it has no synthesisable model
        private static string SynthChipModule(StringBuilder sb, string name, ChipInfo info, ChipBehaviour b)
        {
            int pc = info.Pins.Count;
            int nb = b.Stored.Count;
            for (int i = 0; i < nb; i++)
            {
                if (b.Stored[i].Kind == "one-shot")
                    return "stored bit " + b.Stored[i].Name + " is a one-shot: its pulse is a time, which an FPGA has no part for";
            }
            List<string> keys = ChipTruthTables.PinKeys(info);
            List<string> names = b.Names(keys);
            Dictionary<string, FormulaNode> internals = ChipTruthTables.Internals(b, names);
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

            List<int> outPin = new();
            for (int i = 0; i < b.Outputs.Count; i++)
                outPin.Add(slots[b.Outputs[i].Pin]);
            for (int i = 0; i < pc; i++)
            {
                if (info.Pins[i].Role == "output" && !outPin.Contains(i))
                    return "output " + keys[i] + " has no behaviour entry";
            }

            StringBuilder body = new();
            body.Append("  wire [0:").Append(pc - 1).Append("] s; // pin levels\n");
            if (nb > 0)
            {
                body.Append("  wire [0:").Append(nb - 1).Append("] b; // stored bits:");
                for (int i = 0; i < nb; i++)
                    body.Append(' ').Append(i).Append(' ').Append(Comment(b.Stored[i].Name));
                body.Append('\n');
            }
            for (int i = 0; i < pc; i++)
                body.Append("  assign s[").Append(i).Append("] = ").Append(info.Pins[i].Role == "output" ? "l" : "p").Append(info.Pins[i].Number.ToString(CultureInfo.InvariantCulture)).Append(";\n");
            for (int i = 0; i < nb; i++)
                SynthBit(body, b.Stored[i], i, ex, slots, info.Id);
            for (int k = 0; k < b.Outputs.Count; k++)
                SynthOutput(body, b.Outputs[k], k, info.Pins[outPin[k]].Number, ex, slots, info.Id);
            if (ex.Why.Count > 0)
                return string.Join("; ", ex.Why);

            sb.Append("// ").Append(Comment(info.Id + " " + info.Title)).Append('\n');
            if (b.Source.Length > 0)
                sb.Append("// behaviour from ").Append(Comment(b.Source)).Append('\n');
            SynthPorts(sb, name, info, false);
            sb.Append(body).Append("endmodule\n\n");
            return "";
        }

        // One stored bit. A bit with no at-once input is a plain register (or a latch for a level
        // clock). A bit with at-once inputs takes their value at once and keeps following it as
        // long as one acts, as the simulator does; after they let go it keeps that value until
        // the next clock edge. So it is three parts: the register r that takes the next value at
        // each edge, a latch h that holds the forced value, and a register q, cleared at once while
        // an at-once input acts and set at the next edge after, that says which of the two is the
        // stored bit. (A plain "always @(posedge c or posedge set)" register is not used: it takes
        // the forced value only when the input starts to act, so it differs from the simulator when
        // one at-once input lets go while another still acts.)
        private static void SynthBit(StringBuilder body, StoredBit s, int i, Expr ex, Dictionary<string, int> slots, string chip)
        {
            string ii = i.ToString(CultureInfo.InvariantCulture);
            body.Append("  // ").Append(Comment(s.Name + " (" + s.Kind + ")")).Append('\n');
            int edge = -1;
            string clock = "";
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
            string next = s.Next.Length > 0 ? ex.Of(s.Next, chip, true) : "b[" + ii + "]";
            // the at-once inputs: whether any acts, and the value they force (the simulator's order:
            // set and clear together, then the rules in order, then set, then clear)
            string st = s.Set == null ? "" : Acting(ex.Slot(slots[s.Set.Pin]), s.Set.Active == "low");
            string cl = s.Clear == null ? "" : Acting(ex.Slot(slots[s.Clear.Pin]), s.Clear.Active == "low");
            List<string> acts = new();
            if (st.Length > 0)
                acts.Add(st);
            if (cl.Length > 0)
                acts.Add(cl);
            StringBuilder forced = new();
            if (st.Length > 0 && cl.Length > 0)
                forced.Append('(').Append(st).Append(" & ").Append(cl).Append(") ? ").Append(BothRule(s) == 2 ? "1'b0" : "1'b1").Append(" : ");
            for (int k = 0; k < s.Async.Count; k++)
            {
                string w = ex.Of(s.Async[k].When, chip);
                acts.Add(w);
                forced.Append(w).Append(" ? ").Append(ex.Of(s.Async[k].Value, chip)).Append(" : ");
            }
            forced.Append(st.Length > 0 ? st : "1'b0");
            if (acts.Count > 0)
            {
                body.Append("  wire a").Append(ii).Append(" = ").Append(string.Join(" | ", acts)).Append("; // an at-once input acts\n");
                body.Append("  wire f").Append(ii).Append(" = ").Append(forced).Append("; // the value it forces\n");
            }
            if (edge == 0 || edge == 1)
            {
                string ev = (edge == 0 ? "posedge c" : "negedge c") + ii;
                body.Append("  wire c").Append(ii).Append(" = ").Append(clock).Append("; // clock\n");
                body.Append("  reg r").Append(ii).Append(";\n");
                body.Append("  always @(").Append(ev).Append(") r").Append(ii).Append(" <= ").Append(next).Append(";\n");
                if (acts.Count == 0)
                {
                    body.Append("  assign b[").Append(ii).Append("] = r").Append(ii).Append(";\n");
                    return;
                }
                body.Append("  reg h").Append(ii).Append(", q").Append(ii).Append(";\n");
                body.Append("  always @* if (a").Append(ii).Append(") h").Append(ii).Append(" = f").Append(ii).Append(";\n");
                body.Append("  always @(").Append(ev).Append(" or posedge a").Append(ii).Append(") if (a").Append(ii).Append(") q").Append(ii)
                    .Append(" <= 1'b0; else q").Append(ii).Append(" <= 1'b1;\n");
                body.Append("  assign b[").Append(ii).Append("] = a").Append(ii).Append(" ? f").Append(ii).Append(" : (q").Append(ii).Append(" ? r").Append(ii).Append(" : h").Append(ii).Append(");\n");
                return;
            }
            // a latch: open while its clock level holds; with no clock only the at-once inputs move it
            string open = edge == 2 ? clock : edge == 3 ? "~" + clock : "";
            body.Append("  reg r").Append(ii).Append(";\n  always @* ");
            if (acts.Count > 0)
                body.Append("if (a").Append(ii).Append(") r").Append(ii).Append(" = f").Append(ii).Append(";").Append(open.Length > 0 ? " else " : "\n");
            if (open.Length > 0)
                body.Append("if (").Append(open).Append(") r").Append(ii).Append(" = ").Append(next).Append(";\n");
            else if (acts.Count == 0)
                ex.Why.Add("stored bit " + s.Name + " has no clock and nothing that sets or clears it");
            body.Append("  assign b[").Append(ii).Append("] = r").Append(ii).Append(";\n");
        }

        private static void SynthOutput(StringBuilder body, BehaviourOutput bo, int k, int number, Expr ex, Dictionary<string, int> slots, string chip)
        {
            string kk = k.ToString(CultureInfo.InvariantCulture);
            string num = number.ToString(CultureInfo.InvariantCulture);
            body.Append("  // output ").Append(Comment(bo.Formula)).Append('\n');
            body.Append("  wire v").Append(kk).Append(" = ").Append(ex.Of(bo.Formula, chip, true)).Append(";\n");
            // the output's level and whether it drives, before the open-collector or open-emitter stage
            string val = "v" + kk;
            string on = "1'b1";
            if (bo.OutputEnable != null)
            {
                OutputEnable oe = bo.OutputEnable;
                StringBuilder e = new("1'b1");
                for (int i = 0; i < oe.Pins.Count; i++)
                    e.Append(" & ").Append(Acting(ex.Slot(slots[oe.Pins[i].Pin]), oe.Pins[i].Active == "low"));
                if (oe.When.Length > 0)
                    e.Append(" & ").Append(ex.Of(oe.When, chip));
                body.Append("  wire o").Append(kk).Append(" = ").Append(e).Append("; // output enabled\n");
                if (oe.Disabled == "0" || oe.Disabled == "1")
                    val = "(o" + kk + " ? v" + kk + " : 1'b" + oe.Disabled + ")";
                else
                    on = "o" + kk;
            }
            string t = bo.Type;
            // open-collector-pull-up drives as an open collector; its pull-up inside the chip makes
            // the line 1 when no driver is enabled, which is what a wired AND line already is here
            if (t == "open-collector" || t == "open-collector-high-voltage" || t == "open-collector-pull-up")
            {
                body.Append("  assign p").Append(num).Append(" = 1'b0; // open collector: drives only a 0\n");
                body.Append("  assign p").Append(num).Append("_e = ").Append(on == "1'b1" ? "" : on + " & ").Append("~").Append(val).Append(";\n");
            }
            else if (t == "open-emitter")
            {
                body.Append("  assign p").Append(num).Append(" = 1'b1; // open emitter: drives only a 1\n");
                body.Append("  assign p").Append(num).Append("_e = ").Append(on == "1'b1" ? "" : on + " & ").Append(val).Append(";\n");
            }
            else if (t == "totem-pole" || t == "three-state")
            {
                body.Append("  assign p").Append(num).Append(" = ").Append(val).Append(";\n");
                body.Append("  assign p").Append(num).Append("_e = ").Append(on).Append(";\n");
            }
            else
            {
                throw new InvalidDataException("Chip " + chip + ": output type " + t + " is not known.");
            }
        }
    }
}
