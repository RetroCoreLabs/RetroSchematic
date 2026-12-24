//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using Avalonia.Controls;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// Handles a save button the facts editor has just made, before it is shown: the host puts
    /// the save on it (the desktop window as a named command, the web page as a click).
    /// </summary>
    /// <param name="which">
    /// Which save it is: <see cref="FactsEditor.SignalButton"/>, <see cref="FactsEditor.PartButton"/>
    /// or <see cref="FactsEditor.PinButton"/>.
    /// </param>
    /// <param name="button">
    /// The new button.
    /// </param>
    public delegate void FactsButtonHandler(string which, Button button);
}
