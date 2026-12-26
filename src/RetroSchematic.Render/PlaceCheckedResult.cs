//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;

namespace RetroSchematic.Render
{
    /// <summary>
    /// What <see cref="SheetEditor.PlaceCheckedChips"/> did: the chips it placed, the positions it
    /// left alone and why. Nothing is guessed: a position it cannot place is listed here.
    /// </summary>
    public sealed class PlaceCheckedResult
    {
        /// <summary>
        /// The position codes of the chips placed as new parts, in the order they were placed.
        /// </summary>
        public List<string> Placed { get; } = new();

        /// <summary>
        /// The positions that already had a part of the same type; only their boxes were added.
        /// </summary>
        public List<string> AlreadyThere { get; } = new();

        /// <summary>
        /// The positions left without a part, each as "13D: why".
        /// </summary>
        public List<string> Skipped { get; } = new();

        /// <summary>
        /// The positions placed with the chip type the check comment names, because no box of
        /// the position carries a type.
        /// </summary>
        public List<string> TypedFromComment { get; } = new();

        /// <summary>
        /// The parts an earlier run placed under the name of the file their pins were read from,
        /// now given the type the drawing writes, each as "4B: 74153 -> 74S153".
        /// </summary>
        public List<string> Retyped { get; } = new();

        /// <summary>
        /// How many checked chip and gate boxes carry no position code, so they belong to no chip.
        /// </summary>
        public int BoxesWithoutCode { get; set; }

        /// <summary>
        /// How many boxes on the original pages were tied to a part by this run.
        /// </summary>
        public int BoxesTied { get; set; }

        /// <summary>
        /// One line for a status line or a report ("placed 63 chips; 12 positions left: ...").
        /// </summary>
        /// <returns>
        /// The line.
        /// </returns>
        public string Summary()
        {
            string text = "Placed " + Placed.Count + (Placed.Count == 1 ? " chip" : " chips") + " from the checked boxes";
            if (TypedFromComment.Count > 0)
                text += " (" + TypedFromComment.Count + " with the chip type the check comment names)";
            if (AlreadyThere.Count > 0)
                text += "; " + AlreadyThere.Count + " already there";
            if (Retyped.Count > 0)
                text += "; " + Retyped.Count + " given the type the drawing writes";
            if (Skipped.Count > 0)
                text += "; " + Skipped.Count + (Skipped.Count == 1 ? " position" : " positions") + " left without a chip";
            if (BoxesWithoutCode > 0)
                text += "; " + BoxesWithoutCode + (BoxesWithoutCode == 1 ? " box has" : " boxes have") + " no position code";
            return text + ".";
        }
    }
}
