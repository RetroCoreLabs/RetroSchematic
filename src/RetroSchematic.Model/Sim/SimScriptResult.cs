//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// What a simulator script gave: a line per step, the failed checks, and the timing record
    /// of the watched signals as text and as a VCD file for a waveform viewer.
    /// </summary>
    public sealed class SimScriptResult
    {
        /// <summary>
        /// One line per step, with the time it ran at.
        /// </summary>
        public string Steps { get; set; } = "";

        /// <summary>
        /// Every expect step that failed, with the value and why.
        /// </summary>
        public List<string> Failures { get; } = new();

        /// <summary>
        /// Every setup, hold and pulse-width limit the run broke (time, chip, pin, limit, measured).
        /// </summary>
        public List<SimTimingFault> TimingFaults { get; } = new();

        /// <summary>
        /// Each step with its line, time and what it did.
        /// </summary>
        public List<SimStepResult> StepResults { get; } = new();

        /// <summary>
        /// Every change of a watched signal: time, name, value.
        /// </summary>
        public string Timing { get; set; } = "";

        /// <summary>
        /// The watched signals as a VCD file (empty when nothing was watched).
        /// </summary>
        public string Vcd { get; set; } = "";
    }
}
