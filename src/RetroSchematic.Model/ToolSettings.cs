//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Text;
using System.Text.Json;

namespace RetroSchematic.Model
{
    /// <summary>
    /// The fixed numbers of the program (page split, wire limits, step limits) and its web
    /// addresses that may change, each with its default and a short reason, kept in one settings file beside the window's own settings:
    /// settings.json in the Settings folder of RetroSchematic's data root (the window and the command-line tool set
    /// <see cref="DirectoryOverride"/> to it at start). The window, the command-line tool and the MCP
    /// server read the same file (<see cref="LoadDefaultFile"/>). With no file, or a file that
    /// leaves a value out, every value is its default, which gives exactly the results the
    /// program gave before the file existed.
    /// </summary>
    public sealed class ToolSettings
    {
        private static readonly ToolSetting[] s_all =
        {
            new("pages.chipsPerPage", 16, "chips",
                "A block with more chips than this is split into pages (PageSet). A sheet may set its own in its display section (chipsPerPage)."),
            new("layout.maxWiredPins", 6, "pins",
                "A signal with more chip pins than this is drawn with name tags instead of wires (SheetLayout), so busy lines do not cover the page."),
            new("layout.wireReach", 420, "drawing units",
                "A signal whose pins spread further than this, across or down, is never drawn as a wire (SheetLayout); it gets name tags."),
            new("wholeCard.longHop", 3000, "drawing units",
                "Whole-card view: a signal gets a wire when the box round its ends is at most this wide plus high (CardPlane); else name tags."),
            new("wholeCard.reach", 240, "drawing units",
                "Whole-card view: the wire's path may leave the box round its ends by at most this much (CardPlane)."),
            new("router.bendCost", 6, "steps",
                "The wire router counts each bend as this many grid steps, so it prefers straight wires (WireRouter)."),
            new("truthTable.maxInputs", 8, "inputs",
                "An output with more inputs than this gets no truth table in How it works (ChipTruthTable): 2 to the power of 8 rows is already 256."),
            new("sim.maxPassesAtOneMoment", 100000, "passes",
                "Logic-only mode: when the logic still changes after this many passes at one moment it is a loop with no delay, and the run stops (LogicSim)."),
            new("passives.maxCount", 32, "parts",
                "The most resistors or levers a counted passive type (a resistor network, a switch block) may have (PassiveParts)."),
            new("pack.dpi", 300, "dots per inch",
                "A PDF source page is rendered at this resolution when it is packed into a .rsx file (SheetAttachments)."),
            new("edit.moveThreshold", 3, "drawing units",
                "A drag shorter than this is a click, not a move (EditTool)."),
            new("edit.wireReach", 3, "drawing units",
                "How near a piece of wire a press must be to grab it (EditTool)."),
            new("mcp.port", 5720, "TCP port",
                "The RetroSchematic window program serves MCP on this port on 127.0.0.1 only, at http://127.0.0.1:PORT/mcp, while it runs (McpHttpServer). A second window finds the port taken, says so in its status bar and does not serve."),
        };

        // the settings that are a text; so far each is a web address
        private static readonly ToolTextSetting[] s_texts =
        {
            new("catalogue.webAddress", PcbCatalogue.WebBase,
                "Where the ND PCB catalogue's board photos are on the web: one folder per board under this address, with the photos under the file names the catalogue gives. A photo a card names in the catalogue and does not carry itself is fetched from here (PcbCatalogue.WebAddress). Change it when the site moves."),
        };

        private static ToolSettings s_current = new();

        private readonly double[] _values;

        private readonly string[] _texts;

        /// <summary>
        /// Settings with every value at its default.
        /// </summary>
        public ToolSettings()
        {
            _values = new double[s_all.Length];
            for (int i = 0; i < s_all.Length; i++)
                _values[i] = s_all[i].Default;
            _texts = new string[s_texts.Length];
            for (int i = 0; i < s_texts.Length; i++)
                _texts[i] = s_texts[i].Default;
        }

        /// <summary>
        /// The folder the default file is read from: set at start by the window and the command-line tool to the data
        /// root's Settings folder, or by a test to a folder of its own, so a test never touches the user's own
        /// settings. Null means the roaming application folder older versions used.
        /// </summary>
        public static string? DirectoryOverride { get; set; }

