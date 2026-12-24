//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// The bus panel's work: shows the picked bus's signals, adds one, removes the picked one,
    /// starts the bus's path again and deletes the bus. Every change is one call into
    /// <see cref="SheetEditor"/>; a refusal is said through <see cref="Said"/>.
    /// </summary>
    public sealed class BusMembersEditor
    {
        /// <summary>
        /// Raised with the words for the status line: why a change was refused, or what the
        /// drawing's tool says when a path is started.
        /// </summary>
        public event FactsSaidHandler? Said;

        /// <summary>
        /// Creates the editor for a set of controls.
        /// </summary>
        /// <param name="fields">
        /// The controls: a window's own, or ones made by <see cref="BusMembersFields"/> itself.
        /// </param>
        public BusMembersEditor(BusMembersFields fields)
        {
            Fields = fields;
        }

        /// <summary>
        /// The controls the editor fills and reads.
        /// </summary>
        public BusMembersFields Fields { get; }

        /// <summary>
        /// Shows the panel with the picked bus's signals, or hides it when no bus is picked.
        /// </summary>
        /// <param name="session">
        /// The sheet shown; null hides the panel.
        /// </param>
        public void Show(SheetSession? session)
        {
            string bus = PickedBus(session);
            Fields.Panel.IsVisible = bus.Length > 0 && session!.Editor.FindBus(bus) != null;
            if (!Fields.Panel.IsVisible)
                return;
            Fields.Title.Text = "Bus " + bus + " members";
            Fields.MemberList.ItemsSource = session!.BusMembers(bus);
        }

        /// <summary>
        /// Adds the signal typed in the box to the picked bus.
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <returns>
        /// True when a bus is picked (the change was taken or refused); the host then brings its
        /// buttons and this panel up to date.
        /// </returns>
        public bool AddTyped(SheetSession? session)
        {
            string bus = PickedBus(session);
            if (bus.Length == 0)
                return false;
            try
            {
                session!.Editor.AddBusMember(bus, (Fields.AddBox.Text ?? "").Trim());
            }
            catch (SheetEditException ex)
            {
                Said?.Invoke(ex.Message);
            }
            return true;
        }

        /// <summary>
        /// Removes the signal picked in the list from the picked bus.
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <returns>
        /// True when a bus is picked, as for <see cref="AddTyped"/>.
        /// </returns>
        public bool RemovePicked(SheetSession? session)
        {
            string bus = PickedBus(session);
            if (bus.Length == 0)
                return false;
            try
            {
                // the list shows each signal as the drawing writes it (/BD15), which is not its
                // key: the row's place in the list gives the key (the two lists have one order)
                int at = Fields.MemberList.SelectedIndex;
                List<string> keys = session!.BusMemberKeys(bus);
                if (at >= 0 && at < keys.Count)
                    session.Editor.RemoveBusMember(bus, keys[at]);
            }
            catch (SheetEditException ex)
            {
                Said?.Invoke(ex.Message);
            }
            return true;
        }

        /// <summary>
        /// Deletes the picked bus (its signals stay).
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <returns>
        /// True when a bus is picked, as for <see cref="AddTyped"/>.
        /// </returns>
        public bool DeleteBus(SheetSession? session)
        {
            string bus = PickedBus(session);
            if (bus.Length == 0)
                return false;
            try
            {
                session!.Editor.DeleteBus(bus);
            }
            catch (SheetEditException ex)
            {
                Said?.Invoke(ex.Message);
            }
            return true;
        }

        /// <summary>
        /// Starts clicking out the picked bus's path again on the drawing.
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <param name="tool">
        /// The drawing's edit tool; null when the drawing has none.
        /// </param>
        /// <returns>
        /// True when a bus is picked, as for <see cref="AddTyped"/>.
        /// </returns>
        public bool RedrawPath(SheetSession? session, EditTool? tool)
        {
            string bus = PickedBus(session);
            if (bus.Length == 0)
                return false;
            try
            {
                tool?.StartBusPath(bus);
                Said?.Invoke(tool?.Message ?? "");
            }
            catch (SheetEditException ex)
            {
                Said?.Invoke(ex.Message);
            }
            return true;
        }

        // the name of the bus that is picked; empty when the pick is not a bus
        private static string PickedBus(SheetSession? session)
            => session != null && session.Selected.StartsWith("bus:", StringComparison.Ordinal) ? session.Selected.Substring(4) : "";
    }
}
