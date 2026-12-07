//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.Diagnostics;
using Avalonia.Controls;
using Avalonia.Media;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// Theme brushes for controls that draw themselves (UI guide section 9: theme colours only).
    /// A key the theme lacks is drawn in magenta and written once to the trace, never replaced by a
    /// colour that looks right and hides the fault.
    /// </summary>
    public static class ThemeBrushes
    {
        private static readonly object s_lock = new();
        private static readonly HashSet<string> s_used = new();
        private static readonly HashSet<string> s_missing = new();

        /// <summary>
        /// The alarm colour for a missing key.
        /// </summary>
        public static IBrush Missing => Brushes.Magenta;

        /// <summary>
        /// Looks up a theme brush for a control, as it is drawn (so a theme change shows at once).
        /// </summary>
        /// <param name="control">
        /// The control that draws.
        /// </param>
        /// <param name="key">
        /// The theme key.
        /// </param>
        /// <returns>
        /// The brush, or magenta when the theme has no brush under <paramref name="key"/>.
        /// </returns>
        public static IBrush Get(Control control, string key)
        {
            bool found = control.TryFindResource(key, control.ActualThemeVariant, out object? o) && o is IBrush;
            lock (s_lock)
            {
                s_used.Add(key);
                if (!found && s_missing.Add(key))
                    Trace.WriteLine("RetroSchematic: the theme has no colour " + key + "; drawn in magenta.");
            }
            return found ? (IBrush)o! : Missing;
        }

        /// <summary>
        /// The colour of a theme brush (see <see cref="Get"/>).
        /// </summary>
        /// <param name="control">
        /// The control that draws.
        /// </param>
        /// <param name="key">
        /// The theme key.
        /// </param>
        /// <returns>
        /// The colour, or magenta.
        /// </returns>
        public static Color GetColor(Control control, string key)
            => Get(control, key) is ISolidColorBrush b ? b.Color : Colors.Magenta;

        /// <summary>
        /// Every key looked up since the start (or the last <see cref="Clear"/>).
        /// </summary>
        /// <returns>
        /// The keys.
        /// </returns>
        public static List<string> UsedKeys()
        {
            lock (s_lock)
                return new List<string>(s_used);
        }

        /// <summary>
        /// Every key a theme did not have (since the start or the last <see cref="Clear"/>).
        /// </summary>
        /// <returns>
        /// The keys.
        /// </returns>
        public static List<string> MissingKeys()
        {
            lock (s_lock)
                return new List<string>(s_missing);
        }

        /// <summary>
        /// Forgets the keys seen, for a test.
        /// </summary>
        public static void Clear()
        {
            lock (s_lock)
            {
                s_used.Clear();
                s_missing.Clear();
            }
        }
    }
}
