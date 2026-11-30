//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Mcp
{
    /// <summary>
    /// The RetroSchematic window that hosts the MCP server in its own process. The tools work on
    /// the window's own open sheet through it: the sheet open in the window IS the sheet the MCP
    /// tools see, open_sheet and new_sheet open in the window, and the <c>window_*</c> tools ask
    /// the window directly. Every member is called on the window's UI thread (the server runs
    /// each tool call there, see <see cref="McpHttpServer.CallRunner"/>).
    /// </summary>
    public interface IWindowHost
    {
        /// <summary>
        /// The window's process number, as <c>window_list</c> shows it.
        /// </summary>
        int ProcessId { get; }

        /// <summary>
        /// The editor of the sheet open in the window, or null when none is open.
        /// </summary>
        SheetEditor? Editor { get; }

        /// <summary>
        /// The file of the sheet open in the window, or null (none open, or a new sheet not saved).
        /// </summary>
        string? SheetPath { get; }

        /// <summary>
        /// Opens a sheet file in the window, as File > Open does.
        /// </summary>
        /// <param name="path">
        /// The sheet file.
        /// </param>
        /// <param name="edit">
        /// True to switch edit mode on after opening.
        /// </param>
        /// <returns>
        /// The editor of the sheet now open in the window.
        /// </returns>
        SheetEditor OpenSheet(string path, bool edit);

        /// <summary>
        /// Shows a new sheet, not saved yet, in the window, in edit mode.
        /// </summary>
        /// <param name="netlist">
        /// The new sheet.
        /// </param>
        /// <returns>
        /// The editor of the sheet now open in the window.
        /// </returns>
        SheetEditor NewSheet(Netlist netlist);

        /// <summary>
        /// Saves the window's sheet to a file, as File > Save As does; the window then shows that file.
        /// </summary>
        /// <param name="path">
        /// The file to write.
        /// </param>
        void SaveAs(string path);

        /// <summary>
        /// Called after every tool call: the window brings its menus, lists, title and edit state
        /// up to date with what the call may have changed.
        /// </summary>
        void AfterToolCall();

        /// <summary>
        /// Answers one window topic (<see cref="WindowTopics"/>) from what the window shows now.
        /// </summary>
        /// <param name="topic">
        /// The topic.
        /// </param>
        /// <param name="argument">
        /// The topic's argument, or empty.
        /// </param>
        /// <returns>
        /// The answer.
        /// </returns>
        WindowReply Answer(string topic, string argument);
    }
}
