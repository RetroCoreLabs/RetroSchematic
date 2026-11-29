//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Globalization;

namespace RetroSchematic.Model
{
    /// <summary>
    /// One setup, hold or pulse-width limit of a chip file (<c>timingLimits</c>) that a run broke:
    /// when, which chip and pin, the limit and what was measured.
    /// </summary>
    public sealed class SimTimingFault
    {
        /// <summary>
        /// Makes a fault record.
        /// </summary>
        /// <param name="timePs">
        /// When the limit was broken, in picoseconds.
        /// </param>
        /// <param name="chip">
        /// The chip's board position, such as 11D.
        /// </param>
        /// <param name="type">
        /// The chip's type, such as 74LS74A.
        /// </param>
        /// <param name="pin">
        /// The pin the limit is about, as the sheet writes it with its name: 11D.2 (1D).
        /// </param>
        /// <param name="what">
        /// The limit's kind as the chip file writes it, with its reference edge: setup to 1CK rising.
        /// </param>
        /// <param name="limitNs">
        /// The datasheet's minimum, in nanoseconds.
        /// </param>
        /// <param name="measuredPs">
        /// What the run gave, in picoseconds.
        /// </param>
        public SimTimingFault(long timePs, string chip, string type, string pin, string what, double limitNs, long measuredPs)
        {
            TimePs = timePs;
            Chip = chip;
            Type = type;
            Pin = pin;
            What = what;
            LimitNs = limitNs;
            MeasuredPs = measuredPs;
        }

        /// <summary>
        /// When the limit was broken, in picoseconds.
        /// </summary>
        public long TimePs { get; }

        /// <summary>
        /// The chip's board position.
        /// </summary>
        public string Chip { get; }

        /// <summary>
        /// The chip's type.
        /// </summary>
        public string Type { get; }

        /// <summary>
        /// The pin the limit is about, with its name.
        /// </summary>
        public string Pin { get; }

        /// <summary>
        /// The limit's kind with its reference edge.
        /// </summary>
        public string What { get; }

        /// <summary>
        /// The datasheet's minimum, in nanoseconds.
        /// </summary>
        public double LimitNs { get; }

        /// <summary>
        /// What the run gave, in picoseconds.
        /// </summary>
        public long MeasuredPs { get; }

        /// <summary>
        /// The fault in one line.
        /// </summary>
        /// <returns>
        /// The text.
        /// </returns>
        public override string ToString()
            => "Timing fault at " + LogicSim.TimeText(TimePs) + ": " + Chip + " (" + Type + ") pin " + Pin + ", " + What
                + ": at least " + LimitNs.ToString(CultureInfo.InvariantCulture) + " ns needed, " + LogicSim.TimeText(MeasuredPs) + " measured";
    }
}
