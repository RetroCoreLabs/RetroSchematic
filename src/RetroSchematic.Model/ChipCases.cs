//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text.Json;
using System.Text.Json.Nodes;

namespace RetroSchematic.Model
{
    /// <summary>
    /// One case of a chip that is sold in several cases with different pin numbers, as its
    /// chip file's <c>cases</c> list names it (catalog/chips/FORMAT.md, Cases).
    /// </summary>
    /// <param name="Name">
    /// The maker's letter for the case, the one written after the type (<c>P</c> in 75361P).
    /// </param>
    /// <param name="Package">
    /// The case in the words of the file's <c>package</c> field (<c>DIP-8</c>).
    /// </param>
    public readonly record struct ChipCase(string Name, string Package);

    /// <summary>
    /// A chip in several cases: one chip file holds the chip once, with the pin numbers of its
    /// main case, and a <c>cases</c> list gives the pin numbers of each other case by pin name.
    /// </summary>
    /// <remarks>
    /// Why one file: the pins' roles, the formulas, the behaviour and the timing are the chip's,
    /// not the case's; a second file for the same chip would store them twice (owner's decision,
    /// 2026-12-26, for the SN75361A: 14 pins as J or N, 8 pins as P; TI Interface Circuits Data
    /// Book 1974, page 5-15; card 1060 draws the 8-pin case). The case is picked by the type as
    /// written: the maker's own case letter after the type (75361P). <see cref="Apply"/> gives
    /// the file as it would read had it been written for that case, so every reader of a chip
    /// file works on a case without knowing of cases.
    /// </remarks>
    public static class ChipCases
    {
        /// <summary>
        /// The cases a chip file lists beside its main one.
        /// </summary>
        /// <param name="root">
        /// The chip file.
        /// </param>
        /// <returns>
        /// The cases, in the file's order; empty for a file with one case.
        /// </returns>
        public static List<ChipCase> Read(JsonElement root)
        {
            List<ChipCase> found = new();
            if (!root.TryGetProperty("cases", out JsonElement cases) || cases.ValueKind != JsonValueKind.Array)
                return found;
            for (int i = 0; i < cases.GetArrayLength(); i++)
            {
                JsonElement c = cases[i];
                string name = c.TryGetProperty("case", out JsonElement n) && n.ValueKind == JsonValueKind.String ? n.GetString() ?? "" : "";
                string package = c.TryGetProperty("package", out JsonElement p) && p.ValueKind == JsonValueKind.String ? p.GetString() ?? "" : "";
                if (name.Length > 0)
                    found.Add(new ChipCase(name, package));
            }
            return found;
        }

