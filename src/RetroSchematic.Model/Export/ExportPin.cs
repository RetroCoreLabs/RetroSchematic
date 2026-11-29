//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// One pin of a part in an export: its number, name and what it is.
    /// </summary>
    public sealed class ExportPin
    {
        /// <summary>
        /// The pin number as the sheet writes it (7, or a1 on a connector).
        /// </summary>
        public string Number { get; set; } = "";

        /// <summary>
        /// The pin name from the chip file (/1G for a pin drawn with a bar), or the number when
        /// the part has no chip file.
        /// </summary>
        public string Name { get; set; } = "";

        /// <summary>
        /// The role from the chip file (input, output, enable, clock, power, ground, analog, nc),
        /// or unknown when the part has no chip file.
        /// </summary>
        public string Role { get; set; } = "unknown";

        /// <summary>
        /// The output type from the chip file (totem-pole, three-state, open-collector ...), or
        /// empty.
        /// </summary>
        public string OutputType { get; set; } = "";
    }
}
