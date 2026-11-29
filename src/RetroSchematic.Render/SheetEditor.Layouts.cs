//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    /// <summary>
    /// Several named layouts in one sheet (docs/FORMAT.md, "Several layouts"): list, choose,
    /// add, copy, rename and delete them. Every edit that moves something goes to the layout
    /// shown. Each change here is one undo step; like the display values they are drawing only,
    /// so they are allowed in read-only mode.
    /// </summary>
    public sealed partial class SheetEditor
    {
        // one change to the named layouts of a whole sheet
        private delegate void LayoutStep(Netlist root);

        /// <summary>
        /// The names of the sheet's layouts in order (<see cref="SheetLayouts.Names"/>).
        /// </summary>
        public List<string> LayoutNames => SheetLayouts.Names(Root);

        /// <summary>
        /// The name of the layout shown.
        /// </summary>
        public string ShownLayout => SheetLayouts.Shown(Root);

        /// <summary>
        /// Shows another layout. One undo step.
        /// </summary>
        /// <param name="name">
        /// The layout's name.
        /// </param>
        /// <exception cref="SheetEditException">
        /// There is no layout of that name.
        /// </exception>
        public void ChooseLayout(string name)
        {
            if (string.Equals(name, ShownLayout, StringComparison.OrdinalIgnoreCase))
                return;
            LayoutChange(r => SheetLayouts.Choose(r, name));
        }

        /// <summary>
        /// Adds a layout with no places (everything drawn automatically) and shows it. One undo step.
        /// </summary>
        /// <param name="name">
        /// The new layout's name.
        /// </param>
        /// <exception cref="SheetEditException">
        /// The name is empty or taken.
        /// </exception>
        public void AddLayout(string name) => LayoutChange(r => SheetLayouts.Add(r, name.Trim(), copy: false));

        /// <summary>
        /// Copies the layout shown under a new name and shows the copy. One undo step.
        /// </summary>
        /// <param name="name">
        /// The copy's name.
        /// </param>
        /// <exception cref="SheetEditException">
        /// The name is empty or taken.
        /// </exception>
        public void CopyLayout(string name) => LayoutChange(r => SheetLayouts.Add(r, name.Trim(), copy: true));

        /// <summary>
        /// Gives a layout another name. One undo step.
        /// </summary>
        /// <param name="name">
        /// The layout's name now.
        /// </param>
        /// <param name="newName">
        /// The new name.
        /// </param>
        /// <exception cref="SheetEditException">
        /// No such layout, or the new name is empty or taken.
        /// </exception>
        public void RenameLayout(string name, string newName) => LayoutChange(r => SheetLayouts.Rename(r, name, newName.Trim()));

        /// <summary>
        /// Deletes a layout; deleting the one shown shows its neighbour. One undo step.
        /// </summary>
        /// <param name="name">
        /// The layout's name.
        /// </param>
        /// <exception cref="SheetEditException">
        /// No such layout, or it is the only one.
        /// </exception>
        public void DeleteLayout(string name) => LayoutChange(r => SheetLayouts.Delete(r, name));

        // one undo step; tried on a copy first, so a refused change leaves the sheet (and the
        // redo list) as it was
        private void LayoutChange(LayoutStep step)
        {
            SyncBack();
            try
            {
                step(NetlistReader.Clone(Root));
            }
            catch (ArgumentException e)
            {
                throw new SheetEditException(e.Message, e);
            }
            Snapshot();
            step(Root);
            // the level shown is made again from the new places (a block's view holds its layout)
            ShowLevel();
            Done();
        }
    }
}
