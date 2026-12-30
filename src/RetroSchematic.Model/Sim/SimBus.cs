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
    /// The machine bus a simulated card sits on: which bus catalogue signal is on which of the
    /// sheet's backplane pins, the line groups (BD0-BD15 as BD, BA0-BA17 as BA), and the steps
    /// that drive them: a whole group in one step, a strobe, a group read as a number.
    /// </summary>
    /// <remarks>
    /// <para>
    /// Everything comes from the bus catalogue (catalog/signals): the pins, the names, the
    /// active level of each line. A group is every signal whose name is the group name and a
    /// bit number. On an active-low line a 1 bit is a low line.
    /// </para>
    /// </remarks>
    public sealed class SimBus
    {
        // catalogue signal name -> the sheet's connector pins it is on
        private readonly Dictionary<string, List<string>> _pins = new(StringComparer.OrdinalIgnoreCase);
        // group name -> its signals by bit number (null where the catalogue has no such bit)
        private readonly Dictionary<string, BusSignal?[]> _groups = new(StringComparer.OrdinalIgnoreCase);
        private readonly List<string> _groupNames = new();

        /// <summary>
        /// Matches the catalogue against the sheet's connector pins.
        /// </summary>
        /// <param name="catalog">
        /// The bus catalogue.
        /// </param>
        /// <param name="connectorPins">
        /// Every connector pin the sheet has (P.11, P.C.a3).
        /// </param>
        public SimBus(BusCatalog catalog, List<string> connectorPins)
        {
            Catalog = catalog;
            for (int i = 0; i < connectorPins.Count; i++)
            {
                string at = connectorPins[i];
                int dot = at.LastIndexOf('.');
                if (dot <= 0)
                    continue;
                string part = at.Substring(0, dot);
                if (!ConnectorPins.IsConnector(part) || ConnectorPins.Kind(part) != 'P')
                    continue;
                if (!ConnectorPins.TryParsePin(at.AsSpan(dot + 1), out int key))
                    continue;
                BusSignal? s = catalog.ByPin(ConnectorPins.Letter(part), key);
                if (s == null)
                    continue;
                if (!_pins.TryGetValue(s.Name, out List<string>? list))
                {
                    list = new List<string>();
                    _pins[s.Name] = list;
                }
                list.Add(at);
            }
            OnCardCount = _pins.Count;
            for (int i = 0; i < catalog.Signals.Count; i++)
            {
                BusSignal s = catalog.Signals[i];
                if (s.Group == "power")
                    continue;
                int end = s.Name.Length;
                int start = end;
                while (start > 0 && char.IsAsciiDigit(s.Name[start - 1]))
                    start--;
                if (start == end || start == 0 || !char.IsAsciiLetter(s.Name[start - 1]))
                    continue;
                for (int k = 0; k < start; k++)
                {
                    if (!char.IsAsciiLetter(s.Name[k]))
                        start = -1;
                    if (start < 0)
                        break;
                }
                if (start < 0)
                    continue;
                string group = s.Name.Substring(0, start);
                int bit = int.Parse(s.Name.AsSpan(start), NumberStyles.None, CultureInfo.InvariantCulture);
                if (bit > 62)
                    continue;
                if (!_groups.TryGetValue(group, out BusSignal?[]? bits))
                {
                    bits = Array.Empty<BusSignal?>();
                    _groupNames.Add(group);
                }
                if (bits.Length <= bit)
                    Array.Resize(ref bits, bit + 1);
                bits[bit] = s;
                _groups[group] = bits;
            }
            // a group needs two lines at least; a lone numbered name (BFQ1 alone) is not one
            for (int i = _groupNames.Count - 1; i >= 0; i--)
            {
                BusSignal?[] bits = _groups[_groupNames[i]];
                int count = 0;
                for (int k = 0; k < bits.Length; k++)
                {
                    if (bits[k] != null)
                        count++;
                }
                if (count < 2)
                {
                    _groups.Remove(_groupNames[i]);
                    _groupNames.RemoveAt(i);
                }
            }
        }

        /// <summary>
        /// The bus catalogue.
        /// </summary>
        public BusCatalog Catalog { get; }

        /// <summary>
        /// The bus.
        /// </summary>
        public MachineBus Machine => Catalog.Bus;

        /// <summary>
        /// How many catalogue signals are on the card's backplane pins.
        /// </summary>
        public int OnCardCount { get; }

        /// <summary>
        /// The line groups, in catalogue order (BA, BD on NORD-10; BD, PA on ND-100).
        /// </summary>
        public IReadOnlyList<string> GroupNames => _groupNames;

        /// <summary>
        /// The bus in words, as the ND documents write it.
        /// </summary>
        /// <param name="bus">
        /// The bus.
        /// </param>
        /// <returns>
        /// NORD-10, ND-100, ND-500 or unknown.
        /// </returns>
        public static string BusWord(MachineBus bus) => bus switch
        {
            MachineBus.Nord10 => "NORD-10",
            MachineBus.Nd100 => "ND-100",
            MachineBus.Nd500 => "ND-500",
            _ => "unknown",
        };

        /// <summary>
        /// Reads a bus name: nd-100 (also ND-110, ND-120, NORD-100), nord-10 or nd-500.
        /// </summary>
        /// <param name="text">
        /// The name.
        /// </param>
        /// <param name="bus">
        /// The bus.
        /// </param>
        /// <returns>
        /// True when it is one of the three.
        /// </returns>
        public static bool TryParseBus(string text, out MachineBus bus)
        {
            string t = text.Trim().ToLowerInvariant().Replace("_", "-", StringComparison.Ordinal);
            if (t == "nord-10" || t == "nord10")
            {
                bus = MachineBus.Nord10;
                return true;
            }
            if (t == "nd-100" || t == "nd100" || t == "nord-100" || t == "nd-110" || t == "nd-120")
            {
                bus = MachineBus.Nd100;
                return true;
            }
            if (t == "nd-500" || t == "nd500")
            {
                bus = MachineBus.Nd500;
                return true;
            }
            bus = MachineBus.Unknown;
            return false;
        }

        /// <summary>
        /// Reads a number: 0x1234 (hex), 0o40 (octal), 0b101 (binary) or 1234 (decimal).
        /// </summary>
        /// <param name="text">
        /// The text.
        /// </param>
        /// <param name="value">
        /// The number.
        /// </param>
        /// <returns>
        /// True when it is a number of one of those forms, 0 or more.
        /// </returns>
        public static bool TryParseNumber(string text, out long value)
        {
            value = 0;
            string t = text.Trim().Replace("_", "", StringComparison.Ordinal);
            int radix = 10;
            if (t.Length > 2 && t[0] == '0' && (t[1] == 'x' || t[1] == 'X'))
                radix = 16;
            else if (t.Length > 2 && t[0] == '0' && (t[1] == 'o' || t[1] == 'O'))
                radix = 8;
            else if (t.Length > 2 && t[0] == '0' && (t[1] == 'b' || t[1] == 'B'))
                radix = 2;
            int from = radix == 10 ? 0 : 2;
            if (t.Length <= from)
                return false;
            long v = 0;
            for (int i = from; i < t.Length; i++)
            {
                int d = char.IsAsciiDigit(t[i]) ? t[i] - '0' : char.IsAsciiHexDigitLower(t[i]) ? t[i] - 'a' + 10 : char.IsAsciiHexDigitUpper(t[i]) ? t[i] - 'A' + 10 : 99;
                if (d >= radix || v > (long.MaxValue >> 4))
                    return false;
                v = v * radix + d;
            }
            value = v;
            return true;
        }

        /// <summary>
        /// A number in octal (as ND writes it) and hex: 0o2215 (0x48D).
        /// </summary>
        /// <param name="value">
        /// The number.
        /// </param>
        /// <returns>
        /// The text.
        /// </returns>
        public static string NumberText(long value)
            => "0o" + Convert.ToString(value, 8) + " (0x" + value.ToString("X", CultureInfo.InvariantCulture) + ")";

        /// <summary>
        /// True when the name is a line group of this bus (BD, BA).
        /// </summary>
        /// <param name="name">
        /// The name.
        /// </param>
        /// <returns>
        /// True for a group.
        /// </returns>
        public bool IsGroup(string name) => _groups.ContainsKey(name);

        /// <summary>
        /// The catalogue signal of a name (the bus name or a card name, BIOXE or IOXE), or null.
        /// </summary>
        /// <param name="name">
        /// The name, without a level mark.
        /// </param>
        /// <returns>
        /// The signal, or null.
        /// </returns>
        public BusSignal? Signal(string name) => Catalog.ByName(name);

        /// <summary>
        /// The card's backplane pins a bus signal is on; empty when the card does not have it.
        /// </summary>
        /// <param name="signal">
        /// The catalogue signal.
        /// </param>
        /// <returns>
        /// The pins (P.11, P.C.c19).
        /// </returns>
        public IReadOnlyList<string> PinsOf(BusSignal signal)
            => _pins.TryGetValue(signal.Name, out List<string>? list) ? list : Array.Empty<string>();

        /// <summary>
        /// The card's pin for a bus signal name when the bus has the signal and the card has it
        /// on a backplane pin; otherwise the name as it was.
        /// </summary>
        /// <param name="name">
        /// A bus signal name, a card name, or anything else.
        /// </param>
        /// <returns>
        /// The first backplane pin, or <paramref name="name"/>.
        /// </returns>
        public string PinOrName(string name)
        {
            BusSignal? s = Signal(name);
            if (s == null)
                return name;
            IReadOnlyList<string> pins = PinsOf(s);
            return pins.Count > 0 ? pins[0] : name;
        }

        /// <summary>
        /// Drives every line of a group from a number (a 1 bit is the line's active level), or
        /// lets every line go (Z), or drives every line X.
        /// </summary>
        /// <param name="sim">
        /// The simulation.
        /// </param>
        /// <param name="group">
        /// The group (BD, BA).
        /// </param>
        /// <param name="valueText">
        /// A number (0x1234, 0o40, 0b101, 1234), Z or X.
        /// </param>
        /// <returns>
        /// What was set, in words.
        /// </returns>
        /// <exception cref="ArgumentException">
        /// Not a group, not a value, or a 1 bit on a line the card does not have.
        /// </exception>
        public string SetGroup(LogicSim sim, string group, string valueText)
        {
            BusSignal?[] bits = Group(group);
            bool all = valueText.Equals("Z", StringComparison.OrdinalIgnoreCase) || valueText.Equals("X", StringComparison.OrdinalIgnoreCase);
            long value = 0;
            if (!all && !TryParseNumber(valueText, out value))
                throw new ArgumentException(valueText + " is not a number (0x1234, 0o40, 0b101, 1234), Z or X.");
            if (!all && bits.Length < 63 && (value >> bits.Length) != 0)
                throw new ArgumentException(group + " has bits 0 to " + (bits.Length - 1).ToString(CultureInfo.InvariantCulture) + "; " + valueText + " does not fit.");
            int driven = 0;
            StringBuilder missing = new();
            for (int b = 0; b < bits.Length; b++)
            {
                bool one = !all && ((value >> b) & 1) == 1;
                BusSignal? s = bits[b];
                if (s == null)
                {
                    if (one)
                        throw new ArgumentException("the " + BusWord(Machine) + " bus has no line " + group + b.ToString(CultureInfo.InvariantCulture) + " for bit " + b.ToString(CultureInfo.InvariantCulture) + ".");
                    continue;
                }
                IReadOnlyList<string> pins = PinsOf(s);
                if (pins.Count == 0)
                {
                    if (one)
                        throw new ArgumentException("bit " + b.ToString(CultureInfo.InvariantCulture) + " is 1, but this card has no pin for " + s.Name + ".");
                    if (missing.Length > 0)
                        missing.Append(", ");
                    missing.Append(s.Name);
                    continue;
                }
                SimValue line = all ? (valueText.Equals("Z", StringComparison.OrdinalIgnoreCase) ? SimValue.NotDriven : SimValue.Unknown) : Level(s, one);
                for (int k = 0; k < pins.Count; k++)
                    sim.Set(pins[k], line);
                driven++;
            }
            string said = all
                ? group + ": " + driven.ToString(CultureInfo.InvariantCulture) + " lines " + (valueText.Equals("Z", StringComparison.OrdinalIgnoreCase) ? "let go (Z)" : "driven X")
                : group + " = " + NumberText(value) + " on " + driven.ToString(CultureInfo.InvariantCulture) + " lines";
            if (missing.Length > 0)
                said += "; not on this card: " + missing;
            return said + ".";
        }

        /// <summary>
        /// Reads a group as a number: each line's level turned into a bit by its active level,
        /// with the bits that are X or Z named.
        /// </summary>
        /// <param name="sim">
        /// The simulation.
        /// </param>
        /// <param name="group">
        /// The group (BD, BA).
        /// </param>
        /// <returns>
        /// The value.
        /// </returns>
        /// <exception cref="ArgumentException">
        /// Not a group.
        /// </exception>
        public SimBusValue ReadGroup(LogicSim sim, string group)
        {
            BusSignal?[] bits = Group(group);
            long value = 0;
            long x = 0;
            long z = 0;
            long absent = 0;
            for (int b = 0; b < bits.Length; b++)
            {
                BusSignal? s = bits[b];
                if (s == null)
                    continue;
                IReadOnlyList<string> pins = PinsOf(s);
                if (pins.Count == 0)
                {
                    absent |= 1L << b;
                    continue;
                }
                SimValue v = sim.Read(pins[0]);
                if (v == SimValue.Unknown)
                    x |= 1L << b;
                else if (v == SimValue.NotDriven)
                    z |= 1L << b;
                else if ((v == SimValue.Low) == IsActiveLow(s))
                    value |= 1L << b;
            }
            return new SimBusValue(group, bits.Length, value, x, z, absent);
        }

        /// <summary>
        /// Every backplane pin of the card that carries a line of a group.
        /// </summary>
        /// <param name="group">
        /// The group (BD, BA).
        /// </param>
        /// <returns>
        /// The pins, in bit order.
        /// </returns>
        /// <exception cref="ArgumentException">
        /// Not a group.
        /// </exception>
        public List<string> GroupPins(string group)
        {
            BusSignal?[] bits = Group(group);
            List<string> all = new();
            for (int b = 0; b < bits.Length; b++)
            {
                if (bits[b] == null)
                    continue;
                IReadOnlyList<string> pins = PinsOf(bits[b]!);
                for (int k = 0; k < pins.Count; k++)
                    all.Add(pins[k]);
            }
            return all;
        }

        /// <summary>
        /// Drives one bus signal to a line level on every pin the card has it on.
        /// </summary>
        /// <param name="sim">
        /// The simulation.
        /// </param>
        /// <param name="name">
        /// The signal (bus name or card name).
        /// </param>
        /// <param name="line">
        /// The line level.
        /// </param>
        /// <returns>
        /// What was set.
        /// </returns>
        /// <exception cref="ArgumentException">
        /// The bus has no such signal, or the card does not have it.
        /// </exception>
        public string SetSignal(LogicSim sim, string name, SimValue line)
        {
            BusSignal s = OnCard(name);
            IReadOnlyList<string> pins = PinsOf(s);
            for (int k = 0; k < pins.Count; k++)
                sim.Set(pins[k], line);
            return s.Name + " (" + string.Join(", ", pins) + ") driven " + SimValues.Letter(line) + ".";
        }

        /// <summary>
        /// A strobe: drives a bus signal to its active level, runs the time given, then drives it
        /// to its not-active level.
        /// </summary>
        /// <param name="sim">
        /// The simulation.
        /// </param>
        /// <param name="name">
        /// The signal (bus name or card name).
        /// </param>
        /// <param name="ps">
        /// How long it is active, in picoseconds.
        /// </param>
        /// <returns>
        /// What was done.
        /// </returns>
        /// <exception cref="ArgumentException">
        /// The bus has no such signal, the card does not have it, or its active level is not known.
        /// </exception>
        public string Strobe(LogicSim sim, string name, long ps)
        {
            BusSignal s = OnCard(name);
            if (s.Active != "low" && s.Active != "high")
                throw new ArgumentException("the catalogue gives no active level for " + s.Name + ", so a strobe cannot be made.");
            IReadOnlyList<string> pins = PinsOf(s);
            SimValue on = Level(s, true);
            SimValue off = Level(s, false);
            for (int k = 0; k < pins.Count; k++)
                sim.Set(pins[k], on);
            sim.RunFor(ps);
            for (int k = 0; k < pins.Count; k++)
                sim.Set(pins[k], off);
            return s.Name + " active (" + SimValues.Letter(on) + ") for " + LogicSim.TimeText(ps) + ", then not active (" + SimValues.Letter(off) + ").";
        }

        /// <summary>
        /// The line level for a bit: on an active-low line a 1 bit is 0.
        /// </summary>
        /// <param name="signal">
        /// The signal.
        /// </param>
        /// <param name="one">
        /// The bit.
        /// </param>
        /// <returns>
        /// The level.
        /// </returns>
        public static SimValue Level(BusSignal signal, bool one) => one != IsActiveLow(signal) ? SimValue.High : SimValue.Low;

        private static bool IsActiveLow(BusSignal s) => s.Active == "low";

        private BusSignal OnCard(string name)
        {
            BusSignal? s = Signal(name);
            if (s == null)
                throw new ArgumentException("the " + BusWord(Machine) + " bus has no signal " + name + ".");
            if (PinsOf(s).Count == 0)
                throw new ArgumentException("this card has no pin for the bus signal " + s.Name + ".");
            return s;
        }

        private BusSignal?[] Group(string group)
        {
            if (!_groups.TryGetValue(group, out BusSignal?[]? bits))
                throw new ArgumentException("the " + BusWord(Machine) + " bus has no line group " + group + " (its groups: " + string.Join(", ", _groupNames) + ").");
            return bits;
        }
    }
}
