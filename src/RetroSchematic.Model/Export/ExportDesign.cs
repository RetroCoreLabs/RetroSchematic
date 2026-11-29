//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// A sheet made ready for the KiCad and Logisim exports: every block flattened with
    /// <see cref="Hierarchy.Flatten"/>, every part with its pins from the chip catalogue, every
    /// connector, every signal with its pins, and what stops the export. An OPEN connection, a
    /// pin a part does not have, a pin on two signals or two signals with the same name fail it.
    /// </summary>
    public sealed class ExportDesign
    {
        /// <summary>
        /// The sheet id.
        /// </summary>
        public string SheetId { get; set; } = "";

        /// <summary>
        /// The sheet title.
        /// </summary>
        public string Title { get; set; } = "";

        /// <summary>
        /// Every part and connector.
        /// </summary>
        public List<ExportPart> Parts { get; } = new();

        /// <summary>
        /// Every signal that has at least one pin.
        /// </summary>
        public List<ExportNet> Nets { get; } = new();

        /// <summary>
        /// Every OPEN connection, one line each (signal and pin).
        /// </summary>
        public List<string> Open { get; } = new();

        /// <summary>
        /// Other faults that stop the export, one line each.
        /// </summary>
        public List<string> Problems { get; } = new();

        /// <summary>
        /// Facts about the export that do not stop it (a part with no chip file, for example).
        /// </summary>
        public List<string> Notes { get; } = new();

        /// <summary>
        /// True when nothing stops the export.
        /// </summary>
        public bool Ok => Open.Count == 0 && Problems.Count == 0;

        // the chip catalogue the design was built with (the Logisim export builds subcircuits from it)
        internal ChipCatalog? Catalog { get; private set; }

        /// <summary>
        /// The part with this reference, or null.
        /// </summary>
        /// <param name="reference">
        /// The part reference.
        /// </param>
        /// <returns>
        /// The part, or null.
        /// </returns>
        public ExportPart? Part(string reference)
        {
            for (int i = 0; i < Parts.Count; i++)
            {
                if (Parts[i].Ref == reference)
                    return Parts[i];
            }
            return null;
        }

        /// <summary>
        /// Throws when the export cannot be made, listing every OPEN connection and problem.
        /// </summary>
        /// <exception cref="ExportException">
        /// The design has an OPEN connection or another problem.
        /// </exception>
        public void ThrowIfNotOk()
        {
            if (Ok)
                return;
            List<string> lines = new();
            for (int i = 0; i < Open.Count; i++)
                lines.Add("OPEN: " + Open[i]);
            for (int i = 0; i < Problems.Count; i++)
                lines.Add(Problems[i]);
            throw new ExportException(lines);
        }

        /// <summary>
        /// Builds the export view of a design.
        /// </summary>
        /// <param name="root">
        /// The whole design (every block is flattened).
        /// </param>
        /// <param name="catalog">
        /// The chip catalogue, or null (then no part has a known pin list).
        /// </param>
        /// <returns>
        /// The export view, with <see cref="Open"/> and <see cref="Problems"/> filled.
        /// </returns>
        public static ExportDesign Build(Netlist root, ChipCatalog? catalog)
        {
            Netlist flat = Hierarchy.Flatten(root);
            ExportDesign d = new() { SheetId = root.Sheet.Id, Title = root.Sheet.Title, Catalog = catalog };
            Dictionary<string, ExportPart> byRef = new(StringComparer.Ordinal);
            for (int i = 0; i < flat.Parts.Count; i++)
            {
                Part p = flat.Parts[i];
                if (byRef.ContainsKey(p.Ref))
                {
                    d.Problems.Add("Part " + p.Ref + " is on the sheet twice.");
                    continue;
                }
                ExportPart part = new() { Ref = p.Ref, Type = p.Type };
                ChipInfo? chip = catalog?.Get(p.Type);
                if (chip != null)
                {
                    part.Title = chip.Title;
                    part.PinsKnown = true;
                    List<ChipPin> sorted = new(chip.Pins);
                    sorted.Sort(static (a, b) => a.Number.CompareTo(b.Number));
                    for (int k = 0; k < sorted.Count; k++)
                        part.Pins.Add(new ExportPin { Number = sorted[k].Number.ToString(System.Globalization.CultureInfo.InvariantCulture), Name = sorted[k].Key, Role = sorted[k].Role, OutputType = sorted[k].OutputType });
                }
                else if (PassiveParts.IsPassive(p.Type))
                {
                    part.PinsKnown = true;
                    List<ChipPin> pins = PassiveParts.Pins(p.Type);
                    for (int k = 0; k < pins.Count; k++)
                        part.Pins.Add(new ExportPin { Number = pins[k].Number.ToString(System.Globalization.CultureInfo.InvariantCulture), Name = pins[k].Key, Role = pins[k].Role, OutputType = pins[k].OutputType });
                }
                else
                {
                    d.Notes.Add("No chip file for " + p.Type + " (" + p.Ref + "): only the pins the sheet uses are given, with no role.");
                }
                byRef[p.Ref] = part;
                d.Parts.Add(part);
            }

            HashSet<string> names = new(StringComparer.Ordinal);
            Dictionary<string, string> pinNet = new(StringComparer.Ordinal);
            for (int i = 0; i < flat.Nets.Count; i++)
            {
                Net n = flat.Nets[i];
                ExportNet net = new() { Name = LogicSim.KeyOf(n) };
                if (!names.Add(net.Name))
                    d.Problems.Add("Two signals are both named " + net.Name + " (name and subscript); the export cannot tell them apart.");
                for (int k = 0; k < n.Pins.Count; k++)
                {
                    PinReference pin = n.Pins[k];
                    if (pin.Confidence == Confidence.Open)
                        d.Open.Add(net.Name + ": " + pin.At);
                    int dot = pin.At.LastIndexOf('.');
                    if (dot <= 0 || dot == pin.At.Length - 1)
                    {
                        d.Problems.Add("Signal " + net.Name + ": pin " + pin.At + " has no part and pin number.");
                        continue;
                    }
                    string partRef = pin.At.Substring(0, dot);
                    string number = pin.At.Substring(dot + 1);
                    if (pinNet.TryGetValue(pin.At, out string? other))
                    {
                        d.Problems.Add("Pin " + pin.At + " is on two signals: " + other + " and " + net.Name + ".");
                        continue;
                    }
                    pinNet[pin.At] = net.Name;
                    if (!byRef.TryGetValue(partRef, out ExportPart? part))
                    {
                        if (!ConnectorPins.IsConnector(partRef))
                        {
                            d.Problems.Add("Signal " + net.Name + ": pin " + pin.At + " is on part " + partRef + ", which is not on the sheet.");
                            continue;
                        }
                        part = new ExportPart { Ref = partRef, Type = ConnectorType(root, partRef), IsConnector = true };
                        byRef[partRef] = part;
                        d.Parts.Add(part);
                    }
                    if (part.Pin(number) == null)
                    {
                        if (part.PinsKnown)
                        {
                            d.Problems.Add("Signal " + net.Name + ": " + part.Type + " " + partRef + " has no pin " + number + ".");
                            continue;
                        }
                        // a connector or a part with no chip file: the pins are the ones the sheet uses
                        part.Pins.Add(new ExportPin { Number = number, Name = number, Role = part.IsConnector ? "connector" : "unknown" });
                    }
                    net.Nodes.Add(new ExportNode { Ref = partRef, Pin = number });
                }
                if (net.Nodes.Count > 0)
                    d.Nets.Add(net);
            }
            return d;
        }

        /// <summary>
        /// The catalogue name of a card connector from the sheet's connector list, or "connector".
        /// </summary>
        /// <param name="root">
        /// The design.
        /// </param>
        /// <param name="reference">
        /// The connector reference (P, P.A, F, J.18A).
        /// </param>
        /// <returns>
        /// The name.
        /// </returns>
        private static string ConnectorType(Netlist root, string reference)
        {
            for (int i = 0; root.Connectors != null && i < root.Connectors.Count; i++)
            {
                if (root.Connectors[i].Ref == reference && !string.IsNullOrEmpty(root.Connectors[i].Catalog))
                    return root.Connectors[i].Catalog!;
            }
            return "connector";
        }
    }
}
