//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    /// <summary>
    /// One port end on the edge of a block's frame on the whole-card plane: one signal of one
    /// port (a bus port has one end per signal it carries).
    /// </summary>
    public sealed class CardPortEnd
    {
        /// <summary>
        /// The block whose frame the end is on.
        /// </summary>
        public string Block { get; init; } = "";

        /// <summary>
        /// The port.
        /// </summary>
        public BlockPort Port { get; init; } = new();

        /// <summary>
        /// Which of the port's signals it is, 0 for a single port.
        /// </summary>
        public int Member { get; init; }

        /// <summary>
        /// The signal inside the block.
        /// </summary>
        public Net Inner { get; init; } = new();

        /// <summary>
        /// The card signal it carries.
        /// </summary>
        public CardSignal Signal { get; init; } = new();

        /// <summary>
        /// True when the end is drawn on the frame's left edge, false for the right edge. Set by
        /// the plane: the side facing the blocks it connects to, or the fixed rule (inputs left).
        /// </summary>
        public bool OnLeft { get; set; }

        /// <summary>
        /// The end's name in <see cref="SchematicDrawing.Pins"/>: block, colon, port, dot and the
        /// member number (<c>F_ND_INT:BD_0.3</c>).
        /// </summary>
        public string Key => Block + ":" + Port.Name + "." + Member.ToString(System.Globalization.CultureInfo.InvariantCulture);
    }
}
