//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;

namespace RetroSchematic.Model
{
    public sealed partial class LogicSim
    {
        private SimChip BuildChip(Part p, ChipInfo info, List<int> sheetPins, Dictionary<string, Confidence> pinConf, int chipIndex,
            List<int> dNet, List<byte> dType, List<int> dChip, List<string> dName)
        {
            SimChip c = new() { Ref = p.Ref, Type = p.Type };
            int pc = info.Pins.Count;
            c.PinKeys = new string[pc];
            c.PinRoles = new string[pc];
            c.PinNet = new int[pc];
            c.PinOpen = new bool[pc];
            for (int i = 0; i < pc; i++)
            {
                c.PinKeys[i] = info.Pins[i].Key;
                c.PinRoles[i] = info.Pins[i].Role;
                c.PinNet[i] = -1;
            }
            for (int k = 0; k < sheetPins.Count; k++)
            {
                string at = p.Ref + "." + sheetPins[k].ToString(CultureInfo.InvariantCulture);
                int net = _netByPin[at];
                int idx = -1;
                for (int i = 0; i < pc; i++)
                {
                    if (info.Pins[i].Number == sheetPins[k])
                        idx = i;
                }
                if (idx < 0)
                {
                    _nets[net].StrictUnknown.Add("pin " + at + " is not in the chip file of " + p.Type);
                    continue;
                }
                c.PinNet[idx] = net;
                c.PinOpen[idx] = pinConf.TryGetValue(at, out Confidence conf) && conf == Confidence.Open;
                string role = c.PinRoles[idx];
                if (role != "power" && role != "ground" && role != "nc")
                {
                    if (!_nets[net].Readers.Contains(chipIndex))
                        _nets[net].Readers.Add(chipIndex);
                }
            }
            if (_catalog != null)
            {
                string file = ChipFile(info);
                if (info.DelaysNotOwn)
                {
                    // a family part read from another family's file (74LS00 from 7400.json): the
                    // pins and logic are the same, the delays are not, so none are taken (B25)
                    c.DelaysNotOwn = "family delays not known: " + p.Type + " has no chip file of its own and "
                        + info.ReadFrom + ".json holds another family's figures";
                    if (!_looseNoted.Contains(p.Type))
                    {
                        _looseNoted.Add(p.Type);
                        _notes.Add("Unit delay 1 ns for every output of " + p.Type + ": " + c.DelaysNotOwn + ".");
                    }
                }
                else if (File.Exists(file))
                {
                    c.Arcs = ChipTimingReader.Read(file, info.Revision);
                    ReadLimits(c, info, file);
                    c.ArcPaths = new List<TimingPath>[c.Arcs.Count];
                    for (int a = 0; a < c.Arcs.Count; a++)
                    {
                        c.ArcPaths[a] = new List<TimingPath>();
                        string loose = TimingPins.Resolve(c.Arcs[a].From, c.Arcs[a].To, info.Pins, c.ArcPaths[a]);
                        if (loose.Length > 0 && !_looseNoted.Contains(p.Type))
                        {
                            _looseNoted.Add(p.Type);
                            _notes.Add("Timing entry of " + p.Type + " not used, its pins are not exact (catalog/chips/FORMAT.md, Timing): " + c.Arcs[a].From + " -> " + c.Arcs[a].To + ": " + loose + ".");
                        }
                    }
                }
            }
            ChipBehaviour? b = info.Behaviour;
            // a delay line (passive taps) is nothing but lengths of time: with no delays it has no value
            bool passive = false;
            for (int i = 0; b != null && i < b.Outputs.Count; i++)
                passive |= b.Outputs[i].Type == "passive";
            if (b == null || b.Kind != "logic" || (passive && Mode == SimMode.LogicOnly))
            {
                string why = passive
                    ? "part " + p.Ref + " (" + p.Type + "): it is a delay line, a length of time, so it needs delay mode"
                    : "part " + p.Ref + " (" + p.Type + ") has no logic behaviour in its chip file" + (b != null && b.Reason.Length > 0 ? ": " + b.Reason : "");
                if (!passive && Mode == SimMode.LogicOnly && info.Title != null && info.Title.Contains("delay line", StringComparison.OrdinalIgnoreCase))
                    why += "; it is a delay line, a length of time, so it needs delay mode";
                c.Unknowns.Add(why);
                _notes.Add(why + "; its outputs are X.");
                c.Slots = new byte[pc];
                c.PrevPins = new byte[pc];
                List<SimOut> outs = new();
                for (int i = 0; i < pc; i++)
                {
                    if (c.PinRoles[i] != "output" || c.PinNet[i] < 0)
                        continue;
                    SimOut o = new() { Pin = i, Key = c.PinKeys[i], Type = NoModel };
                    o.Driver = AddDriver(c.PinNet[i], NoModel, chipIndex, p.Ref + "." + info.Pins[i].Number.ToString(CultureInfo.InvariantCulture) + " (" + c.PinKeys[i] + ")", dNet, dType, dChip, dName);
                    outs.Add(o);
                }
                c.Outs = outs.ToArray();
                return c;
            }
            List<string> keys = ChipTruthTables.PinKeys(info);
            List<string> names = b.Names(keys);
            Dictionary<string, FormulaNode> internals = ChipTruthTables.Internals(b, names);
            Dictionary<string, int> slots = new(StringComparer.Ordinal);
            for (int i = 0; i < pc; i++)
                slots[keys[i]] = i;
            for (int i = 0; i < b.Stored.Count; i++)
                slots[b.Stored[i].Name] = pc + i;
            Dictionary<string, string> unknown = new(StringComparer.Ordinal);
            // an analog condition (a line receiver's input level) is X unless a script gave it a level with
            // SetCondition; a given one gets its own slot after the stored bits and RAM words
            List<int> condSlots = new();
            List<byte> condValues = new();
            int condFirst = pc + b.Stored.Count + (b.Memory != null && b.Memory.Write != null ? b.Memory.Width : 0);
            for (int i = 0; i < b.Conditions.Count; i++)
            {
                if (_conditions.TryGetValue(p.Ref + "." + b.Conditions[i].Name, out bool level))
                {
                    int at = condFirst + condSlots.Count;
                    slots[b.Conditions[i].Name] = at;
                    condSlots.Add(at);
                    condValues.Add(level ? (byte)1 : (byte)0);
                    _notes.Add("analog condition " + b.Conditions[i].Name + " of " + p.Ref + " is held " + (level ? "on" : "off") + " by the script.");
                    continue;
                }
                unknown[b.Conditions[i].Name] = "analog condition " + b.Conditions[i].Name + " of " + p.Ref + " (" + p.Type + ") has no level in the simulator: " + b.Conditions[i].Meaning;
            }
            // a RAM (a memory with a write rule) holds the words written to it; a ROM or PROM's contents are not
            // known until its fuse map is given (PLAN.md section 9), so its words read X
            bool ram = b.Memory != null && b.Memory.Write != null;
            if (b.Memory != null && !ram)
            {
                for (int i = 1; i <= b.Memory.Width; i++)
                    unknown[b.Memory.Name + i.ToString(CultureInfo.InvariantCulture)] = "the contents of memory " + p.Ref + " (" + p.Type + ") are not known";
            }
            if (ram)
            {
                for (int i = 1; i <= b.Memory!.Width; i++)
                    slots[b.Memory.Name + i.ToString(CultureInfo.InvariantCulture)] = pc + b.Stored.Count + i - 1;
            }
            c.Slots = new byte[pc + b.Stored.Count + (ram ? b.Memory!.Width : 0) + condSlots.Count];
            for (int i = 0; i < c.Slots.Length; i++)
                c.Slots[i] = 2;
            for (int i = 0; i < condSlots.Count; i++)
                c.Slots[condSlots[i]] = condValues[i];
            c.PrevPins = new byte[pc];
            if (ram)
                c.Memory = MakeMemory(b.Memory!, names, slots, internals, unknown, c, info.Id, pc + b.Stored.Count);
            c.Bits = new SimBit[b.Stored.Count];
            for (int i = 0; i < b.Stored.Count; i++)
            {
                StoredBit s = b.Stored[i];
                SimBit bit = new() { Name = s.Name, OneShot = s.Kind == "one-shot", Retrigger = s.Retriggerable };
                if (!bit.OneShot && s.Next.Length > 0)
                    bit.Next = Compile(s.Next, names, slots, internals, unknown, c.Unknowns, info.Id);
                if (s.Clock != null)
                {
                    bit.Edge = s.Clock.Edge switch
                    {
                        "rising" => 0,
                        "falling" => 1,
                        "level-high" => 2,
                        "level-low" => 3,
                        _ => throw new InvalidDataException("Chip " + info.Id + ": clock edge " + s.Clock.Edge + " is not known."),
                    };
                    if (s.Clock.When.Length > 0)
                    {
                        bit.ClockWhen = CompileExpression(s.Clock.When, names, slots, internals, unknown, c.Unknowns, info.Id);
                        for (int k = 0; k < bit.ClockWhen.SlotsRead.Length; k++)
                            c.ClockReadsStored |= bit.ClockWhen.SlotsRead[k] >= pc;
                    }
                    else
                    {
                        bit.ClockSlot = slots[s.Clock.Pin];
                    }
                }
                if (s.Set != null)
                {
                    bit.SetSlot = slots[s.Set.Pin];
                    bit.SetLow = s.Set.Active == "low";
                }
                if (s.Clear != null)
                {
                    bit.ClearSlot = slots[s.Clear.Pin];
                    bit.ClearLow = s.Clear.Active == "low";
                }
                bit.BothRule = s.WhenSetAndClear.StartsWith("set wins", StringComparison.Ordinal) ? 1
                    : s.WhenSetAndClear.StartsWith("clear wins", StringComparison.Ordinal) ? 2 : 0;
                bit.AsyncWhen = new SimProgram[s.Async.Count];
                bit.AsyncValue = new SimProgram[s.Async.Count];
                for (int k = 0; k < s.Async.Count; k++)
                {
                    bit.AsyncWhen[k] = CompileExpression(s.Async[k].When, names, slots, internals, unknown, c.Unknowns, info.Id);
                    bit.AsyncValue[k] = CompileExpression(s.Async[k].Value, names, slots, internals, unknown, c.Unknowns, info.Id);
                }
                c.Bits[i] = bit;
            }
            List<SimOut> list = new();
            for (int i = 0; i < b.Outputs.Count; i++)
            {
                BehaviourOutput bo = b.Outputs[i];
                int pin = slots[bo.Pin];
                if (c.PinNet[pin] < 0)
                    continue;
                SimOut o = new()
                {
                    Pin = pin,
                    Key = bo.Pin,
                    Type = bo.Type switch
                    {
                        "totem-pole" or "passive" => TotemPole,
                        // open-collector-pull-up: an open collector with a pull-up resistor inside
                        // the chip (the line's pull-up is added below, at the driver)
                        "open-collector" or "open-collector-high-voltage" or "open-collector-pull-up" => OpenCollector,
                        "open-emitter" => OpenEmitter,
                        "three-state" => ThreeState,
                        _ => throw new InvalidDataException("Chip " + info.Id + ": output type " + bo.Type + " is not known."),
                    },
                };
                // a passive output (delay line tap) carries the input level, later, and passes
                // every pulse; on the line it drives like a totem-pole output
                o.Transport = bo.Type == "passive";
                if (!ChipFormula.TryParse(bo.Formula, names, out ChipFormula? f, out string? error))
                    throw new InvalidDataException("Chip " + info.Id + ": output formula " + bo.Formula + " is not read: " + error);
                o.Formula = SimProgram.Compile(f!.Expression, slots, internals, unknown, c.Unknowns);
                if (bo.OutputEnable != null)
                {
                    OutputEnable oe = bo.OutputEnable;
                    o.EnableSlots = new int[oe.Pins.Count];
                    o.EnableLow = new bool[oe.Pins.Count];
                    for (int k = 0; k < oe.Pins.Count; k++)
                    {
                        o.EnableSlots[k] = slots[oe.Pins[k].Pin];
                        o.EnableLow[k] = oe.Pins[k].Active == "low";
                    }
                    if (oe.When.Length > 0)
                        o.EnableWhen = CompileExpression(oe.When, names, slots, internals, unknown, c.Unknowns, info.Id);
                    o.Disabled = oe.Disabled == "0" ? (byte)0 : oe.Disabled == "1" ? (byte)1 : (byte)3;
                }
                o.Driver = AddDriver(c.PinNet[pin], o.Type, chipIndex, p.Ref + "." + info.Pins[pin].Number.ToString(CultureInfo.InvariantCulture) + " (" + bo.Pin + ")", dNet, dType, dChip, dName);
                // an open collector with its own pull-up resistor inside the chip (the 7447's
                // BI/RBO pin, 2.4 kohm nominal to VCC: TI TTL Data Book 1976, page 7-26): the
                // line is high when nothing pulls it low, with no resistor on the card
                if (bo.Type == "open-collector-pull-up")
                    _nets[c.PinNet[pin]].WeakUp.Add("pull-up inside " + p.Ref + "." + info.Pins[pin].Number.ToString(CultureInfo.InvariantCulture) + " (" + bo.Pin + ")");
                list.Add(o);
            }
            // an output pin of the chip file with no behaviour entry drives X
            for (int i = 0; i < pc; i++)
            {
                if (c.PinRoles[i] != "output" || c.PinNet[i] < 0)
                    continue;
                bool found = false;
                for (int k = 0; k < list.Count; k++)
                    found |= list[k].Pin == i;
                if (!found)
                {
                    string why = "output " + c.PinKeys[i] + " of " + p.Ref + " (" + p.Type + ") has no behaviour entry";
                    c.Unknowns.Add(why);
                    SimOut o = new() { Pin = i, Key = c.PinKeys[i], Type = NoModel };
                    o.Driver = AddDriver(c.PinNet[i], NoModel, chipIndex, p.Ref + "." + info.Pins[i].Number.ToString(CultureInfo.InvariantCulture) + " (" + c.PinKeys[i] + ")", dNet, dType, dChip, dName);
                    list.Add(o);
                }
            }
            c.Outs = list.ToArray();
            for (int i = 0; i < c.Unknowns.Count; i++)
                _notes.Add(c.Unknowns[i] + ".");
            return c;
        }

