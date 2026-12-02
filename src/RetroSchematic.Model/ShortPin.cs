//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Model
{
    /// <summary>
    /// A pin of a chip that is not settled on the page yet: a candidate for a number that is hard
    /// to read.
    /// </summary>
    public sealed class ShortPin
    {
        /// <summary>
        /// The pin number.
        /// </summary>
        public int Number { get; init; }

        /// <summary>
        /// The pin's name.
        /// </summary>
        public string Name { get; init; } = "";

        /// <summary>
        /// What the pin is for.
        /// </summary>
        public PinGroup Group { get; init; }

        /// <summary>
        /// True when a box holds it and is not certain; false when it is not found at all.
        /// </summary>
        public bool Found { get; init; }

        /// <summary>
        /// The mark it is shown with: <c>unsure</c> when read but not certain, <c>*</c> when not found.
        /// </summary>
        public string Mark => Found ? "unsure" : "*";

        /// <summary>
        /// What the mark means for this pin and what to do about it.
        /// </summary>
        public string Hint => Found
            ? "Pin " + Number + " (" + Name + ") was read in " + Status.Substring(8) + ", but the reading is not certain.\nPick that box, look at the page, and press Accept if it says " + Number + "; else type the right number."
            : "Pin " + Number + " (" + Name + ") has no box yet. It may still be drawn on the page: the finder can have missed it.\nIf the box you look at is this pin, click it here and press Enter. If it is drawn but has no box, use Add pin number.";

        /// <summary>
        /// Why it is in the list: not found, or which boxes hold it and wait to be settled.
        /// </summary>
        public string Status { get; init; } = "";
    }
}
