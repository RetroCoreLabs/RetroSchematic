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
    /// <summary>
    /// The event-driven logic simulator of a sheet (PLAN.md section 9). It runs the chip files'
    /// behaviour data: output formulas, clocked stored bits, set and clear pins, at-once rules,
    /// three-state enables, open-collector lines pulled up by the sheet's resistors, and
    /// one-shots timed from the sheet's resistor and capacitor. Every line has one of four
    /// values: 0, 1, X (not known) and Z (not driven).
    /// </summary>
    /// <remarks>
    /// <para>
    /// The rules it follows, also given by <see cref="ModelChoices"/> in every result:
    /// an open connection, a part with no chip file or no behaviour, a memory, an analog
    /// condition, a floating input and two drivers fighting all give X, never a quiet 0.
    /// </para>
    /// <para>
    /// Time is kept in picoseconds. A chip output changes after the datasheet's typical delay
    /// from the chip file's timing list (the maximum when no typical is printed), for the input
    /// that changed and the output's edge; when no entry names that input and output, a 1 ns
    /// unit delay is used and named in <see cref="Notes"/>.
    /// </para>
    /// </remarks>
    public sealed partial class LogicSim
    {
        /// <summary>
        /// The rules of the model, written into every result.
        /// </summary>
        public const string ModelChoices =
            "Model: values 0, 1, X (not known), Z (not driven). "
            + "Delays: the chip file's typical delay for the input that changed and the output edge (maximum when no typical is printed); 1 ns unit delay where no entry matches (named in the notes). "
            + "An output that changes again before its delay is up takes only the newest value (inertial). "
            + "Setup, hold and pulse-width limits of the chip files (timingLimits) are checked in delay mode and each one broken is reported; a change to or from X is not measured. "
            + "Part with no chip file, no behaviour, a memory (contents not known) or an analog condition: X, named. "
            + "A pin whose connection is open, an input that floats (Z), a resistor between two logic lines, a diode: X. "
            + "Pull-up resistor (to a high supply) makes a let-go line 1; open-collector lines are wired AND. "
            + "Two drivers on one line with 0 and 1: X, reported as a conflict. "
            + "A capacitor carries no logic level; it only times one-shots. "
            + "Switch lever on = contact closed (joins its two pins); a lever whose position is not known: X on its lines. "
            + "A stored bit starts as X; an edge to or from X gives X unless the new value is the same. "
            + "A ripple stage inside a chip (clock made from its own stored bits) takes no time of its own. "
            + "Connector pins are not driven (Z) until the script sets them.";

        /// <summary>
        /// The rule of logic-only mode, written into the notes of every logic-only run.
        /// </summary>
        public const string LogicOnlyRule =
            "Mode: logic only. Every gate switches at once; a change runs through the logic in order at the same moment, with no delays. "
            + "Races between paths are not shown. One-shots and delay lines are lengths of time: they give X and say they need delay mode.";

        // the most passes at one moment in logic-only mode before the run is called unsettled
        // settings file, sim.maxPassesAtOneMoment (default 100000)
        private static int MaxPassesAtOneMoment => ToolSettings.Current.SimMaxPassesAtOneMoment;

        // driver kinds
        internal const byte TotemPole = 0;
        internal const byte OpenCollector = 1;
        internal const byte OpenEmitter = 2;
        internal const byte ThreeState = 3;
        internal const byte External = 4;
        internal const byte NoModel = 5;

        private readonly Netlist _sheet;
        private readonly ChipCatalog? _catalog;
        private readonly Dictionary<string, bool?> _levers = new(StringComparer.Ordinal);
        private readonly Dictionary<string, bool> _conditions = new(StringComparer.Ordinal);
        private readonly SimEventQueue _queue = new();
        private readonly List<string> _notes = new();
        // chip types whose loose timing entry is already named in the notes
        private readonly HashSet<string> _looseNoted = new();
        private readonly List<SimConflict> _conflicts = new();
        private readonly List<SimChange> _changes = new();

        private SimNet[] _nets = Array.Empty<SimNet>();
        private SimChip[] _chips = Array.Empty<SimChip>();
        private int[] _driverNet = Array.Empty<int>();
        private byte[] _driverType = Array.Empty<byte>();
        private byte[] _driverValue = Array.Empty<byte>();
        private byte[] _driverTarget = Array.Empty<byte>();
        private int[] _driverGen = Array.Empty<int>();
        private int[] _driverChip = Array.Empty<int>();
        private string[] _driverName = Array.Empty<string>();
        private int[] _dirtyNets = Array.Empty<int>();
        private int _dirtyNetCount;
        private int[] _dirtyChips = Array.Empty<int>();
        private int _dirtyChipCount;
        private Dictionary<string, int> _netByKey = new(StringComparer.Ordinal);
        private Dictionary<string, int> _netByPin = new(StringComparer.Ordinal);
        private Dictionary<string, int> _externalByPin = new(StringComparer.Ordinal);
        private Dictionary<string, int> _chipByRef = new(StringComparer.Ordinal);

        /// <summary>
        /// Builds the simulation of a sheet and starts it (time 0, every chip worked out once).
        /// A sheet with blocks is flattened first.
        /// </summary>
        /// <param name="sheet">
        /// The sheet. It is read, never changed.
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue, or null (every chip then has no model).
        /// </param>
        public LogicSim(Netlist sheet, ChipCatalog? catalog)
            : this(sheet, catalog, SimMode.Delays)
        {
        }

        /// <summary>
        /// Builds the simulation of a sheet in a mode and starts it.
        /// </summary>
        /// <param name="sheet">
        /// The sheet. It is read, never changed.
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue, or null (every chip then has no model).
        /// </param>
        /// <param name="mode">
        /// With delays, or logic only (every gate at once).
        /// </param>
        public LogicSim(Netlist sheet, ChipCatalog? catalog, SimMode mode)
        {
            _sheet = sheet;
            _catalog = catalog;
            Mode = mode;
            Reset();
        }

        /// <summary>
        /// With delays, or logic only. Change it with <see cref="SetMode"/>.
        /// </summary>
        public SimMode Mode { get; private set; }

        /// <summary>
        /// The bus chosen with <see cref="ChooseBus(MachineBus)"/>, or null when none is.
        /// </summary>
        public SimBus? Bus { get; private set; }

        /// <summary>
        /// The sheet simulated.
        /// </summary>
        public Netlist Sheet => _sheet;

        /// <summary>
        /// The time now, in picoseconds from the start.
        /// </summary>
        public long NowPs { get; private set; }

        /// <summary>
        /// What the model could not run and what it chose, one line each: parts with no model,
        /// unit delays, one-shot widths.
        /// </summary>
        public IReadOnlyList<string> Notes => _notes;

        /// <summary>
        /// Every time two drivers fought on one line.
        /// </summary>
        public IReadOnlyList<SimConflict> Conflicts => _conflicts;

        /// <summary>
        /// Every change of a line's value, in time order.
        /// </summary>
        public IReadOnlyList<SimChange> Changes => _changes;

        /// <summary>
        /// Starts again from time 0: every stored bit X, every connector pin not driven, no
        /// signal forced. Switch levers set with <see cref="SetSwitch"/> are kept.
        /// </summary>
        public void Reset()
        {
            _notes.Clear();
            _conflicts.Clear();
            _changes.Clear();
            _timingFaults.Clear();
            _limitsNotChecked.Clear();
            _limitsListed.Clear();
            _queue.Clear();
            NowPs = 0;
            if (Mode == SimMode.LogicOnly)
                _notes.Add(LogicOnlyRule);
            Build();
            // power on: every chip is worked out once at time 0
            for (int i = 0; i < _nets.Length; i++)
            {
                _nets[i].Value = Resolve(i, false);
                _changes.Add(new SimChange(0, _nets[i].Key, (SimValue)_nets[i].Value));
            }
            for (int c = 0; c < _chips.Length; c++)
                MarkChip(c);
            Settle();
        }

        /// <summary>
        /// Sets one lever of a switch block and starts the simulation again, as switches are set
        /// before the card is powered.
        /// </summary>
        /// <param name="reference">
        /// The switch block's board position, such as 15E.
        /// </param>
        /// <param name="lever">
        /// The lever number, from 1.
        /// </param>
        /// <param name="on">
        /// True for on (contact closed), false for off, null for the sheet's own setting.
        /// </param>
        /// <exception cref="ArgumentException">
        /// There is no such switch block or lever.
        /// </exception>
        public void SetSwitch(string reference, int lever, bool? on)
        {
            SwitchBlock? block = FindSwitch(reference);
            int count = block?.LeverCount ?? 0;
            if (count == 0)
            {
                Part? p = FindPart(reference);
                if (p != null && PassiveParts.KindOf(p.Type) == PassiveKind.SwitchBlock)
                    count = PassiveParts.CountOf(p.Type);
            }
            if (count == 0)
                throw new ArgumentException("No switch block " + reference + " on the sheet.", nameof(reference));
            if (lever < 1 || lever > count)
                throw new ArgumentException("Switch block " + reference + " has levers 1 to " + count + ".", nameof(lever));
            _levers[reference + "#" + lever.ToString(CultureInfo.InvariantCulture)] = on;
            Reset();
        }

        /// <summary>
        /// Gives a chip's analog condition (such as a line receiver's input level) a level, or takes it back to
        /// unknown, and starts the simulation again.
        /// </summary>
        /// <param name="reference">
        /// The chip's board position, such as 15A.
        /// </param>
        /// <param name="condition">
        /// The condition's name in the chip catalogue, such as 1HI.
        /// </param>
        /// <param name="on">
        /// True for on, false for off, null for unknown (X).
        /// </param>
        /// <exception cref="ArgumentException">
        /// There is no such chip, or it has no such condition.
        /// </exception>
        public void SetCondition(string reference, string condition, bool? on)
        {
            Part? p = FindPart(reference) ?? throw new ArgumentException("No chip " + reference + " on the sheet.", nameof(reference));
            ChipInfo? info = _catalog?.Get(p.Type);
            List<string>? names = null;
            if (info?.Behaviour != null)
            {
                names = new List<string>();
                for (int i = 0; i < info.Behaviour.Conditions.Count; i++)
                    names.Add(info.Behaviour.Conditions[i].Name);
            }
            if (names == null || !names.Contains(condition))
                throw new ArgumentException("Chip " + reference + " (" + p.Type + ") has no analog condition " + condition
                    + (names == null || names.Count == 0 ? "." : "; it has " + string.Join(", ", names) + "."), nameof(condition));
            if (on == null)
                _conditions.Remove(reference + "." + condition);
            else
                _conditions[reference + "." + condition] = on.Value;
            Reset();
        }

        /// <summary>
        /// Changes the mode and starts again at time 0 (switch levers and the bus are kept).
        /// </summary>
        /// <param name="mode">
        /// With delays, or logic only.
        /// </param>
        public void SetMode(SimMode mode)
        {
            Mode = mode;
            Reset();
        }

        /// <summary>
        /// Names the bus the card sits on, which picks the bus catalogue (pin and signal names
        /// differ between NORD-10 and ND-100). Bus steps (line groups, strobes, bus actions) need it.
        /// </summary>
        /// <param name="bus">
        /// NORD-10 or ND-100.
        /// </param>
        /// <returns>
        /// What was chosen, in words.
        /// </returns>
        /// <exception cref="ArgumentException">
        /// The bus is unknown, or the sheet says another bus.
        /// </exception>
        public string ChooseBus(MachineBus bus)
        {
            if (bus == MachineBus.Unknown)
                throw new ArgumentException("Name the bus: nd-100, nord-10 or nd-500.", nameof(bus));
            return ChooseBus(BusCatalog.Load(_catalog?.Folder, bus));
        }

        /// <summary>
        /// Names the bus with a catalogue already read (a test may give its own).
        /// </summary>
        /// <param name="catalog">
        /// The bus catalogue.
        /// </param>
        /// <returns>
        /// What was chosen, in words.
        /// </returns>
        /// <exception cref="ArgumentException">
        /// The bus is unknown, the catalogue is empty, or the sheet says another bus.
        /// </exception>
        public string ChooseBus(BusCatalog catalog)
        {
            MachineBus bus = catalog.Bus;
            if (bus == MachineBus.Unknown)
                throw new ArgumentException("Name the bus: nd-100, nord-10 or nd-500.", nameof(catalog));
            MachineBus? sheetBus = _sheet.Sheet.Bus;
            if (sheetBus != null && sheetBus != MachineBus.Unknown && sheetBus != bus)
                throw new ArgumentException("The sheet is for the " + SimBus.BusWord(sheetBus.Value) + " bus (its bus field), not " + SimBus.BusWord(bus) + ".", nameof(catalog));
            if (catalog.Signals.Count == 0)
                throw new ArgumentException("No bus catalogue for " + SimBus.BusWord(bus) + " was found in catalog/signals.", nameof(catalog));
            List<string> pins = new();
            // a plain walk over the connector pin map
            foreach (KeyValuePair<string, int> kv in _externalByPin)
                pins.Add(kv.Key);
            pins.Sort(StringComparer.Ordinal);
            Bus = new SimBus(catalog, pins);
            // the bus's idle resistors (they sit on the CPU's cards, seen through the backplane)
            // and the CPU's drivers that switch off while a bus signal is active
            ApplyBus(true);
            return "Bus " + SimBus.BusWord(bus) + ": " + Bus.OnCardCount.ToString(CultureInfo.InvariantCulture) + " of its "
                + catalog.Signals.Count.ToString(CultureInfo.InvariantCulture) + " signals are on this card"
                + (sheetBus == null || sheetBus == MachineBus.Unknown ? " (the sheet does not say its bus)" : "") + ".";
        }

        private SwitchBlock? FindSwitch(string reference)
        {
            List<SwitchBlock>? s = _sheet.Switches;
            if (s == null)
                return null;
            for (int i = 0; i < s.Count; i++)
            {
                if (s[i].Ref == reference)
                    return s[i];
            }
            return null;
        }

        private Part? FindPart(string reference)
        {
            for (int i = 0; i < _sheet.Parts.Count; i++)
            {
                if (_sheet.Parts[i].Ref == reference)
                    return _sheet.Parts[i];
            }
            return null;
        }

        private void Build()
        {
            Netlist flat = (_sheet.Instances != null && _sheet.Instances.Count > 0) ? Hierarchy.Flatten(_sheet) : _sheet;
            int n = flat.Nets.Count;
            int[] root = new int[n];
            for (int i = 0; i < n; i++)
                root[i] = i;
            // every pin's sheet signal; a pin on two signals joins them (it is one piece of metal)
            Dictionary<string, int> pinNet = new(StringComparer.Ordinal);
            Dictionary<string, Confidence> pinConf = new(StringComparer.Ordinal);
            for (int i = 0; i < n; i++)
            {
                List<PinReference> pins = flat.Nets[i].Pins;
                for (int k = 0; k < pins.Count; k++)
                {
                    if (pinNet.TryGetValue(pins[k].At, out int other))
                        Join(root, other, i);
                    else
                        pinNet[pins[k].At] = i;
                    pinConf[pins[k].At] = pins[k].Confidence;
                }
            }
            Dictionary<string, Part> parts = new(StringComparer.Ordinal);
            for (int i = 0; i < flat.Parts.Count; i++)
                parts[flat.Parts[i].Ref] = flat.Parts[i];
            // straps and closed switch levers join two signals; a lever not known marks both
            List<(int Net, string Why)> strict = new();
            for (int i = 0; i < flat.Parts.Count; i++)
            {
                Part p = flat.Parts[i];
                PassiveKind kind = PassiveParts.KindOf(p.Type);
                if (kind == PassiveKind.Strap)
                {
                    int a = NetOf(pinNet, p.Ref, 1);
                    int b = NetOf(pinNet, p.Ref, 2);
                    if (a >= 0 && b >= 0)
                        Join(root, a, b);
                }
                else if (kind == PassiveKind.SwitchBlock)
                {
                    int levers = PassiveParts.CountOf(p.Type);
                    for (int lever = 1; lever <= levers; lever++)
                    {
                        PassiveParts.LeverPins(levers, lever, out int first, out int second);
                        int a = NetOf(pinNet, p.Ref, first);
                        int b = NetOf(pinNet, p.Ref, second);
                        bool? on = LeverSetting(flat, p.Ref, lever);
                        if (on == true && a >= 0 && b >= 0)
                            Join(root, a, b);
                        else if (on == null)
                        {
                            string why = "lever " + lever.ToString(CultureInfo.InvariantCulture) + " of switch " + p.Ref + ": its position is not known (set it with a switch step)";
                            if (a >= 0)
                                strict.Add((a, why));
                            if (b >= 0)
                                strict.Add((b, why));
                        }
                    }
                }
            }
            // one simulator line per joined group
            int[] simOf = new int[n];
            List<SimNet> nets = new();
            for (int i = 0; i < n; i++)
            {
                int r = Find(root, i);
                if (r == i)
                {
                    simOf[i] = nets.Count;
                    nets.Add(new SimNet());
                }
            }
            for (int i = 0; i < n; i++)
            {
                SimNet sn = nets[simOf[Find(root, i)]];
                Net net = flat.Nets[i];
                sn.Keys.Add(KeyOf(net));
                for (int k = 0; k < net.Pins.Count; k++)
                    sn.Pins.Add(net.Pins[k].At);
                bool supply = net.Supply == true || SupplyNets.IsSupply(net.Name);
                if (supply)
                {
                    int level = SupplyNets.IsHigh(net.Name) ? 1 : SupplyNets.IsGround(net.Name) ? 0 : 2;
                    if (sn.Supply >= 0 && sn.Supply != level)
                    {
                        _notes.Add("Supplies " + sn.SupplyText + " and " + net.Name + " are joined: X.");
                        level = 2;
                    }
                    sn.Supply = level;
                    sn.SupplyText = sn.SupplyText.Length == 0 ? net.Name : sn.SupplyText + "+" + net.Name;
                }
            }
            for (int i = 0; i < strict.Count; i++)
                nets[simOf[Find(root, strict[i].Net)]].StrictUnknown.Add(strict[i].Why);
            _nets = nets.ToArray();
            _netByKey = new Dictionary<string, int>(StringComparer.Ordinal);
            for (int i = 0; i < _nets.Length; i++)
            {
                for (int k = 0; k < _nets[i].Keys.Count; k++)
                    _netByKey[_nets[i].Keys[k]] = i;
            }
            _netByPin = new Dictionary<string, int>(StringComparer.Ordinal);
            // a plain copy of the pin map onto simulator lines
            foreach (KeyValuePair<string, int> kv in pinNet)
                _netByPin[kv.Key] = simOf[Find(root, kv.Value)];

            List<int> dNet = new();
            List<byte> dType = new();
            List<int> dChip = new();
            List<string> dName = new();
            List<SimChip> chips = new();
            _chipByRef = new Dictionary<string, int>(StringComparer.Ordinal);
            _externalByPin = new Dictionary<string, int>(StringComparer.Ordinal);

            // parts by the pins they have on the sheet
            Dictionary<string, List<int>> partPins = new(StringComparer.Ordinal);
            foreach (KeyValuePair<string, int> kv in _netByPin)
            {
                // a plain walk over the pin map: split each pin reference into part and number
                string at = kv.Key;
                int dot = at.LastIndexOf('.');
                string reference = dot > 0 ? at.Substring(0, dot) : at;
                if (parts.ContainsKey(reference))
                {
                    if (!partPins.TryGetValue(reference, out List<int>? list))
                    {
                        list = new List<int>();
                        partPins[reference] = list;
                    }
                    if (dot > 0 && int.TryParse(at.AsSpan(dot + 1), NumberStyles.Integer, CultureInfo.InvariantCulture, out int num))
                        list.Add(num);
                    else
                        _nets[kv.Value].StrictUnknown.Add("pin " + at + " has no pin number");
                    continue;
                }
                // the connector list is the top sheet's; a flattened copy does not carry it
                if (IsConnector(_sheet, reference))
                {
                    // a connector pin: something outside the card drives it, set by the script
                    _externalByPin[at] = dNet.Count;
                    dNet.Add(kv.Value);
                    dType.Add(External);
                    dChip.Add(-1);
                    dName.Add(at + " (connector)");
                    _nets[kv.Value].Drivers.Add(dNet.Count - 1);
                    continue;
                }
                _nets[kv.Value].StrictUnknown.Add("pin " + at + ": no part or connector " + reference + " on the sheet");
            }

            for (int i = 0; i < flat.Parts.Count; i++)
            {
                Part p = flat.Parts[i];
                if (!partPins.TryGetValue(p.Ref, out List<int>? pins))
                    continue;
                PassiveKind kind = PassiveParts.KindOf(p.Type);
                if (kind != PassiveKind.None)
                {
                    AddPassive(p, kind, pins, pinConf);
                    continue;
                }
                ChipInfo? info = _catalog?.Get(p.Type);
                if (info == null)
                {
                    string why = "part " + p.Ref + " (" + p.Type + ") has no chip file, so what its pins do is not known";
                    _notes.Add(why + ".");
                    for (int k = 0; k < pins.Count; k++)
                        _nets[_netByPin[p.Ref + "." + pins[k].ToString(CultureInfo.InvariantCulture)]].StrictUnknown.Add(why);
                    continue;
                }
                _chipByRef[p.Ref] = chips.Count;
                chips.Add(BuildChip(p, info, pins, pinConf, chips.Count, dNet, dType, dChip, dName));
            }
            _chips = chips.ToArray();
            _driverNet = dNet.ToArray();
            _driverType = dType.ToArray();
            _driverChip = dChip.ToArray();
            _driverName = dName.ToArray();
            int dc = _driverNet.Length;
            _driverValue = new byte[dc];
            _driverTarget = new byte[dc];
            _driverGen = new int[dc];
            for (int d = 0; d < dc; d++)
            {
                // a connector is not driven until set; a chip output is not known until worked out
                byte start = _driverType[d] == External ? (byte)3 : (byte)2;
                _driverValue[d] = start;
                _driverTarget[d] = start;
            }
            _dirtyNets = new int[_nets.Length];
            _dirtyNetCount = 0;
            _dirtyChips = new int[_chips.Length];
            _dirtyChipCount = 0;
            // the one-shot widths come from the passives, now that every line is known
            for (int c = 0; c < _chips.Length; c++)
                PulseWidths(flat, _chips[c]);
            // the named bus's idle resistors and CPU driver gates (kept over a Reset)
            ApplyBus(false);
        }

        private bool? LeverSetting(Netlist flat, string reference, int lever)
        {
            if (_levers.TryGetValue(reference + "#" + lever.ToString(CultureInfo.InvariantCulture), out bool? set) && set != null)
                return set;
            List<SwitchBlock>? s = flat.Switches;
            if (s == null)
                return null;
            for (int i = 0; i < s.Count; i++)
            {
                if (s[i].Ref != reference)
                    continue;
                for (int k = 0; k < s[i].Levers.Count; k++)
                {
                    if (s[i].Levers[k].Number != lever)
                        continue;
                    string? setting = s[i].Levers[k].Setting;
                    return setting == "on" ? true : setting == "off" ? false : null;
                }
            }
            return null;
        }

        private static bool IsConnector(Netlist flat, string reference)
        {
            if (reference == "P" || reference == "F")
                return true;
            List<ConnectorUse>? cs = flat.Connectors;
            if (cs == null)
                return false;
            for (int i = 0; i < cs.Count; i++)
            {
                if (cs[i].Ref == reference)
                    return true;
            }
            return false;
        }

        private void AddPassive(Part p, PassiveKind kind, List<int> pins, Dictionary<string, Confidence> pinConf)
        {
            switch (kind)
            {
                case PassiveKind.Resistor:
                {
                    int a = PinNet(p.Ref, 1);
                    int b = PinNet(p.Ref, 2);
                    Pull(p.Ref, a, b);
                    Pull(p.Ref, b, a);
                    break;
                }
                case PassiveKind.ResistorNetwork:
                {
                    int com = PinNet(p.Ref, 1);
                    for (int k = 0; k < pins.Count; k++)
                    {
                        if (pins[k] == 1)
                            continue;
                        int other = PinNet(p.Ref, pins[k]);
                        Pull(p.Ref + "." + pins[k].ToString(CultureInfo.InvariantCulture), other, com);
                    }
                    break;
                }
                case PassiveKind.Diode:
                    for (int k = 0; k < pins.Count; k++)
                    {
                        int net = PinNet(p.Ref, pins[k]);
                        if (net >= 0)
                            _nets[net].WeakUnknown.Add("diode " + p.Ref + " is not modelled");
                    }
                    break;
                default:
                    // capacitors carry no logic level; straps and switches were joined before
                    break;
            }
        }

        /// <summary>
        /// A resistor from line <paramref name="net"/> to line <paramref name="other"/>: a pull
        /// to a supply, or not modelled between two logic lines.
        /// </summary>
        private void Pull(string who, int net, int other)
        {
            if (net < 0 || _nets[net].Supply >= 0)
                return;
            if (other < 0)
            {
                _nets[net].WeakUnknown.Add("resistor " + who + ": its other end is on no signal");
                return;
            }
            SimNet o = _nets[other];
            if (o.Supply == 1)
                _nets[net].WeakUp.Add("pull-up " + who + " to " + o.SupplyText);
            else if (o.Supply == 0)
                _nets[net].WeakDown.Add("pull-down " + who + " to " + o.SupplyText);
            else if (o.Supply == 2)
                _nets[net].WeakUnknown.Add("resistor " + who + " to " + o.SupplyText + ", not a logic level");
            else
                _nets[net].WeakUnknown.Add("resistor " + who + " to " + o.Key + " is not modelled between two logic lines");
        }

        private int PinNet(string reference, int pin)
            => _netByPin.TryGetValue(reference + "." + pin.ToString(CultureInfo.InvariantCulture), out int n) ? n : -1;

        private static int NetOf(Dictionary<string, int> pinNet, string reference, int pin)
            => pinNet.TryGetValue(reference + "." + pin.ToString(CultureInfo.InvariantCulture), out int n) ? n : -1;

        private static int Find(int[] root, int i)
        {
            while (root[i] != i)
            {
                root[i] = root[root[i]];
                i = root[i];
            }
            return i;
        }

        private static void Join(int[] root, int a, int b)
        {
            int ra = Find(root, a);
            int rb = Find(root, b);
            if (ra == rb)
                return;
            if (ra < rb)
                root[rb] = ra;
            else
                root[ra] = rb;
        }

        /// <summary>
        /// A signal's key, as the window writes it: NAME_0 for active low, NAME_1 for active high,
        /// NAME alone when it has no active level.
        /// </summary>
        /// <param name="net">
        /// The signal.
        /// </param>
        /// <returns>
        /// The key.
        /// </returns>
        public static string KeyOf(Net net) => net.Active == ActiveLevel.None ? net.Name : net.Name + (net.Active == ActiveLevel.High ? "_1" : "_0");

        private string ChipFile(ChipInfo info)
            => _catalog == null ? "" : Path.Combine(_catalog.Folder, "chips", (info.ReadFrom ?? info.Id) + ".json");
    }
}
