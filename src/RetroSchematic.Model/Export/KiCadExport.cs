//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.Security.Cryptography;
using System.Text;

namespace RetroSchematic.Model
{
    /// <summary>
    /// Writes a sheet for KiCad 9: a netlist (.net, the s-expression format the KiCad netlist
    /// reader takes) and a schematic (.kicad_sch, file version 20250114 as KiCad 9.0 writes it).
    /// </summary>
    /// <remarks>
    /// <para>
    /// The formats were taken from KiCad 9.0.7 itself (2026-11-29): the netlist from what
    /// <c>kicad-cli sch export netlist</c> writes and from the netlist reader's source
    /// (common/netlist_reader/kicad_netlist_reader.cpp), the schematic from the demo files that
    /// come with KiCad 9 (share/kicad/demos). Both exports of 2A50 and 3207 were loaded with
    /// kicad-cli 9.0.7: the netlist KiCad makes from the exported schematic has the same nets
    /// and pins as the exported netlist.
    /// </para>
    /// <para>
    /// The footprint is left empty: a chip file gives the package (DIP-20) but not the row
    /// spacing, and the netlist reader takes an empty footprint. Every block is flattened
    /// (<see cref="Hierarchy.Flatten"/>). KiCad's annotation check wants a reference of letters
    /// and a number, so the parts are numbered for KiCad (<see cref="References"/>): chips U1,
    /// U2 ..., connectors J1 ..., passive parts by kind (R, RN, C, D, JP, SW); the sheet's own
    /// reference (13D, 7-8C-D, P.A, or BLOCKLEV/SCSI/3C after flattening) is kept in the field
    /// <c>ND reference</c>, shown on the drawing under the KiCad reference (owner, 2026-11-29,
    /// docs/BUGS.md B29). The schematic has one symbol per part, made from the chip file's pins (inputs, clocks and
    /// enables on the left, every other pin on the right), and a local label on every pin that
    /// is on a signal; there are no wires.
    /// </para>
    /// </remarks>
    public static class KiCadExport
    {
        // the schematic grid: every point is a whole number of 1.27 mm steps
        private const decimal Step = 1.27m;

        /// <summary>
        /// The KiCad netlist of a design.
        /// </summary>
        /// <param name="design">
        /// The export view (<see cref="ExportDesign.Build"/>).
        /// </param>
        /// <returns>
        /// The .net file text.
        /// </returns>
        /// <exception cref="ExportException">
        /// The design has an OPEN connection or another problem.
        /// </exception>
        public static string Netlist(ExportDesign design)
        {
            design.ThrowIfNotOk();
            Dictionary<string, string> refs = References(design);
            StringBuilder sb = new();
            sb.Append("(export (version \"E\")\n");
            sb.Append("  (design\n");
            sb.Append("    (source ").Append(Q(design.SheetId)).Append(")\n");
            sb.Append("    (tool \"RetroSchematic\")\n");
            sb.Append("    (sheet (number \"1\") (name \"/\") (tstamps \"/\")\n");
            sb.Append("      (title_block (title ").Append(Q(design.Title)).Append("))))\n");
            sb.Append("  (components");
            for (int i = 0; i < design.Parts.Count; i++)
            {
                ExportPart p = design.Parts[i];
                sb.Append("\n    (comp (ref ").Append(Q(refs[p.Ref])).Append(")\n");
                sb.Append("      (value ").Append(Q(p.Type)).Append(")\n");
                sb.Append("      (footprint \"\")\n");
                sb.Append("      (fields (field (name ").Append(Q(NdField)).Append(") ").Append(Q(p.Ref)).Append("))\n");
                sb.Append("      (libsource (lib \"retroschematic\") (part ").Append(Q(p.Type)).Append(") (description ").Append(Q(p.Title)).Append("))\n");
                sb.Append("      (sheetpath (names \"/\") (tstamps \"/\"))\n");
                sb.Append("      (tstamps ").Append(Q(Uuid("comp " + p.Ref))).Append("))");
            }
            sb.Append(")\n");
            sb.Append("  (nets");
            for (int i = 0; i < design.Nets.Count; i++)
            {
                ExportNet n = design.Nets[i];
                sb.Append("\n    (net (code ").Append(Q((i + 1).ToString(CultureInfo.InvariantCulture))).Append(") (name ").Append(Q(n.Name)).Append(") (class \"Default\")");
                for (int k = 0; k < n.Nodes.Count; k++)
                {
                    ExportNode node = n.Nodes[k];
                    ExportPin pin = design.Part(node.Ref)!.Pin(node.Pin)!;
                    sb.Append("\n      (node (ref ").Append(Q(refs[node.Ref])).Append(") (pin ").Append(Q(node.Pin)).Append(')');
                    if (pin.Name != pin.Number)
                        sb.Append(" (pinfunction ").Append(Q(pin.Name)).Append(')');
                    sb.Append(" (pintype ").Append(Q(PinType(pin))).Append("))");
                }
                sb.Append(')');
            }
            sb.Append("))\n");
            return sb.ToString();
        }

