//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Model
{
    /// <summary>
    /// What a pin is for, as the pin grid and the chip pictures group and colour it.
    /// </summary>
    public enum PinGroup
    {
        /// <summary>
        /// Input, clock or enable.
        /// </summary>
        Input,

        /// <summary>
        /// Output.
        /// </summary>
        Output,

        /// <summary>
        /// Supply or ground.
        /// </summary>
        Power,

        /// <summary>
        /// Analog or not connected.
        /// </summary>
        Other,
    }
}
