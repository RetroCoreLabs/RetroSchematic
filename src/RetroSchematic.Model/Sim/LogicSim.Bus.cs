//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;

namespace RetroSchematic.Model
{
    // What the named bus puts on the card's backplane pins besides the script's own drive:
    // the bus's idle resistors (catalogue "idle" entries, read from the CPU's card drawings) and
    // the CPU's drivers that switch off while a bus signal is active (catalogue "cpuDrivers").
    // A bus with neither in its catalogue changes nothing here. ND-100 (since 2026-11-30) has
    // "idle" on its 50 terminated lines (a pull-up/pull-down pair at each bus end that rests
    // high, ND's 880630 termination sheet) and no "cpuDrivers"; the simulator puts a pull-up
    // (H) on those lines, it does not model the resistance.
    public sealed partial class LogicSim
    {
        // nets that got a bus pull-up, with the text added, so a second ChooseBus can take them away
        private readonly List<int> _busPullNets = new();
        private readonly List<string> _busPullTexts = new();
        // gated connector drivers: the value the CPU wants on the line, the gate net and the
        // gate's active level; -1 when the driver is not gated
        private int[] _gateNetOf = System.Array.Empty<int>();
        private byte[] _gateOnLevel = System.Array.Empty<byte>();
        private byte[] _driverWant = System.Array.Empty<byte>();
        // per gated driver: the path delays in ps (gate output rise, gate output fall, driver
        // high->Z, low->Z, Z->high, Z->low), or null when the path is not known
        private long[]?[] _gateDelays = System.Array.Empty<long[]?>();
        // gate net -> the drivers it switches
        private readonly Dictionary<int, List<int>> _gatedByNet = new();

        /// <summary>
        /// Puts the bus's idle pull resistors on the nets of the card's bus pins and sets up the
        /// CPU driver gates. Called after every Build and when the bus is chosen.
        /// </summary>
        private void ApplyBus(bool mark)
        {
            for (int i = 0; i < _busPullNets.Count; i++)
            {
                int pn = _busPullNets[i];
                if (pn < _nets.Length)
                    _nets[pn].WeakUp.Remove(_busPullTexts[i]);
            }
            _busPullNets.Clear();
            _busPullTexts.Clear();
            _gatedByNet.Clear();
            int dc = _driverNet.Length;
            _gateNetOf = new int[dc];
            _gateOnLevel = new byte[dc];
            _driverWant = new byte[dc];
            _gateDelays = new long[dc][];
            for (int d = 0; d < dc; d++)
            {
                _gateNetOf[d] = -1;
                _driverWant[d] = _driverValue[d];
            }
            if (Bus == null)
                return;
            List<BusSignal> signals = Bus.Catalog.Signals;
            for (int i = 0; i < signals.Count; i++)
            {
                BusSignal s = signals[i];
                if (s.IdlePull != "up" || s.IdleText == null)
                    continue;
                IReadOnlyList<string> pins = Bus.PinsOf(s);
                for (int k = 0; k < pins.Count; k++)
                {
                    if (!_externalByPin.TryGetValue(pins[k], out int d))
                        continue;
                    int net = _driverNet[d];
                    if (_nets[net].Supply >= 0 || _nets[net].WeakUp.Contains(s.IdleText))
                        continue;
                    _nets[net].WeakUp.Add(s.IdleText);
                    _busPullNets.Add(net);
                    _busPullTexts.Add(s.IdleText);
                    if (mark)
                        MarkNet(net);
                }
            }
            List<BusCpuDriver> rules = Bus.Catalog.CpuDrivers;
            for (int r = 0; r < rules.Count; r++)
            {
                if (rules[r].OffWhile == null)
                    continue;
                BusSignal? gate = Bus.Signal(rules[r].OffWhile!);
                if (gate == null || (gate.Active != "low" && gate.Active != "high") || !Bus.IsGroup(rules[r].Group))
                    continue;
                IReadOnlyList<string> gatePins = Bus.PinsOf(gate);
                if (gatePins.Count == 0 || !_externalByPin.TryGetValue(gatePins[0], out int gd))
                    continue;
                int gateNet = _driverNet[gd];
                byte on = (byte)SimBus.Level(gate, true);
                long[]? delays = PathDelays(rules[r]);
                List<string> linePins = Bus.GroupPins(rules[r].Group);
                for (int k = 0; k < linePins.Count; k++)
                {
                    if (!_externalByPin.TryGetValue(linePins[k], out int d))
                        continue;
                    _gateNetOf[d] = gateNet;
                    _gateOnLevel[d] = on;
                    _gateDelays[d] = delays;
                    if (!_gatedByNet.TryGetValue(gateNet, out List<int>? list))
                    {
                        list = new List<int>();
                        _gatedByNet[gateNet] = list;
                    }
                    list.Add(d);
                }
                // the gate may already be active
                if (mark)
                    Regate(gateNet);
            }
        }

