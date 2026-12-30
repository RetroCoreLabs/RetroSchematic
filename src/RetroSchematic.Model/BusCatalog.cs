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
    /// One place a bus signal sits on a connector: the connector letter ("open" when no document
    /// names it), the row (ND-100 only) and the pin number.
    /// </summary>
    public readonly struct BusPin
    {
        /// <summary>
        /// Makes a place.
        /// </summary>
        /// <param name="connector">
        /// The connector letter, or "open".
        /// </param>
        /// <param name="row">
        /// The row (a, b, c), or null.
        /// </param>
        /// <param name="pin">
        /// The pin number.
        /// </param>
        public BusPin(string connector, string? row, int pin)
        {
            Connector = connector;
            Row = row;
            Pin = pin;
        }

        /// <summary>
        /// The connector letter, or "open" when it is not known.
        /// </summary>
        public string Connector { get; }

        /// <summary>
        /// The row (a, b, c on the ND-100 plugs), or null.
        /// </summary>
        public string? Row { get; }

        /// <summary>
        /// The pin number.
        /// </summary>
        public int Pin { get; }
    }

    /// <summary>
    /// One signal of a machine bus, as the bus-signal catalogue (catalog/signals, see
    /// docs/BUS-SIGNALS.md) gives it.
    /// </summary>
    public sealed class BusSignal
    {
        /// <summary>
        /// The name ND writes on the backplane, such as BIOXE.
        /// </summary>
        public string Name { get; set; } = "";

        /// <summary>
        /// The names a card drawing uses for the same pin, such as IOXE.
        /// </summary>
        public List<string> NamesOnCards { get; } = new();

        /// <summary>
        /// The group: address, data, control, interrupt, ident, power.
        /// </summary>
        public string? Group { get; set; }

        /// <summary>
        /// The active level: low, high or none.
        /// </summary>
        public string? Active { get; set; }

        /// <summary>
        /// The direction seen from a card: in, out, bidir, or out, open collector (shared).
        /// </summary>
        public string? Direction { get; set; }

        /// <summary>
        /// The places on the connector(s).
        /// </summary>
        public List<BusPin> Pins { get; } = new();

        /// <summary>
        /// What the signal does, or null when the catalogue says "open".
        /// </summary>
        public string? Description { get; set; }

        /// <summary>
        /// The document the description comes from (its title from the file's sources list).
        /// </summary>
        public string? DescriptionDocument { get; set; }

        /// <summary>
        /// The place in that document.
        /// </summary>
        public string? DescriptionPlace { get; set; }

        /// <summary>
        /// How sure the description is.
        /// </summary>
        public Confidence DescriptionConfidence { get; set; } = Confidence.Open;

        /// <summary>
        /// The resistor that holds the line when nobody drives it, from the catalogue's
        /// <c>idle</c> entry: <c>up</c> for a pull-up to +5 V (or a terminating divider that rests
        /// high), null when no document gives one.
        /// </summary>
        public string? IdlePull { get; set; }

        /// <summary>
        /// The idle resistor in words, with its document and page, or null.
        /// </summary>
        public string? IdleText { get; set; }
    }

    /// <summary>
    /// The bus-signal catalogue for one machine bus. Only the files written for that bus are read:
    /// a NORD-10 sheet never sees an ND-100 signal, and the other way round.
    /// </summary>
    public sealed class BusCatalog
    {
        private readonly Dictionary<string, BusSignal> _byName = new(StringComparer.OrdinalIgnoreCase);

        private BusCatalog(MachineBus bus)
        {
            Bus = bus;
        }

        /// <summary>
        /// The bus this catalogue is for.
        /// </summary>
        public MachineBus Bus { get; }

        /// <summary>
        /// Every signal read, in file order.
        /// </summary>
        public List<BusSignal> Signals { get; } = new();

        /// <summary>
        /// The named bus actions (IOX write, IOX read) the catalogue writes down, with their
        /// source; empty when no document in the repository gives the cycle.
        /// </summary>
        public List<BusCycle> Cycles { get; } = new();

        /// <summary>
        /// How the CPU drives its line groups (always, or off while a signal is active), from
        /// the catalogue's <c>cpuDrivers</c> entries; empty when no document gives it.
        /// </summary>
        public List<BusCpuDriver> CpuDrivers { get; } = new();

        /// <summary>
        /// An empty catalogue (for an unknown bus, or no catalogue folder).
        /// </summary>
        /// <param name="bus">
        /// The bus.
        /// </param>
        /// <returns>
        /// A catalogue with no signals.
        /// </returns>
        public static BusCatalog Empty(MachineBus bus) => new(bus);

        /// <summary>
        /// True when a catalogue file's <c>machine</c> text is the given bus. NORD-10 and NORD-100
        /// are told apart exactly: "NORD-100" starts with "NORD-10", so a plain prefix test would
        /// mix them. ND-110 and ND-120 files count as ND-100: one family, one bus. ND-500 files
        /// are for the ND-500 CPU crate.
        /// </summary>
        /// <param name="machine">
        /// The file's machine text, such as "NORD-10" or "NORD-100 (ND-100)".
        /// </param>
        /// <param name="bus">
        /// The bus.
        /// </param>
        /// <returns>
        /// True when it is that bus.
        /// </returns>
        public static bool IsFor(string? machine, MachineBus bus)
        {
            if (machine == null)
                return false;
            string m = machine.Trim();
            switch (bus)
            {
                case MachineBus.Nord10:
                    return string.Equals(m, "NORD-10", StringComparison.OrdinalIgnoreCase);
                case MachineBus.Nd100:
                    // ND-110 and ND-120 are the same family and use the ND-100 bus (owner,
                    // 2026-11-29); their files keep their own name in the title
                    return m.StartsWith("NORD-100", StringComparison.OrdinalIgnoreCase) || m.StartsWith("ND-100", StringComparison.OrdinalIgnoreCase)
                        || m.StartsWith("ND-110", StringComparison.OrdinalIgnoreCase) || m.StartsWith("ND-120", StringComparison.OrdinalIgnoreCase);
                case MachineBus.Nd500:
                    // the ND-500 CPU crate; "ND-100" and "ND-500" share no prefix, so a plain test is exact
                    return m.StartsWith("ND-500", StringComparison.OrdinalIgnoreCase);
                default:
                    return false;
            }
        }

        /// <summary>
        /// Reads every file in <c>signals/</c> of a catalogue folder that is for the bus.
        /// </summary>
        /// <param name="catalogFolder">
        /// The catalogue folder (the one holding <c>signals/</c>), or null.
        /// </param>
        /// <param name="bus">
        /// The sheet's bus. Unknown reads nothing.
        /// </param>
        /// <returns>
        /// The catalogue.
        /// </returns>
        public static BusCatalog Load(string? catalogFolder, MachineBus bus)
        {
            BusCatalog c = new(bus);
            if (catalogFolder == null || bus == MachineBus.Unknown)
                return c;
            string dir = Path.Combine(catalogFolder, "signals");
            if (!Directory.Exists(dir))
                return c;
            string[] files = Directory.GetFiles(dir, "*.json");
            Array.Sort(files, StringComparer.Ordinal);
            for (int i = 0; i < files.Length; i++)
                c.Read(File.ReadAllText(files[i]));
            return c;
        }

        /// <summary>
        /// Reads one catalogue file's text, if it is for this catalogue's bus.
        /// </summary>
        /// <param name="json">
        /// The file's text.
        /// </param>
        public void Read(string json)
        {
            using JsonDocument doc = JsonDocument.Parse(json);
            JsonElement root = doc.RootElement;
            if (!IsFor(Str(root, "machine"), Bus) || !root.TryGetProperty("signals", out JsonElement list))
                return;
            Dictionary<string, string> sources = new(StringComparer.Ordinal);
            if (root.TryGetProperty("sources", out JsonElement src))
            {
                for (int i = 0; i < src.GetArrayLength(); i++)
                {
                    string? id = Str(src[i], "id");
                    if (id != null)
                        sources[id] = Str(src[i], "document") ?? id;
                }
            }
            if (root.TryGetProperty("cycles", out JsonElement cycles) && cycles.ValueKind == JsonValueKind.Array)
            {
                for (int i = 0; i < cycles.GetArrayLength(); i++)
                {
                    JsonElement e = cycles[i];
                    BusCycle cycle = new() { Name = Str(e, "name") ?? "", Page = Str(e, "page") ?? "", WdaNotGiven = Str(e, "wdaNotGiven") };
                    string? sid = Str(e, "source");
                    cycle.Source = sid != null && sources.TryGetValue(sid, out string? cycleDoc) ? cycleDoc : sid ?? "";
                    if (e.TryGetProperty("steps", out JsonElement steps) && steps.ValueKind == JsonValueKind.Array)
                    {
                        for (int j = 0; j < steps.GetArrayLength(); j++)
                            cycle.Steps.Add(steps[j].GetString() ?? "");
                    }
                    Cycles.Add(cycle);
                }
            }
            if (root.TryGetProperty("cpuDrivers", out JsonElement drivers) && drivers.ValueKind == JsonValueKind.Array)
            {
                for (int i = 0; i < drivers.GetArrayLength(); i++)
                {
                    JsonElement e = drivers[i];
                    string? sid = Str(e, "source");
                    string driverSrc = sid != null && sources.TryGetValue(sid, out string? driverDoc) ? driverDoc : sid ?? "";
                    BusCpuDriver cd = new() { Group = Str(e, "group") ?? "", OffWhile = Str(e, "offWhile"), Source = driverSrc + ", " + (Str(e, "page") ?? "") };
                    if (e.TryGetProperty("path", out JsonElement path) && path.ValueKind == JsonValueKind.Array)
                    {
                        for (int j = 0; j < path.GetArrayLength(); j++)
                            cd.Path.Add(new BusCpuDriverStage { Chip = Str(path[j], "chip") ?? "", From = Str(path[j], "from") ?? "", To = Str(path[j], "to") ?? "" });
                    }
                    CpuDrivers.Add(cd);
                }
            }
            for (int i = 0; i < list.GetArrayLength(); i++)
            {
                JsonElement e = list[i];
                BusSignal s = new() { Name = Str(e, "name") ?? "" };
                if (e.TryGetProperty("idle", out JsonElement idle) && idle.TryGetProperty("value", out JsonElement iv) && iv.ValueKind == JsonValueKind.Object)
                {
                    // a resistor the bus has on this line (the CPU's own cards); "open" gives none
                    s.IdlePull = Str(iv, "pull");
                    string? sid = Str(idle, "source");
                    string idleSrc = sid != null && sources.TryGetValue(sid, out string? idleDoc) ? idleDoc : sid ?? "";
                    string idleWords = "bus pull-" + s.IdlePull + " " + (Str(iv, "resistor") ?? "") + " to " + (Str(iv, "to") ?? "");
                    // a terminated line (ND-100): a pull-down to GND as well, the same pair at
                    // each end of the bus ("ends"), and the two ends in parallel ("effective").
                    // The simulator does not use these values; they are shown so the text is honest.
                    if (iv.TryGetProperty("down", out JsonElement down) && down.ValueKind == JsonValueKind.Object)
                        idleWords += " and " + (Str(down, "resistor") ?? "") + " to " + (Str(down, "to") ?? "");
                    if (iv.TryGetProperty("ends", out JsonElement ends) && ends.ValueKind == JsonValueKind.Number)
                        idleWords += " at each of " + ends.GetInt32().ToString(System.Globalization.CultureInfo.InvariantCulture) + " bus ends";
                    if (iv.TryGetProperty("effective", out JsonElement eff) && eff.ValueKind == JsonValueKind.Object)
                        idleWords += ", together " + (Str(eff, "up") ?? "") + " up / " + (Str(eff, "down") ?? "") + " down, resting at " + (Str(eff, "rest") ?? "");
                    s.IdleText = idleWords + " (" + idleSrc + ", " + (Str(idle, "page") ?? "") + ")";
                }
                if (e.TryGetProperty("namesOnCards", out JsonElement names))
                {
                    for (int j = 0; j < names.GetArrayLength(); j++)
                        s.NamesOnCards.Add(names[j].GetString() ?? "");
                }
                s.Group = Str(e, "group");
                s.Active = Fact(e, "active");
                s.Direction = Fact(e, "direction");
                if (e.TryGetProperty("pins", out JsonElement pins) && pins.TryGetProperty("value", out JsonElement pv) && pv.ValueKind == JsonValueKind.Array)
                {
                    for (int j = 0; j < pv.GetArrayLength(); j++)
                    {
                        JsonElement p = pv[j];
                        if (p.TryGetProperty("pin", out JsonElement n) && n.ValueKind == JsonValueKind.Number)
                            s.Pins.Add(new BusPin(Str(p, "connector") ?? "open", Str(p, "row"), n.GetInt32()));
                    }
                }
                if (e.TryGetProperty("description", out JsonElement d))
                {
                    string? text = Str(d, "value");
                    string conf = Str(d, "confidence") ?? "open";
                    if (text != null && text != "open")
                    {
                        s.Description = text;
                        string? sid = Str(d, "source");
                        s.DescriptionDocument = sid != null && sources.TryGetValue(sid, out string? title) ? title : sid;
                        s.DescriptionPlace = Str(d, "page");
                        s.DescriptionConfidence = conf == "read" ? Confidence.Read : conf == "inferred" ? Confidence.Inferred : Confidence.Open;
                    }
                }
                Signals.Add(s);
                Index(s.Name, s);
                for (int j = 0; j < s.NamesOnCards.Count; j++)
                    Index(s.NamesOnCards[j], s);
            }
        }

        /// <summary>
        /// The signal with this backplane name or card name (BIOXE or IOXE), or null.
        /// </summary>
        /// <param name="name">
        /// The bare name, without a level mark.
        /// </param>
        /// <returns>
        /// The signal, or null.
        /// </returns>
        public BusSignal? ByName(string name)
        {
            return _byName.TryGetValue(name, out BusSignal? s) ? s : null;
        }

        /// <summary>
        /// The signal on a connector pin, or null. A connector letter of null or "open" matches a
        /// catalogue place whose connector is not known; a known letter matches only that letter.
        /// </summary>
        /// <param name="connector">
        /// The connector letter, or null when it is not known.
        /// </param>
        /// <param name="pin">
        /// The pin key (see <see cref="ConnectorPins"/>): a plain number, or a row pin such as
        /// a17 given as 1017. A row pin matches only a catalogue place with the same row.
        /// </param>
        /// <returns>
        /// The signal, or null.
        /// </returns>
        public BusSignal? ByPin(string? connector, int pin)
        {
            string want = connector ?? "open";
            string? row = ConnectorPins.RowOf(pin);
            if (row != null)
            {
                int number = ConnectorPins.NumberOf(pin);
                for (int i = 0; i < Signals.Count; i++)
                {
                    List<BusPin> rowPins = Signals[i].Pins;
                    for (int j = 0; j < rowPins.Count; j++)
                    {
                        if (rowPins[j].Pin == number && string.Equals(rowPins[j].Row, row, StringComparison.OrdinalIgnoreCase)
                            && string.Equals(rowPins[j].Connector, want, StringComparison.OrdinalIgnoreCase))
                            return Signals[i];
                    }
                }
                return null;
            }
            for (int i = 0; i < Signals.Count; i++)
            {
                List<BusPin> pins = Signals[i].Pins;
                for (int j = 0; j < pins.Count; j++)
                {
                    if (pins[j].Pin == pin && pins[j].Row == null && string.Equals(pins[j].Connector, want, StringComparison.OrdinalIgnoreCase))
                        return Signals[i];
                }
            }
            return null;
        }

        /// <summary>
        /// The named bus action, or null when the catalogue does not hold it.
        /// </summary>
        /// <param name="name">
        /// The name, such as <c>iox write</c>.
        /// </param>
        /// <returns>
        /// The cycle, or null.
        /// </returns>
        public BusCycle? Cycle(string name)
        {
            for (int i = 0; i < Cycles.Count; i++)
            {
                if (string.Equals(Cycles[i].Name, name, StringComparison.OrdinalIgnoreCase))
                    return Cycles[i];
            }
            return null;
        }

        private void Index(string name, BusSignal s)
        {
            if (name.Length > 0 && !_byName.ContainsKey(name))
                _byName[name] = s;
        }

        private static string? Fact(JsonElement e, string name)
        {
            return e.TryGetProperty(name, out JsonElement f) ? Str(f, "value") : null;
        }

        private static string? Str(JsonElement e, string name)
        {
            if (e.ValueKind != JsonValueKind.Object || !e.TryGetProperty(name, out JsonElement v))
                return null;
            return v.ValueKind == JsonValueKind.String ? v.GetString() : v.ValueKind == JsonValueKind.Number ? v.GetRawText() : null;
        }
    }
}
