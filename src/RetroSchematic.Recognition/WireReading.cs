//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;

namespace RetroSchematic.Recognition
{
    /// <summary>
    /// What the wire reader read on one scanned page: the wires, the pin at each wire end on a
    /// box, and the groups of pins one wire joins.
    /// </summary>
    public sealed class WireReading
    {
        /// <summary>
        /// Creates a reading over the wires found.
        /// </summary>
        /// <param name="wires">
        /// The wires of the page.
        /// </param>
        public WireReading(WireFinding wires)
        {
            Wires = wires;
        }

        /// <summary>
        /// The wires of the page.
        /// </summary>
        public WireFinding Wires { get; }

        /// <summary>
        /// Every wire end on a box, with the pin settled on or the reason none was.
        /// </summary>
        public List<WirePinEnd> Ends { get; } = new();

        /// <summary>
        /// One line that says what was read: wires, ends on boxes, pins settled, wires that join pins.
        /// </summary>
        /// <returns>
        /// The line.
        /// </returns>
        public string Summary()
        {
            int settled = 0, noNumber = 0;
            for (int i = 0; i < Ends.Count; i++)
            {
                if (Ends[i].Pin != 0)
                    settled++;
                if (Ends[i].Text.Length == 0)
                    noNumber++;
            }
            return Wires.Wires.Count + " wires, " + Ends.Count + " wire ends on boxes: " + settled + " with a pin settled, "
                + noNumber + " with no number found; " + Joined.Count + " wires join two or more settled pins";
        }

        /// <summary>
        /// The pins each wire joins (<c>13D.5</c>), for the wires with two or more settled pins
        /// and no loop.
        /// </summary>
        public List<List<string>> Joined { get; } = new();
    }
}
