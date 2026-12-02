//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// One row of a chip's pin grid: the next pin of each group.
    /// </summary>
    public sealed class PinRow
    {
        /// <summary>
        /// The pin numbers of the row, per group (input, output, power, other); 0 for none.
        /// </summary>
        public int[] Numbers { get; } = new int[4];

        /// <summary>
        /// An input, clock or enable pin.
        /// </summary>
        public string Input { get; set; } = "";

        /// <summary>
        /// An output pin.
        /// </summary>
        public string Output { get; set; } = "";

        /// <summary>
        /// A supply or ground pin.
        /// </summary>
        public string Power { get; set; } = "";

        /// <summary>
        /// Any other pin.
        /// </summary>
        public string Other { get; set; } = "";
    }
}
