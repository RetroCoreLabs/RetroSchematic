//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using System.Text.Json;
using System.Text.Json.Serialization;
using System.Text.Json.Serialization.Metadata;

namespace RetroSchematic.Model
{
    /// <summary>
    /// Reads a netlist file and checks it (docs/FORMAT.md, "Checks a reader makes").
    /// A file of an unknown format version is refused, never guessed at.
    /// </summary>
    public static class NetlistReader
    {
        /// <summary>
        /// The format version of a design with one level (no blocks): new sheets start here.
        /// </summary>
        public const int SupportedFormatVersion = 1;

        /// <summary>
        /// The format version of a design with blocks or instances: version 2 adds blocks.
        /// </summary>
        public const int BlocksFormatVersion = 2;

        /// <summary>
        /// The format version of a card with pages, the newest this reader understands: version 3
        /// adds a card's pages.
        /// </summary>
        public const int PagesFormatVersion = 3;

        private static readonly JsonSerializerOptions s_options = new()
        {
            PropertyNamingPolicy = JsonNamingPolicy.CamelCase,
            ReadCommentHandling = JsonCommentHandling.Skip,
            UnmappedMemberHandling = JsonUnmappedMemberHandling.Disallow,
            WriteIndented = true,
            // an absent optional field is left out, not written as null, so a written file
            // matches the schema (which has no null values)
            DefaultIgnoreCondition = JsonIgnoreCondition.WhenWritingNull,
            // the file is read by people: '>', '+', quotes and apostrophes are written as they
            // are, not as > escapes (the text is a file, never put into a web page)
            Encoder = System.Text.Encodings.Web.JavaScriptEncoder.UnsafeRelaxedJsonEscaping,
            Converters = { new JsonStringEnumConverter(JsonNamingPolicy.KebabCaseLower, allowIntegerValues: false) },
            // the JSON code made by the compiler (SheetJsonContext), not reflection: a trimmed
            // build keeps working, and a type not listed there fails loudly
            TypeInfoResolver = SheetJsonContext.Default,
        };

        // The JSON code for one type, from the compiler-made list (SheetJsonContext) with the
        // options above; a type missing from that list throws NotSupportedException here.
        private static JsonTypeInfo<T> Info<T>() => (JsonTypeInfo<T>)s_options.GetTypeInfo(typeof(T));

        /// <summary>
        /// Read and check a file: .rsc (text), .rsx (zipped) or an old .json, told apart by
        /// content (<see cref="SheetFile"/>).
        /// </summary>
        /// <param name="path">
        /// The sheet file.
        /// </param>
        /// <returns>
        /// The checked netlist.
        /// </returns>
        public static Netlist ReadFile(string path) => Parse(SheetFile.ReadText(path));

        /// <summary>
        /// Read and check JSON text.
        /// </summary>
        /// <param name="json">
        /// The file's text.
        /// </param>
        /// <returns>
        /// The checked netlist.
        /// </returns>
        /// <exception cref="NetlistException">
        /// The text is not JSON, not a netlist, of a format version this reader does not know, or
        /// fails one of the checks.
        /// </exception>
        public static Netlist Parse(string json)
        {
            // Look at the header first, so a newer file gets a version message and not a field error.
            JsonDocument header;
            try
            {
                header = JsonDocument.Parse(json);
            }
            catch (JsonException e)
            {
                throw new NetlistException("Invalid netlist: " + e.Message, e);
            }
            using (header)
            {
                JsonElement root = header.RootElement;
                if (root.ValueKind != JsonValueKind.Object)
                    throw new NetlistException("Not an ND netlist file: the text is not a JSON object.");
                if (!root.TryGetProperty("format", out JsonElement format) || format.ValueKind != JsonValueKind.String || format.GetString() != "nd-netlist")
                    throw new NetlistException("Not an ND netlist file: \"format\" must be \"nd-netlist\".");
                if (!root.TryGetProperty("formatVersion", out JsonElement version) || version.ValueKind != JsonValueKind.Number)
                    throw new NetlistException("\"formatVersion\" is missing.");
                if (!version.TryGetInt32(out int v))
                    throw new NetlistException("\"formatVersion\" " + version.GetRawText() + " is not a whole number.");
                if (v != SupportedFormatVersion && v != BlocksFormatVersion && v != PagesFormatVersion)
                    throw new NetlistException($"Format version {v} is not supported; this reader knows versions {SupportedFormatVersion}, {BlocksFormatVersion} and {PagesFormatVersion}.");
                if (v == SupportedFormatVersion && (root.TryGetProperty("blocks", out _) || root.TryGetProperty("instances", out _)))
                    throw new NetlistException("A version 1 file cannot have blocks or instances; they need format version 2.");
            }

            Netlist? netlist;
            try
            {
                netlist = JsonSerializer.Deserialize(json, Info<Netlist>());
            }
            catch (JsonException e)
            {
                throw new NetlistException("Invalid netlist: " + e.Message, e);
            }
            if (netlist == null)
                throw new NetlistException("Empty netlist file.");

            Check(netlist);
            CardPages.Check(netlist);
            SymbolBoxes.Check(netlist);
            CardCheck.Check(netlist);
            ReviewBoxes.Check(netlist);
            CheckPhotos(netlist);
            CheckConnectorBoxes(netlist);
            CheckLayouts(netlist);
            return netlist;
        }

