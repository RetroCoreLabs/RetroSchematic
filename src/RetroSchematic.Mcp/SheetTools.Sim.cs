//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.ComponentModel;
using System.IO;
using System.Text;
using ModelContextProtocol;
using ModelContextProtocol.Server;
using RetroSchematic.Model;

namespace RetroSchematic.Mcp
{
    /// <summary>
    /// The logic simulator tools (PLAN.md section 9), run by <see cref="LogicSim"/> from the chip
    /// files' behaviour data on the open sheet as it was when the simulation was built.
    /// </summary>
    public sealed partial class SheetTools
    {
        private LogicSim? _sim;

        /// <summary>
        /// Builds the simulation of the open sheet again, from time 0.
        /// </summary>
        /// <returns>
        /// What was built, the model's rules and what it cannot run.
        /// </returns>
        [McpServerTool(Name = "sim_reset"), Description("Build the logic simulation of the open sheet again from the sheet as it is now, and start at time 0: every stored bit X, every connector pin not driven, no signal forced, switch levers as the sheet's switches section says. Returns the model's rules and every part it cannot run. Allowed read-only.")]
        public string SimReset()
        {
            _sim = new LogicSim(Open().Netlist, Open().Catalog);
            return "Simulation built, time 0.\n" + LogicSim.ModelChoices + "\n" + Notes(_sim);
        }

        /// <summary>
        /// Sets a connector pin or forces a signal.
        /// </summary>
        /// <param name="target">
        /// The connector pin or signal.
        /// </param>
        /// <param name="value">
        /// 0, 1, X or Z.
        /// </param>
        /// <returns>
        /// What was set and the time after it settled.
        /// </returns>
        [McpServerTool(Name = "sim_set_pin"), Description("Set a connector pin (P.11, F.3, J1.4) to 0, 1, X or Z (Z: nothing outside drives it), as the bus or cable would; or force any signal (IOXE_0, or a name only one signal has) to a value as a test input, whatever drives it (Z takes the force away). Values are line levels: on the active-low ND bus a 1 bit is 0. Then runs until stable (at most 1 ms). Allowed read-only.")]
        public string SimSetPin([Description("Connector pin (P.11) or signal key (IOXE_0)")] string target, [Description("0, 1, X or Z")] string value)
        {
            LogicSim s = Sim();
            if (!SimValues.TryParse(value, out SimValue v))
                throw new McpException(value + " is not 0, 1, X or Z.");
            try
            {
                string done = s.Set(target, v);
                bool stable = s.RunUntilStable(1_000_000_000);
                return done + (stable ? " Stable at " : " Still changing at ") + LogicSim.TimeText(s.NowPs) + "." + Conflicts(s);
            }
            catch (ArgumentException e)
            {
                throw new McpException(e.Message, e);
            }
        }

        /// <summary>
        /// Sets a switch lever and starts again.
        /// </summary>
        /// <param name="reference">
        /// The switch block.
        /// </param>
        /// <param name="lever">
        /// The lever number.
        /// </param>
        /// <param name="on">
        /// True for on (closed).
        /// </param>
        /// <returns>
        /// What was set.
        /// </returns>
        [McpServerTool(Name = "sim_set_switch"), Description("Set one lever of a switch block (15E lever 1 on or off; on = contact closed) and start the simulation again at time 0, as switches are set before power-on. Allowed read-only.")]
        public string SimSetSwitch([Description("Switch block, e.g. 15E")] string reference, [Description("Lever number from 1")] int lever, [Description("True for on (closed), false for off")] bool on)
        {
            LogicSim s = Sim();
            try
            {
                s.SetSwitch(reference, lever, on);
            }
            catch (ArgumentException e)
            {
                throw new McpException(e.Message, e);
            }
            return "Switch " + reference + " lever " + lever + (on ? " on" : " off") + "; simulation started again at 0 (connector pins and forces are cleared).";
        }

        /// <summary>
        /// Reads a value with why, or everything.
        /// </summary>
        /// <param name="target">
        /// A signal, connector pin or chip pin; empty for everything.
        /// </param>
        /// <returns>
        /// The value and what makes it.
        /// </returns>
        [McpServerTool(Name = "sim_read"), Description("Read one signal (IOXE_0), connector pin (P.11) or chip pin (13E.9) with its value and what drives it, and for X the first causes (part with no model, open connection, floating input, conflict); an empty target reads every signal and every chip's stored bits. Allowed read-only.")]
        public string SimRead([Description("Signal, connector pin or chip pin; empty for everything")] string target = "")
        {
            LogicSim s = Sim();
            try
            {
                s.RunFor(0);
                return target.Length == 0 ? s.ReadAll() + Conflicts(s) : "Time " + LogicSim.TimeText(s.NowPs) + "\n" + s.Explain(target);
            }
            catch (ArgumentException e)
            {
                throw new McpException(e.Message, e);
            }
        }

