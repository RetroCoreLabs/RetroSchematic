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
    /// Reads the <c>timingLimits</c> list of a chip file and resolves each entry to exact pins,
    /// by the rules in catalog/chips/FORMAT.md, Timing limits.
    /// </summary>
    public static class ChipTimingLimits
    {
        /// <summary>
        /// The limits of one revision of the chip, resolved to pins; every entry that cannot be
        /// checked is named in <paramref name="notChecked"/> with the reason.
        /// </summary>
        /// <param name="chipFilePath">
        /// The chip file.
        /// </param>
        /// <param name="revision">
        /// The revision letter (A), or null for the default set. A set with its own
        /// <c>timingLimits</c> list replaces the default list.
        /// </param>
        /// <param name="pins">
        /// The chip's pins, in file order.
        /// </param>
        /// <param name="notChecked">
        /// Gets one line per entry that is not checked.
        /// </param>
        /// <returns>
        /// The limits that are checked, one per pin (an entry for a dual part gives one per section).
        /// </returns>
        public static List<TimingLimitCheck> Read(string chipFilePath, string? revision, IReadOnlyList<ChipPin> pins, List<string> notChecked)
        {
            List<TimingLimitCheck> result = new();
            using JsonDocument doc = JsonDocument.Parse(File.ReadAllText(chipFilePath));
            JsonElement from = doc.RootElement;
            if (revision != null)
            {
                JsonElement? set = ChipCatalog.RevisionSet(doc.RootElement, revision, byPart: false);
                if (set.HasValue && set.Value.TryGetProperty("timingLimits", out JsonElement own) && own.ValueKind == JsonValueKind.Array)
                    from = set.Value;
            }
            if (!from.TryGetProperty("timingLimits", out JsonElement limits) || limits.ValueKind != JsonValueKind.Array)
                return result;
            for (int i = 0; i < limits.GetArrayLength(); i++)
            {
                JsonElement e = limits[i];
                string what = Text(e, "what");
                string pin = Text(e, "pin");
                string reference = Text(e, "ref");
                double? min = e.TryGetProperty("minNs", out JsonElement m) && m.ValueKind == JsonValueKind.Number ? m.GetDouble() : null;
                // a clock frequency: the guaranteed lowest fmax (minMHz) gives the shortest period
                if (IsClockFrequency(what))
                    min = e.TryGetProperty("minMHz", out JsonElement f) && f.ValueKind == JsonValueKind.Number && f.GetDouble() > 0 ? 1000.0 / f.GetDouble() : null;
                string problem = Resolve(what, pin, reference, min, pins, result);
                if (problem.Length > 0)
                    notChecked.Add(what + " " + pin + (reference.Length > 0 ? " to " + reference : "") + ": " + problem);
            }
            return result;
        }

        /// <summary>
        /// Resolves one entry into checks.
        /// </summary>
        /// <param name="what">
        /// The entry's <c>what</c>.
        /// </param>
        /// <param name="pin">
        /// The entry's <c>pin</c>.
        /// </param>
        /// <param name="reference">
        /// The entry's <c>ref</c>, empty when it has none.
        /// </param>
        /// <param name="minNs">
        /// The entry's <c>minNs</c>, or null.
        /// </param>
        /// <param name="pins">
        /// The chip's pins.
        /// </param>
        /// <param name="into">
        /// Gets the checks.
        /// </param>
        /// <returns>
        /// Empty when resolved; else why the entry is not checked.
        /// </returns>
        public static string Resolve(string what, string pin, string reference, double? minNs, IReadOnlyList<ChipPin> pins, List<TimingLimitCheck> into)
        {
            TimingLimitKind kind;
            switch (what)
            {
                case "setup":
                    kind = TimingLimitKind.Setup;
                    break;
                case "hold":
                    kind = TimingLimitKind.Hold;
                    break;
                case "pulse width high":
                    kind = TimingLimitKind.PulseWidthHigh;
                    break;
                case "pulse width low":
                    kind = TimingLimitKind.PulseWidthLow;
                    break;
                case "max clock frequency":
                case "maxClockFrequency":
                case "clock frequency":
                case "clock period":
                    kind = TimingLimitKind.ClockPeriod;
                    break;
                case "pulse width":
                case "pulseWidth":
                    {
                        // the level is in the pin word: "CLK high", "CE high (tCE)" (the bracket
                        // is the datasheet's symbol); a pin word with no level is not checked
                        string p = pin.Trim();
                        int bracket = p.IndexOf(" (", StringComparison.Ordinal);
                        if (bracket > 0 && p.EndsWith(')'))
                            p = p.Substring(0, bracket).Trim();
                        if (p.EndsWith(" high", StringComparison.Ordinal))
                            return Resolve("pulse width high", p.Substring(0, p.Length - " high".Length), reference, minNs, pins, into);
                        if (p.EndsWith(" low", StringComparison.Ordinal))
                            return Resolve("pulse width low", p.Substring(0, p.Length - " low".Length), reference, minNs, pins, into);
                        return "a pulse width whose pin word does not end in high or low (the level is not given)";
                    }
                default:
                    return "not a kind the simulator checks (setup, hold, pulse width high, pulse width low, clock frequency, clock period)";
            }
            if (minNs == null)
                return "the datasheet gives no minimum";
            int dataLevel = -1;
            string name = pin.Trim();
            if (kind == TimingLimitKind.Setup && name.EndsWith(" (high-level data)", StringComparison.Ordinal))
            {
                dataLevel = 1;
                name = name.Substring(0, name.Length - " (high-level data)".Length).Trim();
            }
            else if (kind == TimingLimitKind.Setup && name.EndsWith(" (low-level data)", StringComparison.Ordinal))
            {
                dataLevel = 0;
                name = name.Substring(0, name.Length - " (low-level data)".Length).Trim();
            }
            string refName = "";
            bool rising = false;
            if (kind == TimingLimitKind.Setup || kind == TimingLimitKind.Hold)
            {
                string r = reference.Trim();
                if (r.EndsWith(" rising", StringComparison.Ordinal))
                {
                    rising = true;
                    refName = r.Substring(0, r.Length - " rising".Length).Trim();
                }
                else if (r.EndsWith(" falling", StringComparison.Ordinal))
                {
                    refName = r.Substring(0, r.Length - " falling".Length).Trim();
                }
                else
                {
                    return "the reference is not a pin name followed by rising or falling";
                }
            }
            else if (reference.Trim().Length > 0)
            {
                return "a pulse width has no reference";
            }
            // the pin exactly, or one per section (CK -> 1CK, 2CK; /Q -> /1Q, /2Q)
            List<string> sections = new();
            int exact = Find(name, pins);
            if (exact < 0)
                Sections(name, pins, sections);
            if (exact < 0 && sections.Count == 0)
                return "'" + name + "' is not a pin name of this chip, with or without a section number";
            int count = exact >= 0 ? 1 : sections.Count;
            int first = into.Count;
            for (int s = 0; s < count; s++)
            {
                string section = exact >= 0 ? "" : sections[s];
                int at = exact >= 0 ? exact : Find(WithSection(name, section), pins);
                int refAt = -1;
                if (refName.Length > 0)
                {
                    refAt = Find(refName, pins);
                    if (refAt < 0 && section.Length > 0)
                        refAt = Find(WithSection(refName, section), pins);
                    if (refAt < 0)
                    {
                        into.RemoveRange(first, into.Count - first);
                        return "the reference pin '" + refName + "' is not a pin name of this chip" + (section.Length > 0 ? " for section " + section : "");
                    }
                }
                TimingLimitCheck c = new()
                {
                    Kind = kind,
                    Pin = at,
                    RefPin = refAt,
                    RefRising = rising,
                    DataLevel = dataLevel,
                    MinNs = minNs.Value,
                    What = refAt >= 0
                        ? what + (dataLevel == 1 ? " (high-level data)" : dataLevel == 0 ? " (low-level data)" : "") + " to " + pins[refAt].Key + (rising ? " rising" : " falling")
                        : kind == TimingLimitKind.ClockPeriod && what != "clock period" ? "clock period (from the " + what + ")" : what,
                };
                into.Add(c);
            }
            return "";
        }

        /// <summary>
        /// True for the names a chip file uses for the highest clock frequency (fmax).
        /// </summary>
        /// <param name="what">
        /// The entry's <c>what</c>.
        /// </param>
        /// <returns>
        /// True when the entry is a clock frequency, whose <c>minMHz</c> gives the limit.
        /// </returns>
        public static bool IsClockFrequency(string what)
            => what == "max clock frequency" || what == "maxClockFrequency" || what == "clock frequency";

        private static string Text(JsonElement e, string name)
            => e.TryGetProperty(name, out JsonElement v) && v.ValueKind == JsonValueKind.String ? v.GetString() ?? "" : "";

        private static int Find(string key, IReadOnlyList<ChipPin> pins)
        {
            for (int i = 0; i < pins.Count; i++)
            {
                if (pins[i].Key == key)
                    return i;
            }
            return -1;
        }

        // the section number goes after the bar: /Q with section 1 is /1Q
        private static string WithSection(string name, string section)
            => name.StartsWith('/') ? "/" + section + name.Substring(1) : section + name;

        // every section number N for which N + name (after the bar) is a pin of the chip
        private static void Sections(string name, IReadOnlyList<ChipPin> pins, List<string> into)
        {
            bool bar = name.StartsWith('/');
            string bare = bar ? name.Substring(1) : name;
            if (bare.Length == 0)
                return;
            for (int i = 0; i < pins.Count; i++)
            {
                string key = pins[i].Key;
                if (key.StartsWith('/') != bar)
                    continue;
                string k = bar ? key.Substring(1) : key;
                if (k.Length <= bare.Length || !k.EndsWith(bare, StringComparison.Ordinal))
                    continue;
                string mid = k.Substring(0, k.Length - bare.Length);
                bool digits = true;
                for (int d = 0; d < mid.Length; d++)
                    digits &= mid[d] >= '0' && mid[d] <= '9';
                if (digits && !into.Contains(mid))
                    into.Add(mid);
            }
        }
    }
}
