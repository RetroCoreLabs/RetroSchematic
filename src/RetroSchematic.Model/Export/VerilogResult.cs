//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// A Verilog export: the text, the name of the top module, and everything it could not
    /// model or that a reader of the Verilog should know.
    /// </summary>
    public sealed class VerilogResult
    {
        /// <summary>
        /// The Verilog text.
        /// </summary>
        public string Text { get; set; } = "";

        /// <summary>
        /// The name of the top module (the sheet).
        /// </summary>
        public string TopModule { get; set; } = "";

        /// <summary>
        /// Chip types with no model, or with parts that give x (a memory's contents, an analog
        /// condition), one line each with the reason.
        /// </summary>
        public List<string> Stubs { get; } = new();

        /// <summary>
        /// Lines held at x and why (a part with no chip file, a lever whose position is not known).
        /// </summary>
        public List<string> XLines { get; } = new();

        /// <summary>
        /// Every stored bit clocked from a gate output, every at-once set, clear and rule, and
        /// every one-shot whose pulse width is not known.
        /// </summary>
        public List<string> Warnings { get; } = new();

        /// <summary>
        /// Which form was written.
        /// </summary>
        public VerilogForm Form { get; set; } = VerilogForm.Simulation;

        /// <summary>
        /// The synthesisable form only: every extra input of the top module, one line each with
        /// why it is there (a level the sheet does not give: a line nothing drives, an output of
        /// a part with no synthesisable model, an open pin).
        /// </summary>
        public List<string> Inputs { get; } = new();

        // the synthesisable form: the extra input ports in order, and the output that is 1 while
        // two enabled drivers of one line drive 0 and 1
        internal List<string> InputPorts { get; } = new();

        internal string ClashPort { get; set; } = "";

        // the Verilog wire of each simulator line and driver, the input port of each connector
        // pin and the instance of each chip, for the test bench
        internal string[] NetWires { get; set; } = System.Array.Empty<string>();

        internal string[] DriverWires { get; set; } = System.Array.Empty<string>();

        internal Dictionary<string, string> ExternalPorts { get; } = new(System.StringComparer.Ordinal);

        internal Dictionary<string, string> Instances { get; } = new(System.StringComparer.Ordinal);
    }
}
