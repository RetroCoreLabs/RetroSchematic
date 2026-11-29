//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// One named bus action (an IOX write, an IOX read) as a bus catalogue writes it down: the
    /// simulator script steps that make the cycle, in order, with the document they come from.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The steps use {address} and {value} for the numbers of the action, and a step
    /// <c>read GROUP</c> gives the value an IOX read returns. A cycle is only played when a
    /// catalogue holds it; the simulator never makes one up (docs/BUS-SIGNALS.md says which
    /// documents would give the order and timing).
    /// </para>
    /// </remarks>
    public sealed class BusCycle
    {
        /// <summary>
        /// The action's name, such as <c>iox write</c> or <c>iox read</c>.
        /// </summary>
        public string Name { get; set; } = "";

        /// <summary>
        /// The document the order and timing come from.
        /// </summary>
        public string Source { get; set; } = "";

        /// <summary>
        /// The page or figure in that document.
        /// </summary>
        public string Page { get; set; } = "";

        /// <summary>
        /// The script steps, in order.
        /// </summary>
        public List<string> Steps { get; } = new();

        /// <summary>
        /// What an IOX read does with a step holding {wda} when no wda value is given: null puts
        /// Z there (the CPU lets BD go), <c>keep</c> skips the step (the CPU's BD drivers keep the
        /// value they hold).
        /// </summary>
        public string? WdaNotGiven { get; set; }
    }
}
