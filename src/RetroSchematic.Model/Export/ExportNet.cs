//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// One signal in an export.
    /// </summary>
    public sealed class ExportNet
    {
        /// <summary>
        /// The signal's name with its subscript, as the simulator names it
        /// (<see cref="LogicSim.KeyOf"/>: BD7_0 for BD7 active low).
        /// </summary>
        public string Name { get; set; } = "";

        /// <summary>
        /// The pins it joins, in the sheet's order.
        /// </summary>
        public List<ExportNode> Nodes { get; } = new();
    }
}
