//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Recognition
{
    /// <summary>
    /// A chip or gate box on a scanned page, as the wire finder needs it: the lines inside it and
    /// along its edge are the symbol, and a line that runs into it from outside ends at a pin.
    /// </summary>
    /// <param name="X">
    /// Left edge, page pixels.
    /// </param>
    /// <param name="Y">
    /// Top edge, page pixels.
    /// </param>
    /// <param name="Width">
    /// Width, page pixels.
    /// </param>
    /// <param name="Height">
    /// Height, page pixels.
    /// </param>
    public readonly record struct WireBox(int X, int Y, int Width, int Height);
}
