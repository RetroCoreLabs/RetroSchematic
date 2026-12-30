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
    /// - <c>condition CHIP.NAME on|off|x</c>: hold a chip's analog condition (a line receiver's input level) on
    ///   or off, or back to unknown; this starts the simulation again.
    /// - <c>watch TARGET ...</c>: signals for the timing record and the VCD file
    /// - <c>mode delays|logic-only</c>: with datasheet delays, or every gate at once; starts again at 0
    /// - <c>bus nd-100|nord-10</c>: names the bus, which picks the bus catalogue; bus steps need it
    /// - <c>set GROUP = NUMBER</c>: every line of a group (BD, BA) at once; Z lets them go
    /// - <c>pulse SIGNAL TIME</c>: a strobe of a bus signal (active, TIME, then not active)
    /// - <c>read GROUP</c> and <c>expect GROUP = NUMBER</c>: a group as a number, X and Z bits named
    /// - <c>iox write ADDRESS VALUE</c>, <c>iox read ADDRESS [wda=VALUE]</c>: the cycle the bus catalogue writes down
    /// - <c>await SIGNAL active|inactive max TIME</c>: runs until a bus signal is at that level; fails at TIME
    /// - <c>expect no timing faults</c>: fails when the run so far broke a setup, hold or pulse-width limit
    /// A target with spaces goes in double quotes; CONNECTOR.SIGNAL (P.BFQ1) is that connector's
    /// pin of the signal. Once a bus is named, a bus signal name (IOXE, BIOXE) is its backplane pin.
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
            RunState st = new(sim, record);
            st.StartChange = sim.Changes.Count;
            string[] lines = script.Replace("\r", "", StringComparison.Ordinal).Split('\n');
            for (int li = 0; li < lines.Length; li++)
            {
                string line = lines[li];
                int hash = line.IndexOf('#');
                if (hash >= 0)
                    line = line.Substring(0, hash);
                string[] w = Words(line);
                if (w.Length == 0)
                    continue;
                string where = "line " + (li + 1).ToString(CultureInfo.InvariantCulture) + " (" + line.Trim() + ")";
                SimStepResult sr = new() { Line = li + 1, Step = line.Trim(), TimePs = sim.NowPs };
                st.Sb.Append('[').Append(LogicSim.TimeText(sim.NowPs)).Append("] ").Append(line.Trim()).Append(": ");
                int text = st.Sb.Length;
                int failures = st.Result.Failures.Count;
                try
                {
                    Step(st, w, where, sr, true);
                }
                catch (ArgumentException e) when (!e.Message.StartsWith("line ", StringComparison.Ordinal))
                {
                    throw new ArgumentException(where + ": " + e.Message, e);
                }
                catch (InvalidOperationException e)
                {
                    // a logic-only run that does not settle: named, never hidden
                    throw new ArgumentException(where + ": " + e.Message, e);
                }
                sr.Said = st.Sb.ToString(text, st.Sb.Length - text);
                sr.Failed = st.Result.Failures.Count > failures;
                st.Result.StepResults.Add(sr);
                st.Sb.Append('\n');
            }
            st.Result.Steps = st.Sb.ToString();
            for (int i = 0; i < sim.TimingFaults.Count; i++)
                st.Result.TimingFaults.Add(sim.TimingFaults[i]);
            st.Result.Timing = Timing(sim, st.Watch, st.StartChange);
            st.Result.Vcd = Vcd(sim, st.Watch, st.Start, st.WatchTime, st.StartChange);
            return st.Result;
        }

        /// <summary>
        /// Splits a step into words; text in double quotes is one word (a signal name with spaces).
        /// </summary>
        /// <param name="line">
        /// The step, comment taken away.
        /// </param>
        /// <returns>
        /// The words.
        /// </returns>
        public static string[] Words(string line)
        {
            List<string> words = new();
            StringBuilder w = new();
            bool quoted = false;
            bool any = false;
            for (int i = 0; i < line.Length; i++)
            {
                char ch = line[i];
                if (ch == '"')
                {
                    quoted = !quoted;
                    any = true;
                    continue;
                }
                if (!quoted && char.IsWhiteSpace(ch))
                {
                    if (any)
                        words.Add(w.ToString());
                    w.Clear();
                    any = false;
                    continue;
                }
                w.Append(ch);
                any = true;
            }
            if (quoted)
                throw new ArgumentException("a quote is not closed: " + line.Trim());
            if (any)
                words.Add(w.ToString());
            return words.ToArray();
        }

        private static void Step(RunState st, string[] w, string where, SimStepResult sr, bool top)
        {
            LogicSim sim = st.Sim;
            List<SimScriptStep>? record = st.Record;
            StringBuilder sb = st.Sb;
            switch (w[0].ToLowerInvariant())
            {
                case "mode":
                {
                    Need(w, 2, where);
                    string m = w[1].ToLowerInvariant();
                    SimMode mode = m == "delays" || m == "delay" ? SimMode.Delays
                        : m == "logic-only" || m == "logic" ? SimMode.LogicOnly
                        : throw new ArgumentException("a mode is delays or logic-only.");
                    if (record != null && mode == SimMode.LogicOnly)
                        throw new ArgumentException("a test bench runs with delays; logic-only mode is not written into one.");
                    sim.SetMode(mode);
                    st.StartChange = 0;
                    sb.Append(mode == SimMode.LogicOnly ? "logic only (every gate at once, no delays)" : "with delays").Append("; simulation started again at 0");
                    break;
                }
                case "bus":
                {
                    Need(w, 2, where);
                    if (!SimBus.TryParseBus(w[1], out MachineBus bus))
                        throw new ArgumentException("the bus is nd-100 or nord-10, not " + w[1] + ".");
                    sb.Append(sim.ChooseBus(bus));
                    break;
                }
                case "set":
                {
                    Need(w, 3, where);
                    if (IsGroupStep(st, w, out string group, out string valueText))
                    {
                        string said = Bus(st, where).SetGroup(sim, group, valueText);
                        sb.Append(said);
                        break;
                    }
                    string target = Target(st, w[1]);
                    record?.Add(new SimScriptStep(SimStepKind.Set, sim.NowPs, target, Value(w[2], where)));
                    sb.Append(sim.Set(target, Value(w[2], where)));
                    break;
                }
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
                    if (w.Length == 4)
                    {
                        // a strobe of a bus signal: active level, the time, then not active
                        if (record != null)
                            throw new ArgumentException("a bus strobe is not written into a test bench; use pulse PIN LEVEL TIME.");
                        sb.Append(Bus(st, where).Strobe(sim, w[1], Time(w[2], w[3], where)));
                        break;
                    }
                    Need(w, 5, where);
                    string target = Target(st, w[1]);
                    // what the script set it to before (Z: not driven, or no force)
                    SimValue before = sim.SetValueOf(target);
                    record?.Add(new SimScriptStep(SimStepKind.Set, sim.NowPs, target, Value(w[2], where)));
                    sim.Set(target, Value(w[2], where));
                    record?.Add(new SimScriptStep(SimStepKind.Settle, sim.NowPs, "", SimValue.NotDriven));
                    sim.RunFor(Time(w[3], w[4], where));
                    record?.Add(new SimScriptStep(SimStepKind.Set, sim.NowPs, target, before));
                    sim.Set(target, before);
                    sb.Append(w[1]).Append(' ').Append(w[2]).Append(" for ").Append(w[3]).Append(' ').Append(w[4])
                        .Append(", back to ").Append(SimValues.Letter(before));
                    break;
                }
                case "expect":
                {
                    if (w.Length == 4 && w[1].ToLowerInvariant() == "no" && w[2].ToLowerInvariant() == "timing" && w[3].ToLowerInvariant() == "faults")
                    {
                        // what was set just before happens now
                        sim.RunFor(0);
                        if (sim.Mode == SimMode.LogicOnly)
                            throw new ArgumentException("timing limits are lengths of time; logic-only mode does not check them (use mode delays).");
                        if (sim.TimingFaults.Count == 0)
                        {
                            sb.Append("ok, no timing faults");
                            break;
                        }
                        StringBuilder all = new();
                        for (int i = 0; i < sim.TimingFaults.Count; i++)
                            all.Append('\n').Append(sim.TimingFaults[i].ToString());
                        string fail = "FAILED: " + sim.TimingFaults.Count.ToString(CultureInfo.InvariantCulture) + " timing fault(s) at " + LogicSim.TimeText(sim.NowPs) + all;
                        st.Result.Failures.Add(fail);
                        sb.Append(fail);
                        break;
                    }
                    Need(w, 3, where);
                    if (IsGroupStep(st, w, out string group, out string valueText))
                    {
                        if (!SimBus.TryParseNumber(valueText, out long want))
                            throw new ArgumentException(valueText + " is not a number (0x1234, 0o40, 0b101, 1234).");
                        sim.RunFor(0);
                        SimBusValue got = Bus(st, where).ReadGroup(sim, group);
                        sr.Value = got;
                        if (got.AllKnown && got.Value == want)
                        {
                            sb.Append("ok, ").Append(got.ToString());
                        }
                        else
                        {
                            string fail = "FAILED: " + got + ", expected " + SimBus.NumberText(want) + " at " + LogicSim.TimeText(sim.NowPs);
                            st.Result.Failures.Add(fail);
                            sb.Append(fail);
                        }
                        break;
                    }
                    string target = Target(st, w[1]);
                    SimValue wantLevel = Value(w[2], where);
                    // what was set just before happens now
                    record?.Add(new SimScriptStep(SimStepKind.Settle, sim.NowPs, "", SimValue.NotDriven));
                    sim.RunFor(0);
                    SimValue level = sim.Read(target);
                    record?.Add(new SimScriptStep(SimStepKind.Check, sim.NowPs, target, wantLevel));
                    if (level == wantLevel)
                    {
                        sb.Append("ok, ").Append(SimValues.Letter(level));
                    }
                    else
                    {
                        string fail = "FAILED: " + w[1] + " is " + SimValues.Letter(level) + ", expected " + SimValues.Letter(wantLevel) + " at " + LogicSim.TimeText(sim.NowPs) + "\n" + sim.Explain(target);
                        st.Result.Failures.Add(fail);
                        sb.Append(fail);
                    }
                    break;
                }
                case "read":
                    Need(w, 2, where);
                    record?.Add(new SimScriptStep(SimStepKind.Settle, sim.NowPs, "", SimValue.NotDriven));
                    sim.RunFor(0);
                    if (sim.Bus != null && sim.Bus.IsGroup(w[1]))
                    {
                        SimBusValue v = sim.Bus.ReadGroup(sim, w[1]);
                        sr.Value = v;
                        st.LastRead = v;
                        sb.Append(v.ToString());
                        break;
                    }
                    sb.Append(sim.Explain(Target(st, w[1])));
                    break;
                case "condition":
                {
                    // condition 15A.1HI on|off|x: a line receiver's analog input level, held for the run
                    Need(w, 3, where);
                    int dot = w[1].IndexOf('.');
                    if (dot <= 0 || dot == w[1].Length - 1)
                        throw new ArgumentException(where + ": write the condition as chip.name, such as 15A.1HI.");
                    bool? level = w[2].Equals("on", StringComparison.OrdinalIgnoreCase) ? true
                        : w[2].Equals("off", StringComparison.OrdinalIgnoreCase) ? false
                        : w[2].Equals("x", StringComparison.OrdinalIgnoreCase) ? null
                        : throw new ArgumentException(where + ": a condition is on, off or x.");
                    if (record != null)
                        throw new ArgumentException(where + ": an analog condition cannot go into a test bench.");
                    sim.SetCondition(w[1].Substring(0, dot), w[1].Substring(dot + 1), level);
                    st.StartChange = 0;
                    sb.Append("condition ").Append(w[1]).Append(' ').Append(w[2]).Append("; simulation started again at 0");
                    break;
                }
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
                    st.StartChange = 0;
                    sb.Append("switch ").Append(w[1]).Append(" lever ").Append(w[2]).Append(' ').Append(w[3]).Append("; simulation started again at 0");
                    break;
                }
                case "watch":
                    for (int k = 1; k < w.Length; k++)
                    {
                        string target = Target(st, w[k]);
                        // checks that the target exists
                        st.Start.Add(sim.Read(target));
                        st.Watch.Add(target);
                        st.WatchTime = sim.NowPs;
                    }
                    sb.Append("watching ").Append(w.Length - 1);
                    break;
                case "await":
                    Await(st, w, where, sr);
                    break;
                case "iox":
                    if (!top)
                        throw new ArgumentException("a bus cycle cannot hold another bus action.");
                    Iox(st, w, where, sr);
                    break;
                case "register":
                    throw new ArgumentException("register read and write need the card's register list with names and addresses; no catalogue in the repository holds one yet (docs/BUGS.md B37). Use iox read or iox write with the address.");
                default:
                    throw new ArgumentException(where + ": the step " + w[0] + " is not known (mode, bus, set, wait, stable, pulse, expect, read, switch, watch, await, iox).");
            }
        }

        // await SIGNAL active|inactive max TIME: a handshake. With delays time runs on until the
        // line is at the level; without it the step fails at TIME, saying what the line was doing.
        // In logic-only mode there is no time: the card is settled and the level checked at once.
        private static void Await(RunState st, string[] w, string where, SimStepResult sr)
        {
            if (w.Length != 6 || !w[3].Equals("max", StringComparison.OrdinalIgnoreCase))
                throw new ArgumentException("an await step is await SIGNAL active|inactive max TIME (a number and ns, us or ms: max 5 us).");
            if (st.Record != null)
                throw new ArgumentException("an await step is not written into a test bench.");
            LogicSim sim = st.Sim;
            SimBus bus = Bus(st, where);
            bool active = w[2].Equals("active", StringComparison.OrdinalIgnoreCase) ? true
                : w[2].Equals("inactive", StringComparison.OrdinalIgnoreCase) ? false
                : throw new ArgumentException("an await level is active or inactive, not " + w[2] + ".");
            BusSignal? s = bus.Signal(w[1]);
            if (s == null)
                throw new ArgumentException("the " + SimBus.BusWord(bus.Machine) + " bus has no signal " + w[1] + ".");
            if (s.Active != "low" && s.Active != "high")
                throw new ArgumentException("the catalogue gives no active level for " + s.Name + ", so it cannot be awaited.");
            IReadOnlyList<string> pins = bus.PinsOf(s);
            if (pins.Count == 0)
                throw new ArgumentException("this card has no pin for the bus signal " + s.Name + ".");
            long max = Time(w[4], w[5], where);
            SimValue want = SimBus.Level(s, active);
            long from = sim.NowPs;
            bool reached;
            if (sim.Mode == SimMode.LogicOnly)
            {
                sim.RunUntilStable(1_000_000_000);
                reached = sim.Read(pins[0]) == want;
            }
            else
            {
                reached = sim.RunUntilLevel(pins[0], want, max);
            }
            string word = active ? "active" : "not active";
            if (reached)
            {
                st.Sb.Append(s.Name).Append(' ').Append(word).Append(" (").Append(SimValues.Letter(want)).Append(") at ").Append(LogicSim.TimeText(sim.NowPs))
                    .Append(", after ").Append(LogicSim.TimeText(sim.NowPs - from));
                return;
            }
            SimValue got = sim.Read(pins[0]);
            string fail = "FAILED: " + s.Name + " did not go " + word + " (" + SimValues.Letter(want) + ")"
                + (sim.Mode == SimMode.LogicOnly ? " once the card was settled (logic-only mode, no time)" : " within " + LogicSim.TimeText(max))
                + "; at " + LogicSim.TimeText(sim.NowPs) + " it is " + SimValues.Letter(got) + "\n" + sim.Explain(pins[0]);
            st.Result.Failures.Add(fail);
            st.Sb.Append(fail);
            st.AwaitFailed = true;
        }

        // iox write ADDRESS VALUE / iox read ADDRESS [wda=VALUE]: the cycle the bus catalogue writes down
        private static void Iox(RunState st, string[] w, string where, SimStepResult sr)
        {
            Need(w, 3, where);
            SimBus bus = Bus(st, where);
            string kind = w[1].ToLowerInvariant();
            if (kind != "write" && kind != "read")
                throw new ArgumentException("an IOX step is iox write ADDRESS VALUE or iox read ADDRESS.");
            if (!SimBus.TryParseNumber(w[2], out long address))
                throw new ArgumentException(w[2] + " is not an address (0x1234, 0o40, 0b101, 1234).");
            long value = 0;
            string wda = "Z";
            if (kind == "write")
            {
                Need(w, 4, where);
                if (w.Length > 4)
                    throw new ArgumentException("an IOX write is iox write ADDRESS VALUE.");
                if (!SimBus.TryParseNumber(w[3], out value))
                    throw new ArgumentException(w[3] + " is not a value (0x1234, 0o40, 0b101, 1234).");
            }
            else if (w.Length > 3)
            {
                // the value the CPU drives on BD at the start of a read (the A register); without it BD floats
                if (w.Length > 4 || !w[3].StartsWith("wda=", StringComparison.OrdinalIgnoreCase)
                    || !SimBus.TryParseNumber(w[3].Substring(4), out long wdaValue))
                    throw new ArgumentException("an IOX read is iox read ADDRESS or iox read ADDRESS wda=VALUE (the value the CPU drives on BD at the start of the read).");
                wda = "0o" + Convert.ToString(wdaValue, 8);
            }
            BusCycle? cycle = bus.Catalog.Cycle("iox " + kind);
            if (cycle == null)
                throw new ArgumentException(NoCycle(bus.Machine, kind));
            st.LastRead = null;
            st.AwaitFailed = false;
            StringBuilder outer = st.Sb;
            outer.Append("IOX ").Append(kind).Append(' ').Append(SimBus.NumberText(address));
            if (kind == "write")
                outer.Append(" = ").Append(SimBus.NumberText(value));
            else if (wda != "Z")
                outer.Append(", WDA ").Append(wda);
            outer.Append(", cycle from ").Append(cycle.Source).Append(cycle.Page.Length > 0 ? ", " + cycle.Page : "").Append(':');
            bool keepBd = wda == "Z" && string.Equals(cycle.WdaNotGiven, "keep", StringComparison.OrdinalIgnoreCase);
            for (int i = 0; i < cycle.Steps.Count; i++)
            {
                // no wda given, and the catalogue says the CPU's BD drivers keep what they hold
                // (NORD-10: they are always on, 1011/II): the step that would drive WDA is left out
                if (keepBd && cycle.Steps[i].Contains("{wda}", StringComparison.Ordinal))
                    continue;
                string text = cycle.Steps[i]
                    .Replace("{address}", "0o" + Convert.ToString(address, 8), StringComparison.Ordinal)
                    .Replace("{value}", "0o" + Convert.ToString(value, 8), StringComparison.Ordinal)
                    .Replace("{wda}", wda, StringComparison.Ordinal);
                string[] sw = Words(text);
                if (sw.Length == 0)
                    continue;
                outer.Append("\n    ").Append(text).Append(": ");
                Step(st, sw, where + ", cycle step " + (i + 1).ToString(CultureInfo.InvariantCulture), sr, false);
                if (st.AwaitFailed)
                {
                    // no answer: the CPU's timeout. The rest of the cycle is not played, and the
                    // lines stay as the cycle left them
                    outer.Append("\n    the IOX cycle stopped here: no answer within the bus timeout; the rest of the cycle is not played.");
                    st.AwaitFailed = false;
                    return;
                }
            }
            if (kind == "read")
            {
                if (st.LastRead == null)
                    throw new ArgumentException("the catalogue's IOX read cycle has no read step, so it gives no value.");
                sr.Value = st.LastRead;
                outer.Append("\n    IOX read gives ").Append(st.LastRead.Value.ToString());
            }
        }

        /// <summary>
        /// Why a bus has no IOX cycle to play: what is missing and where it would come from.
        /// </summary>
        /// <param name="bus">
        /// The bus.
        /// </param>
        /// <param name="kind">
        /// write or read.
        /// </param>
        /// <returns>
        /// The message.
        /// </returns>
        public static string NoCycle(MachineBus bus, string kind)
        {
            // IOX is a cycle of the NORD-10 and ND-100 I/O buses; the ND-500 CPU crate has none
            if (bus == MachineBus.Nd500)
                return "the ND-500 CPU crate has no IOX cycle (IOX belongs to the NORD-10 and ND-100 I/O buses), and no signal catalogue for the crate's backplane is written yet. Drive the lines yourself with set and pulse.";
            string doc = bus == MachineBus.Nord10 ? "ND-06.004.01 NORD-10 Input/Output System, printed pages 6-1 to 6-3" : "ND-06.016.01, printed pages III-2-7 to III-2-10";
            return "the " + SimBus.BusWord(bus) + " bus catalogue file holds no IOX " + kind + " cycle (its cycles entry is missing), and the simulator does not make one up; the cycle comes from " + doc
                + " (docs/BUS-SIGNALS.md). Drive the lines yourself with set BA = ..., set BD = ... and pulse.";
        }

        private static bool IsGroupStep(RunState st, string[] w, out string group, out string valueText)
        {
            group = w[1];
            valueText = "";
            if (w.Length >= 4 && w[2] == "=")
            {
                valueText = w[3];
                if (st.Sim.Bus == null)
                    throw new ArgumentException(NoBus());
                return true;
            }
            if (st.Sim.Bus != null && st.Sim.Bus.IsGroup(w[1]))
            {
                valueText = w[2];
                return true;
            }
            return false;
        }

        private static SimBus Bus(RunState st, string where)
        {
            // where is named by the caller's catch
            if (st.Sim.Bus == null)
                throw new ArgumentException(NoBus());
            return st.Sim.Bus;
        }

        private static string NoBus() => "this is a bus step, and no bus is named: put bus nd-100 or bus nord-10 first (it picks the bus catalogue).";

        // a bus signal name goes to the card's backplane pin once a bus is named
        private static string Target(RunState st, string name) => st.Sim.Bus != null ? st.Sim.Bus.PinOrName(name) : name;

        // what one run carries from step to step
        private sealed class RunState
        {
            public readonly LogicSim Sim;
            public readonly List<SimScriptStep>? Record;
            public readonly SimScriptResult Result = new();
            public readonly StringBuilder Sb = new();
            public readonly List<string> Watch = new();
            public readonly List<SimValue> Start = new();
            public long WatchTime;
            public int StartChange;
            public SimBusValue? LastRead;
            public bool AwaitFailed;

            public RunState(LogicSim sim, List<SimScriptStep>? record)
            {
                Sim = sim;
                Record = record;
            }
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
