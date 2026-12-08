//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using System.Text;
using System.Text.Json;

namespace RetroSchematic.Model
{
    /// <summary>
    /// The fixed set of original pages that are never trained on, only measured on
    /// (<c>tools/recognition/data/review-heldout.json</c>). A page is decided the first time it
    /// is seen and the decision is stored; a stored decision is never changed, so every training
    /// round is measured on the same pages.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The rule for a page not decided yet: every page of sheet 2A50 (NORD-10 book page 64, the
    /// recognition test page, never trained on: tools/recognition/README.md) is held out; any
    /// other page is held out when the FNV-1a hash of its key (<c>nord-10/1001-main-arithmetic.rsc#1</c>)
    /// is 0 modulo 10, about one page in ten, spread over the cards without looking at them.
    /// </para>
    /// </remarks>
    public sealed class ReviewHeldOut
    {
        private readonly SortedDictionary<string, bool> _pages = new(StringComparer.Ordinal);

        /// <summary>
        /// The rule, as written into the file.
        /// </summary>
        public const string Rule = "Decided once per page and never changed. Sheet 2A50 (NORD-10 book page 64, the recognition test page) is always held out; any other page is held out when the FNV-1a 32-bit hash of its key (card file inside src/sheets, '#', source number) modulo 10 is 0.";

        /// <summary>
        /// The file the set is kept in, or null for a set kept only in memory.
        /// </summary>
        public string? FileName { get; private set; }

        /// <summary>
        /// Gets the number of pages decided.
        /// </summary>
        public int Count => _pages.Count;

        /// <summary>
        /// Reads the set from a file; a file that is not there gives an empty set that is
        /// written there on <see cref="Save"/>.
        /// </summary>
        /// <param name="file">
        /// The file.
        /// </param>
        /// <returns>
        /// The set.
        /// </returns>
        /// <exception cref="JsonException">
        /// The file is not in the set's form.
        /// </exception>
        public static ReviewHeldOut Load(string file)
        {
            ReviewHeldOut h = new() { FileName = file };
            if (!File.Exists(file))
                return h;
            using JsonDocument d = JsonDocument.Parse(File.ReadAllText(file));
            JsonElement pages = d.RootElement.GetProperty("pages");
            int n = pages.GetArrayLength();
            for (int i = 0; i < n; i++)
                h._pages[pages[i].GetProperty("page").GetString()!] = pages[i].GetProperty("heldOut").GetBoolean();
            return h;
        }

        /// <summary>
        /// The key of a page: the card's key and the source number.
        /// </summary>
        /// <param name="cardKey">
        /// The card file inside the library folder (<see cref="ReviewProgress.KeyOf"/>).
        /// </param>
        /// <param name="source">
        /// The source page, 1 = first.
        /// </param>
        /// <returns>
        /// The key.
        /// </returns>
        public static string PageKey(string cardKey, int source) => cardKey + "#" + source.ToString(System.Globalization.CultureInfo.InvariantCulture);

        /// <summary>
        /// Whether a page is held out; a page not decided yet is decided now by <see cref="Rule"/>
        /// and remembered.
        /// </summary>
        /// <param name="cardKey">
        /// The card file inside the library folder.
        /// </param>
        /// <param name="source">
        /// The source page, 1 = first.
        /// </param>
        /// <param name="sheetId">
        /// The card's sheet number.
        /// </param>
        /// <returns>
        /// True when the page is never to be trained on.
        /// </returns>
        public bool IsHeldOut(string cardKey, int source, string sheetId)
        {
            string key = PageKey(cardKey, source);
            if (_pages.TryGetValue(key, out bool held))
                return held;
            held = sheetId == "2A50" || Fnv(key) % 10 == 0;
            _pages[key] = held;
            return held;
        }

        /// <summary>
        /// Writes the set to <see cref="FileName"/>, pages in key order.
        /// </summary>
        public void Save()
        {
            if (FileName == null)
                return;
            StringBuilder sb = new();
            sb.Append("{\n  \"rule\": ").Append(JsonSerializer.Serialize(Rule, ReviewJsonContext.Default.String)).Append(",\n  \"pages\": [\n");
            int i = 0;
            // a SortedDictionary cannot be indexed; the loop keeps the key order
            foreach (KeyValuePair<string, bool> p in _pages)
            {
                sb.Append(i++ > 0 ? ",\n" : "").Append("    { \"page\": ").Append(JsonSerializer.Serialize(p.Key, ReviewJsonContext.Default.String)).Append(", \"heldOut\": ").Append(p.Value ? "true" : "false").Append(" }");
            }
            sb.Append("\n  ]\n}\n");
            Directory.CreateDirectory(Path.GetDirectoryName(Path.GetFullPath(FileName))!);
            File.WriteAllText(FileName, sb.ToString());
        }

        // FNV-1a, 32 bits, over the UTF-8 bytes of the key
        private static uint Fnv(string key)
        {
            byte[] b = Encoding.UTF8.GetBytes(key);
            uint h = 2166136261;
            for (int i = 0; i < b.Length; i++)
            {
                h ^= b[i];
                h *= 16777619;
            }
            return h;
        }
    }
}
