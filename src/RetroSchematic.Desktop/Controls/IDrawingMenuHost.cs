//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// What the right-click menu on the drawing (<see cref="DrawingMenu"/>) asks of the window or
    /// page it is in: one method for each entry.
    /// </summary>
    public interface IDrawingMenuHost
    {
        /// <summary>
        /// Asks for the name and ports of a block made from the picked parts.
        /// </summary>
        void MenuMakeBlock();

        /// <summary>
        /// Shows the inside of a block.
        /// </summary>
        /// <param name="instance">
        /// The block's name on this level, such as U1.
        /// </param>
        void MenuOpenBlock(string instance);

        /// <summary>
        /// Puts the inside of a block back on the level shown.
        /// </summary>
        /// <param name="instance">
        /// The block's name on this level.
        /// </param>
        void MenuDissolveBlock(string instance);

        /// <summary>
        /// Puts a port of a block on an edge of its box.
        /// </summary>
        /// <param name="instance">
        /// The block's name on this level.
        /// </param>
        /// <param name="port">
        /// The port's name.
        /// </param>
        /// <param name="edge">
        /// The edge: left, right, top or bottom.
        /// </param>
        void MenuPortEdge(string instance, string port, string edge);

        /// <summary>
        /// Moves a port one place along its edge.
        /// </summary>
        /// <param name="instance">
        /// The block's name on this level.
        /// </param>
        /// <param name="port">
        /// The port's name.
        /// </param>
        /// <param name="step">
        /// -1 for one place earlier, 1 for one place later.
        /// </param>
        void MenuPortAlong(string instance, string port, int step);

        /// <summary>
        /// Goes up one level, out of the block shown.
        /// </summary>
        void MenuUpOneLevel();
    }
}