        /// <summary>
        /// The settings every part of the program reads; the defaults until a file is loaded.
        /// </summary>
        public static ToolSettings Current
        {
            get => s_current;
            set => s_current = value ?? throw new ArgumentNullException(nameof(value));
        }

        /// <summary>
        /// Every number the file can hold, in the file's order.
        /// </summary>
        public static IReadOnlyList<ToolSetting> All => s_all;

        /// <summary>
        /// Every text the file can hold, in the file's order after the numbers.
        /// </summary>
        public static IReadOnlyList<ToolTextSetting> Texts => s_texts;

        /// <summary>
        /// The settings file beside the window's ui-settings.json.
        /// </summary>
        public static string DefaultFile => Path.Combine(DirectoryOverride ?? Path.Combine(
            Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData), "RetroSchematic"), "settings.json");

        /// <summary>
        /// Chips on one page before a block is split (default 16).
        /// </summary>
        public int ChipsPerPage => (int)_values[0];

        /// <summary>
        /// The most chip pins a signal may have and still be drawn as a wire (default 6).
        /// </summary>
        public int MaxWiredPins => (int)_values[1];

        /// <summary>
        /// How far apart a wire's pins may lie, in drawing units (default 420).
        /// </summary>
        public double WireReach => _values[2];

        /// <summary>
        /// The whole-card wire limit, in drawing units (default 3000).
        /// </summary>
        public double WholeCardLongHop => _values[3];

        /// <summary>
        /// How far a whole-card wire may leave the box round its ends (default 240).
        /// </summary>
        public double WholeCardReach => _values[4];

        /// <summary>
        /// The router's cost of one bend, in grid steps (default 6).
        /// </summary>
        public int RouterBendCost => (int)_values[5];

        /// <summary>
        /// The most inputs an output may have and still get a truth table (default 8).
        /// </summary>
        public int TruthTableMaxInputs => (int)_values[6];

        /// <summary>
        /// The most passes at one moment in logic-only mode (default 100000).
        /// </summary>
        public int SimMaxPassesAtOneMoment => (int)_values[7];

        /// <summary>
        /// The highest passive part count a type may give (default 32).
        /// </summary>
        public int PassivesMaxCount => (int)_values[8];

        /// <summary>
        /// The resolution of packed source pages (default 300).
        /// </summary>
        public int PackDpi => (int)_values[9];

        /// <summary>
        /// How far a press moves before it is a drag (default 3).
        /// </summary>
        public double EditMoveThreshold => _values[10];

        /// <summary>
        /// How close a click must be to pick a wire (default 3).
        /// </summary>
        public double EditWireReach => _values[11];

        /// <summary>
        /// The TCP port the MCP server listens on, on 127.0.0.1 (default 5720).
        /// </summary>
        public int McpPort => (int)_values[12];

        /// <summary>
        /// The web address the ND PCB catalogue's board photos are under, ending in a slash
        /// (default <see cref="PcbCatalogue.WebBase"/>).
        /// </summary>
        public string CatalogueWebAddress => _texts[0].EndsWith('/') ? _texts[0] : _texts[0] + "/";

        /// <summary>
        /// The value of a setting by its key.
        /// </summary>
        /// <param name="key">
        /// The key, such as <c>pages.chipsPerPage</c>.
        /// </param>
        /// <returns>
        /// The value.
        /// </returns>
        /// <exception cref="ArgumentException">
        /// No setting has that key.
        /// </exception>
        public double Get(string key) => _values[IndexOf(key)];

        /// <summary>
        /// Sets a setting by its key.
        /// </summary>
        /// <param name="key">
        /// The key.
        /// </param>
        /// <param name="value">
        /// The new value: a whole number of at least 1 (the settings are counts and distances).
        /// </param>
        /// <exception cref="ArgumentException">
        /// No setting has that key, or the value is not a whole number of at least 1.
        /// </exception>
        public void Set(string key, double value)
        {
            int i = IndexOf(key);
            if (!double.IsFinite(value) || value < 1 || Math.Floor(value) != value)
                throw new ArgumentException(key + ": " + value.ToString(CultureInfo.InvariantCulture) + " is not a whole number of at least 1.", nameof(value));
            _values[i] = value;
        }

