//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text;

namespace RetroSchematic.Model
{
    /// <summary>
    /// What <see cref="SheetCheck.Run"/> found.
    /// </summary>
    public sealed class SheetCheckResult
    {
        /// <summary>
        /// Null when the reader accepts the sheet, else why it refuses it.
        /// </summary>
        public string? Invalid { get; set; }

        /// <summary>
        /// Real faults: a pin the chip does not have, a power or ground pin on a signal that is not
        /// a supply. Each line names the level, the pin and the signal.
        /// </summary>
        public List<string> Problems { get; } = new();

        /// <summary>
        /// Signals whose drivers do not fit together, from the pin roles and output types in the chip files: two
        /// push-pull outputs on one line, a push-pull output with an open-collector or three-state one, an output on a
        /// supply, an open-collector line with nothing that pulls it up, a line with only inputs and nothing that drives
        /// it. On a drawing read by hand these usually point at a misread pin number, or at an error in the drawing.
        /// </summary>
        public List<string> Signals { get; } = new();

        /// <summary>
        /// Part types with no chip file in the catalogue (their pins are not checked), sorted.
        /// </summary>
        public List<string> Missing { get; } = new();

        /// <summary>
        /// For each type in <see cref="Missing"/>, the parts that use it: the part on the top
        /// level (13D), BLOCK/13D inside a block.
        /// </summary>
        public SortedDictionary<string, List<string>> MissingParts { get; } = new(StringComparer.Ordinal);

        /// <summary>
        /// Gate pins that are on no signal (level, gate and pin). Not a fault by itself: a pin
        /// can be left open on purpose (an unused input, or a pin not settled from the drawing).
        /// </summary>
        public List<string> Unconnected { get; } = new();

        /// <summary>
        /// How many levels were checked: the top level and every block.
        /// </summary>
        public int Levels { get; set; }

        /// <summary>
        /// How many parts, on every level.
        /// </summary>
        public int Parts { get; set; }

        /// <summary>
        /// How many signals, on every level.
        /// </summary>
        public int Nets { get; set; }

        /// <summary>
        /// How many pins on signals, on every level.
        /// </summary>
        public int Pins { get; set; }

        /// <summary>
        /// True when the sheet is valid and has no problems.
        /// </summary>
        public bool Ok => Invalid == null && Problems.Count == 0;
    }

    /// <summary>
    /// Checks a whole sheet (top level and every block) against the reader and the chip
    /// catalogue. The same check for the command-line tool (<c>check</c>) and the MCP server
    /// (<c>check_sheet</c>).
    /// </summary>
    public static class SheetCheck
    {
        /// <summary>
        /// The names a power or ground pin may be on: the reading supply names, and 5V.
        /// </summary>
        public static readonly HashSet<string> SupplyNets = new(StringComparer.Ordinal) { "+5V", "5V", "GND", "12V", "+12V", "-12V", "5VSTBY" };

