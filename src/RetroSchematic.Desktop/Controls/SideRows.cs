//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System;
using System.Collections.Generic;
using System.Globalization;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// Builds the rows of the left panel's lists (Parts, Signals, Found) from a sheet, for the
    /// row templates of <see cref="SideList"/>.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The one copy of what a row says. The desktop window (MainWindow.FillLists) and the web page
    /// (RetroSchematic.Browser, which links this file) both call it, so the two always list a card
    /// the same way. It was inside MainWindow until 2026-12-24.
    /// </para>
    /// </remarks>
    public static class SideRows
    {
        /// <summary>
        /// The start of the owner name of a switch block row (<c>switch:SW1</c>): switch blocks are
        /// not chips, so they are not on the drawing and are picked in the Parts list only.
        /// </summary>
        public const string SwitchOwner = "switch:";

        /// <summary>
        /// A row of the Parts list for a chip: board position | type | what it does here (muted).
        /// </summary>
        /// <param name="part">
        /// The chip.
        /// </param>
        /// <returns>
        /// The row, owned by <c>part:</c> and the chip's position.
        /// </returns>
        public static SideRow Part(Part part)
            => new() { Main = part.Ref, Second = part.Type, Muted = part.Function, Owner = "part:" + part.Ref };

        /// <summary>
        /// A row of the Parts list for a switch block.
        /// </summary>
        /// <param name="block">
        /// The switch block.
        /// </param>
        /// <returns>
        /// The row, owned by <see cref="SwitchOwner"/> and the block's name.
        /// </returns>
        public static SideRow Switch(SwitchBlock block)
            => new() { Main = block.Ref, Second = "switch", Muted = block.Function, Owner = SwitchOwner + block.Ref };

        /// <summary>
        /// A row of the Signals list: name in the chosen name style | active level | pin count (muted).
        /// </summary>
        /// <param name="session">
        /// The sheet shown; it writes the name in the chosen style.
        /// </param>
        /// <param name="net">
        /// The signal.
        /// </param>
        /// <param name="owner">
        /// The row's owner name (<c>net:</c> and the signal's key).
        /// </param>
        /// <returns>
        /// The row.
        /// </returns>
        public static SideRow Signal(SheetSession session, Net net, string owner)
        {
            string? level = net.Active == ActiveLevel.Low ? "low" : net.Active == ActiveLevel.High ? "high" : null;
            int pins = net.Pins.Count;
            return new SideRow
            {
                Main = session.NameOf(net),
                Badge = level,
                Muted = pins.ToString(CultureInfo.InvariantCulture) + (pins == 1 ? " pin" : " pins"),
                Owner = owner,
            };
        }

        /// <summary>
        /// A row of the Found list: kind icon | name | where it is (muted). On a card with several
        /// pages the row also says which page or pages the item is on.
        /// </summary>
        /// <param name="session">
        /// The sheet shown.
        /// </param>
        /// <param name="owner">
        /// What was found: <c>part:11D</c>, <c>net:</c> and a signal key, or <c>pin:11D.3</c>.
        /// </param>
        /// <returns>
        /// The row.
        /// </returns>
        public static SideRow Found(SheetSession session, string owner)
        {
            SideRow row = FoundOnly(session, owner);
            string page = session.PageLabelOf(owner);
            if (page.Length == 0)
                return row;
            return new SideRow
            {
                Icon = row.Icon,
                Main = row.Main,
                Second = row.Second,
                Badge = row.Badge,
                Muted = string.IsNullOrEmpty(row.Muted) ? page : row.Muted + ", " + page,
                Owner = row.Owner,
            };
        }

        // the found row without its page label
        private static SideRow FoundOnly(SheetSession session, string owner)
        {
            Netlist n = session.Netlist;
            if (owner.StartsWith("part:", StringComparison.Ordinal))
            {
                string reference = owner.Substring(5);
                for (int i = 0; i < n.Parts.Count; i++)
                {
                    if (n.Parts[i].Ref == reference)
                        return new SideRow { Icon = "IconPlaceChip", Main = reference, Muted = n.Parts[i].Type + (n.Parts[i].Function == null ? "" : ", " + n.Parts[i].Function), Owner = owner };
                }
                return new SideRow { Icon = "IconPlaceChip", Main = reference, Muted = "part", Owner = owner };
            }
            if (owner.StartsWith("net:", StringComparison.Ordinal))
            {
                Net? net = session.Editor.FindNetByKey(owner.Substring(4));
                if (net != null)
                    return new SideRow { Icon = "IconSignal", Main = session.NameOf(net), Muted = "signal, " + net.Pins.Count.ToString(CultureInfo.InvariantCulture) + " pins", Owner = owner };
                return new SideRow { Icon = "IconSignal", Main = owner.Substring(4), Muted = "signal", Owner = owner };
            }
            if (owner.StartsWith("pin:", StringComparison.Ordinal))
            {
                // a pin: where it is is the signal on it
                string at = owner.Substring(4);
                for (int i = 0; i < n.Nets.Count; i++)
                {
                    List<PinReference> pins = n.Nets[i].Pins;
                    for (int j = 0; j < pins.Count; j++)
                    {
                        if (pins[j].At == at)
                            return new SideRow { Icon = "IconPinNumbers", Main = at, Muted = "pin on " + session.NameOf(n.Nets[i]), Owner = owner };
                    }
                }
                return new SideRow { Icon = "IconPinNumbers", Main = at, Muted = "pin", Owner = owner };
            }
            return new SideRow { Main = owner, Owner = owner };
        }
    }
}
