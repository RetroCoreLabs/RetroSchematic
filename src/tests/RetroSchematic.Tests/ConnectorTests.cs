//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The card's connectors: pin references with and without the connector letter, and the
    /// connector boxes on the drawing.
    /// </summary>
    [TestFixture]
    public class ConnectorTests
    {
        private static readonly string Catalog = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1050-sync-modem-buffer.rsc");

        [TestCase("P", true)]
        [TestCase("F", true)]
        [TestCase("P.A", true)]
        [TestCase("F.B", true)]
        [TestCase("13C", false)]
        [TestCase("PA", false)]
        [TestCase("P.A.B", false)]
        // J.x: a socket on the board, named by its board position; a bare J says nothing
        [TestCase("J.18A", true)]
        [TestCase("J", false)]
        [TestCase("18A", false)]
        public void WhatIsAConnector(string reference, bool connector)
        {
            Assert.That(ConnectorPins.IsConnector(reference), Is.EqualTo(connector));
        }

        [Test]
        public void ABoardSocket_IsCalledABoardConnector_AndListedAfterThePlugs()
        {
            Assert.That(ConnectorPins.Name("J.18A"), Is.EqualTo("Board connector 18A"));
            Assert.That(ConnectorPins.KindWord("J.18A"), Is.EqualTo("board"));
            Assert.That(ConnectorPins.Compare("P.C", "J.18A"), Is.LessThan(0));
            Assert.That(ConnectorPins.Compare("F", "J.18A"), Is.LessThan(0));
        }

        [Test]
        public void ThePinText_SaysTheLetter_OrThatItIsNotKnown()
        {
            Assert.That(ConnectorPins.Show("P.A", 32), Is.EqualTo("A.32"));
            Assert.That(ConnectorPins.Show("P", 32), Is.EqualTo("?.32"));
            Assert.That(ConnectorPins.Name("P"), Is.EqualTo("Backplane (connector not known)"));
            Assert.That(ConnectorPins.Name("P.A"), Is.EqualTo("Backplane A"));
        }

        [Test]
        public void OnAnNd100Sheet_APinWithNoLetter_IsStillNotKnown()
        {
            Assert.That(ConnectorPins.Show("P", 32, MachineBus.Nd100), Is.EqualTo("?.32"));
            Assert.That(ConnectorPins.Show("P.A", 32, MachineBus.Nd100), Is.EqualTo("A.32"));
            Assert.That(ConnectorPins.Name("P", MachineBus.Nd100), Is.EqualTo("Backplane (connector not known)"));
            Assert.That(ConnectorPins.Name("F", MachineBus.Nd100), Is.EqualTo("Front connector (connector not known)"));
            Assert.That(ConnectorPins.Name("P.C", MachineBus.Nd100), Is.EqualTo("Backplane C"));
        }

        [Test]
        public void OnANord10Sheet_TheOneBackplaneConnector_IsKnown()
        {
            // a NORD-10 card has ONE backplane connector, pins 0-99: P.n is fully known
            Assert.That(ConnectorPins.Name("P", MachineBus.Nord10), Is.EqualTo("Backplane (pins 0-99)"));
            Assert.That(ConnectorPins.Show("P", 32, MachineBus.Nord10), Is.EqualTo("32"));
            Assert.That(ConnectorPins.Name("F", MachineBus.Nord10), Is.EqualTo("Front connector"));
            Assert.That(ConnectorPins.Show("F", 7, MachineBus.Nord10), Is.EqualTo("7"));
        }

        [TestCase("32", 32)]
        [TestCase("0", 0)]
        [TestCase("a17", 1017)]
        [TestCase("c3", 3003)]
        [TestCase("b32", 2032)]
        public void APinWithOrWithoutARow_HasOneKey(string text, int key)
        {
            Assert.That(ConnectorPins.TryParsePin(text, out int k), Is.True);
            Assert.That(k, Is.EqualTo(key));
            Assert.That(ConnectorPins.PinText(k), Is.EqualTo(text));
        }

        [TestCase("")]
        [TestCase("a")]
        [TestCase("a0")]
        [TestCase("A17")]
        [TestCase("ab3")]
        [TestCase("17a")]
        // a plain number of 1000 or more would share its key with a row pin (1017 is a17)
        [TestCase("1017")]
        [TestCase("1000")]
        [TestCase("a1000")]
        public void ABadPin_IsRefused(string text)
        {
            Assert.That(ConnectorPins.TryParsePin(text, out _), Is.False);
        }

        [Test]
        public void ARowPin_ShowsItsRow()
        {
            Assert.That(ConnectorPins.Show("P.C", 3003, MachineBus.Nd100), Is.EqualTo("C.c3"));
            Assert.That(ConnectorPins.Show("P", 1017, MachineBus.Nd100), Is.EqualTo("?.a17"));
        }

        /// <summary>
        /// Card 3207 sheet 2 prints these plug C pins (C C3 BD~00, C A3 BD~01, C B21 BERROR~,
        /// C C15 BINT11~, C A23 INGRANT~). The bus catalogue comes from ND-06.016.01 appendix F-2,
        /// a separate source, so the two must agree.
        /// </summary>
        [TestCase("P.C.c3", "BD0")]
        [TestCase("P.C.a3", "BD1")]
        [TestCase("P.C.b21", "BERROR")]
        [TestCase("P.C.c15", "BINT11")]
        [TestCase("P.C.a23", "INGRANT")]
        public void ARowPinOfPlugC_FindsItsNd100BusSignal(string at, string signal)
        {
            PinReference p = new() { At = at };
            BusCatalog bus = BusCatalog.Load(Catalog, MachineBus.Nd100);
            Assert.That(bus.ByPin(ConnectorPins.Letter(p.PartRef), p.Pin)?.Name, Is.EqualTo(signal));
        }

        [Test]
        public void TheSameNumberInTwoRows_IsTwoPins_AndBothAreDrawn()
        {
            Netlist n = SheetEditor.NewSheet("X", "x", MachineBus.Nd100);
            n.Nets.Add(new Net { Name = "BD00", Active = ActiveLevel.Low, Printed = "BD~00", Pins = { new PinReference { At = "P.C.c3" } } });
            n.Nets.Add(new Net { Name = "BD01", Active = ActiveLevel.Low, Printed = "BD~01", Pins = { new PinReference { At = "P.C.a3" } } });
            n = NetlistReader.Parse(NetlistReader.Write(n));
            Assert.That(n.Nets[0].Printed, Is.EqualTo("BD~00"));
            Assert.That(n.Nets[0].Pins[0].PartRef, Is.EqualTo("P.C"));
            Assert.That(n.Nets[0].Pins[0].Pin, Is.Not.EqualTo(n.Nets[1].Pins[0].Pin));
            SchematicDrawing d = SheetLayout.Build(n, SymbolStyle.NorskData, new LayoutOptions { Catalog = new ChipCatalog(Catalog) });
            Assert.That(d.Pins.ContainsKey("P.C.c3") && d.Pins.ContainsKey("P.C.a3"), Is.True);
            List<string> texts = Texts(d);
            Assert.That(texts, Does.Contain("C.c3"));
            Assert.That(texts, Does.Contain("C.a3"));
        }

        /// <summary>
        /// Card 3207's own plugs, read from sheets 1 and 3 of ND-350007-A1: the same pin number in
        /// rows a and b must stay two catalogue pins.
        /// </summary>
        [TestCase("nd100-3207-a-plug", "a12", "F5INDEX~")]
        [TestCase("nd100-3207-a-plug", "b12", "F5INDEX~")]
        [TestCase("nd100-3207-a-plug", "a1", "CURRSW~")]
        [TestCase("nd100-3207-a-plug", "c1", "GND")]
        [TestCase("nd100-3207-b-plug", "c2", "ODB0")]
        [TestCase("nd100-3207-b-plug", "a2", "ODB~0")]
        [TestCase("nd100-3207-b-plug", "c14", "GND")]
        [TestCase("nd100-3207-b-plug", "a25", "OGROUND50")]
        public void Card3207_PlugPins_AreReadByRow(string id, string pin, string signal)
        {
            ConnectorInfo? c = ConnectorCatalog.Load(Catalog, MachineBus.Nd100).Get(id);
            Assert.That(c, Is.Not.Null);
            Assert.That(ConnectorPins.TryParsePin(pin, out int key), Is.True);
            Assert.That(c!.PinNames[key], Is.EqualTo(signal));
        }

        [TestCase("nd100-3207-a-plug", 66)]
        [TestCase("nd100-3207-b-plug", 75)]
        public void Card3207_PlugFiles_HaveEveryDrawnPinOnce(string id, int count)
        {
            Assert.That(ConnectorCatalog.Load(Catalog, MachineBus.Nd100).Get(id)!.PinNames.Count, Is.EqualTo(count));
        }

        [Test]
        public void Nd110AndNd120Files_CountAsNd100()
        {
            // one family on the ND-100 bus (owner, 2026-11-29)
            Assert.That(BusCatalog.IsFor("ND-120 CPU", MachineBus.Nd100), Is.True);
            Assert.That(BusCatalog.IsFor("ND-110", MachineBus.Nd100), Is.True);
            Assert.That(BusCatalog.IsFor("ND-120 CPU", MachineBus.Nord10), Is.False);
            Assert.That(BusCatalog.IsFor("NORD-10", MachineBus.Nd100), Is.False);
            Assert.That(ConnectorCatalog.Load(Catalog, MachineBus.Nd100).Get("nd120-cpu-a-plug"), Is.Not.Null, "an ND-100 sheet sees the ND-120 CPU plug");
        }

        [Test]
        public void ARowLetter_OnAChipPin_IsRefused()
        {
            Netlist n = SheetEditor.NewSheet("X", "x", MachineBus.Nd100);
            n.Parts.Add(new Part { Ref = "1A", Type = "7400" });
            n.Nets.Add(new Net { Name = "X", Active = ActiveLevel.High, Pins = { new PinReference { At = "1A.a1" }, new PinReference { At = "P.C.a1" } } });
            Assert.That(() => NetlistReader.Parse(NetlistReader.Write(n)), Throws.TypeOf<NetlistException>().With.Message.Contains("row letter"));
        }

        [Test]
        public void ALetteredPin_AndPinZero_Load_AndAreDrawnInTheirOwnBox()
        {
            Netlist n = SheetEditor.NewSheet("X", "x", MachineBus.Nd100);
            n.Nets.Add(new Net { Name = "A", Active = ActiveLevel.Low, Pins = { new PinReference { At = "P.A.32" }, new PinReference { At = "P.0" } } });
            n = NetlistReader.Parse(NetlistReader.Write(n));
            Assert.That(n.Nets[0].Pins[0].PartRef, Is.EqualTo("P.A"));
            Assert.That(n.Nets[0].Pins[0].Pin, Is.EqualTo(32));
            SchematicDrawing d = SheetLayout.Build(n, SymbolStyle.NorskData, new LayoutOptions { Catalog = new ChipCatalog(Catalog) });
            Assert.That(d.Pins.ContainsKey("P.A.32") && d.Pins.ContainsKey("P.0"), Is.True);
            List<string> texts = Texts(d);
            Assert.That(texts, Does.Contain("Backplane A"));
            Assert.That(texts, Does.Contain("Backplane (connector not known)"));
            Assert.That(texts, Does.Contain("A.32"));
            Assert.That(texts, Does.Contain("0"));
        }

        [Test]
        public void On2A50_EveryBackplanePin_IsDrawn_WithTheCardName_AndTheBackplaneName()
        {
            SheetSession s = new(Sheet2A50, SymbolStyle.NorskData, Catalog);
            SchematicDrawing d = s.Drawing;
            int backplane = 0;
            for (int i = 0; i < s.Netlist.Nets.Count; i++)
            {
                for (int j = 0; j < s.Netlist.Nets[i].Pins.Count; j++)
                {
                    PinReference p = s.Netlist.Nets[i].Pins[j];
                    if (ConnectorPins.IsConnector(p.PartRef))
                    {
                        Assert.That(d.Pins.ContainsKey(p.At), Is.True, p.At + " is drawn");
                        backplane++;
                    }
                }
            }
            Assert.That(backplane, Is.EqualTo(57));
            List<string> texts = Texts(d);
            // pin 11: the card says IOXE, the backplane BIOXE - both are shown
            Assert.That(texts, Does.Contain("/IOXE"));
            // a bus line carries its level (BIOXE is active low; the default style writes /)
            Assert.That(texts, Does.Contain("= /BIOXE"));
            Assert.That(texts, Does.Contain("= /BINT12"));
            // BA3 is the same on both: no second name
            Assert.That(texts, Does.Not.Contain("= /BA3"));
            // the front connector's catalogue adds the modem plug pin
            Assert.That(texts, Does.Contain("(V.24 17)"));
            Assert.That(texts, Does.Contain("NORD-10 I/O device card: connector to the backplane"));
            // the connector box title: one connector on a NORD-10 card, so it is known
            Assert.That(texts, Does.Contain("Backplane (pins 0-99)"));
            Assert.That(texts, Does.Not.Contain("Backplane (connector not known)"));
        }

        [Test]
        public void TracingABackplaneSignal_IncludesItsConnectorPin_AndThePanelSaysWhatTheBusSays()
        {
            SheetSession s = new(Sheet2A50, SymbolStyle.NorskData, Catalog);
            s.TraceOwner("pin:P.11");
            Assert.That(s.TracedName, Is.EqualTo("/IOXE"));
            Assert.That(s.TracedPins(), Does.Contain("P.11"));
            s.Select("pin:P.11");
            string text = s.Describe();
            Assert.That(text, Does.Contain("Backplane (pins 0-99), pin 11\n"));
            Assert.That(text, Does.Contain("Backplane name: /BIOXE"));
            Assert.That(text, Does.Contain("IOX enable"));
            s.Select("conn:P");
            Assert.That(s.Describe(), Does.StartWith("Backplane (pins 0-99)\nCatalogue: nord10-io-card-backplane"));
        }

        [Test]
        public void AnNd100Sheet_NeverTakesNord10Names_ForItsBackplanePins()
        {
            Netlist n = NetlistReader.ReadFile(Sheet2A50);
            n.Sheet.Bus = MachineBus.Nd100;
            SchematicDrawing d = SheetLayout.Build(n, SymbolStyle.NorskData, new LayoutOptions { Catalog = new ChipCatalog(Catalog) });
            List<string> texts = Texts(d);
            Assert.That(texts, Does.Not.Contain("= /BIOXE"));
            Assert.That(texts, Does.Not.Contain("NORD-10 I/O device card: connector to the backplane"));
        }

        /// <summary>
        /// Every connector pin whose signal goes to another pin is joined to it on the drawing:
        /// by a wire or a bus entry that starts at the pin, or, where no wire could be routed, by
        /// a tag (diamond) beside it. Never neither, and never both a wire and a tag.
        /// </summary>
        // 2A50 ND symbols with buses: 44 since 2026-11-29 (was 43): with the 75150 drivers turned round
        // to face the box, READY FOR SENDING (P.89) gets a wire instead of a tag
        // 2A50, all three cases, changed 2026-11-29 (44, 47, 45 before): the modem pins 81-95 moved
        // into a box of their own on the right edge (connectors[].boxes, as on ND's drawing). With
        // that box taken out of the sheet the old 44, 47 and 45 come back (measured).
        [TestCase("nord-10/1050-sync-modem-buffer.rsc", SymbolStyle.NorskData, true, 41)]
        // re-measured 2026-12-07: the 74S157 pin 15 is now /STROBE (bar from TI 7-181), one character longer, so its box is wider and the router lays the page out differently; with a 6-character name the old number comes back (was 48)
        [TestCase("nord-10/1050-sync-modem-buffer.rsc", SymbolStyle.Modern, true, 36)]
        [TestCase("nord-10/1050-sync-modem-buffer.rsc", SymbolStyle.NorskData, false, 50)]
        [TestCase(TestCards.Blocks2A50Case, SymbolStyle.NorskData, true, 20)]
        [TestCase("demo/demo-gates.rsc", SymbolStyle.NorskData, true, 5)]
        public void EveryConnectorPin_HasAWire_OrATag_NeverNeitherNorBoth(string sheet, SymbolStyle style, bool buses, int wired)
        {
            string file = TestCards.Sheet(sheet);
            Netlist n = NetlistReader.ReadFile(file);
            SchematicDrawing d = SheetLayout.Build(n, style, new LayoutOptions { Catalog = new ChipCatalog(Catalog), ShowBuses = buses });
            int wiredPins = 0;
            for (int i = 0; i < n.Nets.Count; i++)
            {
                Net net = n.Nets[i];
                if (net.Pins.Count < 2)
                    continue;
                for (int j = 0; j < net.Pins.Count; j++)
                {
                    PinReference p = net.Pins[j];
                    if (!ConnectorPins.IsConnector(p.PartRef) || !d.Pins.TryGetValue(p.At, out DrawPoint at))
                        continue;
                    bool wire = false, tag = false;
                    for (int k = 0; k < d.Items.Count; k++)
                    {
                        DrawItem it = d.Items[k];
                        if (it.Kind == DrawKind.Line && it.Role == DrawRole.Wire
                            && (Near(it.X1, it.Y1, at) || Near(it.X2, it.Y2, at)))
                            wire = true;
                        // a tag's diamond starts a few units out from the pin end, on its row
                        if (it.Role == DrawRole.NetLabel && it.Path != null && it.Path.Length > 0
                            && System.Math.Abs(it.Path[0].Y - at.Y) < 0.5 && System.Math.Abs(it.Path[0].X - at.X) < 12)
                            tag = true;
                    }
                    if (!wire && !tag)
                        Assert.Fail(p.At + " (" + net.Name + ") has neither a wire nor a tag;" + Dump(d, at));
                    Assert.That(wire && tag, Is.False, p.At + " (" + net.Name + ") has both a wire and a tag");
                    if (wire)
                        wiredPins++;
                }
            }
            // the rest are joined by a tag; the count is pinned per case, measured 2026-11-28
            Assert.That(wiredPins, Is.EqualTo(wired), "connector pins joined by a real wire");
        }

        [Test]
        public void On2A50_Lev12AtP35_IsWiredTo5A8()
        {
            Netlist n = NetlistReader.ReadFile(Sheet2A50);
            SchematicDrawing d = SheetLayout.Build(n, SymbolStyle.NorskData, new LayoutOptions { Catalog = new ChipCatalog(Catalog) });
            Net? lev = null;
            for (int i = 0; i < n.Nets.Count; i++)
            {
                for (int j = 0; j < n.Nets[i].Pins.Count; j++)
                {
                    if (n.Nets[i].Pins[j].At == "P.35")
                        lev = n.Nets[i];
                }
            }
            Assert.That(lev, Is.Not.Null);
            Assert.That(lev!.Name, Is.EqualTo("LEV12"));
            bool found = false;
            // a dictionary has no index, so foreach walks it
            foreach (KeyValuePair<string, List<List<DrawPoint>>> kv in d.WireBranches)
            {
                if (kv.Key.StartsWith("LEV12", System.StringComparison.Ordinal))
                    found = true;
            }
            Assert.That(found, Is.True, "LEV12 is drawn as a wire");
        }

        private static string Dump(SchematicDrawing d, DrawPoint at)
        {
            System.Text.StringBuilder sb = new();
            sb.Append(" pin at ").Append(at.X).Append(',').Append(at.Y);
            for (int k = 0; k < d.Items.Count; k++)
            {
                DrawItem it = d.Items[k];
                if (System.Math.Abs(it.Y1 - at.Y) < 20 && System.Math.Abs(it.X1 - at.X) < 40)
                    sb.Append("\n ").Append(it.Kind).Append(' ').Append(it.Role).Append(' ').Append(it.Owner).Append(' ').Append(it.X1).Append(',').Append(it.Y1).Append(' ').Append(it.X2).Append(',').Append(it.Y2);
            }
            return sb.ToString();
        }

        // P.81 .. P.95: the pins of 2A50's modem box (connectors[].boxes)
        private static bool InModemBox(string pin)
            => int.TryParse(pin.Substring(2), System.Globalization.NumberStyles.None, System.Globalization.CultureInfo.InvariantCulture, out int n) && n >= 81 && n <= 95;

        private static bool Near(double x, double y, DrawPoint p) => System.Math.Abs(x - p.X) < 6 && System.Math.Abs(y - p.Y) < 0.5;

        [Test]
        public void On2A50_TheBackplaneBox_IsLeftOfTheChips_WithItsPinsFacingThem()
        {
            SheetSession s = new(Sheet2A50, SymbolStyle.NorskData, Catalog);
            SchematicDrawing d = s.Drawing;
            PartFrame p = d.ConnectorFrames["P"];
            double chipsLeft = double.MaxValue, chipsRight = 0;
            // a dictionary has no index, so foreach walks it
            foreach (KeyValuePair<string, PartFrame> kv in d.Frames)
            {
                chipsLeft = System.Math.Min(chipsLeft, kv.Value.X);
                chipsRight = System.Math.Max(chipsRight, kv.Value.X + kv.Value.Width);
            }
            // the bus receivers and drivers that the backplane signals go to sit in the left half
            Assert.That(p.X + p.Width, Is.LessThan(chipsLeft), "backplane box left of every chip");
            Assert.That(d.ShiftX, Is.GreaterThan(0), "room was made on the left");
            Assert.That(d.Pins["P.11"].X, Is.GreaterThan(p.X + p.Width), "its pins are on the side facing the chips");
            // every circled pin is on the one 0-99 connector (owner's decision 2026-11-23); the
            // modem pins 81-95 are drawn in a box of their own on the right edge, as on ND's
            // drawing (owner, 2026-11-29: connectors[].boxes)
            Assert.That(d.ConnectorFrames.ContainsKey("F"), Is.False, "no front connector box");
            Assert.That(d.ConnectorFrames.ContainsKey("P#modem"), Is.True, "the modem box");
            PartFrame m = d.ConnectorFrames["P#modem"];
            Assert.That(m.X, Is.GreaterThan(chipsRight), "the modem box stands right of every chip");
            Assert.That(d.Pins["P.81"].X, Is.LessThan(m.X), "its pins face the chips, on its left side");
            Assert.That(d.Pins["P.95"].X, Is.EqualTo(d.Pins["P.81"].X));
            Assert.That(d.Pins["P.80"].X, Is.EqualTo(d.Pins["P.11"].X), "pin 80 is outside 81-95 and stays in the bus box");
        }

        [Test]
        public void TheModemBox_MovedByHand_KeepsItsPlace_PerNamedLayout()
        {
            SheetEditor e = new(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(Catalog)) { ReadOnly = false };
            e.MoveConnector("P#modem", 600, 30, "left");
            ConnectorBox box = e.FindConnectorBox("P", "modem")!;
            Assert.That(box.Position!.X, Is.EqualTo(600));
            Assert.That(box.PinSide, Is.EqualTo("left"));
            SchematicDrawing d = SheetLayout.Build(e.Netlist, SymbolStyle.NorskData, new LayoutOptions { Catalog = e.Catalog });
            Assert.That(SheetLayout.XToMm(d, d.ConnectorFrames["P#modem"].X), Is.EqualTo(600));
            Assert.Throws<SheetEditException>(() => e.MoveConnector("P#nobox", 10, 10));
            e.AddLayout("plain");
            Assert.That(box.Position, Is.Null, "a new layout places the box automatically");
            e.ChooseLayout("main");
            Assert.That(box.Position!.X, Is.EqualTo(600));
            Netlist back = NetlistReader.Parse(NetlistReader.Write(e.Root));
            Assert.That(SheetLayouts.Stale(back), Is.Empty);
            SheetLayouts.Choose(back, "plain");
            SheetLayouts.Choose(back, "main");
            Assert.That(SheetLayouts.FindBox(back, "P#modem")!.Position!.X, Is.EqualTo(600), "the place survives writing and switching");
        }

        [Test]
        public void ABadConnectorBox_IsRefused_WithAReason()
        {
            string text = File.ReadAllText(Sheet2A50);
            string bad = text.Replace("\"pins\": \"81-95\"", "\"pins\": \"95-81\"", System.StringComparison.Ordinal);
            Assert.That(bad, Is.Not.EqualTo(text));
            NetlistException ex = Assert.Throws<NetlistException>(() => NetlistReader.Parse(bad))!;
            Assert.That(ex.Message, Does.Contain("box \"modem\"").And.Contain("ends before it starts"));
            string twice = text.Replace("\"pins\": \"81-95\"", "\"pins\": \"50-60\"", System.StringComparison.Ordinal);
            Assert.That(NetlistReader.Parse(twice).Connectors![0].Boxes![0].Pins, Is.EqualTo("50-60"));
            string side = text.Replace("\"side\": \"right\"", "\"side\": \"up\"", System.StringComparison.Ordinal);
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(side));
        }

        [Test]
        public void On2A50_TheModemDriversAndReceivers_FaceTheModemBoxOnTheRight()
        {
            SheetSession s = new(Sheet2A50, SymbolStyle.NorskData, Catalog);
            SchematicDrawing d = s.Drawing;
            PartFrame m = d.ConnectorFrames["P#modem"];
            int checkedPins = 0;
            for (int pin = 81; pin <= 95; pin++)
            {
                Net? net = null;
                for (int i = 0; i < s.Netlist.Nets.Count && net == null; i++)
                {
                    for (int k = 0; k < s.Netlist.Nets[i].Pins.Count; k++)
                    {
                        if (s.Netlist.Nets[i].Pins[k].At == "P." + pin.ToString(System.Globalization.CultureInfo.InvariantCulture))
                            net = s.Netlist.Nets[i];
                    }
                }
                if (net == null || SupplyNets.IsSupply(net.Name))
                    continue;
                for (int k = 0; k < net.Pins.Count; k++)
                {
                    string at = net.Pins[k].At;
                    int dot = at.LastIndexOf('.');
                    string part = at.Substring(0, dot);
                    if (ConnectorPins.IsConnector(part) || !d.Frames.TryGetValue(part, out PartFrame f))
                        continue;
                    // only the chips: a resistor or capacitor on a modem line is not turned
                    Part? chip = s.Editor.FindPart(part);
                    if (chip == null || PassiveParts.IsPassive(chip.Type))
                        continue;
                    // a line pin of a 75150 driver or a 75154 receiver is on its right edge
                    Assert.That(d.Pins[at].X, Is.GreaterThan(f.X + f.Width), at + " faces the modem box");
                    Assert.That(d.Pins[at].X, Is.LessThan(m.X));
                    checkedPins++;
                }
            }
            Assert.That(checkedPins, Is.GreaterThan(8), "the modem lines reach the drivers and receivers");
        }

        [Test]
        public void On2A50_TheBackplaneBdPins_JoinAPieceOfTheBus_BesideTheBox()
        {
            SheetSession s = new(Sheet2A50, SymbolStyle.NorskData, Catalog);
            SchematicDrawing d = s.Drawing;
            PartFrame p = d.ConnectorFrames["P"];
            int near = 0;
            for (int i = 0; i < d.Items.Count; i++)
            {
                DrawItem it = d.Items[i];
                if (it.Kind == DrawKind.Line && it.Role == DrawRole.Bus && it.Owner == "bus:BD_0" && it.X1 == it.X2
                    && it.X1 > p.X + p.Width && it.X1 < p.X + p.Width + 120)
                    near++;
            }
            Assert.That(near, Is.EqualTo(1), "one upright piece of BD_0 just right of the backplane pins");
        }

        [Test]
        public void MovingAConnectorBox_KeepsItsPlace_InTheSheet_AndCanBeUndone()
        {
            SheetSession s = new(Sheet2A50, SymbolStyle.NorskData, Catalog);
            s.Editor.ReadOnly = false;
            EditTool tool = new(s);
            PartFrame before = s.Drawing.ConnectorFrames["P"];
            // press inside the box body (not on a pin), drag 20 grid steps down
            double x = before.X + 4, y = before.Y + 4;
            tool.PointerDown(x, y);
            Assert.That(tool.Gesture, Is.EqualTo(EditGesture.MoveConnector));
            tool.PointerUp(x, y + 120);
            ConnectorUse? use = s.Editor.Root.Connectors!.Find(c => c.Ref == "P");
            Assert.That(use?.Position, Is.Not.Null, tool.Message);
            PartFrame after = s.Drawing.ConnectorFrames["P"];
            Assert.That(after.X, Is.EqualTo(before.X));
            Assert.That(after.Y, Is.EqualTo(before.Y + 120));
            Assert.That(s.Drawing.ShiftX, Is.GreaterThan(0), "moving a box does not change the room on the left");
            s.Editor.Undo();
            Assert.That(s.Editor.Root.Connectors!.Find(c => c.Ref == "P")?.Position, Is.Null);
        }

        [Test]
        public void AStoredPinSide_PutsThePinsOnThatSide()
        {
            SheetEditor e = new(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(Catalog)) { ReadOnly = false };
            e.MoveConnector("P", 0, 200, "left");
            SchematicDrawing d = SheetLayout.Build(e.Netlist, SymbolStyle.NorskData, new LayoutOptions { Catalog = e.Catalog });
            PartFrame p = d.ConnectorFrames["P"];
            Assert.That(d.Pins["P.11"].X, Is.LessThan(p.X));
            Assert.That(p.Y, Is.EqualTo(SheetLayout.FromMm(200)));
            Assert.Throws<SheetEditException>(() => e.MoveConnector("13C", 0, 0));
            Assert.Throws<SheetEditException>(() => e.MoveConnector("P", 0, 0, "middle"));
        }

        /// <summary>
        /// A connector box placed by hand can have its pins on its top or bottom edge (PLAN
        /// section 8): the pins stand in a row outside that edge, and a wire to one leaves it up
        /// or down. Before, only left and right were taken.
        /// </summary>
        [TestCase("top")]
        [TestCase("bottom")]
        public void APinSideOnTheTopOrBottom_PutsThePinsInARowThere(string side)
        {
            SheetEditor e = new(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(Catalog)) { ReadOnly = false };
            SchematicDrawing first = SheetLayout.Build(e.Netlist, SymbolStyle.NorskData, new LayoutOptions { Catalog = e.Catalog });
            // below everything drawn, so a wire has room to leave either way
            double below = SheetLayout.ToMm(first.Height) + 40;
            e.MoveConnector("P", 20, below, side);
            SchematicDrawing d = SheetLayout.Build(e.Netlist, SymbolStyle.NorskData, new LayoutOptions { Catalog = e.Catalog });
            PartFrame p = d.ConnectorFrames["P"];
            int pins = 0, wired = 0;
            double lastX = double.MinValue;
            // a dictionary has no index, so foreach walks it
            foreach (KeyValuePair<string, DrawPoint> kv in d.Pins)
            {
                // the modem pins 81-95 are in the box of their own (P#modem), which stays put
                if (!kv.Key.StartsWith("P.", System.StringComparison.Ordinal) || InModemBox(kv.Key))
                    continue;
                pins++;
                DrawPoint at = kv.Value;
                Assert.That(at.X, Is.GreaterThan(p.X).And.LessThan(p.X + p.Width), kv.Key + " stands over the box");
                if (side == "top")
                    Assert.That(at.Y, Is.LessThan(p.Y), kv.Key + " is above the box");
                else
                    Assert.That(at.Y, Is.GreaterThan(p.Y + p.Height), kv.Key + " is below the box");
                Assert.That(at.X, Is.Not.EqualTo(lastX), "one column per pin");
                lastX = at.X;
            }
            Assert.That(pins, Is.GreaterThan(10));
            // a wire to a connector pin leaves it upright
            // a dictionary has no index, so foreach walks it
            foreach (KeyValuePair<string, List<List<DrawPoint>>> kv in d.WireBranches)
            {
                for (int b = 0; b < kv.Value.Count; b++)
                {
                    List<DrawPoint> br = kv.Value[b];
                    for (int end = 0; end < 2; end++)
                    {
                        DrawPoint q = end == 0 ? br[0] : br[^1], next = end == 0 ? br[1] : br[^2];
                        if (!OnConnectorPin(d, q))
                            continue;
                        wired++;
                        Assert.That(next.X, Is.EqualTo(q.X), kv.Key + " leaves its connector pin upright");
                        Assert.That(side == "top" ? next.Y < q.Y : next.Y > q.Y, Is.True, kv.Key + " leaves " + (side == "top" ? "up" : "down"));
                    }
                }
            }
            Assert.That(wired, Is.GreaterThan(0), "some connector pin is wired");
        }

        /// <summary>
        /// The board edge view knows only the one-row NORD-10 card edge; the ND-100 plug row pins
        /// of a sheet (P.C.a17) are counted so the view can say they are not shown.
        /// </summary>
        [Test]
        public void RowPinsOfAnNd100Plug_AreCounted_ForTheEdgeView()
        {
            Netlist nd100 = NetlistReader.ReadFile(Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3207-scsi-floppy.rsc"));
            Assert.That(ConnectorPins.CountRowPins(nd100), Is.GreaterThan(100), "3207 uses rows a, b and c of plugs A, B and C");
            Assert.That(ConnectorPins.CountRowPins(NetlistReader.ReadFile(Sheet2A50)), Is.EqualTo(0), "a NORD-10 card has one row");
        }

        // true when a point is a pin end of the bus box P (not of the modem box P#modem)
        private static bool OnConnectorPin(SchematicDrawing d, DrawPoint q)
        {
            // a dictionary has no index, so foreach walks it
            foreach (KeyValuePair<string, DrawPoint> kv in d.Pins)
            {
                if (kv.Key.StartsWith("P.", System.StringComparison.Ordinal) && !InModemBox(kv.Key) && System.Math.Abs(kv.Value.X - q.X) < 1 && System.Math.Abs(kv.Value.Y - q.Y) < 1)
                    return true;
            }
            return false;
        }

        private static List<string> Texts(SchematicDrawing d)
        {
            List<string> list = new();
            for (int i = 0; i < d.Items.Count; i++)
            {
                if (d.Items[i].Kind == DrawKind.Text)
                    list.Add(d.Items[i].Text);
            }
            return list;
        }
    }
}
