//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.Xml.Linq;

namespace RetroSchematic.Model
{
    /// <summary>
    /// Builds the inside of a Logisim subcircuit from a chip file's behaviour (docs/BUGS.md B28):
    /// every formula step a 2-input gate or a NOT gate, every stored bit a Logisim D flip-flop
    /// with its clock, preset and reset, every three-state or open-collector output a controlled
    /// buffer. Parts are joined by tunnels; nothing is drawn as wires. A chip that cannot be built
    /// this way (a one-shot, a memory, an analog condition, an output that is also read) gets a
    /// reason instead, and its subcircuit stays empty.
    /// </summary>
    /// <remarks>
    /// The port places were measured with Logisim-evolution 3.8.0 (-tty table on small circuits,
    /// 2026-11-29) and read from its class files: 2-input AND and OR gates (size 50) take their
    /// inputs at (-50,-20) and (-50,20) from the output, XOR at (-60,-20) and (-60,20); a NOT gate
    /// at (-30,0); a controlled buffer its data at (-20,0) and its control at (-10,10); a Constant
    /// is its own output. A D flip-flop (logisim-evolution appearance) has D at (-10,10), clock
    /// (-10,50), Q (50,10), not Q (50,50), reset (20,60) and preset (20,0); its trigger is
    /// rising, falling, high or low; when preset and reset both act, reset wins (so preset is held off while reset acts where the chip file says set wins or neither wins).
    /// </remarks>
    internal sealed class LogisimGates
    {
        private readonly List<XElement> _comps = new();
        private readonly Dictionary<string, int> _slots;
        private readonly Dictionary<string, FormulaNode> _internals;
        private readonly List<string> _names;
        private readonly ChipInfo _chip;
        private int _next;
        private int _wires;

        private LogisimGates(ChipInfo chip, Dictionary<string, int> slots, Dictionary<string, FormulaNode> internals, List<string> names)
        {
            _chip = chip;
            _slots = slots;
            _internals = internals;
            _names = names;
        }

        /// <summary>
        /// The parts of the subcircuit, or null with the reason it cannot be built.
        /// </summary>
        /// <param name="chip">
        /// The chip file.
        /// </param>
        /// <param name="why">
        /// Why it cannot be built, or what the reader should know when it can.
        /// </param>
        /// <returns>
        /// The parts, or null.
        /// </returns>
        public static List<XElement>? Build(ChipInfo chip, out string why)
        {
            why = "";
            ChipBehaviour? b = chip.Behaviour;
            if (b == null || b.Kind != "logic")
            {
                why = b == null ? "its chip file has no behaviour" : "its chip file has no logic behaviour";
                return null;
            }
            if (b.Memory != null)
            {
                why = "it holds a memory whose contents are not known";
                return null;
            }
            if (b.Conditions.Count > 0)
            {
                why = "its logic depends on analog conditions (" + b.Conditions[0].Name + ") with no level";
                return null;
            }
            for (int i = 0; i < b.Stored.Count; i++)
            {
                if (b.Stored[i].Kind == "one-shot")
                {
                    why = "it has a one-shot (" + b.Stored[i].Name + "), which Logisim has no part for";
                    return null;
                }
            }
            List<string> keys = ChipTruthTables.PinKeys(chip);
            List<string> names = b.Names(keys);
            Dictionary<string, FormulaNode> internals = ChipTruthTables.Internals(b, names);
            Dictionary<string, int> slots = new(StringComparer.Ordinal);
            int pc = chip.Pins.Count;
            for (int i = 0; i < pc; i++)
                slots[keys[i]] = i;
            for (int i = 0; i < b.Stored.Count; i++)
                slots[b.Stored[i].Name] = pc + i;
            LogisimGates g = new(chip, slots, internals, names);

            // every formula the chip has, to find what it reads
            List<FormulaNode> all = new();
            List<FormulaNode> next = new();
            for (int i = 0; i < b.Stored.Count; i++)
                next.Add(b.Stored[i].Next.Length > 0 ? g.Parse(b.Stored[i].Next, true) : null!);
            List<FormulaNode> outs = new();
            for (int i = 0; i < b.Outputs.Count; i++)
            {
                outs.Add(g.Parse(b.Outputs[i].Formula, true));
                all.Add(outs[i]);
            }
            for (int i = 0; i < next.Count; i++)
            {
                if (next[i] != null)
                    all.Add(next[i]);
            }
            List<string> read = new();
            for (int i = 0; i < all.Count; i++)
                ChipTruthTables.Leaves(all[i], internals, read, 0);
            for (int i = 0; i < read.Count; i++)
            {
                if (slots.TryGetValue(read[i], out int s) && s < pc && chip.Pins[s].Role == "output")
                {
                    why = "its logic reads its own output pin " + read[i] + ", which a Logisim subcircuit pin cannot give back";
                    return null;
                }
            }

            // stored bits: a flip-flop each, its Q on tunnel B<i>
            bool neither = false;
            for (int i = 0; i < b.Stored.Count; i++)
                neither |= g.Bit(b.Stored[i], i, next[i]);
            for (int i = 0; i < b.Outputs.Count; i++)
                g.Output(b.Outputs[i], outs[i], PinLabelOf(chip.Pins[slots[b.Outputs[i].Pin]].Number));
            // an output pin with no behaviour entry stays undriven
            why = neither ? "where preset and clear both act, the chip file says neither wins: Q and Q-bar are both high while both act (as here), and the bit left when both return high is not given (X in the simulator); here preset wins, so the bit is 1 afterwards. This follows the owner's ND-120 Verilog, where preset wins on Q (as the owner says; that Verilog was not read here); the datasheet's Q-bar while both act is high, which a plain preset-wins flip-flop does not give" : "";
            return g._comps;
        }

