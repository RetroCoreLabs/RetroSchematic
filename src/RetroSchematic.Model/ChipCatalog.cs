//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Text.Json;

namespace RetroSchematic.Model
{
    /// <summary>
    /// One pin of a chip as its catalogue file lists it.
    /// </summary>
    public sealed class ChipPin
    {
        /// <summary>
        /// The pin number on the package.
        /// </summary>
        public int Number { get; set; }

        /// <summary>
        /// The datasheet's name for the pin without its bar (1A, GND, 1Q). Whether the datasheet
        /// draws a bar over it is <see cref="Inverted"/>.
        /// </summary>
        public string Name { get; set; } = "";

        /// <summary>
        /// True when the datasheet draws the name with a bar (an active-low or inverted pin: the
        /// 7474's Q-bar is <c>Name</c> "1Q" with <c>Inverted</c> true). Shown in the chosen name
        /// style (/1Q, ~1Q or 1Q with a small 0).
        /// </summary>
        public bool Inverted { get; set; }

        /// <summary>
        /// The end of the name the datasheet draws a bar over when the bar covers only part of
        /// it (<c>barOver</c> in the chip file): "LOAD" for the 74165's SHIFT/LOAD, where low
        /// loads and high shifts. Empty when the bar covers the whole name or there is none. The
        /// name in formulas stays the plain name; only what is shown changes.
        /// </summary>
        public string BarOver { get; set; } = "";

        /// <summary>
        /// The name as formulas and the other fields of a chip file write it: <c>/NAME</c> for an
        /// inverted pin, else the name (FORMAT.md, Pins).
        /// </summary>
        public string Key => KeyOf(Name, Inverted);

        /// <summary>
        /// The pin's role from catalog/chips/FORMAT.md (input, output, power, ground, clock, ...).
        /// </summary>
        public string Role { get; set; } = "";

        /// <summary>
        /// For an output: "totem-pole", "open-collector", "open-collector-high-voltage",
        /// "open-collector-pull-up" (an open collector with a pull-up resistor inside the chip) or
        /// "three-state"; empty when the file does not say or the pin is not an output.
        /// </summary>
        public string OutputType { get; set; } = "";

        /// <summary>
        /// What the pin does, in the words of the datasheet named in the chip file's sources
        /// (the pin's <c>text</c> field); empty when the file has none, and then nothing is shown.
        /// </summary>
        public string Text { get; set; } = "";

        /// <summary>
        /// The key of a pin name: <c>/NAME</c> when inverted, else the name.
        /// </summary>
        /// <param name="name">
        /// The name without its bar.
        /// </param>
        /// <param name="inverted">
        /// True when the datasheet draws a bar over it.
        /// </param>
        /// <returns>
        /// The key.
        /// </returns>
        public static string KeyOf(string name, bool inverted) => inverted ? "/" + name : name;
    }

    /// <summary>
    /// What the editor needs from one chip file: its pins, and the simple gates its formulas
    /// describe.
    /// </summary>
    public sealed class ChipInfo
    {
        /// <summary>
        /// The chip type (7400).
        /// </summary>
        public string Id { get; set; } = "";

        /// <summary>
        /// The datasheet title.
        /// </summary>
        public string Title { get; set; } = "";

        /// <summary>
        /// The case (DIP-16); empty when the file names none.
        /// </summary>
        public string Package { get; set; } = "";

        /// <summary>
        /// Every pin, in the order the file lists them.
        /// </summary>
        public List<ChipPin> Pins { get; } = new();

        /// <summary>
        /// The gates made from the file's formulas (see <see cref="ChipCatalog.GateFromFormula"/>).
        /// Id and Part are left empty; the editor fills them when the chip is placed.
        /// </summary>
        public List<Gate> Gates { get; } = new();

        /// <summary>
        /// The formulas as written in the file, one per output.
        /// </summary>
        public List<string> Formulas { get; } = new();

        /// <summary>
        /// The file the chip was read from when it is not the type's own: a 74ALS240 with no file
        /// of its own is read from 74240 (same pins and logic, other timing). Null for its own file.
        /// </summary>
        public string? ReadFrom { get; set; }

        /// <summary>
        /// True when the file's timing entries are not this type's own: a family part (74LS00)
        /// read from another family's file (7400.json, the SN7400's figures) whose sources do not
        /// name this very part. The simulator then does not use those delays (BUGS.md B25).
        /// </summary>
        public bool DelaysNotOwn { get; set; }

