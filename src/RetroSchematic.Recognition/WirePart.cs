//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using RetroSchematic.Model;

namespace RetroSchematic.Recognition
{
    /// <summary>
    /// A chip or gate box on a scanned page together with the part it shows, as the wire reader
    /// needs it.
    /// </summary>
    /// <param name="Box">
    /// The box on the page.
    /// </param>
    /// <param name="Ref">
    /// The part the box shows (<c>13D</c>), or null when the box is tied to no part.
    /// </param>
    /// <param name="Chip">
    /// The part's chip from the catalogue, or null when it is not known.
    /// </param>
    /// <param name="Gate">
    /// True when the box shows one gate of the chip, false when it shows the chip as a box.
    /// </param>
    public readonly record struct WirePart(WireBox Box, string? Ref, ChipInfo? Chip, bool Gate);
}