        private FormulaNode Parse(string text, bool hasTarget)
        {
            string f = hasTarget ? text : _names[0] + " = " + text;
            if (!ChipFormula.TryParse(f, _names, out ChipFormula? cf, out string? error))
                throw new InvalidOperationException("Chip " + _chip.Id + ": formula " + f + " is not read: " + error);
            return cf!.Expression;
        }

        private bool Bit(StoredBit s, int i, FormulaNode? next)
        {
            (int x, int y) = Place();
            XElement ff = new("comp", new XAttribute("lib", "3"), new XAttribute("loc", Loc(x, y)), new XAttribute("name", "D Flip-Flop"));
            string trigger = "rising";
            if (s.Clock != null)
            {
                trigger = s.Clock.Edge switch
                {
                    "rising" => "rising",
                    "falling" => "falling",
                    "level-high" => "high",
                    "level-low" => "low",
                    _ => throw new InvalidOperationException("Chip " + _chip.Id + ": clock edge " + s.Clock.Edge + " is not known."),
                };
            }
            ff.Add(A("trigger", trigger));
            _comps.Add(ff);
            string q = "B" + i.ToString(CultureInfo.InvariantCulture);
            Tunnel(q, x + 50, y + 10);
            // D: the next value; a bit with no next value keeps its own
            Tunnel(next != null ? Node(next) : q, x - 10, y + 10);
            // clock: a pin, an expression, or none (0)
            string clock = s.Clock == null ? Const(false)
                : s.Clock.When.Length > 0 ? Node(Parse(s.Clock.When, false))
                : Slot(_slots[s.Clock.Pin]);
            Tunnel(clock, x - 10, y + 50);
            // preset and reset: the set and clear pins at their active level, then the at-once
            // rules, the first that acts winning, as the simulator takes them
            FormulaNode sp = s.Set == null ? Constant(false) : Acting(Name(s.Set.Pin), s.Set.Active == "low");
            FormulaNode cp = s.Clear == null ? Constant(false) : Acting(Name(s.Clear.Pin), s.Clear.Active == "low");
            bool setWins = s.WhenSetAndClear.StartsWith("set wins", StringComparison.Ordinal);
            bool clearWins = s.WhenSetAndClear.StartsWith("clear wins", StringComparison.Ordinal);
            // where the chip file says neither wins (7474, 74x112: Q and Q-bar both high while
            // both act, the bit left afterwards not given), preset wins on the stored bit, as the
            // owner's ND-120 Verilog does (decided 2026-11-29); the outputs still follow the
            // chip file's formulas, so both are high while both act
            bool neitherWins = s.Set != null && s.Clear != null && !setWins && !clearWins;
            bool presetFirst = setWins || neitherWins;
            FormulaNode set = sp;
            FormulaNode reset = cp;
            if (s.Async.Count > 0)
            {
                // async rule k acts when its 'when' is 1 and no earlier one is
                FormulaNode noneBefore = Constant(true);
                FormulaNode aset = Constant(false);
                FormulaNode areset = Constant(false);
                for (int k = 0; k < s.Async.Count; k++)
                {
                    FormulaNode when = Parse(s.Async[k].When, false);
                    FormulaNode value = Parse(s.Async[k].Value, false);
                    FormulaNode acts = And(noneBefore, when);
                    aset = Or(aset, And(acts, value));
                    areset = Or(areset, And(acts, Not(value)));
                    noneBefore = And(noneBefore, Not(when));
                }
                // the pins act only when no rule does; both pins together come before the rules
                FormulaNode both = And(sp, cp);
                set = Or(And(Not(both), Or(And(sp, noneBefore), aset)), presetFirst ? both : Constant(false));
                reset = Or(And(Not(both), Or(And(cp, noneBefore), areset)), presetFirst ? Constant(false) : both);
            }
            else if (presetFirst)
            {
                reset = And(cp, Not(sp));
            }
            Tunnel(Node(set), x + 20, y);
            Tunnel(Node(reset), x + 20, y + 60);
            return neitherWins;
        }

