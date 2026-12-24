//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// The Edit menu's actions on the picked chip or signal that need no dialog, with the words
    /// for the status line: turn the chip, fix the signal's wire path, route it automatically
    /// again. One copy for the desktop window and the web page.
    /// </summary>
    public static class EditActions
    {
        /// <summary>
        /// Turns the picked chip round by hand (true), never turns it (false), or lets the layout
        /// decide (null). One undo step; kept in the layout shown.
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <param name="turned">
        /// True, false or null as above.
        /// </param>
        /// <returns>
        /// What was done, or why it was refused; empty when no chip is picked.
        /// </returns>
        public static string TurnPickedChip(SheetSession session, bool? turned)
        {
            if (!session.Selected.StartsWith("part:", StringComparison.Ordinal))
                return "";
            string reference = session.Selected.Substring(5);
            try
            {
                bool now = session.Editor.TurnPart(reference, turned);
                string how = turned == null ? "the layout decides" : turned.Value ? "turned round by hand" : "never turned";
                return reference + ": " + how + "; it is drawn " + (now ? "turned round." : "the normal way.");
            }
            catch (SheetEditException ex)
            {
                return ex.Message;
            }
        }

        /// <summary>
        /// Fixes the picked signal's wire path as it is drawn now, so it is saved with the sheet
        /// (true), or drops a fixed path so the signal is routed automatically again (false).
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <param name="fix">
        /// True to fix the path, false to route automatically again.
        /// </param>
        /// <returns>
        /// What was done, or why it was refused; empty when no signal is picked.
        /// </returns>
        public static string WireOfPickedSignal(SheetSession session, bool fix)
        {
            if (!session.Selected.StartsWith("net:", StringComparison.Ordinal))
                return "";
            string key = session.Selected.Substring(4);
            try
            {
                if (fix)
                {
                    session.FixWire(key);
                    return "The wire of " + key + " is fixed; it is saved with the sheet.";
                }
                Net n = session.Editor.FindNetByKey(key)!;
                session.Editor.ClearWirePath(n.Name, n.Active == ActiveLevel.None ? null : n.Active);
                return "The wire of " + key + " is routed automatically again.";
            }
            catch (SheetEditException ex)
            {
                return ex.Message;
            }
        }
    }
}
