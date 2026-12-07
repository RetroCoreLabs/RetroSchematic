//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    /// <summary>
    /// How a signal's active level is shown next to its name. Display only: the names in the
    /// sheet file never change.
    /// </summary>
    public enum SignalNameStyle
    {
        /// <summary>
        /// "/NAME" for an active-low signal, plain "NAME" for an active-high one.
        /// </summary>
        Slash,

        /// <summary>
        /// "~NAME" for an active-low signal, plain "NAME" for an active-high one.
        /// </summary>
        Tilde,

        /// <summary>
        /// ND's own way: NAME with a small 0 (active low) or 1 (active high) below the line.
        /// </summary>
        Subscript,
    }

    /// <summary>
    /// Writes signal names in the chosen <see cref="SignalNameStyle"/>, and reads a name typed
    /// in any of the styles back. A signal with no active level is plain in every style.
    /// </summary>
    public static class SignalNames
    {
        /// <summary>
        /// The style used when nothing else is chosen: slash.
        /// </summary>
        public const SignalNameStyle Default = SignalNameStyle.Slash;

        /// <summary>
        /// The text and the subscript to draw for a signal.
        /// </summary>
        /// <param name="name">
        /// The signal's name as stored (no level mark).
        /// </param>
        /// <param name="active">
        /// Its active level.
        /// </param>
        /// <param name="style">
        /// The style.
        /// </param>
        /// <param name="subscript">
        /// The subscript to draw after the text ("0", "1" or empty).
        /// </param>
        /// <returns>
        /// The text to draw.
        /// </returns>
        public static string Format(string name, ActiveLevel active, SignalNameStyle style, out string subscript)
        {
            subscript = "";
            if (active == ActiveLevel.None)
                return name;
            if (style == SignalNameStyle.Subscript)
            {
                subscript = active == ActiveLevel.High ? "1" : "0";
                return name;
            }
            if (active == ActiveLevel.High)
                return name;
            return (style == SignalNameStyle.Tilde ? "~" : "/") + name;
        }

        /// <summary>
        /// A signal written on one line, as in a list or the status bar: subscript style writes
        /// NAME_0 / NAME_1 there, since a list has no subscripts.
        /// </summary>
        /// <param name="net">
        /// The signal.
        /// </param>
        /// <param name="style">
        /// The style.
        /// </param>
        /// <returns>
        /// The name for one line of text.
        /// </returns>
        public static string Line(Net net, SignalNameStyle style)
        {
            string text = Format(net.Name, net.Active, style, out string sub);
            return sub.Length == 0 ? text : text + "_" + sub;
        }

        /// <summary>
        /// A bus catalogue line written on one line with its active level, like every signal:
        /// the ND-100 bus's active-low BD1 is ~BD1, /BD1 or BD1_0, never a bare BD1 (which
        /// reads as the active-high line).
        /// </summary>
        /// <param name="bus">
        /// The bus catalogue's line.
        /// </param>
        /// <param name="style">
        /// The style.
        /// </param>
        /// <returns>
        /// The name for one line of text.
        /// </returns>
        public static string Bus(BusSignal bus, SignalNameStyle style)
        {
            // the catalogue writes the level as "low" or "high"; anything else is no level
            ActiveLevel level = string.Equals(bus.Active, "low", StringComparison.OrdinalIgnoreCase) ? ActiveLevel.Low
                : string.Equals(bus.Active, "high", StringComparison.OrdinalIgnoreCase) ? ActiveLevel.High
                : ActiveLevel.None;
            return Line(new Net { Name = bus.Name, Active = level }, style);
        }

        /// <summary>
        /// The text and subscript to draw for a chip pin's name: a pin the datasheet draws with
        /// a bar (<see cref="ChipPin.Inverted"/>) shows as /NAME, ~NAME or NAME with a small 0;
        /// a bar over the end only (<see cref="ChipPin.BarOver"/>) marks that end the same way
        /// (SHIFT//LOAD, SHIFT/~LOAD); any other pin name is plain in every style.
        /// </summary>
        /// <param name="pin">
        /// The pin.
        /// </param>
        /// <param name="style">
        /// The style.
        /// </param>
        /// <param name="subscript">
        /// The subscript to draw after the text ("0" or empty).
        /// </param>
        /// <returns>
        /// The text to draw.
        /// </returns>
        public static string Pin(ChipPin pin, SignalNameStyle style, out string subscript)
        {
            string bar = pin.BarOver;
            if (pin.Inverted || bar.Length == 0 || bar.Length >= pin.Name.Length || !pin.Name.EndsWith(bar, StringComparison.Ordinal))
                return Format(pin.Name, pin.Inverted ? ActiveLevel.Low : ActiveLevel.None, style, out subscript);
            // a bar over the end of the name only (74165 SHIFT/LOAD, TMS4030 R/W): the mark goes
            // in front of the barred part, SHIFT//LOAD or SHIFT/~LOAD; the small 0 goes after the
            // name, which is after the barred part too
            string front = pin.Name.Substring(0, pin.Name.Length - bar.Length);
            return front + Format(bar, ActiveLevel.Low, style, out subscript);
        }

        /// <summary>
        /// A chip pin's name on one line (a list, a tooltip, the Details panel): subscript style
        /// writes NAME_0 there.
        /// </summary>
        /// <param name="pin">
        /// The pin.
        /// </param>
        /// <param name="style">
        /// The style.
        /// </param>
        /// <returns>
        /// The name for one line of text.
        /// </returns>
        public static string PinLine(ChipPin pin, SignalNameStyle style)
        {
            string text = Pin(pin, style, out string sub);
            return sub.Length == 0 ? text : text + "_" + sub;
        }

        /// <summary>
        /// Reads a typed name in any style: "/NAME" or "~NAME" is NAME active low, "NAME_0" and
        /// "NAME_1" are NAME with that level, anything else is the plain name with no level said.
        /// </summary>
        /// <param name="typed">
        /// What was typed.
        /// </param>
        /// <param name="name">
        /// The name without the level mark.
        /// </param>
        /// <returns>
        /// The level the text asks for, or null when it says none.
        /// </returns>
        public static ActiveLevel? Parse(string typed, out string name)
        {
            string t = typed.Trim();
            if (t.Length > 1 && (t[0] == '/' || t[0] == '~'))
            {
                name = t.Substring(1);
                return ActiveLevel.Low;
            }
            if (t.Length > 2 && t[^2] == '_' && (t[^1] == '0' || t[^1] == '1'))
            {
                name = t.Substring(0, t.Length - 2);
                return t[^1] == '1' ? ActiveLevel.High : ActiveLevel.Low;
            }
            name = t;
            return null;
        }

        /// <summary>
        /// Reads a style's name as written in the settings or on the command line (slash, tilde,
        /// subscript; case does not matter).
        /// </summary>
        /// <param name="text">
        /// The text.
        /// </param>
        /// <param name="style">
        /// The style read.
        /// </param>
        /// <returns>
        /// False when the text names no style.
        /// </returns>
        public static bool TryParseStyle(string? text, out SignalNameStyle style)
            => Enum.TryParse(text, true, out style) && Enum.IsDefined(style);
    }
}