        // a photo's place in the ND PCB catalogue (photos[].catalogueFile), when given, is a folder
        // and a file name: the web address of the picture is built from it
        private static void CheckPhotos(Netlist netlist)
        {
            for (int i = 0; netlist.Photos != null && i < netlist.Photos.Count; i++)
            {
                string? at = netlist.Photos[i].CatalogueFile;
                if (at == null)
                    continue;
                string? problem = PcbCatalogue.CatalogueFileProblem(at);
                if (problem != null)
                    throw new NetlistException("Photo " + (i + 1).ToString(System.Globalization.CultureInfo.InvariantCulture) + " (" + netlist.Photos[i].File + "): " + problem + ".");
            }
        }

        // the boxes of their own of each connector (connectors[].boxes): a name each, unique in
        // its connector; pins that can be read; a side and a pin side from the allowed words; no
        // pin in two boxes
        private static void CheckConnectorBoxes(Netlist netlist)
        {
            for (int i = 0; netlist.Connectors != null && i < netlist.Connectors.Count; i++)
            {
                ConnectorUse use = netlist.Connectors[i];
                HashSet<string> names = new(StringComparer.Ordinal);
                List<(int First, int Last)> all = new();
                for (int b = 0; use.Boxes != null && b < use.Boxes.Count; b++)
                {
                    ConnectorBox box = use.Boxes[b];
                    string where = $"Connector {use.Ref}, box \"{box.Name}\"";
                    if (!ConnectorBox.IsName(box.Name))
                        throw new NetlistException($"{where}: a box name is letters, digits, - and _.");
                    if (!names.Add(box.Name))
                        throw new NetlistException($"{where} is named twice.");
                    string? problem = ConnectorBox.TryParseRanges(box.Pins, out List<(int First, int Last)> ranges);
                    if (problem != null)
                        throw new NetlistException($"{where}: {problem}.");
                    for (int r = 0; r < ranges.Count; r++)
                    {
                        for (int k = 0; k < all.Count; k++)
                        {
                            if (ranges[r].First <= all[k].Last && all[k].First <= ranges[r].Last)
                                throw new NetlistException($"{where}: its pins are also in another box of the connector.");
                        }
                    }
                    all.AddRange(ranges);
                    if (box.Side != null && box.Side != "left" && box.Side != "right")
                        throw new NetlistException($"{where}: the side is left or right, not \"{box.Side}\".");
                    if (box.PinSide != null && box.PinSide != "left" && box.PinSide != "right" && box.PinSide != "top" && box.PinSide != "bottom")
                        throw new NetlistException($"{where}: the pin side is left, right, top or bottom, not \"{box.PinSide}\".");
                }
            }
        }

