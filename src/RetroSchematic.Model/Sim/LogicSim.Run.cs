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
        /// Sets a connector pin (P.11, F.3, J1.4) to a level, as the bus or cable would drive
        /// it, or forces a signal (IOXE_0, or a name only one signal has) to a value whatever
        /// drives it, as a test input. Z lets a connector pin go, or takes a force away. The
        /// change happens now, together with every other change set before time runs on: nothing
        /// is worked out until <see cref="RunFor"/> or <see cref="RunUntilStable"/> is called
        /// (a span of 0 is allowed), so several pins set one after another change at one moment.
        /// </summary>
        /// <param name="target">
        /// The connector pin or the signal.
        /// </param>
        /// <param name="value">
        /// The level.
        /// </param>
        /// <returns>
        /// What was set, in words.
        /// </returns>
        /// <exception cref="ArgumentException">
        /// The target is not a connector pin or a signal, or is a chip pin.
        /// </exception>
        public string Set(string target, SimValue value)
        {
            target = PinByName(target);
            if (_externalByPin.TryGetValue(target, out int d))
            {
                // a CPU driver with a gate (BD off while BINPUT is active) puts out what the
                // gate lets through; the wanted value comes back when the gate opens
                _driverWant[d] = (byte)value;
                byte put = GatedValue(d);
                _driverValue[d] = put;
                _driverTarget[d] = put;
                _driverGen[d]++;
                MarkNet(_driverNet[d]);
                return "Connector pin " + target + " (" + _nets[_driverNet[d]].Key + ") driven " + SimValues.Letter(value) + ".";
            }
            if (_netByPin.ContainsKey(target))
                throw new ArgumentException(target + " is a chip pin; set the signal it is on, or a connector pin.", nameof(target));
            int net = NetIndex(target);
            _nets[net].Forced = value == SimValue.NotDriven ? (byte)255 : (byte)value;
            MarkNet(net);
            return value == SimValue.NotDriven ? "Signal " + _nets[net].Key + ": force taken away." : "Signal " + _nets[net].Key + " forced to " + SimValues.Letter(value) + " (a test input; what drives it is overruled).";
        }

        /// <summary>
        /// Runs time on by a span, handling every event in it.
        /// </summary>
        /// <param name="ps">
        /// The span in picoseconds.
        /// </param>
        public void RunFor(long ps)
        {
            long end = NowPs + Math.Max(0, ps);
            // the changes set since time last ran happen now, all at once
            Settle();
            RunEvents(end);
            NowPs = end;
        }

        /// <summary>
        /// Runs until nothing is left to happen, or until a span has gone by.
        /// </summary>
        /// <param name="maxPs">
        /// The longest span to run, in picoseconds.
        /// </param>
        /// <returns>
        /// True when nothing was left to happen; the time is then that of the last change. False
        /// when things still change (an oscillator, a long pulse); the time is then the end of
        /// the span.
        /// </returns>
        public bool RunUntilStable(long maxPs)
        {
            long end = NowPs + Math.Max(0, maxPs);
            Settle();
            RunEvents(end);
            if (_queue.Count == 0)
                return true;
            NowPs = end;
            return false;
        }

        /// <summary>
        /// Runs time on until a line reaches a level, or until a span has gone by. The line is
        /// checked after every moment at which something happens, so the time it stops at is the
        /// moment the line got there.
        /// </summary>
        /// <param name="target">
        /// The connector pin, signal or chip pin to watch.
        /// </param>
        /// <param name="level">
        /// The level to wait for.
        /// </param>
        /// <param name="maxPs">
        /// The longest span to wait, in picoseconds.
        /// </param>
        /// <returns>
        /// True when the line reached the level (the time is then that moment); false when it
        /// did not (the time is then the end of the span).
        /// </returns>
        /// <exception cref="InvalidOperationException">
        /// A logic-only run keeps changing at one moment.
        /// </exception>
        public bool RunUntilLevel(string target, SimValue level, long maxPs)
        {
            long end = NowPs + Math.Max(0, maxPs);
            Settle();
            if (Read(target) == level)
                return true;
            long at = -1;
            int passes = 0;
            while (_queue.Count > 0 && _queue.NextTime <= end)
            {
                if (_queue.NextTime == at)
                {
                    passes++;
                    if (passes > MaxPassesAtOneMoment)
                    {
                        string why = "Logic-only mode: the logic still changes after " + MaxPassesAtOneMoment.ToString(CultureInfo.InvariantCulture)
                            + " passes at " + TimeText(at) + " (a loop with no delay, such as an oscillator); it needs delay mode";
                        _notes.Add(why + ".");
                        throw new InvalidOperationException(why + ".");
                    }
                }
                else
                {
                    at = _queue.NextTime;
                    passes = 0;
                }
                Step();
                if (Read(target) == level)
                    return true;
            }
            NowPs = end;
            return false;
        }

        // handles every event up to a time; in logic-only mode a loop that keeps changing at one
        // moment (an oscillator, a latch fighting itself) is stopped and named, never hidden
        private void RunEvents(long end)
        {
            long at = -1;
            int passes = 0;
            while (_queue.Count > 0 && _queue.NextTime <= end)
            {
                if (_queue.NextTime == at)
                {
                    passes++;
                    if (passes > MaxPassesAtOneMoment)
                    {
                        string why = "Logic-only mode: the logic still changes after " + MaxPassesAtOneMoment.ToString(CultureInfo.InvariantCulture)
                            + " passes at " + TimeText(at) + " (a loop with no delay, such as an oscillator); it needs delay mode";
                        _notes.Add(why + ".");
                        throw new InvalidOperationException(why + ".");
                    }
                }
                else
                {
                    at = _queue.NextTime;
                    passes = 0;
                }
                Step();
            }
        }

        private void Step()
        {
            long t = _queue.NextTime;
            NowPs = t;
            while (_queue.Count > 0 && _queue.NextTime == t)
            {
                SimEvent e = _queue.Pop();
                if (e.Kind == 0)
                {
                    // an older schedule was replaced by a newer one (inertial delay)
                    if (e.Gen != _driverGen[e.Index])
                        continue;
                    if (_driverValue[e.Index] != e.Value)
                    {
                        _driverValue[e.Index] = e.Value;
                        MarkNet(_driverNet[e.Index]);
                    }
                }
                else
                {
                    SimChip c = _chips[e.Index];
                    SimBit bit = c.Bits[e.Bit];
                    if (e.Gen != bit.Gen)
                        continue;
                    int slot = c.PinKeys.Length + e.Bit;
                    c.Slots[slot] = 0;
                    MarkChip(e.Index);
                }
            }
            Settle();
        }

        /// <summary>
        /// Resolves every changed line, then works out every chip that reads one. Chip outputs
        /// change only through events (with delay 0 in logic-only mode, handled in the next pass
        /// at the same moment), so one pass is enough.
        /// </summary>
        private void Settle()
        {
            for (int i = 0; i < _dirtyNetCount; i++)
            {
                int n = _dirtyNets[i];
                SimNet net = _nets[n];
                net.Dirty = false;
                byte v = Resolve(n, true);
                if (v == net.Value)
                    continue;
                net.Value = v;
                _changes.Add(new SimChange(NowPs, net.Key, (SimValue)v));
                for (int k = 0; k < net.Readers.Count; k++)
                    MarkChip(net.Readers[k]);
                // a gate of CPU drivers (BINPUT for BD on NORD-10) switches them at this moment
                if (_gatedByNet.Count > 0)
                    Regate(n);
            }
            _dirtyNetCount = 0;
            for (int i = 0; i < _dirtyChipCount; i++)
            {
                int c = _dirtyChips[i];
                _chips[c].Dirty = false;
                Evaluate(c);
            }
            _dirtyChipCount = 0;
        }

        private void MarkNet(int n)
        {
            if (_nets[n].Dirty)
                return;
            _nets[n].Dirty = true;
            _dirtyNets[_dirtyNetCount++] = n;
        }

        private void MarkChip(int c)
        {
            if (_chips[c].Dirty)
                return;
            _chips[c].Dirty = true;
            _dirtyChips[_dirtyChipCount++] = c;
        }

        /// <summary>
        /// The value of a line from everything on it, in this order: a force, a supply, a
        /// connection that is not known, the drivers (X if any is X, X and a conflict if one
        /// drives 0 and another 1), the pull resistors, a part that is not modelled, else Z.
        /// </summary>
        private byte Resolve(int n, bool report)
        {
            SimNet net = _nets[n];
            if (net.Forced != 255)
                return net.Forced;
            if (net.Supply >= 0)
                return (byte)net.Supply;
            if (net.StrictUnknown.Count > 0)
                return 2;
            bool any0 = false;
            bool any1 = false;
            bool anyX = false;
            for (int i = 0; i < net.Drivers.Count; i++)
            {
                int d = net.Drivers[i];
                byte v = _driverValue[d];
                switch (_driverType[d])
                {
                    case OpenCollector:
                        // pulls low, or lets go
                        any0 |= v == 0;
                        anyX |= v == 2;
                        break;
                    case OpenEmitter:
                        // pulls high, or lets go
                        any1 |= v == 1;
                        anyX |= v == 2;
                        break;
                    default:
                        any0 |= v == 0;
                        any1 |= v == 1;
                        anyX |= v == 2;
                        break;
                }
            }
            bool conflict = any0 && any1;
            if (report && conflict && !net.Conflict)
                _conflicts.Add(new SimConflict(NowPs, net.Key, DriversText(net)));
            net.Conflict = conflict;
            if (anyX || conflict)
                return 2;
            if (any0)
                return 0;
            if (any1)
                return 1;
            if (net.WeakUp.Count > 0 && net.WeakDown.Count > 0)
                return 2;
            if (net.WeakUp.Count > 0)
                return 1;
            if (net.WeakDown.Count > 0)
                return 0;
            if (net.WeakUnknown.Count > 0)
                return 2;
            return 3;
        }

        private string DriversText(SimNet net)
        {
            StringBuilder sb = new();
            for (int i = 0; i < net.Drivers.Count; i++)
            {
                int d = net.Drivers[i];
                if (sb.Length > 0)
                    sb.Append(", ");
                sb.Append(_driverName[d]).Append(' ').Append(SimValues.Letter((SimValue)_driverValue[d]));
            }
            return sb.ToString();
        }

        /// <summary>
        /// Works one chip out at the time now: reads its pins, moves its stored bits by the
        /// clock, set, clear and at-once rules, and schedules every output that changes.
        /// </summary>
        private void Evaluate(int ci)
        {
            SimChip c = _chips[ci];
            int pc = c.PinKeys.Length;
            for (int p = 0; p < pc; p++)
            {
                int n = c.PinNet[p];
                byte v = n < 0 ? (byte)2 : _nets[n].Value;
                // a floating input and an open connection read X, never a quiet level
                if (v == 3 || c.PinOpen[p])
                    v = 2;
                c.Slots[p] = v;
            }
            if (c.Bits.Length > 0)
                StoredBits(ci, c);
            if (c.Memory != null)
                Memory(c, c.Memory);
            for (int i = 0; i < c.Outs.Length; i++)
                Output(c, c.Outs[i]);
            // setup, hold and pulse widths are lengths of time: not checked in logic-only mode
            if (c.Limits.Length > 0 && c.Started && Mode == SimMode.Delays)
                CheckLimits(c);
            for (int p = 0; p < pc; p++)
                c.PrevPins[p] = c.Slots[p];
            c.Started = true;
        }

        // a RAM: the write first (while or when the condition holds), then the addressed word into the word slots.
        // An address bit that is X makes every word it could mean a candidate: a write leaves a cell only where
        // the value written is the same, a read gives a bit only where all candidates agree. A write that may or
        // may not happen (its condition X) acts the same way
        private static void Memory(SimChip c, SimMemory m)
        {
            byte w = m.WriteWhen!.Run(c.Slots);
            byte prev = m.PrevWrite;
            m.PrevWrite = w;
            bool write, sure;
            if (m.Level)
            {
                write = w != 0;
                sure = w == 1;
            }
            else
            {
                // as the condition goes from 0 to 1; from or to X it may have
                sure = prev == 0 && w == 1;
                write = sure || (prev != 1 && w != 0);
            }
            if (write)
            {
                for (int word = 0; word < m.Words; word++)
                {
                    if (!Matches(c.Slots, m.WriteAddress, word, out bool exact))
                        continue;
                    for (int bit = 0; bit < m.Width; bit++)
                    {
                        byte d = c.Slots[m.DataIn[bit]];
                        int cell = (word * m.Width) + bit;
                        m.Cells[cell] = exact && sure ? d : (m.Cells[cell] == d ? d : (byte)2);
                    }
                }
            }
            for (int bit = 0; bit < m.Width; bit++)
            {
                byte v = 255;
                for (int word = 0; word < m.Words && v != 2; word++)
                {
                    if (!Matches(c.Slots, m.Address, word, out _))
                        continue;
                    byte cell = m.Cells[(word * m.Width) + bit];
                    v = v == 255 ? cell : (v == cell ? v : (byte)2);
                }
                c.Slots[m.FirstSlot + bit] = v == 255 ? (byte)2 : v;
            }
        }

        // whether an address (least significant bit first) can mean this word; exact when no bit is X
        private static bool Matches(byte[] slots, int[] address, int word, out bool exact)
        {
            exact = true;
            for (int i = 0; i < address.Length; i++)
            {
                byte a = slots[address[i]];
                if (a > 1)
                {
                    exact = false;
                    continue;
                }
                if (a != ((word >> i) & 1))
                    return false;
            }
            return true;
        }

        private void StoredBits(int ci, SimChip c)
        {
            int pc = c.PinKeys.Length;
            int nb = c.Bits.Length;
            Span<byte> next = nb <= 64 ? stackalloc byte[64] : new byte[nb];
            Span<byte> clock = nb <= 64 ? stackalloc byte[64] : new byte[nb];
            // a ripple stage clocked by the chip's own bits fires in a later pass; 64 is far more
            // passes than any catalogue chip has stages
            for (int pass = 0; pass < 64; pass++)
            {
                bool changed = false;
                for (int i = 0; i < nb; i++)
                {
                    SimBit bit = c.Bits[i];
                    byte old = c.Slots[pc + i];
                    byte now = bit.ClockWhen != null ? bit.ClockWhen.Run(c.Slots) : bit.ClockSlot >= 0 ? c.Slots[bit.ClockSlot] : (byte)2;
                    clock[i] = now;
                    byte fires = bit.Edge switch
                    {
                        0 => Edge(bit.PrevClock, now, 0, 1),
                        1 => Edge(bit.PrevClock, now, 1, 0),
                        2 => now,
                        3 => now == 2 ? (byte)2 : (byte)(1 - now),
                        _ => 0,
                    };
                    next[i] = bit.OneShot ? OneShot(ci, c, i, bit, old, fires) : Clocked(c, bit, old, fires);
                }
                for (int i = 0; i < nb; i++)
                {
                    c.Bits[i].PrevClock = clock[i];
                    if (c.Slots[pc + i] != next[i])
                    {
                        c.Slots[pc + i] = next[i];
                        changed = true;
                    }
                }
                if (!changed || !c.ClockReadsStored)
                    return;
            }
            throw new InvalidOperationException("Chip " + c.Ref + ": its stored bits do not settle.");
        }

        private static byte Clocked(SimChip c, SimBit bit, byte old, byte fires)
        {
            byte v = old;
            if (bit.Next != null)
            {
                if (fires == 1)
                {
                    v = bit.Next.Run(c.Slots);
                }
                else if (fires == 2)
                {
                    // the edge may or may not have come: the bit is known only if both agree
                    byte nv = bit.Next.Run(c.Slots);
                    v = nv == old ? old : (byte)2;
                }
            }
            byte set = bit.SetSlot < 0 ? (byte)0 : Acting(c.Slots[bit.SetSlot], bit.SetLow);
            byte clear = bit.ClearSlot < 0 ? (byte)0 : Acting(c.Slots[bit.ClearSlot], bit.ClearLow);
            if (set == 1 && clear == 1)
                return bit.BothRule == 1 ? (byte)1 : bit.BothRule == 2 ? (byte)0 : (byte)2;
            if (set == 1)
                v = clear == 2 ? (byte)2 : (byte)1;
            else if (clear == 1)
                v = set == 2 ? (byte)2 : (byte)0;
            else if (set == 2 || clear == 2)
                v = set == 2 && clear == 2 ? (byte)2 : set == 2 ? (v == 1 ? v : (byte)2) : (v == 0 ? v : (byte)2);
            for (int k = 0; k < bit.AsyncWhen.Length; k++)
            {
                byte when = bit.AsyncWhen[k].Run(c.Slots);
                if (when == 1)
                    return bit.AsyncValue[k].Run(c.Slots);
                if (when == 2)
                {
                    byte av = bit.AsyncValue[k].Run(c.Slots);
                    return av == v ? v : (byte)2;
                }
            }
            return v;
        }

        private byte OneShot(int ci, SimChip c, int i, SimBit bit, byte old, byte fires)
        {
            byte clear = bit.ClearSlot < 0 ? (byte)0 : Acting(c.Slots[bit.ClearSlot], bit.ClearLow);
            if (clear == 1)
            {
                bit.Gen++;
                return 0;
            }
            if (clear == 2)
            {
                bit.Gen++;
                return old == 0 ? (byte)0 : (byte)2;
            }
            // a retrigger within the lockout after the trigger that started the pulse is ignored
            // and the pulse keeps its length (SN54122 datasheet page 2, note to Figure 1)
            bool locked = old == 1 && bit.LockoutPs > 0 && bit.TriggerPs >= 0 && NowPs - bit.TriggerPs < bit.LockoutPs;
            if (fires == 1)
            {
                if (old == 1 && (!bit.Retrigger || locked))
                    return 1;
                if (old != 1)
                    bit.TriggerPs = NowPs;
                bit.Gen++;
                if (bit.PulsePs < 0)
                    return 2;
                _queue.Push(new SimEvent { Time = NowPs + bit.PulsePs, Kind = 1, Index = ci, Bit = i, Gen = bit.Gen });
                return 1;
            }
            if (fires == 2)
            {
                if (old == 1 && (!bit.Retrigger || locked))
                    return 1;
                bit.Gen++;
                return 2;
            }
            return old;
        }

        private void Output(SimChip c, SimOut o)
        {
            byte d;
            if (o.Type == NoModel)
            {
                d = 2;
            }
            else
            {
                byte on = 1;
                for (int k = 0; k < o.EnableSlots.Length; k++)
                    on = And(on, Acting(c.Slots[o.EnableSlots[k]], o.EnableLow[k]));
                if (o.EnableWhen != null)
                    on = And(on, o.EnableWhen.Run(c.Slots));
                byte v = o.Formula!.Run(c.Slots);
                if (on == 0)
                    d = o.Disabled;
                else if (on == 2)
                    d = o.Disabled == v ? v : (byte)2;
                else
                    d = v;
                // an open collector lets go for a 1, an open emitter for a 0; the driver keeps
                // the formula value, and the line resolution reads it by the driver kind
            }
            int dr = o.Driver;
            if (d == _driverTarget[dr])
                return;
            if (o.Transport)
            {
                // transport delay: every change is kept, none replaces an earlier one
                byte before = _driverTarget[dr];
                _driverTarget[dr] = d;
                _queue.Push(new SimEvent { Time = NowPs + Delay(c, o, before, d), Kind = 0, Index = dr, Value = d, Gen = _driverGen[dr] });
                return;
            }
            _driverGen[dr]++;
            _driverTarget[dr] = d;
            if (d == _driverValue[dr])
                return;
            long delay = Delay(c, o, _driverValue[dr], d);
            _queue.Push(new SimEvent { Time = NowPs + delay, Kind = 0, Index = dr, Value = d, Gen = _driverGen[dr] });
        }

        /// <summary>
        /// The delay of an output change: the largest typical delay (maximum when no typical is
        /// printed) of the chip file's timing entries whose exact pins (TimingPins) run from an
        /// input that changed (or any input) to this output (or any output) for this edge; 1 ns when none matches, named once in the notes.
        /// </summary>
        private long Delay(SimChip c, SimOut o, byte from, byte to)
        {
            // logic only: every gate at once; the change is handled in the next pass at this moment
            if (Mode == SimMode.LogicOnly)
                return 0;
            double best = -1;
            List<TimingArc> arcs = c.Arcs;
            for (int i = 0; i < arcs.Count; i++)
            {
                TimingArc a = arcs[i];
                if (!EdgeFits(a.Edge, from, to))
                    continue;
                // the exact pins of the entry (TimingPins); a loose entry has no paths and is not used
                List<TimingPath> paths = c.ArcPaths[i];
                for (int k = 0; k < paths.Count; k++)
                {
                    TimingPath path = paths[k];
                    if (path.To != o.Pin && path.To != -1)
                        continue;
                    bool fromFits = path.From == null;
                    int[]? fp = path.From;
                    // at the chip's first evaluation every input has just come to its level (there
                    // is no earlier level to compare with), so every input counts as changed
                    for (int p = 0; fp != null && p < fp.Length && !fromFits; p++)
                        fromFits = !c.Started || c.PrevPins[fp[p]] != c.Slots[fp[p]];
                    if (!fromFits)
                        continue;
                    double ns = a.Delay.Typ ?? a.Delay.Max ?? -1;
                    if (ns > best)
                        best = ns;
                }
            }
            if (best > 0)
                return Math.Max(1, (long)Math.Round(best * 1000));
            if (!o.UnitNoted)
            {
                o.UnitNoted = true;
                // a family part with no delays of its own is named once for the type at setup
                if (c.DelaysNotOwn.Length == 0)
                    _notes.Add("Unit delay 1 ns: no timing entry of " + c.Type + " names the changed input and output " + o.Key + " of " + c.Ref + " for this edge.");
            }
            return 1000;
        }

        private static bool EdgeFits(OutputEdge e, byte from, byte to)
        {
            // X to floating: one of the disable figures; floating to X: one of the enable figures
            if (from == 2 && to == 3)
                return e == OutputEdge.HighToFloat || e == OutputEdge.LowToFloat || e == OutputEdge.DrivenToFloat;
            if (from == 3 && to == 2)
                return e == OutputEdge.FloatToHigh || e == OutputEdge.FloatToLow || e == OutputEdge.FloatToDriven;
            if (from == 2 || to == 2)
            {
                // to or from X: either data edge, the larger delay is taken
                return e == OutputEdge.LowToHigh || e == OutputEdge.HighToLow;
            }
            return (from, to) switch
            {
                (0, 1) => e == OutputEdge.LowToHigh,
                (1, 0) => e == OutputEdge.HighToLow,
                (3, 1) => e == OutputEdge.FloatToHigh || e == OutputEdge.FloatToDriven,
                (3, 0) => e == OutputEdge.FloatToLow || e == OutputEdge.FloatToDriven,
                (1, 3) => e == OutputEdge.HighToFloat || e == OutputEdge.DrivenToFloat,
                (0, 3) => e == OutputEdge.LowToFloat || e == OutputEdge.DrivenToFloat,
                _ => false,
            };
        }

        private static byte Edge(byte was, byte now, byte from, byte to)
        {
            if (was == from && now == to)
                return 1;
            // with X on either side the edge may have come only if the old level could be the
            // edge's start and the new level its end; X staying X is no change that was seen
            bool canFrom = was == from || was == 2;
            bool canTo = now == to || now == 2;
            if (!canFrom || !canTo || (was == 2 && now == 2))
                return 0;
            return 2;
        }

        private static byte Acting(byte level, bool low) => level == 2 ? (byte)2 : low ? (byte)(1 - level) : level;

        private static byte And(byte a, byte b) => a == 0 || b == 0 ? (byte)0 : a == 1 && b == 1 ? (byte)1 : (byte)2;

        /// <summary>
        /// A connector pin named by the signal on it: P.RECEIVED DATA is the pin of connector P
        /// whose signal is RECEIVED DATA (the first such pin when the signal is on several).
        /// Anything else comes back as it was.
        /// </summary>
        /// <param name="target">
        /// A target as a script writes it.
        /// </param>
        /// <returns>
        /// The connector pin, or <paramref name="target"/>.
        /// </returns>
        public string PinByName(string target)
        {
            if (_externalByPin.ContainsKey(target) || _netByPin.ContainsKey(target) || _netByKey.ContainsKey(target))
                return target;
            string best = "";
            // a plain walk over the connector pin map
            foreach (KeyValuePair<string, int> kv in _externalByPin)
            {
                string at = kv.Key;
                int dot = at.LastIndexOf('.');
                string part = at.Substring(0, dot + 1);
                if (target.Length <= part.Length || !target.StartsWith(part, StringComparison.Ordinal))
                    continue;
                string name = target.Substring(part.Length);
                List<string> keys = _nets[_driverNet[kv.Value]].Keys;
                bool same = false;
                for (int k = 0; k < keys.Count && !same; k++)
                    same = keys[k] == name || (keys[k].Length == name.Length + 2 && keys[k].StartsWith(name, StringComparison.Ordinal) && keys[k][name.Length] == '_');
                if (same && (best.Length == 0 || string.CompareOrdinal(at, best) < 0))
                    best = at;
            }
            return best.Length > 0 ? best : target;
        }

        private int NetIndex(string target)
        {
            if (_netByKey.TryGetValue(target, out int n))
                return n;
            // a plain name only one signal has
            int found = -1;
            int count = 0;
            for (int i = 0; i < _nets.Length; i++)
            {
                List<string> keys = _nets[i].Keys;
                for (int k = 0; k < keys.Count; k++)
                {
                    string key = keys[k];
                    bool same = key == target || (key.Length == target.Length + 2 && key.StartsWith(target, StringComparison.Ordinal) && key[target.Length] == '_');
                    if (same && found != i)
                    {
                        found = i;
                        count++;
                    }
                }
            }
            if (count == 1)
                return found;
            if (count > 1)
                throw new ArgumentException("More than one signal is called " + target + "; write NAME_0 or NAME_1.", nameof(target));
            throw new ArgumentException("No connector pin or signal " + target + " on the sheet.", nameof(target));
        }
    }
}