        /// <summary>
        /// The KiCad schematic of a design: one symbol per part and a label on every connected pin.
        /// </summary>
        /// <param name="design">
        /// The export view (<see cref="ExportDesign.Build"/>).
        /// </param>
        /// <param name="project">
        /// The KiCad project name the symbol references are stored under: the file name of the
        /// schematic without its extension.
        /// </param>
        /// <returns>
        /// The .kicad_sch file text.
        /// </returns>
        /// <exception cref="ExportException">
        /// The design has an OPEN connection or another problem.
        /// </exception>
        public static string Schematic(ExportDesign design, string project)
        {
            design.ThrowIfNotOk();
            Dictionary<string, string> refs = References(design);
            string root = Uuid("sheet " + design.SheetId);
            StringBuilder sb = new();
            sb.Append("(kicad_sch\n\t(version 20250114)\n\t(generator \"retroschematic\")\n\t(generator_version \"9.0\")\n");
            sb.Append("\t(uuid ").Append(Q(root)).Append(")\n\t(paper \"A0\")\n");
            sb.Append("\t(title_block\n\t\t(title ").Append(Q(design.SheetId + " " + design.Title)).Append(")\n\t)\n");

            // one library symbol per part type (and per pin list: a type with no chip file gets
            // the pins each part uses, so two such parts can differ)
            Dictionary<string, string> symbolOf = new(StringComparer.Ordinal);
            Dictionary<string, string> keyToName = new(StringComparer.Ordinal);
            HashSet<string> usedNames = new(StringComparer.Ordinal);
            sb.Append("\t(lib_symbols\n");
            for (int i = 0; i < design.Parts.Count; i++)
            {
                ExportPart p = design.Parts[i];
                string key = SymbolKey(p);
                if (!keyToName.TryGetValue(key, out string? name))
                {
                    name = SafeName(p.Type);
                    string tryName = name;
                    for (int n = 2; !usedNames.Add(tryName); n++)
                        tryName = name + "_" + n.ToString(CultureInfo.InvariantCulture);
                    name = tryName;
                    keyToName[key] = name;
                    LibSymbol(sb, p, name);
                }
                symbolOf[p.Ref] = name;
            }
            sb.Append("\t)\n");

            // where each pin of each part ends up, for the labels
            Dictionary<string, (decimal X, decimal Y)> pinAt = new(StringComparer.Ordinal);
            int x = 20, y = 20, rowHeight = 0, column = 0;
            const int Columns = 16;
            for (int i = 0; i < design.Parts.Count; i++)
            {
                ExportPart p = design.Parts[i];
                SplitPins(p, out List<ExportPin> left, out List<ExportPin> right);
                int rows = Math.Max(1, Math.Max(left.Count, right.Count));
                int height = (2 * rows) + 10;
                if (column == Columns)
                {
                    column = 0;
                    x = 20;
                    y += rowHeight;
                    rowHeight = 0;
                }
                rowHeight = Math.Max(rowHeight, height);
                // the symbol's origin is its first pin row; the library's y axis points up, the
                // schematic's down, so a pin at library (px, py) is at (x + px, y - py)
                decimal ox = x * Step, oy = (y + 4) * Step;
                for (int k = 0; k < left.Count; k++)
                    pinAt[p.Ref + "." + left[k].Number] = (ox - (8 * Step), oy + (2 * k * Step));
                for (int k = 0; k < right.Count; k++)
                    pinAt[p.Ref + "." + right[k].Number] = (ox + (8 * Step), oy + (2 * k * Step));
                PlacedSymbol(sb, p, refs[p.Ref], "retroschematic:" + symbolOf[p.Ref], ox, oy, root, project);
                x += 40;
                column++;
            }

            for (int i = 0; i < design.Nets.Count; i++)
            {
                ExportNet n = design.Nets[i];
                for (int k = 0; k < n.Nodes.Count; k++)
                {
                    (decimal lx, decimal ly) = pinAt[n.Nodes[k].Ref + "." + n.Nodes[k].Pin];
                    sb.Append("\t(label ").Append(Q(n.Name)).Append("\n\t\t(at ").Append(N(lx)).Append(' ').Append(N(ly)).Append(" 0)\n");
                    sb.Append("\t\t(effects\n\t\t\t(font\n\t\t\t\t(size 1.27 1.27)\n\t\t\t)\n\t\t\t(justify left bottom)\n\t\t)\n");
                    sb.Append("\t\t(uuid ").Append(Q(Uuid("label " + n.Name + " " + n.Nodes[k].Ref + "." + n.Nodes[k].Pin))).Append(")\n\t)\n");
                }
            }
            sb.Append("\t(sheet_instances\n\t\t(path \"/\"\n\t\t\t(page \"1\")\n\t\t)\n\t)\n\t(embedded_fonts no)\n)\n");
            return sb.ToString();
        }

