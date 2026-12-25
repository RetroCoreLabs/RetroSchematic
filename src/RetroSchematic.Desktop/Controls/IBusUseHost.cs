//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Threading.Tasks;
using Avalonia.Controls;
using Avalonia.Interactivity;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// What the bus use panel (<see cref="BusUsePanel"/>) asks of the window or page it is in:
    /// the sheet shown, where the chip catalogue is, the named commands on its buttons, showing
    /// a chip on its card, and handing over the report.
    /// </summary>
    public interface IBusUseHost
    {
        /// <summary>
        /// Gets the sheet shown, or null. It is read as it is on screen, in place of its file.
        /// </summary>
        SheetSession? Session { get; }

        /// <summary>
        /// Gets the chip catalogue's folder to use when no sheet is shown, or null. The cards
        /// are read from the sheets folder beside it.
        /// </summary>
        string? CatalogFolder { get; }

        /// <summary>
        /// Puts a button under one of the program's named commands, or leaves it a plain button
        /// where there are none.
        /// </summary>
        /// <param name="button">
        /// The button.
        /// </param>
        /// <param name="command">
        /// The command's name, such as <c>ui.bus-use.read-again</c>.
        /// </param>
        /// <param name="click">
        /// What the button does.
        /// </param>
        void BindButton(Button button, string command, EventHandler<RoutedEventArgs> click);

        /// <summary>
        /// Takes the panel's buttons off the named commands again.
        /// </summary>
        /// <param name="buttons">
        /// The buttons bound before.
        /// </param>
        void UnbindButtons(Control[] buttons);

        /// <summary>
        /// Shows a chip on its card: opens the card when another is shown, goes into the chip's
        /// block and picks the chip.
        /// </summary>
        /// <param name="sheetFile">
        /// The card's file; empty for the sheet shown.
        /// </param>
        /// <param name="path">
        /// The blocks down to the chip, separated by <c>/</c>; empty for the card's top level.
        /// </param>
        /// <param name="part">
        /// The chip's reference.
        /// </param>
        void ShowBusChip(string sheetFile, string path, string part);

        /// <summary>
        /// Hands over the report: the desktop window asks where to save it, the web page gives
        /// it to the browser as a download.
        /// </summary>
        /// <param name="suggestedName">
        /// The file name to offer.
        /// </param>
        /// <param name="markdown">
        /// The report's whole text.
        /// </param>
        /// <returns>
        /// The words for the panel's status line, or null when the user gave up.
        /// </returns>
        Task<string?> SaveReportAsync(string suggestedName, string markdown);
    }
}
