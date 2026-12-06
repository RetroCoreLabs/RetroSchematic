//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using Avalonia.Controls;

namespace RetroSchematic.Desktop.Tests
{
    /// <summary>
    /// Presses a button or menu item that carries a named command, as a click does.
    /// </summary>
    /// <remarks>
    /// Avalonia runs a control's command from the control's own click code, not from the Click event, so raising
    /// the Click event no longer does anything on these controls. A click runs the command with the control as its
    /// parameter (MainWindow sets that up, UiCommand); this does the same. A switch button is turned over by a real
    /// click before the command runs: a test sets <c>IsChecked</c> itself first, as before.
    /// </remarks>
    internal static class Press
    {
        /// <summary>
        /// Runs the control's command as a click on it does.
        /// </summary>
        /// <param name="control">
        /// A button or menu item with a command.
        /// </param>
        public static void On(Control control)
        {
            if (control is MenuItem item)
                item.Command!.Execute(item.CommandParameter);
            else
                ((Button)control).Command!.Execute(((Button)control).CommandParameter);
        }
    }
}
