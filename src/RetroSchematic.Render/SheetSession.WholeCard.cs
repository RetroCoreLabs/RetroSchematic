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

        // the card signals the plane joins between its frames, by key (net:KEY owns their wires)
        private readonly Dictionary<string, CardSignal> _planeSignals = new(StringComparer.Ordinal);

        // each block's drawing from the last plane, so a change lays out only its own block
        private readonly CardPlaneCache _planeCache = new();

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
                // opened from edit mode: the moves the plane allows (a frame by its header, a
                // chip by its body) and undo and redo still work
                Editor.MovesAllowed = !_readOnlyBefore;
            }
            else
            {
                Editor.ReadOnly = _readOnlyBefore;
                Editor.MovesAllowed = false;
            }
            WholeCard = on;
            Relayout();
        }

        /// <summary>
        /// True when edit mode is on: the editor takes changes, or, on the whole-card view, it
        /// was on when the view was opened (or switched on since) and the plane takes its moves.
        /// </summary>
        public bool EditMode => WholeCard ? !_readOnlyBefore : !Editor.ReadOnly;

        /// <summary>
        /// Switches edit mode on or off. On the whole-card view the plane stays read-only: edit
        /// mode only lets its moves through, and comes back in full when the view is left.
        /// </summary>
        /// <param name="on">
        /// True for edit mode.
        /// </param>
        public void SetEditMode(bool on)
        {
            if (WholeCard)
            {
                _readOnlyBefore = !on;
                Editor.MovesAllowed = on;
                return;
            }
            Editor.ReadOnly = !on;
        }

        /// <summary>
        /// On the whole-card plane: puts a block's frame with its top left corner at a point
        /// (drawing units of the plane), stored in whole mm as the block's place
        /// (<c>layout.blocks</c>). One undo step.
        /// </summary>
        /// <param name="block">
        /// The block.
        /// </param>
        /// <param name="x">
        /// The new left edge, drawing units; below 0 counts as 0.
        /// </param>
        /// <param name="y">
        /// The new top edge, drawing units; below 0 counts as 0.
        /// </param>
        /// <exception cref="SheetEditException">
        /// Not on the plane, moves are not allowed, or no such block on it.
        /// </exception>
        public void MoveBlockOnPlane(string block, double x, double y)
        {
            if (!WholeCard)
                throw new SheetEditException("A block's frame is moved on the whole-card view.");
            double mx = Math.Max(0, Math.Round(x / SheetLayout.UnitsPerMm, MidpointRounding.AwayFromZero));
            double my = Math.Max(0, Math.Round(y / SheetLayout.UnitsPerMm, MidpointRounding.AwayFromZero));
            Editor.SetBlockOffset(block, mx, my);
        }

        /// <summary>
        /// On the whole-card plane: moves a chip of a block by a distance (drawing units), in
        /// whole mm. It writes the same position the block's own page uses, so the chip is moved
        /// there too. One undo step.
        /// </summary>
        /// <param name="owner">
        /// The chip as the plane names it, <c>part:BLOCK/REF</c> (a gate, <c>gate:BLOCK/REF/n</c>,
        /// stands for its chip).
        /// </param>
        /// <param name="dx">
        /// How far right, drawing units.
        /// </param>
        /// <param name="dy">
        /// How far down, drawing units.
        /// </param>
        /// <exception cref="SheetEditException">
        /// Not on the plane, moves are not allowed, or the owner is not a chip of a block.
        /// </exception>
        public void MoveChipOnPlane(string owner, double dx, double dy)
        {
            if (!WholeCard)
                throw new SheetEditException("This move is for the whole-card view.");
            string whole = WholeOf(owner);
            LevelOf(whole, out string local, out string prefix);
            if (prefix.Length == 0 || !local.StartsWith("part:", StringComparison.Ordinal))
                throw new SheetEditException("Only a chip inside a block can be moved on the whole-card view.");
            string block = prefix.Substring(0, prefix.Length - 1);
            List<string> path = CardPlane.PathTo(Editor.Root, block)
                ?? throw new SheetEditException($"Block {block} is not reached from the top level.");
            Editor.MovePartIn(path, local.Substring(5),
                Math.Round(dx / SheetLayout.UnitsPerMm, MidpointRounding.AwayFromZero),
                Math.Round(dy / SheetLayout.UnitsPerMm, MidpointRounding.AwayFromZero));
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
        /// True when the whole-card plane puts each block port on the frame edge facing the
        /// blocks it joins; false for the fixed rule (inputs left, the others right).
        /// </summary>
        public bool PlanePortsFacePartners => _options.PlanePortsFacePartners;

        /// <summary>
        /// Chooses where the whole-card plane puts the block ports (see
        /// <see cref="LayoutOptions.PlanePortsFacePartners"/>); the plane is drawn again when shown.
        /// </summary>
        /// <param name="face">
        /// True for the side facing the joined blocks, false for the fixed rule.
        /// </param>
        public void SetPlanePortsFacePartners(bool face)
        {
            if (face == _options.PlanePortsFacePartners)
                return;
            _options.PlanePortsFacePartners = face;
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
            // a card signal (the owner of the wires between the frames): the level it is on
            if (_planeSignals.TryGetValue(name, out CardSignal? signal))
            {
                local = SheetLayout.NetKey(signal.Net);
                return LevelEditor("#" + string.Join("/", signal.Path), signal.Path);
            }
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
                    ed = LevelEditor(block, path);
                }
                local = name.Substring(block.Length + 1);
                prefix = name.Substring(0, block.Length + 1);
                return ed;
            }
            return Editor;
        }

        /// <summary>
        /// The card signal the plane joins between its frames under a key, or null (also off
        /// the plane).
        /// </summary>
        /// <param name="key">
        /// The key, as in the owner <c>net:KEY</c> of the plane's wires and name tags.
        /// </param>
        /// <returns>
        /// The card signal, or null.
        /// </returns>
        public CardSignal? CardSignalOf(string key) => WholeCard && _planeSignals.TryGetValue(key, out CardSignal? s) ? s : null;

        /// <summary>
        /// The owner a pick made somewhere else (the board photo) has on the drawing shown. On the
        /// whole-card plane a chip carries its block (<c>part:14D</c> becomes
        /// <c>part:LO_SCSI/14D</c>): a chip already picked in one block stays in that block, else
        /// the first block on the plane that holds it and is shown, else the first that holds it.
        /// Off the plane, or for anything else, the owner as it is.
        /// </summary>
        /// <param name="owner">
        /// The owner name without a block.
        /// </param>
        /// <returns>
        /// The owner name on the drawing.
        /// </returns>
        public string OwnerOnView(string owner)
        {
            if (!WholeCard || !owner.StartsWith("part:", StringComparison.Ordinal))
                return owner;
            if (Selected.StartsWith("part:", StringComparison.Ordinal))
            {
                LevelOf(Selected, out string local, out string prefix);
                if (prefix.Length > 0 && local == owner)
                    return Selected;
            }
            string reference = owner.Substring(5);
            string hiddenBlock = "";
            List<BlockDefinition> areas = CardPlane.Areas(Editor.Root);
            for (int a = 0; a < areas.Count; a++)
            {
                List<Part> parts = areas[a].Parts;
                for (int p = 0; p < parts.Count; p++)
                {
                    if (parts[p].Ref != reference)
                        continue;
                    if (!HiddenBlocks.Contains(areas[a].Name))
                        return CardPlane.Qualify(areas[a].Name, owner);
                    if (hiddenBlock.Length == 0)
                        hiddenBlock = areas[a].Name;
                }
            }
            return hiddenBlock.Length > 0 ? CardPlane.Qualify(hiddenBlock, owner) : owner;
        }

        /// <summary>
        /// A pick of a chip made on a board photo: picks and traces it as a click on the drawing
        /// does, in the block that holds it. On the whole-card plane that is the owner with its
        /// block (<see cref="OwnerOnView"/>). On a block's own drawing, when the level shown does
        /// not hold the chip, the level of the first block on the plane's list that does is opened
        /// first (from the top level down), so the chip is picked where it is drawn.
        /// </summary>
        /// <param name="owner">
        /// The owner name without a block, such as <c>part:14D</c>.
        /// </param>
        public void PickChip(string owner)
        {
            if (WholeCard || !owner.StartsWith("part:", StringComparison.Ordinal) || Editor.FindPart(owner.Substring(5)) != null)
            {
                PickAndTrace(OwnerOnView(owner));
                return;
            }
            string reference = owner.Substring(5);
            List<BlockDefinition> areas = CardPlane.Areas(Editor.Root);
            for (int a = 0; a < areas.Count; a++)
            {
                List<Part> parts = areas[a].Parts;
                for (int p = 0; p < parts.Count; p++)
                {
                    if (parts[p].Ref != reference)
                        continue;
                    List<string>? path = CardPlane.PathTo(Editor.Root, areas[a].Name);
                    if (path == null)
                        continue;
                    while (Editor.LevelPath.Count > 0)
                        LeaveInstance();
                    for (int k = 0; k < path.Count; k++)
                        OpenInstance(path[k]);
                    PickAndTrace(owner);
                    return;
                }
            }
            PickAndTrace(owner);
        }

        /// <summary>
        /// The board position a part owner names, without the block a whole-card plane pick
        /// carries (<c>part:LO_SCSI/14D</c> gives <c>14D</c>); empty when the owner is not a part.
        /// </summary>
        /// <param name="owner">
        /// The owner name.
        /// </param>
        /// <returns>
        /// The board position, or empty.
        /// </returns>
        public string PartRefOf(string owner)
        {
            LevelOf(owner, out string local, out _);
            return local.StartsWith("part:", StringComparison.Ordinal) ? local.Substring(5) : "";
        }

        // every part, signal and pin of every block on the plane whose name holds the text, each
        // carrying its block, and the card signals the plane joins; parts first, then signals,
        // then pins, in plane order
        private List<string> SearchPlane(string t)
        {
            List<string> parts = new(), nets = new(), pins = new();
            ActiveLevel? level = SignalNames.Parse(t, out string bare);
            List<BlockDefinition> areas = CardPlane.Areas(Editor.Root);
            for (int a = 0; a < areas.Count; a++)
            {
                BlockDefinition b = areas[a];
                string prefix = b.Name + "/";
                for (int i = 0; i < b.Parts.Count; i++)
                {
                    if (Has(b.Parts[i].Ref, t) || Has(b.Parts[i].Type, t))
                        parts.Add("part:" + prefix + b.Parts[i].Ref);
                }
                for (int i = 0; i < b.Nets.Count; i++)
                {
                    if (Has(b.Nets[i].Name, bare) && (level == null || b.Nets[i].Active == level))
                        nets.Add("net:" + prefix + SheetLayout.NetKey(b.Nets[i]));
                    // only text with a dot looks for pins, else "1" would list every pin 1
                    for (int j = 0; t.IndexOf('.') >= 0 && j < b.Nets[i].Pins.Count; j++)
                    {
                        if (Has(b.Nets[i].Pins[j].At, t))
                            pins.Add("pin:" + prefix + b.Nets[i].Pins[j].At);
                    }
                }
            }
            List<CardSignal> signals = CardPlane.Signals(Editor.Root);
            for (int i = 0; i < signals.Count; i++)
            {
                Net n = signals[i].Net;
                if (Has(n.Name, bare) && (level == null || n.Active == level))
                    nets.Add("net:" + signals[i].Key);
            }
            List<string> found = new(parts.Count + nets.Count + pins.Count);
            found.AddRange(parts);
            found.AddRange(nets);
            found.AddRange(pins);
            return found;
        }

        // a read-only editor on the same card, walked down an instance path, kept under a name
        // until the plane is drawn again
        private SheetEditor LevelEditor(string name, List<string> path)
        {
            if (_planeLevels.TryGetValue(name, out SheetEditor? ed))
                return ed;
            ed = new SheetEditor(Editor.Root, Editor.Catalog) { ReadOnly = true };
            for (int k = 0; k < path.Count; k++)
                ed.EnterInstance(path[k]);
            _planeLevels[name] = ed;
            return ed;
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
            _planeSignals.Clear();
            if (!WholeCard)
                return;
            List<CardSignal> signals = CardPlane.Signals(Editor.Root);
            for (int i = 0; i < signals.Count; i++)
                _planeSignals[signals[i].Key] = signals[i];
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
