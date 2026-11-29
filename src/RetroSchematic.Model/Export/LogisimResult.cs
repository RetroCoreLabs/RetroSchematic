//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// A Logisim export: the .circ text, which parts became TTL library parts, which empty
    /// subcircuits were made, and notes.
    /// </summary>
    public sealed class LogisimResult
    {
        /// <summary>
        /// The .circ file text.
        /// </summary>
        public string Text { get; set; } = "";

        /// <summary>
        /// One line per part taken from the TTL library ("5A 74S240 -> TTL 74240").
        /// </summary>
        public List<string> Mapped { get; } = new();

        /// <summary>
        /// The subcircuits built from their chip files' behaviour (gates and flip-flops), one
        /// line each ("L_74153: 74153").
        /// </summary>
        public List<string> Built { get; } = new();

        /// <summary>
        /// The names of the empty subcircuits (L_74153_no_model), for parts that cannot be built.
        /// </summary>
        public List<string> Subcircuits { get; } = new();

        /// <summary>
        /// Facts about the export: parts not mapped and why, supply pins not joined.
        /// </summary>
        public List<string> Notes { get; } = new();
    }
}
