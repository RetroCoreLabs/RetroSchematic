//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.IO;
using System.Text;
using System.Text.Json;

namespace RetroSchematic.Model
{
    /// <summary>
    /// A script run as JSON, for programs (Python and others) that read the simulator's results:
    /// the mode, the bus, every step with its time and what it said, the failures and the notes.
    /// </summary>
    public static class SimScriptJson
    {
        /// <summary>
        /// Writes a run as JSON text.
        /// </summary>
        /// <param name="sim">
        /// The simulation after the run.
        /// </param>
        /// <param name="result">
        /// The run's result.
        /// </param>
        /// <param name="sheet">
        /// The sheet file name, as given.
        /// </param>
        /// <returns>
        /// The JSON text, indented.
        /// </returns>
        public static string Write(LogicSim sim, SimScriptResult result, string sheet)
        {
            using MemoryStream ms = new();
            using (Utf8JsonWriter j = new(ms, new JsonWriterOptions { Indented = true }))
            {
                j.WriteStartObject();
                j.WriteString("format", "retroschematic-sim-result");
                j.WriteNumber("formatVersion", 1);
                j.WriteString("sheet", sheet);
                j.WriteString("mode", sim.Mode == SimMode.LogicOnly ? "logic-only" : "delays");
                j.WriteString("bus", sim.Bus == null ? "none" : SimBus.BusWord(sim.Bus.Machine));
                j.WriteNumber("endTimePs", sim.NowPs);
                j.WriteBoolean("ok", result.Failures.Count == 0);
                j.WriteStartArray("steps");
                for (int i = 0; i < result.StepResults.Count; i++)
                {
                    SimStepResult s = result.StepResults[i];
                    j.WriteStartObject();
                    j.WriteNumber("line", s.Line);
                    j.WriteString("step", s.Step);
                    j.WriteNumber("timePs", s.TimePs);
                    j.WriteString("said", s.Said);
                    j.WriteBoolean("failed", s.Failed);
                    if (s.Value != null)
                    {
                        SimBusValue v = s.Value.Value;
                        j.WriteStartObject("value");
                        j.WriteString("group", v.Group);
                        j.WriteNumber("width", v.Width);
                        j.WriteNumber("value", v.Value);
                        j.WriteNumber("xBits", v.Unknown);
                        j.WriteNumber("zBits", v.NotDriven);
                        j.WriteNumber("notOnCardBits", v.NotOnCard);
                        j.WriteBoolean("allKnown", v.AllKnown);
                        j.WriteEndObject();
                    }
                    j.WriteEndObject();
                }
                j.WriteEndArray();
                j.WriteStartArray("failures");
                for (int i = 0; i < result.Failures.Count; i++)
                    j.WriteStringValue(result.Failures[i]);
                j.WriteEndArray();
                j.WriteStartArray("conflicts");
                for (int i = 0; i < sim.Conflicts.Count; i++)
                    j.WriteStringValue(sim.Conflicts[i].ToString());
                j.WriteEndArray();
                j.WriteStartArray("timingFaults");
                for (int i = 0; i < sim.TimingFaults.Count; i++)
                {
                    SimTimingFault f = sim.TimingFaults[i];
                    j.WriteStartObject();
                    j.WriteNumber("timePs", f.TimePs);
                    j.WriteString("chip", f.Chip);
                    j.WriteString("type", f.Type);
                    j.WriteString("pin", f.Pin);
                    j.WriteString("what", f.What);
                    j.WriteNumber("limitNs", f.LimitNs);
                    j.WriteNumber("measuredPs", f.MeasuredPs);
                    j.WriteString("text", f.ToString());
                    j.WriteEndObject();
                }
                j.WriteEndArray();
                j.WriteStartArray("timingLimitsNotChecked");
                for (int i = 0; i < sim.TimingLimitsNotChecked.Count; i++)
                    j.WriteStringValue(sim.TimingLimitsNotChecked[i]);
                j.WriteEndArray();
                j.WriteStartArray("notes");
                for (int i = 0; i < sim.Notes.Count; i++)
                    j.WriteStringValue(sim.Notes[i]);
                j.WriteEndArray();
                j.WriteString("timing", result.Timing);
                j.WriteEndObject();
            }
            return Encoding.UTF8.GetString(ms.ToArray());
        }
    }
}
