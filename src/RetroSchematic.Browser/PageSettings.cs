//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System.IO;
using RetroSchematic.Desktop.Themes;
using RetroSchematic.Model;

namespace RetroSchematic.Browser
{
    /// <summary>
    /// Keeps the settings between visits. The page uses the desktop program's own settings
    /// (<see cref="UiSettings"/> and the fixed numbers of <see cref="ToolSettings"/>), which
    /// live in two files; a web page's files are gone when the page is closed, so the text of
    /// both is also kept in the browser's own storage and put back at the next start.
    /// </summary>
    internal static class PageSettings
    {
        /// <summary>
        /// The name the display settings are kept under in the browser.
        /// </summary>
        internal const string UiName = "retroschematic.ui-settings";

        /// <summary>
        /// The name the fixed numbers are kept under in the browser.
        /// </summary>
        internal const string NumbersName = "retroschematic.settings";

        /// <summary>
        /// Writes what the browser kept into the two settings files, before the settings are
        /// first read. Nothing kept: no file, and the settings start at their defaults.
        /// </summary>
        /// <param name="data">
        /// The place the page runs in.
        /// </param>
        /// <param name="folder">
        /// The folder the settings are read from.
        /// </param>
        internal static void Restore(IPageData data, string folder)
        {
            string? ui = data.Kept(UiName);
            string? numbers = data.Kept(NumbersName);
            if (ui == null && numbers == null)
                return;
            Directory.CreateDirectory(folder);
            if (ui != null)
                File.WriteAllText(Path.Combine(folder, UiSettings.FileName), ui);
            if (numbers != null)
                File.WriteAllText(Path.Combine(folder, Path.GetFileName(ToolSettings.DefaultFile)), numbers);
        }

        /// <summary>
        /// Hands the settings as they stand to the browser to keep.
        /// </summary>
        /// <param name="data">
        /// The place the page runs in.
        /// </param>
        /// <returns>
        /// Null when kept, else what went wrong, in words for the status line.
        /// </returns>
        internal static string? Keep(IPageData data)
        {
            string? problem = data.Keep(UiName, UiSettings.Instance.ToJson());
            problem ??= data.Keep(NumbersName, ToolSettings.Current.ToJson());
            return problem == null ? null : "The settings are not kept for the next visit: " + problem;
        }
    }
}
