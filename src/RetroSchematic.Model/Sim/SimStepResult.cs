//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Model
{
    /// <summary>
    /// What one script step did, for the JSON results of the <c>simulate</c> command.
    /// </summary>
    public sealed class SimStepResult
    {
        /// <summary>
        /// The script line number, from 1.
        /// </summary>
        public int Line { get; set; }

        /// <summary>
        /// The step as written.
        /// </summary>
        public string Step { get; set; } = "";

        /// <summary>
        /// The simulated time when the step began, in picoseconds.
        /// </summary>
        public long TimePs { get; set; }

        /// <summary>
        /// What the step did or read, in words.
        /// </summary>
        public string Said { get; set; } = "";

        /// <summary>
        /// True when an expect step failed.
        /// </summary>
        public bool Failed { get; set; }

        /// <summary>
        /// For a group read or an IOX read: the value with X and Z bits named; otherwise null.
        /// </summary>
        public SimBusValue? Value { get; set; }
    }
}