        /// <summary>
        /// The value of a text setting by its key.
        /// </summary>
        /// <param name="key">
        /// The key, such as <c>catalogue.webAddress</c>.
        /// </param>
        /// <returns>
        /// The text.
        /// </returns>
        /// <exception cref="ArgumentException">
        /// No text setting has that key.
        /// </exception>
        public string GetText(string key) => _texts[TextIndexOf(key)];

        /// <summary>
        /// Sets a text setting by its key.
        /// </summary>
        /// <param name="key">
        /// The key.
        /// </param>
        /// <param name="value">
        /// The new text: a full web address that starts with http:// or https:// (the text
        /// settings are web addresses). Spaces round it are left out.
        /// </param>
        /// <exception cref="ArgumentException">
        /// No text setting has that key, or the text is not such an address.
        /// </exception>
        public void SetText(string key, string value)
        {
            int i = TextIndexOf(key);
            string text = (value ?? "").Trim();
            if (!Uri.TryCreate(text, UriKind.Absolute, out Uri? address) || (address.Scheme != Uri.UriSchemeHttp && address.Scheme != Uri.UriSchemeHttps))
                throw new ArgumentException(key + ": \"" + text + "\" is not a web address that starts with http:// or https://.", nameof(value));
            _texts[i] = text;
        }

        /// <summary>
        /// Reads a settings file. A missing file gives the defaults; a value the file leaves out
        /// keeps its default.
        /// </summary>
        /// <param name="path">
        /// The file.
        /// </param>
        /// <returns>
        /// The settings.
        /// </returns>
        /// <exception cref="InvalidDataException">
        /// The file is not a settings file, names a key that does not exist, or holds a value that
        /// is not a whole number of at least 1 (a number) or not a web address (a text).
        /// </exception>
        public static ToolSettings Load(string path)
        {
            ToolSettings s = new();
            if (!File.Exists(path))
                return s;
            using JsonDocument doc = JsonDocument.Parse(File.ReadAllText(path));
            if (!doc.RootElement.TryGetProperty("settings", out JsonElement list) || list.ValueKind != JsonValueKind.Array)
                throw new InvalidDataException(path + ": no \"settings\" list.");
            for (int i = 0; i < list.GetArrayLength(); i++)
            {
                JsonElement e = list[i];
                string key = e.TryGetProperty("key", out JsonElement k) && k.ValueKind == JsonValueKind.String ? k.GetString()! : "";
                bool text = IsText(key);
                if (!e.TryGetProperty("value", out JsonElement v) || v.ValueKind != (text ? JsonValueKind.String : JsonValueKind.Number))
                    throw new InvalidDataException(path + ": setting " + key + " has no " + (text ? "text" : "number") + " \"value\".");
                try
                {
                    if (text)
                        s.SetText(key, v.GetString()!);
                    else
                        s.Set(key, v.GetDouble());
                }
                catch (ArgumentException ex)
                {
                    throw new InvalidDataException(path + ": " + ex.Message, ex);
                }
            }
            return s;
        }

        /// <summary>
        /// Reads the default file (<see cref="DefaultFile"/>) into <see cref="Current"/>. A broken
        /// file leaves the defaults in place and says why.
        /// </summary>
        /// <returns>
        /// Why the file could not be read, or null.
        /// </returns>
        public static string? LoadDefaultFile()
        {
            try
            {
                Current = Load(DefaultFile);
                return null;
            }
            catch (Exception e) when (e is InvalidDataException or JsonException or IOException or UnauthorizedAccessException)
            {
                Current = new ToolSettings();
                return "The settings file " + DefaultFile + " could not be read, so the defaults are used: " + e.Message;
            }
        }

        /// <summary>
        /// Writes every setting with its value, default and reason.
        /// </summary>
        /// <param name="path">
        /// The file; its folder is made when missing.
        /// </param>
        public void Save(string path)
        {
            string? dir = Path.GetDirectoryName(path);
            if (!string.IsNullOrEmpty(dir))
                Directory.CreateDirectory(dir);
            File.WriteAllText(path, ToJson());
        }