        // the named layouts (docs/FORMAT.md, "Several layouts"): the names first, then each
        // stored layout is put into a copy of the sheet and that copy gets the same checks as the
        // sheet itself, so a stored layout can hold nothing the sheet's own fields could not
        private static void CheckLayouts(Netlist netlist)
        {
            SheetLayouts.CheckNames(netlist);
            for (int i = 0; netlist.Layouts != null && i < netlist.Layouts.Count; i++)
            {
                NamedLayout l = netlist.Layouts[i];
                if (l.Name == netlist.LayoutName)
                    continue;
                if (netlist.FormatVersion == SupportedFormatVersion && (l.Instances != null || l.Ports != null || l.Blocks != null))
                    throw new NetlistException($"Layout \"{l.Name}\": a version 1 file has no blocks, so its layouts have no instance, port or block places.");
                Netlist trial = Clone(netlist);
                trial.FormatVersion = netlist.FormatVersion;
                trial.Layouts = null;
                trial.LayoutName = null;
                SheetLayouts.Apply(trial, l);
                try
                {
                    Check(trial);
                    CardPages.Check(trial);
                }
                catch (NetlistException e)
                {
                    throw new NetlistException($"Layout \"{l.Name}\": " + e.Message, e);
                }
            }
        }

        /// <summary>
        /// Write a netlist as JSON in the file's own style.
        /// </summary>
        /// <param name="netlist">
        /// The netlist to write.
        /// </param>
        /// <returns>
        /// The JSON text.
        /// </returns>
        public static string Write(Netlist netlist)
        {
            // version 3 exactly when the card has a pages list; else version 2 exactly when the
            // design has blocks or instances (docs/FORMAT.md)
            bool blocks = (netlist.Blocks != null && netlist.Blocks.Count > 0) || (netlist.Instances != null && netlist.Instances.Count > 0);
            bool pages = netlist.Pages != null && netlist.Pages.Count > 0;
            netlist.FormatVersion = pages ? PagesFormatVersion : blocks ? BlocksFormatVersion : SupportedFormatVersion;
            return JsonSerializer.Serialize(netlist, Info<Netlist>());
        }

        /// <summary>
        /// A deep copy of any part of a netlist, made by writing it as JSON and reading it back.
        /// </summary>
        /// <typeparam name="T">
        /// The type copied, such as <see cref="BlockDefinition"/>.
        /// </typeparam>
        /// <param name="value">
        /// The value.
        /// </param>
        /// <returns>
        /// The copy.
        /// </returns>
        public static T Clone<T>(T value) => JsonSerializer.Deserialize(JsonSerializer.Serialize(value, Info<T>()), Info<T>())!;

        /// <summary>
        /// Any part of a netlist as JSON, in the file's own style (field names and values as in
        /// docs/FORMAT.md).
        /// </summary>
        /// <typeparam name="T">
        /// The type written, such as <see cref="BoardSection"/>.
        /// </typeparam>
        /// <param name="value">
        /// The value.
        /// </param>
        /// <returns>
        /// The JSON text.
        /// </returns>
        public static string ToJson<T>(T value) => JsonSerializer.Serialize(value, Info<T>());

        /// <summary>
        /// Reads any part of a netlist from JSON in the file's own style. An unknown field is
        /// refused, as in a sheet file.
        /// </summary>
        /// <typeparam name="T">
        /// The type read.
        /// </typeparam>
        /// <param name="json">
        /// The JSON text.
        /// </param>
        /// <returns>
        /// The value.
        /// </returns>
        /// <exception cref="NetlistException">
        /// The text is not valid for the type.
        /// </exception>
        public static T FromJson<T>(string json)
        {
            try
            {
                return JsonSerializer.Deserialize(json, Info<T>()) ?? throw new NetlistException("Empty JSON.");
            }
            catch (JsonException e)
            {
                throw new NetlistException("Invalid JSON: " + e.Message, e);
            }
        }

        /// <summary>
        /// The signal a reference names on a level, or null: the first of that name when no
        /// level is given.
        /// </summary>
        /// <param name="nets">
        /// The level's signals.
        /// </param>
        /// <param name="r">
        /// The reference.
        /// </param>
        /// <returns>
        /// The signal, or null.
        /// </returns>
        public static Net? FindNet(List<Net> nets, SignalRef r)
        {
            for (int i = 0; i < nets.Count; i++)
            {
                if (nets[i].Name == r.Net && (r.Active == null || r.Active == nets[i].Active))
                    return nets[i];
            }
            return null;
        }

