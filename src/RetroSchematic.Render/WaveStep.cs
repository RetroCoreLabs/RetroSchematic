//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    /// <summary>
    /// One step of a signal's waveform: from <see cref="TimePs"/> on, until the next step, the
    /// signal has <see cref="Value"/>.
    /// </summary>
    public readonly struct WaveStep
    {
        /// <summary>
        /// Creates a step.
        /// </summary>
        /// <param name="timePs">
        /// When the value starts, in picoseconds.
        /// </param>
        /// <param name="value">
        /// The value from then on.
        /// </param>
        public WaveStep(long timePs, SimValue value)
        {
            TimePs = timePs;
            Value = value;
        }

        /// <summary>
        /// When the value starts, in picoseconds.
        /// </summary>
        public long TimePs { get; }

        /// <summary>
        /// The value from then on.
        /// </summary>
        public SimValue Value { get; }
    }
}
