//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// One electrical line in the simulator: one or more sheet signals joined by straps or
    /// closed switch levers, with everything that drives, pulls or reads it.
    /// </summary>
    internal sealed class SimNet
    {
        public readonly List<string> Keys = new();
        public readonly List<int> Drivers = new();
        public readonly List<int> Readers = new();
        public readonly List<string> WeakUp = new();
        public readonly List<string> WeakDown = new();
        public readonly List<string> WeakUnknown = new();
        public readonly List<string> StrictUnknown = new();
        public readonly List<string> Pins = new();

        /// <summary>
        /// -1 for a logic line; 0 or 1 for a supply at that level; 2 for a supply that is not
        /// a logic level (minus 12 V) or two different supplies joined.
        /// </summary>
        public int Supply = -1;

        public string SupplyText = "";

        /// <summary>
        /// 255 when not forced; else the value the script forces.
        /// </summary>
        public byte Forced = 255;

        public byte Value = 2;
        public bool Conflict;
        public bool Dirty;

        public string Key => Keys[0];
    }

    /// <summary>
    /// One stored bit of a chip, compiled.
    /// </summary>
    internal sealed class SimBit
    {
        public string Name = "";
        public bool OneShot;
        public SimProgram? Next;
        public int ClockSlot = -1;
        public SimProgram? ClockWhen;

        /// <summary>
        /// 0 rising, 1 falling, 2 level-high, 3 level-low, -1 no clock.
        /// </summary>
        public int Edge = -1;

        public int SetSlot = -1;
        public bool SetLow;
        public int ClearSlot = -1;
        public bool ClearLow;

        /// <summary>
        /// When set and clear act together: 0 the bit is X, 1 set wins, 2 clear wins.
        /// </summary>
        public int BothRule;

        public SimProgram[] AsyncWhen = System.Array.Empty<SimProgram>();
        public SimProgram[] AsyncValue = System.Array.Empty<SimProgram>();
        public bool Retrigger;

        /// <summary>
        /// The one-shot's pulse width in picoseconds, or -1 when it is not known.
        /// </summary>
        public long PulsePs = -1;
        // a retrigger sooner than this after the trigger that started the pulse is ignored; 0 when none
        public long LockoutPs;
        // when the trigger that started the running pulse came
        public long TriggerPs = -1;

        public string PulseWhy = "";
        public int Gen;
        public byte PrevClock = 2;
    }

    /// <summary>
    /// One output pin of a chip, compiled.
    /// </summary>
    internal sealed class SimOut
    {
        public int Pin;
        public string Key = "";
        public SimProgram? Formula;

        /// <summary>
        /// The driver kind, see <see cref="LogicSim"/> (totem-pole, open-collector, ...).
        /// </summary>
        public byte Type;

        /// <summary>
        /// True for a passive output (a delay line tap): every change of its value arrives after
        /// the delay, however short the pulse (transport delay); a gate output instead drops a
        /// change that a newer one replaces before it arrives (inertial delay).
        /// </summary>
        public bool Transport;

        public int[] EnableSlots = System.Array.Empty<int>();
        public bool[] EnableLow = System.Array.Empty<bool>();
        public SimProgram? EnableWhen;
        public byte Disabled = 3;
        public int Driver = -1;
        public bool UnitNoted;
    }

    /// <summary>
    /// The words of a RAM (a chip file's memory with a write rule): written while, or when, its write
    /// condition holds, read by its output formulas as Name1..NameN of the addressed word.
    /// </summary>
    internal sealed class SimMemory
    {
        public int Words;
        public int Width;
        // the slots of the read address, the write address (the same unless the chip has its own), the data in
        public int[] Address = System.Array.Empty<int>();
        public int[] WriteAddress = System.Array.Empty<int>();
        public int[] DataIn = System.Array.Empty<int>();
        public SimProgram? WriteWhen;
        // true: written while the condition is 1 (level-high); false: written as it goes from 0 to 1 (rising)
        public bool Level;
        public byte PrevWrite = 2;
        // the slot of word bit 1; bits 1..Width follow it
        public int FirstSlot;
        // Words x Width values, 0, 1 or 2 (X); every word starts at X, as a RAM's contents are not known at power-on
        public byte[] Cells = System.Array.Empty<byte>();
    }

    /// <summary>
    /// One chip on the sheet, with its pins, value slots, stored bits and outputs.
    /// </summary>
    internal sealed class SimChip
    {
        public string Ref = "";
        public string Type = "";
        public string[] PinKeys = System.Array.Empty<string>();
        public string[] PinRoles = System.Array.Empty<string>();
        public int[] PinNet = System.Array.Empty<int>();
        public bool[] PinOpen = System.Array.Empty<bool>();
        public byte[] Slots = System.Array.Empty<byte>();
        public byte[] PrevPins = System.Array.Empty<byte>();
        public SimBit[] Bits = System.Array.Empty<SimBit>();
        public SimMemory? Memory;
        public SimOut[] Outs = System.Array.Empty<SimOut>();
        public List<TimingArc> Arcs = new();
        // the pins each entry of Arcs stands for (TimingPins.Resolve); empty for a loose entry
        public List<TimingPath>[] ArcPaths = System.Array.Empty<List<TimingPath>>();
        public readonly List<string> Unknowns = new();
        // empty, or why the chip has no delays of its own (a family part read from another
        // family's file, BUGS.md B25)
        public string DelaysNotOwn = "";
        public bool ClockReadsStored;
        public bool Dirty;
        public bool Started;
        // the chip file's setup, hold and pulse-width limits, resolved to pins (LogicSim.Limits.cs)
        public TimingLimitCheck[] Limits = System.Array.Empty<TimingLimitCheck>();
        // per limit: the time of the last reference edge (hold), or of the last rising edge (clock
        // period), -1 when none yet
        public long[] LimitEdgePs = System.Array.Empty<long>();
        // per limit: the time of the last falling edge (clock period), -1 when none yet
        public long[] LimitFallPs = System.Array.Empty<long>();
        // per pin: since when it holds its level after a change from the other known level, -1 when not known
        public long[] SincePs = System.Array.Empty<long>();
        // per pin: the package pin number
        public int[] PinNumbers = System.Array.Empty<int>();
    }
}