        /// <summary>
        /// The revision letter picked by the drawing's exact type (<c>A</c> for a 74LS74A read from
        /// 74LS74.json's revision A set), or null for the file's default set (catalog/chips/FORMAT.md,
        /// Revisions).
        /// </summary>
        public string? Revision { get; set; }

        /// <summary>
        /// The case the pins are numbered for, when the type as written names one of the file's
        /// other cases by the maker's letter (<c>P</c> for a 75361P: the 8-pin case of
        /// 75361.json); null for the file's main case (catalog/chips/FORMAT.md, Cases).
        /// </summary>
        public string? Case { get; set; }

        /// <summary>
        /// The other cases the chip's file lists, each a type of its own to write on a card (the
        /// file's id followed by the case's letter); empty for a chip with one case.
        /// </summary>
        public List<ChipCase> Cases { get; } = new();

        /// <summary>
        /// The structured behaviour (the file's <c>behaviour</c> object), or null when the file
        /// has none.
        /// </summary>
        public ChipBehaviour? Behaviour { get; set; }
    }

    /// <summary>
    /// Reads chip files from the catalogue folder (the one holding <c>chips/</c>).
    /// </summary>
    public sealed class ChipCatalog
    {
        private readonly Dictionary<string, ChipInfo?> _cache = new(StringComparer.Ordinal);

        // other name -> the id of the chip file that answers to it (the files' alsoNamed lists),
        // read from the folder at the first lookup that needs it
        private Dictionary<string, string>? _alsoNamed;

        /// <summary>
        /// Opens a catalogue folder.
        /// </summary>
        /// <param name="folder">
        /// The catalogue folder, the one holding <c>chips/</c>.
        /// </param>
        public ChipCatalog(string folder)
        {
            Folder = folder;
        }

        /// <summary>
        /// The catalogue folder.
        /// </summary>
        public string Folder { get; }

        /// <summary>
        /// Walks up from a file or folder to the first folder that holds <c>catalog/chips</c>, and
        /// returns that <c>catalog</c> folder, or null when there is none.
        /// </summary>
        /// <param name="start">
        /// A file or folder to start from.
        /// </param>
        /// <returns>
        /// The catalogue folder, or null.
        /// </returns>
        public static string? Find(string start)
        {
            string? dir = Directory.Exists(start) ? Path.GetFullPath(start) : Path.GetDirectoryName(Path.GetFullPath(start));
            while (dir != null)
            {
                string candidate = Path.Combine(dir, "catalog");
                if (Directory.Exists(Path.Combine(candidate, "chips")))
                    return candidate;
                dir = Path.GetDirectoryName(dir);
            }
            return null;
        }

        /// <summary>
        /// The catalogue to use for a sheet: the one found by walking up from the sheet, else the
        /// one found by walking up from the running program's folder.
        /// </summary>
        /// <remarks>
        /// <para>
        /// The lookup order, and why:
        /// </para>
        /// 1. Up from the sheet: a sheet inside a checkout of the repository (or inside the
        /// unpacked download, under <c>sheets/</c>) uses the <c>catalog</c> folder beside it, so a
        /// newer catalogue copied there wins.
        /// 2. Up from the program's folder (<see cref="AppContext.BaseDirectory"/>): a sheet kept
        /// anywhere else - the user's own folder - still gets the catalogue that ships beside the
        /// program in the download. Before this fallback the command-line tool and the window's
        /// File, Open drew such a sheet with no chip files at all (found 24 November 2026 while
        /// writing the release workflow).
        /// </remarks>
        /// <param name="sheetPath">
        /// The sheet file, or null for a sheet not saved yet.
        /// </param>
        /// <returns>
        /// The catalogue folder, or null when neither place has one.
        /// </returns>
        public static string? FindForSheet(string? sheetPath)
            => (sheetPath == null ? null : Find(sheetPath)) ?? Find(AppContext.BaseDirectory);

