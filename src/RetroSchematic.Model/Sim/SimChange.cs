//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Model
{
    /// <summary>
    /// One change of a line's value.
    /// </summary>
    public readonly struct SimChange
    {
        /// <summary>
        /// When, in picoseconds.
        /// </summary>
        public readonly long TimePs;

        /// <summary>
        /// The line's signal key.
        /// </summary>
        public readonly string Net;

        /// <summary>
        /// The new value.
        /// </summary>
        public readonly SimValue Value;

        /// <summary>
        /// Makes a change record.
        /// </summary>
        /// <param name="timePs">
        /// When, in picoseconds.
        /// </param>
        /// <param name="net">
        /// The line's signal key.
        /// </param>
        /// <param name="value">
        /// The new value.
        /// </param>
        public SimChange(long timePs, string net, SimValue value)
        {
            TimePs = timePs;
            Net = net;
            Value = value;
        }
    }
}
