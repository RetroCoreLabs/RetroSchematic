//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    /// <summary>
    /// One signal of the whole card as the whole-card plane joins it: the highest level it
    /// reaches through block ports, and every port end of a block on the plane that carries it.
    /// </summary>
    /// <remarks>
    /// A port signal inside a block is followed up through the instance connections, level by
    /// level, until it is a signal that is not a port of its level (or the top level is reached).
    /// That signal is the card signal. Its key is its instance path and its key on that level:
    /// <c>BDAP_0</c> for a top-level signal, <c>U1/U2/NAME_0</c> for one that stays inside
    /// the block of instance U2 in U1. It is the same name <see cref="Hierarchy.Flatten"/> gives it.
    /// </remarks>
    public sealed class CardSignal
    {
        /// <summary>
        /// The key, used as the owner <c>net:KEY</c> of the plane's wires and name tags.
        /// </summary>
        public string Key { get; init; } = "";

        /// <summary>
        /// The instance names from the top level down to the signal's own level; empty for a
        /// top-level signal.
        /// </summary>
        public List<string> Path { get; init; } = new();

        /// <summary>
        /// The signal on its own level.
        /// </summary>
        public Net Net { get; init; } = new();

        /// <summary>
        /// The port ends on the plane that carry it, in the order the blocks and ports were met.
        /// </summary>
        public List<CardPortEnd> Ends { get; } = new();

        /// <summary>
        /// True when the signal also goes somewhere that is not a block on the plane: a pin of a
        /// card connector (P. or F.), a chip on the top level, or a block drawn a second time.
        /// </summary>
        public bool Elsewhere { get; set; }

        /// <summary>
        /// What a name tag shows in front of the signal's name: as much of the end of
        /// <see cref="Path"/> as tells it from every other card signal of the same name and level
        /// (empty when the name alone does), each instance name with a slash after it.
        /// </summary>
        public string TagPrefix { get; set; } = "";
    }
}
