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
    /// One row of a truth table: a level per input column and the output's level.
    /// </summary>
    public sealed class TruthRow
    {
        /// <summary>
        /// One level per column of the table: "H", "L", or "X" (does not matter).
        /// </summary>
        public List<string> Inputs { get; } = new();

        /// <summary>
        /// The output's level: "H", "L", or "Z" (floats, for a switched-off three-state output).
        /// </summary>
        public string Output { get; init; } = "";

        /// <summary>
        /// The row as one line, the inputs then the output after a colon: <c>L L X : H</c>.
        /// </summary>
        /// <returns>
        /// The text.
        /// </returns>
        public override string ToString() => string.Join(" ", Inputs) + " : " + Output;
    }

    /// <summary>
    /// The truth table of one output, made from the chip file's behaviour formulas, in the
    /// datasheets' short form: an input that does not matter in a row is X.
    /// </summary>
    public sealed class TruthTable
    {
        /// <summary>
        /// The output pin (its key, <c>/NAME</c> for a pin drawn with a bar).
        /// </summary>
        public string Output { get; init; } = "";

        /// <summary>
        /// The input pins, one per column: the pins the formula reads, then the output-enable
        /// pins.
        /// </summary>
        public List<string> Columns { get; } = new();

        /// <summary>
        /// The rows: one per output-enable pin that switches the output off, then the rows of
        /// the formula with every enable pin at its active level.
        /// </summary>
        public List<TruthRow> Rows { get; } = new();

        /// <summary>
        /// Why there is no table (the output comes from a stored bit, or it reads too many
        /// inputs to show), or empty when there is one.
        /// </summary>
        public string Refused { get; init; } = "";
    }

    /// <summary>
    /// Makes truth tables from a chip's behaviour formulas. The table is worked out by trying
    /// every input level, then made short the way the datasheets write it: rows that differ in
    /// one input only and give the same output become one row with X in that input (the
    /// Quine-McCluskey method: all prime terms, then the terms that alone cover a row, then
    /// the term covering the most rows still open, until every row is covered).
    /// </summary>
    public static class ChipTruthTables
    {
        /// <summary>
        /// The most inputs (enable pins not counted) a table is made for: 8 inputs are 256 rows
        /// to work through. A wider output (the 74181) gets no table and says why.
        /// </summary>
        public static int MaxInputs => ToolSettings.Current.TruthTableMaxInputs; // settings file, truthTable.maxInputs (default 8)

        /// <summary>
        /// The truth table of one output.
        /// </summary>
        /// <param name="chip">
        /// The chip, with its behaviour.
        /// </param>
        /// <param name="output">
        /// The output, one of the behaviour's outputs.
        /// </param>
        /// <returns>
        /// The table; when there is none, <see cref="TruthTable.Refused"/> says why.
        /// </returns>
        /// <exception cref="ArgumentException">
        /// The chip has no behaviour.
        /// </exception>
        public static TruthTable Of(ChipInfo chip, BehaviourOutput output)
        {
            ChipBehaviour b = chip.Behaviour ?? throw new ArgumentException("Chip " + chip.Id + " has no behaviour.", nameof(chip));
            List<string> pinKeys = PinKeys(chip);
            List<string> names = b.Names(pinKeys);
            if (!ChipFormula.TryParse(output.Formula, names, out ChipFormula? f, out string? error))
                return new TruthTable { Output = output.Pin, Refused = "the formula is not read (" + error + ")" };
            Dictionary<string, FormulaNode> internals = Internals(b, names);
            List<string> leaves = new();
            Leaves(f!.Expression, internals, leaves, 0);
            for (int i = 0; i < leaves.Count; i++)
            {
                if (pinKeys.IndexOf(leaves[i]) < 0)
                    return new TruthTable { Output = output.Pin, Refused = "it is worked out from " + leaves[i] + ", which is stored or measured, not a pin" };
            }
            OutputEnable? oe = output.OutputEnable;
            if (oe != null && oe.When.Length > 0)
                return new TruthTable { Output = output.Pin, Refused = "it is switched on by " + oe.When + ", which reads stored bits" };
            List<string> data = new();
            for (int i = 0; i < leaves.Count; i++)
            {
                if (!IsEnablePin(oe, leaves[i]))
                    data.Add(leaves[i]);
            }
            if (data.Count > MaxInputs)
                return new TruthTable { Output = output.Pin, Refused = data.Count + " inputs, too many rows to show; the formula says it" };

            TruthTable t = new() { Output = output.Pin };
            t.Columns.AddRange(data);
            int enables = oe == null ? 0 : oe.Pins.Count;
            for (int i = 0; i < enables; i++)
                t.Columns.Add(oe!.Pins[i].Pin);

            // one row per enable pin that switches the output off: that pin inactive, the rest X
            string disabled = oe == null ? "" : oe.Disabled == "Z" ? "Z" : oe.Disabled == "1" ? "H" : "L";
            for (int k = 0; k < enables; k++)
            {
                TruthRow r = new() { Output = disabled };
                for (int c = 0; c < t.Columns.Count; c++)
                    r.Inputs.Add(c == data.Count + k ? (oe!.Pins[k].Active == "low" ? "H" : "L") : "X");
                t.Rows.Add(r);
            }

            // every level of the data inputs, the enable pins at their active level
            int n = data.Count;
            int count = 1 << n;
            Dictionary<string, bool> levels = new(StringComparer.Ordinal);
            for (int k = 0; k < enables; k++)
                levels[oe!.Pins[k].Pin] = oe.Pins[k].Active != "low";
            bool[] high = new bool[count];
            for (int m = 0; m < count; m++)
            {
                for (int i = 0; i < n; i++)
                    levels[data[i]] = ((m >> (n - 1 - i)) & 1) == 1;
                high[m] = Evaluate(f.Expression, levels, internals, 0);
            }
            List<TruthRow> rows = new();
            AddCover(high, true, n, enables, oe, rows);
            AddCover(high, false, n, enables, oe, rows);
            rows.Sort(CompareRows);
            t.Rows.AddRange(rows);
            return t;
        }

        /// <summary>
        /// The pin keys of a chip (<c>/NAME</c> for a pin drawn with a bar), in file order.
        /// </summary>
        /// <param name="chip">
        /// The chip.
        /// </param>
        /// <returns>
        /// The keys.
        /// </returns>
        public static List<string> PinKeys(ChipInfo chip)
        {
            List<string> keys = new(chip.Pins.Count);
            for (int i = 0; i < chip.Pins.Count; i++)
                keys.Add(chip.Pins[i].Key);
            return keys;
        }

        /// <summary>
        /// The pins and stored names a formula reads in the end, with every internal step taken
        /// apart into what it reads, each name once, in the order they are first read.
        /// </summary>
        /// <param name="node">
        /// The formula's expression.
        /// </param>
        /// <param name="internals">
        /// The internal steps by name.
        /// </param>
        /// <param name="into">
        /// The list to add to.
        /// </param>
        /// <param name="depth">
        /// How deep the internal steps go so far (a loop of steps is refused).
        /// </param>
        /// <exception cref="InvalidOperationException">
        /// The internal steps read each other in a loop.
        /// </exception>
        public static void Leaves(FormulaNode node, Dictionary<string, FormulaNode> internals, List<string> into, int depth)
        {
            if (depth > 64)
                throw new InvalidOperationException("The internal steps read each other in a loop.");
            if (node.Kind == FormulaKind.Pin)
            {
                if (internals.TryGetValue(node.Pin, out FormulaNode? step))
                    Leaves(step, internals, into, depth + 1);
                else if (!into.Contains(node.Pin))
                    into.Add(node.Pin);
                return;
            }
            for (int i = 0; i < node.Children.Count; i++)
                Leaves(node.Children[i], internals, into, depth);
        }

        /// <summary>
        /// Reads the behaviour's internal steps (an adder's carries) by name.
        /// </summary>
        /// <param name="b">
        /// The behaviour.
        /// </param>
        /// <param name="names">
        /// Every name a formula may read (<see cref="ChipBehaviour.Names"/>).
        /// </param>
        /// <returns>
        /// The steps by name.
        /// </returns>
        /// <exception cref="InvalidOperationException">
        /// A step's formula is not read (the chip file check, ChipBehaviourTests, refuses that).
        /// </exception>
        public static Dictionary<string, FormulaNode> Internals(ChipBehaviour b, List<string> names)
        {
            Dictionary<string, FormulaNode> map = new(StringComparer.Ordinal);
            for (int i = 0; i < b.Internal.Count; i++)
            {
                if (!ChipFormula.TryParse(b.Internal[i].Formula, names, out ChipFormula? step, out string? error))
                    throw new InvalidOperationException("Internal step " + b.Internal[i].Formula + " is not read: " + error);
                map[step!.Target] = step.Expression;
            }
            return map;
        }

        private static bool IsEnablePin(OutputEnable? oe, string pin)
        {
            for (int i = 0; oe != null && i < oe.Pins.Count; i++)
            {
                if (oe.Pins[i].Pin == pin)
                    return true;
            }
            return false;
        }

        private static bool Evaluate(FormulaNode node, Dictionary<string, bool> levels, Dictionary<string, FormulaNode> internals, int depth)
        {
            switch (node.Kind)
            {
                case FormulaKind.Pin:
                    if (internals.TryGetValue(node.Pin, out FormulaNode? step))
                        return Evaluate(step, levels, internals, depth + 1);
                    return levels[node.Pin];
                case FormulaKind.Constant:
                    return node.Value;
                case FormulaKind.Not:
                    return !Evaluate(node.Children[0], levels, internals, depth);
                case FormulaKind.And:
                    for (int i = 0; i < node.Children.Count; i++)
                    {
                        if (!Evaluate(node.Children[i], levels, internals, depth))
                            return false;
                    }
                    return true;
                case FormulaKind.Or:
                    for (int i = 0; i < node.Children.Count; i++)
                    {
                        if (Evaluate(node.Children[i], levels, internals, depth))
                            return true;
                    }
                    return false;
                case FormulaKind.Xor:
                    bool odd = false;
                    for (int i = 0; i < node.Children.Count; i++)
                        odd ^= Evaluate(node.Children[i], levels, internals, depth);
                    return odd;
                default:
                    throw new InvalidOperationException("Formula step kind " + node.Kind + " cannot be worked out.");
            }
        }

        // the rows giving one output level, as few short rows as the method finds
        private static void AddCover(bool[] high, bool level, int n, int enables, OutputEnable? oe, List<TruthRow> rows)
        {
            int full = (1 << n) - 1;
            List<int> minterms = new();
            for (int m = 0; m < high.Length; m++)
            {
                if (high[m] == level)
                    minterms.Add(m);
            }
            if (minterms.Count == 0)
                return;

            // all prime terms: a term is (value, care); merge pairs that differ in one cared bit
            List<long> current = new(minterms.Count);
            for (int i = 0; i < minterms.Count; i++)
                current.Add(Term(minterms[i], full));
            List<long> primes = new();
            while (current.Count > 0)
            {
                bool[] used = new bool[current.Count];
                List<long> next = new();
                for (int i = 0; i < current.Count; i++)
                {
                    int vi = Value(current[i]), ci = Care(current[i]);
                    for (int j = i + 1; j < current.Count; j++)
                    {
                        if (Care(current[j]) != ci)
                            continue;
                        int diff = vi ^ Value(current[j]);
                        if (diff == 0 || (diff & (diff - 1)) != 0)
                            continue;
                        long merged = Term(vi & ~diff, ci & ~diff);
                        if (!next.Contains(merged))
                            next.Add(merged);
                        used[i] = true;
                        used[j] = true;
                    }
                }
                for (int i = 0; i < current.Count; i++)
                {
                    if (!used[i] && !primes.Contains(current[i]))
                        primes.Add(current[i]);
                }
                current = next;
            }

            // the terms that alone cover a row, then the one covering most open rows
            bool[] covered = new bool[minterms.Count];
            List<long> chosen = new();
            for (int r = 0; r < minterms.Count; r++)
            {
                int only = -1, hits = 0;
                for (int p = 0; p < primes.Count; p++)
                {
                    if (Covers(primes[p], minterms[r]))
                    {
                        hits++;
                        only = p;
                    }
                }
                if (hits == 1 && !chosen.Contains(primes[only]))
                    chosen.Add(primes[only]);
            }
            MarkCovered(chosen, minterms, covered);
            while (true)
            {
                int best = -1, bestCount = 0;
                for (int p = 0; p < primes.Count; p++)
                {
                    int c = 0;
                    for (int r = 0; r < minterms.Count; r++)
                    {
                        if (!covered[r] && Covers(primes[p], minterms[r]))
                            c++;
                    }
                    if (c > bestCount)
                    {
                        best = p;
                        bestCount = c;
                    }
                }
                if (best < 0)
                    break;
                chosen.Add(primes[best]);
                MarkCovered(chosen, minterms, covered);
            }

            for (int i = 0; i < chosen.Count; i++)
            {
                TruthRow row = new() { Output = level ? "H" : "L" };
                int v = Value(chosen[i]), c = Care(chosen[i]);
                for (int col = 0; col < n; col++)
                {
                    int bit = 1 << (n - 1 - col);
                    row.Inputs.Add((c & bit) == 0 ? "X" : (v & bit) != 0 ? "H" : "L");
                }
                for (int k = 0; k < enables; k++)
                    row.Inputs.Add(oe!.Pins[k].Active == "low" ? "L" : "H");
                rows.Add(row);
            }
        }

        private static void MarkCovered(List<long> chosen, List<int> minterms, bool[] covered)
        {
            for (int r = 0; r < minterms.Count; r++)
            {
                for (int p = 0; !covered[r] && p < chosen.Count; p++)
                    covered[r] = Covers(chosen[p], minterms[r]);
            }
        }

        private static long Term(int value, int care) => ((long)care << 32) | (uint)value;

        private static int Value(long term) => (int)(term & 0xFFFFFFFF);

        private static int Care(long term) => (int)(term >> 32);

        private static bool Covers(long term, int minterm) => (minterm & Care(term)) == Value(term);

        // L before H before X, column by column, so the rows read in the datasheets' order
        private static int CompareRows(TruthRow a, TruthRow b)
        {
            for (int i = 0; i < a.Inputs.Count && i < b.Inputs.Count; i++)
            {
                int d = Rank(a.Inputs[i]).CompareTo(Rank(b.Inputs[i]));
                if (d != 0)
                    return d;
            }
            return 0;
        }

        private static int Rank(string level) => level == "L" ? 0 : level == "H" ? 1 : 2;
    }
}
