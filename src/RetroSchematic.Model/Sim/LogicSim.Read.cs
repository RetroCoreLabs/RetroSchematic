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
    public sealed partial class LogicSim
    {
        /// <summary>
        /// A time in words: 1.5 us, 120 ns, 3 ps.
        /// </summary>
        /// <param name="ps">
        /// The time in picoseconds.
        /// </param>
        /// <returns>
        /// The text.
        /// </returns>
        public static string TimeText(long ps)
        {
            if (ps != 0 && ps % 1_000_000 == 0)
                return (ps / 1_000_000).ToString(CultureInfo.InvariantCulture) + " us";
            if (ps % 1000 == 0)
                return (ps / 1000).ToString(CultureInfo.InvariantCulture) + " ns";
            return (ps / 1000.0).ToString("0.###", CultureInfo.InvariantCulture) + " ns";
        }

        /// <summary>
        /// The value of a signal (IOXE_0, or a name only one signal has), a connector pin (P.11)
        /// or a chip pin (13E.9). A chip output pin gives what the chip drives (Z when it lets
        /// go); any other pin gives the value its line has, X for a floating input.
        /// </summary>
        /// <param name="target">
        /// The signal or pin.
        /// </param>
        /// <returns>
        /// The value.
        /// </returns>
        /// <exception cref="ArgumentException">
        /// No such signal or pin.
        /// </exception>
        public SimValue Read(string target)
        {
            target = PinByName(target);
            if (TryChipOutput(target, out SimChip? c, out SimOut? o))
            {
                byte v = _driverValue[o!.Driver];
                if (_driverType[o.Driver] == OpenCollector && v == 1)
                    return SimValue.NotDriven;
                if (_driverType[o.Driver] == OpenEmitter && v == 0)
                    return SimValue.NotDriven;
                return (SimValue)v;
            }
            int n = _netByPin.TryGetValue(target, out int pn) ? pn : NetIndex(target);
            byte value = _nets[n].Value;
            // a chip input that floats reads X
            if (value == 3 && c != null)
                return SimValue.Unknown;
            return (SimValue)value;
        }

        /// <summary>
        /// What the script last set a target to: a connector pin's drive, or a signal's force
        /// (Z when it was never set or forced).
        /// </summary>
        /// <param name="target">
        /// The connector pin or signal.
        /// </param>
        /// <returns>
        /// The value set.
        /// </returns>
        public SimValue SetValueOf(string target)
        {
            target = PinByName(target);
            if (_externalByPin.TryGetValue(target, out int d))
                return (SimValue)_driverValue[d];
            SimNet net = _nets[NetIndex(target)];
            return net.Forced == 255 ? SimValue.NotDriven : (SimValue)net.Forced;
        }

        /// <summary>
        /// The signal key of the line a signal or pin is on.
        /// </summary>
        /// <param name="target">
        /// The signal or pin.
        /// </param>
        /// <returns>
        /// The key, as <see cref="Changes"/> names lines.
        /// </returns>
        public string LineKey(string target)
        {
            target = PinByName(target);
            return _nets[_netByPin.TryGetValue(target, out int pn) ? pn : NetIndex(target)].Key;
        }

        /// <summary>
        /// The value of a stored bit of a chip.
        /// </summary>
        /// <param name="reference">
        /// The chip's board position, such as 3C.
        /// </param>
        /// <param name="bit">
        /// The bit's name in the chip file, such as FF2.
        /// </param>
        /// <returns>
        /// The value.
        /// </returns>
        /// <exception cref="ArgumentException">
        /// No such chip or bit.
        /// </exception>
        public SimValue Stored(string reference, string bit)
        {
            if (!_chipByRef.TryGetValue(reference, out int ci))
                throw new ArgumentException("No simulated chip " + reference + ".", nameof(reference));
            SimChip c = _chips[ci];
            for (int i = 0; i < c.Bits.Length; i++)
            {
                if (c.Bits[i].Name == bit)
                    return (SimValue)c.Slots[c.PinKeys.Length + i];
            }
            throw new ArgumentException("Chip " + reference + " has no stored bit " + bit + ".", nameof(bit));
        }

        /// <summary>
        /// A value with what makes it: the line's drivers and pulls, and for X or Z the reason.
        /// </summary>
        /// <param name="target">
        /// The signal or pin.
        /// </param>
        /// <returns>
        /// One or more lines of text.
        /// </returns>
        public string Explain(string target)
        {
            target = PinByName(target);
            SimValue v = Read(target);
            StringBuilder sb = new();
            if (TryChipOutput(target, out SimChip? c, out SimOut? o))
            {
                sb.Append(target).Append(" (").Append(o!.Key).Append(", output of ").Append(c!.Type).Append(") = ").Append(SimValues.Letter(v));
                if (v == SimValue.Unknown)
                    ChipWhy(c, o, sb);
                sb.Append("\n  on line ").Append(_nets[_driverNet[o.Driver]].Key).Append(" = ").Append(SimValues.Letter((SimValue)_nets[_driverNet[o.Driver]].Value));
                Causes(_nets[_driverNet[o.Driver]].Key, v, sb);
                return sb.ToString();
            }
            int n = _netByPin.TryGetValue(target, out int pn) ? pn : NetIndex(target);
            SimNet net = _nets[n];
            sb.Append(target == net.Key ? target : target + " (" + net.Key + ")").Append(" = ").Append(SimValues.Letter(v));
            if (net.Keys.Count > 1)
                sb.Append("\n  joined lines: ").Append(string.Join(", ", net.Keys));
            NetWhy(net, sb);
            Causes(target, v, sb);
            return sb.ToString();
        }

        private void Causes(string target, SimValue v, StringBuilder sb)
        {
            if (v != SimValue.Unknown)
                return;
            string causes = RootCauses(target);
            if (causes.Length > 0)
                sb.Append("\n  first causes:\n    ").Append(causes.Replace("\n", "\n    ", StringComparison.Ordinal));
        }

        /// <summary>
        /// Every line's value, then every chip's stored bits; for X and Z the first reason.
        /// </summary>
        /// <returns>
        /// One line per signal and per chip with stored bits.
        /// </returns>
        public string ReadAll()
        {
            StringBuilder sb = new();
            sb.Append("Time ").Append(TimeText(NowPs)).Append('\n');
            for (int i = 0; i < _nets.Length; i++)
            {
                SimNet net = _nets[i];
                sb.Append(net.Key).Append(" = ").Append(SimValues.Letter((SimValue)net.Value));
                if (net.Value >= 2)
                {
                    StringBuilder why = new();
                    NetWhy(net, why);
                    string text = why.ToString();
                    int cut = text.IndexOf('\n', 1);
                    sb.Append("  (").Append((cut > 0 ? text.Substring(0, cut) : text).Trim()).Append(')');
                }
                sb.Append('\n');
            }
            for (int ci = 0; ci < _chips.Length; ci++)
            {
                SimChip c = _chips[ci];
                if (c.Bits.Length == 0)
                    continue;
                sb.Append(c.Ref).Append(' ').Append(c.Type).Append(':');
                for (int i = 0; i < c.Bits.Length; i++)
                    sb.Append(' ').Append(c.Bits[i].Name).Append('=').Append(SimValues.Letter((SimValue)c.Slots[c.PinKeys.Length + i]));
                sb.Append('\n');
            }
            return sb.ToString();
        }

        private void NetWhy(SimNet net, StringBuilder sb)
        {
            if (net.Forced != 255)
            {
                sb.Append("\n  forced by the script (a test input)");
                return;
            }
            if (net.Supply >= 0)
            {
                sb.Append("\n  supply ").Append(net.SupplyText).Append(net.Supply == 2 ? ", not a logic level" : "");
                return;
            }
            for (int i = 0; i < net.StrictUnknown.Count; i++)
                sb.Append("\n  not known: ").Append(net.StrictUnknown[i]);
            for (int i = 0; i < net.Drivers.Count; i++)
            {
                int d = net.Drivers[i];
                byte dv = _driverValue[d];
                sb.Append("\n  ").Append(_driverName[d]).Append(' ');
                switch (_driverType[d])
                {
                    case OpenCollector:
                        sb.Append(dv == 0 ? "pulls low (open collector)" : dv == 1 ? "lets go (open collector)" : dv == 3 ? "is switched off" : "is X (open collector)");
                        break;
                    case OpenEmitter:
                        sb.Append(dv == 1 ? "pulls high (open emitter)" : dv == 0 ? "lets go (open emitter)" : dv == 3 ? "is switched off" : "is X (open emitter)");
                        break;
                    case External:
                        sb.Append(dv == 3 ? "is not driven from outside" : "is driven " + SimValues.Letter((SimValue)dv) + " from outside");
                        break;
                    default:
                        sb.Append(dv == 3 ? "is switched off (Z)" : "drives " + SimValues.Letter((SimValue)dv));
                        break;
                }
                if (dv == 2 && _driverChip[d] >= 0)
                    ChipWhy(_chips[_driverChip[d]], OutOfDriver(_chips[_driverChip[d]], d), sb);
            }
            if (net.Conflict)
                sb.Append("\n  CONFLICT: one driver drives 0 and another 1");
            for (int i = 0; i < net.WeakUp.Count; i++)
                sb.Append("\n  ").Append(net.WeakUp[i]);
            for (int i = 0; i < net.WeakDown.Count; i++)
                sb.Append("\n  ").Append(net.WeakDown[i]);
            for (int i = 0; i < net.WeakUnknown.Count; i++)
                sb.Append("\n  not known: ").Append(net.WeakUnknown[i]);
            if (net.Value == 3)
                sb.Append("\n  nothing drives it and no resistor pulls it");
        }

        // why a chip output drives X: what the chip cannot run, then the inputs and stored bits
        // at X that this output depends on (one level; every input when o has no formula)
        private void ChipWhy(SimChip c, SimOut? o, StringBuilder sb)
        {
            bool[]? dep = DependsOn(c, o);
            for (int i = 0; i < c.Unknowns.Count; i++)
                sb.Append("\n    because ").Append(c.Unknowns[i]);
            for (int i = 0; i < c.Bits.Length; i++)
            {
                if (c.Bits[i].PulseWhy.Length > 0 && (dep == null || dep[c.PinKeys.Length + i]))
                    sb.Append("\n    because ").Append(c.Bits[i].PulseWhy);
            }
            List<string> xs = new();
            for (int p = 0; p < c.PinKeys.Length; p++)
            {
                string role = c.PinRoles[p];
                if (role == "output" || role == "power" || role == "ground" || role == "analog" || role == "nc" || c.Slots[p] != 2)
                    continue;
                if (dep != null && !dep[p])
                    continue;
                xs.Add(c.PinKeys[p] + (c.PinNet[p] < 0 ? " (on no signal)" : c.PinOpen[p] ? " (connection open)" : " (" + _nets[c.PinNet[p]].Key + ")"));
            }
            if (xs.Count > 0)
                sb.Append("\n    inputs at X: ").Append(string.Join(", ", xs));
            List<string> bits = new();
            for (int i = 0; i < c.Bits.Length; i++)
            {
                if (c.Slots[c.PinKeys.Length + i] == 2 && (dep == null || dep[c.PinKeys.Length + i]))
                    bits.Add(c.Bits[i].Name);
            }
            if (bits.Count > 0)
                sb.Append("\n    stored bits at X: ").Append(string.Join(", ", bits));
        }

        /// <summary>
        /// Walks back from an X line through the chips that drive X to the first causes that
        /// are not themselves an X input: a part with no model, an open connection, a line
        /// nothing drives, a conflict. Each line is visited once.
        /// </summary>
        /// <param name="target">
        /// The signal or pin.
        /// </param>
        /// <returns>
        /// One line per cause; empty when the value is not X.
        /// </returns>
        public string RootCauses(string target)
        {
            int start = _netByPin.TryGetValue(target, out int pn) ? pn : NetIndex(target);
            bool[] seen = new bool[_nets.Length];
            List<string> causes = new();
            Queue<int> todo = new();
            todo.Enqueue(start);
            seen[start] = true;
            while (todo.Count > 0)
            {
                SimNet net = _nets[todo.Dequeue()];
                if (net.Value != 2 || net.Forced != 255)
                    continue;
                if (net.Supply == 2)
                    Add(causes, "supply " + net.SupplyText + " is not a logic level");
                for (int i = 0; i < net.StrictUnknown.Count; i++)
                    Add(causes, net.StrictUnknown[i]);
                if (net.Conflict)
                    Add(causes, "conflict on " + net.Key + ": " + DriversText(net));
                bool driverX = false;
                for (int i = 0; i < net.Drivers.Count; i++)
                {
                    int d = net.Drivers[i];
                    if (_driverValue[d] != 2 || _driverChip[d] < 0)
                        continue;
                    driverX = true;
                    SimChip c = _chips[_driverChip[d]];
                    // only what this output reads (formula, enable, the stored bits behind them),
                    // not the other gates of the same package
                    bool[]? dep = DependsOn(c, OutOfDriver(c, d));
                    for (int k = 0; k < c.Unknowns.Count; k++)
                        Add(causes, c.Unknowns[k]);
                    for (int k = 0; k < c.Bits.Length; k++)
                    {
                        if (dep != null && !dep[c.PinKeys.Length + k])
                            continue;
                        if (c.Bits[k].PulseWhy.Length > 0 && c.Slots[c.PinKeys.Length + k] == 2)
                            Add(causes, c.Bits[k].PulseWhy);
                        else if (c.Slots[c.PinKeys.Length + k] == 2)
                            Add(causes, c.Ref + " " + c.Bits[k].Name + " is X (not set or cleared since the start, or clocked with X)");
                    }
                    for (int p = 0; p < c.PinKeys.Length; p++)
                    {
                        string role = c.PinRoles[p];
                        if (role == "output" || role == "power" || role == "ground" || role == "analog" || role == "nc" || c.Slots[p] != 2)
                            continue;
                        if (dep != null && !dep[p])
                            continue;
                        int n = c.PinNet[p];
                        if (n < 0)
                            Add(causes, c.Ref + " pin " + c.PinKeys[p] + " is on no signal");
                        else if (c.PinOpen[p])
                            Add(causes, c.Ref + " pin " + c.PinKeys[p] + ": its connection is open");
                        else if (_nets[n].Value == 3)
                            Add(causes, c.Ref + " input " + c.PinKeys[p] + " floats: nothing drives " + _nets[n].Key);
                        else if (!seen[n])
                        {
                            seen[n] = true;
                            todo.Enqueue(n);
                        }
                    }
                }
                if (!driverX)
                {
                    for (int i = 0; i < net.WeakUnknown.Count; i++)
                        Add(causes, net.WeakUnknown[i]);
                }
            }
            return string.Join("\n", causes);
        }

        // the output of chip c that is driver d, or null
        private static SimOut? OutOfDriver(SimChip c, int d)
        {
            for (int i = 0; i < c.Outs.Length; i++)
            {
                if (c.Outs[i].Driver == d)
                    return c.Outs[i];
            }
            return null;
        }

        /// <summary>
        /// The value slots an output depends on: what its formula and its enable read, and for
        /// every stored bit among them what that bit's next value, clock, set, clear and at-once
        /// load rules read, followed to the end. Null when the output has no formula (a part
        /// with no model): then every input counts.
        /// </summary>
        private static bool[]? DependsOn(SimChip c, SimOut? o)
        {
            if (o == null || o.Formula == null)
                return null;
            bool[] dep = new bool[c.Slots.Length];
            List<int> todo = new();
            Mark(dep, todo, o.Formula);
            Mark(dep, todo, o.EnableWhen);
            for (int i = 0; i < o.EnableSlots.Length; i++)
                Mark(dep, todo, o.EnableSlots[i]);
            int pins = c.PinKeys.Length;
            for (int t = 0; t < todo.Count; t++)
            {
                int slot = todo[t];
                if (slot < pins || slot - pins >= c.Bits.Length)
                    continue;
                SimBit b = c.Bits[slot - pins];
                Mark(dep, todo, b.Next);
                Mark(dep, todo, b.ClockWhen);
                Mark(dep, todo, b.ClockSlot);
                Mark(dep, todo, b.SetSlot);
                Mark(dep, todo, b.ClearSlot);
                for (int k = 0; k < b.AsyncWhen.Length; k++)
                    Mark(dep, todo, b.AsyncWhen[k]);
                for (int k = 0; k < b.AsyncValue.Length; k++)
                    Mark(dep, todo, b.AsyncValue[k]);
            }
            return dep;
        }

        private static void Mark(bool[] dep, List<int> todo, SimProgram? p)
        {
            for (int i = 0; p != null && i < p.SlotsRead.Length; i++)
                Mark(dep, todo, p.SlotsRead[i]);
        }

        private static void Mark(bool[] dep, List<int> todo, int slot)
        {
            if (slot < 0 || slot >= dep.Length || dep[slot])
                return;
            dep[slot] = true;
            todo.Add(slot);
        }

        private static void Add(List<string> list, string s)
        {
            if (!list.Contains(s))
                list.Add(s);
        }

        private bool TryChipOutput(string target, out SimChip? chip, out SimOut? output)
        {
            chip = null;
            output = null;
            int dot = target.LastIndexOf('.');
            if (dot <= 0 || !_chipByRef.TryGetValue(target.Substring(0, dot), out int ci))
                return false;
            chip = _chips[ci];
            if (!int.TryParse(target.AsSpan(dot + 1), NumberStyles.Integer, CultureInfo.InvariantCulture, out int number))
                return false;
            int net = _netByPin.TryGetValue(target, out int n) ? n : -1;
            for (int i = 0; i < chip.Outs.Length; i++)
            {
                SimOut o = chip.Outs[i];
                if (_driverNet[o.Driver] == net && chip.PinNet[o.Pin] == net && PinNumber(chip, o.Pin) == number)
                {
                    output = o;
                    return true;
                }
            }
            return false;
        }

        private int PinNumber(SimChip c, int pin)
        {
            ChipInfo? info = _catalog?.Get(c.Type);
            return info == null ? -1 : info.Pins[pin].Number;
        }
    }
}
