//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;

namespace RetroSchematic.Recognition
{
    /// <summary>
    /// What the wire finder found on one scanned page.
    /// </summary>
    public sealed class WireFinding
    {
        /// <summary>
        /// Every straight piece of line kept: the pieces inside a box or along its edge are not.
        /// </summary>
        public List<WireSegment> Segments { get; } = new();

        /// <summary>
        /// The wires: the pieces grouped by what is joined.
        /// </summary>
        public List<WireGroup> Wires { get; } = new();

        /// <summary>
        /// The number of pieces of line that were part of a box (inside it or along its edge).
        /// </summary>
        public int BoxPieces { get; set; }

        /// <summary>
        /// The number of pieces that run right through a box, in one side and out the other. The
        /// box is drawn over a line that is not its own; such a piece is kept as a plain line.
        /// </summary>
        public int ThroughBox { get; set; }

        /// <summary>
        /// The number of straight pieces left out because they are strokes of letters or digits.
        /// </summary>
        public int LetterStrokes { get; set; }

        /// <summary>
        /// The number of crossings without a dot: two lines that cross and are not joined.
        /// </summary>
        public int PlainCrossings { get; set; }
    }
}
