//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Recognition
{
    /// <summary>
    /// One straight piece of line on a scanned page, horizontal or vertical.
    /// </summary>
    public sealed class WireSegment
    {
        /// <summary>
        /// True for a horizontal piece, false for a vertical one.
        /// </summary>
        public bool Horizontal { get; init; }

        /// <summary>
        /// The first end: the left end of a horizontal piece, the top end of a vertical one. X.
        /// </summary>
        public int X1 { get; init; }

        /// <summary>
        /// The first end. Y.
        /// </summary>
        public int Y1 { get; init; }

        /// <summary>
        /// The second end: the right end of a horizontal piece, the bottom end of a vertical one. X.
        /// </summary>
        public int X2 { get; init; }

        /// <summary>
        /// The second end. Y.
        /// </summary>
        public int Y2 { get; init; }

        /// <summary>
        /// The wire the piece belongs to: an index into <see cref="WireFinding.Wires"/>.
        /// </summary>
        public int Wire { get; set; } = -1;

        /// <summary>
        /// The length of the piece in pixels.
        /// </summary>
        public int Length => Horizontal ? X2 - X1 + 1 : Y2 - Y1 + 1;
    }
}
