//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Globalization;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The Logisim subcircuits built from the chip files' behaviour (docs/BUGS.md B28). The test
    /// marked <c>LogisimTools</c> runs Logisim-evolution 3.8 headless (<c>-tty table</c>) on each
    /// built subcircuit with no stored bits and checks every row against the chip file's formulas;
    /// it is skipped only when Logisim or Java is not installed, and must pass when they are.
    /// </summary>
    [TestFixture]
    public class LogisimBuildTests
    {
        // where the Logisim-evolution 3.8.0 installer puts its jar, under Program Files (checked 2026-11-29)
        private static readonly string LogisimJar = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ProgramFiles), "logisim-evolution", "app", "logisim-evolution-3.8.0-all.jar");

        private static readonly string CatalogFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        // a table of more inputs than this is not run (2^14 rows)
        private const int MaxInputs = 14;

        public static IEnumerable<string> Sheets()
        {
            yield return "nord-10/1050-sync-modem-buffer.rsc";
            yield return "nd-100/3207-scsi-floppy.rsc";
        }

        [TestCaseSource(nameof(Sheets))]
        public void PartsOutsideTheTtlLibrary_AreBuilt_OrNamedWithTheReason(string sheet)
        {
            ExportDesign design = ExportDesign.Build(NetlistReader.ReadFile(Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", sheet)), new ChipCatalog(CatalogFolder));
            LogisimResult r = LogisimExport.Write(design);
            TestContext.Out.WriteLine(string.Join("\n", r.Built));
            TestContext.Out.WriteLine(string.Join("\n", r.Notes));
            Assert.That(r.Built.Count, Is.GreaterThan(0));
            // every empty subcircuit says why
            for (int i = 0; i < r.Subcircuits.Count; i++)
                Assert.That(string.Join("\n", r.Notes), Does.Contain(r.Subcircuits[i] + " is empty: "));
        }

        [Test]
        public void Card3207_The112FlipFlops_LetPresetWin_AndSaySo()
        {
            // owner, 2026-11-29: where the chip file says neither wins, the export lets preset win
            // on the stored bit and names how that differs from the datasheet
            ExportDesign design = ExportDesign.Build(NetlistReader.ReadFile(Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3207-scsi-floppy.rsc")), new ChipCatalog(CatalogFolder));
            LogisimResult r = LogisimExport.Write(design);
            int found = 0;
            for (int i = 0; i < r.Built.Count; i++)
            {
                if (!r.Built[i].Contains(": 74F112") && !r.Built[i].Contains(": 74LS112") && !r.Built[i].Contains(": 74S112"))
                    continue;
                found++;
                Assert.That(r.Built[i], Does.Contain("here preset wins, so the bit is 1 afterwards"), r.Built[i]);
                Assert.That(r.Built[i], Does.Contain("Q-bar while both act is high"), r.Built[i]);
            }
            Assert.That(found, Is.EqualTo(3), "74F112, 74LS112 and 74S112 on card 3207");
        }

        [Test]
        public void TwoA50_The74174IsBuilt_TheUartAndTheOneShotAreNot()
        {
            ExportDesign design = ExportDesign.Build(NetlistReader.ReadFile(Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1050-sync-modem-buffer.rsc")), new ChipCatalog(CatalogFolder));
            LogisimResult r = LogisimExport.Write(design);
            string built = string.Join("\n", r.Built);
            string notes = string.Join("\n", r.Notes);
            Assert.That(built, Does.Contain("L_74174: 74174"));
            Assert.That(notes, Does.Contain("COM2601_no_model is empty: its chip file has no logic behaviour"));
            Assert.That(notes, Does.Contain("L_74221_no_model is empty: it has a one-shot"));
        }

        [TestCaseSource(nameof(Sheets))]
        [Category("LogisimTools")]
        public void EveryBuiltGateSubcircuit_GivesTheFormulasTruthTable_InLogisim(string sheet)
        {
            if (!File.Exists(LogisimJar))
                Assert.Ignore("Logisim-evolution 3.8.0 is not installed at " + LogisimJar + ".");
            ChipCatalog catalog = new(CatalogFolder);
            ExportDesign design = ExportDesign.Build(NetlistReader.ReadFile(Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", sheet)), catalog);
            LogisimResult r = LogisimExport.Write(design);
            string dir = Path.Combine(Path.GetTempPath(), "retroschematic-logisim-" + Guid.NewGuid().ToString("N"));
            Directory.CreateDirectory(dir);
            int run = 0;
            try
            {
                string file = Path.Combine(dir, "sheet.circ");
                File.WriteAllText(file, r.Text);
                for (int i = 0; i < r.Built.Count; i++)
                {
                    string name = r.Built[i].Substring(0, r.Built[i].IndexOf(':'));
                    string type = r.Built[i].Substring(name.Length + 2).Split(' ')[0];
                    ChipInfo chip = catalog.Get(type)!;
                    if (chip.Behaviour!.Stored.Count > 0 || !Readable(chip, out List<int> inputs) || inputs.Count > MaxInputs)
                        continue;
                    (int code, string output) = Logisim(dir, "--toplevel-circuit", name, "-tty", "table", file);
                    Assert.That(code, Is.EqualTo(0), name + ": " + output);
                    CheckTable(chip, name, output);
                    run++;
                }
            }
            finally
            {
                Directory.Delete(dir, true);
            }
            TestContext.Out.WriteLine(run + " subcircuits checked");
            Assert.That(run, Is.GreaterThan(0));
        }

        [TestCaseSource(nameof(Sheets))]
        [Category("LogisimTools")]
        public void EveryBuiltSubcircuitWithStoredBits_FollowsTheStepper_OverClockEdges_InLogisim(string sheet)
        {
            if (!File.Exists(LogisimJar))
                Assert.Ignore("Logisim-evolution 3.8.0 is not installed at " + LogisimJar + ".");
            ChipCatalog catalog = new(CatalogFolder);
            ExportDesign design = ExportDesign.Build(NetlistReader.ReadFile(Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", sheet)), catalog);
            LogisimResult r = LogisimExport.Write(design);
            string dir = Path.Combine(Path.GetTempPath(), "retroschematic-logisim-" + Guid.NewGuid().ToString("N"));
            Directory.CreateDirectory(dir);
            int run = 0;
            try
            {
                for (int i = 0; i < r.Built.Count; i++)
                {
                    string name = r.Built[i].Substring(0, r.Built[i].IndexOf(':'));
                    string type = r.Built[i].Substring(name.Length + 2).Split(' ')[0];
                    ChipInfo chip = catalog.Get(type)!;
                    if (chip.Behaviour!.Stored.Count == 0)
                        continue;
                    string file = Path.Combine(dir, name + ".circ");
                    List<int> columns = ClockedWrapper(r.Text, name, chip, file);
                    if (columns.Count == 0)
                    {
                        TestContext.Out.WriteLine(name + ": not run, more than 14 inputs besides the clocks");
                        continue;
                    }
                    (int code, string output) = Logisim(dir, "--toplevel-circuit", name, "-tty", "halt", "-tty", "table", file);
                    Assert.That(code, Is.EqualTo(0), name + ": " + output);
                    CheckSteps(chip, name, columns, output);
                    run++;
                }
            }
            finally
            {
                Directory.Delete(dir, true);
            }
            TestContext.Out.WriteLine(run + " subcircuits with stored bits checked");
            Assert.That(run, Is.GreaterThan(0));
        }

        // Turns the subcircuit into a top circuit that runs by itself (docs/BUGS.md B31): every
        // input Pin becomes a Logisim Clock on the same place (its tunnel joins it there), the
        // clock pins toggle every 2 ticks starting one tick late and every other input counts in
        // binary every 8, 16, 32 ... ticks (the at-once pins 4 ticks later), so a clock, an
        // at-once pin and a data pin never change in the same tick; each input is copied to an extra output so a printed row says its inputs (rows
        // are printed only when something changes, measured 2026-12-08); a halt clock ends the
        // run. Returns the pin number of each printed column, or nothing when there are too many
        // inputs.
        private static List<int> ClockedWrapper(string text, string name, ChipInfo chip, string file)
        {
            System.Xml.Linq.XDocument doc = System.Xml.Linq.XDocument.Parse(text);
            System.Xml.Linq.XElement? circuit = null;
            List<System.Xml.Linq.XElement> circuits = new(doc.Root!.Elements("circuit"));
            for (int i = 0; i < circuits.Count; i++)
            {
                if ((string?)circuits[i].Attribute("name") == name)
                    circuit = circuits[i];
            }
            Assert.That(circuit, Is.Not.Null, name);
            List<System.Xml.Linq.XElement> comps = new(circuit!.Elements("comp"));
            List<int> outputs = new();
            List<int> inputs = new();
            List<string> tunnels = new();
            List<System.Xml.Linq.XElement> inputPins = new();
            for (int i = 0; i < comps.Count; i++)
            {
                if ((string?)comps[i].Attribute("name") != "Pin")
                    continue;
                string label = Attr(comps[i], "label");
                int number = int.Parse(label.Substring(label.LastIndexOf('(') + 1).TrimEnd(')'), NumberStyles.Integer, CultureInfo.InvariantCulture);
                string loc = (string)comps[i].Attribute("loc")!;
                string tunnel = "";
                for (int k = 0; k < comps.Count; k++)
                {
                    if ((string?)comps[k].Attribute("name") == "Tunnel" && (string?)comps[k].Attribute("loc") == loc)
                        tunnel = Attr(comps[k], "label");
                }
                if (Attr(comps[i], "output") == "true")
                {
                    // every printed pin goes to one column at x 1200 in this order, so the order
                    // of the printed columns is plain whatever way Logisim sorts the pins
                    string to = "(1200," + (100 + (outputs.Count * 20)).ToString(CultureInfo.InvariantCulture) + ")";
                    outputs.Add(number);
                    comps[i].SetAttributeValue("loc", to);
                    circuit.Add(new System.Xml.Linq.XElement("comp", new System.Xml.Linq.XAttribute("lib", "0"), new System.Xml.Linq.XAttribute("loc", to), new System.Xml.Linq.XAttribute("name", "Tunnel"), A2("label", tunnel)));
                    continue;
                }
                inputs.Add(number);
                inputPins.Add(comps[i]);
                tunnels.Add(tunnel);
            }
            int data = 0;
            for (int k = 0; k < inputs.Count; k++)
            {
                if (chip.Pins[PinIndex(chip, inputs[k])].Role != "clock")
                    data++;
            }
            if (data > 14)
                return new List<int>();
            List<string> atOnce = AtOncePins(chip);
            List<string> keys = ChipTruthTables.PinKeys(chip);
            int d = 0;
            for (int k = 0; k < inputs.Count; k++)
            {
                System.Xml.Linq.XElement pin = inputPins[k];
                int index = PinIndex(chip, inputs[k]);
                bool isClock = chip.Pins[index].Role == "clock";
                // clocks change on odd ticks, at-once pins (set, clear, load) on ticks 4 past a
                // multiple of 8, the rest on multiples of 8: a load released in the same tick as
                // its data changes is a race that Logisim and the stepper settle differently
                int half = isClock ? 2 : 8 << d;
                int phase = isClock ? 1 : atOnce.Contains(keys[index]) ? 4 : 0;
                if (!isClock)
                    d++;
                System.Xml.Linq.XElement clock = new("comp", new System.Xml.Linq.XAttribute("lib", "0"), new System.Xml.Linq.XAttribute("loc", (string)pin.Attribute("loc")!), new System.Xml.Linq.XAttribute("name", "Clock"),
                    A2("highDuration", half), A2("lowDuration", half));
                if (phase > 0)
                    clock.Add(A2("phaseOffset", phase));
                pin.ReplaceWith(clock);
                string at = "(1200," + (100 + ((outputs.Count + k) * 20)).ToString(CultureInfo.InvariantCulture) + ")";
                circuit.Add(new System.Xml.Linq.XElement("comp", new System.Xml.Linq.XAttribute("lib", "0"), new System.Xml.Linq.XAttribute("loc", at), new System.Xml.Linq.XAttribute("name", "Tunnel"), A2("label", tunnels[k])));
                circuit.Add(new System.Xml.Linq.XElement("comp", new System.Xml.Linq.XAttribute("lib", "0"), new System.Xml.Linq.XAttribute("loc", at), new System.Xml.Linq.XAttribute("name", "Pin"),
                    A2("facing", "west"), A2("output", "true"), A2("label", "echo " + inputs[k].ToString(CultureInfo.InvariantCulture))));
            }
            // the halt clock rises once every input pattern has been through
            circuit.Add(new System.Xml.Linq.XElement("comp", new System.Xml.Linq.XAttribute("lib", "0"), new System.Xml.Linq.XAttribute("loc", "(1000,40)"), new System.Xml.Linq.XAttribute("name", "Clock"),
                A2("highDuration", 1), A2("lowDuration", 16 << data)));
            circuit.Add(new System.Xml.Linq.XElement("comp", new System.Xml.Linq.XAttribute("lib", "0"), new System.Xml.Linq.XAttribute("loc", "(1000,40)"), new System.Xml.Linq.XAttribute("name", "Tunnel"), A2("label", "halt_wire")));
            circuit.Add(new System.Xml.Linq.XElement("comp", new System.Xml.Linq.XAttribute("lib", "0"), new System.Xml.Linq.XAttribute("loc", "(1200,40)"), new System.Xml.Linq.XAttribute("name", "Tunnel"), A2("label", "halt_wire")));
            circuit.Add(new System.Xml.Linq.XElement("comp", new System.Xml.Linq.XAttribute("lib", "0"), new System.Xml.Linq.XAttribute("loc", "(1200,40)"), new System.Xml.Linq.XAttribute("name", "Pin"),
                A2("facing", "west"), A2("output", "true"), A2("label", "halt")));
            doc.Save(file);
            // the columns: the outputs, then the copies, top to bottom
            List<int> columns = new(outputs);
            for (int k = 0; k < inputs.Count; k++)
                columns.Add(-inputs[k]);
            return columns;
        }

        // the pins that act at once on a stored bit: set and clear pins and every pin an
        // at-once rule reads
        private static List<string> AtOncePins(ChipInfo chip)
        {
            List<string> pins = new();
            for (int i = 0; i < chip.Behaviour!.Stored.Count; i++)
            {
                StoredBit s = chip.Behaviour.Stored[i];
                if (s.Set != null)
                    pins.Add(s.Set.Pin);
                if (s.Clear != null)
                    pins.Add(s.Clear.Pin);
                for (int k = 0; k < s.Async.Count; k++)
                {
                    string[] words = s.Async[k].When.Split(new[] { ' ', '(', ')' }, StringSplitOptions.RemoveEmptyEntries);
                    for (int w = 0; w < words.Length; w++)
                        pins.Add(words[w]);
                }
            }
            return pins;
        }

        private static string Attr(System.Xml.Linq.XElement comp, string name)
        {
            List<System.Xml.Linq.XElement> a = new(comp.Elements("a"));
            for (int i = 0; i < a.Count; i++)
            {
                if ((string?)a[i].Attribute("name") == name)
                    return (string)a[i].Attribute("val")!;
            }
            return "";
        }

        private static System.Xml.Linq.XElement A2(string name, object value)
            => new("a", new System.Xml.Linq.XAttribute("name", name), new System.Xml.Linq.XAttribute("val", Convert.ToString(value, CultureInfo.InvariantCulture)!));

        // Every printed row: the inputs from the copy columns go into the stepper, one step, and
        // each output must match. Logisim starts a stored bit at 0, the stepper at X: an output
        // the stepper does not know yet is not compared.
        private static void CheckSteps(ChipInfo chip, string name, List<int> columns, string output)
        {
            string[] lines = output.Replace("\r", "", StringComparison.Ordinal).Split('\n');
            List<string> keys = ChipTruthTables.PinKeys(chip);
            ChipStepper s = new(chip);
            int rows = 0;
            int compared = 0;
            for (int li = 0; li < lines.Length; li++)
            {
                string[] v = lines[li].Split(new[] { '\t', ' ' }, StringSplitOptions.RemoveEmptyEntries);
                if (v.Length != columns.Count)
                    continue;
                for (int c = 0; c < columns.Count; c++)
                {
                    if (columns[c] < 0)
                        s.Set(keys[PinIndex(chip, -columns[c])], v[c] == "1");
                }
                // a row is Logisim's settled state; the stepper moves a stage clocked by another
                // stored bit (each stage of a ripple counter) one step later, so it steps with the
                // same inputs once per stored bit
                for (int k = 0; k <= chip.Behaviour!.Stored.Count; k++)
                    s.Step();
                for (int c = 0; c < columns.Count; c++)
                {
                    if (columns[c] < 0)
                        continue;
                    string key = keys[PinIndex(chip, columns[c])];
                    BehaviourOutput? o = OutputOf(chip, key);
                    if (o == null)
                        continue;
                    string level = s.Output(key);
                    if (level == "X")
                        continue;
                    string want = level == "Z" ? "U"
                        : o.Type.StartsWith("open-collector", StringComparison.Ordinal) ? (level == "H" ? "U" : "0")
                        : o.Type == "open-emitter" ? (level == "H" ? "1" : "U")
                        : level == "H" ? "1" : "0";
                    Assert.That(v[c], Is.EqualTo(want), name + " pin " + columns[c] + " (" + key + ") in row " + rows + ": " + lines[li] + "\ncolumns (a minus sign marks an input's copy): " + string.Join(" ", columns) + "\nrows before it:\n" + string.Join("\n", lines, Math.Max(0, li - 8), Math.Min(8, li)));
                    compared++;
                }
                rows++;
            }
            TestContext.Out.WriteLine(name + ": " + rows + " rows, " + compared + " outputs compared");
            Assert.That(compared, Is.GreaterThan(0), name + ": nothing compared in\n" + output);
        }

        // true when every formula reads only pins that are Logisim inputs (input, clock, enable)
        private static bool Readable(ChipInfo chip, out List<int> inputs)
        {
            inputs = new List<int>();
            List<string> keys = ChipTruthTables.PinKeys(chip);
            List<string> names = chip.Behaviour!.Names(keys);
            Dictionary<string, FormulaNode> internals = ChipTruthTables.Internals(chip.Behaviour, names);
            List<string> read = new();
            for (int i = 0; i < chip.Behaviour.Outputs.Count; i++)
            {
                BehaviourOutput o = chip.Behaviour.Outputs[i];
                ChipFormula.TryParse(o.Formula, names, out ChipFormula? f, out _);
                ChipTruthTables.Leaves(f!.Expression, internals, read, 0);
                for (int k = 0; o.OutputEnable != null && k < o.OutputEnable.Pins.Count; k++)
                {
                    if (!read.Contains(o.OutputEnable.Pins[k].Pin))
                        read.Add(o.OutputEnable.Pins[k].Pin);
                }
                if (o.OutputEnable != null && o.OutputEnable.When.Length > 0)
                    return false;
            }
            for (int i = 0; i < chip.Pins.Count; i++)
            {
                string role = chip.Pins[i].Role;
                if (role == "input" || role == "clock" || role == "enable")
                    inputs.Add(i);
                else if (read.Contains(chip.Pins[i].Key))
                    return false;
            }
            return true;
        }

        private static void CheckTable(ChipInfo chip, string name, string output)
        {
            string[] lines = output.Replace("\r", "", StringComparison.Ordinal).Split('\n');
            // the header: Logisim writes each pin label "NAME (N)" as NAME_N_hash (checked with 3.8.0)
            int header = -1;
            for (int i = 0; i < lines.Length && header < 0; i++)
            {
                if (lines[i].Contains('_', StringComparison.Ordinal))
                    header = i;
            }
            Assert.That(header, Is.GreaterThanOrEqualTo(0), name + ": no header in\n" + output);
            List<int> columns = new();
            string[] words = lines[header].Split(' ', StringSplitOptions.RemoveEmptyEntries);
            for (int i = 0; i < words.Length; i++)
            {
                string[] parts = words[i].Split('_');
                columns.Add(int.Parse(parts[parts.Length - 2], NumberStyles.Integer, CultureInfo.InvariantCulture));
            }
            List<string> keys = ChipTruthTables.PinKeys(chip);
            List<string> names = chip.Behaviour!.Names(keys);
            Dictionary<string, FormulaNode> internals = ChipTruthTables.Internals(chip.Behaviour, names);
            int rows = 0;
            for (int li = header + 1; li < lines.Length; li++)
            {
                string[] v = lines[li].Split(' ', StringSplitOptions.RemoveEmptyEntries);
                if (v.Length != columns.Count)
                    continue;
                Dictionary<string, bool> levels = new(StringComparer.Ordinal);
                for (int c = 0; c < columns.Count; c++)
                {
                    int pin = PinIndex(chip, columns[c]);
                    string role = chip.Pins[pin].Role;
                    if (role == "input" || role == "clock" || role == "enable")
                        levels[keys[pin]] = v[c] == "1";
                }
                for (int c = 0; c < columns.Count; c++)
                {
                    int pin = PinIndex(chip, columns[c]);
                    BehaviourOutput? o = OutputOf(chip, keys[pin]);
                    if (o == null)
                        continue;
                    ChipFormula.TryParse(o.Formula, names, out ChipFormula? f, out _);
                    bool val = Eval(f!.Expression, levels, internals);
                    bool on = true;
                    for (int k = 0; o.OutputEnable != null && k < o.OutputEnable.Pins.Count; k++)
                        on &= levels[o.OutputEnable.Pins[k].Pin] == (o.OutputEnable.Pins[k].Active == "high");
                    string want;
                    if (!on)
                        want = o.OutputEnable!.Disabled == "0" ? "0" : o.OutputEnable.Disabled == "1" ? "1" : "U";
                    else if (o.Type.StartsWith("open-collector", StringComparison.Ordinal))
                        want = val ? "U" : "0";
                    else if (o.Type == "open-emitter")
                        want = val ? "1" : "U";
                    else
                        want = val ? "1" : "0";
                    Assert.That(v[c], Is.EqualTo(want), name + " pin " + columns[c] + " (" + keys[pin] + ") in row: " + lines[li] + "\nheader: " + lines[header]);
                }
                rows++;
            }
            Assert.That(rows, Is.GreaterThan(0), name + ": no rows in\n" + output);
        }

        private static bool Eval(FormulaNode n, Dictionary<string, bool> levels, Dictionary<string, FormulaNode> internals)
        {
            switch (n.Kind)
            {
                case FormulaKind.Pin:
                    return internals.TryGetValue(n.Pin, out FormulaNode? step) ? Eval(step, levels, internals) : levels[n.Pin];
                case FormulaKind.Constant:
                    return n.Value;
                case FormulaKind.Not:
                    return !Eval(n.Children[0], levels, internals);
                case FormulaKind.And:
                    {
                        bool a = true;
                        for (int i = 0; i < n.Children.Count; i++)
                            a &= Eval(n.Children[i], levels, internals);
                        return a;
                    }
                case FormulaKind.Or:
                    {
                        bool a = false;
                        for (int i = 0; i < n.Children.Count; i++)
                            a |= Eval(n.Children[i], levels, internals);
                        return a;
                    }
                default:
                    {
                        bool a = false;
                        for (int i = 0; i < n.Children.Count; i++)
                            a ^= Eval(n.Children[i], levels, internals);
                        return a;
                    }
            }
        }

        private static BehaviourOutput? OutputOf(ChipInfo chip, string key)
        {
            for (int i = 0; i < chip.Behaviour!.Outputs.Count; i++)
            {
                if (chip.Behaviour.Outputs[i].Pin == key)
                    return chip.Behaviour.Outputs[i];
            }
            return null;
        }

        private static int PinIndex(ChipInfo chip, int number)
        {
            for (int i = 0; i < chip.Pins.Count; i++)
            {
                if (chip.Pins[i].Number == number)
                    return i;
            }
            throw new InvalidOperationException("No pin " + number);
        }

        private static (int Code, string Output) Logisim(string dir, params string[] args)
        {
            ProcessStartInfo psi = new("java")
            {
                RedirectStandardOutput = true,
                RedirectStandardError = true,
                UseShellExecute = false,
                CreateNoWindow = true,
                WorkingDirectory = dir,
            };
            psi.ArgumentList.Add("-jar");
            psi.ArgumentList.Add(LogisimJar);
            for (int i = 0; i < args.Length; i++)
                psi.ArgumentList.Add(args[i]);
            Process p;
            try
            {
                p = Process.Start(psi)!;
            }
            catch (System.ComponentModel.Win32Exception)
            {
                Assert.Ignore("Java is not on the PATH, so Logisim cannot run.");
                throw;
            }
            using (p)
            {
                System.Threading.Tasks.Task<string> err = p.StandardError.ReadToEndAsync();
                string output = p.StandardOutput.ReadToEnd();
                p.WaitForExit();
                return (p.ExitCode, output + err.Result);
            }
        }
    }
}
