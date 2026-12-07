//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// One chip found on a board photo as a row of the photo check list.
    /// </summary>
    public sealed class PhotoChipRow
    {
        /// <summary>
        /// The chip number, 1 = first.
        /// </summary>
        public int Chip { get; init; }

        /// <summary>
        /// The position code the board grid gives the chip's middle.
        /// </summary>
        public string Code { get; init; } = "";

        /// <summary>
        /// What the Code column sorts by: row letter, then column number.
        /// </summary>
        public string CodeKey { get; init; } = "";

        /// <summary>
        /// The type: confirmed, or read off the print (then followed by "?").
        /// </summary>
        public string Type { get; init; } = "";

        /// <summary>
        /// The board cells the chip covers (1-2B-C for a big chip).
        /// </summary>
        public string Cells { get; init; } = "";

        /// <summary>
        /// What the chip catalogue says the type is.
        /// </summary>
        public string Title { get; init; } = "";

        /// <summary>
        /// The drawing's chips at those cells (10C 7485).
        /// </summary>
        public string Drawing { get; init; } = "";

        /// <summary>
        /// The photo held against the drawing: agrees, DIFFERS, ...
        /// </summary>
        public string Match { get; init; } = "";

        /// <summary>
        /// The print as read off the photo.
        /// </summary>
        public string Print { get; init; } = "";

        /// <summary>
        /// The verdict.
        /// </summary>
        public string State { get; init; } = "";

        /// <summary>
        /// The comment.
        /// </summary>
        public string Comment { get; init; } = "";
    }
}
