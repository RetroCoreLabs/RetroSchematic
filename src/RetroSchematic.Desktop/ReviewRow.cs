//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// One review box as a row of the list.
    /// </summary>
    public sealed class ReviewRow
    {
        /// <summary>
        /// The box number, 1 = first.
        /// </summary>
        public int Box { get; init; }

        /// <summary>
        /// The text read, or the code read for a chip or gate.
        /// </summary>
        public string Text { get; init; } = "";

        /// <summary>
        /// What the Text column sorts by: numbers by size, then other texts.
        /// </summary>
        public string TextKey => int.TryParse(Text, out _) ? Text.PadLeft(6) : Text;

        /// <summary>
        /// The chip a pin number stands at.
        /// </summary>
        public string Chip { get; init; } = "";

        /// <summary>
        /// The chip type.
        /// </summary>
        public string Type { get; init; } = "";

        /// <summary>
        /// The verdict.
        /// </summary>
        public string State { get; init; } = "";

        /// <summary>
        /// Chip, gate, pin or code.
        /// </summary>
        public string Kind { get; init; } = "";

        /// <summary>
        /// The original page, 1 = first.
        /// </summary>
        public int Page { get; init; }

        /// <summary>
        /// The finder's score.
        /// </summary>
        public double Score { get; init; }

        /// <summary>
        /// The comment.
        /// </summary>
        public string Comment { get; init; } = "";

        /// <summary>
        /// The row as one line of text.
        /// </summary>
        public string Line { get; init; } = "";
    }
}
