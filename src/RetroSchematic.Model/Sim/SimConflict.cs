//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Model
{
    /// <summary>
    /// Two drivers fighting on one line: one drives 0 and another 1.
    /// </summary>
    public sealed class SimConflict
    {
        /// <summary>
        /// Makes a conflict record.
        /// </summary>
        /// <param name="timePs">
        /// When it started, in picoseconds.
        /// </param>
        /// <param name="net">
        /// The line's signal key.
        /// </param>
        /// <param name="drivers">
        /// Every driver on the line with its value, in words.
        /// </param>
        public SimConflict(long timePs, string net, string drivers)
        {
            TimePs = timePs;
            Net = net;
            Drivers = drivers;
        }

        /// <summary>
        /// When it started, in picoseconds.
        /// </summary>
        public long TimePs { get; }

        /// <summary>
        /// The line's signal key.
        /// </summary>
        public string Net { get; }

        /// <summary>
        /// Every driver on the line with its value, in words.
        /// </summary>
        public string Drivers { get; }

        /// <summary>
        /// The conflict in one line.
        /// </summary>
        /// <returns>
        /// The text.
        /// </returns>
        public override string ToString() => "Conflict on " + Net + " at " + LogicSim.TimeText(TimePs) + ": " + Drivers;
    }
}
