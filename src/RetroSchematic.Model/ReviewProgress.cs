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
    /// The box review counts of one card file (docs/manual-verify.md).
    /// </summary>
    public sealed class ReviewCardCount
    {
        /// <summary>
        /// The card file, full path.
        /// </summary>
        public string File { get; set; } = "";

        /// <summary>
        /// The card file's path inside the library folder, with forward slashes (<c>nord-10/1001-main-arithmetic.rsc</c>).
        /// </summary>
        public string Key { get; set; } = "";

        /// <summary>
        /// The sheet number (<c>2A01</c>).
        /// </summary>
        public string Sheet { get; set; } = "";

        /// <summary>
        /// Chip boxes in each state, indexed by <see cref="ReviewState"/>.
        /// </summary>
        public int[] Chip { get; } = new int[5];

        /// <summary>
        /// Gate boxes in each state, indexed by <see cref="ReviewState"/>.
        /// </summary>
        public int[] Gate { get; } = new int[5];

        /// <summary>
        /// Gets the number of boxes nobody has looked at yet.
        /// </summary>
        public int NotChecked => Chip[0] + Gate[0];

        /// <summary>
        /// Gets the number of boxes on the card.
        /// </summary>
        public int Total => Chip[0] + Chip[1] + Chip[2] + Chip[3] + Chip[4] + Gate[0] + Gate[1] + Gate[2] + Gate[3] + Gate[4];

        /// <summary>
        /// Gets a value indicating whether every box of the card is checked.
        /// </summary>
        public bool Finished => Total > 0 && NotChecked == 0;

        /// <summary>
        /// One line: the card and its counts.
        /// </summary>
        /// <returns>
        /// The line.
        /// </returns>
        public string Line()
            => string.Create(CultureInfo.InvariantCulture,
                $"{Key} ({Sheet}): {(Finished ? "finished" : NotChecked == Total ? "not started" : "started")}; chip {Counts(Chip)}; gate {Counts(Gate)}");

        private static string Counts(int[] c)
            => string.Create(CultureInfo.InvariantCulture, $"{c[0]} not checked, {c[1]} accepted, {c[2]} rejected, {c[3]} fixed, {c[4]} added");
    }

    /// <summary>
    /// How far the box review has come over the whole card library, and which card is next: the
    /// cards in a fixed order (by file name, which starts with the card number), finished cards
    /// skipped.
    /// </summary>
    public static class ReviewProgress
    {
        /// <summary>
        /// Counts the review boxes of every card file in the library that has any.
        /// </summary>
        /// <param name="libraryFolder">
        /// The library folder (<c>src/sheets</c>).
        /// </param>
        /// <param name="problems">
        /// Gets one line for every file that could not be read.
        /// </param>
        /// <returns>
        /// The cards in review order: by file name, then by path.
        /// </returns>
        public static List<ReviewCardCount> Scan(string libraryFolder, List<string> problems)
        {
            string[] files = Directory.GetFiles(libraryFolder, "*.rsc", SearchOption.AllDirectories);
            List<ReviewCardCount> cards = new();
            for (int i = 0; i < files.Length; i++)
            {
                try
                {
                    ReviewCardCount? c = Count(files[i], libraryFolder);
                    if (c != null)
                        cards.Add(c);
                }
                catch (Exception e) when (e is IOException || e is UnauthorizedAccessException || e is JsonException || e is InvalidDataException)
                {
                    problems.Add(files[i] + ": " + e.Message);
                }
            }
            cards.Sort(Order);
            return cards;
        }

        /// <summary>
        /// Counts the review boxes of one card file.
        /// </summary>
        /// <param name="file">
        /// The card file.
        /// </param>
        /// <param name="libraryFolder">
        /// The library folder, for the key.
        /// </param>
        /// <returns>
        /// The counts, or null when the card has no review boxes.
        /// </returns>
        public static ReviewCardCount? Count(string file, string libraryFolder)
        {
            // only the review boxes are read: the whole card check is not needed for a count
            using JsonDocument d = JsonDocument.Parse(SheetFile.ReadText(file));
            JsonElement root = d.RootElement;
            if (!root.TryGetProperty("reviewBoxes", out JsonElement boxes) || boxes.ValueKind != JsonValueKind.Array || boxes.GetArrayLength() == 0)
                return null;
            ReviewCardCount c = new() { File = Path.GetFullPath(file), Key = KeyOf(file, libraryFolder) };
            if (root.TryGetProperty("sheet", out JsonElement sheet) && sheet.TryGetProperty("id", out JsonElement id))
                c.Sheet = id.GetString() ?? "";
            int n = boxes.GetArrayLength();
            for (int i = 0; i < n; i++)
            {
                JsonElement b = boxes[i];
                // pin numbers and codes are not part of the chip and gate review
                if (b.TryGetProperty("kind", out JsonElement kt) && ReviewBoxes.IsText(kt.GetString() ?? ""))
                    continue;
                ReviewBoxes.TryParse(b.TryGetProperty("state", out JsonElement s) ? s.GetString() : null, out ReviewState st);
                bool gate = b.TryGetProperty("kind", out JsonElement k) && k.GetString() == ReviewBoxes.KindGate;
                (gate ? c.Gate : c.Chip)[(int)st]++;
            }
            return c;
        }

        /// <summary>
        /// The next card to check: the first in review order that is not finished.
        /// </summary>
        /// <param name="cards">
        /// The cards from <see cref="Scan"/>.
        /// </param>
        /// <returns>
        /// The card, or null when every card is finished.
        /// </returns>
        public static ReviewCardCount? Next(List<ReviewCardCount> cards)
        {
            for (int i = 0; i < cards.Count; i++)
            {
                if (!cards[i].Finished)
                    return cards[i];
            }
            return null;
        }

        /// <summary>
        /// The progress as text: the totals, the next card, and one line per card.
        /// </summary>
        /// <param name="cards">
        /// The cards from <see cref="Scan"/>.
        /// </param>
        /// <param name="all">
        /// True to list every card; false lists only the cards started but not finished.
        /// </param>
        /// <returns>
        /// The text.
        /// </returns>
        public static string Report(List<ReviewCardCount> cards, bool all)
        {
            int[] chip = new int[5], gate = new int[5];
            int finished = 0, started = 0;
            for (int i = 0; i < cards.Count; i++)
            {
                for (int s = 0; s < 5; s++)
                {
                    chip[s] += cards[i].Chip[s];
                    gate[s] += cards[i].Gate[s];
                }
                if (cards[i].Finished)
                    finished++;
                else if (cards[i].NotChecked < cards[i].Total)
                    started++;
            }
            StringBuilder sb = new();
            sb.Append(CultureInfo.InvariantCulture, $"{cards.Count} card(s) with boxes: {finished} finished, {started} started, {cards.Count - finished - started} not started.\n");
            sb.Append(CultureInfo.InvariantCulture, $"chip boxes: {chip[0]} not checked, {chip[1]} accepted, {chip[2]} rejected, {chip[3]} fixed, {chip[4]} added\n");
            sb.Append(CultureInfo.InvariantCulture, $"gate boxes: {gate[0]} not checked, {gate[1]} accepted, {gate[2]} rejected, {gate[3]} fixed, {gate[4]} added\n");
            ReviewCardCount? next = Next(cards);
            sb.Append("next card: ").Append(next == null ? "none, every card is finished" : next.Line() + "\n  file: " + next.File).Append('\n');
            for (int i = 0; i < cards.Count; i++)
            {
                if (all || (!cards[i].Finished && cards[i].NotChecked < cards[i].Total))
                    sb.Append(cards[i].Line()).Append('\n');
            }
            return sb.ToString();
        }

        /// <summary>
        /// The key of a card file: its path inside the library folder, forward slashes.
        /// </summary>
        /// <param name="file">
        /// The card file.
        /// </param>
        /// <param name="libraryFolder">
        /// The library folder.
        /// </param>
        /// <returns>
        /// The key.
        /// </returns>
        public static string KeyOf(string file, string libraryFolder)
            => Path.GetRelativePath(Path.GetFullPath(libraryFolder), Path.GetFullPath(file)).Replace('\\', '/');

        private static int Order(ReviewCardCount a, ReviewCardCount b)
        {
            int c = string.CompareOrdinal(Path.GetFileName(a.Key), Path.GetFileName(b.Key));
            return c != 0 ? c : string.CompareOrdinal(a.Key, b.Key);
        }
    }
}
