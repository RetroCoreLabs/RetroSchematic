//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;

namespace RetroSchematic.Recognition
{
    /// <summary>
    /// One wire on a scanned page: every piece of line that is joined, and where the wire ends.
    /// </summary>
    public sealed class WireGroup
    {
        /// <summary>
        /// The pieces of the wire, indexes into <see cref="WireFinding.Segments"/>.
        /// </summary>
        public List<int> Segments { get; } = new();

        /// <summary>
        /// The ends of the wire: at boxes and in the open.
        /// </summary>
        public List<WireEnd> Ends { get; } = new();

        /// <summary>
        /// True when the pieces close a loop. A wire does not; a loop is the outline of a part
        /// that has no box (a resistor, a connector, a table), so such a group is not one wire.
        /// </summary>
        public bool HasLoop { get; set; }

        /// <summary>
        /// The number of joining dots found on the wire.
        /// </summary>
        public int Dots { get; set; }

        /// <summary>
        /// The summed length of the pieces, pixels.
        /// </summary>
        public int Length { get; set; }
    }
}
