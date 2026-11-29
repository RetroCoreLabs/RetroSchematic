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
    /// A box of its own for some of a connector's pins (the sheet's <c>connectors[].boxes</c>):
    /// the drawing shows those pins in a second box, as ND's drawing does with the modem pins of
    /// card 2A50 on its right edge. The pins stay pins of the connector; only the drawing changes.
    /// </summary>
    public sealed class ConnectorBox
    {
        /// <summary>
        /// The box's name, unique within its connector: letters, digits, <c>-</c> and <c>_</c>.
        /// The box is named <c>P#modem</c> where a place is stored for it (<see cref="KeyOf"/>).
        /// </summary>
        public string Name { get; set; } = "";

        /// <summary>
        /// The connector's pins this box holds, as ranges in words: <c>81-95</c>, or
        /// <c>81-85, 90</c>. A row pin is written as in a pin reference (<c>a17-a20</c>).
        /// </summary>
        public string Pins { get; set; } = "";

        /// <summary>
        /// The text in the box's header, or null for the connector's name and the box's name.
        /// </summary>
        public string? Title { get; set; }

        /// <summary>
        /// Which side of the chips the box stands on when it is placed automatically: "left" or
        /// "right". Null picks the side its chips are nearer to, as for any connector box.
        /// </summary>
        public string? Side { get; set; }

        /// <summary>
        /// Where the box was put by hand (top-left corner in millimetres), or null.
        /// </summary>
        public Point? Position { get; set; }

        /// <summary>
        /// Which side of the box the pins are on, as <see cref="ConnectorUse.PinSide"/>.
        /// </summary>
        public string? PinSide { get; set; }

        /// <summary>
        /// Free text.
        /// </summary>
        public string? Note { get; set; }

        /// <summary>
        /// The name a box goes by in owners, frames and stored places: the connector, a <c>#</c>
        /// and the box's name (<c>P#modem</c>).
        /// </summary>
        /// <param name="connector">
        /// The connector, such as P.
        /// </param>
        /// <param name="box">
        /// The box's name.
        /// </param>
        /// <returns>
        /// The key.
        /// </returns>
        public static string KeyOf(string connector, string box) => connector + "#" + box;

        /// <summary>
        /// The connector a box key belongs to: the part before <c>#</c>, or the whole key for
        /// a connector's own box.
        /// </summary>
        /// <param name="key">
        /// A box key (<c>P#modem</c>) or a connector (<c>P</c>).
        /// </param>
        /// <returns>
        /// The connector.
        /// </returns>
        public static string ConnectorOf(string key)
        {
            int hash = key.IndexOf('#');
            return hash < 0 ? key : key.Substring(0, hash);
        }

        /// <summary>
        /// The box name in a box key, or null for a connector's own box.
        /// </summary>
        /// <param name="key">
        /// A box key or a connector.
        /// </param>
        /// <returns>
        /// The box's name, or null.
        /// </returns>
        public static string? BoxOf(string key)
        {
            int hash = key.IndexOf('#');
            return hash < 0 ? null : key.Substring(hash + 1);
        }

        /// <summary>
        /// True when a box name is allowed: one or more letters, digits, <c>-</c> or <c>_</c>.
        /// </summary>
        /// <param name="name">
        /// The name.
        /// </param>
        /// <returns>
        /// True when allowed.
        /// </returns>
        public static bool IsName(string name)
        {
            if (name.Length == 0)
                return false;
            for (int i = 0; i < name.Length; i++)
            {
                char c = name[i];
                if (!char.IsAsciiLetterOrDigit(c) && c != '-' && c != '_')
                    return false;
            }
            return true;
        }

        /// <summary>
        /// Reads the pin ranges (<see cref="Pins"/>) as pairs of pin keys (as
        /// <see cref="ConnectorPins.TryParsePin"/> gives them), first and last, both included.
        /// </summary>
        /// <param name="pins">
        /// The text, such as <c>81-95</c> or <c>81-85, 90</c>.
        /// </param>
        /// <param name="ranges">
        /// The ranges, first then last, in the order written.
        /// </param>
        /// <returns>
        /// Null when read, else the reason it cannot be read.
        /// </returns>
        public static string? TryParseRanges(string pins, out List<(int First, int Last)> ranges)
        {
            ranges = new List<(int First, int Last)>();
            string[] parts = pins.Split(',', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
            if (parts.Length == 0)
                return "no pins are named";
            for (int i = 0; i < parts.Length; i++)
            {
                string p = parts[i];
                int dash = p.IndexOf('-');
                string a = dash < 0 ? p : p.Substring(0, dash).Trim();
                string b = dash < 0 ? p : p.Substring(dash + 1).Trim();
                if (!ConnectorPins.TryParsePin(a, out int first) || !ConnectorPins.TryParsePin(b, out int last))
                    return "\"" + p + "\" is not a pin or a range of pins";
                if (last < first)
                    return "\"" + p + "\" ends before it starts";
                ranges.Add((first, last));
            }
            return null;
        }

        /// <summary>
        /// True when a pin key is in one of the ranges.
        /// </summary>
        /// <param name="ranges">
        /// The ranges from <see cref="TryParseRanges"/>.
        /// </param>
        /// <param name="key">
        /// The pin key.
        /// </param>
        /// <returns>
        /// True when the box holds the pin.
        /// </returns>
        public static bool Holds(List<(int First, int Last)> ranges, int key)
        {
            for (int i = 0; i < ranges.Count; i++)
            {
                if (key >= ranges[i].First && key <= ranges[i].Last)
                    return true;
            }
            return false;
        }
    }
}
