//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Recognition
{
    /// <summary>
    /// The sizes the wire finder works with, in page pixels. The defaults fit a page scanned so
    /// that its letters are about 21 pixels high (the size the page analyser reads at).
    /// </summary>
    public sealed class WireOptions
    {
        /// <summary>
        /// The shortest straight run of ink that counts as a piece of line. Shorter runs are
        /// letters, digits and symbol parts.
        /// </summary>
        public int MinLength { get; set; } = 18;

        /// <summary>
        /// The thickest a line may be. A thicker piece of ink is a filled shape, not a line.
        /// </summary>
        public int MaxThickness { get; set; } = 12;

        /// <summary>
        /// How far outside a box a line end still counts as touching the box: the boxes are not
        /// drawn to the pixel.
        /// </summary>
        public int BoxMargin { get; set; } = 6;

        /// <summary>
        /// How far outside a box its drawn outline may lie. A checked box is often a little
        /// smaller than the outline on the drawing; a line that runs along a side of the box
        /// within this distance, for at least half of that side, is the outline, not a wire.
        /// </summary>
        public int OutlineBand { get; set; } = 14;

        /// <summary>
        /// The largest width and height of a blob of ink that is a letter or a digit. A straight
        /// piece in such a blob is a stroke of the letter, not a wire.
        /// </summary>
        public int LetterSize { get; set; } = 44;

        /// <summary>
        /// How far apart a line end and another line may be and still be joined.
        /// </summary>
        public int JoinGap { get; set; } = 3;

        /// <summary>
        /// How close to a line's end a meeting point must be to count as "at the end" (a corner
        /// or a T) and not as a crossing.
        /// </summary>
        public int EndSlack { get; set; } = 6;

        /// <summary>
        /// The widest break in one straight line that is closed.
        /// </summary>
        public int CollinearGap { get; set; } = 5;

        /// <summary>
        /// How far from the centre of a crossing, along both diagonals, there must be ink for the
        /// crossing to count as a joining dot. Two plain lines that cross leave the diagonals white.
        /// </summary>
        public int DotReach { get; set; } = 4;
    }
}
