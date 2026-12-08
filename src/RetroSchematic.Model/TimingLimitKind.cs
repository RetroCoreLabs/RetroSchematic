//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Model
{
    /// <summary>
    /// The kind of limit the simulator checks (catalog/chips/FORMAT.md, Timing limits).
    /// </summary>
    public enum TimingLimitKind
    {
        /// <summary>
        /// The data pin must not change for at least the minimum before the reference edge.
        /// </summary>
        Setup,

        /// <summary>
        /// The data pin must not change for at least the minimum after the reference edge.
        /// </summary>
        Hold,

        /// <summary>
        /// The pin must stay high for at least the minimum.
        /// </summary>
        PulseWidthHigh,

        /// <summary>
        /// The pin must stay low for at least the minimum.
        /// </summary>
        PulseWidthLow,

        /// <summary>
        /// Two rising edges, or two falling edges, of the pin must be at least the minimum apart:
        /// the period of the highest clock frequency the datasheet guarantees.
        /// </summary>
        ClockPeriod,
    }
}