        private static void Check(Netlist netlist)
        {
            List<BlockDefinition>? blocks = netlist.Blocks;
            // "serves" names a board position (docs/FORMAT.md): the chip is on the card whichever
            // level of the drawing it was put in, so it is looked for in the whole file
            HashSet<string> allParts = new(StringComparer.Ordinal);
            for (int i = 0; i < netlist.Parts.Count; i++)
                allParts.Add(netlist.Parts[i].Ref);
            for (int i = 0; blocks != null && i < blocks.Count; i++)
            {
                for (int k = 0; k < blocks[i].Parts.Count; k++)
                    allParts.Add(blocks[i].Parts[k].Ref);
            }
            CheckLevel("the top level", netlist.Parts, netlist.Gates, netlist.Nets, allParts);
            Dictionary<string, BlockDefinition> byName = new(StringComparer.Ordinal);
            for (int i = 0; blocks != null && i < blocks.Count; i++)
            {
                if (!byName.TryAdd(blocks[i].Name, blocks[i]))
                    throw new NetlistException($"Block {blocks[i].Name} is defined twice.");
            }
            CheckInstances("the top level", netlist.Instances, netlist.Nets, byName);
            for (int i = 0; blocks != null && i < blocks.Count; i++)
            {
                BlockDefinition b = blocks[i];
                string where = "block " + b.Name;
                CheckLevel(where, b.Parts, b.Gates, b.Nets, allParts);
                CheckInstances(where, b.Instances, b.Nets, byName);
                HashSet<string> ports = new(StringComparer.Ordinal);
                HashSet<Net> carried = new(ReferenceEqualityComparer.Instance);
                for (int p = 0; p < b.Ports.Count; p++)
                {
                    BlockPort port = b.Ports[p];
                    if (!ports.Add(port.Name))
                        throw new NetlistException($"{where}: port {port.Name} is listed twice.");
                    if (port.Signals.Count == 0)
                        throw new NetlistException($"{where}: port {port.Name} carries no signal.");
                    for (int s = 0; s < port.Signals.Count; s++)
                    {
                        Net net = FindNet(b.Nets, port.Signals[s])
                            ?? throw new NetlistException($"{where}: port {port.Name} names signal {port.Signals[s].Net}, which is not in the block.");
                        if (!carried.Add(net))
                            throw new NetlistException($"{where}: signal {net.Name} is on two ports.");
                    }
                }
            }
            // no block may contain itself, directly or through others
            for (int i = 0; blocks != null && i < blocks.Count; i++)
                CheckNoLoop(blocks[i], byName, new List<string>());
            CheckSwitches(netlist);
            CheckBlockOffsets(netlist, byName);
            CheckLabels("the top level", netlist.Layout?.Labels);
            for (int i = 0; blocks != null && i < blocks.Count; i++)
                CheckLabels("block " + blocks[i].Name, blocks[i].Layout?.Labels);
        }

        /// <summary>
        /// The label places of one level (<c>layout.labels</c>, docs/FORMAT.md): each names a
        /// signal and a pin, a pin at most once, at whole mm. Whether the pin is still on that
        /// signal is not checked here: like a stored wire path, a label place that no longer
        /// fits is not used by the drawing and stays in the file.
        /// </summary>
        private static void CheckLabels(string where, List<LabelPlace>? labels)
        {
            if (labels == null)
                return;
            HashSet<string> seen = new(StringComparer.Ordinal);
            for (int i = 0; i < labels.Count; i++)
            {
                LabelPlace l = labels[i];
                if (string.IsNullOrWhiteSpace(l.Net) || string.IsNullOrWhiteSpace(l.Pin))
                    throw new NetlistException($"{where}: every layout.labels entry needs a net and a pin.");
                if (!seen.Add(l.Pin))
                    throw new NetlistException($"{where}: layout.labels places the label of pin {l.Pin} twice.");
                if (!double.IsFinite(l.X) || !double.IsFinite(l.Y) || l.X != Math.Round(l.X) || l.Y != Math.Round(l.Y))
                    throw new NetlistException($"{where}: layout.labels: the label of pin {l.Pin} must be at whole mm.");
            }
        }

