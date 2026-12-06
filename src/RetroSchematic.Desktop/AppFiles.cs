//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System.Collections.Generic;
using System.IO;
using RetroFrame.Storage;
using RetroSchematic.Desktop.Themes;
using RetroSchematic.Model;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// Where the window program keeps its files (UI style guide section 17): the data root that the pointer file in
    /// the user's RetroSchematic folder names, with the settings in its Settings folder and the user's themes and
    /// drawing colours in its Themes folder.
    /// </summary>
    /// <remarks>
    /// Done as RetroCommander does it. Older versions kept ui-settings.json and settings.json in the roaming
    /// application folder; they are copied into the data root once, only when they fit, and never deleted there. A
    /// file that does not fit is read and written in the old place until a later start finds the room. The tests set
    /// the settings folders themselves first (TestAppBuilder), and then nothing here touches the user's files.
    /// </remarks>
    internal static class AppFiles
    {
        // The settings files older versions kept in AppData\Roaming\RetroSchematic.
        private static readonly string[] s_oldSettings = { "ui-settings.json", "settings.json" };

        private static readonly List<CopyResult> s_copied = new();
        private static AppFolders? s_folders;

        /// <summary>
        /// Gets the folders; the first read makes them on disk and copies the old settings over.
        /// </summary>
        internal static AppFolders Folders
        {
            get
            {
                if (s_folders == null)
                    Prepare(AppFolders.For("RetroSchematic"));
                return s_folders!;
            }
        }

        /// <summary>
        /// Gets the folders when the app set them up at this start; null when it did not (the tests).
        /// </summary>
        internal static AppFolders? Current => s_folders;

        /// <summary>
        /// Gets a value indicating whether the pointer names a data root that is not there now (a drive unplugged).
        /// </summary>
        internal static bool HomeMissing => AppFolders.For("RetroSchematic").State == HomeState.Missing;

        /// <summary>
        /// Makes the folders, copies the old settings files over once and points both settings files at the folder
        /// they are now in, unless a test chose a folder already.
        /// </summary>
        /// <param name="folders">
        /// The folders to use.
        /// </param>
        internal static void Prepare(AppFolders folders)
        {
            s_folders = folders;
            if (!folders.Create())
                return;
            string settings = folders.Settings;
            Directory.CreateDirectory(settings);
            for (int i = 0; i < s_oldSettings.Length; i++)
            {
                CopyResult result = folders.CopyOld(s_oldSettings[i], settings);
                if (result.Outcome != CopyOutcome.AlreadyThere && result.Outcome != CopyOutcome.NoOldFile)
                    s_copied.Add(result);
                // no room for the copy: this start keeps using the old place (both files live in one folder)
                if (!string.Equals(result.UsePath, result.NewPath, System.StringComparison.OrdinalIgnoreCase))
                    settings = Path.GetDirectoryName(result.UsePath)!;
            }

            UiSettings.DirectoryOverride ??= settings;
            ToolSettings.DirectoryOverride ??= settings;
            UiSettings.Reset();
        }

        /// <summary>
        /// Gives the files copied or kept in the old place at this start, once, for the window to tell.
        /// </summary>
        /// <returns>
        /// The copies made at this start; empty after the first call.
        /// </returns>
        internal static CopyResult[] TakeCopied()
        {
            CopyResult[] all = s_copied.ToArray();
            s_copied.Clear();
            return all;
        }
    }
}