        /// <summary>
        /// The chip types that have a file, sorted by name, and for a file that lists several
        /// cases each other case as a type of its own: the file's name followed by the case's
        /// letter (75361P beside 75361), the name a card writes to get that case's pin numbers.
        /// </summary>
        /// <returns>
        /// The chip types, such as 7400.
        /// </returns>
        public List<string> Types()
        {
            List<string> result = new();
            string dir = Path.Combine(Folder, "chips");
            if (!Directory.Exists(dir))
                return result;
            string[] files = Directory.GetFiles(dir, "*.json");
            for (int i = 0; i < files.Length; i++)
            {
                string name = Path.GetFileNameWithoutExtension(files[i]);
                result.Add(name);
                // few files list cases: the text is looked at before it is parsed
                string json = File.ReadAllText(files[i]);
                if (!json.Contains("\"cases\"", StringComparison.Ordinal))
                    continue;
                using JsonDocument doc = JsonDocument.Parse(json);
                List<ChipCase> cases = ChipCases.Read(doc.RootElement);
                for (int c = 0; c < cases.Count; c++)
                {
                    if (!result.Contains(name + cases[c].Name))
                        result.Add(name + cases[c].Name);
                }
            }
            result.Sort(StringComparer.Ordinal);
            return result;
        }

        /// <summary>
        /// The chip file for a type, or null when the catalogue has none (or the file lists no pins:
        /// a chip with no datasheet found).
        /// </summary>
        /// <param name="type">
        /// The chip type, such as 7400.
        /// </param>
        /// <returns>
        /// The chip, or null.
        /// </returns>
        public ChipInfo? Get(string type)
        {
            if (_cache.TryGetValue(type, out ChipInfo? cached))
                return cached;
            ChipInfo? info = null;
            PassiveKind kind = PassiveParts.KindOf(type);
            if (kind != PassiveKind.None)
            {
                // a passive part: its pins come from the type (PassiveParts), its title from the
                // kind's file in catalog/passives/ when there is one
                info = new ChipInfo { Id = type, Title = PassiveTitle(kind) };
                info.Pins.AddRange(PassiveParts.Pins(type));
                _cache[type] = info;
                return info;
            }
            info = Resolve(type);
            // the name as the drawing writes it may carry a maker's prefix, a package suffix or a
            // slash (SN74LS00N, VP12/12); the exact name was tried first and wins (FORMAT.md, Names)
            if (info == null)
            {
                // a form made by dropping a package suffix carries that suffix: when the file
                // found lists a case of that name (75361P -> 75361.json, case P), the pins are
                // that case's (FORMAT.md, Cases)
                List<(string Form, string? Suffix)> forms = Forms(type);
                for (int i = 0; i < forms.Count && info == null; i++)
                {
                    info = Resolve(forms[i].Form, forms[i].Suffix);
                    if (info != null)
                        info.ReadFrom ??= forms[i].Form;
                }
            }
            _cache[type] = info;
            return info;
        }

        /// <summary>
        /// The other names a drawing's type is looked up under when no file has the exact name, in
        /// the order they are tried: the part before a slash (VP12/12 -> VP12), then each of those
        /// without a maker's prefix (<see cref="MakerPrefixes"/>), without a package suffix
        /// (<see cref="PackageSuffixes"/>), and without both. Each of those is also tried with its
        /// dashes taken out (DC10-35T -> DC1035T), after the forms with the dashes.
        /// </summary>
        /// <param name="type">
        /// The type as the drawing writes it.
        /// </param>
        /// <returns>
        /// The names to try, without the exact name itself.
        /// </returns>
        public static List<string> NameForms(string type)
        {
            List<(string Form, string? Suffix)> forms = Forms(type);
            List<string> names = new();
            for (int i = 0; i < forms.Count; i++)
                names.Add(forms[i].Form);
            return names;
        }

        // NameForms, each form with the package suffix that was dropped to make it (null when
        // none was): the suffix is the maker's letter for the case, which picks a case of a
        // chip file that lists several (ChipCases)
        private static List<(string Form, string? Suffix)> Forms(string type)
        {
            List<string> bases = new() { type };
            int slash = type.IndexOf('/');
            if (slash > 0)
                bases.Add(type.Substring(0, slash));
            // a delay line's maker writes a dash (DC10-35T) that the file name leaves out (DC1035T)
            int baseCount = bases.Count;
            for (int b = 0; b < baseCount; b++)
            {
                if (bases[b].IndexOf('-') >= 0)
                {
                    string noDash = bases[b].Replace("-", "");
                    if (!bases.Contains(noDash))
                        bases.Add(noDash);
                }
            }
            List<(string Form, string? Suffix)> result = new();
            for (int b = 0; b < bases.Count; b++)
            {
                string n = bases[b];
                if (b > 0)
                    AddOnce(result, n, null);
                string? noPrefix = WithoutPrefix(n);
                string? noSuffix = WithoutSuffix(n, out string? suffix);
                if (noPrefix != null)
                    AddOnce(result, noPrefix, null);
                if (noSuffix != null)
                    AddOnce(result, noSuffix, suffix);
                string? bothSuffix = null;
                string? both = noPrefix == null ? null : WithoutSuffix(noPrefix, out bothSuffix);
                if (both != null)
                    AddOnce(result, both, bothSuffix);
            }
            return result;
        }

