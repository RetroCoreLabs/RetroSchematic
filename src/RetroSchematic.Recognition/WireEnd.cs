//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Recognition
{
    /// <summary>
    /// Where a wire ends: at the edge of a chip or gate box (a pin), or in the open (a signal
    /// name, a connector circle, a part that has no box).
    /// </summary>
    public sealed class WireEnd
    {
        /// <summary>
        /// The end point, page pixels. For an end at a box it is on the box edge.
        /// </summary>
        public int X { get; init; }

        /// <summary>
        /// The end point, page pixels.
        /// </summary>
        public int Y { get; init; }

        /// <summary>
        /// The box the wire ends at, an index into the boxes given to the finder; -1 for an end
        /// in the open.
        /// </summary>
        public int Box { get; init; } = -1;

        /// <summary>
        /// For an end at a box: the side of the box, <c>L</c>, <c>R</c>, <c>T</c> or <c>B</c>.
        /// For an end in the open: the way the line points away from the wire, the same letters.
        /// </summary>
        public char Side { get; init; }
    }
}
