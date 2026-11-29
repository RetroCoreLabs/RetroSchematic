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
    /// One part of Logisim-evolution's built-in TTL library: its id in a .circ file, its pin count,
    /// which pins are outputs, which are not used, and the drawn height (where the pins sit).
    /// </summary>
    /// <remarks>
    /// <para>
    /// The table is read from the Logisim-evolution 3.8.0 source (tag v3.8.0,
    /// src/main/java/com/cburch/logisim/std/ttl: each TtlNNNN class's _ID, pin count, output
    /// pins and unused pins; the height is 60 unless the class gives another, which
    /// AbstractOctalFlops (80, for 74273 and 74377) and Ttl7464 (70) do). The ids are the same as
    /// the classes in logisim-evolution-3.8.0-all.jar.
    /// </para>
    /// <para>
    /// Pin places, from AbstractTtlGate.updatePorts with the part facing east (its default):
    /// with n pins, width n x 10, pin k (from 1) for k up to n / 2 is at (20 (k - 1) + 10,
    /// height - 30) from the part's location, and a higher pin k at (width - 20 (k - 1 - n / 2) - 10,
    /// -30). The supply pins (n and n / 2) are ports only when the part's VccGndPorts attribute
    /// is on; the export leaves it off.
    /// </para>
    /// </remarks>
    public sealed class LogisimTtl
    {
        private static readonly LogisimTtl[] Table =
        {
            new("7400", 14, new[] { 3, 6, 8, 11 }),
            new("7402", 14, new[] { 1, 4, 10, 13 }),
            new("7404", 14, new[] { 2, 4, 6, 8, 10, 12 }),
            new("7408", 14, new[] { 3, 6, 8, 11 }),
            new("7410", 14, new[] { 6, 8, 12 }),
            new("7411", 14, new[] { 6, 8, 12 }),
            new("74125", 14, new[] { 3, 6, 8, 11 }),
            new("7413", 14, new[] { 6, 8 }, new[] { 3, 11 }),
            new("74138", 16, new[] { 7, 9, 10, 11, 12, 13, 14, 15 }),
            new("74139", 16, new[] { 4, 5, 6, 7, 9, 10, 11, 12 }),
            new("7414", 14, new[] { 2, 4, 6, 8, 10, 12 }),
            new("74157", 16, new[] { 4, 7, 9, 12 }),
            new("74158", 16, new[] { 4, 7, 9, 12 }),
            new("74161", 16, new[] { 11, 12, 13, 14, 15 }),
            new("74163", 16, new[] { 11, 12, 13, 14, 15 }),
            new("74164", 14, new[] { 3, 4, 5, 6, 10, 11, 12, 13 }),
            new("74165", 16, new[] { 7, 9 }),
            new("74166", 16, new[] { 13 }),
            new("74175", 16, new[] { 2, 3, 6, 7, 10, 11, 14, 15 }),
            new("7418", 14, new[] { 6, 8 }, new[] { 3, 11 }),
            new("7419", 14, new[] { 2, 4, 6, 8, 10, 12 }),
            new("74192", 16, new[] { 2, 3, 6, 7, 12, 13 }),
            new("74193", 16, new[] { 2, 3, 6, 7, 12, 13 }),
            new("7420", 14, new[] { 6, 8 }, new[] { 3, 11 }),
            new("7421", 14, new[] { 6, 8 }, new[] { 3, 11 }),
            new("7424", 14, new[] { 3, 6, 8, 11 }),
            new("74240", 20, new[] { 3, 5, 7, 9, 12, 14, 16, 18 }),
            new("74241", 20, new[] { 3, 5, 7, 9, 12, 14, 16, 18 }),
            new("74244", 20, new[] { 3, 5, 7, 9, 12, 14, 16, 18 }),
            new("74245", 20, new[] { 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18 }),
            new("74266", 14, new[] { 3, 6, 8, 11 }),
            new("7427", 14, new[] { 6, 8, 12 }),
            new("74273", 20, new[] { 2, 5, 6, 9, 12, 15, 16, 19 }, null, 80),
            new("74283", 16, new[] { 1, 4, 9, 10, 13 }),
            new("7430", 14, new[] { 8 }, new[] { 9, 10, 13 }),
            new("7432", 14, new[] { 3, 6, 8, 11 }),
            new("7434", 14, new[] { 2, 4, 6, 8, 10, 12 }),
            new("7436", 14, new[] { 3, 6, 8, 11 }),
            new("74377", 20, new[] { 2, 5, 6, 9, 12, 15, 16, 19 }, null, 80),
            new("7442", 16, new[] { 1, 2, 3, 4, 5, 6, 7, 9, 10, 11 }),
            new("7443", 16, new[] { 1, 2, 3, 4, 5, 6, 7, 9, 10, 11 }),
            new("7444", 16, new[] { 1, 2, 3, 4, 5, 6, 7, 9, 10, 11 }),
            new("7447", 16, new[] { 9, 10, 11, 12, 13, 14, 15 }),
            new("7451", 14, new[] { 6, 8 }, new[] { 11, 12 }),
            new("7454", 14, new[] { 8 }, new[] { 6, 11, 12 }),
            new("7458", 14, new[] { 6, 8 }),
            new("7464", 14, new[] { 8 }, null, 70),
            new("747266", 14, new[] { 3, 6, 8, 11 }),
            new("7474", 14, new[] { 5, 6, 8, 9 }),
            new("7485", 16, new[] { 5, 6, 7 }),
            new("7486", 14, new[] { 3, 6, 8, 11 }),
        };

        private LogisimTtl(string id, int pins, int[] outputs, int[]? unused = null, int height = 60)
        {
            Id = id;
            Pins = pins;
            Outputs = outputs;
            Unused = unused ?? Array.Empty<int>();
            Height = height;
        }

        /// <summary>
        /// The component name in a .circ file (and the TTL class's _ID).
        /// </summary>
        public string Id { get; }

        /// <summary>
        /// The pin count.
        /// </summary>
        public int Pins { get; }

        /// <summary>
        /// The output pin numbers.
        /// </summary>
        public int[] Outputs { get; }

        /// <summary>
        /// The pin numbers that are not used (no port).
        /// </summary>
        public int[] Unused { get; }

        /// <summary>
        /// The drawn height in Logisim units.
        /// </summary>
        public int Height { get; }

        /// <summary>
        /// The Logisim part with this id, or null.
        /// </summary>
        /// <param name="id">
        /// The id (7400).
        /// </param>
        /// <returns>
        /// The part, or null.
        /// </returns>
        public static LogisimTtl? Find(string id)
        {
            for (int i = 0; i < Table.Length; i++)
            {
                if (Table[i].Id == id)
                    return Table[i];
            }
            return null;
        }

        /// <summary>
        /// The Logisim part for a part on the sheet, or null. The type itself, or for a family
        /// part its plain type (74LS00 -> 7400), is used only when the chip file has the same
        /// pin count, the same output pins and the same unused pins as the Logisim part: so a
        /// 74LS51, whose pins differ from the 7451's (BUGS.md B26), is not mapped.
        /// </summary>
        /// <param name="part">
        /// The part, with its pins from the chip file.
        /// </param>
        /// <param name="why">
        /// Why it is not mapped, or empty.
        /// </param>
        /// <returns>
        /// The Logisim part, or null.
        /// </returns>
        public static LogisimTtl? For(ExportPart part, out string why)
        {
            why = "";
            if (part.IsConnector || !part.PinsKnown)
                return null;
            LogisimTtl? ttl = Find(part.Type);
            string? plain = ttl == null ? ChipCatalog.PlainType(part.Type) : null;
            if (plain != null)
                ttl = Find(plain);
            if (ttl == null)
                return null;
            if (part.Pins.Count != ttl.Pins)
            {
                why = part.Type + " has " + part.Pins.Count + " pins, Logisim's " + ttl.Id + " " + ttl.Pins;
                return null;
            }
            for (int i = 0; i < part.Pins.Count; i++)
            {
                ExportPin pin = part.Pins[i];
                int n = int.Parse(pin.Number, System.Globalization.CultureInfo.InvariantCulture);
                bool output = pin.Role == "output";
                bool unused = pin.Role == "nc";
                if (output != Array.IndexOf(ttl.Outputs, n) >= 0 || unused != Array.IndexOf(ttl.Unused, n) >= 0)
                {
                    why = part.Type + " pin " + pin.Number + " (" + pin.Name + ", " + pin.Role + ") is not the same kind of pin on Logisim's " + ttl.Id;
                    return null;
                }
            }
            return ttl;
        }

        /// <summary>
        /// Where a pin's port is, from the part's location (part facing east), or null for a pin
        /// with no port (a supply pin, or an unused one).
        /// </summary>
        /// <param name="pin">
        /// The pin number.
        /// </param>
        /// <returns>
        /// The offset in Logisim units, or null.
        /// </returns>
        public (int X, int Y)? PortOffset(int pin)
        {
            if (pin < 1 || pin > Pins || pin == Pins || pin == Pins / 2 || Array.IndexOf(Unused, pin) >= 0)
                return null;
            int i = pin - 1;
            int width = Pins * 10;
            if (i < Pins / 2)
                return ((i * 20) + 10, Height - 30);
            return (width - ((i - (Pins / 2)) * 20) - 10, -30);
        }
    }
}