        /// <summary>
        /// The maker prefixes dropped from the front of a type when a digit follows them (owner's
        /// list, 2026-11-29): DM (National), SN (Texas Instruments), MC (Motorola), N (Signetics).
        /// </summary>
        public static readonly string[] MakerPrefixes = { "SN", "DM", "MC", "N" };

        /// <summary>
        /// The package suffixes dropped from the end of a type when a digit or a revision letter
        /// comes before them: N, J, W, D (TI and National plastic, ceramic, flat and small-outline
        /// packages), P, L and CP (Motorola plastic and ceramic).
        /// </summary>
        public static readonly string[] PackageSuffixes = { "CP", "N", "J", "W", "D", "P", "L" };

        private static void AddOnce(List<(string Form, string? Suffix)> list, string name, string? suffix)
        {
            if (name.Length == 0)
                return;
            for (int i = 0; i < list.Count; i++)
            {
                if (list[i].Form == name)
                    return;
            }
            list.Add((name, suffix));
        }

        private static string? WithoutPrefix(string type)
        {
            for (int i = 0; i < MakerPrefixes.Length; i++)
            {
                string p = MakerPrefixes[i];
                if (type.Length > p.Length && type.StartsWith(p, StringComparison.Ordinal) && char.IsAsciiDigit(type[p.Length]))
                    return type.Substring(p.Length);
            }
            return null;
        }

        private static string? WithoutSuffix(string type, out string? suffix)
        {
            suffix = null;
            for (int i = 0; i < PackageSuffixes.Length; i++)
            {
                string s = PackageSuffixes[i];
                int rest = type.Length - s.Length;
                if (rest < 2 || !type.EndsWith(s, StringComparison.Ordinal))
                    continue;
                // a digit before the suffix (7400N), or a revision letter after a digit (74LS74AN)
                char c = type[rest - 1];
                if (char.IsAsciiDigit(c) || (char.IsAsciiLetterUpper(c) && rest >= 2 && char.IsAsciiDigit(type[rest - 2])))
                {
                    suffix = s;
                    return type.Substring(0, rest);
                }
            }
            return null;
        }

        // the file for one exact name: its own, a revision set, the plain or the Schottky file
        // The other names the chip files answer to, from their alsoNamed lists. A name that is
        // also a file's own name is left out: the exact file always wins
        private Dictionary<string, string> AlsoNamed()
        {
            if (_alsoNamed != null)
                return _alsoNamed;
            Dictionary<string, string> found = new(StringComparer.Ordinal);
            string dir = Path.Combine(Folder, "chips");
            if (Directory.Exists(dir))
            {
                string[] files = Directory.GetFiles(dir, "*.json");
                Array.Sort(files, StringComparer.Ordinal);
                for (int i = 0; i < files.Length; i++)
                {
                    // few files have other names: the text is looked at before it is parsed
                    string json = File.ReadAllText(files[i]);
                    if (!json.Contains("\"alsoNamed\"", StringComparison.Ordinal))
                        continue;
                    using JsonDocument doc = JsonDocument.Parse(json);
                    if (!doc.RootElement.TryGetProperty("alsoNamed", out JsonElement list) || list.ValueKind != JsonValueKind.Array)
                        continue;
                    string id = Path.GetFileNameWithoutExtension(files[i]);
                    for (int k = 0; k < list.GetArrayLength(); k++)
                    {
                        string name = list[k].TryGetProperty("name", out JsonElement n) && n.ValueKind == JsonValueKind.String ? n.GetString() ?? "" : "";
                        if (name.Length > 0 && !File.Exists(Path.Combine(dir, name + ".json")))
                            found.TryAdd(name, id);
                    }
                }
            }
            _alsoNamed = found;
            return found;
        }

