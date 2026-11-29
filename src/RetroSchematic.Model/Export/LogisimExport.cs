//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text;
using System.Xml.Linq;

namespace RetroSchematic.Model
{
    /// <summary>
    /// Writes a sheet as a Logisim-evolution .circ file (XML, made for version 3.8.0).
    /// </summary>
    /// <remarks>
    /// <para>
    /// Every part the TTL library has (<see cref="LogisimTtl.For"/>) is that library part; every
    /// other part is an empty subcircuit named TYPE_no_model (see <see cref="NoModelName"/>), with one pin per chip pin
    /// (inputs, clocks and enables on the left, the rest on the right) and nothing inside, so its
    /// outputs are not driven. Parts are joined by tunnels: one tunnel, labelled with the signal's
    /// name, on every port that is on a signal. Card connector pins become Logisim pins (an
    /// output pin when a chip output is on the signal, else an input pin). Supply pins of TTL
    /// parts have no port (VccGndPorts off). Every block is flattened.
    /// </para>
    /// <para>
    /// Building a subcircuit's inside from the chip file's formulas is not done (docs/BUGS.md
    /// B28). The file format and the TTL pin places were checked by loading a hand-made file
    /// with Logisim-evolution 3.8.0 (java -jar ... -tty table): a 7404 wired this way gave the
    /// inverter's truth table.
    /// </para>
    /// </remarks>
    public static class LogisimExport
    {
        /// <summary>
        /// The name of the subcircuit an unmapped part type becomes.
        /// </summary>
        /// <param name="type">
        /// The part type.
        /// </param>
        /// <returns>
        /// The name.
        /// </returns>
        public static string NoModelName(string type) => CircuitName(type + "_no_model");

        /// <summary>
        /// A name Logisim keeps as it is: letters, digits and _, not starting with a digit. Logisim
        /// 3.8.0 renames any other circuit name when it loads the file (it made
        /// L_74153_no_model_6644da27 of "74153 (no model)"), so the export writes the kept form:
        /// every other character becomes _, and L_ goes in front of a leading digit.
        /// </summary>
        /// <param name="text">
        /// The wanted name.
        /// </param>
        /// <returns>
        /// The name.
        /// </returns>
        public static string CircuitName(string text)
        {
            StringBuilder sb = new(text.Length + 2);
            if (text.Length == 0 || char.IsAsciiDigit(text[0]))
                sb.Append("L_");
            for (int i = 0; i < text.Length; i++)
                sb.Append(char.IsAsciiLetterOrDigit(text[i]) ? text[i] : '_');
            return sb.ToString();
        }

