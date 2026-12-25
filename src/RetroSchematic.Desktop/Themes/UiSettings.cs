//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System;
using System.IO;
using System.Text.Json;

namespace RetroSchematic.Desktop.Themes
{
    /// <summary>
    /// Saved preferences, one JSON file, ui-settings.json, in the Settings folder of the data root (AppFiles, UI style
    /// guide section 17; the same arrangement as RetroCommander). Change a property and call <see cref="Save"/>.
    /// </summary>
    public sealed class UiSettings
    {
        private static UiSettings? s_instance;

        /// <summary>
        /// How many sheets the recent list keeps.
        /// </summary>
        public const int RecentMax = 10;

        /// <summary>
        /// The settings file's name.
        /// </summary>
        internal const string FileName = "ui-settings.json";

        /// <summary>
        /// The folder the file is read from and written to: set at start to the data root's Settings folder (AppFiles),
        /// or by a test to a folder of its own, so a test run never touches the user's own preferences. Null means the
        /// roaming application folder older versions used.
        /// </summary>
        internal static string? DirectoryOverride { get; set; }

        /// <summary>
        /// The loaded settings (read from disk on first use).
        /// </summary>
        public static UiSettings Instance => s_instance ??= Load();

        /// <summary>
        /// The theme choice as RetroFrame's theme manager saves it (mode and the light and dark theme); an older single
        /// theme id is understood too; null = follow Windows.
        /// </summary>
        public string? Theme { get; set; }

        /// <summary>
        /// True to draw with ND's 1976 symbols, false for modern ones.
        /// </summary>
        public bool NdSymbols { get; set; } = true;

        /// <summary>
        /// True to draw direction arrows on block port pins.
        /// </summary>
        public bool PortArrows { get; set; } = true;

        /// <summary>
        /// Default name style for active-low signals: "slash" (/NAME), "tilde" (~NAME) or
        /// "subscript" (ND's 0 and 1).
        /// </summary>
        public string NameStyle { get; set; } = "slash";

        /// <summary>
        /// Default: show pin numbers.
        /// </summary>
        public bool PinNumbers { get; set; } = true;

        /// <summary>
        /// Default: show board positions.
        /// </summary>
        public bool BoardPositions { get; set; } = true;

        /// <summary>
        /// Default: draw the sheet's buses.
        /// </summary>
        public bool ShowBuses { get; set; } = true;

        /// <summary>
        /// Whole-card view: each block port on the frame edge that faces the blocks it joins
        /// (true), or the fixed rule, inputs left and the others right (false).
        /// </summary>
        public bool PlanePortsFacePartners { get; set; } = true;

        /// <summary>
        /// Draw the block ports that carry only supply lines (GND, +5V, H) on instance boxes and
        /// on the whole-card plane (true, the default); false hides them in the drawing only.
        /// </summary>
        public bool ShowSupplyPorts { get; set; } = true;

        /// <summary>
        /// Default: a traced signal pulses.
        /// </summary>
        public bool TracePulse { get; set; } = true;

        /// <summary>
        /// Default: how thick every line is drawn, as a factor of the normal widths (1 = normal).
        /// </summary>
        public double LineWidth { get; set; } = 1;

        /// <summary>
        /// The last sheet file opened, re-opened at start.
        /// </summary>
        public string? LastSheet { get; set; }

        /// <summary>
        /// The sheets opened most recently, newest first, at most <see cref="RecentMax"/>.
        /// </summary>
        public System.Collections.Generic.List<string> RecentSheets { get; set; } = new();

        /// <summary>
        /// The blocks folded on the whole-card view, per card: the key is the sheet file's full
        /// path in lower case, the value the names of the folded blocks.
        /// </summary>
        public System.Collections.Generic.Dictionary<string, System.Collections.Generic.List<string>> HiddenBlocks { get; set; } = new();

        /// <summary>
        /// Gets or sets the size and place of each tool window, by the window's name (<c>board</c>, <c>bus-panel</c>,
        /// <c>bus-use</c>, <c>card-library</c>, <c>signal-plot</c>), so it opens where it was (UI style guide section 5).
        /// </summary>
        public System.Collections.Generic.Dictionary<string, RetroFrame.Avalonia.Controls.WindowPlacement> WindowPlaces { get; set; } = new();

        /// <summary>
        /// Why the settings file could not be read, or null. The program still starts with the
        /// defaults, and the main window shows this text in its status bar, so a broken settings
        /// file is seen instead of silently ignored.
        /// </summary>
        [System.Text.Json.Serialization.JsonIgnore]
        public string? LoadProblem { get; private set; }