        private void Output(BehaviourOutput bo, FormulaNode formula, string pin)
        {
            FormulaNode on = Constant(true);
            OutputEnable? oe = bo.OutputEnable;
            if (oe != null)
            {
                for (int i = 0; i < oe.Pins.Count; i++)
                    on = And(on, Acting(Name(oe.Pins[i].Pin), oe.Pins[i].Active == "low"));
                if (oe.When.Length > 0)
                    on = And(on, Parse(oe.When, false));
            }
            bool openCollector = bo.Type == "open-collector" || bo.Type == "open-collector-high-voltage" || bo.Type == "open-collector-pull-up";
            bool openEmitter = bo.Type == "open-emitter";
            if (openCollector || openEmitter)
            {
                // drives 0 (1) only while the formula is 0 (1) and the output is enabled
                FormulaNode drive = And(on, openCollector ? Not(formula) : formula);
                Buffer(Const(openEmitter), Node(drive), pin);
                return;
            }
            if (oe == null)
            {
                Join(Node(formula), pin);
                return;
            }
            if (oe.Disabled == "0" || oe.Disabled == "1")
            {
                // never floats: on ? value : fixed level
                FormulaNode fixedLevel = Constant(oe.Disabled == "1");
                Join(Node(Or(And(on, formula), And(Not(on), fixedLevel))), pin);
                return;
            }
            Buffer(Node(formula), Node(on), pin);
        }

        // joins a wire to a pin label
        private void Join(string from, string to)
        {
            // a controlled buffer always on passes the value through unchanged
            Buffer(from, Const(true), to);
        }

        private void Buffer(string data, string control, string output)
        {
            (int x, int y) = Place();
            _comps.Add(new XElement("comp", new XAttribute("lib", "2"), new XAttribute("loc", Loc(x, y)), new XAttribute("name", "Controlled Buffer")));
            Tunnel(data, x - 20, y);
            Tunnel(control, x - 10, y + 10);
            Tunnel(output, x, y);
        }

