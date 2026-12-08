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
    /// Reads the file <c>tools/recognition/scripts/textreview.py</c> writes (the pin numbers and
    /// position codes of a page, joined from two readers) as review boxes.
    /// </summary>
    public static class ReadTexts
    {
        /// <summary>
        /// Reads the boxes of one page.
        /// </summary>
        /// <param name="path">
        /// The file.
        /// </param>
        /// <param name="source">
        /// The source page, 1 = first.
        /// </param>
        /// <param name="made">
        /// When it was read.
        /// </param>
        /// <returns>
        /// One box per pin number and code; a settled one has no <see cref="ReviewBox.Ask"/>.
        /// </returns>
        /// <exception cref="ArgumentException">
        /// An entry has no box or a state that is not known.
        /// </exception>
        public static List<ReviewBox> Load(string path, int source, DateTimeOffset made)
        {
            using JsonDocument d = JsonDocument.Parse(File.ReadAllText(path));
            List<ReviewBox> boxes = new();
            string finder = "two readers, " + made.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
            Add(d.RootElement, "pins", ReviewBoxes.KindPin, source, finder, boxes);
            Add(d.RootElement, "codes", ReviewBoxes.KindCode, source, finder, boxes);
            return boxes;
        }

        private static void Add(JsonElement root, string name, string kind, int source, string finder, List<ReviewBox> boxes)
        {
            if (!root.TryGetProperty(name, out JsonElement list))
                return;
            int n = list.GetArrayLength();
            for (int i = 0; i < n; i++)
            {
                JsonElement e = list[i];
                string state = e.TryGetProperty("state", out JsonElement s) ? s.GetString() ?? "" : "";
                if (state == "not-text" || state == "double")
                    continue;
                if ((state != "agreed" && state != "ask") || !e.TryGetProperty("box", out JsonElement box) || box.GetArrayLength() != 4)
                    throw new ArgumentException($"{name} entry {i + 1}: no box, or the state '{state}' is not known.");
                string text = e.TryGetProperty("text", out JsonElement t) ? t.GetString() ?? "" : "";
                string why = e.TryGetProperty("why", out JsonElement w) ? w.GetString() ?? "" : "";
                // the text on the line at a pin, when both readers read the same (textreview.py "label")
                string label = e.TryGetProperty("label", out JsonElement l) ? l.GetString() ?? "" : "";
                boxes.Add(new ReviewBox
                {
                    Source = source,
                    X = box[0].GetDouble(),
                    Y = box[1].GetDouble(),
                    Width = box[2].GetDouble(),
                    Height = box[3].GetDouble(),
                    Kind = kind,
                    Text = text.Length > 0 ? text : null,
                    Ask = state == "ask" ? (why.Length > 0 ? why : "asked") : null,
                    Label = label.Length > 0 ? label : null,
                    Finder = finder,
                });
            }
        }
    }
}
