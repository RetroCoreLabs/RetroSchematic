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
    /// One part of a group of alike outputs that has inputs of its own (one half of a 74153).
    /// </summary>
    public sealed class HowSection
    {
        /// <summary>
        /// "half 1", "half 2", or "section 3" when there are more than two.
        /// </summary>
        public string Title { get; init; } = "";

        /// <summary>
        /// Its own pins: the inputs not shared with the other sections, its enable pins, then
        /// its output.
        /// </summary>
        public List<string> Pins { get; } = new();
    }

    /// <summary>
    /// Outputs that work the same way with other pins (the four NAND gates of a 7400, the two
    /// halves of a 74153), shown as one truth table.
    /// </summary>
    public sealed class HowGroup
    {
        /// <summary>
        /// The outputs, the first one the table is made for.
        /// </summary>
        public List<string> Outputs { get; } = new();

        /// <summary>
        /// The first output's formula as the chip file writes it.
        /// </summary>
        public string Formula { get; init; } = "";

        /// <summary>
        /// The first output's truth table (or why there is none).
        /// </summary>
        public TruthTable Table { get; init; } = new();

        /// <summary>
        /// The inputs every output of the group reads (the select inputs of a 74153), or empty.
        /// </summary>
        public List<string> Shared { get; } = new();

        /// <summary>
        /// The band over the shared inputs: "select (both halves)" for two sections,
        /// "select (all 4 sections)" for more; empty when nothing is shared.
        /// </summary>
        public string Band { get; init; } = "";

        /// <summary>
        /// One section per output when inputs are shared; empty otherwise.
        /// </summary>
        public List<HowSection> Sections { get; } = new();
    }

    /// <summary>
    /// One line of the "How it works" card that is not a table row.
    /// </summary>
    public sealed class HowRow
    {
        /// <summary>
        /// "enable", "clock", "async", "output", "one-shot" or "memory".
        /// </summary>
        public string Kind { get; init; } = "";

        /// <summary>
        /// The line.
        /// </summary>
        public string Text { get; init; } = "";
    }

    /// <summary>
    /// The "How it works" card for a chip, made from its behaviour data alone (never written
    /// by hand per chip): one sentence, the truth tables of the outputs worked out from the
    /// inputs, and lines for output enables, clock edges, at-once set and clear rules and the
    /// outputs read from stored bits.
    /// </summary>
    public sealed class ChipHowItWorks
    {
        /// <summary>
        /// The one-sentence summary.
        /// </summary>
        public string Sentence { get; init; } = "";

        /// <summary>
        /// The groups of alike outputs, each with its table.
        /// </summary>
        public List<HowGroup> Groups { get; } = new();

        /// <summary>
        /// The other lines: enable, clock, at-once and stored-output lines.
        /// </summary>
        public List<HowRow> Rows { get; } = new();

        /// <summary>
        /// Makes the card for a chip.
        /// </summary>
        /// <param name="chip">
        /// The chip.
        /// </param>
        /// <returns>
        /// The card, or null when the chip file has no behaviour.
        /// </returns>
        public static ChipHowItWorks? Of(ChipInfo chip)
        {
            ChipBehaviour? b = chip.Behaviour;
            if (b == null)
                return null;
            if (b.Kind != "logic")
                return new ChipHowItWorks { Sentence = "No logic behaviour: " + b.Reason };
            List<string> keys = ChipTruthTables.PinKeys(chip);
            List<string> names = b.Names(keys);
            Dictionary<string, FormulaNode> internals = ChipTruthTables.Internals(b, names);

            ChipHowItWorks how = new() { Sentence = SentenceOf(chip, b) };

            // group the outputs by the shape of their formula and enable
            List<string> shapes = new();
            List<List<int>> members = new();
            List<List<string>> leavesOf = new();
            for (int i = 0; i < b.Outputs.Count; i++)
            {
                BehaviourOutput o = b.Outputs[i];
                List<string> leaves = new();
                string shape = o.Formula;
                if (ChipFormula.TryParse(o.Formula, names, out ChipFormula? f, out _))
                {
                    ChipTruthTables.Leaves(f!.Expression, internals, leaves, 0);
                    List<string> order = new();
                    StringBuilder sb = new();
                    Shape(f.Expression, order, sb);
                    sb.Append('|').Append(o.Type);
                    for (int k = 0; o.OutputEnable != null && k < o.OutputEnable.Pins.Count; k++)
                        sb.Append('|').Append(o.OutputEnable.Pins[k].Active);
                    sb.Append('|').Append(o.OutputEnable?.Disabled ?? "").Append('|').Append(o.OutputEnable?.When ?? "");
                    shape = sb.ToString();
                }
                for (int k = 0; o.OutputEnable != null && k < o.OutputEnable.Pins.Count; k++)
                {
                    if (!leaves.Contains(o.OutputEnable.Pins[k].Pin))
                        leaves.Add(o.OutputEnable.Pins[k].Pin);
                }
                leavesOf.Add(leaves);
                int at = shapes.IndexOf(shape);
                if (at < 0)
                {
                    shapes.Add(shape);
                    members.Add(new List<int> { i });
                }
                else
                {
                    members[at].Add(i);
                }
            }

            for (int g = 0; g < members.Count; g++)
            {
                List<int> m = members[g];
                BehaviourOutput first = b.Outputs[m[0]];
                List<string> shared = new();
                if (m.Count > 1)
                {
                    List<string> l0 = leavesOf[m[0]];
                    for (int i = 0; i < l0.Count; i++)
                    {
                        bool inAll = true;
                        for (int k = 1; k < m.Count && inAll; k++)
                            inAll = leavesOf[m[k]].Contains(l0[i]);
                        if (inAll && keys.IndexOf(l0[i]) >= 0)
                            shared.Add(l0[i]);
                    }
                }
                HowGroup group = new()
                {
                    Formula = first.Formula,
                    Table = ChipTruthTables.Of(chip, first),
                    Band = shared.Count == 0 ? "" : m.Count == 2 ? "select (both halves)" : "select (all " + m.Count.ToString(CultureInfo.InvariantCulture) + " sections)",
                };
                for (int k = 0; k < m.Count; k++)
                    group.Outputs.Add(b.Outputs[m[k]].Pin);
                group.Shared.AddRange(shared);
                for (int k = 0; shared.Count > 0 && k < m.Count; k++)
                {
                    HowSection s = new() { Title = (m.Count == 2 ? "half " : "section ") + (k + 1).ToString(CultureInfo.InvariantCulture) };
                    List<string> leaves = leavesOf[m[k]];
                    for (int i = 0; i < leaves.Count; i++)
                    {
                        if (!shared.Contains(leaves[i]) && keys.IndexOf(leaves[i]) >= 0)
                            s.Pins.Add(leaves[i]);
                    }
                    s.Pins.Add(b.Outputs[m[k]].Pin);
                    group.Sections.Add(s);
                }
                how.Groups.Add(group);

                // an output with no table: its enable and its formula as lines
                if (group.Table.Refused.Length > 0)
                {
                    for (int k = 0; k < m.Count; k++)
                    {
                        BehaviourOutput o = b.Outputs[m[k]];
                        how.Rows.Add(new HowRow { Kind = "output", Text = o.Formula });
                        if (o.OutputEnable != null)
                            how.Rows.Add(new HowRow { Kind = "enable", Text = EnableText(o) });
                    }
                }
            }

            for (int i = 0; i < b.Stored.Count; i++)
                AddStored(b.Stored[i], how.Rows);
            if (b.Memory != null)
            {
                how.Rows.Add(new HowRow
                {
                    Kind = "memory",
                    Text = b.Memory.Name + ": " + b.Memory.Words.ToString(CultureInfo.InvariantCulture) + " words of "
                        + b.Memory.Width.ToString(CultureInfo.InvariantCulture) + " bits, address " + string.Join(", ", b.Memory.Address),
                });
            }
            return how;
        }

        /// <summary>
        /// The word for a clock edge: "up (L->H)", "down (H->L)", "while high", "while low".
        /// </summary>
        /// <param name="edge">
        /// The edge as the chip file writes it.
        /// </param>
        /// <returns>
        /// The words.
        /// </returns>
        public static string EdgeWords(string edge) => edge switch
        {
            "rising" => "up (L->H)",
            "falling" => "down (H->L)",
            "level-high" => "while high",
            "level-low" => "while low",
            _ => edge,
        };

        private static string SentenceOf(ChipInfo chip, ChipBehaviour b)
        {
            int inputs = 0;
            for (int i = 0; i < chip.Pins.Count; i++)
            {
                string r = chip.Pins[i].Role;
                if (r == "input" || r == "clock" || r == "enable")
                    inputs++;
            }
            StringBuilder sb = new();
            sb.Append(chip.Title.Length > 0 ? chip.Title : chip.Id).Append(": ");
            sb.Append(Count(b.Outputs.Count, "output", "outputs")).Append(" from ").Append(Count(inputs, "input", "inputs"));
            if (b.Stored.Count > 0)
            {
                List<string> clocks = new();
                for (int i = 0; i < b.Stored.Count; i++)
                {
                    ClockRule? c = b.Stored[i].Clock;
                    string who = c == null ? "" : c.Pin.Length > 0 ? c.Pin : c.When;
                    if (who.Length > 0 && !clocks.Contains(who))
                        clocks.Add(who);
                }
                sb.Append(", ").Append(Count(b.Stored.Count, "stored bit", "stored bits"));
                if (clocks.Count > 0)
                    sb.Append(" changed by ").Append(string.Join(", ", clocks));
            }
            int enabled = 0;
            for (int i = 0; i < b.Outputs.Count; i++)
            {
                if (b.Outputs[i].OutputEnable != null)
                    enabled++;
            }
            if (enabled > 0)
                sb.Append(", ").Append(enabled == b.Outputs.Count ? "every output" : Count(enabled, "output", "outputs")).Append(" switched off by an enable");
            sb.Append('.');
            return sb.ToString();
        }

        private static string Count(int n, string one, string many) => n.ToString(CultureInfo.InvariantCulture) + " " + (n == 1 ? one : many);

        private static string EnableText(BehaviourOutput o)
        {
            OutputEnable oe = o.OutputEnable!;
            string off = oe.Disabled == "Z" ? "floats (Z)" : oe.Disabled == "1" ? "is high" : "is low";
            List<string> parts = new();
            for (int i = 0; i < oe.Pins.Count; i++)
                parts.Add(oe.Pins[i].Pin + " " + (oe.Pins[i].Active == "low" ? "high" : "low"));
            if (oe.When.Length > 0)
                parts.Add("NOT (" + oe.When + ")");
            return string.Join(" or ", parts) + ": " + o.Pin + " " + off;
        }

        private static void AddStored(StoredBit s, List<HowRow> rows)
        {
            if (s.Kind == "one-shot")
            {
                string trigger = s.Clock == null ? "" : (s.Clock.Pin.Length > 0 ? s.Clock.Pin : s.Clock.When) + " " + EdgeWords(s.Clock.Edge) + " starts it; ";
                rows.Add(new HowRow { Kind = "one-shot", Text = s.Name + ": " + trigger + "pulse " + s.PulseWidth + (s.Retriggerable ? "; a new trigger starts it again" : "") });
            }
            else if (s.Clock != null && s.Next.Length > 0)
            {
                string who = s.Clock.Pin.Length > 0 ? s.Clock.Pin : "(" + s.Clock.When + ")";
                rows.Add(new HowRow { Kind = "clock", Text = who + " " + EdgeWords(s.Clock.Edge) + ": " + s.Next });
            }
            if (s.Set != null)
                rows.Add(new HowRow { Kind = "async", Text = s.Set.Pin + " " + s.Set.Active + ": " + s.Name + " = 1 at once" });
            if (s.Clear != null)
                rows.Add(new HowRow { Kind = "async", Text = s.Clear.Pin + " " + s.Clear.Active + ": " + s.Name + " = 0 at once" });
            if (s.Set != null && s.Clear != null)
                rows.Add(new HowRow { Kind = "async", Text = s.Set.Pin + " and " + s.Clear.Pin + " both acting: " + s.WhenSetAndClear });
            for (int i = 0; i < s.Async.Count; i++)
                rows.Add(new HowRow { Kind = "async", Text = s.Async[i].When + ": " + s.Name + " = " + s.Async[i].Value + " at once" });
        }

        // the formula with each name replaced by the order it is first met in
        private static void Shape(FormulaNode node, List<string> order, StringBuilder sb)
        {
            switch (node.Kind)
            {
                case FormulaKind.Pin:
                    int at = order.IndexOf(node.Pin);
                    if (at < 0)
                    {
                        order.Add(node.Pin);
                        at = order.Count - 1;
                    }
                    sb.Append('$').Append(at.ToString(CultureInfo.InvariantCulture));
                    return;
                case FormulaKind.Constant:
                    sb.Append(node.Value ? '1' : '0');
                    return;
                default:
                    sb.Append(node.Kind.ToString()).Append('(');
                    for (int i = 0; i < node.Children.Count; i++)
                    {
                        if (i > 0)
                            sb.Append(',');
                        Shape(node.Children[i], order, sb);
                    }
                    sb.Append(')');
                    return;
            }
        }
    }
}
