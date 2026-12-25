//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

namespace RetroSchematic.Model
{
    /// <summary>
    /// How far the work on a card has come, read from what its file holds.
    /// </summary>
    /// <remarks>
    /// <para>
    /// A card file does not say whether its drawing holds every chip of the card, so a card with
    /// chips and at least one wire is <see cref="Drawn"/> whether the drawing is finished or not.
    /// A card with chips and no wire at all is <see cref="ChipsPlaced"/>: its chips were placed
    /// from the checked boxes and its wires are not read yet.
    /// </para>
    /// </remarks>
    public enum CardStage
    {
        /// <summary>
        /// The file holds a drawing: at least one part, on the top level or in a block, and at
        /// least one signal that connects a pin.
        /// </summary>
        Drawn,

        /// <summary>
        /// The file holds parts and no signal that connects a pin: the chips are placed, the
        /// wires are not read.
        /// </summary>
        ChipsPlaced,

        /// <summary>
        /// No drawing. Chips are marked with boxes on the scanned original pages, and every box
        /// has been checked by a person.
        /// </summary>
        ChipsChecked,

        /// <summary>
        /// No drawing. Chips are marked with boxes on the scanned original pages, and at least
        /// one box has not been checked.
        /// </summary>
        ChipsMarked,

        /// <summary>
        /// No drawing and no chip boxes: the file holds scanned original pages only.
        /// </summary>
        ScanOnly,

        /// <summary>
        /// No drawing, no chip boxes and no scanned original page.
        /// </summary>
        Nothing,
    }
}
