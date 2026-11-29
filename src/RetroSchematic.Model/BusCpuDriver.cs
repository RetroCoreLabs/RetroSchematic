//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;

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

        /// <summary>
        /// The parts between the switching bus signal and the drivers, in order (NORD-10: the
        /// 74132 gate on sheet 2A27, then the DM8831 drivers on sheet 2A11), whose chip-file
        /// delays the simulator adds up; empty when not known (the drivers then switch at once).
        /// </summary>
        public List<BusCpuDriverStage> Path { get; set; } = new();
    }

    /// <summary>
    /// One part on the path that switches the CPU's drivers: the chip type and the pin names of
    /// its timing entries.
    /// </summary>
    public sealed class BusCpuDriverStage
    {
        /// <summary>
        /// The chip type in catalog/chips, such as 74132.
        /// </summary>
        public string Chip { get; set; } = "";

        /// <summary>
        /// The input pins of the timing entries used, as the chip file writes them.
        /// </summary>
        public string From { get; set; } = "";

        /// <summary>
        /// The output pins of the timing entries used, as the chip file writes them.
        /// </summary>
        public string To { get; set; } = "";
    }
}
