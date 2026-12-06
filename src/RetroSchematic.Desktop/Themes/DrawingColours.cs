//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System;
using System.Collections.Generic;
using Avalonia.Media;
using RetroFrame.Avalonia.Themes;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Themes
{
    /// <summary>
    /// The colours of the drawing (paper, ink, wires, the simulated values, the pin groups) as app colours of
    /// RetroFrame's theme manager.
    /// </summary>
    /// <remarks>
    /// <para><b>Three fixed sets</b></para>
    /// Ronny picked three kinds on 2026-12-06 (UI style guide section 18): Light, Dark and High contrast. Every theme
    /// of the window uses the set of its kind, and the user can make one set of their own per kind, which then
    /// takes its place. The sets are the Light, Dark and HighContrast rows of <see cref="SchematicTheme"/>, the same
    /// table the SVG export and the command line use, so screen and file agree.
    /// <para><b>How they are used</b></para>
    /// Each role is a brush in the application's resources under <see cref="Key(SchematicColour)"/>
    /// (<c>{DynamicResource AppColour.Paper}</c>). The drawing looks them up on every paint, so a theme change
    /// re-colours it at once. A brush is never kept in a static field: that would keep one theme's colour for good.
    /// </remarks>
    public static class DrawingColours
    {
        /// <summary>
        /// The app name the colours are registered under, and the start of the user's colour files.
        /// </summary>
        public const string App = "RetroSchematic";

        /// <summary>
        /// Role: an input pin (also clock and enable) in the chip picture and the pin grid.
        /// </summary>
        public const string PinInput = "PinInput";

        /// <summary>
        /// Role: an output pin.
        /// </summary>
        public const string PinOutput = "PinOutput";

        /// <summary>
        /// Role: a supply or ground pin.
        /// </summary>
        public const string PinPower = "PinPower";

        /// <summary>
        /// Role: any other pin.
        /// </summary>
        public const string PinOther = "PinOther";

        /// <summary>
        /// The end of a pin group role whose colour is the see-through cell fill of the pin grid (<c>PinInputFill</c>).
        /// </summary>
        public const string FillSuffix = "Fill";

        /// <summary>
        /// The end of a pin group role whose colour is the half see-through header of the pin grid (<c>PinInputHead</c>).
        /// </summary>
        public const string HeadSuffix = "Head";

        // how see-through a pin grid header is: half, as the fixed header colours were before the move to RetroFrame
        private const byte HeadAlpha = 0x80;

        // how see-through a pin grid cell is: about 19 %, so the text stays readable in every theme
        private const byte FillAlpha = 0x30;

        /// <summary>
        /// The resource key of a drawing colour's brush.
        /// </summary>
        /// <param name="colour">
        /// The colour.
        /// </param>
        /// <returns>
        /// The key, for example <c>AppColour.Paper</c>.
        /// </returns>
        public static string Key(SchematicColour colour) => ThemeManager.AppColourKey(colour.ToString());

        /// <summary>
        /// The resource key of a role that is not a <see cref="SchematicColour"/>, such as <see cref="PinInput"/>.
        /// </summary>
        /// <param name="role">
        /// The role.
        /// </param>
        /// <returns>
        /// The key.
        /// </returns>
        public static string Key(string role) => ThemeManager.AppColourKey(role);

        /// <summary>
        /// The resource key for a simulated value, or null for <see cref="SignalValue.NotSimulated"/> (the item keeps
        /// its ink and reading colour).
        /// </summary>
        /// <param name="value">
        /// The value.
        /// </param>
        /// <returns>
        /// The key, or null.
        /// </returns>
        /// <exception cref="ArgumentOutOfRangeException">
        /// A value this program does not know.
        /// </exception>
        public static string? ValueKey(SignalValue value) => value switch
        {
            SignalValue.NotSimulated => null,
            SignalValue.Unknown => Key(SchematicColour.ValueUnknown),
            SignalValue.Zero => Key(SchematicColour.ValueZero),
            SignalValue.One => Key(SchematicColour.ValueOne),
            SignalValue.NotDriven => Key(SchematicColour.ValueNotDriven),
            SignalValue.Conflict => Key(SchematicColour.ValueConflict),
            _ => throw new ArgumentOutOfRangeException(nameof(value), value, "a signal value this program does not know"),
        };

        /// <summary>
        /// Gives RetroFrame's theme manager the three fixed sets. Call after the theme manager is set up and before
        /// the first window is shown.
        /// </summary>
        public static void Register()
        {
            ThemeManager.Instance.RegisterAppColours(App,
                Set("Light", "#2F78E0", "#1E9A46", "#D83C3C", "#808080"),
                Set("Dark", "#2F78E0", "#1E9A46", "#D83C3C", "#808080"),
                // brighter pin colours on black, as the rest of the High contrast row
                Set("HighContrast", "#00A0FF", "#00FF00", "#FF3030", "#C0C0C0"));
        }

        /// <summary>
        /// The drawing colours in use now (the user's own set where there is one) as a <see cref="SchematicTheme"/>,
        /// for the SVG export, so a saved file looks like the screen.
        /// </summary>
        /// <returns>
        /// The colours.
        /// </returns>
        public static SchematicTheme Current()
        {
            IReadOnlyDictionary<string, Color> now = ThemeManager.Instance.CurrentAppColours(App);
            SchematicColour[] all = Enum.GetValues<SchematicColour>();
            string[] hex = new string[all.Length];
            for (int i = 0; i < all.Length; i++)
            {
                Color c = now[all[i].ToString()];
                hex[i] = "#" + c.R.ToString("X2") + c.G.ToString("X2") + c.B.ToString("X2");
            }
            return SchematicTheme.FromColours(ThemeManager.Instance.ActiveThemeId, ThemeManager.Instance.ActiveKind != AppColourKind.Light, hex);
        }

        // one fixed set: the schematic row of that name, plus the four pin groups and their cell fills
        private static Dictionary<string, Color> Set(string schematicRow, string input, string output, string power, string other)
        {
            SchematicTheme row = SchematicTheme.Find(schematicRow) ?? throw new InvalidOperationException("No schematic colour row " + schematicRow + ".");
            Dictionary<string, Color> set = new(StringComparer.Ordinal);
            SchematicColour[] all = Enum.GetValues<SchematicColour>();
            for (int i = 0; i < all.Length; i++)
                set[all[i].ToString()] = Color.Parse(row.Get(all[i]));
            AddPin(set, PinInput, input);
            AddPin(set, PinOutput, output);
            AddPin(set, PinPower, power);
            AddPin(set, PinOther, other);
            return set;
        }

        private static void AddPin(Dictionary<string, Color> set, string role, string hex)
        {
            Color c = Color.Parse(hex);
            set[role] = c;
            set[role + FillSuffix] = Color.FromArgb(FillAlpha, c.R, c.G, c.B);
            set[role + HeadSuffix] = Color.FromArgb(HeadAlpha, c.R, c.G, c.B);
        }
    }
}