        /// <summary>
        /// The defaults for all sheets as the library's settings.
        /// </summary>
        /// <returns>
        /// The defaults.
        /// </returns>
        public RetroSchematic.Render.DisplaySettings ToDefaults()
        {
            RetroSchematic.Render.DisplaySettings d = new()
            {
                Symbols = NdSymbols ? RetroSchematic.Render.SymbolStyle.NorskData : RetroSchematic.Render.SymbolStyle.Modern,
                Theme = Theme ?? "Light",
                PinNumbers = PinNumbers,
                BoardPositions = BoardPositions,
                PortArrows = PortArrows,
                Buses = ShowBuses,
                TracePulse = TracePulse,
                LineWidth = RetroSchematic.Render.DisplaySettings.ClampLineWidth(LineWidth),
            };
            if (RetroSchematic.Render.SignalNames.TryParseStyle(NameStyle, out RetroSchematic.Render.SignalNameStyle ns))
                d.NameStyle = ns;
            return d;
        }

        /// <summary>
        /// Takes new defaults for all sheets (not saved until <see cref="Save"/>).
        /// </summary>
        /// <param name="d">
        /// The defaults.
        /// </param>
        public void FromDefaults(RetroSchematic.Render.DisplaySettings d)
        {
            NdSymbols = d.Symbols == RetroSchematic.Render.SymbolStyle.NorskData;
            Theme = d.Theme;
            PinNumbers = d.PinNumbers;
            BoardPositions = d.BoardPositions;
            PortArrows = d.PortArrows;
            ShowBuses = d.Buses;
            TracePulse = d.TracePulse;
            LineWidth = d.LineWidth;
            NameStyle = RetroSchematic.Render.DisplaySettings.NameStyleText(d.NameStyle);
        }

        /// <summary>
        /// Puts a sheet first in the recent list (moved up when it is already there; the oldest
        /// falls off past <see cref="RecentMax"/>). Paths are compared without case, as Windows does.
        /// </summary>
        /// <param name="path">
        /// The sheet file.
        /// </param>
        public void AddRecent(string path)
        {
            string full = Path.GetFullPath(path);
            for (int i = RecentSheets.Count - 1; i >= 0; i--)
            {
                if (string.Equals(RecentSheets[i], full, StringComparison.OrdinalIgnoreCase))
                    RecentSheets.RemoveAt(i);
            }
            RecentSheets.Insert(0, full);
            if (RecentSheets.Count > RecentMax)
                RecentSheets.RemoveRange(RecentMax, RecentSheets.Count - RecentMax);
        }

        /// <summary>
        /// Writes the settings. Returns null, or the reason it failed (shown in the status bar).
        /// </summary>
        /// <returns>
        /// Null when saved, otherwise why it failed.
        /// </returns>
        public string? Save()
        {
            try
            {
                string file = GetSettingsPath();
                Directory.CreateDirectory(Path.GetDirectoryName(file)!);
                File.WriteAllText(file, ToJson());
                return null;
            }
            catch (IOException e)
            {
                return "Settings not saved: " + e.Message;
            }
            catch (UnauthorizedAccessException e)
            {
                return "Settings not saved: " + e.Message;
            }
        }

        /// <summary>
        /// For tests: forget the loaded settings so the next use reads them again.
        /// </summary>
        /// <summary>
        /// Gives the settings as the text of the settings file. The web page keeps this text in
        /// the browser between visits.
        /// </summary>
        /// <returns>
        /// The JSON text.
        /// </returns>
        internal string ToJson() => JsonSerializer.Serialize(this, UiSettingsJsonContext.Default.UiSettings);

        internal static void Reset() => s_instance = null;

        private static string GetSettingsPath()
        {
            string dir = DirectoryOverride ?? Path.Combine(
                Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData), "RetroSchematic");
            return Path.Combine(dir, FileName);
        }

        private static UiSettings Load()
        {
            string file = GetSettingsPath();
            if (!File.Exists(file))
                return new UiSettings();
            try
            {
                UiSettings s = JsonSerializer.Deserialize(File.ReadAllText(file), UiSettingsJsonContext.Default.UiSettings) ?? new UiSettings();
                // a hand-edited file may say null for a list; the program needs them there
                s.RecentSheets ??= new System.Collections.Generic.List<string>();
                s.HiddenBlocks ??= new System.Collections.Generic.Dictionary<string, System.Collections.Generic.List<string>>();
                s.WindowPlaces ??= new System.Collections.Generic.Dictionary<string, RetroFrame.Avalonia.Controls.WindowPlacement>();
                return s;
            }
            catch (JsonException e)
            {
                return new UiSettings { LoadProblem = "Settings file " + file + " could not be read (" + e.Message + "); defaults used." };
            }
            catch (IOException e)
            {
                return new UiSettings { LoadProblem = "Settings file " + file + " could not be read (" + e.Message + "); defaults used." };
            }
            catch (UnauthorizedAccessException e)
            {
                return new UiSettings { LoadProblem = "Settings file " + file + " could not be read (" + e.Message + "); defaults used." };
            }
        }
    }
}
