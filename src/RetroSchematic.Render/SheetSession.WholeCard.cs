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
    // The whole-card view (docs/PLAN.md, "Whole-card view"): every block on one plane, each
    // block shown or folded into a small box. The plane is for looking, so editing is off.
    public sealed partial class SheetSession
    {
        // the editor's read-only state from before the whole-card view was turned on
        private bool _readOnlyBefore;

        /// <summary>
        /// True while the whole card is drawn on one plane instead of the current block's pages.
        /// </summary>
        public bool WholeCard { get; private set; }

        /// <summary>
        /// The blocks folded into a small box on the whole-card plane, by name.
        /// </summary>
        public HashSet<string> HiddenBlocks { get; } = new(StringComparer.Ordinal);

        /// <summary>
        /// The blocks with chips that the whole-card plane shows, in plane order.
        /// </summary>
        /// <returns>
        /// The block names.
        /// </returns>
        public List<string> CardBlocks()
        {
            List<BlockDefinition> areas = CardPlane.Areas(Editor.Root);
            List<string> names = new(areas.Count);
            for (int i = 0; i < areas.Count; i++)
                names.Add(areas[i].Name);
            return names;
        }

        /// <summary>
        /// Turns the whole-card view on or off; editing is blocked while it is on and comes back
        /// as it was when it is turned off.
        /// </summary>
        /// <param name="on">
        /// True to draw the whole card on one plane.
        /// </param>
        public void SetWholeCard(bool on)
        {
            if (on == WholeCard)
                return;
            if (on)
            {
                _readOnlyBefore = Editor.ReadOnly;
                Editor.ReadOnly = true;
            }
            else
            {
                Editor.ReadOnly = _readOnlyBefore;
            }
            WholeCard = on;
            Relayout();
        }

        /// <summary>
        /// Shows a block on the whole-card plane, or folds it into a small box.
        /// </summary>
        /// <param name="block">
        /// The block name.
        /// </param>
        /// <param name="shown">
        /// True to show the block in full.
        /// </param>
        public void SetBlockShown(string block, bool shown)
        {
            bool changed = shown ? HiddenBlocks.Remove(block) : HiddenBlocks.Add(block);
            if (changed && WholeCard)
                Relayout();
        }

        /// <summary>
        /// Sets the folded blocks in one go (all shown when <paramref name="hidden"/> is empty),
        /// drawing the plane once.
        /// </summary>
        /// <param name="hidden">
        /// The names of the blocks to fold.
        /// </param>
        public void SetHiddenBlocks(IList<string> hidden)
        {
            HiddenBlocks.Clear();
            for (int i = 0; i < hidden.Count; i++)
                HiddenBlocks.Add(hidden[i]);
            if (WholeCard)
                Relayout();
        }
    }
}
