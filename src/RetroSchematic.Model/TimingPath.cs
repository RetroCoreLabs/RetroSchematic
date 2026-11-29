//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Model
{
    /// <summary>
    /// One input-to-output path a timing entry stands for, as pin positions in the chip file's
    /// pin list.
    /// </summary>
    public sealed class TimingPath
    {
        /// <summary>
        /// Creates a path.
        /// </summary>
        /// <param name="from">
        /// The input pins (positions in the pin list); null for "any input".
        /// </param>
        /// <param name="to">
        /// The output pin (position in the pin list); -1 for "any output".
        /// </param>
        public TimingPath(int[]? from, int to)
        {
            From = from;
            To = to;
        }

        /// <summary>
        /// The input pins, as positions in the chip file's pin list; null means any input.
        /// </summary>
        public int[]? From { get; }

        /// <summary>
        /// The output pin, as a position in the chip file's pin list; -1 means any output.
        /// </summary>
        public int To { get; }
    }
}
