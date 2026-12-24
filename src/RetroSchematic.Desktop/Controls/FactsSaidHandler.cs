//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// Handles what the facts editor says after a save: what was saved, or why it was refused.
    /// The host puts it on its status line.
    /// </summary>
    /// <param name="text">
    /// The words for the status line.
    /// </param>
    public delegate void FactsSaidHandler(string text);
}