        /// <summary>
        /// The name of the field that keeps the sheet's own reference of a part (13D, P.A).
        /// </summary>
        public const string NdField = "ND reference";

        /// <summary>
        /// The reference KiCad gets for every part: a letter prefix by kind (<see cref="Prefix"/>)
        /// and a number counted from 1 per prefix, in the design's part order.
        /// </summary>
        /// <param name="design">
        /// The export view.
        /// </param>
        /// <returns>
        /// The KiCad reference by the sheet's reference.
        /// </returns>
        public static Dictionary<string, string> References(ExportDesign design)
        {
            Dictionary<string, string> refs = new(StringComparer.Ordinal);
            Dictionary<string, int> next = new(StringComparer.Ordinal);
            for (int i = 0; i < design.Parts.Count; i++)
            {
                ExportPart p = design.Parts[i];
                string prefix = Prefix(p);
                next.TryGetValue(prefix, out int n);
                n++;
                next[prefix] = n;
                refs[p.Ref] = prefix + n.ToString(CultureInfo.InvariantCulture);
            }
            return refs;
        }

        /// <summary>
        /// The letters a part's KiCad reference starts with, as KiCad's own libraries use them:
        /// J for a connector, R a resistor, RN a resistor network, C a capacitor, D a diode, JP a
        /// strap, SW a switch block, U every chip (also one with no chip file).
        /// </summary>
        /// <param name="p">
        /// The part.
        /// </param>
        /// <returns>
        /// The prefix.
        /// </returns>
        public static string Prefix(ExportPart p)
        {
            if (p.IsConnector)
                return "J";
            return PassiveParts.KindOf(p.Type) switch
            {
                PassiveKind.Resistor => "R",
                PassiveKind.ResistorNetwork => "RN",
                PassiveKind.Capacitor => "C",
                PassiveKind.CapacitorPolarised => "C",
                PassiveKind.Diode => "D",
                PassiveKind.Strap => "JP",
                PassiveKind.SwitchBlock => "SW",
                _ => "U",
            };
        }

        /// <summary>
        /// The KiCad electrical type of a pin, from its role in the chip file.
        /// </summary>
        /// <param name="pin">
        /// The pin.
        /// </param>
        /// <returns>
        /// input, output, tri_state, open_collector, open_emitter, power_in or passive (a not-connected
        /// pin too, since the cards wire some of them).
        /// </returns>
        public static string PinType(ExportPin pin)
        {
            switch (pin.Role)
            {
                case "input":
                case "clock":
                case "enable":
                    return "input";
                case "output":
                    if (pin.OutputType == "three-state")
                        return "tri_state";
                    if (pin.OutputType.StartsWith("open-collector", StringComparison.Ordinal))
                        return "open_collector";
                    if (pin.OutputType == "open-emitter")
                        return "open_emitter";
                    return "output";
                case "power":
                case "ground":
                    return "power_in";
                case "nc":
                    // not no_connect: KiCad never joins a no_connect pin to a net (kicad-cli 9.0.7
                    // left 2764 pin 26, NC, out of the +5V net on card 3207, where ND wired it)
                    return "passive";
                default:
                    // analog pins, connector pins and pins of parts with no chip file
                    return "passive";
            }
        }

