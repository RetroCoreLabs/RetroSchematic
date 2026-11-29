//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// A test bench made from a simulator script: the sheet's Verilog (with the script's switch
    /// levers), the test bench text, and what the simulator itself gave for the same script.
    /// </summary>
    public sealed class VerilogTestBenchResult
    {
        /// <summary>
        /// The sheet's Verilog.
        /// </summary>
        public VerilogResult Design { get; set; } = new();

        /// <summary>
        /// The test bench text (module <c>tb</c>).
        /// </summary>
        public string Text { get; set; } = "";

        /// <summary>
        /// How many expect steps the test bench checks.
        /// </summary>
        public int Checks { get; set; }

        /// <summary>
        /// The synthesisable form only: the expect steps left out because two values cannot show
        /// them (an expect of x, or of z on a line).
        /// </summary>
        public int Skipped { get; set; }

        /// <summary>
        /// The expect steps that failed in the simulator.
        /// </summary>
        public List<string> SimFailures { get; set; } = new();

        /// <summary>
        /// The key of each line, in the order of the test bench's LINE output.
        /// </summary>
        public List<string> LineKeys { get; } = new();

        /// <summary>
        /// The simulator's value of each line at the end of the script.
        /// </summary>
        public List<SimValue> LineValues { get; } = new();
    }
}
