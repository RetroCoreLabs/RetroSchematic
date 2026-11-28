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
        // a look-up editor per block on the plane, standing on that block's level, made when a
        // pick in the block is first looked up; emptied whenever the plane is drawn again
        private readonly Dictionary<string, SheetEditor> _planeLevels = new(StringComparer.Ordinal);

        // the names of the blocks drawn on the plane, longest first, so "A/B" is tried before "A"
        private readonly List<string> _planeBlocks = new();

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

        /// <summary>
        /// The level a name from the whole-card plane belongs to. On the plane a name carries its
        /// block (<c>LO_SCSI/14D</c>, see <see cref="CardPlane"/>): this gives a read-only editor
        /// standing on that block, and the name inside it (<c>14D</c>). Off the plane, or for a
        /// name with no block, it gives the session's own editor and the name as it is.
        /// </summary>
        /// <param name="name">
        /// The name (a part reference, a pin, a signal key, a gate id and so on).
        /// </param>
        /// <param name="local">
        /// Gets the name inside the block.
        /// </param>
        /// <param name="prefix">
        /// Gets the block and a slash that were taken off, or empty.
        /// </param>
        /// <returns>
        /// The editor to look the name up in.
        /// </returns>
        internal SheetEditor LevelOfName(string name, out string local, out string prefix)
        {
            local = name;
            prefix = "";
            if (!WholeCard)
                return Editor;
            for (int i = 0; i < _planeBlocks.Count; i++)
            {
                string block = _planeBlocks[i];
                if (name.Length <= block.Length + 1 || name[block.Length] != '/' || !name.StartsWith(block, StringComparison.Ordinal))
                    continue;
                if (!_planeLevels.TryGetValue(block, out SheetEditor? ed))
                {
                    List<string>? path = CardPlane.PathTo(Editor.Root, block);
                    if (path == null)
                        continue;
                    // a second editor on the same card, read-only, only walked down to the block
                    ed = new SheetEditor(Editor.Root, Editor.Catalog) { ReadOnly = true };
                    for (int k = 0; k < path.Count; k++)
                        ed.EnterInstance(path[k]);
                    _planeLevels[block] = ed;
                }
                local = name.Substring(block.Length + 1);
                prefix = name.Substring(0, block.Length + 1);
                return ed;
            }
            return Editor;
        }

        /// <summary>
        /// The level an owner name (<c>part:LO_SCSI/14D</c>) belongs to, and the owner name
        /// inside it (<c>part:14D</c>); see <see cref="LevelOfName"/>.
        /// </summary>
        /// <param name="owner">
        /// The owner name.
        /// </param>
        /// <param name="local">
        /// Gets the owner name inside the block.
        /// </param>
        /// <param name="prefix">
        /// Gets the block and a slash that were taken off, or empty.
        /// </param>
        /// <returns>
        /// The editor to look the owner up in.
        /// </returns>
        internal SheetEditor LevelOf(string owner, out string local, out string prefix)
        {
            int colon = owner.IndexOf(':');
            if (!WholeCard || colon < 0)
            {
                local = owner;
                prefix = "";
                return Editor;
            }
            SheetEditor ed = LevelOfName(owner.Substring(colon + 1), out string inner, out prefix);
            local = owner.Substring(0, colon + 1) + inner;
            return ed;
        }

        // the plane is drawn again: the blocks on it may have changed, so the look-ups are dropped
        private void ResetPlaneLevels()
        {
            _planeLevels.Clear();
            _planeBlocks.Clear();
            if (!WholeCard)
                return;
            List<BlockDefinition> areas = CardPlane.Areas(Editor.Root);
            for (int i = 0; i < areas.Count; i++)
                _planeBlocks.Add(areas[i].Name);
            _planeBlocks.Sort(LongestFirst);
        }

        private static int LongestFirst(string a, string b)
        {
            int c = b.Length.CompareTo(a.Length);
            return c != 0 ? c : string.CompareOrdinal(a, b);
        }
    }
}