        // caseName: the package suffix dropped from the written type to get this name, or null;
        // a file that lists a case of that name is read as that case
        private ChipInfo? Resolve(string type, string? caseName = null)
        {
            ChipInfo? info = null;
            string path = Path.Combine(Folder, "chips", type + ".json");
            // a type with a path character in it is not a chip name; never read outside the folder
            if (type.Length > 0 && type.IndexOfAny(Path.GetInvalidFileNameChars()) < 0 && File.Exists(path))
                info = ParseAs(File.ReadAllText(path), caseName);
            // no file of that name: a file that lists the name in its alsoNamed (a maker's or a
            // drawing's other name for the same chip: MSD047 on card 1029 is the 7447; FORMAT.md,
            // Names). ReadFrom says which file it is
            if (info == null && AlsoNamed().TryGetValue(type, out string? other))
            {
                info = ParseAs(File.ReadAllText(Path.Combine(Folder, "chips", other + ".json")), caseName);
                if (info != null)
                    info.ReadFrom = other;
            }
            // a revision of a part (74LS74A) with no file of its own: the part's file (74LS74.json)
            // when its revisions list names this exact type; the revision's set then gives the
            // timing, limits, electrical figures and sources that differ (FORMAT.md, Revisions)
            if (info == null)
            {
                (string Base, string Letter)? rev = RevisionOf(type);
                if (rev.HasValue)
                {
                    string basePath = Path.Combine(Folder, "chips", rev.Value.Base + ".json");
                    if (File.Exists(basePath))
                    {
                        string json = File.ReadAllText(basePath);
                        string? letter = RevisionNamed(json, type);
                        if (letter != null)
                        {
                            info = ParseAs(json, caseName);
                            if (info != null)
                            {
                                info.ReadFrom = rev.Value.Base;
                                info.Revision = letter;
                            }
                        }
                    }
                }
            }
            // a 74 family part with no file of its own (74ALS240, 74HCT04) has the pins and logic of the
            // plain type (74240, 7404); its timing is not the same, so ReadFrom says which file it is
            string? plain = info == null ? PlainType(type) : null;
            if (plain != null)
            {
                string plainPath = Path.Combine(Folder, "chips", plain + ".json");
                if (File.Exists(plainPath))
                {
                    string json = File.ReadAllText(plainPath);
                    info = ParseAs(json, caseName);
                    if (info != null)
                    {
                        info.ReadFrom = plain;
                        // the delays are this part's only when the file was read from it
                        info.DelaysNotOwn = !NamesPart(json, type);
                    }
                }
            }
            // no plain file either: the Schottky file of the same number has the same pins (74LS112
            // and 74F112 read 74S112.json). This is the rule tools/card-readings.py checked the
            // card readings with; ReadFrom again says which file the pins come from
            string? schottky = info == null ? SchottkyType(type) : null;
            if (schottky != null)
            {
                string schottkyPath = Path.Combine(Folder, "chips", schottky + ".json");
                if (File.Exists(schottkyPath))
                {
                    string json = File.ReadAllText(schottkyPath);
                    info = ParseAs(json, caseName);
                    if (info != null)
                    {
                        info.ReadFrom = schottky;
                        info.DelaysNotOwn = !NamesPart(json, type);
                    }
                }
            }
            // a maker's prefix (DM8160 -> 8160.json) is dropped by NameForms in Get, the owner's
            // fixed list (2026-11-29); before, only DM was dropped and only when the file named
            // that very part in a familyUsed
            return info;
        }

        /// <summary>
        /// True when a source of the file has a <c>familyUsed</c> that is exactly this part, read
        /// without the maker's letters in front of the 74 and without words after it:
        /// <c>SN74LS11</c> and <c>SN74LS245 (J, N)</c> name 74LS11 and 74LS245. A revision letter is
        /// not dropped: <c>SN74LS125A</c> does not name 74LS125.
        /// </summary>
        /// <param name="json">
        /// The chip file's text.
        /// </param>
        /// <param name="type">
        /// The part type, such as 74LS11.
        /// </param>
        /// <returns>
        /// True when the file names that part.
        /// </returns>
        public static bool NamesPart(string json, string type)
        {
            using System.Text.Json.JsonDocument doc = System.Text.Json.JsonDocument.Parse(json);
            if (!doc.RootElement.TryGetProperty("sources", out System.Text.Json.JsonElement s) || s.ValueKind != System.Text.Json.JsonValueKind.Array)
                return false;
            for (int i = 0; i < s.GetArrayLength(); i++)
            {
                if (!s[i].TryGetProperty("familyUsed", out System.Text.Json.JsonElement f) || f.ValueKind != System.Text.Json.JsonValueKind.String)
                    continue;
                string name = f.GetString() ?? "";
                int start = name.IndexOf("74", StringComparison.Ordinal);
                if (start < 0)
                    continue;
                // only maker letters may come before the 74 (SN, DM)
                bool letters = true;
                for (int k = 0; k < start; k++)
                    letters &= char.IsAsciiLetterUpper(name[k]);
                if (!letters)
                    continue;
                int end = start;
                while (end < name.Length && name[end] != ' ' && name[end] != '(')
                    end++;
                if (string.Equals(name.Substring(start, end - start), type, StringComparison.Ordinal))
                    return true;
            }
            return false;
        }

