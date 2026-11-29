//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;

namespace RetroSchematic.Model
{
    /// <summary>
    /// The level of a signal or pin in the logic simulator.
    /// </summary>
    public enum SimValue : byte
    {
        /// <summary>
        /// Low (0).
        /// </summary>
        Low = 0,

        /// <summary>
        /// High (1).
        /// </summary>
        High = 1,

        /// <summary>
        /// Not known (X): an open connection, a part with no model, a conflict, or a value that
        /// depends on one of those.
        /// </summary>
        Unknown = 2,

        /// <summary>
        /// Nothing drives the line (Z): every driver is switched off or let go.
        /// </summary>
        NotDriven = 3,
    }

    /// <summary>
    /// Small helpers for <see cref="SimValue"/>.
    /// </summary>
    public static class SimValues
    {
        /// <summary>
        /// The one-letter text of a value: 0, 1, X or Z.
        /// </summary>
        /// <param name="v">
        /// The value.
        /// </param>
        /// <returns>
        /// The letter.
        /// </returns>
        public static char Letter(SimValue v) => v switch
        {
            SimValue.Low => '0',
            SimValue.High => '1',
            SimValue.Unknown => 'X',
            _ => 'Z',
        };

        /// <summary>
        /// Reads 0, 1, X or Z (also L, H, low, high, unknown, none).
        /// </summary>
        /// <param name="text">
        /// The text.
        /// </param>
        /// <param name="value">
        /// The value read.
        /// </param>
        /// <returns>
        /// True when the text is one of the words.
        /// </returns>
        public static bool TryParse(string text, out SimValue value)
        {
            switch (text.Trim().ToUpperInvariant())
            {
                case "0":
                case "L":
                case "LOW":
                    value = SimValue.Low;
                    return true;
                case "1":
                case "H":
                case "HIGH":
                    value = SimValue.High;
                    return true;
                case "X":
                case "UNKNOWN":
                    value = SimValue.Unknown;
                    return true;
                case "Z":
                case "NONE":
                case "RELEASE":
                    value = SimValue.NotDriven;
                    return true;
                default:
                    value = SimValue.Unknown;
                    return false;
            }
        }

        /// <summary>
        /// Reads a resistor value as ohms: 10k, 4.7k, 1M, 220, 220 ohm, 220Ω.
        /// </summary>
        /// <param name="text">
        /// The printed value.
        /// </param>
        /// <param name="ohms">
        /// The value in ohms.
        /// </param>
        /// <returns>
        /// True when the text is a resistor value.
        /// </returns>
        public static bool TryParseOhms(string? text, out double ohms)
        {
            ohms = 0;
            if (string.IsNullOrWhiteSpace(text))
                return false;
            string t = text.Trim().Replace(" ", "", StringComparison.Ordinal).ToUpperInvariant()
                .Replace("OHMS", "", StringComparison.Ordinal).Replace("OHM", "", StringComparison.Ordinal)
                .Replace("Ω", "", StringComparison.Ordinal).Replace("R", "", StringComparison.Ordinal);
            double scale = 1;
            if (t.EndsWith('K'))
            {
                scale = 1e3;
                t = t.Substring(0, t.Length - 1);
            }
            else if (t.EndsWith('M'))
            {
                scale = 1e6;
                t = t.Substring(0, t.Length - 1);
            }
            if (!double.TryParse(t, System.Globalization.NumberStyles.Float, System.Globalization.CultureInfo.InvariantCulture, out double v) || v <= 0)
                return false;
            ohms = v * scale;
            return true;
        }

        /// <summary>
        /// Reads a capacitor value as farads: 220pF, 1000 pF, 10µF, 10uF, 4.7nF. A bare number
        /// with no unit is refused, because the drawings write both pF and µF values that way.
        /// </summary>
        /// <param name="text">
        /// The printed value.
        /// </param>
        /// <param name="farads">
        /// The value in farads.
        /// </param>
        /// <returns>
        /// True when the text is a capacitor value with a unit.
        /// </returns>
        public static bool TryParseFarads(string? text, out double farads)
        {
            farads = 0;
            if (string.IsNullOrWhiteSpace(text))
                return false;
            string t = text.Trim().Replace(" ", "", StringComparison.Ordinal).Replace("µ", "u", StringComparison.Ordinal)
                .Replace("μ", "u", StringComparison.Ordinal).ToUpperInvariant();
            if (t.EndsWith('F'))
                t = t.Substring(0, t.Length - 1);
            double scale;
            if (t.EndsWith('P'))
                scale = 1e-12;
            else if (t.EndsWith('N'))
                scale = 1e-9;
            else if (t.EndsWith('U'))
                scale = 1e-6;
            else
                return false;
            t = t.Substring(0, t.Length - 1);
            if (!double.TryParse(t, System.Globalization.NumberStyles.Float, System.Globalization.CultureInfo.InvariantCulture, out double v) || v <= 0)
                return false;
            farads = v * scale;
            return true;
        }
    }
}
