//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Threading.Tasks;
using Avalonia.Controls;
using Avalonia.Interactivity;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// What the board panel (<see cref="BoardPanel"/>) asks of the window or page it is in.
    /// </summary>
    public interface IBoardPanelHost
    {
        /// <summary>
        /// True when the card's files and the reader's own files are on this computer's disk:
        /// the rows then show thumbnails, and pages and photos can be imported and replaced.
        /// False in the web page, which fetches a picture only when it is shown and hands back
        /// the card file alone.
        /// </summary>
        bool FilesOnThisComputer { get; }

        /// <summary>
        /// Offers a button of the panel to the host, to carry one of its named commands.
        /// </summary>
        /// <param name="button">
        /// The button.
        /// </param>
        /// <param name="command">
        /// The command's name, such as ui.board.save.
        /// </param>
        /// <param name="value">
        /// For a button that is one item of a list: which one; else null.
        /// </param>
        /// <param name="click">
        /// What the button does.
        /// </param>
        /// <returns>
        /// True when the host took the button (its command now runs <paramref name="click"/>);
        /// false when the panel is to put the click on the button itself.
        /// </returns>
        bool BindButton(Button button, string command, string? value, EventHandler<RoutedEventArgs> click);

        /// <summary>
        /// Takes the named commands off buttons the host took before.
        /// </summary>
        /// <param name="buttons">
        /// The buttons.
        /// </param>
        void UnbindButtons(Control[] buttons);

        /// <summary>
        /// Lets the user pick one file of this computer.
        /// </summary>
        /// <param name="title">
        /// What is asked for.
        /// </param>
        /// <param name="patterns">
        /// The file name patterns offered, such as *.png.
        /// </param>
        /// <returns>
        /// The file's path, or null when none was picked.
        /// </returns>
        Task<string?> PickFileAsync(string title, string[] patterns);

        /// <summary>
        /// Asks which pages of a PDF are the original pages of the sheet.
        /// </summary>
        /// <param name="file">
        /// The PDF's file name.
        /// </param>
        /// <param name="count">
        /// How many pages it has.
        /// </param>
        /// <returns>
        /// The answer as typed (64, 63-65, or 1, 3), or null when the question was closed.
        /// </returns>
        Task<string?> AskPagesAsync(string file, int count);
    }
}
