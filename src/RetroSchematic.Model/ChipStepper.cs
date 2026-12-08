//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// Runs one chip's behaviour data step by step, with three levels: 0, 1 and X (not known).
    /// The caller sets input pins and calls <see cref="Step"/>; the stored bits then follow the
    /// clock edges, the set and clear pins and the at-once rules of the chip file, and
    /// <see cref="Output"/> reads an output pin. It has no delays: every step settles at once.
    /// </summary>
    /// <remarks>
    /// <para>
    /// A pin never set is X. A stored bit starts as X, as a chip does at power-up.
    /// When set and clear act together and the file says neither wins, the bit is X: the 7474
    /// data sheet says the state left then is not stable, and its outputs during that time come
    /// from the output formulas.
    /// </para>
    /// <para>
    /// One-shots (a pulse of a measured length) and memory arrays are not run; the constructor
    /// refuses such a chip: they need time, and the timed simulator <see cref="LogicSim"/> runs them (docs/BUGS.md B21).
    /// </para>
    /// </remarks>
    public sealed class ChipStepper
    {
        /// <summary>
        /// The level "not known".
        /// </summary>
        public const int X = 2;

        private readonly ChipBehaviour _b;
        private readonly List<string> _names;
        private readonly Dictionary<string, FormulaNode> _internals;
        private readonly Dictionary<string, int> _pins = new(StringComparer.Ordinal);
        private readonly Dictionary<string, int> _before = new(StringComparer.Ordinal);
        private readonly Dictionary<string, int> _stored = new(StringComparer.Ordinal);
        // the stored bits as they were when the last step began, so a clock taken from another stored bit (each
        // stage of a ripple counter) sees its edge on the next step, as a clock pin does
        private readonly Dictionary<string, int> _storedBefore = new(StringComparer.Ordinal);
        private readonly FormulaNode?[] _next;
        private readonly FormulaNode?[] _clockWhen;
        private readonly FormulaNode?[][] _asyncWhen;
        private readonly FormulaNode?[][] _asyncValue;
        private readonly Dictionary<string, ChipFormula> _outputs = new(StringComparer.Ordinal);
        private readonly Dictionary<string, FormulaNode?> _enableWhen = new(StringComparer.Ordinal);

        /// <summary>
        /// Makes a stepper for a chip, every pin and stored bit X.
        /// </summary>
        /// <param name="chip">
        /// The chip, with its behaviour.
        /// </param>
        /// <exception cref="ArgumentException">
        /// The chip has no runnable behaviour.
        /// </exception>
        /// <exception cref="NotSupportedException">
        /// The chip has a one-shot or a memory array (BUGS.md B21; use LogicSim).
        /// </exception>
        public ChipStepper(ChipInfo chip)
        {
            _b = chip.Behaviour ?? throw new ArgumentException("Chip " + chip.Id + " has no behaviour.", nameof(chip));
            if (_b.Kind != "logic")
                throw new ArgumentException("Chip " + chip.Id + " has no logic behaviour: " + _b.Reason, nameof(chip));
            if (_b.Memory != null)
                throw new NotSupportedException("Chip " + chip.Id + ": the stepper does not run memory arrays (BUGS.md B21; use LogicSim).");
            List<string> keys = ChipTruthTables.PinKeys(chip);
            _names = _b.Names(keys);
            _internals = ChipTruthTables.Internals(_b, _names);
            int n = _b.Stored.Count;
            _next = new FormulaNode?[n];
            _clockWhen = new FormulaNode?[n];
            _asyncWhen = new FormulaNode?[n][];
            _asyncValue = new FormulaNode?[n][];
            for (int i = 0; i < n; i++)
            {
                StoredBit s = _b.Stored[i];
                if (s.Kind == "one-shot")
                    throw new NotSupportedException("Chip " + chip.Id + ": the stepper does not run one-shots (BUGS.md B21; use LogicSim).");
                _stored[s.Name] = X;
                _next[i] = Read(s.Next);
                _clockWhen[i] = s.Clock != null && s.Clock.When.Length > 0 ? ReadExpression(s.Clock.When) : null;
                _asyncWhen[i] = new FormulaNode?[s.Async.Count];
                _asyncValue[i] = new FormulaNode?[s.Async.Count];
                for (int k = 0; k < s.Async.Count; k++)
                {
                    _asyncWhen[i][k] = ReadExpression(s.Async[k].When);
                    _asyncValue[i][k] = ReadExpression(s.Async[k].Value);
                }
            }
            for (int i = 0; i < _b.Outputs.Count; i++)
            {
                BehaviourOutput o = _b.Outputs[i];
                if (!ChipFormula.TryParse(o.Formula, _names, out ChipFormula? f, out string? error))
                    throw new ArgumentException("Chip " + chip.Id + ": output formula " + o.Formula + " is not read: " + error, nameof(chip));
                _outputs[o.Pin] = f!;
                _enableWhen[o.Pin] = o.OutputEnable != null && o.OutputEnable.When.Length > 0 ? ReadExpression(o.OutputEnable.When) : null;
            }
        }

        /// <summary>
        /// Sets an input pin's level for the next <see cref="Step"/>.
        /// </summary>
        /// <param name="pin">
        /// The pin key, such as <c>1CK</c>.
        /// </param>
        /// <param name="high">
        /// True for high (1).
        /// </param>
        public void Set(string pin, bool high) => _pins[pin] = high ? 1 : 0;

        /// <summary>
        /// Makes the stored bits follow the pins as they are now: a bit whose clock had its edge
        /// since the last step takes its next value (worked out from the stored bits before the
        /// step, so a counter's stages move together); a latch whose level holds follows; then
        /// the set, clear and at-once rules act over the clock.
        /// </summary>
        public void Step()
        {
            int n = _b.Stored.Count;
            int[] value = new int[n];
            for (int i = 0; i < n; i++)
            {
                StoredBit s = _b.Stored[i];
                int old = _stored[s.Name];
                int v = old;
                if (s.Clock != null && _next[i] != null)
                {
                    int now = _clockWhen[i] != null ? Eval(_clockWhen[i]!, false, 0) : Pin(s.Clock.Pin, false);
                    int was = _clockWhen[i] != null ? Eval(_clockWhen[i]!, true, 0) : Pin(s.Clock.Pin, true);
                    int fires = s.Clock.Edge switch
                    {
                        "rising" => Edge(was, now, 0, 1),
                        "falling" => Edge(was, now, 1, 0),
                        "level-high" => now,
                        "level-low" => now == X ? X : 1 - now,
                        _ => throw new InvalidOperationException("Clock edge " + s.Clock.Edge + " is not known."),
                    };
                    if (fires == 1)
                        v = Eval(_next[i]!, false, 0);
                    else if (fires == X)
                    {
                        int nv = Eval(_next[i]!, false, 0);
                        v = nv == old ? old : X;
                    }
                }
                value[i] = Forced(i, s, v);
            }
            _storedBefore.Clear();
            for (int i = 0; i < n; i++)
            {
                _storedBefore[_b.Stored[i].Name] = _stored[_b.Stored[i].Name];
                _stored[_b.Stored[i].Name] = value[i];
            }
            _before.Clear();
            // a plain copy of the pin levels as they were at this step, for the next edge
            foreach (KeyValuePair<string, int> kv in _pins)
                _before[kv.Key] = kv.Value;
        }

        /// <summary>
        /// A stored bit's value.
        /// </summary>
        /// <param name="name">
        /// The bit's name, such as FF1.
        /// </param>
        /// <returns>
        /// 0, 1 or <see cref="X"/>.
        /// </returns>
        public int Stored(string name) => _stored[name];

        /// <summary>
        /// An output pin's level now: "H", "L", "X" (not known) or "Z" (floats).
        /// </summary>
        /// <param name="pin">
        /// The output pin's key, such as <c>/1Q</c>.
        /// </param>
        /// <returns>
        /// The level.
        /// </returns>
        public string Output(string pin)
        {
            BehaviourOutput? o = null;
            for (int i = 0; i < _b.Outputs.Count; i++)
            {
                if (_b.Outputs[i].Pin == pin)
                    o = _b.Outputs[i];
            }
            if (o == null)
                throw new ArgumentException("No output " + pin + ".", nameof(pin));
            int on = 1;
            if (o.OutputEnable != null)
            {
                for (int i = 0; i < o.OutputEnable.Pins.Count; i++)
                {
                    int p = Pin(o.OutputEnable.Pins[i].Pin, false);
                    int active = p == X ? X : (o.OutputEnable.Pins[i].Active == "low" ? 1 - p : p);
                    on = And(on, active);
                }
                if (_enableWhen[pin] != null)
                    on = And(on, Eval(_enableWhen[pin]!, false, 0));
            }
            if (on == 0)
                return o.OutputEnable!.Disabled == "Z" ? "Z" : o.OutputEnable.Disabled == "1" ? "H" : "L";
            int v = Eval(_outputs[pin].Expression, false, 0);
            if (on == X)
                return "X";
            return v == 1 ? "H" : v == 0 ? "L" : "X";
        }

        private int Forced(int i, StoredBit s, int v)
        {
            int set = s.Set == null ? 0 : Acting(s.Set);
            int clear = s.Clear == null ? 0 : Acting(s.Clear);
            if (set == 1 && clear == 1)
                return s.WhenSetAndClear.StartsWith("set wins", StringComparison.Ordinal) ? 1
                    : s.WhenSetAndClear.StartsWith("clear wins", StringComparison.Ordinal) ? 0 : X;
            if (set == 1)
                v = clear == X ? X : 1;
            else if (clear == 1)
                v = set == X ? X : 0;
            else if (set == X || clear == X)
                v = X;
            for (int k = 0; k < s.Async.Count; k++)
            {
                int when = Eval(_asyncWhen[i][k]!, false, 0);
                if (when == 1)
                    return Eval(_asyncValue[i][k]!, false, 0);
                if (when == X)
                    return X;
            }
            return v;
        }

        private int Acting(ActivePin a)
        {
            int p = Pin(a.Pin, false);
            return p == X ? X : a.Active == "low" ? 1 - p : p;
        }

        private static int Edge(int was, int now, int from, int to)
        {
            if (was == from && now == to)
                return 1;
            if (was == X || now == X)
                return now == from ? 0 : X;
            return 0;
        }

        private int Pin(string pin, bool before)
        {
            Dictionary<string, int> map = before ? _before : _pins;
            return map.TryGetValue(pin, out int v) ? v : X;
        }

        private static int And(int a, int b) => a == 0 || b == 0 ? 0 : a == 1 && b == 1 ? 1 : X;

        private static int Or(int a, int b) => a == 1 || b == 1 ? 1 : a == 0 && b == 0 ? 0 : X;

        private int Eval(FormulaNode node, bool before, int depth)
        {
            if (depth > 64)
                throw new InvalidOperationException("The internal steps read each other in a loop.");
            switch (node.Kind)
            {
                case FormulaKind.Pin:
                    if (_internals.TryGetValue(node.Pin, out FormulaNode? step))
                        return Eval(step, before, depth + 1);
                    if (_stored.TryGetValue(node.Pin, out int s))
                        return before && _storedBefore.TryGetValue(node.Pin, out int was) ? was : s;
                    // another output of the chip, named in this formula (the 74151's /W = NOT Y): its own
                    // formula gives it, unless a caller has set that pin
                    if (!_pins.ContainsKey(node.Pin) && _outputs.TryGetValue(node.Pin, out ChipFormula? other))
                        return Eval(other.Expression, before, depth + 1);
                    // an analog condition with no level given is not known
                    return Pin(node.Pin, before);
                case FormulaKind.Constant:
                    return node.Value ? 1 : 0;
                case FormulaKind.Not:
                    int v = Eval(node.Children[0], before, depth);
                    return v == X ? X : 1 - v;
                case FormulaKind.And:
                    int a = 1;
                    for (int i = 0; i < node.Children.Count; i++)
                        a = And(a, Eval(node.Children[i], before, depth));
                    return a;
                case FormulaKind.Or:
                    int o = 0;
                    for (int i = 0; i < node.Children.Count; i++)
                        o = Or(o, Eval(node.Children[i], before, depth));
                    return o;
                case FormulaKind.Xor:
                    int x = 0;
                    for (int i = 0; i < node.Children.Count; i++)
                    {
                        int c = Eval(node.Children[i], before, depth);
                        x = x == X || c == X ? X : x ^ c;
                    }
                    return x;
                default:
                    throw new InvalidOperationException("Formula step kind " + node.Kind + " cannot be worked out.");
            }
        }

        private FormulaNode? Read(string formula)
        {
            if (formula.Length == 0)
                return null;
            if (!ChipFormula.TryParse(formula, _names, out ChipFormula? f, out string? error))
                throw new ArgumentException("Formula " + formula + " is not read: " + error);
            return f!.Expression;
        }

        // an expression with no target: read it against the first name as a dummy target
        private FormulaNode ReadExpression(string expression)
        {
            string formula = _names[0] + " = " + expression;
            if (!ChipFormula.TryParse(formula, _names, out ChipFormula? f, out string? error))
                throw new ArgumentException("Expression " + expression + " is not read: " + error);
            return f!.Expression;
        }
    }
}
