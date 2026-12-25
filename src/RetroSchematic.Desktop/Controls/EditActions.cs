//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Globalization;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// The edit actions that need no dialog, with the words for the status line: turn the picked
    /// chip, fix the picked signal's wire path or route it automatically again, dissolve a block,
    /// move a port of a block, split a card's crowded pages, give a sheet a pages list, add a page
    /// and put the picked part on another page. One copy for the desktop window and the web page.
    /// </summary>
    public static class EditActions
    {
        /// <summary>
        /// Gives a sheet a pages list, with everything on page 1.
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <param name="keep">
        /// How the change is kept, as the program says it: "Save" or "Download card".
        /// </param>
        /// <returns>
        /// What was done, or why it was refused.
        /// </returns>
        public static string ConvertToPages(SheetSession session, string keep)
        {
            try
            {
                return session.Editor.ConvertToPages()
                    ? "The card now has pages (format version 3): everything is on page 1. " + keep + " to keep it."
                    : "The card has pages already.";
            }
            catch (SheetEditException ex)
            {
                return ex.Message;
            }
        }

        /// <summary>
        /// Adds a page to a card with pages.
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <param name="title">
        /// The new page's title, as in its title block.
        /// </param>
        /// <param name="drawnPage">
        /// The drawn page to show now (the new page), or -1 when none was added.
        /// </param>
        /// <returns>
        /// What was done, or why it was refused.
        /// </returns>
        public static string AddPage(SheetSession session, string title, out int drawnPage)
        {
            drawnPage = -1;
            try
            {
                string id = session.Editor.AddPage(title);
                drawnPage = session.Pages?.FirstOfCardPage(id) ?? -1;
                return "Added page " + id + ". Chips placed now go on it.";
            }
            catch (SheetEditException ex)
            {
                return ex.Message;
            }
        }

        /// <summary>
        /// Puts the picked part on another page of the card.
        /// </summary>
        /// <param name="session">
        /// The sheet shown, with a part picked.
        /// </param>
        /// <param name="page">
        /// The id of the page to put it on.
        /// </param>
        /// <returns>
        /// What was done, or why it was refused; empty when no part is picked.
        /// </returns>
        public static string PartToPage(SheetSession session, string page)
        {
            if (!session.Selected.StartsWith("part:", StringComparison.Ordinal))
                return "";
            string reference = session.Selected.Substring(5);
            try
            {
                System.Collections.Generic.List<string> dropped = session.Editor.SetPartPage(reference, page);
                return reference + " is on page " + page + " now."
                    + (dropped.Count == 0 ? "" : " Fixed wire paths dropped (they ended on the old page): " + string.Join(", ", dropped) + ".");
            }
            catch (SheetEditException ex)
            {
                return ex.Message;
            }
        }

        /// <summary>
        /// Draws the crowded pages of a card with pages as several drawn pages, or goes back to
        /// one drawn page for each original page. Kept in the card.
        /// </summary>
        /// <param name="session">
        /// The sheet shown; a card with a pages list.
        /// </param>
        /// <param name="split">
        /// True to split the crowded pages.
        /// </param>
        /// <returns>
        /// What was done.
        /// </returns>
        public static string SplitPages(SheetSession session, bool split)
        {
            session.SetPageLayout(split ? PageLayoutMode.Split : PageLayoutMode.AsOriginal);
            return split
                ? "Crowded pages are split automatically: " + session.PageCount.ToString(CultureInfo.InvariantCulture) + " drawn pages."
                : "One drawn page per original page.";
        }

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

        /// <summary>
        /// Puts the inside of a block back on the level shown (undoable).
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <param name="instance">
        /// The block's name on this level, such as U1.
        /// </param>
        /// <returns>
        /// What was done, or why it was refused.
        /// </returns>
        public static string DissolveInstance(SheetSession session, string instance)
        {
            try
            {
                session.Editor.DissolveInstance(instance);
                return "Dissolved " + instance + " into this level.";
            }
            catch (SheetEditException e)
            {
                return e.Message;
            }
        }

        /// <summary>
        /// Puts a port of a block on an edge of its box (undoable).
        /// </summary>
        /// <param name="session">
        /// The sheet shown; null is refused like a read-only one.
        /// </param>
        /// <param name="instance">
        /// The block's name on this level.
        /// </param>
        /// <param name="port">
        /// The port's name.
        /// </param>
        /// <param name="side">
        /// The edge.
        /// </param>
        /// <param name="text">
        /// What was done, or why it was refused.
        /// </param>
        /// <returns>
        /// True when the change got as far as the card (taken or refused there); false when it
        /// was refused before that (no edit mode, no such block on this level).
        /// </returns>
        public static bool PortEdge(SheetSession? session, string instance, string port, PortSide side, out string text)
        {
            BlockInstance? inst = PortInstance(session, instance, out text);
            if (inst == null)
                return false;
            try
            {
                session!.Editor.SetPortPosition(inst.Block, port, side, null);
                text = "Port moved.";
            }
            catch (SheetEditException e)
            {
                text = e.Message;
            }
            return true;
        }

        /// <summary>
        /// Moves a port of a block along its edge (undoable).
        /// </summary>
        /// <param name="session">
        /// The sheet shown; null is refused like a read-only one.
        /// </param>
        /// <param name="instance">
        /// The block's name on this level.
        /// </param>
        /// <param name="port">
        /// The port's name.
        /// </param>
        /// <param name="step">
        /// -1 for one place earlier, 1 for one place later.
        /// </param>
        /// <param name="text">
        /// What was done, or why it was refused.
        /// </param>
        /// <returns>
        /// True when the change got as far as the card, as for <see cref="PortEdge"/>.
        /// </returns>
        public static bool PortAlong(SheetSession? session, string instance, string port, int step, out string text)
        {
            BlockInstance? inst = PortInstance(session, instance, out text);
            if (inst == null)
                return false;
            try
            {
                session!.Editor.MovePortAlong(inst.Block, port, step);
                text = "Port moved.";
            }
            catch (SheetEditException e)
            {
                text = e.Message;
            }
            return true;
        }

        // the block a port move is for, or null with the reason it cannot be made
        private static BlockInstance? PortInstance(SheetSession? session, string instance, out string text)
        {
            text = "";
            if (session == null || session.Editor.ReadOnly)
            {
                text = "Moving a port needs edit mode.";
                return null;
            }
            BlockInstance? inst = Hierarchy.FindInstance(session.Netlist.Instances, instance);
            if (inst == null)
                text = "There is no instance " + instance + " on this level.";
            return inst;
        }
    }
}