        /// <summary>
        /// Splits a type into the part and its revision letter: 74LS74A -> (74LS74, A), 75176B ->
        /// (75176, B). Only one upper-case letter after a digit counts. Null for anything else.
        /// </summary>
        /// <param name="type">
        /// The chip type as the drawing writes it.
        /// </param>
        /// <returns>
        /// The part and the letter, or null.
        /// </returns>
        public static (string Base, string Letter)? RevisionOf(string type)
        {
            int n = type.Length;
            if (n < 3 || !char.IsAsciiLetterUpper(type[n - 1]) || !char.IsAsciiDigit(type[n - 2]))
                return null;
            return (type.Substring(0, n - 1), type.Substring(n - 1));
        }

        /// <summary>
        /// The revision letter of the set in the file's <c>revisions</c> list whose <c>part</c> is
        /// exactly this type, or null when none is.
        /// </summary>
        /// <param name="json">
        /// The chip file's text.
        /// </param>
        /// <param name="type">
        /// The exact type, such as 74LS74A.
        /// </param>
        /// <returns>
        /// The letter, or null.
        /// </returns>
        public static string? RevisionNamed(string json, string type)
        {
            using JsonDocument doc = JsonDocument.Parse(json);
            JsonElement? set = RevisionSet(doc.RootElement, type, byPart: true);
            return set.HasValue && set.Value.TryGetProperty("revision", out JsonElement r) && r.ValueKind == JsonValueKind.String ? r.GetString() : null;
        }

        /// <summary>
        /// The set of the file's <c>revisions</c> list for a revision letter (or, with
        /// <paramref name="byPart"/>, for a part name), or null when the file has none.
        /// </summary>
        /// <param name="root">
        /// The chip file's root object.
        /// </param>
        /// <param name="key">
        /// The revision letter, or the part name.
        /// </param>
        /// <param name="byPart">
        /// True to match the set's <c>part</c>, false to match its <c>revision</c>.
        /// </param>
        /// <returns>
        /// The set, or null.
        /// </returns>
        public static JsonElement? RevisionSet(JsonElement root, string key, bool byPart)
        {
            if (!root.TryGetProperty("revisions", out JsonElement list) || list.ValueKind != JsonValueKind.Array)
                return null;
            string field = byPart ? "part" : "revision";
            for (int i = 0; i < list.GetArrayLength(); i++)
            {
                if (list[i].TryGetProperty(field, out JsonElement v) && v.ValueKind == JsonValueKind.String && v.GetString() == key)
                    return list[i];
            }
            return null;
        }

        /// <summary>
        /// The plain 74 type of a family part: 74LS240 -> 74240, 74F04 -> 7404, 74ALS00 -> 7400.
        /// Null for anything else (a plain type, or not a 74 part).
        /// </summary>
        /// <param name="type">
        /// The chip type.
        /// </param>
        /// <returns>
        /// The plain type, or null.
        /// </returns>
        public static string? PlainType(string type)
        {
            if (!type.StartsWith("74", StringComparison.Ordinal))
                return null;
            int i = 2;
            while (i < type.Length && char.IsAsciiLetterUpper(type[i]))
                i++;
            if (i == 2 || i == type.Length)
                return null;
            string family = type.Substring(2, i - 2);
            if (!IsFamily(family))
                return null;
            for (int k = i; k < type.Length; k++)
            {
                if (!char.IsAsciiDigit(type[k]))
                    return null;
            }
            return "74" + type.Substring(i);
        }

