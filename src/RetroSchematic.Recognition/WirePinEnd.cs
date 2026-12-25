//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Recognition
{
    /// <summary>
    /// One wire end on a box, with the pin the wire reader settled on, or none.
    /// </summary>
    public sealed class WirePinEnd
    {
        /// <summary>
        /// The wire, an index into <see cref="WireFinding.Wires"/>.
        /// </summary>
        public int Wire { get; init; }

        /// <summary>
        /// The end, an index into the wire's <see cref="WireGroup.Ends"/>.
        /// </summary>
        public int End { get; init; }

        /// <summary>
        /// The box the end is on, an index into the boxes given to the reader.
        /// </summary>
        public int Box { get; init; }

        /// <summary>
        /// The part of that box, or null.
        /// </summary>
        public string? Part { get; init; }

        /// <summary>
        /// The digits read beside the end with nothing else known; empty when no ink was found.
        /// </summary>
        public string Text { get; init; } = "";

        /// <summary>
        /// The pin settled on, or 0 when none was: no ink, a number the chip does not have, a
        /// number another end fits better, or a reading that is not sure enough.
        /// </summary>
        public int Pin { get; set; }

        /// <summary>
        /// How sure the reading of the settled pin is, 0..1: the chance of that pin among the
        /// pins the chip has.
        /// </summary>
        public double Sure { get; set; }

        /// <summary>
        /// Why no pin was settled, in a few words; empty when one was.
        /// </summary>
        public string Why { get; set; } = "";
    }
}