        /// <summary>
        /// A quoted KiCad string: a backslash and a double quote get a backslash in front.
        /// </summary>
        /// <param name="text">
        /// The text.
        /// </param>
        /// <returns>
        /// The quoted text.
        /// </returns>
        public static string Q(string text)
        {
            StringBuilder sb = new(text.Length + 2);
            sb.Append('"');
            for (int i = 0; i < text.Length; i++)
            {
                char c = text[i];
                if (c == '"' || c == '\\')
                    sb.Append('\\');
                sb.Append(c);
            }
            sb.Append('"');
            return sb.ToString();
        }

        /// <summary>
        /// A fixed UUID made from a text, so the same sheet always gives the same file.
        /// </summary>
        /// <param name="text">
        /// What the UUID is for.
        /// </param>
        /// <returns>
        /// The UUID in its usual text form.
        /// </returns>
        private static string Uuid(string text)
        {
            Span<byte> hash = stackalloc byte[32];
            SHA256.HashData(Encoding.UTF8.GetBytes(text), hash);
            return new Guid(hash.Slice(0, 16)).ToString("D");
        }

        private static string N(decimal v) => v.ToString("0.####", CultureInfo.InvariantCulture);

        private static string SymbolKey(ExportPart p)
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

        private static string SafeName(string type)
        {
            // KiCad symbol names: letters, digits and _ . + - are kept, every other character
            // becomes _ (the value field keeps the type exactly)
            StringBuilder sb = new(type.Length);
            for (int i = 0; i < type.Length; i++)
            {
                char c = type[i];
                sb.Append(char.IsAsciiLetterOrDigit(c) || c == '_' || c == '.' || c == '+' || c == '-' ? c : '_');
            }
            return sb.Length == 0 ? "part" : sb.ToString();
        }

        private static void SplitPins(ExportPart p, out List<ExportPin> left, out List<ExportPin> right)
        {
            left = new List<ExportPin>();
            right = new List<ExportPin>();
            for (int i = 0; i < p.Pins.Count; i++)
            {
                string role = p.Pins[i].Role;
                if (role == "input" || role == "clock" || role == "enable")
                    left.Add(p.Pins[i]);
                else
                    right.Add(p.Pins[i]);
            }
        }

        private static void Property(StringBuilder sb, string tabs, string name, string value, decimal x, decimal y, bool hide)
        {
            sb.Append(tabs).Append("(property ").Append(Q(name)).Append(' ').Append(Q(value)).Append('\n');
            sb.Append(tabs).Append("\t(at ").Append(N(x)).Append(' ').Append(N(y)).Append(" 0)\n");
            sb.Append(tabs).Append("\t(effects\n").Append(tabs).Append("\t\t(font\n").Append(tabs).Append("\t\t\t(size 1.27 1.27)\n").Append(tabs).Append("\t\t)\n");
            if (hide)
                sb.Append(tabs).Append("\t\t(hide yes)\n");
            sb.Append(tabs).Append("\t)\n").Append(tabs).Append(")\n");
        }

        private static void LibSymbol(StringBuilder sb, ExportPart p, string name)
        {
            SplitPins(p, out List<ExportPin> left, out List<ExportPin> right);
            int rows = Math.Max(1, Math.Max(left.Count, right.Count));
            decimal top = 2 * Step, bottom = -((2 * (rows - 1)) + 2) * Step;
            sb.Append("\t\t(symbol ").Append(Q("retroschematic:" + name)).Append('\n');
            sb.Append("\t\t\t(exclude_from_sim no)\n\t\t\t(in_bom yes)\n\t\t\t(on_board yes)\n");
            Property(sb, "\t\t\t", "Reference", Prefix(p), 0, top + (2 * Step), false);
            Property(sb, "\t\t\t", "Value", p.Type, 0, bottom - (2 * Step), false);
            Property(sb, "\t\t\t", "Footprint", "", 0, 0, true);
            Property(sb, "\t\t\t", "Datasheet", "", 0, 0, true);
            Property(sb, "\t\t\t", "Description", p.Title, 0, 0, true);
            sb.Append("\t\t\t(symbol ").Append(Q(name + "_0_1")).Append("\n\t\t\t\t(rectangle\n");
            sb.Append("\t\t\t\t\t(start ").Append(N(-6 * Step)).Append(' ').Append(N(top)).Append(")\n");
            sb.Append("\t\t\t\t\t(end ").Append(N(6 * Step)).Append(' ').Append(N(bottom)).Append(")\n");
            sb.Append("\t\t\t\t\t(stroke\n\t\t\t\t\t\t(width 0.254)\n\t\t\t\t\t\t(type default)\n\t\t\t\t\t)\n\t\t\t\t\t(fill\n\t\t\t\t\t\t(type background)\n\t\t\t\t\t)\n\t\t\t\t)\n\t\t\t)\n");
            sb.Append("\t\t\t(symbol ").Append(Q(name + "_1_1")).Append('\n');
            for (int k = 0; k < left.Count; k++)
                LibPin(sb, left[k], -8 * Step, -2 * k * Step, 0);
            for (int k = 0; k < right.Count; k++)
                LibPin(sb, right[k], 8 * Step, -2 * k * Step, 180);
            sb.Append("\t\t\t)\n\t\t\t(embedded_fonts no)\n\t\t)\n");
        }