        /// <summary>
        /// The value a connector driver puts out: what the CPU wants, unless its gate signal is
        /// active (off, Z) or not known (X).
        /// </summary>
        private byte GatedValue(int d)
        {
            int g = _gateNetOf[d];
            if (g < 0)
                return _driverWant[d];
            byte gv = _nets[g].Value;
            if (gv == _gateOnLevel[d])
                return 3;
            // a gate at X, or floating (a TTL input with nothing on it), gives X; only a known
            // not-active level lets the CPU's value through
            if (gv == 2 || gv == 3)
                return _driverWant[d] == 3 ? (byte)3 : (byte)2;
            return _driverWant[d];
        }

        /// <summary>
        /// Works out again every driver a gate net switches, after the gate changed.
        /// </summary>
        private void Regate(int gateNet)
        {
            if (!_gatedByNet.TryGetValue(gateNet, out List<int>? list))
                return;
            for (int i = 0; i < list.Count; i++)
            {
                int d = list[i];
                byte v = GatedValue(d);
                if (v == _driverTarget[d])
                    continue;
                long[]? dl = _gateDelays[d];
                _driverGen[d]++;
                if (dl == null || Mode == SimMode.LogicOnly)
                {
                    // no path known (or logic only): the drivers switch at this moment
                    _driverValue[d] = v;
                    _driverTarget[d] = v;
                    MarkNet(_driverNet[d]);
                    continue;
                }
                byte was = _driverTarget[d];
                _driverTarget[d] = v;
                _queue.Push(new SimEvent { Time = NowPs + SwitchDelay(dl, was, v), Kind = 0, Index = d, Value = v, Gen = _driverGen[d] });
            }
        }

        // The time from the gate signal's change to the driver output: the gate stage's output
        // edge (it goes high to switch the drivers off, low to switch them on: the DM8831's
        // disable is active high), then the driver's enable or disable time for the value.
        private static long SwitchDelay(long[] dl, byte was, byte to)
        {
            if (to == 3)
                return dl[0] + (was == 1 ? dl[2] : was == 0 ? dl[3] : Math.Max(dl[2], dl[3]));
            if (was == 3)
                return dl[1] + (to == 1 ? dl[4] : to == 0 ? dl[5] : Math.Max(dl[4], dl[5]));
            // driven both before and after (an X gate): the larger of the two ways
            return Math.Max(dl[0], dl[1]) + Math.Max(Math.Max(dl[2], dl[3]), Math.Max(dl[4], dl[5]));
        }

        // The six path delays of a rule from the chip files' typical times (maximum when no
        // typical is printed), or null when the rule names no path or a time is missing.
        private long[]? PathDelays(BusCpuDriver rule)
        {
            if (rule.Path.Count != 2 || _catalog == null)
                return null;
            long[] d = new long[6];
            BusCpuDriverStage g = rule.Path[0], o = rule.Path[1];
            if (!StageNs(g, OutputEdge.LowToHigh, out d[0]) || !StageNs(g, OutputEdge.HighToLow, out d[1])
                || !StageNs(o, OutputEdge.HighToFloat, out d[2]) || !StageNs(o, OutputEdge.LowToFloat, out d[3])
                || !StageNs(o, OutputEdge.FloatToHigh, out d[4]) || !StageNs(o, OutputEdge.FloatToLow, out d[5]))
            {
                AddNoteOnce("The CPU drivers of " + rule.Group + " switch at once: a path delay is missing in the chip files (" + rule.Source + ").");
                return null;
            }
            AddNoteOnce(string.Create(CultureInfo.InvariantCulture, $"The CPU's {rule.Group} drivers switch off {(d[0] + d[2]) / 1000.0}-{(d[0] + d[3]) / 1000.0} ns and on {(d[1] + d[4]) / 1000.0}-{(d[1] + d[5]) / 1000.0} ns after {rule.OffWhile} changes ({g.Chip} then {o.Chip}, typical times from the chip files)."));
            return d;
        }

        private void AddNoteOnce(string note)
        {
            if (!_notes.Contains(note))
                _notes.Add(note);
        }

        private bool StageNs(BusCpuDriverStage s, OutputEdge edge, out long ps)
        {
            ps = 0;
            ChipInfo? info = _catalog!.Get(s.Chip);
            if (info == null)
                return false;
            List<TimingArc> arcs = ChipTimingReader.Read(ChipFile(info));
            for (int i = 0; i < arcs.Count; i++)
            {
                if (arcs[i].Edge != edge || arcs[i].From != s.From || arcs[i].To != s.To)
                    continue;
                double? ns = arcs[i].Delay.Typ ?? arcs[i].Delay.Max;
                if (ns == null)
                    return false;
                ps = (long)Math.Round(ns.Value * 1000);
                return true;
            }
            return false;
        }
    }
}
