//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Model
{
    /// <summary>
    /// How the CPU's drivers on a line group behave, as a bus catalogue's <c>cpuDrivers</c>
    /// entry writes it (from the CPU's own card drawings): driven always, or switched off while
    /// a bus signal is active.
    /// </summary>
    public sealed class BusCpuDriver
    {
        /// <summary>
        /// The line group, such as BD.
        /// </summary>
        public string Group { get; set; } = "";

        /// <summary>
        /// The bus signal whose active level switches the CPU's drivers off (BINPUT), or null
        /// when they drive at all times.
        /// </summary>
        public string? OffWhile { get; set; }

        /// <summary>
        /// The document and page the rule comes from.
        /// </summary>
        public string Source { get; set; } = "";
    }
}
