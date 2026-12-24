//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// The changes to a sheet's layouts, with the words for the status line: show another
    /// layout, add an empty one, copy, rename and delete the one shown. A layout is drawing
    /// only, so these work read-only too. One copy for the desktop window and the web page.
    /// </summary>
    public static class LayoutActions
    {
        /// <summary>
        /// Shows another layout of the sheet.
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <param name="name">
        /// The layout's name.
        /// </param>
        /// <returns>
        /// What was done, or why it was refused.
        /// </returns>
        public static string Choose(SheetSession session, string name)
        {
            try
            {
                session.Editor.ChooseLayout(name);
                return "Layout shown: " + session.Editor.ShownLayout + ".";
            }
            catch (SheetEditException ex)
            {
                return ex.Message;
            }
        }

        /// <summary>
        /// Adds a layout with no places (everything drawn automatically) and shows it.
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <param name="name">
        /// The new layout's name.
        /// </param>
        /// <returns>
        /// What was done, or why it was refused.
        /// </returns>
        public static string Add(SheetSession session, string name)
        {
            try
            {
                session.Editor.AddLayout(name);
                return "New layout shown, every place drawn automatically: " + session.Editor.ShownLayout + ".";
            }
            catch (SheetEditException ex)
            {
                return ex.Message;
            }
        }

        /// <summary>
        /// Copies the layout shown under a new name and shows the copy.
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <param name="name">
        /// The copy's name.
        /// </param>
        /// <returns>
        /// What was done, or why it was refused.
        /// </returns>
        public static string Copy(SheetSession session, string name)
        {
            try
            {
                session.Editor.CopyLayout(name);
                return "Copy shown: " + session.Editor.ShownLayout + ".";
            }
            catch (SheetEditException ex)
            {
                return ex.Message;
            }
        }

        /// <summary>
        /// Renames the layout shown.
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <param name="newName">
        /// The new name.
        /// </param>
        /// <returns>
        /// What was done, or why it was refused.
        /// </returns>
        public static string Rename(SheetSession session, string newName)
        {
            try
            {
                session.Editor.RenameLayout(session.Editor.ShownLayout, newName);
                return "Layout renamed: " + session.Editor.ShownLayout + ".";
            }
            catch (SheetEditException ex)
            {
                return ex.Message;
            }
        }

        /// <summary>
        /// Deletes the layout shown and shows its neighbour.
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <returns>
        /// What was done, or why it was refused.
        /// </returns>
        public static string Delete(SheetSession session)
        {
            try
            {
                session.Editor.DeleteLayout(session.Editor.ShownLayout);
                return "Layout deleted; shown: " + session.Editor.ShownLayout + ".";
            }
            catch (SheetEditException ex)
            {
                return ex.Message;
            }
        }
    }
}
