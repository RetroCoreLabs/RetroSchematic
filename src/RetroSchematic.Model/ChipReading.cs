//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//
namespace RetroSchematic.Model
{
    /// <summary>
    /// The position code and chip type read beside one chip or gate on an original page, with the
    /// box it was read at; stored on the page's chip or gate box that box overlaps.
    /// </summary>
    public sealed class ChipReading
    {
        /// <summary>
        /// Gets the left edge of the box read at, in page pixels.
        /// </summary>
        public double X { get; init; }

        /// <summary>
        /// Gets the top edge of the box read at, in page pixels.
        /// </summary>
        public double Y { get; init; }

        /// <summary>
        /// Gets the width of the box read at, in page pixels.
        /// </summary>
        public double Width { get; init; }

        /// <summary>
        /// Gets the height of the box read at, in page pixels.
        /// </summary>
        public double Height { get; init; }

        /// <summary>
        /// Gets the position code read (<c>13D</c>), or empty when none is written.
        /// </summary>
        public string Code { get; init; } = "";

        /// <summary>
        /// Gets the chip type read, as the catalogue names it (<c>74LS165</c>), or empty when none is written.
        /// </summary>
        public string Type { get; init; } = "";

        /// <summary>
        /// Gets why a person must look at the reading, or null when the readers agreed.
        /// </summary>
        public string? Ask { get; init; }
    }
}
