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
using System.Xml.Linq;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The KiCad and Logisim exports (PLAN.md section 4): both cards written, read back with a
    /// parser, and every signal and pin checked against the flattened sheet; the Logisim TTL
    /// mapping; an OPEN connection refuses the export.
    /// </summary>
    [TestFixture]
    public class ExportTests
    {
        private static readonly string CatalogFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "2A50-sync-modem-buffer-1050.rsc");

        private static readonly string Sheet3207 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3207-scsi-floppy.rsc");

        public static IEnumerable<string> Sheets()
        {
            yield return Sheet2A50;
            yield return Sheet3207;
        }

        [TestCaseSource(nameof(Sheets))]
        public void KiCadNetlist_HasEveryPartAndEverySignalWithExactlyItsPins(string sheet)
        {
            Netlist root = NetlistReader.ReadFile(sheet);
            ExportDesign design = ExportDesign.Build(root, new ChipCatalog(CatalogFolder));
            Assert.That(design.Ok, Is.True, string.Join(Environment.NewLine, design.Problems));
            List<object> file = SExpr.Parse(KiCadExport.Netlist(design));
            Assert.That(file[0], Is.EqualTo("export"));

            // what the sheet says, straight from the flattened design
            Netlist flat = Hierarchy.Flatten(root);
            Dictionary<string, string> want = new(StringComparer.Ordinal);
            for (int i = 0; i < flat.Nets.Count; i++)
                want[LogicSim.KeyOf(flat.Nets[i])] = PinSet(flat.Nets[i]);

            Dictionary<string, string> got = new(StringComparer.Ordinal);
            Dictionary<string, string> comps = new(StringComparer.Ordinal);
            // KiCad's reference of each part (U1, J1, R1 ...) and the sheet's own, kept in the
            // field "ND reference" (BUGS.md B29)
            Dictionary<string, string> ndOf = new(StringComparer.Ordinal);
            List<object> components = SExpr.Child(file, "components")!;
            for (int i = 1; i < components.Count; i++)
            {
                List<object> comp = (List<object>)components[i];
                string kicad = SExpr.Value(comp, "ref")!;
                Assert.That(KiCadReference.IsMatch(kicad), Is.True, kicad + " is letters and a number");
                Assert.That(ndOf.ContainsKey(kicad), Is.False, kicad + " is used once");
                ndOf[kicad] = NdReference(comp);
                comps[ndOf[kicad]] = SExpr.Value(comp, "value")!;
            }
            List<object> nets = SExpr.Child(file, "nets")!;
            for (int i = 1; i < nets.Count; i++)
            {
                List<object> net = (List<object>)nets[i];
                List<string> pins = new();
                for (int k = 1; k < net.Count; k++)
                {
                    List<object> node = (List<object>)net[k];
                    if ((string)node[0] == "node")
                        pins.Add(ndOf[SExpr.Value(node, "ref")!] + "." + SExpr.Value(node, "pin"));
                }
                pins.Sort(StringComparer.Ordinal);
                got[SExpr.Value(net, "name")!] = string.Join(" ", pins);
            }

            Assert.That(got.Count, Is.EqualTo(want.Count));
            // a dictionary has no index: foreach over it, as the coding rules allow
            foreach (KeyValuePair<string, string> w in want)
            {
                Assert.That(got.ContainsKey(w.Key), Is.True, "signal " + w.Key);
                Assert.That(got[w.Key], Is.EqualTo(w.Value), "pins of " + w.Key);
            }
            for (int i = 0; i < flat.Parts.Count; i++)
                Assert.That(comps[flat.Parts[i].Ref], Is.EqualTo(flat.Parts[i].Type));
        }

        // a reference KiCad's annotation check takes: letters, then a number from 1
        private static readonly System.Text.RegularExpressions.Regex KiCadReference = new("^[A-Z]+[1-9][0-9]*$");

        // the value of the field "ND reference" of a netlist comp: (fields (field (name N) V))
        private static string NdReference(List<object> comp)
        {
            List<object> fields = SExpr.Child(comp, "fields")!;
            for (int i = 1; i < fields.Count; i++)
            {
                List<object> f = (List<object>)fields[i];
                if (SExpr.Value(f, "name") == KiCadExport.NdField && f.Count > 2 && f[2] is string v)
                    return v;
            }
            throw new AssertionException("no ND reference field in " + SExpr.Value(comp, "ref"));
        }

        [Test]
        public void KiCadReferences_ArePrefixAndNumber_ByKind()
        {
            ExportDesign design = ExportDesign.Build(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(CatalogFolder));
            Dictionary<string, string> refs = KiCadExport.References(design);
            Assert.That(refs.Count, Is.EqualTo(design.Parts.Count));
            Assert.That(refs["P"], Is.EqualTo("J1"), "the backplane connector");
            int chips = 0, passives = 0;
            for (int i = 0; i < design.Parts.Count; i++)
            {
                ExportPart p = design.Parts[i];
                string r = refs[p.Ref];
                Assert.That(KiCadReference.IsMatch(r), Is.True, r);
                if (PassiveParts.KindOf(p.Type) == PassiveKind.Resistor)
                {
                    Assert.That(r, Does.StartWith("R").And.Not.StartWith("RN"), p.Ref);
                    passives++;
                }
                else if (PassiveParts.KindOf(p.Type) == PassiveKind.Capacitor)
                {
                    Assert.That(r, Does.StartWith("C"), p.Ref);
                    passives++;
                }
                else if (!p.IsConnector && !PassiveParts.IsPassive(p.Type))
                {
                    Assert.That(r, Does.StartWith("U"), p.Ref);
                    chips++;
                }
            }
            Assert.That(chips, Is.GreaterThan(30));
            Assert.That(passives, Is.GreaterThan(0));
            // the ND reference is shown on the drawing (not hidden) under the KiCad one
            string sch = KiCadExport.Schematic(design, "test");
            Assert.That(sch, Does.Contain("(property \"ND reference\" \"18-19E\""));
            Assert.That(sch, Does.Contain("(reference \"" + refs["18-19E"] + "\")"));
        }

        // where the KiCad 9 installer puts kicad-cli, under Program Files (checked 2026-11-29)
        private static readonly string KiCadCli = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ProgramFiles), "KiCad", "9.0", "bin", "kicad-cli.exe");

        /// <summary>
        /// KiCad 9 reads the exported schematic without an annotation warning (BUGS.md B29), and
        /// the netlist it makes from that schematic has exactly the parts (KiCad reference, value,
        /// ND reference field), signals and pins of the exported netlist. Skipped only when
        /// kicad-cli is not installed.
        /// </summary>
        [TestCaseSource(nameof(Sheets))]
        [Category("KiCadTools")]
        public void KiCad_ReadsTheSchematic_WithNoAnnotationWarning_AndGivesTheSameNetlist(string sheet)
        {
            if (!File.Exists(KiCadCli))
                Assert.Ignore("kicad-cli 9.0 is not installed at " + KiCadCli + ".");
            ExportDesign design = ExportDesign.Build(NetlistReader.ReadFile(sheet), new ChipCatalog(CatalogFolder));
            string dir = Path.Combine(Path.GetTempPath(), "retroschematic-kicad-" + Guid.NewGuid().ToString("N"));
            Directory.CreateDirectory(dir);
            try
            {
                string sch = Path.Combine(dir, "card.kicad_sch");
                string back = Path.Combine(dir, "back.net");
                File.WriteAllText(sch, KiCadExport.Schematic(design, "card"));
                System.Diagnostics.ProcessStartInfo psi = new(KiCadCli)
                {
                    RedirectStandardOutput = true,
                    RedirectStandardError = true,
                    UseShellExecute = false,
                    CreateNoWindow = true,
                };
                psi.ArgumentList.Add("sch");
                psi.ArgumentList.Add("export");
                psi.ArgumentList.Add("netlist");
                psi.ArgumentList.Add("-o");
                psi.ArgumentList.Add(back);
                psi.ArgumentList.Add(sch);
                using System.Diagnostics.Process proc = System.Diagnostics.Process.Start(psi)!;
                System.Threading.Tasks.Task<string> err = proc.StandardError.ReadToEndAsync();
                string output = proc.StandardOutput.ReadToEnd() + err.Result;
                proc.WaitForExit();
                Assert.That(proc.ExitCode, Is.EqualTo(0), output);
                Assert.That(output, Does.Not.Contain("annotation"), "KiCad's annotation check: " + output);
                Assert.That(Shape(SExpr.Parse(File.ReadAllText(back)), true), Is.EqualTo(Shape(SExpr.Parse(KiCadExport.Netlist(design)), false)));
            }
            finally
            {
                Directory.Delete(dir, true);
            }
        }

        // a netlist as text to compare: every part (reference, value, ND reference) and every
        // signal with its pins, each list sorted. KiCad writes a local label's net as /NAME and
        // a / in a name as {slash}; that is taken back. A netlist net is (net (code) (name)
        // (class) node ...)
        private static string Shape(List<object> file, bool fromKiCad)
        {
            List<string> lines = new();
            List<object> components = SExpr.Child(file, "components")!;
            for (int i = 1; i < components.Count; i++)
            {
                List<object> comp = (List<object>)components[i];
                lines.Add("comp " + SExpr.Value(comp, "ref") + " " + SExpr.Value(comp, "value") + " " + NdReference(comp));
            }
            List<object> nets = SExpr.Child(file, "nets")!;
            for (int i = 1; i < nets.Count; i++)
            {
                List<object> net = (List<object>)nets[i];
                string name = SExpr.Value(net, "name")!;
                // KiCad lists each symbol pin that is on no signal as a net of its own with that
                // one pin; the export lists only signals, so such a net is left out (it must hold
                // exactly one pin, so a real signal is never left out this way)
                if (fromKiCad && name.StartsWith("unconnected-(", StringComparison.Ordinal))
                {
                    Assert.That(net.Count, Is.EqualTo(5), name + " holds one pin");
                    continue;
                }
                if (fromKiCad)
                {
                    Assert.That(name, Does.StartWith("/"), name);
                    name = name.Substring(1).Replace("{slash}", "/", StringComparison.Ordinal);
                }
                List<string> pins = new();
                for (int k = 1; k < net.Count; k++)
                {
                    List<object> node = (List<object>)net[k];
                    if ((string)node[0] == "node")
                        pins.Add(SExpr.Value(node, "ref") + "." + SExpr.Value(node, "pin"));
                }
                pins.Sort(StringComparer.Ordinal);
                lines.Add("net " + name + ": " + string.Join(" ", pins));
            }
            lines.Sort(StringComparer.Ordinal);
            return string.Join("\n", lines);
        }

        [TestCaseSource(nameof(Sheets))]
        public void KiCadSchematic_HasASymbolPerPart_AndALabelOnEveryConnectedPin(string sheet)
        {
            ExportDesign design = ExportDesign.Build(NetlistReader.ReadFile(sheet), new ChipCatalog(CatalogFolder));
            List<object> file = SExpr.Parse(KiCadExport.Schematic(design, "test"));
            Assert.That(file[0], Is.EqualTo("kicad_sch"));
            Assert.That(SExpr.Value(file, "version"), Is.EqualTo("20250114"));
            int symbols = 0, labels = 0, nodes = 0;
            for (int i = 1; i < file.Count; i++)
            {
                if (file[i] is List<object> l && (string)l[0] == "symbol")
                    symbols++;
                if (file[i] is List<object> m && (string)m[0] == "label")
                    labels++;
            }
            for (int i = 0; i < design.Nets.Count; i++)
                nodes += design.Nets[i].Nodes.Count;
            Assert.That(symbols, Is.EqualTo(design.Parts.Count));
            Assert.That(labels, Is.EqualTo(nodes));
        }

        [TestCaseSource(nameof(Sheets))]
        public void LogisimFile_JoinsEveryPinOfEverySignal_ByTunnelsOnThePorts(string sheet)
        {
            ExportDesign design = ExportDesign.Build(NetlistReader.ReadFile(sheet), new ChipCatalog(CatalogFolder));
            LogisimResult result = LogisimExport.Write(design);
            XDocument doc = XDocument.Parse(result.Text);
            XElement project = doc.Root!;
            string mainName = project.Element("main")!.Attribute("name")!.Value;

            // every subcircuit's port offsets, from its appearance (port place minus anchor) and
            // the pin number in its inner pin's label
            Dictionary<string, List<(int X, int Y, string Pin)>> subPorts = new(StringComparer.Ordinal);
            XElement? main = null;
            List<XElement> circuits = new(project.Elements("circuit"));
            for (int i = 0; i < circuits.Count; i++)
            {
                string name = circuits[i].Attribute("name")!.Value;
                if (name == mainName)
                {
                    main = circuits[i];
                    continue;
                }
                Dictionary<string, string> pinLabel = new(StringComparer.Ordinal);
                List<XElement> comps = new(circuits[i].Elements("comp"));
                for (int k = 0; k < comps.Count; k++)
                {
                    // the subcircuit's own pins; a built one also holds gates and tunnels (B28)
                    if (comps[k].Attribute("name")!.Value != "Pin")
                        continue;
                    string label = Attr(comps[k], "label")!;
                    pinLabel[comps[k].Attribute("loc")!.Value] = label.Substring(label.LastIndexOf('(') + 1).TrimEnd(')');
                }
                XElement appear = circuits[i].Element("appear")!;
                XElement anchor = appear.Element("circ-anchor")!;
                int ax = Int(anchor, "x"), ay = Int(anchor, "y");
                List<(int, int, string)> ports = new();
                List<XElement> cps = new(appear.Elements("circ-port"));
                for (int k = 0; k < cps.Count; k++)
                    ports.Add((Int(cps[k], "x") - ax, Int(cps[k], "y") - ay, pinLabel["(" + cps[k].Attribute("pin")!.Value + ")"]));
                subPorts[name] = ports;
            }
            Assert.That(main, Is.Not.Null);

            // which part pin sits at each point of the main circuit
            Dictionary<(int, int), string> pinAt = new();
            Dictionary<(int, int), string> tunnelAt = new();
            List<XElement> all = new(main!.Elements("comp"));
            for (int i = 0; i < all.Count; i++)
            {
                XElement c = all[i];
                (int x, int y) = Loc(c.Attribute("loc")!.Value);
                string name = c.Attribute("name")!.Value;
                string? lib = c.Attribute("lib")?.Value;
                if (lib == "0" && name == "Tunnel")
                    tunnelAt[(x, y)] = Attr(c, "label")!;
                else if (lib == "0" && name == "Pin")
                    pinAt[(x, y)] = Attr(c, "label")!;
                else if (lib == "1")
                {
                    LogisimTtl ttl = LogisimTtl.Find(name)!;
                    for (int n = 1; n <= ttl.Pins; n++)
                    {
                        (int X, int Y)? off = ttl.PortOffset(n);
                        if (off != null)
                            pinAt[(x + off.Value.X, y + off.Value.Y)] = Attr(c, "label") + "." + n.ToString(CultureInfo.InvariantCulture);
                    }
                }
                else
                {
                    List<(int X, int Y, string Pin)> ports = subPorts[name];
                    for (int k = 0; k < ports.Count; k++)
                        pinAt[(x + ports[k].X, y + ports[k].Y)] = Attr(c, "label") + "." + ports[k].Pin;
                }
            }

            Dictionary<string, List<string>> got = new(StringComparer.Ordinal);
            // a dictionary has no index: foreach over it, as the coding rules allow
            foreach (KeyValuePair<(int, int), string> t in tunnelAt)
            {
                Assert.That(pinAt.ContainsKey(t.Key), Is.True, "tunnel " + t.Value + " at " + t.Key + " is on no port");
                if (!got.TryGetValue(t.Value, out List<string>? list))
                    got[t.Value] = list = new List<string>();
                list.Add(pinAt[t.Key]);
            }

            // the design's signals, without the TTL parts' supply pins (no port in Logisim)
            int checkedNets = 0;
            for (int i = 0; i < design.Nets.Count; i++)
            {
                List<string> want = new();
                for (int k = 0; k < design.Nets[i].Nodes.Count; k++)
                {
                    ExportNode node = design.Nets[i].Nodes[k];
                    ExportPart part = design.Part(node.Ref)!;
                    LogisimTtl? ttl = LogisimTtl.For(part, out _);
                    if (ttl != null && ttl.PortOffset(int.Parse(node.Pin, CultureInfo.InvariantCulture)) == null)
                        continue;
                    want.Add(node.Ref + "." + node.Pin);
                }
                if (want.Count == 0)
                {
                    Assert.That(got.ContainsKey(design.Nets[i].Name), Is.False);
                    continue;
                }
                want.Sort(StringComparer.Ordinal);
                List<string> have = got[design.Nets[i].Name];
                have.Sort(StringComparer.Ordinal);
                Assert.That(string.Join(" ", have), Is.EqualTo(string.Join(" ", want)), design.Nets[i].Name);
                checkedNets++;
            }
            Assert.That(checkedNets, Is.GreaterThan(100));
        }

        [TestCase("7400", "7400")]
        [TestCase("74LS00", "7400")]
        [TestCase("74S240", "74240")]
        [TestCase("74LS244", "74244")]
        [TestCase("7474", "7474")]
        [TestCase("74157", "74157")]
        [TestCase("7451", "7451")]
        [TestCase("74LS51", null)]
        [TestCase("74153", null)]
        [TestCase("74LS629", null)]
        public void LogisimTtlMapping(string type, string? id)
        {
            // 74LS51: Logisim's 7451 has pins 11 and 12 unused, the 74LS51 uses them (B26);
            // 74153 and 74LS629: the TTL library has no such part
            Netlist n = new() { Format = "nd-netlist", FormatVersion = 1 };
            n.Parts.Add(new Part { Ref = "U1", Type = type });
            ExportDesign d = ExportDesign.Build(n, new ChipCatalog(CatalogFolder));
            LogisimTtl? ttl = LogisimTtl.For(d.Part("U1")!, out string why);
            Assert.That(ttl?.Id, Is.EqualTo(id), why);
        }

        [Test]
        public void ATtlPart_HasItsPortsWhereLogisimPutsThem()
        {
            // AbstractTtlGate.updatePorts, facing east: 7404 pin 1 at (10, 30), pin 2 at (30, 30),
            // pin 8 at (140 - 10, -30), pin 13 at (140 - 5 x 20 - 10, -30); supply pins 7 and 14 have none. Checked with
            // Logisim 3.8.0: a 7404 wired at these points gave the inverter's truth table
            LogisimTtl t = LogisimTtl.Find("7404")!;
            Assert.That(t.PortOffset(1), Is.EqualTo((10, 30)));
            Assert.That(t.PortOffset(2), Is.EqualTo((30, 30)));
            Assert.That(t.PortOffset(13), Is.EqualTo((30, -30)));
            Assert.That(t.PortOffset(8), Is.EqualTo((130, -30)));
            Assert.That(t.PortOffset(7), Is.Null);
            Assert.That(t.PortOffset(14), Is.Null);
            Assert.That(LogisimTtl.Find("74273")!.PortOffset(1), Is.EqualTo((10, 50)), "octal flops are 80 high");
        }

        [Test]
        public void AnOpenConnection_RefusesBothExports_AndIsListed()
        {
            Netlist n = new() { Format = "nd-netlist", FormatVersion = 1 };
            n.Parts.Add(new Part { Ref = "U1", Type = "7400" });
            Net a = new() { Name = "A", Active = ActiveLevel.None };
            a.Pins.Add(new PinReference { At = "U1.1", Confidence = Confidence.Read });
            a.Pins.Add(new PinReference { At = "U1.4", Confidence = Confidence.Open });
            n.Nets.Add(a);
            ExportDesign d = ExportDesign.Build(n, new ChipCatalog(CatalogFolder));
            Assert.That(d.Ok, Is.False);
            Assert.That(d.Open, Is.EqualTo(new[] { "A: U1.4" }));
            ExportException k = Assert.Throws<ExportException>(() => KiCadExport.Netlist(d))!;
            Assert.That(k.Lines, Is.EqualTo(new[] { "OPEN: A: U1.4" }));
            Assert.Throws<ExportException>(() => KiCadExport.Schematic(d, "x"));
            Assert.Throws<ExportException>(() => LogisimExport.Write(d));
        }

        [Test]
        public void APinTheChipDoesNotHave_RefusesTheExport()
        {
            Netlist n = new() { Format = "nd-netlist", FormatVersion = 1 };
            n.Parts.Add(new Part { Ref = "U1", Type = "7400" });
            Net a = new() { Name = "A", Active = ActiveLevel.Low };
            a.Pins.Add(new PinReference { At = "U1.15", Confidence = Confidence.Read });
            n.Nets.Add(a);
            ExportDesign d = ExportDesign.Build(n, new ChipCatalog(CatalogFolder));
            Assert.That(d.Problems, Is.EqualTo(new[] { "Signal A_0: 7400 U1 has no pin 15." }));
        }

        [Test]
        public void KiCadStrings_AreQuoted()
        {
            Assert.That(KiCadExport.Q("a\"b\\c"), Is.EqualTo("\"a\\\"b\\\\c\""));
            Assert.That(LogisimExport.CircuitName("74153 (no model)"), Is.EqualTo("L_74153__no_model_"));
        }

        private static string PinSet(Net n)
        {
            List<string> pins = new();
            for (int i = 0; i < n.Pins.Count; i++)
                pins.Add(n.Pins[i].At);
            pins.Sort(StringComparer.Ordinal);
            return string.Join(" ", pins);
        }

        private static string? Attr(XElement comp, string name)
        {
            List<XElement> a = new(comp.Elements("a"));
            for (int i = 0; i < a.Count; i++)
            {
                if (a[i].Attribute("name")!.Value == name)
                    return a[i].Attribute("val")!.Value;
            }
            return null;
        }

        private static int Int(XElement e, string name) => int.Parse(e.Attribute(name)!.Value, CultureInfo.InvariantCulture);

        private static (int, int) Loc(string loc)
        {
            int comma = loc.IndexOf(',');
            return (int.Parse(loc.Substring(1, comma - 1), CultureInfo.InvariantCulture), int.Parse(loc.Substring(comma + 1, loc.Length - comma - 2), CultureInfo.InvariantCulture));
        }

        /// <summary>
        /// A small s-expression reader for the KiCad files: lists, quoted strings (backslash
        /// escapes) and bare words.
        /// </summary>
        private static class SExpr
        {
            public static List<object> Parse(string text)
            {
                int pos = 0;
                Skip(text, ref pos);
                List<object> result = (List<object>)Read(text, ref pos);
                Skip(text, ref pos);
                Assert.That(pos, Is.EqualTo(text.Length), "text after the closing parenthesis");
                return result;
            }

            public static List<object>? Child(List<object> list, string head)
            {
                for (int i = 1; i < list.Count; i++)
                {
                    if (list[i] is List<object> l && l.Count > 0 && (string)l[0] == head)
                        return l;
                }
                return null;
            }

            public static string? Value(List<object> list, string head)
            {
                List<object>? c = Child(list, head);
                return c == null || c.Count < 2 ? null : c[1] as string;
            }

            private static object Read(string t, ref int pos)
            {
                if (t[pos] == '(')
                {
                    pos++;
                    List<object> l = new();
                    Skip(t, ref pos);
                    while (t[pos] != ')')
                    {
                        l.Add(Read(t, ref pos));
                        Skip(t, ref pos);
                    }
                    pos++;
                    return l;
                }
                StringBuilder sb = new();
                if (t[pos] == '"')
                {
                    pos++;
                    while (t[pos] != '"')
                    {
                        if (t[pos] == '\\')
                            pos++;
                        sb.Append(t[pos++]);
                    }
                    pos++;
                    return sb.ToString();
                }
                while (!char.IsWhiteSpace(t[pos]) && t[pos] != '(' && t[pos] != ')')
                    sb.Append(t[pos++]);
                return sb.ToString();
            }

            private static void Skip(string t, ref int pos)
            {
                while (pos < t.Length && char.IsWhiteSpace(t[pos]))
                    pos++;
            }
        }
    }
}