        /// <summary>
        /// The Schottky 74 type of the same number: 74LS112 -> 74S112, 74F112 -> 74S112, and the
        /// plain 74112 -> 74S112. Null for a 74S part itself and for anything that is not a 74 part.
        /// Same pins, other timing: used only when neither the type nor its plain type has a file.
        /// </summary>
        /// <param name="type">
        /// The chip type.
        /// </param>
        /// <returns>
        /// The Schottky type, or null.
        /// </returns>
        public static string? SchottkyType(string type)
        {
            if (!type.StartsWith("74", StringComparison.Ordinal))
                return null;
            int i = 2;
            while (i < type.Length && char.IsAsciiLetterUpper(type[i]))
                i++;
            if (i == type.Length)
                return null;
            string family = type.Substring(2, i - 2);
            if (family == "S" || (family.Length > 0 && !IsFamily(family)))
                return null;
            for (int k = i; k < type.Length; k++)
            {
                if (!char.IsAsciiDigit(type[k]))
                    return null;
            }
            return "74S" + type.Substring(i);
        }

        /// <summary>
        /// The title of a passive kind from its <c>catalog/passives/</c> file, else the kind in
        /// words.
        /// </summary>
        /// <param name="kind">
        /// The kind.
        /// </param>
        /// <returns>
        /// The title.
        /// </returns>
        public string PassiveTitle(PassiveKind kind)
        {
            string path = Path.Combine(Folder, "passives", PassiveParts.CatalogueId(kind) + ".json");
            if (File.Exists(path))
            {
                using JsonDocument doc = JsonDocument.Parse(File.ReadAllText(path));
                if (doc.RootElement.TryGetProperty("title", out JsonElement t) && t.ValueKind == JsonValueKind.String)
                    return t.GetString()!;
            }
            return PassiveParts.KindText(kind);
        }

        /// <summary>
        /// Reads a chip file's text.
        /// </summary>
        /// <param name="json">
        /// The chip file's text.
        /// </param>
        /// <returns>
        /// The chip, or null when it lists no pins.
        /// </returns>
        public static ChipInfo? Parse(string json)
        {
            using JsonDocument doc = JsonDocument.Parse(json);
            JsonElement root = doc.RootElement;
            if (!root.TryGetProperty("pins", out JsonElement pins) || pins.ValueKind != JsonValueKind.Array)
                return null;
            ChipInfo info = new()
            {
                Id = root.TryGetProperty("id", out JsonElement id) ? id.GetString() ?? "" : "",
                Title = root.TryGetProperty("title", out JsonElement title) ? title.GetString() ?? "" : "",
                Package = root.TryGetProperty("package", out JsonElement package) && package.ValueKind == JsonValueKind.String ? package.GetString() ?? "" : "",
            };
            for (int i = 0; i < pins.GetArrayLength(); i++)
            {
                JsonElement p = pins[i];
                info.Pins.Add(new ChipPin
                {
                    Number = p.GetProperty("pin").GetInt32(),
                    Name = p.TryGetProperty("name", out JsonElement n) ? n.GetString() ?? "" : "",
                    Inverted = p.TryGetProperty("inverted", out JsonElement inv) && inv.ValueKind == JsonValueKind.True,
                    BarOver = p.TryGetProperty("barOver", out JsonElement bo) && bo.ValueKind == JsonValueKind.String ? bo.GetString() ?? "" : "",
                    Role = p.TryGetProperty("role", out JsonElement r) ? r.GetString() ?? "" : "",
                    OutputType = p.TryGetProperty("outputType", out JsonElement ot) ? ot.GetString() ?? "" : "",
                    Text = p.TryGetProperty("text", out JsonElement tx) && tx.ValueKind == JsonValueKind.String ? tx.GetString() ?? "" : "",
                });
            }
            if (root.TryGetProperty("functions", out JsonElement fs) && fs.ValueKind == JsonValueKind.Array)
            {
                for (int i = 0; i < fs.GetArrayLength(); i++)
                {
                    JsonElement f = fs[i];
                    if (!f.TryGetProperty("formula", out JsonElement formula) || formula.ValueKind != JsonValueKind.String)
                        continue;
                    string text = formula.GetString()!;
                    info.Formulas.Add(text);
                    string output = f.TryGetProperty("output", out JsonElement o) && o.ValueKind == JsonValueKind.String ? o.GetString()! : "";
                    // a delay line tap is not a gate: the chip is drawn with its pins listed
                    if (IsPassiveOutput(output, info.Pins))
                        continue;
                    Gate? g = GateFromFormula(text, output, info.Pins);
                    if (g != null)
                        info.Gates.Add(g);
                }
            }
            if (root.TryGetProperty("behaviour", out JsonElement be) && be.ValueKind == JsonValueKind.Object)
                info.Behaviour = ChipBehaviour.Parse(be);
            // the case this text was made for (ChipCases.Apply writes it), and the cases listed
            if (root.TryGetProperty("case", out JsonElement madeFor) && madeFor.ValueKind == JsonValueKind.String)
                info.Case = madeFor.GetString();
            info.Cases.AddRange(ChipCases.Read(root));
            return info;
        }

