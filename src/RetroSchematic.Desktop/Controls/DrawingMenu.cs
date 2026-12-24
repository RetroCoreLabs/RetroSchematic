//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using Avalonia.Controls;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// The right-click menu for a point on the drawing: Make block when parts are picked, Open
    /// and Dissolve on a block, the edge and place of a port on a port pin, and Up one level
    /// inside a block. Built from what the sheet says is possible; one copy for the desktop
    /// window and the web page.
    /// </summary>
    public static class DrawingMenu
    {
        /// <summary>
        /// The four edges of a block's box, in the order of <see cref="PortSide"/>.
        /// </summary>
        public static readonly string[] Edges = { "left", "right", "top", "bottom" };

        /// <summary>
        /// Builds the menu. It is not opened here.
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <param name="owner">
        /// What was under the pointer.
        /// </param>
        /// <param name="host">
        /// The window or page that carries out the entries.
        /// </param>
        /// <returns>
        /// The menu, or null when it would be empty.
        /// </returns>
        public static ContextMenu? Build(SheetSession session, string owner, IDrawingMenuHost host)
        {
            bool editing = !session.Editor.ReadOnly;
            string whole = SheetSession.WholeOf(owner);
            ContextMenu menu = new();
            if (editing && session.PickedMembers().Count > 0)
            {
                MenuItem make = new() { Header = "Make block..." };
                make.Click += (s, a) => host.MenuMakeBlock();
                menu.Items.Add(make);
            }
            if (whole.StartsWith("inst:", StringComparison.Ordinal))
            {
                string name = whole.Substring(5);
                MenuItem open = new() { Header = "Open " + name };
                open.Click += (s, a) => host.MenuOpenBlock(name);
                menu.Items.Add(open);
                MenuItem dissolve = new() { Header = "Dissolve " + name + " into this level", IsEnabled = editing };
                dissolve.Click += (s, a) => host.MenuDissolveBlock(name);
                menu.Items.Add(dissolve);
            }
            // a port pin: which edge of the box it sits on, and its place along that edge
            if (editing && owner.StartsWith("port:", StringComparison.Ordinal))
            {
                int colon = owner.IndexOf(':', 5);
                BlockInstance? inst = colon < 0 ? null : Hierarchy.FindInstance(session.Netlist.Instances, owner.Substring(5, colon - 5));
                string port = colon < 0 ? "" : owner.Substring(colon + 1);
                for (int i = 0; inst != null && i < Edges.Length; i++)
                {
                    string edgeName = Edges[i];
                    MenuItem edge = new() { Header = "Put port " + port + " on the " + edgeName + " edge" };
                    edge.Click += (s, a) => host.MenuPortEdge(inst.Name, port, edgeName);
                    menu.Items.Add(edge);
                }
                if (inst != null)
                {
                    MenuItem earlier = new() { Header = "Move port " + port + " one place earlier" };
                    earlier.Click += (s, a) => host.MenuPortAlong(inst.Name, port, -1);
                    menu.Items.Add(earlier);
                    MenuItem later = new() { Header = "Move port " + port + " one place later" };
                    later.Click += (s, a) => host.MenuPortAlong(inst.Name, port, 1);
                    menu.Items.Add(later);
                }
            }
            if (session.Editor.LevelPath.Count > 0)
            {
                MenuItem up = new() { Header = "Up one level" };
                up.Click += (s, a) => host.MenuUpOneLevel();
                menu.Items.Add(up);
            }
            return menu.Items.Count == 0 ? null : menu;
        }
    }
}