        private int AddDriver(int net, byte type, int chip, string name, List<int> dNet, List<byte> dType, List<int> dChip, List<string> dName)
        {
            int d = dNet.Count;
            dNet.Add(net);
            dType.Add(type);
            dChip.Add(chip);
            dName.Add(name);
            _nets[net].Drivers.Add(d);
            return d;
        }

        // the slots and write rule of a RAM; its words start at X
        private static SimMemory MakeMemory(MemoryArray m, List<string> names, Dictionary<string, int> slots, Dictionary<string, FormulaNode> internals,
            Dictionary<string, string> unknown, SimChip c, string chip, int firstSlot)
        {
            SimMemory s = new() { Words = m.Words, Width = m.Width, FirstSlot = firstSlot };
            s.Address = Slots(m.Address, slots, chip);
            s.WriteAddress = m.WriteAddress.Count > 0 ? Slots(m.WriteAddress, slots, chip) : s.Address;
            s.DataIn = Slots(m.DataIn, slots, chip);
            if (s.DataIn.Length != m.Width)
                throw new InvalidDataException("Chip " + chip + ": memory " + m.Name + " has " + s.DataIn.Length + " data inputs for " + m.Width + " bits.");
            s.WriteWhen = CompileExpression(m.Write!.When, names, slots, internals, unknown, c.Unknowns, chip);
            s.Level = m.Write.Edge switch
            {
                "level-high" => true,
                "rising" => false,
                _ => throw new InvalidDataException("Chip " + chip + ": memory write edge " + m.Write.Edge + " is not known."),
            };
            s.Cells = new byte[m.Words * m.Width];
            for (int i = 0; i < s.Cells.Length; i++)
                s.Cells[i] = 2;
            return s;
        }