        /// <summary>
        /// The frame places of the whole-card plane (<c>layout.blocks</c>, docs/FORMAT.md): on the
        /// top level only, each naming a block of the file once, at 0 or more on both axes.
        /// </summary>
        private static void CheckBlockOffsets(Netlist netlist, Dictionary<string, BlockDefinition> byName)
        {
            for (int i = 0; netlist.Blocks != null && i < netlist.Blocks.Count; i++)
            {
                if (netlist.Blocks[i].Layout?.Blocks != null)
                    throw new NetlistException($"Block {netlist.Blocks[i].Name}: layout.blocks is only allowed on the top level.");
            }
            List<BlockOffset>? offsets = netlist.Layout?.Blocks;
            if (offsets == null)
                return;
            if (netlist.FormatVersion == SupportedFormatVersion)
                throw new NetlistException("A version 1 file cannot have layout.blocks; it has no blocks.");
            HashSet<string> seen = new(StringComparer.Ordinal);
            for (int i = 0; i < offsets.Count; i++)
            {
                BlockOffset o = offsets[i];
                if (!byName.ContainsKey(o.Block))
                    throw new NetlistException($"layout.blocks names block {o.Block}, which is not in the file.");
                if (!seen.Add(o.Block))
                    throw new NetlistException($"layout.blocks places block {o.Block} twice.");
                if (!double.IsFinite(o.X) || !double.IsFinite(o.Y) || o.X < 0 || o.Y < 0)
                    throw new NetlistException($"layout.blocks: block {o.Block} must be at 0 or more on both axes.");
            }
        }

        /// <summary>
        /// A switch block in the <c>switches</c> section and a switch block part with the same
        /// reference are one thing: the part carries the pins, the section the meaning of each
        /// lever. They must agree: the part is a <c>SW-DIP-n</c> with n = <c>leverCount</c>, every
        /// lever number is 1 to n, and a lever's signal is on one of that lever's two pins when
        /// those pins are wired.
        /// </summary>
        private static void CheckSwitches(Netlist netlist)
        {
            for (int i = 0; netlist.Switches != null && i < netlist.Switches.Count; i++)
            {
                SwitchBlock s = netlist.Switches[i];
                Part? part = null;
                List<Net>? nets = null;
                for (int j = 0; part == null && j < netlist.Parts.Count; j++)
                {
                    if (netlist.Parts[j].Ref == s.Ref)
                    {
                        part = netlist.Parts[j];
                        nets = netlist.Nets;
                    }
                }
                for (int b = 0; part == null && netlist.Blocks != null && b < netlist.Blocks.Count; b++)
                {
                    for (int j = 0; part == null && j < netlist.Blocks[b].Parts.Count; j++)
                    {
                        if (netlist.Blocks[b].Parts[j].Ref == s.Ref)
                        {
                            part = netlist.Blocks[b].Parts[j];
                            nets = netlist.Blocks[b].Nets;
                        }
                    }
                }
                if (part == null)
                    continue;
                if (PassiveParts.KindOf(part.Type) != PassiveKind.SwitchBlock)
                    throw new NetlistException($"Switch block {s.Ref}: part {s.Ref} is a {part.Type}, not a switch block (SW-DIP-n).");
                int levers = PassiveParts.CountOf(part.Type);
                if (levers != s.LeverCount)
                    throw new NetlistException($"Switch block {s.Ref}: the switches section says {s.LeverCount} levers, the part {part.Type} has {levers}.");
                for (int k = 0; k < s.Levers.Count; k++)
                {
                    SwitchLever lever = s.Levers[k];
                    if (lever.Number < 1 || lever.Number > levers)
                        throw new NetlistException($"Switch block {s.Ref}: lever {lever.Number} is not 1 to {levers}.");
                    if (string.IsNullOrEmpty(lever.Signal))
                        continue;
                    PassiveParts.LeverPins(levers, lever.Number, out int first, out int second);
                    Net? a = NetAt(nets!, s.Ref + "." + first.ToString(System.Globalization.CultureInfo.InvariantCulture));
                    Net? z = NetAt(nets!, s.Ref + "." + second.ToString(System.Globalization.CultureInfo.InvariantCulture));
                    if ((a != null || z != null) && (a == null || a.Name != lever.Signal) && (z == null || z.Name != lever.Signal))
                        throw new NetlistException($"Switch block {s.Ref}: lever {lever.Number} is said to set {lever.Signal}, but its pins {first} and {second} carry {(a == null ? "nothing" : a.Name)} and {(z == null ? "nothing" : z.Name)}.");
                }
            }
        }

