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
    public sealed partial class LogicSim
    {
        private readonly List<SimTimingFault> _timingFaults = new();
        private readonly List<string> _limitsNotChecked = new();
        // chip types whose unchecked limits are already listed
        private readonly HashSet<string> _limitsListed = new(StringComparer.Ordinal);

        /// <summary>
        /// Every setup, hold and pulse-width limit of the chip files that the run broke, in time
        /// order (catalog/chips/FORMAT.md, Timing limits). Not checked in logic-only mode, where
        /// there is no time between changes.
        /// </summary>
        public IReadOnlyList<SimTimingFault> TimingFaults => _timingFaults;

        /// <summary>
        /// The <c>timingLimits</c> entries of the sheet's chips that are not checked, one line each
        /// with the chip type and the reason (a kind the simulator does not check, no minimum, or
        /// pin words that name no exact pin).
        /// </summary>
        public IReadOnlyList<string> TimingLimitsNotChecked => _limitsNotChecked;

        // reads a chip's limits when it is built
        private void ReadLimits(SimChip c, ChipInfo info, string file)
        {
            List<string> notChecked = new();
            List<TimingLimitCheck> checks = ChipTimingLimits.Read(file, info.Revision, info.Pins, notChecked);
            c.Limits = checks.ToArray();
            c.LimitEdgePs = new long[checks.Count];
            c.LimitFallPs = new long[checks.Count];
            for (int i = 0; i < checks.Count; i++)
            {
                c.LimitEdgePs[i] = -1;
                c.LimitFallPs[i] = -1;
            }
            c.PinNumbers = new int[info.Pins.Count];
            for (int i = 0; i < info.Pins.Count; i++)
                c.PinNumbers[i] = info.Pins[i].Number;
            c.SincePs = new long[info.Pins.Count];
            for (int i = 0; i < c.SincePs.Length; i++)
                c.SincePs[i] = -1;
            if (notChecked.Count > 0 && !_limitsListed.Contains(c.Type))
            {
                _limitsListed.Add(c.Type);
                for (int i = 0; i < notChecked.Count; i++)
                    _limitsNotChecked.Add(c.Type + ": " + notChecked[i]);
            }
        }

        /// <summary>
        /// Checks a chip's limits at the time now, from its pin levels before (PrevPins) and now
        /// (Slots). Only a change from one known level to the other is a change that can be
        /// measured; a change to or from X makes the pin's time not known, and no fault is
        /// reported from it.
        /// </summary>
        private void CheckLimits(SimChip c)
        {
            int pc = c.PinKeys.Length;
            // pulse widths are measured before the pins' times move on
            for (int i = 0; i < c.Limits.Length; i++)
            {
                TimingLimitCheck l = c.Limits[i];
                if (l.Kind != TimingLimitKind.PulseWidthHigh && l.Kind != TimingLimitKind.PulseWidthLow)
                    continue;
                byte level = l.Kind == TimingLimitKind.PulseWidthHigh ? (byte)1 : (byte)0;
                byte was = c.PrevPins[l.Pin];
                byte now = c.Slots[l.Pin];
                if (was == level && now == 1 - level && c.SincePs[l.Pin] >= 0)
                    Limit(c, l, l.Pin, NowPs - c.SincePs[l.Pin]);
            }
            // clock period: from the last edge of the same direction (only changes between known
            // levels; a change to or from X forgets the last edge)
            for (int i = 0; i < c.Limits.Length; i++)
            {
                TimingLimitCheck l = c.Limits[i];
                if (l.Kind != TimingLimitKind.ClockPeriod)
                    continue;
                byte was = c.PrevPins[l.Pin];
                byte now = c.Slots[l.Pin];
                if (was == now)
                    continue;
                if (!KnownChange(was, now))
                {
                    c.LimitEdgePs[i] = -1;
                    c.LimitFallPs[i] = -1;
                    continue;
                }
                if (now == 1)
                {
                    if (c.LimitEdgePs[i] >= 0)
                        Limit(c, l, l.Pin, NowPs - c.LimitEdgePs[i]);
                    c.LimitEdgePs[i] = NowPs;
                }
                else
                {
                    if (c.LimitFallPs[i] >= 0)
                        Limit(c, l, l.Pin, NowPs - c.LimitFallPs[i]);
                    c.LimitFallPs[i] = NowPs;
                }
            }
            // hold: a data change after an edge, measured from the edge before this moment
            for (int i = 0; i < c.Limits.Length; i++)
            {
                TimingLimitCheck l = c.Limits[i];
                if (l.Kind != TimingLimitKind.Hold || c.LimitEdgePs[i] < 0 || c.LimitEdgePs[i] >= NowPs)
                    continue;
                if (KnownChange(c.PrevPins[l.Pin], c.Slots[l.Pin]))
                    Limit(c, l, l.Pin, NowPs - c.LimitEdgePs[i]);
            }
            for (int p = 0; p < pc; p++)
            {
                byte was = c.PrevPins[p];
                byte now = c.Slots[p];
                if (was == now)
                    continue;
                c.SincePs[p] = KnownChange(was, now) ? NowPs : -1;
            }
            // setup: at the edge, the time since the data last changed (0 when it changed now)
            for (int i = 0; i < c.Limits.Length; i++)
            {
                TimingLimitCheck l = c.Limits[i];
                if (l.Kind != TimingLimitKind.Setup && l.Kind != TimingLimitKind.Hold)
                    continue;
                byte from = l.RefRising ? (byte)0 : (byte)1;
                bool edge = c.PrevPins[l.RefPin] == from && c.Slots[l.RefPin] == 1 - from;
                if (!edge)
                    continue;
                if (l.Kind == TimingLimitKind.Hold)
                {
                    c.LimitEdgePs[i] = NowPs;
                    continue;
                }
                if (l.DataLevel >= 0 && c.Slots[l.Pin] != l.DataLevel)
                    continue;
                if (c.SincePs[l.Pin] >= 0)
                    Limit(c, l, l.Pin, NowPs - c.SincePs[l.Pin]);
            }
        }

        private static bool KnownChange(byte was, byte now) => was <= 1 && now <= 1 && was != now;

        private void Limit(SimChip c, TimingLimitCheck l, int pin, long measuredPs)
        {
            long minPs = (long)Math.Round(l.MinNs * 1000);
            if (measuredPs >= minPs)
                return;
            string at = c.Ref + "." + c.PinNumbers[pin].ToString(CultureInfo.InvariantCulture) + " (" + c.PinKeys[pin] + ")";
            _timingFaults.Add(new SimTimingFault(NowPs, c.Ref, c.Type, at, l.What, l.MinNs, measuredPs));
        }
    }
}