        /// <summary>
        /// The .circ file of a design.
        /// </summary>
        /// <param name="design">
        /// The export view (<see cref="ExportDesign.Build"/>).
        /// </param>
        /// <returns>
        /// The file text, which parts were mapped to the TTL library, and notes.
        /// </returns>
        /// <exception cref="ExportException">
        /// The design has an OPEN connection or another problem.
        /// </exception>
        public static LogisimResult Write(ExportDesign design)
        {
            design.ThrowIfNotOk();
            LogisimResult result = new();
            string mainName = CircuitName(design.SheetId.Length > 0 ? design.SheetId : "main");
            XElement main = new("circuit", new XAttribute("name", mainName), A("circuit", mainName));
            List<XElement> subs = new();
            Dictionary<string, SubCircuit> subOf = new(StringComparer.Ordinal);
            HashSet<string> subNames = new(StringComparer.Ordinal) { mainName };

            // where each part pin's port is in the main circuit
            Dictionary<string, (int X, int Y)> portAt = new(StringComparer.Ordinal);
            Dictionary<string, bool> netHasOutput = new(StringComparer.Ordinal);
            for (int i = 0; i < design.Nets.Count; i++)
            {
                bool output = false;
                for (int k = 0; k < design.Nets[i].Nodes.Count; k++)
                {
                    ExportNode node = design.Nets[i].Nodes[k];
                    output |= design.Part(node.Ref)!.Pin(node.Pin)!.Role == "output";
                }
                netHasOutput[design.Nets[i].Name] = output;
            }

            const int Columns = 10;
            int column = 0, x = 100, y = 100, rowHeight = 0;
            List<ExportPart> connectors = new();
            for (int i = 0; i < design.Parts.Count; i++)
            {
                ExportPart p = design.Parts[i];
                if (p.IsConnector)
                {
                    connectors.Add(p);
                    continue;
                }
                if (column == Columns)
                {
                    column = 0;
                    x = 100;
                    y += rowHeight;
                    rowHeight = 0;
                }
                LogisimTtl? ttl = LogisimTtl.For(p, out string why);
                if (ttl != null)
                {
                    result.Mapped.Add(p.Ref + " " + p.Type + " -> TTL " + ttl.Id);
                    // the part's location is its pin row 2 (top) line plus 30
                    int lx = x, ly = y + 40;
                    main.Add(new XElement("comp", new XAttribute("lib", "1"), new XAttribute("loc", Loc(lx, ly)), new XAttribute("name", ttl.Id), A("label", p.Ref)));
                    for (int k = 0; k < p.Pins.Count; k++)
                    {
                        (int X, int Y)? off = ttl.PortOffset(int.Parse(p.Pins[k].Number, CultureInfo.InvariantCulture));
                        if (off != null)
                            portAt[p.Ref + "." + p.Pins[k].Number] = (lx + off.Value.X, ly + off.Value.Y);
                    }
                    rowHeight = Math.Max(rowHeight, ttl.Height + 100);
                }
                else
                {
                    if (why.Length > 0)
                        result.Notes.Add(p.Ref + ": not the TTL library part, " + why + ".");
                    string key = SubKey(p);
                    if (!subOf.TryGetValue(key, out SubCircuit? sub))
                    {
                        ChipInfo? info = p.PinsKnown ? design.Catalog?.Get(p.Type) : null;
                        string buildWhy = "it has no chip file";
                        List<XElement>? inside = info == null ? null : LogisimGates.Build(info, out buildWhy);
                        sub = MakeSub(p, subNames, inside != null);
                        subOf[key] = sub;
                        subs.Add(sub.Element);
                        if (inside != null)
                        {
                            for (int c = 0; c < inside.Count; c++)
                                sub.Element.Add(inside[c]);
                            result.Built.Add(sub.Name + ": " + p.Type + (buildWhy.Length > 0 ? " (" + buildWhy + ")" : ""));
                        }
                        else
                        {
                            result.Subcircuits.Add(sub.Name);
                            result.Notes.Add(sub.Name + " is empty: " + buildWhy + ".");
                        }
                    }
                    int lx = x, ly = y + 20;
                    main.Add(new XElement("comp", new XAttribute("loc", Loc(lx, ly)), new XAttribute("name", sub.Name), A("label", p.Ref)));
                    for (int k = 0; k < sub.Offsets.Count; k++)
                        portAt[p.Ref + "." + sub.Offsets[k].Pin] = (lx + sub.Offsets[k].X, ly + sub.Offsets[k].Y);
                    rowHeight = Math.Max(rowHeight, sub.Height + 80);
                }
                x += 300;
                column++;
            }

            // card connector pins: a column of Logisim pins at the left
            int cy = 100;
            for (int i = 0; i < connectors.Count; i++)
            {
                for (int k = 0; k < connectors[i].Pins.Count; k++)
                    portAt[connectors[i].Ref + "." + connectors[i].Pins[k].Number] = (-200, cy + (k * 20));
                cy += (connectors[i].Pins.Count * 20) + 40;
            }

            int skippedSupply = 0;
            for (int i = 0; i < design.Nets.Count; i++)
            {
                ExportNet n = design.Nets[i];
                for (int k = 0; k < n.Nodes.Count; k++)
                {
                    ExportNode node = n.Nodes[k];
                    if (!portAt.TryGetValue(node.Ref + "." + node.Pin, out (int X, int Y) at))
                    {
                        // a TTL part's supply pin: no port while VccGndPorts is off
                        skippedSupply++;
                        continue;
                    }
                    ExportPart part = design.Part(node.Ref)!;
                    if (part.IsConnector)
                    {
                        XElement pin = new("comp", new XAttribute("lib", "0"), new XAttribute("loc", Loc(at.X, at.Y)), new XAttribute("name", "Pin"));
                        if (netHasOutput[n.Name])
                            pin.Add(A("output", "true"));
                        pin.Add(A("label", node.Ref + "." + node.Pin));
                        main.Add(pin);
                    }
                    main.Add(new XElement("comp", new XAttribute("lib", "0"), new XAttribute("loc", Loc(at.X, at.Y)), new XAttribute("name", "Tunnel"), A("label", n.Name)));
                }
            }
            if (skippedSupply > 0)
                result.Notes.Add(skippedSupply + " supply pins of TTL library parts are not joined: Logisim gives them no port (VccGndPorts off).");

            XElement project = new("project", new XAttribute("source", "3.8.0"), new XAttribute("version", "1.0"),
                new XElement("lib", new XAttribute("desc", "#Wiring"), new XAttribute("name", "0")),
                new XElement("lib", new XAttribute("desc", "#TTL"), new XAttribute("name", "1")),
                // gates and flip-flops inside the subcircuits built from the chip files (LogisimGates)
                new XElement("lib", new XAttribute("desc", "#Gates"), new XAttribute("name", "2")),
                new XElement("lib", new XAttribute("desc", "#Memory"), new XAttribute("name", "3")),
                new XElement("main", new XAttribute("name", mainName)),
                main);
            for (int i = 0; i < subs.Count; i++)
                project.Add(subs[i]);
            XDocument doc = new(new XDeclaration("1.0", "UTF-8", "no"), project);
            StringBuilder sb = new();
            using (System.IO.StringWriter w = new Utf8Writer(sb))
                doc.Save(w);
            result.Text = sb.ToString() + "\n";
            return result;
        }

        private static XElement A(string name, string value) => new("a", new XAttribute("name", name), new XAttribute("val", value));

        private static string Loc(int x, int y) => "(" + x.ToString(CultureInfo.InvariantCulture) + "," + y.ToString(CultureInfo.InvariantCulture) + ")";