        /// <summary>
        /// Makes a gate from one formula when it is a plain gate of named input pins:
        /// <c>NOT(A AND B ...)</c> is NAND, <c>NOT(A OR B ...)</c> is NOR, <c>NOT A</c> is an
        /// inverter, <c>A AND B</c> is AND, <c>A OR B</c> is OR and a lone pin name is a buffer.
        /// Anything else (XOR, a flip-flop's stored state, a counter) gives no gate: the chip is then
        /// drawn with its pins listed instead of a gate symbol, never as a made-up gate.
        /// </summary>
        /// <param name="formula">
        /// The formula, such as <c>1Y = NOT(1A AND 1B)</c>.
        /// </param>
        /// <param name="output">
        /// The file's output field: one pin number. A list of pins gives no gate.
        /// </param>
        /// <param name="pins">
        /// The chip's pins, to turn names into numbers.
        /// </param>
        /// <returns>
        /// The gate, or null when the formula is not a plain gate.
        /// </returns>
        public static Gate? GateFromFormula(string formula, string output, List<ChipPin> pins)
        {
            if (!int.TryParse(output, NumberStyles.None, CultureInfo.InvariantCulture, out int outPin))
                return null;
            int eq = formula.IndexOf('=');
            if (eq < 0)
                return null;
            string rhs = formula.Substring(eq + 1).Trim();
            bool inverted = false;
            if (rhs.StartsWith("NOT(", StringComparison.Ordinal) && rhs.EndsWith(')'))
            {
                inverted = true;
                rhs = rhs.Substring(4, rhs.Length - 5).Trim();
            }
            else if (rhs.StartsWith("NOT ", StringComparison.Ordinal))
            {
                inverted = true;
                rhs = rhs.Substring(4).Trim();
            }

            string[] words = rhs.Split(' ', StringSplitOptions.RemoveEmptyEntries);
            // names at even places, one operator word between them, the same one every time
            string op = words.Length > 1 ? words[1] : "";
            if (words.Length % 2 == 0 || (op.Length > 0 && op != "AND" && op != "OR"))
                return null;
            Gate g = new() { Output = outPin, Confidence = Confidence.Read };
            for (int i = 0; i < words.Length; i++)
            {
                if ((i & 1) == 1)
                {
                    if (words[i] != op)
                        return null;
                    continue;
                }
                int number = PinNumber(pins, words[i]);
                if (number < 0)
                    return null;
                g.Inputs.Add(number);
            }
            if (words.Length == 1)
                g.Kind = inverted ? GateKind.Not : GateKind.Buffer;
            else if (op == "AND")
                g.Kind = inverted ? GateKind.Nand : GateKind.And;
            else
                g.Kind = inverted ? GateKind.Nor : GateKind.Or;
            return g;
        }

        // the 74 logic families whose parts share the pins of the plain type (PCT included, as in
        // tools/card-readings.py)
        private static bool IsFamily(string family)
            => family == "LS" || family == "S" || family == "F" || family == "ALS" || family == "AS" || family == "L"
                || family == "H" || family == "HC" || family == "HCT" || family == "PCT";

        // The file as the case the written type names, or as it is when the type names none
        // or the file lists no such case (a 7400N is the 7400 file's main case)
        private static ChipInfo? ParseAs(string json, string? caseName)
        {
            string? asCase = caseName == null ? null : ChipCases.Apply(json, caseName);
            return Parse(asCase ?? json);
        }

        private static bool IsPassiveOutput(string output, List<ChipPin> pins)
        {
            if (!int.TryParse(output, NumberStyles.None, CultureInfo.InvariantCulture, out int number))
                return false;
            for (int i = 0; i < pins.Count; i++)
            {
                if (pins[i].Number == number && pins[i].OutputType == "passive")
                    return true;
            }
            return false;
        }

        private static int PinNumber(List<ChipPin> pins, string name)
        {
            for (int i = 0; i < pins.Count; i++)
            {
                if (pins[i].Key == name && (pins[i].Role == "input" || pins[i].Role == "clock" || pins[i].Role == "enable"))
                    return pins[i].Number;
            }
            return -1;
        }
    }
}