        /// <summary>
        /// Gives a chip file as it reads for one of its cases: every pin carries the number it has
        /// in that case, a pin the case does not have is left out, and every place the file names
        /// a pin by number (<c>functions[].output</c>, a pin's <c>controls</c> and
        /// <c>enabledBy</c>) carries the new number. <c>package</c> is the case's, and the
        /// top-level field <c>case</c> names it.
        /// </summary>
        /// <param name="json">
        /// The chip file's text.
        /// </param>
        /// <param name="caseName">
        /// The case's name, as in the file's <c>cases</c> list.
        /// </param>
        /// <returns>
        /// The file's text for that case, or null when the file lists no such case.
        /// </returns>
        /// <exception cref="FormatException">
        /// The case does not fit the file: it leaves out a pin that is not <c>nc</c>, names a pin
        /// the file does not have, gives a pin two numbers, or the file names by number a pin
        /// the case does not have.
        /// </exception>
        public static string? Apply(string json, string caseName)
        {
            JsonNode? rootNode = JsonNode.Parse(json);
            if (rootNode is not JsonObject root || root["cases"] is not JsonArray cases || root["pins"] is not JsonArray pins)
                return null;
            JsonObject? chosen = null;
            for (int i = 0; i < cases.Count && chosen == null; i++)
            {
                if (cases[i] is JsonObject c && c["case"] is JsonValue v && v.TryGetValue(out string? name) && name == caseName)
                    chosen = c;
            }
            if (chosen == null)
                return null;
            string id = root["id"] is JsonValue idValue && idValue.TryGetValue(out string? idText) ? idText : "?";
            string where = id + ", case " + caseName + ": ";
            if (chosen["pins"] is not JsonObject table)
                throw new FormatException(where + "the case has no pins table.");

            // the numbers each pin name has in this case; a name the chip has on several pins
            // (two GND pins) has a list, taken in the order the file lists those pins
            Dictionary<string, Queue<int>> numbersOf = new(StringComparer.Ordinal);
            foreach (KeyValuePair<string, JsonNode?> entry in table)
            {
                Queue<int> numbers = new();
                if (entry.Value is JsonArray list)
                {
                    for (int i = 0; i < list.Count; i++)
                        numbers.Enqueue(list[i]!.GetValue<int>());
                }
                else if (entry.Value != null)
                {
                    numbers.Enqueue(entry.Value.GetValue<int>());
                }
                numbersOf[entry.Key] = numbers;
            }

            Dictionary<int, int> newNumber = new();
            HashSet<int> used = new();
            JsonArray newPins = new();
            for (int i = 0; i < pins.Count; i++)
            {
                if (pins[i] is not JsonObject pin)
                    continue;
                int old = pin["pin"]!.GetValue<int>();
                string name = pin["name"] is JsonValue nameValue && nameValue.TryGetValue(out string? nameText) ? nameText : "";
                bool inverted = pin["inverted"] is JsonValue invValue && invValue.TryGetValue(out bool inv) && inv;
                string role = pin["role"] is JsonValue roleValue && roleValue.TryGetValue(out string? roleText) ? roleText : "";
                string key = ChipPin.KeyOf(name, inverted);
                if (!numbersOf.TryGetValue(key, out Queue<int>? queue) || queue.Count == 0)
                {
                    // a pin with nothing inside the case is the main case's own; any other pin
                    // the chip has in every case
                    if (role != "nc")
                        throw new FormatException(where + "pin " + key + " (pin " + old.ToString(CultureInfo.InvariantCulture) + " of the main case) has no number in this case.");
                    continue;
                }
                int number = queue.Dequeue();
                if (!used.Add(number))
                    throw new FormatException(where + "pin number " + number.ToString(CultureInfo.InvariantCulture) + " is given to two pins.");
                newNumber[old] = number;
                JsonObject copy = (JsonObject)pin.DeepClone();
                copy["pin"] = number;
                newPins.Add((JsonNode)copy);
            }
            foreach (KeyValuePair<string, Queue<int>> left in numbersOf)
            {
                if (left.Value.Count > 0)
                    throw new FormatException(where + "the case names pin " + left.Key + ", which the file does not have (or has fewer times).");
            }

            // the pins of this case with nothing inside
            if (chosen["nc"] is JsonArray ncList)
            {
                for (int i = 0; i < ncList.Count; i++)
                {
                    int number = ncList[i]!.GetValue<int>();
                    if (!used.Add(number))
                        throw new FormatException(where + "pin number " + number.ToString(CultureInfo.InvariantCulture) + " is given to two pins.");
                    newPins.Add((JsonNode)new JsonObject { ["pin"] = number, ["name"] = "NC", ["role"] = "nc" });
                }
            }

            // every other place that names a pin by its number
            for (int i = 0; i < newPins.Count; i++)
            {
                JsonObject pin = (JsonObject)newPins[i]!;
                if (pin["controls"] is JsonArray controls)
                {
                    for (int k = 0; k < controls.Count; k++)
                    {
                        if (controls[k] is JsonValue cv && cv.TryGetValue(out string? text))
                            controls[k] = Renumber(text, newNumber, where + "controls of pin " + pin["name"]);
                    }
                }
                if (pin["enabledBy"] is JsonValue ev && ev.TryGetValue(out string? by))
                {
                    pin["enabledBy"] = Renumber(by, newNumber, where + "enabledBy of pin " + pin["name"]);
                }
                else if (pin["enabledBy"] is JsonArray byList)
                {
                    for (int k = 0; k < byList.Count; k++)
                    {
                        if (byList[k] is JsonValue bv && bv.TryGetValue(out string? text))
                            byList[k] = Renumber(text, newNumber, where + "enabledBy of pin " + pin["name"]);
                    }
                }
            }
            if (root["functions"] is JsonArray functions)
            {
                for (int i = 0; i < functions.Count; i++)
                {
                    if (functions[i] is JsonObject f && f["output"] is JsonValue ov && ov.TryGetValue(out string? output))
                        f["output"] = Renumber(output, newNumber, where + "output of function " + (i + 1).ToString(CultureInfo.InvariantCulture));
                }
            }

            root["pins"] = newPins;
            root["case"] = caseName;
            if (chosen["package"] is JsonNode package)
                root["package"] = package.DeepClone();
            return root.ToJsonString();
        }

        // A text that names pins by number ("12", "2,3,5", "9-12") with each number changed to
        // the case's; a text that is not such a list (a pin name, "none") is given back as it is
        private static string Renumber(string text, Dictionary<int, int> newNumber, string where)
        {
            string[] parts = text.Split(',');
            List<int> numbers = new();
            for (int i = 0; i < parts.Length; i++)
            {
                string part = parts[i].Trim();
                int dash = part.IndexOf('-');
                if (dash > 0
                    && int.TryParse(part.AsSpan(0, dash), NumberStyles.None, CultureInfo.InvariantCulture, out int from)
                    && int.TryParse(part.AsSpan(dash + 1), NumberStyles.None, CultureInfo.InvariantCulture, out int to)
                    && to >= from)
                {
                    for (int n = from; n <= to; n++)
                        numbers.Add(n);
                }
                else if (int.TryParse(part, NumberStyles.None, CultureInfo.InvariantCulture, out int one))
                {
                    numbers.Add(one);
                }
                else
                {
                    return text;
                }
            }
            List<string> renumbered = new();
            for (int i = 0; i < numbers.Count; i++)
            {
                if (!newNumber.TryGetValue(numbers[i], out int number))
                    throw new FormatException(where + " names pin " + numbers[i].ToString(CultureInfo.InvariantCulture) + " of the main case, which this case does not have.");
                renumbered.Add(number.ToString(CultureInfo.InvariantCulture));
            }
            return string.Join(",", renumbered);
        }
    }
}
