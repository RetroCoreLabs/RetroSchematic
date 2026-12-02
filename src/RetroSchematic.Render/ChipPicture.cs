//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.Globalization;
using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    /// <summary>
    /// A sheet with one chip on it, to show a chip with its pins (and its gates, when the chip file
    /// gives plain gates) outside any card.
    /// </summary>
    public static class ChipPicture
    {
        /// <summary>
        /// Makes the sheet.
        /// </summary>
        /// <param name="code">
        /// The chip's position code, shown as its name.
        /// </param>
        /// <param name="type">
        /// The chip type.
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue.
        /// </param>
        /// <returns>
        /// The sheet, or null when the catalogue has no pins for the type.
        /// </returns>
        public static Netlist? Of(string code, string type, ChipCatalog catalog)
        {
            ChipInfo? chip = catalog.Get(type);
            if (chip == null)
                return null;
            Netlist n = SheetEditor.NewSheet(type, chip.Title);
            n.Parts.Add(new Part { Ref = code, Type = type, Confidence = Confidence.Read });
            for (int i = 0; i < chip.Gates.Count; i++)
            {
                Gate from = chip.Gates[i];
                n.Gates.Add(new Gate
                {
                    Id = code + "/" + (i + 1).ToString(CultureInfo.InvariantCulture),
                    Part = code,
                    Kind = from.Kind,
                    Inputs = new List<int>(from.Inputs),
                    Output = from.Output,
                    Confidence = Confidence.Read,
                });
            }
            return n;
        }
    }
}
