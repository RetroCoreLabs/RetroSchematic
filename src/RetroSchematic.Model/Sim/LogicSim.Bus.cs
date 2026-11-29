//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;

namespace RetroSchematic.Model
{
    // What the named bus puts on the card's backplane pins besides the script's own drive:
    // the bus's idle resistors (catalogue "idle" entries, read from the CPU's card drawings) and
    // the CPU's drivers that switch off while a bus signal is active (catalogue "cpuDrivers").
    // A bus with neither in its catalogue (ND-100 today) changes nothing here.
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
                List<string> linePins = Bus.GroupPins(rules[r].Group);
                for (int k = 0; k < linePins.Count; k++)
                {
                    if (!_externalByPin.TryGetValue(linePins[k], out int d))
                        continue;
                    _gateNetOf[d] = gateNet;
                    _gateOnLevel[d] = on;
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
                if (v == _driverValue[d])
                    continue;
                _driverValue[d] = v;
                _driverTarget[d] = v;
                _driverGen[d]++;
                MarkNet(_driverNet[d]);
            }
        }
    }
}
