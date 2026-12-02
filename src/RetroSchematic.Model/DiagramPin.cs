//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Model
{
    /// <summary>
    /// One pin of a chip picture.
    /// </summary>
    public sealed class DiagramPin
    {
        /// <summary>
        /// The pin number.
        /// </summary>
        public int Number { get; init; }

        /// <summary>
        /// The pin's name; empty for a position the chip file has no pin for.
        /// </summary>
        public string Label { get; init; } = "";

        /// <summary>
        /// What the pin is for.
        /// </summary>
        public PinGroup Group { get; init; }

        /// <summary>
        /// The edge it stands at.
        /// </summary>
        public PinEdge Edge { get; init; }

        /// <summary>
        /// Its place along that edge, in rows from the top, or at the bottom edge in columns from the left.
        /// </summary>
        public double Place { get; init; }
    }
}