        private static string SubKey(ExportPart p)
        {
            StringBuilder sb = new();
            sb.Append(p.Type);
            if (!p.PinsKnown)
            {
                for (int i = 0; i < p.Pins.Count; i++)
                    sb.Append('|').Append(p.Pins[i].Number);
            }
            return sb.ToString();
        }

        private static SubCircuit MakeSub(ExportPart p, HashSet<string> names, bool built)
        {
            string name = built ? CircuitName(p.Type) : NoModelName(p.Type);
            string tryName = name;
            for (int n = 2; !names.Add(tryName); n++)
                tryName = name + "_" + n.ToString(CultureInfo.InvariantCulture);
            name = tryName;
            List<ExportPin> left = new(), right = new();
            for (int i = 0; i < p.Pins.Count; i++)
            {
                string role = p.Pins[i].Role;
                if (role == "input" || role == "clock" || role == "enable")
                    left.Add(p.Pins[i]);
                else
                    right.Add(p.Pins[i]);
            }
            int rows = Math.Max(1, Math.Max(left.Count, right.Count));
            int height = (rows * 20) + 20;
            // the appearance: a box from (50,50), 100 wide; the anchor (the instance's location)
            // at its top left corner; ports 20 apart, starting 20 below the top
            XElement appear = new("appear",
                new XElement("rect", new XAttribute("x", "50"), new XAttribute("y", "50"), new XAttribute("width", "100"), new XAttribute("height", height.ToString(CultureInfo.InvariantCulture)),
                    new XAttribute("fill", "none"), new XAttribute("stroke", "#000000"), new XAttribute("stroke-width", "2")),
                new XElement("text", new XAttribute("x", "100"), new XAttribute("y", (height + 65).ToString(CultureInfo.InvariantCulture)), new XAttribute("text-anchor", "middle"),
                    new XAttribute("font-family", "SansSerif"), new XAttribute("font-size", "10"), name));
            // the appearance comes first in the circuit, as Logisim writes it; ports are added to
            // it below
            XElement circuit = new("circuit", new XAttribute("name", name), A("circuit", name), appear);
            SubCircuit sub = new() { Name = name, Height = height, Element = circuit };
            for (int k = 0; k < left.Count; k++)
            {
                int py = 100 + (k * 20);
                circuit.Add(new XElement("comp", new XAttribute("lib", "0"), new XAttribute("loc", Loc(100, py)), new XAttribute("name", "Pin"), A("label", left[k].Name + " (" + left[k].Number + ")")));
                if (built)
                    circuit.Add(PinTunnel(left[k], 100, py));
                appear.Add(new XElement("circ-port", new XAttribute("dir", "in"), new XAttribute("pin", "100," + py.ToString(CultureInfo.InvariantCulture)), new XAttribute("x", "50"), new XAttribute("y", (70 + (k * 20)).ToString(CultureInfo.InvariantCulture))));
                sub.Offsets.Add((left[k].Number, 0, 20 + (k * 20)));
            }
            for (int k = 0; k < right.Count; k++)
            {
                int py = 100 + (k * 20);
                circuit.Add(new XElement("comp", new XAttribute("lib", "0"), new XAttribute("loc", Loc(400, py)), new XAttribute("name", "Pin"),
                    A("facing", "west"), A("output", "true"), A("label", right[k].Name + " (" + right[k].Number + ")")));
                if (built)
                    circuit.Add(PinTunnel(right[k], 400, py));
                appear.Add(new XElement("circ-port", new XAttribute("dir", "out"), new XAttribute("pin", "400," + py.ToString(CultureInfo.InvariantCulture)), new XAttribute("x", "150"), new XAttribute("y", (70 + (k * 20)).ToString(CultureInfo.InvariantCulture))));
                sub.Offsets.Add((right[k].Number, 100, 20 + (k * 20)));
            }
            appear.Add(new XElement("circ-anchor", new XAttribute("facing", "east"), new XAttribute("x", "50"), new XAttribute("y", "50")));
            return sub;
        }

        /// <summary>
        /// A StringWriter that says UTF-8, so the XML declaration does too.
        /// </summary>
        // the tunnel that joins a subcircuit pin to the gates built inside (LogisimGates)
        private static XElement PinTunnel(ExportPin pin, int x, int y)
            => new("comp", new XAttribute("lib", "0"), new XAttribute("loc", Loc(x, y)), new XAttribute("name", "Tunnel"),
                A("label", LogisimGates.PinLabelOf(int.Parse(pin.Number, CultureInfo.InvariantCulture))));

        private sealed class Utf8Writer : System.IO.StringWriter
        {
            public Utf8Writer(StringBuilder sb)
                : base(sb, CultureInfo.InvariantCulture)
            {
            }

            public override Encoding Encoding => new UTF8Encoding(false);
        }

        private sealed class SubCircuit
        {
            public string Name { get; set; } = "";

            public int Height { get; set; }

            public XElement Element { get; set; } = null!;

            public List<(string Pin, int X, int Y)> Offsets { get; } = new();
        }
    }
}