        /// <summary>
        /// Checks the sheet:
        /// <para>
        /// - the reader accepts it (written out and read back, as a save does);
        /// - every chip pin on a signal exists on the chip, when the catalogue has its file (with
        ///   the 74 family rule of <see cref="ChipCatalog.Get"/>);
        /// - a power or ground pin is only on a supply signal (<see cref="SupplyNets"/>, or a
        ///   signal marked <c>supply</c> in the file);
        /// - the types with no chip file, and the gate pins on no signal, are listed.
        /// </para>
        /// </summary>
        /// <param name="root">
        /// The whole sheet.
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue, or null (then only the reader's check is made).
        /// </param>
        /// <returns>
        /// What was found.
        /// </returns>
        public static SheetCheckResult Run(Netlist root, ChipCatalog? catalog)
        {
            SheetCheckResult r = new();
            // writing sets the format version the file would get; a check must not change the sheet
            int version = root.FormatVersion;
            try
            {
                NetlistReader.Parse(NetlistReader.Write(root));
            }
            catch (NetlistException e)
            {
                r.Invalid = e.Message;
            }
            finally
            {
                root.FormatVersion = version;
            }
            // chip types named only by a candidate symbol: never read (docs/ADDING-A-SYMBOL.md)
            HashSet<string> candidates = catalog == null ? new HashSet<string>(StringComparer.Ordinal) : CandidateSymbols.ChipTypes(catalog.Folder);
            Level(r, "top", "", root.Parts, root.Gates, root.Nets, null, catalog, candidates);
            for (int i = 0; root.Blocks != null && i < root.Blocks.Count; i++)
            {
                BlockDefinition b = root.Blocks[i];
                // a line on a port leaves the block: it may be driven or pulled up outside, on another page
                HashSet<string> leaves = new(StringComparer.Ordinal);
                for (int p = 0; p < b.Ports.Count; p++)
                {
                    for (int s = 0; s < b.Ports[p].Signals.Count; s++)
                        leaves.Add(b.Ports[p].Signals[s].Net);
                }
                Level(r, "block " + b.Name, b.Name + "/", b.Parts, b.Gates, b.Nets, leaves, catalog, candidates);
            }
            // a stored layout that places something no longer in the sheet (docs/FORMAT.md,
            // "Several layouts"): the place is kept and not used, and said here
            List<string> stale = SheetLayouts.Stale(root);
            for (int i = 0; i < stale.Count; i++)
                r.Problems.Add(stale[i]);
            r.Missing.AddRange(r.MissingParts.Keys);
            return r;
        }

        /// <summary>
        /// The result in words: counts, every problem, the missing types and the open gate pins.
        /// </summary>
        /// <param name="r">
        /// The result.
        /// </param>
        /// <returns>
        /// The report, one fact per line.
        /// </returns>
        public static string Report(SheetCheckResult r)
        {
            StringBuilder sb = new();
            sb.Append(CultureInfo.InvariantCulture, $"{r.Levels} level(s), {r.Parts} parts, {r.Nets} signals, {r.Pins} pins.\n");
            if (r.Invalid != null)
                sb.Append("NOT VALID: ").Append(r.Invalid).Append('\n');
            for (int i = 0; i < r.Problems.Count; i++)
                sb.Append("PROBLEM ").Append(r.Problems[i]).Append('\n');
            for (int i = 0; i < r.Signals.Count; i++)
                sb.Append("SIGNAL ").Append(r.Signals[i]).Append('\n');
            if (r.Missing.Count > 0)
                sb.Append("No chip file (pins not checked): ").Append(string.Join(" ", r.Missing)).Append('\n');
            if (r.Unconnected.Count > 0)
                sb.Append(r.Unconnected.Count.ToString(CultureInfo.InvariantCulture)).Append(" gate pin(s) on no signal: ").Append(string.Join(" ", r.Unconnected)).Append('\n');
            sb.Append(r.Problems.Count.ToString(CultureInfo.InvariantCulture)).Append(" problem(s)").Append(r.Invalid == null ? "" : ", and the sheet is not valid").Append('\n');
            return sb.ToString();
        }

        // prefix: the part's name as listed starts with it: empty on the top level (13D), BLOCK/
        // inside a block (BLOCK/13D); leaves: inside a block, the nets its ports carry out of it (null on the top level)
        private static void Level(SheetCheckResult r, string level, string prefix, List<Part> parts, List<Gate> gates, List<Net> nets, HashSet<string>? leaves, ChipCatalog? catalog, HashSet<string> candidates)
        {
            r.Levels++;
            r.Parts += parts.Count;
            r.Nets += nets.Count;
            Dictionary<string, Part> byRef = new(StringComparer.Ordinal);
            for (int i = 0; i < parts.Count; i++)
            {
                byRef[parts[i].Ref] = parts[i];
                if (candidates.Contains(parts[i].Type) && parts[i].Confidence == Confidence.Read)
                    r.Problems.Add(level + ": " + parts[i].Ref + " is a " + parts[i].Type + ", whose symbol is a candidate not yet approved (catalog/candidates), so it can be inferred but not read");
                // a chip file, or a passive part with its file (the same rule as the reading check)
                if (catalog == null || catalog.Get(parts[i].Type) != null || PassiveParts.HasPassiveFile(parts[i].Type, catalog.Folder))
                    continue;
                if (!r.MissingParts.TryGetValue(parts[i].Type, out List<string>? users))
                {
                    users = new List<string>();
                    r.MissingParts.Add(parts[i].Type, users);
                }
                users.Add(prefix + parts[i].Ref);
            }
            HashSet<string> onNet = new(StringComparer.Ordinal);
            for (int i = 0; i < nets.Count; i++)
            {
                Net n = nets[i];
                Tally tally = new();
                // the line goes on through a block port: what drives or pulls it may be outside the block
                if (leaves != null && leaves.Contains(n.Name))
                    tally.Other = true;
                for (int j = 0; j < n.Pins.Count; j++)
                {
                    string at = n.Pins[j].At;
                    r.Pins++;
                    onNet.Add(at);
                    int dot = at.LastIndexOf('.');
                    if (dot <= 0)
                    {
                        tally.Other = true;
                        continue;
                    }
                    string reference = at.Substring(0, dot);
                    if (n.Pins[j].Confidence == Confidence.Read && byRef.TryGetValue(reference, out Part? candidatePart) && candidates.Contains(candidatePart.Type))
                        r.Problems.Add(level + ": " + at + " on " + n.Name + " is read, but " + reference + " is a " + candidatePart.Type + ", whose symbol is a candidate not yet approved (catalog/candidates)");
                    if (ConnectorPins.IsConnector(reference) || !byRef.TryGetValue(reference, out Part? part) || catalog == null)
                    {
                        // a connector pin (the line goes off the card) or a part with no chip file: it may drive or
                        // pull the line, so the line is not judged as having only inputs
                        tally.Other = true;
                        continue;
                    }
                    ChipInfo? chip = catalog.Get(part.Type);
                    if (chip == null)
                    {
                        // a resistor, switch, strap or capacitor
                        tally.Other = true;
                        if (PassiveParts.KindOf(part.Type) == PassiveKind.Resistor || PassiveParts.KindOf(part.Type) == PassiveKind.ResistorNetwork)
                            tally.Resistor = true;
                        continue;
                    }
                    if (!int.TryParse(at.AsSpan(dot + 1), NumberStyles.None, CultureInfo.InvariantCulture, out int number))
                        continue;
                    string? role = null;
                    for (int k = 0; k < chip.Pins.Count && role == null; k++)
                    {
                        if (chip.Pins[k].Number == number)
                            role = chip.Pins[k].Role;
                    }
                    if (role != null && role == "output")
                        tally.Output(at, OutputTypeOf(chip, number));
                    else if (role == "input" || role == "clock" || role == "enable")
                        tally.Inputs++;
                    if (role == null)
                        r.Problems.Add(level + ": " + at + " on " + n.Name + ": a " + part.Type + (chip.ReadFrom != null ? " (pins from " + chip.ReadFrom + ")" : "") + " has no pin " + number.ToString(CultureInfo.InvariantCulture));
                    else if ((role == "power" || role == "ground") && !SupplyNets.Contains(n.Name) && n.Supply != true)
                        r.Problems.Add(level + ": " + at + " is a " + role + " pin of " + part.Type + " but is on signal " + n.Name);
                }
                Judge(r, level, n, tally);
            }
            for (int i = 0; i < gates.Count; i++)
            {
                Gate g = gates[i];
                for (int k = 0; k <= g.Inputs.Count; k++)
                {
                    int pin = k < g.Inputs.Count ? g.Inputs[k] : g.Output;
                    string at = g.Part + "." + pin.ToString(CultureInfo.InvariantCulture);
                    if (!onNet.Contains(at))
                        r.Unconnected.Add(prefix + at);
                }
            }
        }

        // the output type of a chip pin: totem-pole, three-state, open-collector, open-collector-high-voltage, passive
        private static string OutputTypeOf(ChipInfo chip, int number)
        {
            for (int k = 0; k < chip.Pins.Count; k++)
            {
                if (chip.Pins[k].Number == number)
                    return chip.Pins[k].OutputType;
            }
            return "";
        }

        // the drivers of one signal do not fit together (SheetCheckResult.Signals)
        private static void Judge(SheetCheckResult r, string level, Net n, Tally t)
        {
            bool supply = SupplyNets.Contains(n.Name) || n.Supply == true;
            string where = level + ": signal " + n.Name + ": ";
            if (supply)
            {
                if (t.All.Count > 0)
                    r.Signals.Add(where + "output " + string.Join(", ", t.All) + " is on a supply; an output tied to a supply is a short when it drives the other level - a misread pin number or a drawing error?");
                return;
            }
            if (t.Push.Count >= 2)
                r.Signals.Add(where + "push-pull outputs " + string.Join(", ", t.Push) + " are tied together; two of them fight when they disagree - one pin number or wire is probably wrong");
            if (t.Push.Count >= 1 && (t.Open.Count > 0 || t.Three.Count > 0))
                r.Signals.Add(where + "push-pull output " + string.Join(", ", t.Push) + " shares the line with " + string.Join(", ", t.Open) + (t.Open.Count > 0 && t.Three.Count > 0 ? ", " : "") + string.Join(", ", t.Three)
                    + "; a push-pull output cannot share a line - a pin number or wire is probably wrong");
            if (t.Open.Count > 0 && t.Push.Count == 0 && !t.Resistor && !t.Other)
                r.Signals.Add(where + "open-collector output " + string.Join(", ", t.Open) + " has nothing that pulls the line up (no resistor, no connector pin)");
            if (t.All.Count == 0 && t.Inputs > 0 && !t.Other)
                r.Signals.Add(where + t.Inputs.ToString(CultureInfo.InvariantCulture) + " input(s) and nothing that drives the line (no output, resistor, switch or connector pin) - a missed output or a misread pin number?");
        }

        // what is on one signal: its outputs by type, its inputs, and anything else (connector, resistor, switch)
        private sealed class Tally
        {
            public List<string> All { get; } = new();

            public List<string> Push { get; } = new();

            public List<string> Open { get; } = new();

            public List<string> Three { get; } = new();

            public int Inputs { get; set; }

            public bool Other { get; set; }

            public bool Resistor { get; set; }

            public void Output(string at, string type)
            {
                // an open collector with its own pull-up resistor inside the chip (7447 BI/RBO):
                // the line has its pull-up, so "nothing pulls the line up" does not apply
                if (type == "open-collector-pull-up")
                    Resistor = true;
                // a passive output (a resistor inside a chip) neither drives nor fights
                if (type == "passive")
                    return;
                All.Add(at);
                if (type == "three-state")
                    Three.Add(at);
                else if (type.StartsWith("open-collector", StringComparison.Ordinal) || type == "open-emitter")
                    Open.Add(at);
                else
                    Push.Add(at);
            }
        }
    }
}