        // the label of the wire that carries a formula step's value
        private string Node(FormulaNode n)
        {
            switch (n.Kind)
            {
                case FormulaKind.Pin:
                    if (_internals.TryGetValue(n.Pin, out FormulaNode? step))
                        return Node(step);
                    if (!_slots.TryGetValue(n.Pin, out int slot))
                        throw new InvalidOperationException("Chip " + _chip.Id + ": " + n.Pin + " has no value in Logisim.");
                    return Slot(slot);
                case FormulaKind.Constant:
                    return Const(n.Value);
                case FormulaKind.Not:
                    {
                        string a = Node(n.Children[0]);
                        (int x, int y) = Place();
                        _comps.Add(new XElement("comp", new XAttribute("lib", "2"), new XAttribute("loc", Loc(x, y)), new XAttribute("name", "NOT Gate")));
                        string w = Wire();
                        Tunnel(a, x - 30, y);
                        Tunnel(w, x, y);
                        return w;
                    }
                case FormulaKind.And:
                case FormulaKind.Or:
                case FormulaKind.Xor:
                    {
                        string gate = n.Kind == FormulaKind.And ? "AND Gate" : n.Kind == FormulaKind.Or ? "OR Gate" : "XOR Gate";
                        int dx = n.Kind == FormulaKind.Xor ? -60 : -50;
                        string acc = Node(n.Children[0]);
                        for (int i = 1; i < n.Children.Count; i++)
                        {
                            string b = Node(n.Children[i]);
                            (int x, int y) = Place();
                            _comps.Add(new XElement("comp", new XAttribute("lib", "2"), new XAttribute("loc", Loc(x, y)), new XAttribute("name", gate), A("inputs", "2")));
                            string w = Wire();
                            Tunnel(acc, x + dx, y - 20);
                            Tunnel(b, x + dx, y + 20);
                            Tunnel(w, x, y);
                            acc = w;
                        }
                        return acc;
                    }
                default:
                    // a new kind must be taught here, never built as some other kind
                    throw new InvalidOperationException("Formula step kind " + n.Kind + " cannot be built in Logisim.");
            }
        }

        private string Slot(int slot)
        {
            int pc = _chip.Pins.Count;
            if (slot >= pc)
                return "B" + (slot - pc).ToString(CultureInfo.InvariantCulture);
            return PinLabelOf(_chip.Pins[slot].Number);
        }

        private string Const(bool value)
        {
            (int x, int y) = Place();
            _comps.Add(new XElement("comp", new XAttribute("lib", "0"), new XAttribute("loc", Loc(x, y)), new XAttribute("name", "Constant"), A("value", value ? "0x1" : "0x0")));
            string w = Wire();
            Tunnel(w, x, y);
            return w;
        }

        private void Tunnel(string label, int x, int y)
            => _comps.Add(new XElement("comp", new XAttribute("lib", "0"), new XAttribute("loc", Loc(x, y)), new XAttribute("name", "Tunnel"), A("label", label)));

        private string Wire() => "w" + (_wires++).ToString(CultureInfo.InvariantCulture);

        // every part in its own cell of a grid right of the pins (gates are library 2, flip-flops 3 in the project)
        private (int X, int Y) Place()
        {
            int i = _next++;
            return (700 + ((i % 25) * 120), 100 + ((i / 25) * 100));
        }

        /// <summary>
        /// The tunnel label of a subcircuit pin, by its number.
        /// </summary>
        public static string PinLabelOf(int number) => "P" + number.ToString(CultureInfo.InvariantCulture);

        private static FormulaNode Name(string name) => new() { Kind = FormulaKind.Pin, Pin = name };

        private static FormulaNode Constant(bool v) => new() { Kind = FormulaKind.Constant, Value = v };

        private static FormulaNode Not(FormulaNode a)
        {
            FormulaNode n = new() { Kind = FormulaKind.Not };
            n.Children.Add(a);
            return n;
        }

        private static FormulaNode And(FormulaNode a, FormulaNode b)
        {
            FormulaNode n = new() { Kind = FormulaKind.And };
            n.Children.Add(a);
            n.Children.Add(b);
            return n;
        }

        private static FormulaNode Or(FormulaNode a, FormulaNode b)
        {
            FormulaNode n = new() { Kind = FormulaKind.Or };
            n.Children.Add(a);
            n.Children.Add(b);
            return n;
        }

        private static FormulaNode Acting(FormulaNode level, bool low) => low ? Not(level) : level;

        private static XElement A(string name, string value) => new("a", new XAttribute("name", name), new XAttribute("val", value));

        private static string Loc(int x, int y) => "(" + x.ToString(CultureInfo.InvariantCulture) + "," + y.ToString(CultureInfo.InvariantCulture) + ")";
    }
}
