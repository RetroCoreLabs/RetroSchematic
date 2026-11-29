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
    /// Runs a simulator script: one step per line, # starts a comment.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The steps:
    /// - <c>set TARGET VALUE</c>: a connector pin (P.11) or a signal (IOXE_0) to 0, 1, X or Z
    /// - <c>wait TIME</c>: run time on (TIME is a number and ns, us or ms: 500 ns)
    /// - <c>stable [TIME]</c>: run until nothing changes, at most TIME (1 ms when not given)
    /// - <c>pulse TARGET VALUE TIME</c>: set, wait TIME, then set back what it was before
    /// - <c>expect TARGET VALUE</c>: check a signal, connector pin or chip pin (13E.9)
    /// - <c>read TARGET</c>: the value and why
    /// - <c>switch REF LEVER on|off</c>: set a switch lever; this starts the simulation again
    /// - <c>watch TARGET ...</c>: signals for the timing record and the VCD file
    /// </para>
    /// </remarks>
    public static class SimScript
    {
        /// <summary>
        /// Runs a script.
        /// </summary>
        /// <param name="sim">
        /// The simulation.
        /// </param>
        /// <param name="script">
        /// The steps, one per line.
        /// </param>
        /// <returns>
        /// The result: a line per step, the failures, the timing record and the VCD text.
        /// </returns>
        /// <exception cref="ArgumentException">
        /// A step cannot be read; the message names the line.
        /// </exception>
        public static SimScriptResult Run(LogicSim sim, string script) => Run(sim, script, null);

        /// <summary>
        /// Runs a script and records each pin change, each moment the simulator works things out,
        /// and each check, with its time, for the Verilog test bench (VerilogTestBench).
        /// </summary>
        internal static SimScriptResult Run(LogicSim sim, string script, List<SimScriptStep>? record)
        {
            SimScriptResult result = new();
            StringBuilder sb = new();
            List<string> watch = new();
            List<SimValue> start = new();
            long watchTime = 0;
            int startChange = sim.Changes.Count;
            string[] lines = script.Replace("\r", "", StringComparison.Ordinal).Split('\n');
            for (int li = 0; li < lines.Length; li++)
            {
                string line = lines[li];
                int hash = line.IndexOf('#');
                if (hash >= 0)
                    line = line.Substring(0, hash);
                string[] w = line.Split(' ', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
                if (w.Length == 0)
                    continue;
                string where = "line " + (li + 1).ToString(CultureInfo.InvariantCulture) + " (" + line.Trim() + ")";
                sb.Append('[').Append(LogicSim.TimeText(sim.NowPs)).Append("] ").Append(line.Trim()).Append(": ");
                try
                {
                    switch (w[0].ToLowerInvariant())
                    {
                        case "set":
                            Need(w, 3, where);
                            record?.Add(new SimScriptStep(SimStepKind.Set, sim.NowPs, w[1], Value(w[2], where)));
                            sb.Append(sim.Set(w[1], Value(w[2], where)));
                            break;
                        case "wait":
                            Need(w, 3, where);
                            record?.Add(new SimScriptStep(SimStepKind.Settle, sim.NowPs, "", SimValue.NotDriven));
                            sim.RunFor(Time(w[1], w[2], where));
                            sb.Append("now ").Append(LogicSim.TimeText(sim.NowPs));
                            break;
                        case "stable":
                        {
                            long max = w.Length >= 3 ? Time(w[1], w[2], where) : 1_000_000_000;
                            record?.Add(new SimScriptStep(SimStepKind.Settle, sim.NowPs, "", SimValue.NotDriven));
                            bool stable = sim.RunUntilStable(max);
                            sb.Append(stable ? "stable at " + LogicSim.TimeText(sim.NowPs) : "NOT stable after " + LogicSim.TimeText(max) + "; still changing");
                            break;
                        }
                        case "pulse":
                        {
                            Need(w, 5, where);
                            // what the script set it to before (Z: not driven, or no force)
                            SimValue before = sim.SetValueOf(w[1]);
                            record?.Add(new SimScriptStep(SimStepKind.Set, sim.NowPs, w[1], Value(w[2], where)));
                            sim.Set(w[1], Value(w[2], where));
                            record?.Add(new SimScriptStep(SimStepKind.Settle, sim.NowPs, "", SimValue.NotDriven));
                            sim.RunFor(Time(w[3], w[4], where));
                            record?.Add(new SimScriptStep(SimStepKind.Set, sim.NowPs, w[1], before));
                            sim.Set(w[1], before);
                            sb.Append(w[1]).Append(' ').Append(w[2]).Append(" for ").Append(w[3]).Append(' ').Append(w[4])
                                .Append(", back to ").Append(SimValues.Letter(before));
                            break;
                        }
                        case "expect":
                        {
                            Need(w, 3, where);
                            SimValue want = Value(w[2], where);
                            // what was set just before happens now
                            record?.Add(new SimScriptStep(SimStepKind.Settle, sim.NowPs, "", SimValue.NotDriven));
                            sim.RunFor(0);
                            SimValue got = sim.Read(w[1]);
                            record?.Add(new SimScriptStep(SimStepKind.Check, sim.NowPs, w[1], want));
                            if (got == want)
                            {
                                sb.Append("ok, ").Append(SimValues.Letter(got));
                            }
                            else
                            {
                                string fail = "FAILED: " + w[1] + " is " + SimValues.Letter(got) + ", expected " + SimValues.Letter(want) + " at " + LogicSim.TimeText(sim.NowPs) + "\n" + sim.Explain(w[1]);
                                result.Failures.Add(fail);
                                sb.Append(fail);
                            }
                            break;
                        }
                        case "read":
                            Need(w, 2, where);
                            record?.Add(new SimScriptStep(SimStepKind.Settle, sim.NowPs, "", SimValue.NotDriven));
                            sim.RunFor(0);
                            sb.Append(sim.Explain(w[1]));
                            break;
                        case "switch":
                        {
                            Need(w, 4, where);
                            if (!int.TryParse(w[2], NumberStyles.Integer, CultureInfo.InvariantCulture, out int lever))
                                throw new ArgumentException(where + ": the lever is not a number.");
                            bool on = w[3].Equals("on", StringComparison.OrdinalIgnoreCase) ? true
                                : w[3].Equals("off", StringComparison.OrdinalIgnoreCase) ? false
                                : throw new ArgumentException(where + ": a lever is on or off.");
                            if (record != null)
                            {
                                // a lever is set before the card is powered: in Verilog it is part of the design
                                for (int k = 0; k < record.Count; k++)
                                {
                                    if (record[k].Kind != SimStepKind.Switch)
                                        throw new ArgumentException(where + ": for a test bench every switch step comes before the other steps.");
                                }
                                record.Add(new SimScriptStep(SimStepKind.Switch, 0, w[1] + "#" + w[2], on ? SimValue.High : SimValue.Low));
                            }
                            sim.SetSwitch(w[1], lever, on);
                            startChange = 0;
                            sb.Append("switch ").Append(w[1]).Append(" lever ").Append(w[2]).Append(' ').Append(w[3]).Append("; simulation started again at 0");
                            break;
                        }
                        case "watch":
                            for (int k = 1; k < w.Length; k++)
                            {
                                // checks that the target exists
                                start.Add(sim.Read(w[k]));
                                watch.Add(w[k]);
                                watchTime = sim.NowPs;
                            }
                            sb.Append("watching ").Append(w.Length - 1);
                            break;
                        default:
                            throw new ArgumentException(where + ": the step " + w[0] + " is not known (set, wait, stable, pulse, expect, read, switch, watch).");
                    }
                }
                catch (ArgumentException e) when (!e.Message.StartsWith("line ", StringComparison.Ordinal))
                {
                    throw new ArgumentException(where + ": " + e.Message, e);
                }
                sb.Append('\n');
            }
            result.Steps = sb.ToString();
            result.Timing = Timing(sim, watch, startChange);
            result.Vcd = Vcd(sim, watch, start, watchTime, startChange);
            return result;
        }

        private static void Need(string[] w, int count, string where)
        {
            if (w.Length < count)
                throw new ArgumentException(where + ": the step needs " + (count - 1) + " words after " + w[0] + ".");
        }

        private static SimValue Value(string text, string where)
        {
            if (!SimValues.TryParse(text, out SimValue v))
                throw new ArgumentException(where + ": " + text + " is not 0, 1, X or Z.");
            return v;
        }

        private static long Time(string number, string unit, string where)
        {
            if (!double.TryParse(number, NumberStyles.Float, CultureInfo.InvariantCulture, out double v) || v < 0)
                throw new ArgumentException(where + ": " + number + " is not a time.");
            double scale = unit.ToLowerInvariant() switch
            {
                "ps" => 1,
                "ns" => 1e3,
                "us" or "µs" => 1e6,
                "ms" => 1e9,
                _ => throw new ArgumentException(where + ": the unit " + unit + " is not ps, ns, us or ms."),
            };
            return (long)Math.Round(v * scale);
        }

        // the line keys of the watched targets, as the change records name them
        private static List<string> Keys(LogicSim sim, List<string> watch)
        {
            List<string> keys = new();
            for (int i = 0; i < watch.Count; i++)
                keys.Add(sim.LineKey(watch[i]));
            return keys;
        }

        private static string Timing(LogicSim sim, List<string> watch, int from)
        {
            if (watch.Count == 0)
                return "";
            List<string> keys = Keys(sim, watch);
            StringBuilder sb = new();
            IReadOnlyList<SimChange> ch = sim.Changes;
            for (int i = from; i < ch.Count; i++)
            {
                int k = keys.IndexOf(ch[i].Net);
                if (k < 0)
                    continue;
                sb.Append(LogicSim.TimeText(ch[i].TimePs)).Append(' ').Append(watch[k]).Append(" = ").Append(SimValues.Letter(ch[i].Value)).Append('\n');
            }
            return sb.ToString();
        }

        private static string Vcd(LogicSim sim, List<string> watch, List<SimValue> start, long watchTime, int from)
        {
            if (watch.Count == 0)
                return "";
            List<string> keys = Keys(sim, watch);
            StringBuilder sb = new();
            sb.Append("$timescale 1ps $end\n$scope module sheet $end\n");
            for (int i = 0; i < watch.Count; i++)
                sb.Append("$var wire 1 ").Append(Id(i)).Append(' ').Append(watch[i].Replace(' ', '_')).Append(" $end\n");
            sb.Append("$upscope $end\n$enddefinitions $end\n");
            // the values when the watch began
            sb.Append('#').Append(watchTime.ToString(CultureInfo.InvariantCulture)).Append("\n$dumpvars\n");
            for (int i = 0; i < start.Count; i++)
                sb.Append(VcdLetter(start[i])).Append(Id(i)).Append('\n');
            sb.Append("$end\n");
            IReadOnlyList<SimChange> ch = sim.Changes;
            long last = watchTime;
            for (int i = from; i < ch.Count; i++)
            {
                int k = keys.IndexOf(ch[i].Net);
                if (k < 0 || ch[i].TimePs < watchTime)
                    continue;
                long t = ch[i].TimePs;
                if (t != last)
                {
                    sb.Append('#').Append(t.ToString(CultureInfo.InvariantCulture)).Append('\n');
                    last = t;
                }
                sb.Append(VcdLetter(ch[i].Value)).Append(Id(k)).Append('\n');
            }
            return sb.ToString();
        }

        private static char VcdLetter(SimValue v) => v switch
        {
            SimValue.Low => '0',
            SimValue.High => '1',
            SimValue.Unknown => 'x',
            _ => 'z',
        };

        private static string Id(int i) => ((char)('!' + (i % 90))).ToString() + (i >= 90 ? (i / 90).ToString(CultureInfo.InvariantCulture) : "");
    }
}