        private static Net? NetAt(List<Net> nets, string at)
        {
            for (int i = 0; i < nets.Count; i++)
            {
                for (int j = 0; j < nets[i].Pins.Count; j++)
                {
                    if (nets[i].Pins[j].At == at)
                        return nets[i];
                }
            }
            return null;
        }

        private static void CheckInstances(string where, List<BlockInstance>? instances, List<Net> nets, Dictionary<string, BlockDefinition> blocks)
        {
            HashSet<string> names = new(StringComparer.Ordinal);
            for (int i = 0; instances != null && i < instances.Count; i++)
            {
                BlockInstance inst = instances[i];
                if (!names.Add(inst.Name))
                    throw new NetlistException($"{where}: instance {inst.Name} is listed twice.");
                if (!blocks.TryGetValue(inst.Block, out BlockDefinition? b))
                    throw new NetlistException($"{where}: instance {inst.Name} is of block {inst.Block}, which is not defined.");
                HashSet<string> done = new(StringComparer.Ordinal);
                for (int c = 0; inst.Connections != null && c < inst.Connections.Count; c++)
                {
                    PortConnection pc = inst.Connections[c];
                    BlockPort? port = null;
                    for (int p = 0; p < b.Ports.Count && port == null; p++)
                    {
                        if (b.Ports[p].Name == pc.Port)
                            port = b.Ports[p];
                    }
                    if (port == null)
                        throw new NetlistException($"{where}: instance {inst.Name} connects port {pc.Port}, which block {b.Name} does not have.");
                    if (!done.Add(pc.Port))
                        throw new NetlistException($"{where}: instance {inst.Name} connects port {pc.Port} twice.");
                    if (pc.Nets.Count != port.Signals.Count)
                        throw new NetlistException($"{where}: instance {inst.Name} port {pc.Port} is {port.Signals.Count} wide but is given {pc.Nets.Count} signals.");
                    for (int n = 0; n < pc.Nets.Count; n++)
                    {
                        if (FindNet(nets, pc.Nets[n]) == null)
                            throw new NetlistException($"{where}: instance {inst.Name} port {pc.Port} names signal {pc.Nets[n].Net}, which is not on that level.");
                    }
                }
            }
        }

        private static void CheckNoLoop(BlockDefinition b, Dictionary<string, BlockDefinition> blocks, List<string> path)
        {
            if (path.Contains(b.Name))
                throw new NetlistException("Block " + b.Name + " contains itself: " + string.Join(" > ", path) + " > " + b.Name + ".");
            path.Add(b.Name);
            for (int i = 0; b.Instances != null && i < b.Instances.Count; i++)
            {
                if (blocks.TryGetValue(b.Instances[i].Block, out BlockDefinition? inner))
                    CheckNoLoop(inner, blocks, path);
            }
            path.RemoveAt(path.Count - 1);
        }

