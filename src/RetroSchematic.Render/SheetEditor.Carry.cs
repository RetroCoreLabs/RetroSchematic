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
    /// Carries an edit of the connections into every other named layout of the sheet
    /// (docs/FORMAT.md, "Several layouts"; docs/BUGS.md B35). The edit is made on the layout
    /// shown; then, for each other layout, the same edit is made again on a copy of the sheet as
    /// it was before, with that layout shown, and the places it leaves are stored back under that
    /// layout's name. So a rename, a new block, a dissolve or a delete does to every layout's
    /// places exactly what it does to the shown one's, by the same code.
    /// </summary>
    public sealed partial class SheetEditor
    {
        // true for the copy an edit is made again on: it never carries further
        private bool _replica;

        // how deep the carried edits are nested (a move into an instance is a dissolve and a
        // make block): only the outermost one is carried
        private int _carryDepth;

        // one edit, made on the given editor
        private delegate void CarriedEdit(SheetEditor editor);

        // makes the edit here, then the same edit in every other layout; a refusal in any layout
        // leaves the sheet as it was
        private void Carried(CarriedEdit edit)
        {
            if (_replica || _carryDepth > 0 || Root.Layouts == null || Root.Layouts.Count < 2)
            {
                _carryDepth++;
                try
                {
                    edit(this);
                }
                finally
                {
                    _carryDepth--;
                }
                return;
            }
            SyncBack();
            string before = NetlistReader.Write(Root);
            int undoBefore = _undo.Count;
            List<string> path = new(_path);
            _carryDepth++;
            try
            {
                edit(this);
            }
            finally
            {
                _carryDepth--;
            }
            // an edit that changed nothing (a rename to the same name) has nothing to carry
            if (_undo.Count == undoBefore)
                return;
            try
            {
                CarryInto(before, path, edit);
            }
            catch (SheetEditException)
            {
                Root = NetlistReader.Parse(before);
                _undo.RemoveRange(undoBefore, _undo.Count - undoBefore);
                ShowLevel();
                Changed?.Invoke(this);
                throw;
            }
        }

        private void CarryInto(string before, List<string> path, CarriedEdit edit)
        {
            string shown = SheetLayouts.Shown(Root);
            string connections = Connections(Root);
            Netlist was = NetlistReader.Parse(before);
            for (int i = 0; i < Root.Layouts!.Count; i++)
            {
                string name = Root.Layouts[i].Name;
                if (name == shown)
                    continue;
                Netlist copy = NetlistReader.Parse(before);
                NamedLayout old = FindLayout(copy, name);
                SheetLayouts.Choose(copy, name);
                SheetEditor again = new(copy, Catalog) { ReadOnly = false, Page = Page, _replica = true };
                for (int p = 0; p < path.Count; p++)
                    again.EnterInstance(path[p]);
                try
                {
                    edit(again);
                }
                catch (SheetEditException e)
                {
                    throw new SheetEditException("Layout \"" + name + "\" refuses the same change, so nothing was changed: " + e.Message, e);
                }
                again.SyncBack();
                if (Connections(again.Root) != connections)
                    throw new SheetEditException("The change gives other connections in layout \"" + name + "\" than in the layout shown, so nothing was changed.");
                NamedLayout carried = SheetLayouts.Capture(again.Root, name, old.Note);
                SheetLayouts.KeepUnused(was, old, carried);
                Root.Layouts[i] = carried;
            }
        }

        private static NamedLayout FindLayout(Netlist root, string name)
        {
            for (int i = 0; i < root.Layouts!.Count; i++)
            {
                if (root.Layouts[i].Name == name)
                    return root.Layouts[i];
            }
            throw new InvalidOperationException("There is no layout " + name + ".");
        }

        // the sheet with every place taken out, as text: two sheets with the same text have the
        // same connections. A connector entry that only held a place goes too (choosing a layout
        // makes one for a connector placed there, see SheetLayouts.Apply).
        private static string Connections(Netlist root)
        {
            Netlist c = NetlistReader.Clone(root);
            SheetLayouts.Apply(c, new NamedLayout { Name = "connections" });
            for (int i = c.Connectors == null ? -1 : c.Connectors.Count - 1; i >= 0; i--)
            {
                ConnectorUse u = c.Connectors![i];
                if (u.Catalog == null && u.Note == null && u.Use == null)
                    c.Connectors.RemoveAt(i);
            }
            if (c.Connectors != null && c.Connectors.Count == 0)
                c.Connectors = null;
            c.Layouts = null;
            c.LayoutName = null;
            return NetlistReader.ToJson(c);
        }
    }
}