        /// <summary>
        /// The file's text: every setting with its key, value, default, unit and reason.
        /// </summary>
        /// <returns>
        /// The JSON text.
        /// </returns>
        public string ToJson()
        {
            using MemoryStream ms = new();
            using (Utf8JsonWriter w = new(ms, new JsonWriterOptions { Indented = true }))
            {
                w.WriteStartObject();
                w.WriteString("format", "retroschematic-settings");
                w.WriteNumber("formatVersion", 1);
                w.WriteStartArray("settings");
                for (int i = 0; i < s_all.Length; i++)
                {
                    w.WriteStartObject();
                    w.WriteString("key", s_all[i].Key);
                    w.WriteNumber("value", _values[i]);
                    w.WriteNumber("default", s_all[i].Default);
                    w.WriteString("unit", s_all[i].Unit);
                    w.WriteString("reason", s_all[i].Reason);
                    w.WriteEndObject();
                }
                for (int i = 0; i < s_texts.Length; i++)
                {
                    w.WriteStartObject();
                    w.WriteString("key", s_texts[i].Key);
                    w.WriteString("value", _texts[i]);
                    w.WriteString("default", s_texts[i].Default);
                    w.WriteString("unit", "web address");
                    w.WriteString("reason", s_texts[i].Reason);
                    w.WriteEndObject();
                }
                w.WriteEndArray();
                w.WriteEndObject();
            }
            return Encoding.UTF8.GetString(ms.ToArray()) + "\n";
        }

        /// <summary>
        /// The settings that differ from their default, one per line ("key = value (default d)"),
        /// or an empty string when none does.
        /// </summary>
        /// <returns>
        /// The text.
        /// </returns>
        public string Changed()
        {
            StringBuilder sb = new();
            for (int i = 0; i < s_all.Length; i++)
            {
                if (_values[i] != s_all[i].Default)
                    sb.Append(CultureInfo.InvariantCulture, $"{s_all[i].Key} = {_values[i]} (default {s_all[i].Default})\n");
            }
            for (int i = 0; i < s_texts.Length; i++)
            {
                if (!string.Equals(_texts[i], s_texts[i].Default, StringComparison.Ordinal))
                    sb.Append(s_texts[i].Key).Append(" = ").Append(_texts[i]).Append(" (default ").Append(s_texts[i].Default).Append(")\n");
            }
            return sb.ToString();
        }

        private static int IndexOf(string key)
        {
            for (int i = 0; i < s_all.Length; i++)
            {
                if (s_all[i].Key == key)
                    return i;
            }
            throw new ArgumentException("No setting is called " + key + ".", nameof(key));
        }

        private static bool IsText(string key)
        {
            for (int i = 0; i < s_texts.Length; i++)
            {
                if (s_texts[i].Key == key)
                    return true;
            }
            return false;
        }

        private static int TextIndexOf(string key)
        {
            for (int i = 0; i < s_texts.Length; i++)
            {
                if (s_texts[i].Key == key)
                    return i;
            }
            throw new ArgumentException("No text setting is called " + key + ".", nameof(key));
        }
    }

    /// <summary>
    /// One fixed number of the program: its key in the settings file, default, unit and the
    /// reason it exists.
    /// </summary>
    /// <param name="Key">
    /// The key, such as <c>pages.chipsPerPage</c>.
    /// </param>
    /// <param name="Default">
    /// The value the program uses when the file does not set it.
    /// </param>
    /// <param name="Unit">
    /// What the number counts or measures.
    /// </param>
    /// <param name="Reason">
    /// What it does and why, in a sentence or two.
    /// </param>
    public sealed record ToolSetting(string Key, double Default, string Unit, string Reason);

    /// <summary>
    /// One text of the program that may change (a web address): its key in the settings file, its
    /// default and the reason it exists.
    /// </summary>
    /// <param name="Key">
    /// The key, such as <c>catalogue.webAddress</c>.
    /// </param>
    /// <param name="Default">
    /// The text the program uses when the file does not set it.
    /// </param>
    /// <param name="Reason">
    /// What it is for, in a sentence or two.
    /// </param>
    public sealed record ToolTextSetting(string Key, string Default, string Reason);
}
