//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// One part in an export: a chip, a passive part or a connector.
    /// </summary>
    public sealed class ExportPart
    {
        /// <summary>
        /// The reference with the block path in front (U1/3C), or the connector reference (P.A).
        /// </summary>
        public string Ref { get; set; } = "";

        /// <summary>
        /// The part type as written on the sheet (74LS240); for a connector its catalogue name,
        /// or connector when the sheet names none.
        /// </summary>
        public string Type { get; set; } = "";

        /// <summary>
        /// The chip file's title, or empty.
        /// </summary>
        public string Title { get; set; } = "";

        /// <summary>
        /// True for a card connector (P., F. or J.).
        /// </summary>
        public bool IsConnector { get; set; }

        /// <summary>
        /// True when the pin list comes from a chip file or the passive part rules; false when it
        /// is only the pins the sheet uses.
        /// </summary>
        public bool PinsKnown { get; set; }

        /// <summary>
        /// Every pin, in pin-number order for a chip.
        /// </summary>
        public List<ExportPin> Pins { get; } = new();

        /// <summary>
        /// The pin with this number, or null.
        /// </summary>
        /// <param name="number">
        /// The pin number.
        /// </param>
        /// <returns>
        /// The pin, or null.
        /// </returns>
        public ExportPin? Pin(string number)
        {
            for (int i = 0; i < Pins.Count; i++)
            {
                if (Pins[i].Number == number)
                    return Pins[i];
            }
            return null;
        }
    }
}
