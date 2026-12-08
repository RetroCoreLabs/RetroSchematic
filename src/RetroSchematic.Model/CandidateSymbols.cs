//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using System.Text.Json;

namespace RetroSchematic.Model
{
    /// <summary>
    /// The candidate symbols: symbols seen on a drawing that are not in ND's symbol manual and are
    /// not approved yet (<c>catalog/candidates/</c>, docs/ADDING-A-SYMBOL.md).
    /// </summary>
    /// <remarks>
    /// Until a candidate moves into <c>catalog/symbols/</c>, the chip type it names is a guess, so a
    /// part of that type, and its pins on the signals, may be <c>inferred</c> or <c>open</c> but
    /// never <c>read</c>; <see cref="SheetCheck.Run"/> reports each one that is.
    /// </remarks>
    public static class CandidateSymbols
    {
        /// <summary>
        /// The folder name under the catalogue folder.
        /// </summary>
        public const string FolderName = "candidates";

        /// <summary>
        /// The chip types the candidate files name (their <c>chipType</c>).
        /// </summary>
        /// <param name="catalogFolder">
        /// The catalogue folder (the one holding <c>chips/</c> and <c>candidates/</c>).
        /// </param>
        /// <returns>
        /// The types; empty when there is no candidates folder.
        /// </returns>
        /// <exception cref="InvalidDataException">
        /// A candidate file has no <c>chipType</c>.
        /// </exception>
        public static HashSet<string> ChipTypes(string catalogFolder)
        {
            HashSet<string> types = new(StringComparer.Ordinal);
            string folder = Path.Combine(catalogFolder, FolderName);
            if (!Directory.Exists(folder))
                return types;
            string[] files = Directory.GetFiles(folder, "*.json");
            for (int i = 0; i < files.Length; i++)
            {
                using JsonDocument doc = JsonDocument.Parse(File.ReadAllText(files[i]));
                if (!doc.RootElement.TryGetProperty("chipType", out JsonElement t) || t.ValueKind != JsonValueKind.String || string.IsNullOrWhiteSpace(t.GetString()))
                    throw new InvalidDataException("Candidate symbol " + Path.GetFileName(files[i]) + " has no chipType.");
                types.Add(t.GetString()!);
            }
            return types;
        }
    }
}