        private static int[] Slots(List<string> names, Dictionary<string, int> slots, string chip)
        {
            int[] r = new int[names.Count];
            for (int i = 0; i < names.Count; i++)
            {
                if (!slots.TryGetValue(names[i], out r[i]))
                    throw new InvalidDataException("Chip " + chip + ": memory pin or bit " + names[i] + " is not known.");
            }
            return r;
        }

        private static SimProgram Compile(string formula, List<string> names, Dictionary<string, int> slots, Dictionary<string, FormulaNode> internals,
            Dictionary<string, string> unknown, List<string> why, string chip)
        {
            if (!ChipFormula.TryParse(formula, names, out ChipFormula? f, out string? error))
                throw new InvalidDataException("Chip " + chip + ": formula " + formula + " is not read: " + error);
            return SimProgram.Compile(f!.Expression, slots, internals, unknown, why);
        }

        // an expression with no target: read it against the first name as a stand-in target
        private static SimProgram CompileExpression(string expression, List<string> names, Dictionary<string, int> slots, Dictionary<string, FormulaNode> internals,
            Dictionary<string, string> unknown, List<string> why, string chip)
            => Compile(names[0] + " = " + expression, names, slots, internals, unknown, why, chip);

        /// <summary>
        /// Works out each one-shot's width from its chip file's formula and the sheet's resistor
        /// and capacitor on the timing pins; a width that cannot be worked out stays unknown and
        /// is named.
        /// </summary>
        private void PulseWidths(Netlist flat, SimChip c)
        {
            if (c.Bits.Length == 0)
                return;
            ChipInfo? info = _catalog?.Get(c.Type);
            ChipBehaviour? b = info?.Behaviour;
            if (b == null)
                return;
            for (int i = 0; i < c.Bits.Length; i++)
            {
                SimBit bit = c.Bits[i];
                if (!bit.OneShot)
                    continue;
                PulseFormula? pf = b.Stored[i].PulseFormula;
                string who = c.Ref + " " + bit.Name;
                if (Mode == SimMode.LogicOnly)
                {
                    // a pulse is a length of time; logic-only mode has none, so no quiet value
                    bit.PulseWhy = who + ": a one-shot's pulse is a length of time, so it needs delay mode; in logic-only mode its output is X once triggered";
                    _notes.Add(bit.PulseWhy + ".");
                    continue;
                }
                if (pf == null)
                {
                    bit.PulseWhy = who + ": the chip file gives the pulse width only in words (" + b.Stored[i].PulseWidth + "), so the pulse length is X";
                    _notes.Add(bit.PulseWhy + ".");
                    continue;
                }
                int rNet = ChipPinNet(c, pf.RPin);
                int c0 = ChipPinNet(c, pf.CPins[0]);
                int c1 = ChipPinNet(c, pf.CPins[1]);
                double r = 0;
                double cap = 0;
                string rRef = "";
                string cRef = "";
                int rCount = 0;
                int cCount = 0;
                bool diode = false;
                for (int k = 0; k < flat.Parts.Count; k++)
                {
                    Part p = flat.Parts[k];
                    PassiveKind kind = PassiveParts.KindOf(p.Type);
                    int a = PinNet(p.Ref, 1);
                    int z = PinNet(p.Ref, 2);
                    if (kind == PassiveKind.Resistor && rNet >= 0 && (a == rNet || z == rNet))
                    {
                        int other = a == rNet ? z : a;
                        if (other >= 0 && _nets[other].Supply == 1)
                        {
                            rCount++;
                            rRef = p.Ref;
                            if (!SimValues.TryParseOhms(p.Value, out r))
                                r = -1;
                        }
                    }
                    else if ((kind == PassiveKind.Capacitor || kind == PassiveKind.CapacitorPolarised) && c0 >= 0 && c1 >= 0
                        && ((a == c0 && z == c1) || (a == c1 && z == c0)))
                    {
                        cCount++;
                        cRef = p.Ref;
                        if (!SimValues.TryParseFarads(p.Value, out cap))
                            cap = -1;
                    }
                    else if (kind == PassiveKind.Diode && rNet >= 0 && (a == rNet || z == rNet))
                    {
                        diode = true;
                    }
                }
                // below the formula's range K comes from the points read from the datasheet's graph,
                // between two read points only; outside them the width is not known
                bool below = cap >= 0 && pf.MinCextPf != null && cap * 1e12 <= pf.MinCextPf.Value;
                double factor = pf.K;
                bool fromGraph = below && pf.KGraph.Count >= 2 && pf.TryKFromGraph(cap * 1e12, out factor);
                string fault = rCount != 1 ? "found " + rCount + " resistors from " + pf.RPin + " to a high supply (one is needed)"
                    : cCount != 1 ? "found " + cCount + " capacitors between " + pf.CPins[0] + " and " + pf.CPins[1] + " (one is needed)"
                    : r < 0 ? "the value of resistor " + rRef + " is not known"
                    : cap < 0 ? "the value of capacitor " + cRef + " is not known (a value needs its unit, pF or µF)"
                    : below && pf.KGraph.Count >= 2 && !fromGraph ? string.Create(CultureInfo.InvariantCulture,
                        $"capacitor {cRef} {cap * 1e12:0.###} pF is outside the points read from the graph ({pf.KGraph[0].CextPf} to {pf.KGraph[pf.KGraph.Count - 1].CextPf} pF, {pf.KGraphSource}), and K is never taken outside them")
                    : below && !fromGraph ? "capacitor " + cRef + " is not above " + pf.MinCextPf!.Value.ToString(CultureInfo.InvariantCulture) + " pF, where the formula holds"
                    : pf.WithoutDiode && diode ? "a diode sits on " + pf.RPin + ", and the formula is for the circuit without one"
                    : "";
                if (fault.Length > 0)
                {
                    bit.PulseWhy = who + ": " + fault + ", so the pulse length is X";
                    _notes.Add(bit.PulseWhy + ".");
                    continue;
                }
                double seconds = factor * cap * (r + pf.AddOhm);
                bit.PulsePs = Math.Max(1, (long)Math.Round(seconds * 1e12));
                if (bit.Retrigger && pf.RetriggerLockoutNsPerPf != null)
                {
                    // ns per pF times Cext in pF, in picoseconds
                    bit.LockoutPs = (long)Math.Round(pf.RetriggerLockoutNsPerPf.Value * cap * 1e12 * 1000);
                    _notes.Add(string.Create(CultureInfo.InvariantCulture,
                        $"{who}: a retrigger sooner than {bit.LockoutPs / 1000.0:0.###} ns = {pf.RetriggerLockoutNsPerPf.Value} x {cRef} {cap * 1e12:0.###} pF after the trigger that started the pulse is ignored ({pf.RetriggerLockoutSource})"));
                }
                _notes.Add(string.Create(CultureInfo.InvariantCulture,
                    $"{who}: pulse {seconds * 1e9:0.###} ns = {factor:0.####} x {cRef} {cap * 1e12:0.###} pF x ({rRef} {r:0.###} ohm + {pf.AddOhm} ohm) ({(fromGraph ? "K read from graph: " + pf.KGraphSource : pf.Source)})."));
            }
        }

        private static int ChipPinNet(SimChip c, string key)
        {
            for (int i = 0; i < c.PinKeys.Length; i++)
            {
                if (c.PinKeys[i] == key)
                    return c.PinNet[i];
            }
            return -1;
        }
    }
}
