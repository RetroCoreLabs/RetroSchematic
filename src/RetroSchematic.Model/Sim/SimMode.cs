//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Model
{
    /// <summary>
    /// How a simulation run treats time, chosen per run.
    /// </summary>
    public enum SimMode
    {
        /// <summary>
        /// Every chip output changes after its datasheet delay (the chip file's timing list).
        /// </summary>
        Delays,

        /// <summary>
        /// Every gate switches at once: a change runs through the logic in order, at the same
        /// moment, with no delays. One-shots and delay lines are times, so they give X and say
        /// they need <see cref="Delays"/>. Races between paths are not shown.
        /// </summary>
        LogicOnly,
    }
}
