//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.ComponentModel;
using System.Text;
using ModelContextProtocol.Server;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Mcp
{
    /// <summary>
    /// The MCP tools for several named layouts in one sheet (docs/FORMAT.md, "Several layouts"):
    /// list them, choose one, add, copy, rename and delete one. The window's View > Layout menu.
    /// </summary>
    public sealed partial class SheetTools
    {
        /// <summary>
        /// Lists the sheet's layouts.
        /// </summary>
        /// <returns>
        /// One line per layout, the shown one marked.
        /// </returns>
        [McpServerTool(Name = "list_layouts"), Description("List the sheet's named layouts (each keeps its own chip, gate, box, port, wire, label and bus places; the connections are shared). The layout shown, which every move edits, is marked with *. A sheet with one layout lists it as 'main'. Allowed read-only.")]
        public string ListLayouts()
        {
            SheetEditor e = Open();
            List<string> names = e.LayoutNames;
            string shown = e.ShownLayout;
            StringBuilder sb = new();
            for (int i = 0; i < names.Count; i++)
                sb.Append(names[i] == shown ? "* " : "  ").Append(names[i]).Append('\n');
            return sb.ToString();
        }

        /// <summary>
        /// Shows another layout.
        /// </summary>
        /// <param name="name">
        /// The layout's name.
        /// </param>
        /// <returns>
        /// What was done.
        /// </returns>
        [McpServerTool(Name = "choose_layout"), Description("Show another named layout; moves made after this go to it (undoable; drawing only, allowed read-only).")]
        public string ChooseLayout([Description("The layout's name, as list_layouts gives it")] string name)
            => Run(e =>
            {
                e.ChooseLayout(name);
                return "Layout shown: " + e.ShownLayout + ".";
            });

        /// <summary>
        /// Adds a layout with no places.
        /// </summary>
        /// <param name="name">
        /// The new layout's name.
        /// </param>
        /// <returns>
        /// What was done.
        /// </returns>
        [McpServerTool(Name = "add_layout"), Description("Add a named layout with no places at all (everything drawn automatically) and show it (undoable; drawing only, allowed read-only). A sheet with one layout first names its own 'main'.")]
        public string AddLayout([Description("The new layout's name")] string name)
            => Run(e =>
            {
                e.AddLayout(name);
                return "Added layout " + e.ShownLayout + " and showed it.";
            });

        /// <summary>
        /// Copies the layout shown.
        /// </summary>
        /// <param name="name">
        /// The copy's name.
        /// </param>
        /// <returns>
        /// What was done.
        /// </returns>
        [McpServerTool(Name = "copy_layout"), Description("Copy the layout shown under a new name and show the copy (undoable; drawing only, allowed read-only).")]
        public string CopyLayout([Description("The copy's name")] string name)
            => Run(e =>
            {
                e.CopyLayout(name);
                return "Copied the layout to " + e.ShownLayout + " and showed it.";
            });

        /// <summary>
        /// Renames a layout.
        /// </summary>
        /// <param name="name">
        /// The layout's name now.
        /// </param>
        /// <param name="newName">
        /// The new name.
        /// </param>
        /// <returns>
        /// What was done.
        /// </returns>
        [McpServerTool(Name = "rename_layout"), Description("Give a named layout another name (undoable; drawing only, allowed read-only).")]
        public string RenameLayout([Description("The layout's name now")] string name, [Description("The new name")] string newName)
            => Run(e =>
            {
                e.RenameLayout(name, newName);
                return "Renamed layout " + name + " to " + newName.Trim() + ".";
            });

        /// <summary>
        /// Deletes a layout.
        /// </summary>
        /// <param name="name">
        /// The layout's name.
        /// </param>
        /// <returns>
        /// What was done.
        /// </returns>
        [McpServerTool(Name = "delete_layout"), Description("Delete a named layout and its places (undoable; drawing only, allowed read-only). Deleting the one shown shows its neighbour; the last layout cannot be deleted.")]
        public string DeleteLayout([Description("The layout's name")] string name)
            => Run(e =>
            {
                e.DeleteLayout(name);
                return "Deleted layout " + name + "; shown: " + e.ShownLayout + ".";
            });
    }
}