        private static void CheckLevel(string where, List<Part> partList, List<Gate> gateList, List<Net> netList, HashSet<string> allParts)
        {
            HashSet<string> parts = new(StringComparer.Ordinal);
            // a passive part's pins are known from its type alone (PassiveParts)
            Dictionary<string, int> passivePins = new(StringComparer.Ordinal);
            for (int i = 0; i < partList.Count; i++)
            {
                if (!parts.Add(partList[i].Ref))
                    throw new NetlistException($"Part {partList[i].Ref} is listed twice in {where}.");
                if (PassiveParts.IsPassive(partList[i].Type))
                    passivePins[partList[i].Ref] = PassiveParts.Pins(partList[i].Type).Count;
                else if (partList[i].Value != null || partList[i].Tolerance != null || partList[i].ValueConfidence != null)
                    throw new NetlistException($"Part {partList[i].Ref} is a {partList[i].Type}; only a passive part has a value or tolerance.");
                if (partList[i].Serves != null && !PassiveParts.IsPassive(partList[i].Type))
                    throw new NetlistException($"Part {partList[i].Ref}: only a passive part names a chip it serves.");
            }
            for (int i = 0; i < partList.Count; i++)
            {
                string? serves = partList[i].Serves;
                if (serves != null && !allParts.Contains(serves))
                    throw new NetlistException($"Part {partList[i].Ref} ({where}) serves {serves}, which is not a part anywhere in the file.");
            }

            HashSet<string> gateIds = new(StringComparer.Ordinal);
            for (int i = 0; i < gateList.Count; i++)
            {
                Gate gate = gateList[i];
                if (!gateIds.Add(gate.Id))
                    throw new NetlistException($"Gate {gate.Id} is listed twice.");
                if (!parts.Contains(gate.Part))
                    throw new NetlistException($"Gate {gate.Id} is in part {gate.Part}, which is not in the parts list.");
            }
            // a gate drawn on its own (place): its chip keeps at least one gate in its frame, so
            // the chip still has a frame to stand in and to be moved by
            for (int i = 0; i < gateList.Count; i++)
            {
                if (gateList[i].Place == null)
                    continue;
                bool kept = false;
                for (int k = 0; k < gateList.Count && !kept; k++)
                    kept = gateList[k].Part == gateList[i].Part && gateList[k].Place == null;
                if (!kept)
                    throw new NetlistException($"Every gate of part {gateList[i].Part} has a place of its own; a chip keeps at least one gate in its frame.");
            }

            Dictionary<string, string> pinOwner = new(StringComparer.Ordinal);
            for (int i = 0; i < netList.Count; i++)
            {
                Net net = netList[i];
                if (net.PullUp != null && net.Drive != LineDrive.OpenCollector && net.Drive != LineDrive.OpenCollectorHighVoltage)
                    throw new NetlistException($"Net {net.Name} has a pull-up but its drive is not open-collector.");
                if (net.DriveConfidence != null && net.Drive == null)
                    throw new NetlistException($"Net {net.Name} says how sure its drive is, but has no drive.");
                for (int j = 0; j < net.Pins.Count; j++)
                {
                    PinReference pin = net.Pins[j];
                    // P.A.32: the connector is P.A, the pin 32; P.C.a17: plug C row a pin 17 (see ConnectorPins)
                    int dot = pin.At.LastIndexOf('.');
                    if (dot <= 0 || dot == pin.At.Length - 1 || !ConnectorPins.TryParsePin(pin.At.AsSpan(dot + 1), out int key))
                        throw new NetlistException($"Net {net.Name}: pin \"{pin.At}\" is not <part>.<pin number>.");
                    string partRef = pin.PartRef;
                    // a row letter belongs only to a connector plug; a chip pin is a plain number
                    if (key >= ConnectorPins.RowBase && !ConnectorPins.IsConnector(partRef))
                        throw new NetlistException($"Net {net.Name}: pin \"{pin.At}\" has a row letter, but {partRef} is not a connector.");
                    if (!ConnectorPins.IsConnector(partRef) && !parts.Contains(partRef))
                        throw new NetlistException($"Net {net.Name}: pin {pin.At} names part {partRef}, which is not in the parts list.");
                    if (passivePins.TryGetValue(partRef, out int count) && (pin.Pin < 1 || pin.Pin > count))
                        throw new NetlistException($"Net {net.Name}: pin {pin.At} is not a pin of a {count}-pin passive part.");
                    if (pinOwner.TryGetValue(pin.At, out string? other))
                        throw new NetlistException($"Pin {pin.At} is in two nets: {other} and {net.Name}.");
                    pinOwner.Add(pin.At, net.Name);
                }
            }
        }
    }

    /// <summary>
    /// A netlist file that is not valid.
    /// </summary>
    public sealed class NetlistException : Exception
    {
        /// <summary>
        /// Create with a message.
        /// </summary>
        /// <param name="message">
        /// What is wrong with the file.
        /// </param>
        public NetlistException(string message) : base(message) { }

        /// <summary>
        /// Create with a message and the cause.
        /// </summary>
        /// <param name="message">
        /// What is wrong with the file.
        /// </param>
        /// <param name="inner">
        /// The error that showed it.
        /// </param>
        public NetlistException(string message, Exception inner) : base(message, inner) { }
    }
}
