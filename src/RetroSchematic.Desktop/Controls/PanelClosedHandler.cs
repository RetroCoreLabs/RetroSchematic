//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// Handles the end of a panel that asks for something (add a passive part, new bus, make
    /// block): its main button did the work, or Cancel was pressed. The host takes the panel away.
    /// </summary>
    public delegate void PanelClosedHandler();
}
