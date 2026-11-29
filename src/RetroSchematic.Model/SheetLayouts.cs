//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// Several named layouts in one sheet (docs/FORMAT.md, "Several layouts"): the connections
    /// are stored once, each layout keeps its own places. The layout shown lives in the sheet's
    /// own fields (part positions, gate places, instance and connector boxes, port places, the
    /// layout sections), so every drawing and editing step works on it unchanged. Choosing
    /// another layout stores the shown places under the shown name and puts the chosen ones in.
    /// </summary>
    public static class SheetLayouts
    {
        /// <summary>
        /// The name given to the sheet's own layout when the first other layout is added.
        /// </summary>
        public const string FirstName = "main";

        /// <summary>
        /// The names of the sheet's layouts in order; one entry, <see cref="FirstName"/>, for a
        /// sheet with one layout and no names.
        /// </summary>
        /// <param name="root">
        /// The whole sheet.
        /// </param>
        /// <returns>
        /// The names.
        /// </returns>
        public static List<string> Names(Netlist root)
        {
            List<string> names = new();
            if (root.Layouts == null)
            {
                names.Add(FirstName);
                return names;
            }
            for (int i = 0; i < root.Layouts.Count; i++)
                names.Add(root.Layouts[i].Name);
            return names;
        }

        /// <summary>
        /// The name of the layout shown.
        /// </summary>
        /// <param name="root">
        /// The whole sheet.
        /// </param>
        /// <returns>
        /// The name; <see cref="FirstName"/> for a sheet with one layout and no names.
        /// </returns>
        public static string Shown(Netlist root) => root.LayoutName ?? FirstName;

        /// <summary>
        /// True when a stored layout holds no place at all (the shown layout's entry is so).
        /// </summary>
        /// <param name="layout">
        /// The layout.
        /// </param>
        /// <returns>
        /// True when it has nothing but a name and a note.
        /// </returns>
        public static bool IsEmpty(NamedLayout layout)
            => layout.Parts == null && layout.Turns == null && layout.Gates == null && layout.Instances == null && layout.Connectors == null
                && layout.Ports == null && layout.Layout == null && layout.Blocks == null;

        /// <summary>
        /// The sheet's shown places, copied into a stored layout.
        /// </summary>
        /// <param name="root">
        /// The whole sheet.
        /// </param>
        /// <param name="name">
        /// The name to give it.
        /// </param>
        /// <param name="note">
        /// Its note, or null.
        /// </param>
        /// <returns>
        /// A new layout that shares nothing with the sheet.
        /// </returns>
        public static NamedLayout Capture(Netlist root, string name, string? note)
        {
            NamedLayout l = new() { Name = name, Note = note };
            l.Parts = PartsOf(root.Parts);
            l.Turns = TurnsOf(root.Parts);
            l.Gates = GatesOf(root.Gates);
            l.Instances = InstancesOf(root.Instances);
            List<ConnectorPlace> connectors = new();
            for (int i = 0; root.Connectors != null && i < root.Connectors.Count; i++)
            {
                ConnectorUse c = root.Connectors[i];
                // a box of its own is stored under its key (P#modem)
                for (int b = 0; c.Boxes != null && b < c.Boxes.Count; b++)
                {
                    ConnectorBox box = c.Boxes[b];
                    if (box.Position != null || box.PinSide != null)
                        connectors.Add(new ConnectorPlace { Ref = ConnectorBox.KeyOf(c.Ref, box.Name), Position = box.Position == null ? null : new Point { X = box.Position.X, Y = box.Position.Y }, PinSide = box.PinSide });
                }
                if (c.Position == null && c.PinSide == null)
                    continue;
                connectors.Add(new ConnectorPlace { Ref = c.Ref, Position = c.Position == null ? null : new Point { X = c.Position.X, Y = c.Position.Y }, PinSide = c.PinSide });
            }
            l.Connectors = connectors.Count == 0 ? null : connectors;
            List<PortPlace> ports = new();
            List<BlockLayout> blocks = new();
            for (int b = 0; root.Blocks != null && b < root.Blocks.Count; b++)
            {
                BlockDefinition block = root.Blocks[b];
                for (int p = 0; p < block.Ports.Count; p++)
                {
                    BlockPort port = block.Ports[p];
                    if (port.Side != null || port.Order != null)
                        ports.Add(new PortPlace { Block = block.Name, Port = port.Name, Side = port.Side, Order = port.Order });
                }
                BlockLayout inside = new()
                {
                    Block = block.Name,
                    Parts = PartsOf(block.Parts),
                    Turns = TurnsOf(block.Parts),
                    Gates = GatesOf(block.Gates),
                    Instances = InstancesOf(block.Instances),
                    Layout = block.Layout == null ? null : NetlistReader.Clone(block.Layout),
                };
                if (inside.Parts != null || inside.Turns != null || inside.Gates != null || inside.Instances != null || inside.Layout != null)
                    blocks.Add(inside);
            }
            l.Ports = ports.Count == 0 ? null : ports;
            l.Blocks = blocks.Count == 0 ? null : blocks;
            l.Layout = root.Layout == null ? null : NetlistReader.Clone(root.Layout);
            return l;
        }

        /// <summary>
        /// The box of its own a key names (<c>P#modem</c>), or null.
        /// </summary>
        /// <param name="root">
        /// The whole sheet.
        /// </param>
        /// <param name="key">
        /// The box key.
        /// </param>
        /// <returns>
        /// The box, or null.
        /// </returns>
        public static ConnectorBox? FindBox(Netlist root, string key)
        {
            string connector = ConnectorBox.ConnectorOf(key);
            string? name = ConnectorBox.BoxOf(key);
            for (int i = 0; name != null && root.Connectors != null && i < root.Connectors.Count; i++)
            {
                ConnectorUse use = root.Connectors[i];
                if (use.Ref != connector || use.Boxes == null)
                    continue;
                for (int b = 0; b < use.Boxes.Count; b++)
                {
                    if (use.Boxes[b].Name == name)
                        return use.Boxes[b];
                }
            }
            return null;
        }

        /// <summary>
        /// Puts a stored layout's places into the sheet's own fields. Every place the layout does
        /// not hold is cleared (drawn automatically). A place naming a part, gate, instance,
        /// block or port that is not in the sheet is not used (<see cref="Stale"/> lists it).
        /// </summary>
        /// <param name="root">
        /// The whole sheet.
        /// </param>
        /// <param name="layout">
        /// The stored layout; it is copied, never shared.
        /// </param>
        public static void Apply(Netlist root, NamedLayout layout)
        {
            ApplyParts(root.Parts, layout.Parts);
            ApplyTurns(root.Parts, layout.Turns);
            ApplyGates(root.Gates, layout.Gates);
            ApplyInstances(root.Instances, layout.Instances);
            for (int i = 0; root.Connectors != null && i < root.Connectors.Count; i++)
            {
                root.Connectors[i].Position = null;
                root.Connectors[i].PinSide = null;
                for (int b = 0; root.Connectors[i].Boxes != null && b < root.Connectors[i].Boxes!.Count; b++)
                {
                    root.Connectors[i].Boxes![b].Position = null;
                    root.Connectors[i].Boxes![b].PinSide = null;
                }
            }
            for (int i = 0; layout.Connectors != null && i < layout.Connectors.Count; i++)
            {
                ConnectorPlace c = layout.Connectors[i];
                // a box of its own (P#modem): its place goes into the box; a box that is not in
                // the sheet is not used (Stale lists it)
                if (ConnectorBox.BoxOf(c.Ref) != null)
                {
                    ConnectorBox? box = FindBox(root, c.Ref);
                    if (box != null)
                    {
                        box.Position = c.Position == null ? null : new Point { X = c.Position.X, Y = c.Position.Y };
                        box.PinSide = c.PinSide;
                    }
                    continue;
                }
                root.Connectors ??= new List<ConnectorUse>();
                ConnectorUse? use = null;
                for (int k = 0; k < root.Connectors.Count && use == null; k++)
                {
                    if (root.Connectors[k].Ref == c.Ref)
                        use = root.Connectors[k];
                }
                if (use == null)
                {
                    // as a box moved by hand: a connector with no catalogue entry gets one to hold its place
                    use = new ConnectorUse { Ref = c.Ref };
                    root.Connectors.Add(use);
                }
                use.Position = c.Position == null ? null : new Point { X = c.Position.X, Y = c.Position.Y };
                use.PinSide = c.PinSide;
            }
            for (int b = 0; root.Blocks != null && b < root.Blocks.Count; b++)
            {
                BlockDefinition block = root.Blocks[b];
                for (int p = 0; p < block.Ports.Count; p++)
                {
                    BlockPort port = block.Ports[p];
                    port.Side = null;
                    port.Order = null;
                    for (int k = 0; layout.Ports != null && k < layout.Ports.Count; k++)
                    {
                        if (layout.Ports[k].Block == block.Name && layout.Ports[k].Port == port.Name)
                        {
                            port.Side = layout.Ports[k].Side;
                            port.Order = layout.Ports[k].Order;
                        }
                    }
                }
                BlockLayout? inside = null;
                for (int k = 0; layout.Blocks != null && k < layout.Blocks.Count && inside == null; k++)
                {
                    if (layout.Blocks[k].Block == block.Name)
                        inside = layout.Blocks[k];
                }
                ApplyParts(block.Parts, inside?.Parts);
                ApplyTurns(block.Parts, inside?.Turns);
                ApplyGates(block.Gates, inside?.Gates);
                ApplyInstances(block.Instances, inside?.Instances);
                block.Layout = inside?.Layout == null ? null : NetlistReader.Clone(inside.Layout);
            }
            root.Layout = layout.Layout == null ? null : NetlistReader.Clone(layout.Layout);
        }

        /// <summary>
        /// Shows another layout: the shown places are stored under the shown name, the chosen
        /// layout's places are put in, and its entry keeps only its name and note.
        /// </summary>
        /// <param name="root">
        /// The whole sheet.
        /// </param>
        /// <param name="name">
        /// The layout to show (upper and lower case not counted).
        /// </param>
        /// <exception cref="ArgumentException">
        /// There is no layout of that name.
        /// </exception>
        public static void Choose(Netlist root, string name)
        {
            int target = IndexOf(root, name);
            if (target < 0)
                throw new ArgumentException("There is no layout called \"" + name + "\".", nameof(name));
            if (root.Layouts == null || target == IndexOf(root, Shown(root)))
                return;
            int shown = IndexOf(root, Shown(root));
            NamedLayout stored = root.Layouts[target];
            root.Layouts[shown] = Capture(root, root.Layouts[shown].Name, root.Layouts[shown].Note);
            Apply(root, stored);
            root.Layouts[target] = new NamedLayout { Name = stored.Name, Note = stored.Note };
            root.LayoutName = stored.Name;
        }

        /// <summary>
        /// Adds a layout at the end and shows it. A sheet with one layout and no names first
        /// names its own layout <see cref="FirstName"/>.
        /// </summary>
        /// <param name="root">
        /// The whole sheet.
        /// </param>
        /// <param name="name">
        /// The new layout's name.
        /// </param>
        /// <param name="copy">
        /// True to start from the shown layout's places; false to start with no place at all
        /// (everything drawn automatically).
        /// </param>
        /// <exception cref="ArgumentException">
        /// The name is empty, has spaces at its ends, or is taken.
        /// </exception>
        public static void Add(Netlist root, string name, bool copy)
        {
            CheckNewName(root, name);
            if (root.Layouts == null)
            {
                root.Layouts = new List<NamedLayout> { new() { Name = FirstName } };
                root.LayoutName = FirstName;
            }
            NamedLayout added = copy ? Capture(root, name, null) : new NamedLayout { Name = name };
            root.Layouts.Add(added);
            Choose(root, name);
        }

        /// <summary>
        /// Gives a layout another name.
        /// </summary>
        /// <param name="root">
        /// The whole sheet.
        /// </param>
        /// <param name="name">
        /// The layout's name now.
        /// </param>
        /// <param name="newName">
        /// The name to give it.
        /// </param>
        /// <exception cref="ArgumentException">
        /// No such layout, or the new name is empty, has spaces at its ends, or is taken.
        /// </exception>
        public static void Rename(Netlist root, string name, string newName)
        {
            int at = IndexOf(root, name);
            if (at < 0)
                throw new ArgumentException("There is no layout called \"" + name + "\".", nameof(name));
            if (string.Equals(name, newName, StringComparison.OrdinalIgnoreCase) && name != newName)
            {
                // only the case changes: the name is still free
            }
            else
            {
                CheckNewName(root, newName);
            }
            if (root.Layouts == null)
            {
                root.Layouts = new List<NamedLayout> { new() { Name = newName } };
                root.LayoutName = newName;
                return;
            }
            bool shown = at == IndexOf(root, Shown(root));
            root.Layouts[at].Name = newName;
            if (shown)
                root.LayoutName = newName;
        }

        /// <summary>
        /// Deletes a layout. Deleting the shown layout shows the one before it (or the next when
        /// it is the first). The last layout cannot be deleted.
        /// </summary>
        /// <param name="root">
        /// The whole sheet.
        /// </param>
        /// <param name="name">
        /// The layout to delete.
        /// </param>
        /// <exception cref="ArgumentException">
        /// No such layout, or it is the only one.
        /// </exception>
        public static void Delete(Netlist root, string name)
        {
            int at = IndexOf(root, name);
            if (at < 0)
                throw new ArgumentException("There is no layout called \"" + name + "\".", nameof(name));
            if (root.Layouts == null || root.Layouts.Count == 1)
                throw new ArgumentException("The sheet has one layout only; it cannot be deleted.", nameof(name));
            if (at == IndexOf(root, Shown(root)))
                Choose(root, root.Layouts[at == 0 ? 1 : at - 1].Name);
            root.Layouts.RemoveAt(IndexOf(root, name));
        }

        /// <summary>
        /// Puts back into a layout made again after an edit (docs/BUGS.md B35) the places of the
        /// layout before that named nothing in the sheet even then: a place that was kept and not
        /// used stays kept. A place the new layout holds for the same name wins.
        /// </summary>
        /// <param name="was">
        /// The whole sheet before the edit.
        /// </param>
        /// <param name="old">
        /// The layout before the edit.
        /// </param>
        /// <param name="fresh">
        /// The layout after the edit; the unused places are added to it.
        /// </param>
        public static void KeepUnused(Netlist was, NamedLayout old, NamedLayout fresh)
        {
            fresh.Parts = KeepParts(was.Parts, old.Parts, fresh.Parts);
            fresh.Turns = KeepTurns(was.Parts, old.Turns, fresh.Turns);
            fresh.Gates = KeepGates(was.Gates, old.Gates, fresh.Gates);
            fresh.Instances = KeepInstances(was.Instances, old.Instances, fresh.Instances);
            for (int k = 0; old.Ports != null && k < old.Ports.Count; k++)
            {
                PortPlace place = old.Ports[k];
                BlockDefinition? b = FindBlock(was, place.Block);
                bool found = false;
                for (int q = 0; b != null && q < b.Ports.Count && !found; q++)
                    found = b.Ports[q].Name == place.Port;
                for (int q = 0; fresh.Ports != null && q < fresh.Ports.Count && !found; q++)
                    found = fresh.Ports[q].Block == place.Block && fresh.Ports[q].Port == place.Port;
                if (found)
                    continue;
                fresh.Ports ??= new List<PortPlace>();
                fresh.Ports.Add(place);
            }
            for (int k = 0; old.Blocks != null && k < old.Blocks.Count; k++)
            {
                BlockLayout inside = old.Blocks[k];
                BlockLayout? now = null;
                for (int q = 0; fresh.Blocks != null && q < fresh.Blocks.Count && now == null; q++)
                {
                    if (fresh.Blocks[q].Block == inside.Block)
                        now = fresh.Blocks[q];
                }
                BlockDefinition? b = FindBlock(was, inside.Block);
                if (b == null)
                {
                    // the whole entry named a block not in the sheet
                    if (now == null)
                    {
                        fresh.Blocks ??= new List<BlockLayout>();
                        fresh.Blocks.Add(inside);
                    }
                    continue;
                }
                BlockLayout target = now ?? new BlockLayout { Block = inside.Block };
                target.Parts = KeepParts(b.Parts, inside.Parts, target.Parts);
                target.Turns = KeepTurns(b.Parts, inside.Turns, target.Turns);
                target.Gates = KeepGates(b.Gates, inside.Gates, target.Gates);
                target.Instances = KeepInstances(b.Instances, inside.Instances, target.Instances);
                if (now == null && (target.Parts != null || target.Turns != null || target.Gates != null || target.Instances != null))
                {
                    fresh.Blocks ??= new List<BlockLayout>();
                    fresh.Blocks.Add(target);
                }
            }
        }

        /// <summary>
        /// The stored places that name something no longer in the sheet (a part, gate, instance,
        /// connector entry, block or port; a signal or pin named by a wire path, a label place
        /// or a bus member; a block frame), one line each. They are kept in the file and not used.
        /// The shown layout's own wire paths, labels and buses are checked the same way, on the
        /// top level and in every block.
        /// </summary>
        /// <param name="root">
        /// The whole sheet.
        /// </param>
        /// <returns>
        /// The lines, empty when every place fits.
        /// </returns>
        public static List<string> Stale(Netlist root)
        {
            List<string> lines = new();
            // the shown layout's own wire paths, labels and buses, on the top level and in every
            // block (the B35 follow-up, owner 2026-11-29)
            StaleDrawing(lines, "the shown layout", root.Nets, root.Layout);
            for (int k = 0; root.Blocks != null && k < root.Blocks.Count; k++)
                StaleDrawing(lines, "the shown layout, block " + root.Blocks[k].Name, root.Blocks[k].Nets, root.Blocks[k].Layout);
            for (int i = 0; root.Layouts != null && i < root.Layouts.Count; i++)
            {
                NamedLayout l = root.Layouts[i];
                string where = "layout \"" + l.Name + "\"";
                StaleLevel(lines, where, root.Parts, root.Gates, root.Instances, l.Parts, l.Gates, l.Instances);
                StaleTurns(lines, where, root.Parts, l.Turns);
                StaleDrawing(lines, where, root.Nets, l.Layout);
                for (int k = 0; l.Layout?.Blocks != null && k < l.Layout.Blocks.Count; k++)
                {
                    if (FindBlock(root, l.Layout.Blocks[k].Block) == null)
                        lines.Add(where + " places the frame of block " + l.Layout.Blocks[k].Block + ", which is not in the sheet");
                }
                for (int k = 0; l.Connectors != null && k < l.Connectors.Count; k++)
                {
                    string key = l.Connectors[k].Ref;
                    if (ConnectorBox.BoxOf(key) != null && FindBox(root, key) == null)
                        lines.Add(where + " places connector box " + key + ", which is not in the sheet");
                }
                for (int p = 0; l.Ports != null && p < l.Ports.Count; p++)
                {
                    BlockDefinition? b = FindBlock(root, l.Ports[p].Block);
                    bool found = false;
                    for (int k = 0; b != null && k < b.Ports.Count && !found; k++)
                        found = b.Ports[k].Name == l.Ports[p].Port;
                    if (!found)
                        lines.Add(where + " places port " + l.Ports[p].Port + " of block " + l.Ports[p].Block + ", which is not in the sheet");
                }
                for (int k = 0; l.Blocks != null && k < l.Blocks.Count; k++)
                {
                    BlockLayout inside = l.Blocks[k];
                    BlockDefinition? b = FindBlock(root, inside.Block);
                    if (b == null)
                    {
                        lines.Add(where + " has places inside block " + inside.Block + ", which is not in the sheet");
                        continue;
                    }
                    StaleLevel(lines, where + ", block " + b.Name, b.Parts, b.Gates, b.Instances, inside.Parts, inside.Gates, inside.Instances);
                    StaleTurns(lines, where + ", block " + b.Name, b.Parts, inside.Turns);
                    StaleDrawing(lines, where + ", block " + b.Name, b.Nets, inside.Layout);
                }
            }
            return lines;
        }

        /// <summary>
        /// The rules for the layout names (docs/FORMAT.md): <see cref="Netlist.LayoutName"/> and
        /// <see cref="Netlist.Layouts"/> both set or both absent; every name not empty, with no
        /// spaces at its ends and unique (upper and lower case not counted); exactly one entry
        /// has the shown name and it holds no place; no list in a stored layout names the same
        /// thing twice. The places themselves are checked by the reader on a trial copy.
        /// </summary>
        /// <param name="root">
        /// The whole sheet.
        /// </param>
        /// <exception cref="NetlistException">
        /// A rule is broken.
        /// </exception>
        public static void CheckNames(Netlist root)
        {
            if (root.Layouts == null && root.LayoutName == null)
                return;
            if (root.Layouts == null || root.LayoutName == null)
                throw new NetlistException("layoutName and layouts go together: a sheet has both or neither.");
            if (root.Layouts.Count == 0)
                throw new NetlistException("layouts lists no layout.");
            HashSet<string> names = new(StringComparer.OrdinalIgnoreCase);
            int shown = 0;
            for (int i = 0; i < root.Layouts.Count; i++)
            {
                NamedLayout l = root.Layouts[i];
                if (string.IsNullOrWhiteSpace(l.Name) || l.Name.Trim() != l.Name)
                    throw new NetlistException("layouts: every layout needs a name with no spaces at its ends.");
                if (!names.Add(l.Name))
                    throw new NetlistException("layouts: the name \"" + l.Name + "\" is used twice.");
                if (l.Name == root.LayoutName)
                {
                    shown++;
                    if (!IsEmpty(l))
                        throw new NetlistException("layouts: \"" + l.Name + "\" is the layout shown, so its places are the sheet's own fields; its entry holds only its name and note.");
                }
                string where = "layout \"" + l.Name + "\"";
                Unique(where, "part", l.Parts, null, null);
                UniqueTurns(where, l.Turns);
                Unique(where, "gate", null, l.Gates, null);
                Unique(where, "instance", null, null, l.Instances);
                HashSet<string> seen = new(StringComparer.Ordinal);
                for (int k = 0; l.Connectors != null && k < l.Connectors.Count; k++)
                {
                    if (!ConnectorPins.IsConnector(ConnectorBox.ConnectorOf(l.Connectors[k].Ref)))
                        throw new NetlistException(where + ": " + l.Connectors[k].Ref + " is not a connector.");
                    if (!seen.Add(l.Connectors[k].Ref))
                        throw new NetlistException(where + " places connector " + l.Connectors[k].Ref + " twice.");
                }
                seen.Clear();
                for (int k = 0; l.Ports != null && k < l.Ports.Count; k++)
                {
                    if (!seen.Add(l.Ports[k].Block + "\n" + l.Ports[k].Port))
                        throw new NetlistException(where + " places port " + l.Ports[k].Port + " of block " + l.Ports[k].Block + " twice.");
                    if (l.Ports[k].Order < 0)
                        throw new NetlistException(where + ": port " + l.Ports[k].Port + " has an order below 0.");
                }
                seen.Clear();
                for (int k = 0; l.Blocks != null && k < l.Blocks.Count; k++)
                {
                    BlockLayout b = l.Blocks[k];
                    if (!seen.Add(b.Block))
                        throw new NetlistException(where + " has two entries for block " + b.Block + ".");
                    if (b.Layout?.Blocks != null)
                        throw new NetlistException(where + ", block " + b.Block + ": layout.blocks is only allowed on the top level.");
                    Unique(where + ", block " + b.Block, "part", b.Parts, null, null);
                    Unique(where + ", block " + b.Block, "gate", null, b.Gates, null);
                    Unique(where + ", block " + b.Block, "instance", null, null, b.Instances);
                }
            }
            if (shown != 1)
                throw new NetlistException("layoutName \"" + root.LayoutName + "\" is not one of the layouts.");
        }

        private static void CheckNewName(Netlist root, string name)
        {
            if (string.IsNullOrWhiteSpace(name) || name.Trim() != name)
                throw new ArgumentException("A layout needs a name with no spaces at its ends.", nameof(name));
            if (IndexOf(root, name) >= 0)
                throw new ArgumentException("There is a layout called \"" + name + "\" already.", nameof(name));
        }

        private static int IndexOf(Netlist root, string name)
        {
            if (root.Layouts == null)
                return string.Equals(name, FirstName, StringComparison.OrdinalIgnoreCase) ? 0 : -1;
            for (int i = 0; i < root.Layouts.Count; i++)
            {
                if (string.Equals(root.Layouts[i].Name, name, StringComparison.OrdinalIgnoreCase))
                    return i;
            }
            return -1;
        }

        private static BlockDefinition? FindBlock(Netlist root, string name)
        {
            for (int i = 0; root.Blocks != null && i < root.Blocks.Count; i++)
            {
                if (root.Blocks[i].Name == name)
                    return root.Blocks[i];
            }
            return null;
        }

        private static List<PartPlace>? PartsOf(List<Part> parts)
        {
            List<PartPlace> list = new();
            for (int i = 0; i < parts.Count; i++)
            {
                if (parts[i].Position != null)
                    list.Add(new PartPlace { Ref = parts[i].Ref, X = parts[i].Position!.X, Y = parts[i].Position!.Y });
            }
            return list.Count == 0 ? null : list;
        }

        private static List<PartTurn>? TurnsOf(List<Part> parts)
        {
            List<PartTurn> list = new();
            for (int i = 0; i < parts.Count; i++)
            {
                if (parts[i].Turned != null)
                    list.Add(new PartTurn { Ref = parts[i].Ref, Turned = parts[i].Turned!.Value });
            }
            return list.Count == 0 ? null : list;
        }

        private static void ApplyTurns(List<Part> parts, List<PartTurn>? turns)
        {
            for (int i = 0; i < parts.Count; i++)
            {
                parts[i].Turned = null;
                for (int k = 0; turns != null && k < turns.Count; k++)
                {
                    if (turns[k].Ref == parts[i].Ref)
                        parts[i].Turned = turns[k].Turned;
                }
            }
        }

        private static List<GatePlace>? GatesOf(List<Gate> gates)
        {
            List<GatePlace> list = new();
            for (int i = 0; i < gates.Count; i++)
            {
                Point? position = gates[i].Position, place = gates[i].Place;
                if (position != null || place != null)
                {
                    list.Add(new GatePlace
                    {
                        Id = gates[i].Id,
                        Position = position == null ? null : new Point { X = position.X, Y = position.Y },
                        Place = place == null ? null : new Point { X = place.X, Y = place.Y },
                    });
                }
            }
            return list.Count == 0 ? null : list;
        }

        private static List<InstancePlace>? InstancesOf(List<BlockInstance>? instances)
        {
            List<InstancePlace> list = new();
            for (int i = 0; instances != null && i < instances.Count; i++)
            {
                if (instances[i].Position != null)
                    list.Add(new InstancePlace { Name = instances[i].Name, X = instances[i].Position!.X, Y = instances[i].Position!.Y });
            }
            return list.Count == 0 ? null : list;
        }

        private static void ApplyParts(List<Part> parts, List<PartPlace>? places)
        {
            for (int i = 0; i < parts.Count; i++)
            {
                parts[i].Position = null;
                for (int k = 0; places != null && k < places.Count; k++)
                {
                    if (places[k].Ref == parts[i].Ref)
                        parts[i].Position = new Point { X = places[k].X, Y = places[k].Y };
                }
            }
        }

        private static void ApplyGates(List<Gate> gates, List<GatePlace>? places)
        {
            for (int i = 0; i < gates.Count; i++)
            {
                gates[i].Position = null;
                gates[i].Place = null;
                for (int k = 0; places != null && k < places.Count; k++)
                {
                    if (places[k].Id != gates[i].Id)
                        continue;
                    Point? position = places[k].Position, place = places[k].Place;
                    gates[i].Position = position == null ? null : new Point { X = position.X, Y = position.Y };
                    gates[i].Place = place == null ? null : new Point { X = place.X, Y = place.Y };
                }
            }
        }

        private static void ApplyInstances(List<BlockInstance>? instances, List<InstancePlace>? places)
        {
            for (int i = 0; instances != null && i < instances.Count; i++)
            {
                instances[i].Position = null;
                for (int k = 0; places != null && k < places.Count; k++)
                {
                    if (places[k].Name == instances[i].Name)
                        instances[i].Position = new Point { X = places[k].X, Y = places[k].Y };
                }
            }
        }

        // a stored layout section's wire paths, label places and bus members that name a signal
        // or a pin not on the level (a level given: that signal; none: any signal of the name)
        private static void StaleDrawing(List<string> lines, string where, List<Net> nets, SheetLayoutSection? layout)
        {
            if (layout == null)
                return;
            HashSet<string> pins = new(StringComparer.Ordinal);
            for (int i = 0; i < nets.Count; i++)
            {
                for (int j = 0; j < nets[i].Pins.Count; j++)
                    pins.Add(nets[i].Pins[j].At);
            }
            for (int k = 0; k < layout.Wires.Count; k++)
            {
                WirePath w = layout.Wires[k];
                if (!HasNet(nets, w.Net, w.Active))
                    lines.Add(where + " has a wire path for signal " + Signal(w.Net, w.Active) + ", which is not in the sheet");
                for (int j = 0; w.Join != null && j < w.Join.Count; j++)
                {
                    if (!pins.Contains(w.Join[j]))
                        lines.Add(where + " has a wire path for signal " + Signal(w.Net, w.Active) + " that joins pin " + w.Join[j] + ", which is on no signal");
                }
            }
            for (int k = 0; layout.Labels != null && k < layout.Labels.Count; k++)
            {
                LabelPlace label = layout.Labels[k];
                if (!HasNet(nets, label.Net, label.Active))
                    lines.Add(where + " places a label of signal " + Signal(label.Net, label.Active) + ", which is not in the sheet");
                else if (!pins.Contains(label.Pin))
                    lines.Add(where + " places a label at pin " + label.Pin + ", which is on no signal");
            }
            for (int k = 0; layout.Buses != null && k < layout.Buses.Count; k++)
            {
                BusLine bus = layout.Buses[k];
                for (int m = 0; m < bus.Members.Count; m++)
                {
                    if (!HasNet(nets, bus.Members[m].Net, bus.Members[m].Active))
                        lines.Add(where + " has bus " + bus.Name + " carry signal " + Signal(bus.Members[m].Net, bus.Members[m].Active) + ", which is not in the sheet");
                }
            }
        }

        private static bool HasNet(List<Net> nets, string name, ActiveLevel? active)
        {
            for (int i = 0; i < nets.Count; i++)
            {
                if (nets[i].Name == name && (active == null || nets[i].Active == active))
                    return true;
            }
            return false;
        }

        private static string Signal(string name, ActiveLevel? active)
            => active == null ? name : name + " (level " + active.Value.ToString() + ")";

        private static List<PartPlace>? KeepParts(List<Part> parts, List<PartPlace>? old, List<PartPlace>? fresh)
        {
            for (int k = 0; old != null && k < old.Count; k++)
            {
                bool found = false;
                for (int i = 0; i < parts.Count && !found; i++)
                    found = parts[i].Ref == old[k].Ref;
                for (int i = 0; fresh != null && i < fresh.Count && !found; i++)
                    found = fresh[i].Ref == old[k].Ref;
                if (found)
                    continue;
                fresh ??= new List<PartPlace>();
                fresh.Add(old[k]);
            }
            return fresh;
        }

        private static List<GatePlace>? KeepGates(List<Gate> gates, List<GatePlace>? old, List<GatePlace>? fresh)
        {
            for (int k = 0; old != null && k < old.Count; k++)
            {
                bool found = false;
                for (int i = 0; i < gates.Count && !found; i++)
                    found = gates[i].Id == old[k].Id;
                for (int i = 0; fresh != null && i < fresh.Count && !found; i++)
                    found = fresh[i].Id == old[k].Id;
                if (found)
                    continue;
                fresh ??= new List<GatePlace>();
                fresh.Add(old[k]);
            }
            return fresh;
        }

        private static List<InstancePlace>? KeepInstances(List<BlockInstance>? instances, List<InstancePlace>? old, List<InstancePlace>? fresh)
        {
            for (int k = 0; old != null && k < old.Count; k++)
            {
                bool found = false;
                for (int i = 0; instances != null && i < instances.Count && !found; i++)
                    found = instances[i].Name == old[k].Name;
                for (int i = 0; fresh != null && i < fresh.Count && !found; i++)
                    found = fresh[i].Name == old[k].Name;
                if (found)
                    continue;
                fresh ??= new List<InstancePlace>();
                fresh.Add(old[k]);
            }
            return fresh;
        }

        private static void StaleLevel(List<string> lines, string where, List<Part> parts, List<Gate> gates, List<BlockInstance>? instances,
            List<PartPlace>? partPlaces, List<GatePlace>? gatePlaces, List<InstancePlace>? instancePlaces)
        {
            HashSet<string> names = new(StringComparer.Ordinal);
            for (int i = 0; i < parts.Count; i++)
                names.Add(parts[i].Ref);
            for (int k = 0; partPlaces != null && k < partPlaces.Count; k++)
            {
                if (!names.Contains(partPlaces[k].Ref))
                    lines.Add(where + " places part " + partPlaces[k].Ref + ", which is not in the sheet");
            }
            names.Clear();
            for (int i = 0; i < gates.Count; i++)
                names.Add(gates[i].Id);
            for (int k = 0; gatePlaces != null && k < gatePlaces.Count; k++)
            {
                if (!names.Contains(gatePlaces[k].Id))
                    lines.Add(where + " places gate " + gatePlaces[k].Id + ", which is not in the sheet");
            }
            names.Clear();
            for (int i = 0; instances != null && i < instances.Count; i++)
                names.Add(instances[i].Name);
            for (int k = 0; instancePlaces != null && k < instancePlaces.Count; k++)
            {
                if (!names.Contains(instancePlaces[k].Name))
                    lines.Add(where + " places instance " + instancePlaces[k].Name + ", which is not in the sheet");
            }
        }

        // a turn for a part not in the sheet: kept and not used
        private static void StaleTurns(List<string> lines, string where, List<Part> parts, List<PartTurn>? turns)
        {
            for (int k = 0; turns != null && k < turns.Count; k++)
            {
                bool found = false;
                for (int i = 0; i < parts.Count && !found; i++)
                    found = parts[i].Ref == turns[k].Ref;
                if (!found)
                    lines.Add(where + " turns part " + turns[k].Ref + ", which is not in the sheet");
            }
        }

        // a part turned twice in one layout is refused
        private static void UniqueTurns(string where, List<PartTurn>? turns)
        {
            HashSet<string> seen = new(StringComparer.Ordinal);
            for (int k = 0; turns != null && k < turns.Count; k++)
            {
                if (!seen.Add(turns[k].Ref))
                    throw new NetlistException(where + " turns part " + turns[k].Ref + " twice.");
            }
        }

        // the turns of the old layout for parts not in the sheet even then; a turn the new
        // layout holds for the same part wins
        private static List<PartTurn>? KeepTurns(List<Part> parts, List<PartTurn>? old, List<PartTurn>? fresh)
        {
            for (int k = 0; old != null && k < old.Count; k++)
            {
                bool found = false;
                for (int i = 0; i < parts.Count && !found; i++)
                    found = parts[i].Ref == old[k].Ref;
                for (int i = 0; fresh != null && i < fresh.Count && !found; i++)
                    found = fresh[i].Ref == old[k].Ref;
                if (found)
                    continue;
                fresh ??= new List<PartTurn>();
                fresh.Add(old[k]);
            }
            return fresh;
        }

        private static void Unique(string where, string what, List<PartPlace>? parts, List<GatePlace>? gates, List<InstancePlace>? instances)
        {
            HashSet<string> seen = new(StringComparer.Ordinal);
            int count = parts?.Count ?? gates?.Count ?? instances?.Count ?? 0;
            for (int i = 0; i < count; i++)
            {
                string key;
                double x, y;
                if (parts != null)
                {
                    key = parts[i].Ref;
                    x = parts[i].X;
                    y = parts[i].Y;
                }
                else if (gates != null)
                {
                    key = gates[i].Id;
                    // a gate place holds two points; both must be real
                    Point? a = gates[i].Position, b = gates[i].Place;
                    x = (a?.X ?? 0) + (b?.X ?? 0);
                    y = (a?.Y ?? 0) + (b?.Y ?? 0);
                }
                else
                {
                    key = instances![i].Name;
                    x = instances[i].X;
                    y = instances[i].Y;
                }
                if (string.IsNullOrWhiteSpace(key))
                    throw new NetlistException(where + ": a " + what + " place has no name.");
                if (!seen.Add(key))
                    throw new NetlistException(where + " places " + what + " " + key + " twice.");
                if (!double.IsFinite(x) || !double.IsFinite(y))
                    throw new NetlistException(where + ": " + what + " " + key + " is not at a real place.");
            }
        }
    }
}