        private static void LibPin(StringBuilder sb, ExportPin pin, decimal x, decimal y, int angle)
        {
            sb.Append("\t\t\t\t(pin ").Append(PinType(pin)).Append(" line\n");
            sb.Append("\t\t\t\t\t(at ").Append(N(x)).Append(' ').Append(N(y)).Append(' ').Append(angle.ToString(CultureInfo.InvariantCulture)).Append(")\n");
            sb.Append("\t\t\t\t\t(length ").Append(N(2 * Step)).Append(")\n");
            sb.Append("\t\t\t\t\t(name ").Append(Q(pin.Name)).Append("\n\t\t\t\t\t\t(effects\n\t\t\t\t\t\t\t(font\n\t\t\t\t\t\t\t\t(size 1.27 1.27)\n\t\t\t\t\t\t\t)\n\t\t\t\t\t\t)\n\t\t\t\t\t)\n");
            sb.Append("\t\t\t\t\t(number ").Append(Q(pin.Number)).Append("\n\t\t\t\t\t\t(effects\n\t\t\t\t\t\t\t(font\n\t\t\t\t\t\t\t\t(size 1.27 1.27)\n\t\t\t\t\t\t\t)\n\t\t\t\t\t\t)\n\t\t\t\t\t)\n\t\t\t\t)\n");
        }

        private static void PlacedSymbol(StringBuilder sb, ExportPart p, string reference, string libId, decimal x, decimal y, string root, string project)
        {
            sb.Append("\t(symbol\n\t\t(lib_id ").Append(Q(libId)).Append(")\n");
            sb.Append("\t\t(at ").Append(N(x)).Append(' ').Append(N(y)).Append(" 0)\n");
            sb.Append("\t\t(unit 1)\n\t\t(exclude_from_sim no)\n\t\t(in_bom yes)\n\t\t(on_board yes)\n\t\t(dnp no)\n");
            sb.Append("\t\t(uuid ").Append(Q(Uuid("comp " + p.Ref))).Append(")\n");
            Property(sb, "\t\t", "Reference", reference, x, y - (6 * Step), false);
            // the sheet's own reference, shown under KiCad's
            Property(sb, "\t\t", NdField, p.Ref, x, y - (4 * Step), false);
            Property(sb, "\t\t", "Value", p.Type, x, y - (2 * Step), false);
            Property(sb, "\t\t", "Footprint", "", x, y, true);
            Property(sb, "\t\t", "Datasheet", "", x, y, true);
            Property(sb, "\t\t", "Description", p.Title, x, y, true);
            for (int i = 0; i < p.Pins.Count; i++)
                sb.Append("\t\t(pin ").Append(Q(p.Pins[i].Number)).Append("\n\t\t\t(uuid ").Append(Q(Uuid("pin " + p.Ref + "." + p.Pins[i].Number))).Append(")\n\t\t)\n");
            sb.Append("\t\t(instances\n\t\t\t(project ").Append(Q(project)).Append("\n\t\t\t\t(path ").Append(Q("/" + root)).Append("\n");
            sb.Append("\t\t\t\t\t(reference ").Append(Q(reference)).Append(")\n\t\t\t\t\t(unit 1)\n\t\t\t\t)\n\t\t\t)\n\t\t)\n\t)\n");
        }
    }
}