        /// <summary>
        /// Runs a script of steps.
        /// </summary>
        /// <param name="script">
        /// The steps.
        /// </param>
        /// <param name="vcdPath">
        /// A .vcd file to write, or empty.
        /// </param>
        /// <returns>
        /// A line per step, the timing record, the model's rules and notes.
        /// </returns>
        [McpServerTool(Name = "sim_run_script"), Description("Run simulator steps, one per line (# comment): set TARGET 0|1|X|Z; wait N ns|us|ms; stable [N us]; pulse TARGET LEVEL N ns (set, wait, set back); expect TARGET VALUE; read TARGET; switch REF LEVER on|off (starts again at 0); watch TARGET ... (timing record and VCD). Pins set one after another change at one moment, when time next runs. Returns a line per step, the timing record of watched signals, the model's rules and notes; writes the VCD file when vcdPath is given. A failed expect makes the tool FAIL. Allowed read-only (writes only the VCD file).")]
        public string SimRunScript([Description("The steps, one per line")] string script, [Description("Full path of a .vcd file to write, or empty")] string vcdPath = "")
        {
            LogicSim s = Sim();
            SimScriptResult r;
            try
            {
                r = SimScript.Run(s, script);
            }
            catch (ArgumentException e)
            {
                throw new McpException(e.Message, e);
            }
            if (vcdPath.Length > 0 && r.Vcd.Length > 0)
            {
                try
                {
                    File.WriteAllText(vcdPath, r.Vcd);
                }
                catch (Exception e) when (e is IOException || e is UnauthorizedAccessException)
                {
                    throw new McpException("Could not write " + vcdPath + ": " + e.Message, e);
                }
            }
            StringBuilder sb = new();
            sb.Append(r.Steps);
            if (r.Timing.Length > 0)
                sb.Append("Timing record:\n").Append(r.Timing);
            sb.Append(Conflicts(s)).Append('\n').Append(LogicSim.ModelChoices).Append('\n').Append(Notes(s));
            if (r.Failures.Count > 0)
                throw new McpException(r.Failures.Count + " expect step(s) failed:\n" + string.Join("\n", r.Failures) + "\n\n" + sb);
            return sb.ToString();
        }

        /// <summary>
        /// Checks one value; fails loudly when it is wrong.
        /// </summary>
        /// <param name="target">
        /// The signal or pin.
        /// </param>
        /// <param name="value">
        /// The value it must have.
        /// </param>
        /// <returns>
        /// The check, passed.
        /// </returns>
        [McpServerTool(Name = "sim_expect"), Description("Check that a signal, connector pin or chip pin has a value (0, 1, X or Z) now. A wrong value makes the tool FAIL, with the value found and why. Allowed read-only.")]
        public string SimExpect([Description("Signal, connector pin or chip pin")] string target, [Description("0, 1, X or Z")] string value)
        {
            LogicSim s = Sim();
            if (!SimValues.TryParse(value, out SimValue want))
                throw new McpException(value + " is not 0, 1, X or Z.");
            SimValue got;
            try
            {
                s.RunFor(0);
                got = s.Read(target);
            }
            catch (ArgumentException e)
            {
                throw new McpException(e.Message, e);
            }
            if (got != want)
                throw new McpException("FAILED: " + target + " is " + SimValues.Letter(got) + ", expected " + SimValues.Letter(want) + " at " + LogicSim.TimeText(s.NowPs) + "\n" + s.Explain(target));
            return "ok: " + target + " = " + SimValues.Letter(got) + " at " + LogicSim.TimeText(s.NowPs) + ".";
        }

        // the simulation of the open sheet, built on first use
        private LogicSim Sim() => _sim ??= new LogicSim(Open().Netlist, Open().Catalog);

        private static string Notes(LogicSim s)
        {
            StringBuilder sb = new();
            sb.Append("Notes:\n");
            for (int i = 0; i < s.Notes.Count; i++)
                sb.Append("- ").Append(s.Notes[i]).Append('\n');
            return sb.ToString();
        }

        private static string Conflicts(LogicSim s)
        {
            if (s.Conflicts.Count == 0)
                return "";
            StringBuilder sb = new();
            sb.Append("\nCONFLICTS:\n");
            for (int i = 0; i < s.Conflicts.Count; i++)
                sb.Append(s.Conflicts[i]).Append('\n');
            return sb.ToString();
        }
    }
}
