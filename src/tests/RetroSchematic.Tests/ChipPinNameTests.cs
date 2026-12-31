//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// Inverted pin names (FORMAT.md, Pins): a pin the datasheet draws with a bar is stored as its
    /// base name plus <c>"inverted": true</c>, and formulas write it as <c>/NAME</c>. These tests
    /// check that no chip file has a raw ' in a pin name, and that every formula still gives the
    /// same truth table as before the names were changed (the record in
    /// <c>Data/pin-rename-truth.json</c> was made once from the old files, with each old name X'
    /// read as the new key /X). The one-off test that wrote the record, and that old-name mapping,
    /// were taken out on 2026-11-28 because the old files no longer exist; both are in git history.
    /// </summary>
    [TestFixture]
    public class ChipPinNameTests
    {
        private static readonly string Chips = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog", "chips");

        [TestCaseSource(typeof(ChipBehaviourTests), nameof(ChipBehaviourTests.ChipIds))]
        public void NoPinName_HasARawPrime(string id)
        {
            using JsonDocument doc = JsonDocument.Parse(File.ReadAllText(Path.Combine(Chips, id + ".json")));
            JsonElement ps = doc.RootElement.GetProperty("pins");
            for (int i = 0; i < ps.GetArrayLength(); i++)
            {
                string name = ps[i].GetProperty("name").GetString()!;
                Assert.That(name, Does.Not.Contain("'"), id + " pin " + ps[i].GetProperty("pin").GetInt32());
                Assert.That(name, Does.Not.StartWith("/"), id + ": the / belongs to formulas, the name is stored without it");
            }
        }

        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1050-sync-modem-buffer.rsc");

        /// <summary>
        /// The one-shot 17D (74221) on 2A50: pin 4 is 1Q with a bar, pin 13 plain 1Q. The chip box,
        /// the Details pin table and the signal pin list all write pin 4 in the chosen style.
        /// </summary>
        [TestCase(Render.SignalNameStyle.Slash, "/1Q", "", "/1Q")]
        [TestCase(Render.SignalNameStyle.Tilde, "~1Q", "", "~1Q")]
        [TestCase(Render.SignalNameStyle.Subscript, "1Q", "0", "1Q_0")]
        public void InvertedPin_IsShown_InTheNameStyle(Render.SignalNameStyle style, string boxText, string boxSub, string line)
        {
            Netlist n = NetlistReader.ReadFile(Sheet2A50);
            ChipCatalog cat = new(ChipCatalog.Find(Sheet2A50)!);
            Render.SchematicDrawing d = Render.SheetLayout.Build(n, Render.SymbolStyle.NorskData, new Render.LayoutOptions { Catalog = cat, NameStyle = style });
            Render.DrawItem? box4 = null, box13 = null;
            for (int i = 0; i < d.Items.Count; i++)
            {
                if (d.Items[i].Role == Render.DrawRole.PinName && d.Items[i].Owner == "pin:17D.4")
                    box4 = d.Items[i];
                if (d.Items[i].Role == Render.DrawRole.PinName && d.Items[i].Owner == "pin:17D.13")
                    box13 = d.Items[i];
            }
            Assert.That(box4, Is.Not.Null);
            Assert.That(box4!.Text, Is.EqualTo(boxText));
            Assert.That(box4.Subscript, Is.EqualTo(boxSub));
            Assert.That(box13!.Text + box13.Subscript, Is.EqualTo("1Q"), "a plain pin is plain in every style");

            Render.SheetEditor e = new(n, cat);
            Render.PartInfo p = Render.PartInfo.Of(e, "17D", style)!;
            string? row4 = null;
            for (int i = 0; i < p.Pins.Count; i++)
            {
                if (p.Pins[i].Number == 4)
                    row4 = p.Pins[i].Name;
            }
            Assert.That(row4, Is.EqualTo(line));

            Net? rr = e.NetOf("17D.13");
            Assert.That(rr, Is.Not.Null);
            Render.SignalInfo s = Render.SignalInfo.Of(e, rr!, style);
            bool found = false;
            for (int i = 0; i < s.Pins.Count; i++)
                found |= s.Pins[i].At == "17D.13" && s.Pins[i].PinName == "1Q";
            Assert.That(found, Is.True, "the signal's pin list names 17D.13 as 1Q");
        }

        /// <summary>
        /// A bar over only the end of a name (74165 SHIFT/LOAD: low loads, high shifts, TI 1976
        /// TTL Data Book page 7-212; TMS4030 R/W: low writes, TI sheet page 42) marks that end in
        /// the chosen style, and the name in formulas stays the plain name.
        /// </summary>
        [TestCase("74165", 1, Render.SignalNameStyle.Slash, "SHIFT//LOAD")]
        [TestCase("74165", 1, Render.SignalNameStyle.Tilde, "SHIFT/~LOAD")]
        [TestCase("74165", 1, Render.SignalNameStyle.Subscript, "SHIFT/LOAD_0")]
        [TestCase("TMS4030", 12, Render.SignalNameStyle.Slash, "R//W")]
        [TestCase("TMS4030", 12, Render.SignalNameStyle.Tilde, "R/~W")]
        public void HalfBarredPin_MarksOnlyTheBarredEnd(string id, int number, Render.SignalNameStyle style, string line)
        {
            ChipInfo chip = ChipCatalog.Parse(File.ReadAllText(Path.Combine(Chips, id + ".json")))!;
            ChipPin? pin = null;
            for (int i = 0; i < chip.Pins.Count; i++)
            {
                if (chip.Pins[i].Number == number)
                    pin = chip.Pins[i];
            }
            Assert.That(pin, Is.Not.Null);
            Assert.That(Render.SignalNames.PinLine(pin!, style), Is.EqualTo(line));
            Assert.That(pin!.Key, Is.EqualTo(pin.Name), "formulas keep the plain name");
        }

        /// <summary>
        /// Every <c>barOver</c> in the catalogue is a real end of its pin's name, shorter than
        /// the name, on a pin without <c>inverted</c> (a whole bar and a part bar cannot both be).
        /// </summary>
        [Test]
        public void EveryBarOver_IsTheEndOfItsPinName()
        {
            string[] files = Directory.GetFiles(Chips, "*.json");
            int seen = 0;
            for (int f = 0; f < files.Length; f++)
            {
                using JsonDocument doc = JsonDocument.Parse(File.ReadAllText(files[f]));
                if (!doc.RootElement.TryGetProperty("pins", out JsonElement ps))
                    continue;
                for (int i = 0; i < ps.GetArrayLength(); i++)
                {
                    if (!ps[i].TryGetProperty("barOver", out JsonElement bo))
                        continue;
                    seen++;
                    string where = Path.GetFileName(files[f]) + " pin " + ps[i].GetProperty("pin").GetInt32();
                    string name = ps[i].GetProperty("name").GetString()!;
                    string bar = bo.GetString() ?? "";
                    Assert.That(bar.Length > 0 && bar.Length < name.Length && name.EndsWith(bar, StringComparison.Ordinal), Is.True, where + ": barOver is the end of the name");
                    Assert.That(ps[i].TryGetProperty("inverted", out _), Is.False, where + ": not both inverted and barOver");
                }
            }
            // 2026-12-09: 74LS165 added, the same SHIFT/LOAD pin of the same TI data sheet page as the 74165
            // 2026-12-09: 74F245 added, its T/R pin has the bar over R (Fairchild FAST 1985 page 4-158)
            // 2026-12-09: AM7990 added, pin 18 ALE/AS with the bar over AS (AMD Am7990 data sheet page 1-4)
            // 2026-12-31: 74F169 added, pin 1 U/D with the bar over D (Fairchild FAST 1985 page 4-88)
            // 2026-12-31: 25LS2569 added, pin 1 U/D with the bar over D (AMD 1985 data book, the Am25LS2568/2569 sheet)
            Assert.That(seen, Is.EqualTo(7), "74165 and 74LS165 SHIFT/LOAD, TMS4030 R/W, 74F245 T/R, AM7990 ALE/AS, 74F169 and 25LS2569 U/D");
        }

        /// <summary>
        /// Every pin marked <c>active: low</c> carries the datasheet's bar (<c>inverted</c> or <c>barOver</c>),
        /// except the pins whose datasheet draws neither a bar nor a bubble.
        /// </summary>
        /// <remarks>
        /// The exceptions were each checked on the datasheet picture (BUGS.md B22): the 7496 CLEAR, the DISABLE
        /// pins of the 8831, 8833 and 8835, and the TMS6010 ROD and SFD. A new active-low pin with no bar fails
        /// here until its datasheet is looked at.
        /// </remarks>
        [Test]
        public void EveryActiveLowPin_HasItsBar()
        {
            string[] exceptions =
            {
                "7496|CLEAR", "8831|B_DIS1", "8831|B_DIS2", "8831|A_DIS1", "8831|A_DIS2",
                "8833|RECEIVER_DISABLE", "8833|DRIVER_DISABLE", "8835|RECEIVER_DISABLE", "8835|DRIVER_DISABLE",
                "TMS6010|ROD", "TMS6010|SFD",
                // 2026-12-26: the TMS6011 file is written from the same sheet the TMS6010 pins were
                // checked on (TI 1975 Semiconductor Memory Data Book, printed pages 152-157)
                "TMS6011|ROD", "TMS6011|SFD",
                // 2026-12-26: the 7447 pinout (TI TTL Data Book 1976, page 7-22, top view) was
                // looked at: LT and RBI are named with no bar and drawn with a circle at the pin
                "7447|LT", "7447|RBI",
            };
            string[] files = Directory.GetFiles(Chips, "*.json");
            Array.Sort(files, StringComparer.Ordinal);
            List<string> wrong = new();
            int excused = 0;
            for (int f = 0; f < files.Length; f++)
            {
                using JsonDocument doc = JsonDocument.Parse(File.ReadAllText(files[f]));
                if (!doc.RootElement.TryGetProperty("pins", out JsonElement ps))
                    continue;
                string id = Path.GetFileNameWithoutExtension(files[f]);
                for (int i = 0; i < ps.GetArrayLength(); i++)
                {
                    JsonElement p = ps[i];
                    if (!p.TryGetProperty("active", out JsonElement a) || a.GetString() != "low")
                        continue;
                    if (p.TryGetProperty("inverted", out JsonElement inv) && inv.ValueKind == JsonValueKind.True)
                        continue;
                    if (p.TryGetProperty("barOver", out _))
                        continue;
                    string key = id + "|" + p.GetProperty("name").GetString();
                    if (Array.IndexOf(exceptions, key) >= 0)
                        excused++;
                    else
                        wrong.Add(key + " (pin " + p.GetProperty("pin").GetInt32() + ")");
                }
            }
            Assert.That(wrong, Is.Empty, "active-low pins with no bar; check the datasheet picture");
            // every exception is still in the catalogue as it was checked: one that got a bar or left goes from the list
            Assert.That(excused, Is.EqualTo(exceptions.Length), "every named exception still found");
        }

        /// <summary>
        /// The <c>output</c> of every entry in a chip file's <c>functions</c> is pin numbers (one, a list, or a range
        /// such as 11-13) of pins whose role is output or analog, or the word none.
        /// </summary>
        /// <remarks>
        /// A pin rename once turned the pin numbers 6 and 7 of the 74148 into "/6" and "/7", because that chip has
        /// pins NAMED 0 to 7 (found 2026-12-07); nothing else checked this field.
        /// </remarks>
        [Test]
        public void EveryFunctionOutput_IsPinNumbersOfOutputPins()
        {
            string[] files = Directory.GetFiles(Chips, "*.json");
            Array.Sort(files, StringComparer.Ordinal);
            List<string> wrong = new();
            for (int f = 0; f < files.Length; f++)
            {
                using JsonDocument doc = JsonDocument.Parse(File.ReadAllText(files[f]));
                JsonElement root = doc.RootElement;
                Dictionary<int, string> roles = new();
                JsonElement ps = root.GetProperty("pins");
                for (int i = 0; i < ps.GetArrayLength(); i++)
                    roles[ps[i].GetProperty("pin").GetInt32()] = ps[i].GetProperty("role").GetString()!;
                if (!root.TryGetProperty("functions", out JsonElement fs))
                    continue;
                for (int i = 0; i < fs.GetArrayLength(); i++)
                {
                    if (!fs[i].TryGetProperty("output", out JsonElement o) || o.GetString() == "none")
                        continue;
                    string text = o.GetString()!;
                    string[] parts = text.Split(',');
                    for (int k = 0; k < parts.Length; k++)
                    {
                        string[] ends = parts[k].Trim().Split('-');
                        if (!int.TryParse(ends[0], out int from) || !int.TryParse(ends[ends.Length - 1], out int to))
                        {
                            wrong.Add(Path.GetFileName(files[f]) + ": output '" + text + "' is not pin numbers");
                            continue;
                        }
                        for (int p = from; p <= to; p++)
                        {
                            if (!roles.TryGetValue(p, out string? role) || (role != "output" && role != "analog"))
                                wrong.Add(Path.GetFileName(files[f]) + ": output '" + text + "' names pin " + p + ", which is " + (role ?? "not a pin"));
                        }
                    }
                }
            }
            Assert.That(wrong, Is.Empty, string.Join("\n", wrong));
        }

        /// <summary>
        /// Every formula of every chip file gives the truth table recorded before the rename.
        /// </summary>
        [Test]
        public void EveryFormula_KeepsItsTruthTable()
        {
            string recordPath = Path.Combine(TestContext.CurrentContext.TestDirectory, "Data", "pin-rename-truth.json");
            using JsonDocument rec = JsonDocument.Parse(File.ReadAllText(recordPath));
            Dictionary<string, string> now = Compute(Chips);
            List<string> wrong = new();
            int count = 0;
            // a JSON object has no index, so foreach walks it
            foreach (JsonProperty p in rec.RootElement.EnumerateObject())
            {
                count++;
                if (!now.TryGetValue(p.Name, out string? hash))
                    wrong.Add(p.Name + ": the formula is gone");
                else if (hash != p.Value.GetString())
                    wrong.Add(p.Name + ": truth table changed (now " + hash + ")");
            }
            Assert.That(count, Is.EqualTo(1247), "the record holds every formula");
            // a formula that is lost is reported by the loop above; a new chip file adds formulas the
            // record (made before the pin rename) never had, and that is not a fault, so the number
            // of formulas now is not checked against the record
            Assert.That(wrong, Is.Empty, string.Join("\n", wrong));
        }

        /// <summary>
        /// The truth-table hash of every behaviour formula of every chip file, keyed
        /// "chip|place|target", with the names taken as the files write them.
        /// </summary>
        internal static Dictionary<string, string> Compute(string folder)
        {
            Dictionary<string, string> result = new();
            string[] files = Directory.GetFiles(folder, "*.json");
            Array.Sort(files, StringComparer.Ordinal);
            for (int f = 0; f < files.Length; f++)
            {
                string id = Path.GetFileNameWithoutExtension(files[f]);
                using JsonDocument doc = JsonDocument.Parse(File.ReadAllText(files[f]));
                JsonElement root = doc.RootElement;
                List<string> pins = new();
                JsonElement ps = root.GetProperty("pins");
                for (int i = 0; i < ps.GetArrayLength(); i++)
                {
                    string name = ps[i].GetProperty("name").GetString()!;
                    bool inv = ps[i].TryGetProperty("inverted", out JsonElement iv) && iv.ValueKind == JsonValueKind.True;
                    pins.Add(inv ? "/" + name : name);
                }
                if (!root.TryGetProperty("behaviour", out JsonElement b) || b.ValueKind != JsonValueKind.Object)
                    continue;
                ChipBehaviour cb = ChipBehaviour.Parse(b);
                List<string> names = cb.Names(pins);
                List<(string Place, string Text, bool Expression)> all = new();
                for (int i = 0; i < cb.Outputs.Count; i++)
                {
                    all.Add(("out" + i, cb.Outputs[i].Formula, false));
                    if (cb.Outputs[i].OutputEnable != null && cb.Outputs[i].OutputEnable!.When.Length > 0)
                        all.Add(("oe" + i, cb.Outputs[i].OutputEnable!.When, true));
                }
                for (int i = 0; i < cb.Internal.Count; i++)
                    all.Add(("int" + i, cb.Internal[i].Formula, false));
                for (int i = 0; i < cb.Stored.Count; i++)
                {
                    StoredBit s = cb.Stored[i];
                    if (s.Next.Length > 0)
                        all.Add(("next" + i, s.Next, false));
                    if (s.Clock != null && s.Clock.When.Length > 0)
                        all.Add(("clock" + i, s.Clock.When, true));
                    for (int k = 0; k < s.Async.Count; k++)
                    {
                        all.Add(("async" + i + "." + k + "w", s.Async[k].When, true));
                        all.Add(("async" + i + "." + k + "v", s.Async[k].Value, true));
                    }
                }
                if (cb.Memory?.Write != null && cb.Memory.Write.When.Length > 0)
                    all.Add(("write", cb.Memory.Write.When, true));
                for (int i = 0; i < all.Count; i++)
                {
                    (string place, string text, bool expression) = all[i];
                    List<string> withTarget = new(names) { "EXPRESSION-TARGET" };
                    string formula = expression ? "EXPRESSION-TARGET = " + text : text;
                    Assert.That(ChipFormula.TryParse(formula, withTarget, out ChipFormula? cf, out string? error), Is.True, id + " " + formula + ": " + error);
                    result[id + "|" + place + "|" + cf!.Target] = Hash(cf.Expression);
                }
            }
            return result;
        }

        /// <summary>
        /// Evaluates the expression for every value of its names (sorted by their new key), or for
        /// 4096 fixed pseudo-random values when it has more than 12, and hashes the results.
        /// </summary>
        private static string Hash(FormulaNode e)
        {
            List<string> used = new();
            e.CollectPins(used);
            List<(string Key, string Name)> vars = new();
            for (int i = 0; i < used.Count; i++)
            {
                bool seen = false;
                for (int k = 0; k < vars.Count; k++)
                    seen |= vars[k].Name == used[i];
                if (!seen)
                    vars.Add((used[i], used[i]));
            }
            vars.Sort((a, b) => string.CompareOrdinal(a.Key, b.Key));
            StringBuilder bits = new();
            for (int k = 0; k < vars.Count; k++)
                bits.Append(vars[k].Key).Append(',');
            bits.Append('|');
            bool all = vars.Count <= 12;
            int rows = all ? 1 << vars.Count : 4096;
            ulong seed = 0x9E3779B97F4A7C15UL;
            Dictionary<string, bool> v = new();
            for (int r = 0; r < rows; r++)
            {
                ulong pattern;
                if (all)
                {
                    pattern = (ulong)r;
                }
                else
                {
                    seed = seed * 6364136223846793005UL + 1442695040888963407UL;
                    pattern = seed;
                }
                for (int k = 0; k < vars.Count; k++)
                    v[vars[k].Name] = ((pattern >> (k % 64)) & 1) != 0;
                bits.Append(e.Evaluate(v) ? '1' : '0');
            }
            byte[] h = SHA256.HashData(Encoding.ASCII.GetBytes(bits.ToString()));
            return Convert.ToHexString(h, 0, 12);
        }
    }
}
