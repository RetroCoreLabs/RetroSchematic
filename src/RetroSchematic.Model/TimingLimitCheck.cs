//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Model
{
    /// <summary>
    /// One <c>timingLimits</c> entry resolved to the chip's pins: the pin it is about, the pin
    /// and edge it is measured from (setup and hold), and the minimum.
    /// </summary>
    public sealed class TimingLimitCheck
    {
        /// <summary>
        /// The kind of limit.
        /// </summary>
        public TimingLimitKind Kind { get; set; }

        /// <summary>
        /// The pin the limit is about, as an index into the chip file's pin list.
        /// </summary>
        public int Pin { get; set; }

        /// <summary>
        /// The pin of the reference edge (setup and hold), or -1.
        /// </summary>
        public int RefPin { get; set; } = -1;

        /// <summary>
        /// True when the reference edge is the rising one (low to high).
        /// </summary>
        public bool RefRising { get; set; }

        /// <summary>
        /// For setup only: 1 when the entry is for high-level data, 0 for low-level data, -1 for
        /// both (the datasheet's "setup time, high-level data").
        /// </summary>
        public int DataLevel { get; set; } = -1;

        /// <summary>
        /// The minimum in nanoseconds.
        /// </summary>
        public double MinNs { get; set; }

        /// <summary>
        /// The limit in words: setup to 1CK rising, pulse width low.
        /// </summary>
        public string What { get; set; } = "";
    }
}
