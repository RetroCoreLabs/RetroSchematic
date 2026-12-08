//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The chip catalogue as data, steps 4 to 6: the pin text (what a pin does, from the chip
    /// file's datasheet) on hover and in the pin table; the generated "How it works" card; and
    /// the generated truth tables checked against the datasheets' own function tables, with a
    /// 7474 run through clock, preset and clear.
    /// </summary>
    /// <remarks>
    /// The function tables below are copied from TI, The TTL Data Book for Design Engineers,
    /// 2nd edition 1976 (bitsavers components/ti/_dataBooks/1976_TI_The_TTL_Data_Book_2ed),
    /// read from the page images on 2026-11-29:
    ///  - 7486: section 7 (07.pdf), book page 7-65 (PDF page 64), function table;
    ///  - 74153: 07.pdf, book page 7-165 (PDF page 164), function table;
    ///  - 74157 and 74S157: 07.pdf, book page 7-181 (PDF page 180), function table, the
    ///    '157 / 'S157 output column;
    ///  - 7474: section 5 (05.pdf), book page 5-22 (PDF page 22), function table.
    /// </remarks>
    [TestFixture]
    public class ChipHowItWorksTests
    {
        private static readonly string CatalogFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1050-sync-modem-buffer.rsc");

        private static ChipInfo Chip(string id) => new ChipCatalog(CatalogFolder).Get(id) ?? throw new InvalidOperationException("no chip " + id);

        [Test]
        public void APinText_IsRead_AndAPinWithNoTextIsEmpty()
        {
            ChipInfo c = Chip("74153");
            ChipPin g = Pin(c, 1);
            Assert.That(g.Text, Does.StartWith("strobe of section 1, active low"));
            Assert.That(Pin(c, 16).Text, Is.Empty, "VCC has no text in the file");
        }

        [Test]
        public void HoverOnAChipPin_AddsWhatThePinDoes_AndAPinWithNoTextAddsNothing()
        {
            SheetSession s = new(Sheet2A50, SymbolStyle.NorskData, CatalogFolder);
            string? tip = s.TooltipAt("pin:13C.1");
            Assert.That(tip, Does.Contain("13C.1 /1G: strobe of section 1, active low"));
            // the supply pin has no text: the hover has no pin line for it
            Assert.That(s.PinTextAt("pin:13C.16"), Is.Empty);
            string? vcc = s.TooltipAt("pin:13C.16");
            Assert.That(vcc == null || !vcc.Contains("13C.16", StringComparison.Ordinal), Is.True);
            // a signal's own pins keep their old hover text first
            Assert.That(s.TooltipAt("pin:P.11"), Does.StartWith("/IOXE\nIOX enable"));
        }

        [Test]
        public void ThePartPinTable_CarriesThePinText()
        {
            SheetSession s = new(Sheet2A50, SymbolStyle.NorskData, CatalogFolder);
            PartInfo p = s.PartInfoOf("3C")!;
            PartPinRow clr = p.Pins[0];
            Assert.That(clr.Number, Is.EqualTo(1));
            Assert.That(clr.Text, Does.StartWith("clear of flip-flop 1, active low"));
            Assert.That(p.Pins[6].Text, Is.Empty, "pin 7 is GND, no text");
        }

        // ---- step 6: generated tables equal the datasheets' function tables ----

        [Test]
        public void The7486Table_IsTheDatasheetsFunctionTable()
        {
            // 7-65 (PDF page 64): A B -> Y
            Same("7486", "1Y", new[] { "1A", "1B" }, new[] { "L L : L", "L H : H", "H L : H", "H H : L" });
        }

        [TestCase("74153")]
        [TestCase("74LS153")]
        public void The74153Table_IsTheDatasheetsFunctionTable(string id)
        {
            // 7-165 (PDF page 164): B A C0 C1 C2 C3 G -> Y ('153, 'L153, 'LS153, 'S153 share the page)
            Same(id, "1Y", new[] { "B", "A", "1C0", "1C1", "1C2", "1C3", "/1G" }, new[]
            {
                "X X X X X X H : L",
                "L L L X X X L : L",
                "L L H X X X L : H",
                "L H X L X X L : L",
                "L H X H X X L : H",
                "H L X X L X L : L",
                "H L X X H X L : H",
                "H H X X X L L : L",
                "H H X X X H L : H",
            });
        }

        [TestCase("/0")]
        [TestCase("/1")]
        [TestCase("/2")]
        [TestCase("/3")]
        [TestCase("/4")]
        [TestCase("/5")]
        [TestCase("/6")]
        [TestCase("/7")]
        [TestCase("/8")]
        [TestCase("/9")]
        public void The7442Table_IsTheDatasheetsFunctionTable(string output)
        {
            // 7-15 (PDF page 14), TI 1976: '42A BCD input D C B A, rows 0-9 and six invalid rows; output n is L only
            // on row n, every output H on the invalid rows
            // the outputs are barred (datasheet bubbles), so the names are /0 ... /9
            int n = int.Parse(output.TrimStart('/'), System.Globalization.CultureInfo.InvariantCulture);
            string[] rows = new string[16];
            for (int r = 0; r < 16; r++)
            {
                string d = (r & 8) != 0 ? "H" : "L", c = (r & 4) != 0 ? "H" : "L", b = (r & 2) != 0 ? "H" : "L", a = (r & 1) != 0 ? "H" : "L";
                rows[r] = d + " " + c + " " + b + " " + a + " : " + (r == n ? "L" : "H");
            }
            Covers("7442", output, new[] { "D", "C", "B", "A" }, rows);
        }

        [TestCase("74157")]
        [TestCase("74S157")]
        [TestCase("74LS157")]
        public void The157Table_IsTheDatasheetsFunctionTable(string id)
        {
            // 7-181 (PDF page 180): STROBE SELECT A B -> Y ('157, 'L157, 'LS157, 'S157)
            Same(id, "1Y", new[] { "/STROBE", "SELECT", "1A", "1B" }, new[]
            {
                "H X X X : L",
                "L L L X : L",
                "L L H X : H",
                "L H X L : L",
                "L H X H : H",
            });
        }

        [TestCase("7474")]
        [TestCase("74S74")]
        [TestCase("74F74")]
        public void The7474_GivesTheDatasheetsFunctionTable(string id)
        {
            // 5-22 (PDF page 22): PRESET CLEAR CLOCK D -> Q Q-bar; the '74 and 'S74 share the table. The 74F74's own
            // function table (TI SDFS046A) has the same six rows
            ChipInfo c = Chip(id);
            for (int d = 0; d < 2; d++)
            {
                // L H X X -> H L ; H L X X -> L H ; L L X X -> H* H*
                ChipStepper s = new(c);
                Apply(s, pr: false, clr: true, ck: false, d: d == 1);
                Assert.That(Q(s), Is.EqualTo("H L"));
                Apply(s, pr: true, clr: false, ck: true, d: d == 1);
                Assert.That(Q(s), Is.EqualTo("L H"));
                Apply(s, pr: false, clr: false, ck: false, d: d == 1);
                Assert.That(Q(s), Is.EqualTo("H H"));
            }
            for (int q0 = 0; q0 < 2; q0++)
            {
                for (int d = 0; d < 2; d++)
                {
                    // H H up D -> D, not D
                    ChipStepper s = Start(c, q0 == 1);
                    Apply(s, true, true, false, d == 1);
                    Apply(s, true, true, true, d == 1);
                    Assert.That(Q(s), Is.EqualTo(d == 1 ? "H L" : "L H"));

                    // H H L X -> Q0, Q0-bar
                    s = Start(c, q0 == 1);
                    Apply(s, true, true, false, d == 1);
                    Assert.That(Q(s), Is.EqualTo(q0 == 1 ? "H L" : "L H"));
                }
            }
        }

        [Test]
        public void The74174_GivesTheDatasheetsFunctionTable()
        {
            // 7-253 (PDF page 252), TI 1976: CLEAR CLOCK D -> Q; L X X -> L, H up H -> H, H up L -> L, H L X -> Q0
            ChipInfo c = Chip("74174");
            for (int d = 0; d < 2; d++)
            {
                ChipStepper s = new(c);
                Step174(s, clear: false, ck: false, d: d == 1);
                Assert.That(s.Output("1Q"), Is.EqualTo("L"), "CLEAR low");
                Step174(s, clear: false, ck: true, d: d == 1);
                Assert.That(s.Output("1Q"), Is.EqualTo("L"), "CLEAR low, the clock does not matter");
            }
            for (int q0 = 0; q0 < 2; q0++)
            {
                for (int d = 0; d < 2; d++)
                {
                    // start from Q0: clear, or clock a 1 in
                    ChipStepper s = new(c);
                    Step174(s, false, false, false);
                    if (q0 == 1)
                    {
                        Step174(s, true, false, true);
                        Step174(s, true, true, true);
                    }
                    Step174(s, true, false, d == 1);
                    Assert.That(s.Output("1Q"), Is.EqualTo(q0 == 1 ? "H" : "L"), "H L X keeps Q0");
                    Step174(s, true, true, d == 1);
                    Assert.That(s.Output("1Q"), Is.EqualTo(d == 1 ? "H" : "L"), "a rising clock takes D");
                }
            }
        }

        [Test]
        public void The74LS373And374_GiveTheDatasheetsFunctionTables()
        {
            // TI SDLS165B page 3: 'LS373 OC C D -> Q: L H H -> H, L H L -> L, L L X -> Q0, H X X -> Z;
            // 'LS374 the same with a rising CLK (page 1: "on the positive transition of the clock")
            ChipStepper s = new(Chip("74LS373"));
            Latch(s, "C", oc: false, en: true, d: true);
            Assert.That(s.Output("1Q"), Is.EqualTo("H"), "373 L H H");
            Latch(s, "C", false, true, false);
            Assert.That(s.Output("1Q"), Is.EqualTo("L"), "373 L H L: transparent");
            Latch(s, "C", false, false, true);
            Assert.That(s.Output("1Q"), Is.EqualTo("L"), "373 L L X keeps Q0");
            Latch(s, "C", true, false, true);
            Assert.That(s.Output("1Q"), Is.EqualTo("Z"), "373 H X X");

            // the 'S374 shares the 'LS374 table on the same datasheet
            string[] ids = { "74LS374", "74S374" };
            for (int k = 0; k < ids.Length; k++)
            {
                s = new(Chip(ids[k]));
                Latch(s, "CLK", false, false, true);
                Latch(s, "CLK", false, true, true);
                Assert.That(s.Output("1Q"), Is.EqualTo("H"), ids[k] + " rising CLK, D H");
                Latch(s, "CLK", false, true, false);
                Assert.That(s.Output("1Q"), Is.EqualTo("H"), ids[k] + " CLK held high: D does not pass");
                Latch(s, "CLK", false, false, false);
                Assert.That(s.Output("1Q"), Is.EqualTo("H"), ids[k] + " L L X keeps Q0");
                Latch(s, "CLK", false, true, false);
                Assert.That(s.Output("1Q"), Is.EqualTo("L"), ids[k] + " rising CLK, D L");
                Latch(s, "CLK", true, true, false);
                Assert.That(s.Output("1Q"), Is.EqualTo("Z"), ids[k] + " H X X");
            }
        }

        [TestCase("74LS393")]
        [TestCase("74393")]
        public void The74LS393_CountsAsTheDatasheetsSequence(string id)
        {
            // 7-490 (PDF page 489), TI 1976: '393 count sequence QD QC QB QA from 0 (LLLL) to 15 (HHHH), counting on
            // the falling edge of input A (bubble on T in the block diagram); CLEAR high resets all four outputs low.
            // The SN74393 and SN74LS393 share the page, so both catalogue files get the same check
            ChipStepper s = new(Chip(id));
            s.Set("1A", true);
            s.Set("1CLEAR", true);
            Settle(s);
            Assert.That(Count393(s), Is.EqualTo("L L L L"), "after clear");
            s.Set("1CLEAR", false);
            for (int count = 1; count <= 17; count++)
            {
                s.Set("1A", false);
                Settle(s);
                int n = count % 16;
                string want = ((n & 8) != 0 ? "H" : "L") + " " + ((n & 4) != 0 ? "H" : "L") + " " + ((n & 2) != 0 ? "H" : "L") + " " + ((n & 1) != 0 ? "H" : "L");
                Assert.That(Count393(s), Is.EqualTo(want), "count " + n);
                s.Set("1A", true);
                Settle(s);
                Assert.That(Count393(s), Is.EqualTo(want), "a rising A does not count");
            }
        }

        [TestCase("74150", 16, "E", "D C B A")]
        [TestCase("74151", 8, "D", "C B A")]
        public void TheDataSelector_GivesTheDatasheetsFunctionTable(string id, int inputs, string data, string selects)
        {
            // 7-158 (PDF page 157), TI 1976. '150: STROBE H -> W H; STROBE L with select n -> W = NOT En.
            // '151: STROBE H -> Y L, W H; STROBE L with select n -> Y = Dn, W = NOT Dn
            string[] sel = selects.Split(' ');
            bool hasY = id == "74151";
            for (int n = 0; n < inputs; n++)
            {
                for (int level = 0; level < 2; level++)
                {
                    ChipStepper s = new(Chip(id));
                    for (int k = 0; k < sel.Length; k++)
                        s.Set(sel[k], ((n >> (sel.Length - 1 - k)) & 1) != 0);
                    // every other data input the opposite way, so a wrong pick shows
                    for (int i = 0; i < inputs; i++)
                        s.Set(data + i, i == n ? level == 1 : level == 0);
                    s.Set("/STROBE", false);
                    Settle(s);
                    string what = id + " select " + n + ", " + data + n + " " + (level == 1 ? "H" : "L");
                    Assert.That(s.Output("/W"), Is.EqualTo(level == 1 ? "L" : "H"), what);
                    if (hasY)
                        Assert.That(s.Output("Y"), Is.EqualTo(level == 1 ? "H" : "L"), what);
                    s.Set("/STROBE", true);
                    Settle(s);
                    Assert.That(s.Output("/W"), Is.EqualTo("H"), what + ", STROBE H");
                    if (hasY)
                        Assert.That(s.Output("Y"), Is.EqualTo("L"), what + ", STROBE H");
                }
            }
        }

        [TestCase("74161")]
        [TestCase("74F161")]
        public void The74161_LoadsCountsAndClearsAsTheDatasheetSays(string id)
        {
            // the SN74F161A (TI SDFS056B, page 1) says the same in the same words.
            // 7-190 (PDF page 189), TI 1976: the clear is asynchronous ("a low level at the clear input sets all
            // four of the flip-flop outputs low regardless of the levels of clock, load, or enable inputs"); a low
            // load sets up the data at the next rising clock "regardless of the levels of the enable inputs"; both
            // P and T must be high to count; the ripple carry output is high at the top count with T high
            ChipStepper s = new(Chip(id));
            Step161(s, clear: true, load: false, p: false, t: false, data: 13, ck: false);
            Step161(s, true, false, false, false, 13, true);
            Assert.That(Count161(s), Is.EqualTo(13), "load with both enables low");
            for (int want = 14; want <= 17; want++)
            {
                Step161(s, true, true, true, true, 0, false);
                Assert.That(s.Output("RIPPLE CARRY OUTPUT"), Is.EqualTo((want - 1) % 16 == 15 ? "H" : "L"), "carry at count " + ((want - 1) % 16));
                Step161(s, true, true, true, true, 0, true);
                Assert.That(Count161(s), Is.EqualTo(want % 16), "count");
            }
            Step161(s, true, true, false, true, 0, false);
            Step161(s, true, true, false, true, 0, true);
            Assert.That(Count161(s), Is.EqualTo(1), "P low holds");
            Step161(s, true, true, true, false, 0, false);
            Step161(s, true, true, true, false, 0, true);
            Assert.That(Count161(s), Is.EqualTo(1), "T low holds");
            Step161(s, false, true, true, true, 0, false);
            Assert.That(Count161(s), Is.EqualTo(0), "clear low, no clock edge");
        }

        [Test]
        public void The7485_GivesTheDatasheetsFunctionTable()
        {
            // 7-57 (PDF page 56), TI 1976, the '85 table: A greater -> H L L, A less -> L H L whatever the cascade
            // inputs; A equal: cascade H L L -> H L L, L H L -> L H L, X X H -> L L H, H H L -> L L L, L L L -> H H L
            ChipStepper s = new(Chip("7485"));
            for (int a = 0; a < 16; a++)
            {
                for (int b = 0; b < 16; b++)
                {
                    for (int cas = 0; cas < 8; cas++)
                    {
                        bool gt = (cas & 4) != 0, lt = (cas & 2) != 0, eq = (cas & 1) != 0;
                        for (int i = 0; i < 4; i++)
                        {
                            s.Set("A" + i, ((a >> i) & 1) != 0);
                            s.Set("B" + i, ((b >> i) & 1) != 0);
                        }
                        s.Set("A>Bin", gt);
                        s.Set("A<Bin", lt);
                        s.Set("A=Bin", eq);
                        string want;
                        if (a > b)
                            want = "H L L";
                        else if (a < b)
                            want = "L H L";
                        else if (eq)
                            want = "L L H";
                        else if (gt && lt)
                            want = "L L L";
                        else if (!gt && !lt)
                            want = "H H L";
                        else
                            want = gt ? "H L L" : "L H L";
                        string got = s.Output("A>Bout") + " " + s.Output("A<Bout") + " " + s.Output("A=Bout");
                        Assert.That(got, Is.EqualTo(want), "A " + a + " B " + b + " cascade " + (gt ? "H" : "L") + (lt ? "H" : "L") + (eq ? "H" : "L"));
                    }
                }
            }
        }

        [Test]
        public void The7493_CountsAndResetsAsTheDatasheetsTables()
        {
            // 7-73 (PDF page 72), TI 1976: '93A count sequence 0-15 with QA connected to input B (note C), counting
            // on the falling edge of input A (bubble on CK); reset/count table: R0(1) R0(2) H H -> L L L L, an L on
            // either -> count
            ChipStepper s = new(Chip("7493"));
            Step93(s, a: true, r1: true, r2: true);
            Assert.That(Count161(s), Is.EqualTo(0), "H H resets");
            for (int count = 1; count <= 17; count++)
            {
                bool r1 = count % 2 == 0;
                Step93(s, false, r1, !r1);
                Assert.That(Count161(s), Is.EqualTo(count % 16), "count " + (count % 16));
                Step93(s, true, r1, !r1);
                Assert.That(Count161(s), Is.EqualTo(count % 16), "a rising A does not count");
            }
            Step93(s, true, true, true);
            Assert.That(Count161(s), Is.EqualTo(0), "H H resets from " + (17 % 16));
        }

        [TestCase("74175")]
        [TestCase("74LS175")]
        [TestCase("74S175")]
        public void The74175_GivesTheDatasheetsFunctionTable(string id)
        {
            // the 'LS175 and 'S175 share the page
            // 7-253 (PDF page 252), TI 1976, each flip-flop: CLEAR CLOCK D -> Q /Q: L X X -> L H, H up H -> H L,
            // H up L -> L H, H L X -> Q0 /Q0 (the /Q column is the '175's only)
            ChipStepper s = new(Chip(id));
            for (int d = 0; d < 2; d++)
            {
                Step174(s, clear: false, ck: false, d: d == 1);
                Assert.That(Q175(s), Is.EqualTo("L H"), "CLEAR low");
                Step174(s, false, true, d == 1);
                Assert.That(Q175(s), Is.EqualTo("L H"), "CLEAR low, the clock does not matter");
            }
            for (int q0 = 0; q0 < 2; q0++)
            {
                for (int d = 0; d < 2; d++)
                {
                    s = new(Chip(id));
                    Step174(s, false, false, false);
                    if (q0 == 1)
                    {
                        Step174(s, true, false, true);
                        Step174(s, true, true, true);
                    }
                    Step174(s, true, false, d == 1);
                    Assert.That(Q175(s), Is.EqualTo(q0 == 1 ? "H L" : "L H"), "H L X keeps Q0");
                    Step174(s, true, true, d == 1);
                    Assert.That(Q175(s), Is.EqualTo(d == 1 ? "H L" : "L H"), "a rising clock takes D");
                }
            }
        }

        [Test]
        public void The7475_GivesTheDatasheetsFunctionTable()
        {
            // 5-23 (PDF page 23), TI 1976, each latch: D G -> Q /Q: L H -> L H, H H -> H L, X L -> Q0 /Q0
            // (latch 1, enabled by G12)
            for (int q0 = 0; q0 < 2; q0++)
            {
                ChipStepper s = new(Chip("7475"));
                Step75(s, d: q0 == 1, g: true);
                Assert.That(Q175(s), Is.EqualTo(q0 == 1 ? "H L" : "L H"), "G high passes D");
                for (int d = 0; d < 2; d++)
                {
                    Step75(s, d == 1, false);
                    Assert.That(Q175(s), Is.EqualTo(q0 == 1 ? "H L" : "L H"), "G low keeps Q0, D " + d);
                }
            }
        }

        [Test]
        public void The74155_GivesTheDatasheetsFunctionTables()
        {
            // 7-176 (PDF page 175), TI 1976: the output picked by B A is low only when its strobe G is low and
            // its data is H (section 1, 1C) or L (section 2, 2C, not inverted through); every other output is H
            ChipStepper s = new(Chip("74155"));
            for (int sel = 0; sel < 4; sel++)
            {
                for (int g = 0; g < 2; g++)
                {
                    for (int c = 0; c < 2; c++)
                    {
                        s.Set("A", (sel & 1) != 0);
                        s.Set("B", (sel & 2) != 0);
                        s.Set("/1G", g == 1);
                        s.Set("/2G", g == 1);
                        s.Set("1C", c == 1);
                        s.Set("/2C", c == 1);
                        Settle(s);
                        for (int n = 0; n < 4; n++)
                        {
                            string what = "B A " + sel + ", G " + g + ", C " + c + ", output " + n;
                            bool low1 = n == sel && g == 0 && c == 1;
                            bool low2 = n == sel && g == 0 && c == 0;
                            Assert.That(s.Output("/1Y" + n), Is.EqualTo(low1 ? "L" : "H"), "section 1, " + what);
                            Assert.That(s.Output("/2Y" + n), Is.EqualTo(low2 ? "L" : "H"), "section 2, " + what);
                        }
                    }
                }
            }
        }

        [Test]
        public void The74191_LoadsCountsUpAndDownAsTheDatasheetSays()
        {
            // 7-296 (PDF page 295), TI 1976: counts on the low-to-high clock edge while the enable G is low, a high
            // G inhibits counting; down/up low counts up, high counts down; a low load sets the outputs to the data
            // "independently of the level of the clock input"; max/min goes high when the count overflows (15 up)
            // or underflows (0 down)
            ChipStepper s = new(Chip("74191"));
            Step191(s, load: false, g: true, down: false, data: 14, ck: true);
            Assert.That(Count161(s), Is.EqualTo(14), "a low load sets the data with no clock edge");
            int[] up = { 15, 0, 1 };
            for (int i = 0; i < up.Length; i++)
            {
                Step191(s, true, false, false, 0, false);
                Step191(s, true, false, false, 0, true);
                Assert.That(Count161(s), Is.EqualTo(up[i]), "up");
                Assert.That(s.Output("MAX/MIN"), Is.EqualTo(up[i] == 15 ? "H" : "L"), "max/min counting up at " + up[i]);
            }
            int[] down = { 0, 15 };
            for (int i = 0; i < down.Length; i++)
            {
                Step191(s, true, false, true, 0, false);
                Step191(s, true, false, true, 0, true);
                Assert.That(Count161(s), Is.EqualTo(down[i]), "down");
                Assert.That(s.Output("MAX/MIN"), Is.EqualTo(down[i] == 0 ? "H" : "L"), "max/min counting down at " + down[i]);
            }
            Step191(s, true, true, true, 0, false);
            Step191(s, true, true, true, 0, true);
            Assert.That(Count161(s), Is.EqualTo(15), "G high inhibits counting");
        }

        [TestCase("74173", "1D", "1Q")]
        [TestCase("8551", "D1", "Q1")]
        public void The74173And8551_GiveTheDatasheetsFunctionTable(string id, string dPin, string qPin)
        {
            // 74173: 7-249 (PDF page 248), TI 1976; 8551: National 1976 TTL Databook, printed 3-62 (PDF page 407),
            // the same table: CLEAR CLOCK G1 G2 D -> Q: H X X X X -> L; L L X X X -> Q0;
            // L up H X X -> Q0; L up X H X -> Q0; L up L L L -> L; L up L L H -> H. Either M or N high puts the
            // outputs in the high-impedance state; the flip-flops still work
            for (int q0 = 0; q0 < 2; q0++)
            {
                ChipStepper s = new(Chip(id));
                Step173(s, dPin, clear: false, g1: false, g2: false, d: q0 == 1, ck: false);
                Step173(s, dPin, false, false, false, q0 == 1, true);
                Assert.That(s.Output(qPin), Is.EqualTo(q0 == 1 ? "H" : "L"), "L up L L D loads D");
                for (int d = 0; d < 2; d++)
                {
                    Step173(s, dPin, false, true, false, d == 1, false);
                    Step173(s, dPin, false, true, false, d == 1, true);
                    Assert.That(s.Output(qPin), Is.EqualTo(q0 == 1 ? "H" : "L"), "G1 high holds");
                    Step173(s, dPin, false, false, true, d == 1, false);
                    Step173(s, dPin, false, false, true, d == 1, true);
                    Assert.That(s.Output(qPin), Is.EqualTo(q0 == 1 ? "H" : "L"), "G2 high holds");
                    Step173(s, dPin, false, false, false, d == 1, true);
                    Assert.That(s.Output(qPin), Is.EqualTo(q0 == 1 ? "H" : "L"), "no clock edge holds");
                }
                s.Set("/M", true);
                Assert.That(s.Output(qPin), Is.EqualTo("Z"), "M high: high impedance");
                s.Set("/M", false);
                s.Set("/N", true);
                Assert.That(s.Output(qPin), Is.EqualTo("Z"), "N high: high impedance");
                s.Set("/N", false);
                Step173(s, dPin, true, false, false, true, false);
                Assert.That(s.Output(qPin), Is.EqualTo("L"), "CLEAR high");
            }
        }

        [Test]
        public void The8160_GivesTheDatasheetsTruthTable()
        {
            // National 1976 TTL Databook, printed 3-17 (PDF page 362): STROBE H -> Y H whatever A and B; STROBE L:
            // A = B -> H, A not equal B -> L. Tried with the words equal and with each one of the six bits differing
            ChipStepper s = new(Chip("8160"));
            for (int differ = -1; differ < 6; differ++)
            {
                for (int strobe = 0; strobe < 2; strobe++)
                {
                    for (int i = 0; i < 6; i++)
                    {
                        bool a = (i % 2) == 0;
                        s.Set("A" + (i + 1), a);
                        s.Set("B" + (i + 1), i == differ ? !a : a);
                    }
                    s.Set("/STROBE", strobe == 1);
                    string want = strobe == 1 || differ < 0 ? "H" : "L";
                    Assert.That(s.Output("Y"), Is.EqualTo(want), "strobe " + strobe + ", bit " + (differ + 1) + " differs (0: none)");
                }
            }
        }

        [Test]
        public void The8123_GivesTheDatasheetsTruthTable()
        {
            // National 1976 TTL Databook, printed 3-13 (PDF page 358), the 23/L23 table: ENABLE SELECT A B -> Y:
            // L L L X -> L, L L H X -> H, L H X L -> L, L H X H -> H, H X X X -> Hi-Z; all four sections
            ChipStepper s = new(Chip("8123"));
            for (int sel = 0; sel < 2; sel++)
            {
                for (int a = 0; a < 2; a++)
                {
                    for (int b = 0; b < 2; b++)
                    {
                        s.Set("S", sel == 1);
                        for (int n = 1; n <= 4; n++)
                        {
                            s.Set("A" + n, a == 1);
                            s.Set("B" + n, b == 1);
                        }
                        s.Set("/G", false);
                        string want = (sel == 1 ? b : a) == 1 ? "H" : "L";
                        for (int n = 1; n <= 4; n++)
                            Assert.That(s.Output("Y" + n), Is.EqualTo(want), "section " + n + ", select " + sel + ", A " + a + ", B " + b);
                        s.Set("/G", true);
                        for (int n = 1; n <= 4; n++)
                            Assert.That(s.Output("Y" + n), Is.EqualTo("Z"), "section " + n + ", enable high");
                    }
                }
            }
        }

        [Test]
        public void The7451_IsTheDatasheetsAndOrInvert()
        {
            // 5-16 (PDF page 16), TI 1976: '51 positive logic Y = NOT(AB + CD), both gates
            ChipStepper s = new(Chip("7451"));
            for (int v = 0; v < 16; v++)
            {
                bool a = (v & 1) != 0, b = (v & 2) != 0, c = (v & 4) != 0, d = (v & 8) != 0;
                string want = (a && b) || (c && d) ? "L" : "H";
                for (int g = 1; g <= 2; g++)
                {
                    s.Set(g + "A", a);
                    s.Set(g + "B", b);
                    s.Set(g + "C", c);
                    s.Set(g + "D", d);
                    Assert.That(s.Output(g + "Y"), Is.EqualTo(want), "gate " + g + ", A B C D " + v);
                }
            }
        }

        [Test]
        public void The7483_AddsAsTheDatasheetsFunctionTable()
        {
            // 7-53 (PDF page 52), TI 1976: the sum outputs and C4 are the binary sum of A, B and C0 (the function
            // table lists it in two halves through the internal carry C2); tried on every A, B and C0
            ChipStepper s = new(Chip("7483"));
            for (int a = 0; a < 16; a++)
            {
                for (int b = 0; b < 16; b++)
                {
                    for (int c0 = 0; c0 < 2; c0++)
                    {
                        for (int i = 1; i <= 4; i++)
                        {
                            s.Set("A" + i, ((a >> (i - 1)) & 1) != 0);
                            s.Set("B" + i, ((b >> (i - 1)) & 1) != 0);
                        }
                        s.Set("C0", c0 == 1);
                        int sum = a + b + c0;
                        for (int i = 1; i <= 4; i++)
                            Assert.That(s.Output("S" + i), Is.EqualTo(((sum >> (i - 1)) & 1) != 0 ? "H" : "L"), a + " + " + b + " + " + c0 + ", sum bit " + i);
                        Assert.That(s.Output("C4"), Is.EqualTo(sum > 15 ? "H" : "L"), a + " + " + b + " + " + c0 + ", C4");
                    }
                }
            }
        }

        [Test]
        public void The8831_GivesTheDatasheetsTruthTable()
        {
            // National 1975 Interface book, printed 3-37 (PDF page 110), A channels: disables 0 0 and mode control
            // 0 0 -> A1 and A2 the same as their inputs; disables 0 0 and either mode control 1 -> A1 the opposite
            // of its input, A2 the same; either disable 1 -> high impedance. The B channels the same way
            ChipStepper s = new(Chip("8831"));
            for (int mode = 0; mode < 4; mode++)
            {
                for (int input = 0; input < 2; input++)
                {
                    for (int dis = 0; dis < 4; dis++)
                    {
                        s.Set("MODE1", (mode & 1) != 0);
                        s.Set("MODE2", (mode & 2) != 0);
                        s.Set("A_DIS1", (dis & 1) != 0);
                        s.Set("A_DIS2", (dis & 2) != 0);
                        s.Set("B_DIS1", (dis & 1) != 0);
                        s.Set("B_DIS2", (dis & 2) != 0);
                        string[] ch = { "A", "B" };
                        for (int c = 0; c < 2; c++)
                        {
                            s.Set("IN_" + ch[c] + "1", input == 1);
                            s.Set("IN_" + ch[c] + "2", input == 1);
                            string what = ch[c] + " channels, mode " + mode + ", input " + input + ", disables " + dis;
                            string same = input == 1 ? "H" : "L";
                            string opposite = input == 1 ? "L" : "H";
                            Assert.That(s.Output("OUT_" + ch[c] + "1"), Is.EqualTo(dis != 0 ? "Z" : mode == 0 ? same : opposite), what + ", output 1");
                            Assert.That(s.Output("OUT_" + ch[c] + "2"), Is.EqualTo(dis != 0 ? "Z" : same), what + ", output 2");
                        }
                    }
                }
            }
        }

        [TestCase("8833", false)]
        [TestCase("8835", true)]
        public void The8833And8835_GiveTheDatasheetsDescription(string id, bool inverting)
        {
            // National 1975 Interface book, printed 3-42 and 3-43 (PDF pages 115, 116): the 8833 is a non-inverting
            // and the 8835 an inverting quad transceiver; a driver disable input at 2.0 V (high) leaves the bus
            // output in high impedance, and receiver disable inputs at 2.0 V leave the receiver output disabled
            string[] ch = { "A", "B", "C", "D" };
            for (int v = 0; v < 2; v++)
            {
                ChipStepper s = new(Chip(id));
                string pass = (v == 1) != inverting ? "H" : "L";
                for (int c = 0; c < 4; c++)
                    s.Set("IN" + ch[c], v == 1);
                s.Set("DRIVER_DISABLE", false);
                s.Set("RECEIVER_DISABLE", true);
                for (int c = 0; c < 4; c++)
                {
                    Assert.That(s.Output("BUS" + ch[c]), Is.EqualTo(pass), id + " driver " + ch[c] + ", in " + v);
                    Assert.That(s.Output("OUT" + ch[c]), Is.EqualTo("Z"), id + " receiver " + ch[c] + " disabled");
                }
                // the driver let go, the bus held from outside: the receiver gives it back (inverted on the 8835)
                s.Set("DRIVER_DISABLE", true);
                s.Set("RECEIVER_DISABLE", false);
                for (int c = 0; c < 4; c++)
                {
                    s.Set("BUS" + ch[c], v == 1);
                    Assert.That(s.Output("OUT" + ch[c]), Is.EqualTo(pass), id + " receiver " + ch[c] + ", bus " + v);
                }
            }
        }

        [Test]
        public void The74181_GivesTheDatasheetsTable2()
        {
            // 7-273 (PDF page 272), TI 1976, Table 2 (active-high data): the levels on the A, B and F pins are the
            // data bits themselves, Cn high is "no carry" and Cn low "with carry" (PLUS 1). Every select code, both
            // modes, both carries and every A and B; F only (the carry outputs are not in the table)
            ChipStepper s = new(Chip("74181"));
            for (int sel = 0; sel < 16; sel++)
            {
                for (int m = 0; m < 2; m++)
                {
                    for (int carry = 0; carry < 2; carry++)
                    {
                        for (int a = 0; a < 16; a++)
                        {
                            for (int b = 0; b < 16; b++)
                            {
                                for (int i = 0; i < 4; i++)
                                {
                                    s.Set("/A" + i, ((a >> i) & 1) != 0);
                                    s.Set("/B" + i, ((b >> i) & 1) != 0);
                                    s.Set("S" + i, ((sel >> i) & 1) != 0);
                                }
                                s.Set("M", m == 1);
                                s.Set("Cn", carry == 0);
                                int want = (m == 1 ? Table2Logic(sel, a, b) : Table2Sum(sel, a, b) + carry) & 15;
                                int got = 0;
                                for (int i = 0; i < 4; i++)
                                {
                                    string f = s.Output("/F" + i);
                                    Assert.That(f == "H" || f == "L", Is.True, "F" + i + " is " + f);
                                    if (f == "H")
                                        got |= 1 << i;
                                }
                                Assert.That(got, Is.EqualTo(want), "S3-S0 " + sel + ", M " + m + ", carry " + carry + ", A " + a + ", B " + b);
                            }
                        }
                    }
                }
            }
        }

        [Test]
        public void The7497_GivesTheDatasheetsStateAndRateTable()
        {
            // 7-103 (PDF page 102), TI 1976, state and/or rate function table. Row 1: CLEAR high, STROBE high,
            // UNITY/CASCADE high gives Y low, Z high, ENABLE high
            ChipStepper s = new(Chip("7497"));
            Step97Rate(s, 0);
            s.Set("/UNITY/CASCADE", true);
            s.Set("/ENABLE INPUT", true);
            s.Set("/STROBE", true);
            s.Set("CLOCK", false);
            s.Set("CLEAR", true);
            Settle(s);
            Assert.That(s.Output("Y") + s.Output("/Z") + s.Output("/ENABLE OUTPUT"), Is.EqualTo("LHH"), "clear row");

            // the counting rows (64 clock pulses each), as F E D C B A: Y, Z and ENABLE pulse counts
            int[] rates = { 0, 1, 2, 4, 8, 16, 32, 63, 40 };
            for (int r = 0; r < rates.Length; r++)
            {
                Assert.That(Count97(s, rates[r], true), Is.EqualTo(rates[r] + " " + rates[r] + " 1"), "rate " + rates[r]);
            }
            // row D: UNITY/CASCADE low keeps Y high through all 64 clocks; Z still gives 63
            Assert.That(Count97(s, 63, false), Is.EqualTo("64 63 1"), "unity/cascade low");
            // note E: f out = M * f in / 64 for every M, not only the rows printed
            for (int m = 0; m < 64; m++)
            {
                Assert.That(Count97(s, m, true), Is.EqualTo(m + " " + m + " 1"), "M " + m);
            }
        }

        // TI 1976 section 5 pin assignments, "positive logic": 7411 Y = ABC (5-9), 7413 Y = NOT ABCD (5-9),
        // 7414 Y = NOT A (5-9), 7416 Y = NOT A and 7417 Y = A (5-10), 7438 Y = NOT AB (5-13). Every gate, every input
        [TestCase("7411", 3, 3, false)]
        [TestCase("7413", 2, 4, true)]
        [TestCase("7414", 6, 1, true)]
        [TestCase("7416", 6, 1, true)]
        [TestCase("7417", 6, 1, false)]
        [TestCase("7438", 4, 2, true)]
        // more of section 5, where the LS and S parts are listed under the 74 type's own equation: 00 and 01
        // Y = NOT AB (5-6), 04 Y = NOT A (5-7), 08 Y = AB and 10 Y = NOT ABC (5-8), 13 (5-9), 20 Y = NOT ABCD (5-10),
        // 37 Y = NOT AB (5-13), 132 Y = NOT AB (5-37). The 74F parts from their own TI function tables
        // (SDFS035A F00, SDFS038A F08, SDFS039A F10)
        [TestCase("7401", 4, 2, true)]
        [TestCase("7408", 4, 2, false)]
        [TestCase("7437", 4, 2, true)]
        [TestCase("74LS04", 6, 1, true)]
        [TestCase("74LS08", 4, 2, false)]
        [TestCase("74LS10", 3, 3, true)]
        [TestCase("74LS13", 2, 4, true)]
        [TestCase("74LS14", 6, 1, true)]
        [TestCase("74LS20", 2, 4, true)]
        [TestCase("74S00", 4, 2, true)]
        [TestCase("74S04", 6, 1, true)]
        [TestCase("74S08", 4, 2, false)]
        [TestCase("74S10", 3, 3, true)]
        [TestCase("74S132", 4, 2, true)]
        [TestCase("74F00", 4, 2, true)]
        [TestCase("74F08", 4, 2, false)]
        [TestCase("74F10", 3, 3, true)]
        public void TheGate_IsTheDatasheetsPositiveLogic(string id, int gates, int inputs, bool inverting)
        {
            ChipStepper s = new(Chip(id));
            string letters = "ABCD";
            for (int g = 1; g <= gates; g++)
            {
                for (int v = 0; v < (1 << inputs); v++)
                {
                    for (int i = 0; i < inputs; i++)
                        s.Set(g + letters.Substring(i, 1), ((v >> i) & 1) != 0);
                    bool all = v == (1 << inputs) - 1;
                    string want = all != inverting ? "H" : "L";
                    Assert.That(s.Output(g + "Y"), Is.EqualTo(want), id + " gate " + g + ", inputs " + v);
                }
            }
        }

        [Test]
        public void The7445_GivesTheDatasheetsFunctionTable()
        {
            // 7-20 (PDF page 19), TI 1976: inputs D C B A as 0-9 pull that one output low (on), every other output
            // high (off); the six invalid codes 10-15 leave all ten outputs high
            ChipStepper s = new(Chip("7445"));
            for (int n = 0; n < 16; n++)
            {
                s.Set("A", (n & 1) != 0);
                s.Set("B", (n & 2) != 0);
                s.Set("C", (n & 4) != 0);
                s.Set("D", (n & 8) != 0);
                for (int o = 0; o < 10; o++)
                    Assert.That(s.Output("/" + o), Is.EqualTo(o == n ? "L" : "H"), "input " + n + ", output " + o);
            }
        }

        [Test]
        public void The8097_GivesTheDatasheetsTruthTable()
        {
            // National 1976 TTL book 3-7 (PDF page 352): each driver G high -> Hi-Z, G low -> Y = A. The connection
            // diagram puts buffers 1-4 on G1 (pin 1) and buffers 5-6 on G2 (pin 15)
            ChipStepper s = new(Chip("8097"));
            for (int g1 = 0; g1 < 2; g1++)
            {
                for (int g2 = 0; g2 < 2; g2++)
                {
                    for (int a = 0; a < 2; a++)
                    {
                        s.Set("/G1", g1 == 1);
                        s.Set("/G2", g2 == 1);
                        for (int i = 1; i <= 6; i++)
                            s.Set("A" + i, a == 1);
                        for (int i = 1; i <= 6; i++)
                        {
                            bool off = i <= 4 ? g1 == 1 : g2 == 1;
                            string want = off ? "Z" : a == 1 ? "H" : "L";
                            Assert.That(s.Output("Y" + i), Is.EqualTo(want), "G1 " + g1 + ", G2 " + g2 + ", A " + a + ", Y" + i);
                        }
                    }
                }
            }
        }

        [TestCase("8095", false, true)]
        [TestCase("8098", true, false)]
        public void TheHexBuffer_GivesTheDatasheetsTruthTable(string id, bool inverting, bool sharedEnable)
        {
            // National 1976 TTL book 3-7 (PDF page 352). 95: G1 H or G2 H -> Hi-Z, both L -> Y = A, all six
            // buffers on the one enable (G1 AND G2). 98: G H -> Hi-Z, G L -> Y = NOT A; buffers 1-4 on G1 (pin 1),
            // 5-6 on G2 (pin 15), as in the connection diagram
            ChipStepper s = new(Chip(id));
            for (int g1 = 0; g1 < 2; g1++)
            {
                for (int g2 = 0; g2 < 2; g2++)
                {
                    for (int a = 0; a < 2; a++)
                    {
                        s.Set("/G1", g1 == 1);
                        s.Set("/G2", g2 == 1);
                        for (int i = 1; i <= 6; i++)
                            s.Set("A" + i, a == 1);
                        for (int i = 1; i <= 6; i++)
                        {
                            bool off = sharedEnable ? g1 == 1 || g2 == 1 : i <= 4 ? g1 == 1 : g2 == 1;
                            string want = off ? "Z" : (a == 1) != inverting ? "H" : "L";
                            Assert.That(s.Output("Y" + i), Is.EqualTo(want), id + " G1 " + g1 + ", G2 " + g2 + ", A " + a + ", Y" + i);
                        }
                    }
                }
            }
        }

        [Test]
        public void The74LS642_GivesTheDatasheetsFunctionTable()
        {
            // TI SDLS189 page 1, 'LS642 (inverting, open collector): G L, DIR L -> B data (inverted) to A bus;
            // G L, DIR H -> A data (inverted) to B bus; G H -> isolation. The side not driven is off (Z)
            ChipStepper s = new(Chip("74LS642_1"));
            for (int g = 0; g < 2; g++)
            {
                for (int dir = 0; dir < 2; dir++)
                {
                    for (int v = 0; v < 2; v++)
                    {
                        s.Set("/G", g == 1);
                        s.Set("DIR", dir == 1);
                        for (int i = 1; i <= 8; i++)
                        {
                            s.Set("A" + i, v == 1);
                            s.Set("B" + i, v == 1);
                        }
                        string inverted = v == 1 ? "L" : "H";
                        for (int i = 1; i <= 8; i++)
                        {
                            string row = "G " + g + ", DIR " + dir + ", data " + v + ", bit " + i;
                            Assert.That(s.Output("A" + i), Is.EqualTo(g == 0 && dir == 0 ? inverted : "Z"), "A side, " + row);
                            Assert.That(s.Output("B" + i), Is.EqualTo(g == 0 && dir == 1 ? inverted : "Z"), "B side, " + row);
                        }
                    }
                }
            }
        }

        [Test]
        public void The75108_GivesTheDatasheetsTruthTable()
        {
            // TI Interface Circuits Data Book 1974, 4-8 (PDF page 72), each receiver: VID at least +25 mV -> H;
            // between -25 and +25 mV -> H if G or S is low, else indeterminate; at most -25 mV -> L only with G and
            // S both high, else H. NEG is the condition "A - B at most -25 mV"; unset it is the band between
            ChipStepper s = new(Chip("75108"));
            for (int g = 0; g < 2; g++)
            {
                for (int st = 0; st < 2; st++)
                {
                    s.Set("1G", g == 1);
                    s.Set("2G", g == 1);
                    s.Set("S", st == 1);
                    bool strobed = g == 1 && st == 1;
                    string row = "G " + g + ", S " + st;
                    s.Set("1NEG", false);
                    s.Set("2NEG", false);
                    Assert.That(s.Output("1Y"), Is.EqualTo("H"), "VID at least 25 mV, " + row);
                    Assert.That(s.Output("2Y"), Is.EqualTo("H"), "VID at least 25 mV, 2Y, " + row);
                    s.Set("1NEG", true);
                    s.Set("2NEG", true);
                    Assert.That(s.Output("1Y"), Is.EqualTo(strobed ? "L" : "H"), "VID at most -25 mV, " + row);
                    Assert.That(s.Output("2Y"), Is.EqualTo(strobed ? "L" : "H"), "VID at most -25 mV, 2Y, " + row);
                    s = new(Chip("75108"));
                    s.Set("1G", g == 1);
                    s.Set("S", st == 1);
                    Assert.That(s.Output("1Y"), Is.EqualTo(strobed ? "X" : "H"), "VID between, " + row);
                }
            }
        }

        [Test]
        public void The75150_IsTheDatasheetsPositiveLogic()
        {
            // TI Interface Circuits Data Book 1974, 4-68 (PDF page 132): positive logic Y = NOT (A AND S), S shared
            ChipStepper s = new(Chip("75150"));
            for (int a = 0; a < 2; a++)
            {
                for (int st = 0; st < 2; st++)
                {
                    s.Set("1A", a == 1);
                    s.Set("2A", a == 0);
                    s.Set("S", st == 1);
                    Assert.That(s.Output("1Y"), Is.EqualTo(a == 1 && st == 1 ? "L" : "H"), "1A " + a + ", S " + st);
                    Assert.That(s.Output("2Y"), Is.EqualTo(a == 0 && st == 1 ? "L" : "H"), "2A " + (1 - a) + ", S " + st);
                }
            }
        }

        [Test]
        public void The75154_IsTheDatasheetsPositiveLogic()
        {
            // TI Interface Circuits Data Book 1974, 4-79 (PDF page 143): logic Y = NOT A, A read through its
            // threshold (the condition HI); an input never driven gives X
            ChipStepper s = new(Chip("75154"));
            for (int i = 1; i <= 4; i++)
                Assert.That(s.Output(i + "Y"), Is.EqualTo("X"), "input level not given, " + i + "Y");
            for (int v = 0; v < 2; v++)
            {
                for (int i = 1; i <= 4; i++)
                    s.Set(i + "HI", ((v + i) & 1) == 1);
                for (int i = 1; i <= 4; i++)
                    Assert.That(s.Output(i + "Y"), Is.EqualTo(((v + i) & 1) == 1 ? "L" : "H"), i + "Y, pass " + v);
            }
        }

        [Test]
        public void The8214_GivesTheDatasheetsTruthTable()
        {
            // National 1976 TTL book 3-30 (PDF page 375), '14: G H -> Hi-Z; G L -> Y = C(BA), the data input picked
            // by select B A (L L = C0 ... H H = C3). True output; each half has its own G (3-28), the selects are shared
            ChipStepper s = new(Chip("8214"));
            for (int g = 0; g < 4; g++)
            {
                s.Set("/G1", (g & 1) != 0);
                s.Set("/G2", (g & 2) != 0);
                for (int sel = 0; sel < 4; sel++)
                {
                    s.Set("A", (sel & 1) != 0);
                    s.Set("B", (sel & 2) != 0);
                    for (int v = 0; v < 2; v++)
                    {
                        // the picked input gets v, the other three the opposite, in both halves
                        for (int c = 0; c < 4; c++)
                        {
                            bool level = c == sel ? v == 1 : v == 0;
                            s.Set("1C" + c, level);
                            s.Set("2C" + c, level);
                        }
                        string data = v == 1 ? "H" : "L";
                        string row = "G1 " + (g & 1) + ", G2 " + ((g >> 1) & 1) + ", select " + sel + ", data " + v;
                        Assert.That(s.Output("Y1"), Is.EqualTo((g & 1) != 0 ? "Z" : data), "Y1, " + row);
                        Assert.That(s.Output("Y2"), Is.EqualTo((g & 2) != 0 ? "Z" : data), "Y2, " + row);
                    }
                }
            }
        }

        [Test]
        public void The8553_GivesTheDatasheetsTruthTable()
        {
            // National 1976 TTL book 3-70 (PDF page 415), READ and WRITE meaning both inputs:
            //  CLEAR H, ENABLE L, READ L, WRITE H -> enter L, bus L;  CLEAR H, ENABLE L, READ L, WRITE L -> enter L, Hi-Z;
            //  CLEAR L, READ H, WRITE H -> nothing, Hi-Z;  CLEAR L, ENABLE H -> nothing, Hi-Z;
            //  CLEAR L, ENABLE L, WRITE L -> write (the latches take the bus);  CLEAR L, ENABLE L, READ L, WRITE H -> read
            ChipStepper s = new(Chip("8553"));
            int[] words = { 0xA5, 0x3C };
            s.Set("CLEAR", false);
            s.Set("/ENABLE", false);
            s.Set("/READ1", true);
            s.Set("/READ2", true);
            for (int w = 0; w < words.Length; w++)
            {
                SetIo8553(s, words[w]);
                s.Set("/WRITE1", false);
                s.Set("/WRITE2", false);
                Settle(s);
                s.Set("/WRITE1", true);
                s.Set("/WRITE2", true);
                Settle(s);
                // nothing: READ H, WRITE H; the bus is free (Hi-Z) and other levels on it change nothing
                SetIo8553(s, ~words[w]);
                Settle(s);
                Read8553(s, "Z", "nothing, word " + w);
                s.Set("/READ1", false);
                s.Set("/READ2", false);
                Settle(s);
                for (int i = 1; i <= 8; i++)
                    Assert.That(s.Output("IO" + i), Is.EqualTo(((words[w] >> (i - 1)) & 1) != 0 ? "H" : "L"), "read word " + w + ", IO" + i);
                // only one READ low is not a read
                s.Set("/READ2", true);
                Settle(s);
                Read8553(s, "Z", "one READ high, word " + w);
                // ENABLE H: nothing, Hi-Z, even with both READ low and both WRITE low
                s.Set("/READ2", false);
                s.Set("/ENABLE", true);
                Settle(s);
                Read8553(s, "Z", "ENABLE H, word " + w);
                s.Set("/WRITE1", false);
                s.Set("/WRITE2", false);
                Settle(s);
                s.Set("/WRITE1", true);
                s.Set("/WRITE2", true);
                s.Set("/ENABLE", false);
                Settle(s);
                for (int i = 1; i <= 8; i++)
                    Assert.That(s.Output("IO" + i), Is.EqualTo(((words[w] >> (i - 1)) & 1) != 0 ? "H" : "L"), "a write with ENABLE H took nothing, IO" + i);
                s.Set("/READ1", true);
                s.Set("/READ2", true);
            }
            // CLEAR H while reading: enter L, the bus shows L
            s.Set("/READ1", false);
            s.Set("/READ2", false);
            s.Set("CLEAR", true);
            Settle(s);
            Read8553(s, "L", "clear while reading");
            s.Set("CLEAR", false);
            Settle(s);
            Read8553(s, "L", "cleared");
            // CLEAR H with WRITE L: enter L, Hi-Z
            SetIo8553(s, 0xFF);
            s.Set("/WRITE1", false);
            s.Set("/WRITE2", false);
            Settle(s);
            s.Set("/WRITE1", true);
            s.Set("/WRITE2", true);
            Settle(s);
            Read8553(s, "H", "written all H");
            s.Set("/WRITE1", false);
            s.Set("/WRITE2", false);
            s.Set("CLEAR", true);
            Settle(s);
            Read8553(s, "Z", "clear while writing: Hi-Z");
            s.Set("CLEAR", false);
            s.Set("/WRITE1", true);
            s.Set("/WRITE2", true);
            Settle(s);
            Read8553(s, "L", "clear while writing entered L");
        }

        [Test]
        public void The25LS2521_IsTheDatasheetsEqualToComparator()
        {
            // AMD 1985 book 9-108 (PDF page 945): "The matching of the two 8-bit inputs plus a logic LOW on the EIN
            // produces an active LOW on the output EOUT"; any bit pair that differs, or EIN high, gives EOUT high
            ChipStepper s = new(Chip("25LS2521"));
            int[] words = { 0x00, 0xFF, 0xA5, 0x3C };
            for (int w = 0; w < words.Length; w++)
            {
                for (int ein = 0; ein < 2; ein++)
                {
                    s.Set("/EIN", ein == 1);
                    for (int i = 0; i < 8; i++)
                    {
                        s.Set("A" + i, ((words[w] >> i) & 1) != 0);
                        s.Set("B" + i, ((words[w] >> i) & 1) != 0);
                    }
                    Assert.That(s.Output("/EOUT"), Is.EqualTo(ein == 0 ? "L" : "H"), "equal " + words[w] + ", EIN " + ein);
                    // one pair differing at a time
                    for (int i = 0; i < 8; i++)
                    {
                        s.Set("B" + i, ((words[w] >> i) & 1) == 0);
                        Assert.That(s.Output("/EOUT"), Is.EqualTo("H"), "bit " + i + " differs, word " + words[w] + ", EIN " + ein);
                        s.Set("B" + i, ((words[w] >> i) & 1) != 0);
                    }
                }
            }
        }

        [Test]
        public void The74LS244_GivesTheDatasheetsFunctionTable()
        {
            // TI SDLS144 (sn74s240.pdf, revised 2016), Table 3, SNx4LS244: G L, A L -> Y L; G L, A H -> Y H;
            // G H -> Z. Each half has its own G (1G for 1Y1-1Y4, 2G for 2Y1-2Y4)
            ChipStepper s = new(Chip("74LS244"));
            for (int g1 = 0; g1 < 2; g1++)
            {
                for (int g2 = 0; g2 < 2; g2++)
                {
                    for (int a = 0; a < 2; a++)
                    {
                        s.Set("/1G", g1 == 1);
                        s.Set("/2G", g2 == 1);
                        for (int h = 1; h <= 2; h++)
                        {
                            for (int i = 1; i <= 4; i++)
                                s.Set(h + "A" + i, a == 1);
                        }
                        for (int h = 1; h <= 2; h++)
                        {
                            bool off = (h == 1 ? g1 : g2) == 1;
                            for (int i = 1; i <= 4; i++)
                                Assert.That(s.Output(h + "Y" + i), Is.EqualTo(off ? "Z" : a == 1 ? "H" : "L"), "1G " + g1 + ", 2G " + g2 + ", A " + a + ", " + h + "Y" + i);
                        }
                    }
                }
            }
        }

        [Test]
        public void The75176_GivesTheDatasheetsFunctionTables()
        {
            // TI SLLS101I (sn75176b.pdf), page 12. Table 6-1, driver: D H, DE H -> A H, B L; D L, DE H -> A L, B H;
            // DE L -> A and B Z. Table 6-2, receiver: RE L with A - B at least +0.2 V -> R H, at most -0.2 V -> R L,
            // in between or open -> unknown; RE H -> Z
            ChipStepper s = new(Chip("75176"));
            s.Set("DE", true);
            s.Set("D", true);
            Assert.That(s.Output("A") + s.Output("B"), Is.EqualTo("HL"), "D H, DE H");
            s.Set("D", false);
            Assert.That(s.Output("A") + s.Output("B"), Is.EqualTo("LH"), "D L, DE H");
            s.Set("DE", false);
            Assert.That(s.Output("A") + s.Output("B"), Is.EqualTo("ZZ"), "DE L");

            s.Set("/RE", false);
            Assert.That(s.Output("R"), Is.EqualTo("X"), "RE L, no input level: unknown");
            s.Set("APOS", true);
            Assert.That(s.Output("R"), Is.EqualTo("H"), "RE L, A - B at least +0.2 V");
            s.Set("APOS", false);
            Assert.That(s.Output("R"), Is.EqualTo("L"), "RE L, A - B at most -0.2 V");
            s.Set("/RE", true);
            Assert.That(s.Output("R"), Is.EqualTo("Z"), "RE H");
        }

        // TI 1976 section 5: 02 Y = NOT(A+B) (5-6), 27 Y = NOT(A+B+C) and 28 Y = NOT(A+B) (5-12), 32 Y = A+B and
        // 33 Y = NOT(A+B) (5-13), LS and S parts listed under the same equation; 74F02 and 74F32 from their own TI
        // function tables (SDFS036A, SDFS044B). Every gate, every input
        [TestCase("7427", 3, 3, true)]
        [TestCase("7428", 4, 2, true)]
        [TestCase("7433", 4, 2, true)]
        [TestCase("74LS02", 4, 2, true)]
        [TestCase("74LS32", 4, 2, false)]
        [TestCase("74S02", 4, 2, true)]
        [TestCase("74S32", 4, 2, false)]
        [TestCase("74F02", 4, 2, true)]
        [TestCase("74F32", 4, 2, false)]
        public void TheOrGate_IsTheDatasheetsPositiveLogic(string id, int gates, int inputs, bool inverting)
        {
            ChipStepper s = new(Chip(id));
            string letters = "ABCD";
            for (int g = 1; g <= gates; g++)
            {
                for (int v = 0; v < (1 << inputs); v++)
                {
                    for (int i = 0; i < inputs; i++)
                        s.Set(g + letters.Substring(i, 1), ((v >> i) & 1) != 0);
                    bool any = v != 0;
                    Assert.That(s.Output(g + "Y"), Is.EqualTo(any != inverting ? "H" : "L"), id + " gate " + g + ", inputs " + v);
                }
            }
        }

        [Test]
        public void The7425_IsTheDatasheetsStrobedNor()
        {
            // TI 1976 page 5-11: Y = NOT(G(A+B+C+D)), G the strobe. Both gates, every strobe and input
            ChipStepper s = new(Chip("7425"));
            for (int g = 1; g <= 2; g++)
            {
                for (int v = 0; v < 32; v++)
                {
                    s.Set(g + "A", (v & 1) != 0);
                    s.Set(g + "B", (v & 2) != 0);
                    s.Set(g + "C", (v & 4) != 0);
                    s.Set(g + "D", (v & 8) != 0);
                    s.Set(g + "G", (v & 16) != 0);
                    bool on = (v & 16) != 0 && (v & 15) != 0;
                    Assert.That(s.Output(g + "Y"), Is.EqualTo(on ? "L" : "H"), "gate " + g + ", inputs " + v);
                }
            }
        }

        [Test]
        public void The74163_ClearsOnTheNextClockAsTheDatasheetSays()
        {
            // 7-190 (PDF page 189), TI 1976: "the clear function for the '162, '163 ... is synchronous and a low
            // level at the clear input sets all four of the flip-flop outputs low after the next clock pulse,
            // regardless of the levels of the enable inputs"; load and count as the '161
            ChipStepper s = new(Chip("74163"));
            Step161(s, clear: true, load: false, p: false, t: false, data: 9, ck: false);
            Step161(s, true, false, false, false, 9, true);
            Assert.That(Count161(s), Is.EqualTo(9), "load");
            Step161(s, true, true, true, true, 0, false);
            Step161(s, true, true, true, true, 0, true);
            Assert.That(Count161(s), Is.EqualTo(10), "count");
            Step161(s, false, true, false, false, 0, false);
            Assert.That(Count161(s), Is.EqualTo(10), "clear low, no clock edge: the count stays");
            Step161(s, false, true, false, false, 0, true);
            Assert.That(Count161(s), Is.EqualTo(0), "clear low, rising clock, enables low: cleared");
        }

        // TI 1976 pin-out pages: '76 table on 5-23 (PRESET CLEAR CLOCK J K), '107 table on 5-32 (CLEAR CLOCK J K).
        // Preset low -> Q H; clear low -> Q L; both low -> Q and Q-bar both H; on a clock pulse (outputs change as it
        // ends) J K = L L holds, H L sets, L H clears, H H toggles
        [TestCase("7476", "CK", true)]
        [TestCase("74107", "CLK", false)]
        public void TheJkFlipFlop_GivesTheDatasheetsFunctionTable(string id, string clock, bool hasPreset)
        {
            ChipStepper s = new(Chip(id));
            for (int f = 1; f <= 2; f++)
            {
                string q = f + "Q", nq = "/" + f + "Q";
                s.Set(f + clock, false);
                if (hasPreset)
                {
                    s.Set("/" + f + "PR", true);
                    s.Set("/" + f + "CLR", false);
                    Settle(s);
                    Assert.That(s.Output(q) + s.Output(nq), Is.EqualTo("LH"), id + " clear");
                    s.Set("/" + f + "PR", false);
                    s.Set("/" + f + "CLR", true);
                    Settle(s);
                    Assert.That(s.Output(q) + s.Output(nq), Is.EqualTo("HL"), id + " preset");
                    s.Set("/" + f + "CLR", false);
                    Settle(s);
                    Assert.That(s.Output(q) + s.Output(nq), Is.EqualTo("HH"), id + " preset and clear both low");
                    s.Set("/" + f + "PR", true);
                }
                for (int start = 0; start < 2; start++)
                {
                    for (int jk = 0; jk < 4; jk++)
                    {
                        bool j = (jk & 2) != 0, k = (jk & 1) != 0;
                        // set the start level: clear, then a J-only pulse for H
                        s.Set("/" + f + "CLR", false);
                        Settle(s);
                        s.Set("/" + f + "CLR", true);
                        if (start == 1)
                            PulseJk(s, f, clock, true, false);
                        Assert.That(s.Output(q), Is.EqualTo(start == 1 ? "H" : "L"), id + " start");
                        s.Set(f + "J", j);
                        s.Set(f + "K", k);
                        s.Set(f + clock, true);
                        Settle(s);
                        Assert.That(s.Output(q), Is.EqualTo(start == 1 ? "H" : "L"), id + " nothing changes while the clock is high");
                        s.Set(f + clock, false);
                        Settle(s);
                        bool want = j && k ? start == 0 : j ? true : k ? false : start == 1;
                        Assert.That(s.Output(q) + s.Output(nq), Is.EqualTo(want ? "HL" : "LH"), id + " flip-flop " + f + ", Q0 " + start + ", J " + j + ", K " + k);
                    }
                }
            }
        }

        [Test]
        public void The74193_LoadsCountsAndClearsAsTheDatasheetSays()
        {
            // 7-306 (PDF page 305), TI 1976: a high CLEAR forces all outputs low, independent of the count and load
            // inputs; a low LOAD makes the outputs agree with the data inputs independently of the count pulses; the
            // count changes on a low-to-high transition of one count input while the other is high; carry gives a
            // pulse equal in width to the count-up input at overflow, borrow one equal to the count-down input at
            // underflow
            ChipStepper s = new(Chip("74193"));
            s.Set("UP", true);
            s.Set("DOWN", true);
            s.Set("/LOAD", true);
            s.Set("CLEAR", true);
            Set193Data(s, 0);
            Settle(s);
            Assert.That(Count193(s), Is.EqualTo(0), "clear high");
            s.Set("CLEAR", false);
            Set193Data(s, 13);
            s.Set("/LOAD", false);
            Settle(s);
            Assert.That(Count193(s), Is.EqualTo(13), "load low, no count pulse");
            s.Set("/LOAD", true);
            Set193Data(s, 0);
            Settle(s);
            Assert.That(Count193(s), Is.EqualTo(13), "load back high keeps the loaded count");
            for (int want = 14; want <= 17; want++)
            {
                s.Set("UP", false);
                Settle(s);
                Assert.That(s.Output("/CARRY"), Is.EqualTo((want - 1) % 16 == 15 ? "L" : "H"), "carry while UP is low at " + ((want - 1) % 16));
                Assert.That(s.Output("/BORROW"), Is.EqualTo("H"), "no borrow counting up");
                s.Set("UP", true);
                Settle(s);
                Assert.That(Count193(s), Is.EqualTo(want % 16), "count up");
                Assert.That(s.Output("/CARRY"), Is.EqualTo("H"), "carry ends with the pulse");
            }
            for (int want = 0; want >= -3; want--)
            {
                s.Set("DOWN", false);
                Settle(s);
                int now = (want + 1 + 16) % 16;
                Assert.That(s.Output("/BORROW"), Is.EqualTo(now == 0 ? "L" : "H"), "borrow while DOWN is low at " + now);
                s.Set("DOWN", true);
                Settle(s);
                Assert.That(Count193(s), Is.EqualTo((want + 16) % 16), "count down");
            }
            s.Set("CLEAR", true);
            s.Set("/LOAD", false);
            Set193Data(s, 9);
            Settle(s);
            Assert.That(Count193(s), Is.EqualTo(0), "clear wins over load");
        }

        [Test]
        public void The74164_GivesTheDatasheetsFunctionTable()
        {
            // 7-206 (PDF page 205), TI 1976: CLEAR L -> all L; clock L -> hold; rising clock shifts one place with
            // QA = A AND B (H H -> H, either L -> L)
            ChipStepper s = new(Chip("74164"));
            s.Set("CLOCK", false);
            s.Set("/CLEAR", false);
            Settle(s);
            Assert.That(Shift164(s), Is.EqualTo(0), "clear");
            s.Set("/CLEAR", true);
            int[] a = { 1, 1, 0, 1, 1, 0, 1, 1, 1, 0 };
            int[] b = { 1, 0, 1, 1, 1, 0, 1, 1, 0, 1 };
            int reg = 0;
            for (int n = 0; n < a.Length; n++)
            {
                s.Set("A", a[n] == 1);
                s.Set("B", b[n] == 1);
                Settle(s);
                Assert.That(Shift164(s), Is.EqualTo(reg), "clock low holds");
                s.Set("CLOCK", true);
                Settle(s);
                reg = ((reg << 1) | (a[n] & b[n])) & 255;
                Assert.That(Shift164(s), Is.EqualTo(reg), "shift " + n);
                s.Set("CLOCK", false);
            }
            s.Set("/CLEAR", false);
            Settle(s);
            Assert.That(Shift164(s), Is.EqualTo(0), "clear with data in the register");
        }

        [Test]
        public void The74195_GivesTheDatasheetsFunctionTable()
        {
            // 7-324 (PDF page 323), TI 1976: CLEAR L -> L L L L, QD-bar H; SHIFT/LOAD L, rising clock -> a b c d;
            // clock L -> hold; SHIFT/LOAD H, rising clock: QB QC QD take QA QB QC and QA takes J K-bar as a J-K
            // flip-flop: L H keeps QA, L L -> L, H H -> H, H L toggles
            ChipStepper s = new(Chip("74195"));
            s.Set("CLOCK", false);
            s.Set("/CLEAR", false);
            Settle(s);
            Assert.That(Reg195(s), Is.EqualTo("LLLLH"), "clear");
            s.Set("/CLEAR", true);
            for (int v = 0; v < 16; v++)
            {
                Load195(s, v);
                Assert.That(Reg195(s), Is.EqualTo(Bits195(v)), "load " + v);
                s.Set("CLOCK", false);
                Settle(s);
                Assert.That(Reg195(s), Is.EqualTo(Bits195(v)), "clock low holds");
                for (int jk = 0; jk < 4; jk++)
                {
                    Load195(s, v);
                    bool j = (jk & 2) != 0, kBar = (jk & 1) != 0;
                    s.Set("/SHIFT/LOAD", true);
                    s.Set("J", j);
                    s.Set("/K", kBar);
                    s.Set("CLOCK", false);
                    Settle(s);
                    s.Set("CLOCK", true);
                    Settle(s);
                    int qa = v & 1;
                    int newQa = !j && kBar ? qa : !j && !kBar ? 0 : j && kBar ? 1 : 1 - qa;
                    int want = ((v << 1) & 14) | newQa;
                    Assert.That(Reg195(s), Is.EqualTo(Bits195(want)), "shift from " + v + ", J " + j + ", K-bar " + kBar);
                }
            }
            s.Set("/CLEAR", false);
            Settle(s);
            Assert.That(Reg195(s), Is.EqualTo("LLLLH"), "clear with data in the register");
        }

        [Test]
        public void The7490_CountsAndResetsAsTheDatasheetsTables()
        {
            // 7-73 (PDF page 72), TI 1976. Reset/count table: R0(1) R0(2) H H with either R9 low -> L L L L;
            // R9(1) R9(2) H H -> H L L H (nine) whatever R0; otherwise count. BCD sequence (note A: QA wired to
            // input B, pulses on A): 0 to 9 and round. Bi-quinary sequence (note B: QD wired to input A, pulses on
            // B): QA QD QC QB = 0000, 0001, 0010, 0011, 0100, 1000, 1001, 1010, 1011, 1100
            ChipStepper s = new(Chip("7490"));
            Step90(s, "A", "B", "QA", true, true, true, false, false);
            Assert.That(Count90(s), Is.EqualTo("LLLL"), "R0 H H, R9 L X");
            Step90(s, "A", "B", "QA", true, true, true, false, true);
            Assert.That(Count90(s), Is.EqualTo("LLLL"), "R0 H H, R9 L H");
            Step90(s, "A", "B", "QA", true, true, true, true, true);
            Assert.That(Count90(s), Is.EqualTo("HLLH"), "R0 H H, R9 H H: nine");
            Step90(s, "A", "B", "QA", true, false, false, true, true);
            Assert.That(Count90(s), Is.EqualTo("HLLH"), "R9 H H alone: nine");
            Step90(s, "A", "B", "QA", true, true, true, false, false);
            for (int r = 0; r < 4; r++)
            {
                // the four count rows: one input of each pair low
                bool r01 = r != 0 && r != 2, r02 = r == 0 || r == 2, r91 = r == 1, r92 = r == 3;
                Step90(s, "A", "B", "QA", true, true, true, false, false);
                for (int n = 1; n <= 12; n++)
                {
                    Step90(s, "A", "B", "QA", false, r01, r02, r91, r92);
                    Step90(s, "A", "B", "QA", true, r01, r02, r91, r92);
                    int v = n % 10;
                    string want = ((v & 8) != 0 ? "H" : "L") + ((v & 4) != 0 ? "H" : "L") + ((v & 2) != 0 ? "H" : "L") + ((v & 1) != 0 ? "H" : "L");
                    Assert.That(Count90(s), Is.EqualTo(want), "BCD count " + v + ", reset row " + r);
                }
            }
            string[] quinary = { "LLLL", "LLLH", "LLHL", "LLHH", "LHLL", "HLLL", "HLLH", "HLHL", "HLHH", "HHLL" };
            s = new(Chip("7490"));
            Step90(s, "B", "A", "QD", true, true, true, false, false);
            for (int n = 1; n <= 12; n++)
            {
                Step90(s, "B", "A", "QD", false, false, false, false, false);
                Step90(s, "B", "A", "QD", true, false, false, false, false);
                string got = s.Output("QA") + s.Output("QD") + s.Output("QC") + s.Output("QB");
                Assert.That(got, Is.EqualTo(quinary[n % 10]), "bi-quinary count " + (n % 10));
            }
        }

        [Test]
        public void The7472_GivesTheDatasheetsFunctionTable()
        {
            // 5-22 (PDF page 22), TI 1976: J = J1 J2 J3, K = K1 K2 K3; preset low -> Q H, clear low -> Q L, both low
            // -> Q and Q-bar H; on a clock pulse J K = L L holds, H L sets, L H clears, H H toggles
            ChipStepper s = new(Chip("7472"));
            s.Set("CK", false);
            s.Set("/PR", true);
            s.Set("/CLR", false);
            Settle(s);
            Assert.That(s.Output("Q") + s.Output("/Q"), Is.EqualTo("LH"), "clear");
            s.Set("/PR", false);
            s.Set("/CLR", true);
            Settle(s);
            Assert.That(s.Output("Q") + s.Output("/Q"), Is.EqualTo("HL"), "preset");
            s.Set("/CLR", false);
            Settle(s);
            Assert.That(s.Output("Q") + s.Output("/Q"), Is.EqualTo("HH"), "preset and clear both low");
            s.Set("/PR", true);
            for (int start = 0; start < 2; start++)
            {
                for (int v = 0; v < 64; v++)
                {
                    s.Set("/CLR", false);
                    Settle(s);
                    s.Set("/CLR", true);
                    if (start == 1)
                    {
                        s.Set("/PR", false);
                        Settle(s);
                        s.Set("/PR", true);
                    }
                    bool j = true, k = true;
                    for (int i = 0; i < 3; i++)
                    {
                        bool jb = ((v >> i) & 1) != 0, kb = ((v >> (i + 3)) & 1) != 0;
                        s.Set("J" + (i + 1), jb);
                        s.Set("K" + (i + 1), kb);
                        j &= jb;
                        k &= kb;
                    }
                    s.Set("CK", true);
                    Settle(s);
                    Assert.That(s.Output("Q"), Is.EqualTo(start == 1 ? "H" : "L"), "nothing changes while the clock is high");
                    s.Set("CK", false);
                    Settle(s);
                    bool want = j && k ? start == 0 : j ? true : k ? false : start == 1;
                    Assert.That(s.Output("Q") + s.Output("/Q"), Is.EqualTo(want ? "HL" : "LH"), "Q0 " + start + ", J1-3 K1-3 " + v);
                }
            }
        }

        [Test]
        public void The74154_DecodesAsTheDatasheetSays()
        {
            // 7-171 (PDF page 170), TI 1972: one of sixteen outputs low "when both the strobe inputs, G1 and G2, are
            // low"; "when either strobe input is high, all outputs are high"
            ChipStepper s = new(Chip("74154"));
            for (int g = 0; g < 4; g++)
            {
                for (int n = 0; n < 16; n++)
                {
                    s.Set("/G1", (g & 1) != 0);
                    s.Set("/G2", (g & 2) != 0);
                    s.Set("A", (n & 1) != 0);
                    s.Set("B", (n & 2) != 0);
                    s.Set("C", (n & 4) != 0);
                    s.Set("D", (n & 8) != 0);
                    for (int o = 0; o < 16; o++)
                        Assert.That(s.Output("/" + o), Is.EqualTo(g == 0 && o == n ? "L" : "H"), "G1 G2 " + g + ", input " + n + ", output " + o);
                }
            }
        }

        [Test]
        public void The74LS139_GivesTheDatasheetsFunctionTable()
        {
            // 7-135 (PDF page 134), TI 1976, each decoder: G H -> Y0-Y3 all H; G L with B A = n -> Yn L, the rest H
            ChipStepper s = new(Chip("74LS139"));
            for (int h = 1; h <= 2; h++)
            {
                for (int g = 0; g < 2; g++)
                {
                    for (int n = 0; n < 4; n++)
                    {
                        s.Set("/" + h + "G", g == 1);
                        s.Set(h + "A", (n & 1) != 0);
                        s.Set(h + "B", (n & 2) != 0);
                        for (int o = 0; o < 4; o++)
                            Assert.That(s.Output("/" + h + "Y" + o), Is.EqualTo(g == 0 && o == n ? "L" : "H"), "decoder " + h + ", G " + g + ", input " + n + ", Y" + o);
                    }
                }
            }
        }

        [Test]
        public void The74148_GivesTheDatasheetsFunctionTable()
        {
            // 7-151 (PDF page 150), TI 1976: EI H -> A2 A1 A0 GS EO all H; EI L with no input low -> H H H, GS H,
            // EO L; otherwise the highest-numbered low input n wins: A2 A1 A0 = n inverted, GS L, EO H.
            // All 256 input patterns, with EI low and high
            ChipStepper s = new(Chip("74148"));
            for (int ei = 0; ei < 2; ei++)
            {
                for (int v = 0; v < 256; v++)
                {
                    s.Set("/EI", ei == 1);
                    int top = -1;
                    for (int i = 0; i < 8; i++)
                    {
                        bool low = ((v >> i) & 1) != 0;
                        s.Set("/" + i, !low);
                        if (low)
                            top = i;
                    }
                    string want = ei == 1 ? "HHHHH" : top < 0 ? "HHHHL"
                        : ((top & 4) != 0 ? "L" : "H") + ((top & 2) != 0 ? "L" : "H") + ((top & 1) != 0 ? "L" : "H") + "LH";
                    string got = s.Output("/A2") + s.Output("/A1") + s.Output("/A0") + s.Output("/GS") + s.Output("/EO");
                    Assert.That(got, Is.EqualTo(want), "EI " + ei + ", inputs low " + v);
                }
            }
        }

        [TestCase("7495")]
        [TestCase("74LS95B")]
        public void The7495_GivesTheDatasheetsFunctionTable(string id)
        {
            // 7-89 (PDF page 88), TI 1976, the '95A/'LS95B table: MODE H, clock 2 falling -> load a b c d; MODE L,
            // clock 1 falling -> shift right, QA = SERIAL; a clock held high, or a mode change with both clocks low,
            // or a rising clock -> no change. (Shift left is the load with QB-QD wired back to A-C: not a mode of
            // its own.)
            ChipStepper s = new(Chip(id));
            s.Set("CK1", false);
            s.Set("CK2", false);
            s.Set("MODE", true);
            Set95Data(s, 9);
            Settle(s);
            s.Set("CK2", true);
            Settle(s);
            s.Set("CK2", false);
            Settle(s);
            Assert.That(Reg95(s), Is.EqualTo(Bits95(9)), "MODE H, clock 2 falling loads");
            Set95Data(s, 6);
            s.Set("CK2", true);
            Settle(s);
            Assert.That(Reg95(s), Is.EqualTo(Bits95(9)), "MODE H, clock 2 rising: no change");
            s.Set("CK2", false);
            Settle(s);
            Assert.That(Reg95(s), Is.EqualTo(Bits95(6)), "MODE H, clock 2 falling loads again");
            Set95Data(s, 9);
            s.Set("CK2", true);
            Settle(s);
            s.Set("CK2", false);
            Settle(s);
            Set95Data(s, 6);
            s.Set("CK1", true);
            Settle(s);
            s.Set("CK1", false);
            Settle(s);
            Assert.That(Reg95(s), Is.EqualTo(Bits95(9)), "MODE H: clock 1 does nothing");
            s.Set("MODE", false);
            Settle(s);
            Assert.That(Reg95(s), Is.EqualTo(Bits95(9)), "mode change with both clocks low");
            int reg = 9;
            int[] ser = { 1, 0, 0, 1, 1 };
            for (int n = 0; n < ser.Length; n++)
            {
                s.Set("SER", ser[n] == 1);
                s.Set("CK2", true);
                Settle(s);
                s.Set("CK2", false);
                Settle(s);
                Assert.That(Reg95(s), Is.EqualTo(Bits95(reg)), "MODE L: clock 2 does nothing");
                s.Set("CK1", true);
                Settle(s);
                Assert.That(Reg95(s), Is.EqualTo(Bits95(reg)), "clock 1 rising: no change");
                s.Set("CK1", false);
                Settle(s);
                reg = (ser[n] << 3) | (reg >> 1);
                Assert.That(Reg95(s), Is.EqualTo(Bits95(reg)), "shift right " + n);
            }
            s.Set("MODE", true);
            Settle(s);
            Assert.That(Reg95(s), Is.EqualTo(Bits95(reg)), "mode back high with both clocks low");
        }

        [Test]
        public void The7496_GivesTheDatasheetsFunctionTable()
        {
            // 7-95 (PDF page 94), TI 1976: CLEAR L with PRESET ENABLE L, or with all presets L -> all L; CLEAR H,
            // PRESET ENABLE H: each preset input that is H sets its stage H, an L leaves it; clock L -> hold; rising
            // clock with PRESET ENABLE L shifts, QA = SERIAL
            ChipStepper s = new(Chip("7496"));
            string pins = "ABCDE";
            s.Set("CLOCK", false);
            s.Set("PE", false);
            s.Set("CLEAR", false);
            Settle(s);
            Assert.That(Reg96(s), Is.EqualTo("LLLLL"), "CLEAR L, PRESET ENABLE L");
            s.Set("PE", true);
            for (int i = 0; i < 5; i++)
                s.Set(pins.Substring(i, 1), false);
            Settle(s);
            Assert.That(Reg96(s), Is.EqualTo("LLLLL"), "CLEAR L, presets all L");
            s.Set("CLEAR", true);
            for (int i = 0; i < 5; i++)
                s.Set(pins.Substring(i, 1), true);
            Settle(s);
            Assert.That(Reg96(s), Is.EqualTo("HHHHH"), "preset H H H H H");
            for (int i = 0; i < 5; i++)
                s.Set(pins.Substring(i, 1), false);
            Settle(s);
            Assert.That(Reg96(s), Is.EqualTo("HHHHH"), "presets L: no change");
            s.Set("PE", false);
            s.Set("CLEAR", false);
            Settle(s);
            s.Set("CLEAR", true);
            s.Set("PE", true);
            s.Set("A", true);
            s.Set("C", true);
            s.Set("E", true);
            Settle(s);
            Assert.That(Reg96(s), Is.EqualTo("HLHLH"), "preset H L H L H after a clear");
            s.Set("PE", false);
            Settle(s);
            string reg = "HLHLH";
            int[] ser = { 0, 1, 1, 0, 0, 1 };
            for (int n = 0; n < ser.Length; n++)
            {
                s.Set("SER", ser[n] == 1);
                Settle(s);
                Assert.That(Reg96(s), Is.EqualTo(reg), "clock low holds");
                s.Set("CLOCK", true);
                Settle(s);
                reg = (ser[n] == 1 ? "H" : "L") + reg.Substring(0, 4);
                Assert.That(Reg96(s), Is.EqualTo(reg), "shift " + n);
                s.Set("CLOCK", false);
            }
        }

        [Test]
        public void The74198_GivesTheDatasheetsFunctionTable()
        {
            // 7-338 (PDF page 337), TI 1976, the '198 table: CLEAR L -> all L; clock L -> hold; rising clock with
            // S1 S0 = H H loads a..h, L H shifts right (QA = right serial), H L shifts left (QH = left serial),
            // L L holds
            ChipStepper s = new(Chip("74198"));
            string q = "ABCDEFGH";
            s.Set("CLOCK", false);
            s.Set("/CLEAR", false);
            Settle(s);
            Assert.That(Reg198(s), Is.EqualTo("LLLLLLLL"), "clear");
            s.Set("/CLEAR", true);
            string reg = "HLLHLHHL";
            for (int i = 0; i < 8; i++)
                s.Set(q.Substring(i, 1), reg[i] == 'H');
            Clock198(s, true, true);
            Assert.That(Reg198(s), Is.EqualTo(reg), "load");
            int[] right = { 1, 0, 1 };
            for (int n = 0; n < right.Length; n++)
            {
                s.Set("SR SER", right[n] == 1);
                Clock198(s, false, true);
                reg = (right[n] == 1 ? "H" : "L") + reg.Substring(0, 7);
                Assert.That(Reg198(s), Is.EqualTo(reg), "shift right " + n);
            }
            int[] left = { 0, 1, 1, 0 };
            for (int n = 0; n < left.Length; n++)
            {
                s.Set("SL SER", left[n] == 1);
                Clock198(s, true, false);
                reg = reg.Substring(1, 7) + (left[n] == 1 ? "H" : "L");
                Assert.That(Reg198(s), Is.EqualTo(reg), "shift left " + n);
            }
            Clock198(s, false, false);
            Assert.That(Reg198(s), Is.EqualTo(reg), "S1 S0 L L: clock inhibited");
            s.Set("S1", true);
            s.Set("S0", true);
            Settle(s);
            Assert.That(Reg198(s), Is.EqualTo(reg), "clock low holds");
            s.Set("/CLEAR", false);
            Settle(s);
            Assert.That(Reg198(s), Is.EqualTo("LLLLLLLL"), "clear with data in the register");
        }

        // TI 1976 section 5, AND-OR-INVERT gates, every input pattern: '51 Y = NOT(AB + CD) (5-16), '53 Y = NOT(AB +
        // CD + EF + GH + X) with X the expander input (5-17), '64 Y = NOT(ABCD + EF + GHI + JK) (5-20). The groups
        // are written as pin names joined by '+' between terms
        [TestCase("74S51", "1A 1B+1C 1D", "1Y")]
        [TestCase("74S51", "2A 2B+2C 2D", "2Y")]
        [TestCase("7453", "A B+C D+E F+G H+X", "Y")]
        [TestCase("74S64", "A B C D+E F+G H I+J K", "Y")]
        public void TheAndOrInvert_IsTheDatasheetsPositiveLogic(string id, string terms, string output)
        {
            ChipStepper s = new(Chip(id));
            string[] groups = terms.Split('+');
            int count = 0;
            for (int g = 0; g < groups.Length; g++)
                count += groups[g].Split(' ').Length;
            string[] pins = new string[count];
            int[] group = new int[count];
            int k = 0;
            for (int g = 0; g < groups.Length; g++)
            {
                string[] p = groups[g].Split(' ');
                for (int i = 0; i < p.Length; i++)
                {
                    pins[k] = p[i];
                    group[k] = g;
                    k++;
                }
            }
            for (int v = 0; v < (1 << count); v++)
            {
                bool any = false;
                for (int g = 0; g < groups.Length; g++)
                {
                    bool all = true;
                    for (int i = 0; i < count; i++)
                    {
                        if (group[i] == g && ((v >> i) & 1) == 0)
                            all = false;
                    }
                    any |= all;
                }
                for (int i = 0; i < count; i++)
                    s.Set(pins[i], ((v >> i) & 1) != 0);
                Assert.That(s.Output(output), Is.EqualTo(any ? "L" : "H"), id + " " + output + ", inputs " + v);
            }
        }

        [Test]
        public void The74S280_GivesTheDatasheetsFunctionTable()
        {
            // 7-406 (PDF page 405), TI 1976: an even number of inputs A-I high -> SUM EVEN H, SUM ODD L; an odd
            // number -> SUM EVEN L, SUM ODD H. All 512 patterns
            ChipStepper s = new(Chip("74S280"));
            string pins = "ABCDEFGHI";
            for (int v = 0; v < 512; v++)
            {
                int high = 0;
                for (int i = 0; i < 9; i++)
                {
                    bool on = ((v >> i) & 1) != 0;
                    s.Set(pins.Substring(i, 1), on);
                    if (on)
                        high++;
                }
                bool even = high % 2 == 0;
                Assert.That(s.Output("SUM EVEN") + s.Output("SUM ODD"), Is.EqualTo(even ? "HL" : "LH"), "inputs " + v);
            }
        }

        [Test]
        public void The74279_GivesTheDatasheetsFunctionTable()
        {
            // 5-60 (05.pdf PDF page 60), TI 1976: S-bar R-bar = H H -> Q0, L H -> H, H L -> L, L L -> H (not stable);
            // for the latches with two S-bar inputs S-bar is H only when both are H
            ChipStepper s = new(Chip("74279"));
            string[][] sets = { new[] { "/1S1", "/1S2" }, new[] { "/2S" }, new[] { "/3S1", "/3S2" }, new[] { "/4S" } };
            for (int l = 0; l < 4; l++)
            {
                string r = "/" + (l + 1) + "R", q = (l + 1) + "Q";
                string[] sp = sets[l];
                for (int pat = 0; pat < (1 << sp.Length); pat++)
                {
                    bool sLow = pat != (1 << sp.Length) - 1;
                    // from Q = L: set, hold, reset, hold, both low
                    SetS279(s, sp, (1 << sp.Length) - 1);
                    s.Set(r, false);
                    Settle(s);
                    s.Set(r, true);
                    Settle(s);
                    Assert.That(s.Output(q), Is.EqualTo("L"), "latch " + (l + 1) + " reset, then H H holds L");
                    SetS279(s, sp, pat);
                    Settle(s);
                    Assert.That(s.Output(q), Is.EqualTo(sLow ? "H" : "L"), "latch " + (l + 1) + ", S-bar inputs " + pat + ", R-bar H");
                    SetS279(s, sp, (1 << sp.Length) - 1);
                    Settle(s);
                    Assert.That(s.Output(q), Is.EqualTo(sLow ? "H" : "L"), "latch " + (l + 1) + " H H holds");
                    SetS279(s, sp, pat);
                    s.Set(r, false);
                    Settle(s);
                    Assert.That(s.Output(q), Is.EqualTo(sLow ? "H" : "L"), "latch " + (l + 1) + ", S-bar inputs " + pat + ", R-bar L");
                    s.Set(r, true);
                    SetS279(s, sp, (1 << sp.Length) - 1);
                    Settle(s);
                }
            }
        }

        [Test]
        public void The74LS273_GivesTheDatasheetsFunctionTable()
        {
            // TI SDLS090 function table, each flip-flop: CLEAR L -> Q L; CLEAR H, rising CLOCK, D H -> H, D L -> L;
            // CLEAR H, CLOCK L -> Q0. All eight flip-flops share CLOCK and CLEAR
            ChipStepper s = new(Chip("74LS273"));
            s.Set("CLK", false);
            s.Set("/CLR", false);
            Settle(s);
            for (int i = 1; i <= 8; i++)
                Assert.That(s.Output(i + "Q"), Is.EqualTo("L"), "clear, " + i + "Q");
            s.Set("/CLR", true);
            int[] words = { 0xA5, 0x3C, 0xFF, 0x00 };
            for (int w = 0; w < words.Length; w++)
            {
                for (int i = 1; i <= 8; i++)
                    s.Set(i + "D", ((words[w] >> (i - 1)) & 1) != 0);
                s.Set("CLK", true);
                Settle(s);
                for (int i = 1; i <= 8; i++)
                    Assert.That(s.Output(i + "Q"), Is.EqualTo(((words[w] >> (i - 1)) & 1) != 0 ? "H" : "L"), "rising clock, " + i + "Q, word " + w);
                for (int i = 1; i <= 8; i++)
                    s.Set(i + "D", ((words[w] >> (i - 1)) & 1) == 0);
                s.Set("CLK", false);
                Settle(s);
                for (int i = 1; i <= 8; i++)
                    Assert.That(s.Output(i + "Q"), Is.EqualTo(((words[w] >> (i - 1)) & 1) != 0 ? "H" : "L"), "clock low holds, " + i + "Q");
            }
            s.Set("/CLR", false);
            Settle(s);
            for (int i = 1; i <= 8; i++)
                Assert.That(s.Output(i + "Q"), Is.EqualTo("L"), "clear with data, " + i + "Q");
        }

        [Test]
        public void The74298_GivesTheDatasheetsFunctionTable()
        {
            // 7-432 (PDF page 431): WORD SELECT L, CLOCK falling -> a1 b1 c1 d1; H, falling -> a2 b2 c2 d2;
            // CLOCK H -> QA0..QD0 (inputs and word select may change)
            ChipStepper s = new(Chip("74298"));
            string[] q = { "QA", "QB", "QC", "QD" };
            string[] w1 = { "A1", "B1", "C1", "D1" };
            string[] w2 = { "A2", "B2", "C2", "D2" };
            int[] words1 = { 0x5, 0xC, 0x0, 0xF };
            int[] words2 = { 0xA, 0x3, 0xF, 0x0 };
            s.Set("CLOCK", true);
            Settle(s);
            for (int n = 0; n < words1.Length; n++)
            {
                for (int sel = 0; sel < 2; sel++)
                {
                    for (int i = 0; i < 4; i++)
                    {
                        s.Set(w1[i], ((words1[n] >> i) & 1) != 0);
                        s.Set(w2[i], ((words2[n] >> i) & 1) != 0);
                    }
                    s.Set("WORD SELECT", sel == 1);
                    s.Set("CLOCK", false);
                    Settle(s);
                    int want = sel == 1 ? words2[n] : words1[n];
                    for (int i = 0; i < 4; i++)
                        Assert.That(s.Output(q[i]), Is.EqualTo(((want >> i) & 1) != 0 ? "H" : "L"), "falling clock, word " + (sel + 1) + ", " + q[i]);
                    s.Set("CLOCK", true);
                    Settle(s);
                    // clock high: the other word and the select may change, Q holds
                    s.Set("WORD SELECT", sel == 0);
                    for (int i = 0; i < 4; i++)
                    {
                        s.Set(w1[i], ((words1[n] >> i) & 1) == 0);
                        s.Set(w2[i], ((words2[n] >> i) & 1) == 0);
                    }
                    Settle(s);
                    for (int i = 0; i < 4; i++)
                        Assert.That(s.Output(q[i]), Is.EqualTo(((want >> i) & 1) != 0 ? "H" : "L"), "clock high holds, " + q[i]);
                }
            }
        }

        [Test]
        public void The7494_GivesTheDatasheetsFunctionTables()
        {
            // 7-86 (PDF page 85). Preset table: internal preset of a bit is active when (PE1 AND P1) OR (PE2 AND P2).
            // Register table, internal outputs QA..QC are the stored bits, QD the only pin:
            //  presets inactive, CLEAR H -> L L L L; all presets active, CLEAR L -> H H H H;
            //  presets H L H H (B active), CLEAR L, CLOCK L -> QA0 H QC0 QD0;
            //  presets L H L H (A, C active), CLEAR L, CLOCK L -> H QB0 H QD0;
            //  presets inactive, CLEAR L, rising clock -> SERIAL, QAn, QBn, QCn
            ChipStepper s = new(Chip("7494"));
            string[] bits = { "FA", "FB", "FC", "FD" };
            string[] p1 = { "P1A", "P1B", "P1C", "P1D" };
            string[] p2 = { "P2A", "P2B", "P2C", "P2D" };
            for (int i = 0; i < 4; i++)
            {
                s.Set(p1[i], false);
                s.Set(p2[i], false);
            }
            s.Set("PE1", false);
            s.Set("PE2", false);
            s.Set("SER", false);
            s.Set("CLOCK", false);
            s.Set("CLEAR", true);
            Settle(s);
            for (int i = 0; i < 4; i++)
                Assert.That(s.Stored(bits[i]), Is.EqualTo(0), "clear, " + bits[i]);
            Assert.That(s.Output("QD"), Is.EqualTo("L"), "clear, QD");
            s.Set("CLEAR", false);
            Settle(s);
            // the preset table: each of its four "active" rows sets bit A (P1A by PE1, P2A by PE2)
            bool[][] presetRows =
            {
                new[] { true, true, false, false },  // PE1 H, P1A H
                new[] { false, false, true, true },  // PE2 H, P2A H
            };
            for (int r = 0; r < presetRows.Length; r++)
            {
                s.Set("CLEAR", true);
                Settle(s);
                s.Set("CLEAR", false);
                s.Set("PE1", presetRows[r][0]);
                s.Set("P1A", presetRows[r][1]);
                s.Set("PE2", presetRows[r][2]);
                s.Set("P2A", presetRows[r][3]);
                Settle(s);
                Assert.That(s.Stored("FA"), Is.EqualTo(1), "preset row " + r + ": A set");
                Assert.That(s.Stored("FB"), Is.EqualTo(0), "preset row " + r + ": B untouched");
                s.Set("PE1", false);
                s.Set("PE2", false);
                s.Set("P1A", false);
                s.Set("P2A", false);
                Settle(s);
            }
            // an inactive preset (PE high, P low; PE low, P high) does nothing: the four "inactive" rows
            s.Set("CLEAR", true);
            Settle(s);
            s.Set("CLEAR", false);
            s.Set("PE1", true);
            s.Set("P2A", true);
            Settle(s);
            Assert.That(s.Stored("FA"), Is.EqualTo(0), "inactive presets leave A");
            s.Set("PE1", false);
            s.Set("P2A", false);
            Settle(s);
            // all presets active -> H H H H
            s.Set("PE1", true);
            for (int i = 0; i < 4; i++)
                s.Set(p1[i], true);
            Settle(s);
            for (int i = 0; i < 4; i++)
                Assert.That(s.Stored(bits[i]), Is.EqualTo(1), "all presets, " + bits[i]);
            Assert.That(s.Output("QD"), Is.EqualTo("H"), "all presets, QD");
            for (int i = 0; i < 4; i++)
                s.Set(p1[i], false);
            s.Set("PE1", false);
            s.Set("CLEAR", true);
            Settle(s);
            s.Set("CLEAR", false);
            Settle(s);
            // B active only -> QA0 H QC0 QD0
            s.Set("PE1", true);
            s.Set("P1B", true);
            Settle(s);
            int[] want = { 0, 1, 0, 0 };
            for (int i = 0; i < 4; i++)
                Assert.That(s.Stored(bits[i]), Is.EqualTo(want[i]), "B preset, " + bits[i]);
            s.Set("P1B", false);
            // A and C active -> H QB0 H QD0
            s.Set("P1A", true);
            s.Set("P1C", true);
            Settle(s);
            want = new[] { 1, 1, 1, 0 };
            for (int i = 0; i < 4; i++)
                Assert.That(s.Stored(bits[i]), Is.EqualTo(want[i]), "A and C preset, " + bits[i]);
            s.Set("P1A", false);
            s.Set("P1C", false);
            s.Set("PE1", false);
            Settle(s);
            // shift: register 1 1 1 0; serial H, L, L, H, H
            int reg = 0x7; // bit 0 = A
            bool[] ser = { true, false, false, true, true };
            for (int n = 0; n < ser.Length; n++)
            {
                s.Set("SER", ser[n]);
                s.Set("CLOCK", true);
                Settle(s);
                reg = ((reg << 1) & 0xE) | (ser[n] ? 1 : 0);
                for (int i = 0; i < 4; i++)
                    Assert.That(s.Stored(bits[i]), Is.EqualTo((reg >> i) & 1), "shift " + n + ", " + bits[i]);
                Assert.That(s.Output("QD"), Is.EqualTo(((reg >> 3) & 1) != 0 ? "H" : "L"), "shift " + n + ", QD");
                s.Set("SER", !ser[n]);
                s.Set("CLOCK", false);
                Settle(s);
                for (int i = 0; i < 4; i++)
                    Assert.That(s.Stored(bits[i]), Is.EqualTo((reg >> i) & 1), "clock low holds, " + bits[i]);
            }
        }

        [Test]
        public void The74199_GivesTheDatasheetsFunctionTable()
        {
            // 7-339 (PDF page 338): CLEAR L -> all L; CLOCK L -> hold; SHIFT/LOAD L, rising clock -> a..h;
            // SHIFT/LOAD H, rising clock: J K-bar = L H -> QA0, L L -> L, H H -> H, H L -> NOT QA0, others QAn..QGn;
            // CLOCK INHIBIT H, rising clock -> hold. The two clock inputs are interchangeable (description)
            ChipStepper s = new(Chip("74199"));
            string[] d = { "A", "B", "C", "D", "E", "F", "G", "H" };
            s.Set("CLOCK", false);
            s.Set("CLOCK INHIBIT", false);
            s.Set("J", false);
            s.Set("/K", true);
            s.Set("/SHIFT/LOAD", true);
            s.Set("/CLEAR", false);
            Settle(s);
            Assert.That(Reg199(s), Is.EqualTo(0), "clear");
            s.Set("/CLEAR", true);
            // load
            int reg = 0xA5;
            for (int i = 0; i < 8; i++)
                s.Set(d[i], ((reg >> i) & 1) != 0);
            s.Set("/SHIFT/LOAD", false);
            Settle(s);
            Assert.That(Reg199(s), Is.EqualTo(0), "clock low holds");
            Clock199(s, "CLOCK");
            Assert.That(Reg199(s), Is.EqualTo(reg), "load");
            s.Set("/SHIFT/LOAD", true);
            // shift rows in table order: J K-bar = L H, L L, H H, H L, H L
            bool[] j = { false, false, true, true, true };
            bool[] k = { true, false, true, false, false };
            for (int n = 0; n < j.Length; n++)
            {
                s.Set("J", j[n]);
                s.Set("/K", k[n]);
                int a0 = reg & 1;
                int first = !j[n] && k[n] ? a0 : !j[n] && !k[n] ? 0 : j[n] && k[n] ? 1 : 1 - a0;
                reg = ((reg << 1) & 0xFE) | first;
                Clock199(s, "CLOCK");
                Assert.That(Reg199(s), Is.EqualTo(reg), "shift row " + n);
            }
            // CLOCK INHIBIT H: a clock edge does nothing. The description: change CLOCK INHIBIT to high only while
            // the clock input is high (else the inhibit's own rise is the clock edge)
            s.Set("CLOCK", true);
            Settle(s);
            reg = ((reg << 1) & 0xFE) | (1 - (reg & 1));
            Assert.That(Reg199(s), Is.EqualTo(reg), "the clock's rise before the inhibit shifts once more");
            s.Set("CLOCK INHIBIT", true);
            Settle(s);
            s.Set("CLOCK", false);
            Settle(s);
            Clock199(s, "CLOCK");
            Assert.That(Reg199(s), Is.EqualTo(reg), "clock inhibited");
            // the inputs swapped: CLOCK held low, CLOCK INHIBIT clocks
            s.Set("CLOCK", true);
            Settle(s);
            s.Set("CLOCK INHIBIT", false);
            Settle(s);
            s.Set("CLOCK", false);
            Settle(s);
            s.Set("J", true);
            s.Set("/K", true);
            reg = ((reg << 1) & 0xFE) | 1;
            Clock199(s, "CLOCK INHIBIT");
            Assert.That(Reg199(s), Is.EqualTo(reg), "clock inhibit used as the clock");
            s.Set("/CLEAR", false);
            Settle(s);
            Assert.That(Reg199(s), Is.EqualTo(0), "clear wins");
        }

        [Test]
        public void The74120_GivesTheDatasheetsFunctionTable()
        {
            // 7-118 (PDF page 117), with M low (the clock driver passes a train of pulses, Figures 2-4):
            // S1 L -> pass; S2 L -> pass; R L with S1 S2 H -> inhibit; S1 or S2 falling with R H -> start;
            // R falling with S1 S2 H -> stop; all H -> the operation started by the last falling edge continues.
            // Controls change while C is low ("the clock input is latch-controlled": a started pulse is never clipped)
            ChipStepper s = new(Chip("74120"));
            s.Set("1M", false);
            s.Set("1C", false);
            s.Set("1R", true);
            s.Set("1S1", false);
            s.Set("1S2", true);
            Settle(s);
            Pulse120(s, true, "S1 L: pass");
            s.Set("1S1", true);
            s.Set("1S2", false);
            Settle(s);
            Pulse120(s, true, "S2 L: pass");
            s.Set("1S2", true);
            Settle(s);
            Pulse120(s, true, "S2 rose, all H: the start by S1/S2 continues");
            s.Set("1R", false);
            Settle(s);
            Pulse120(s, false, "R falling with S1 S2 H: stop");
            Pulse120(s, false, "R L, S1 S2 H: inhibit");
            s.Set("1R", true);
            Settle(s);
            Pulse120(s, false, "all H after a stop: the stop continues");
            s.Set("1S1", false);
            Settle(s);
            s.Set("1S1", true);
            Settle(s);
            Pulse120(s, true, "S1 falling with R H: start, and it continues");
            Pulse120(s, true, "still passing");
            s.Set("1R", false);
            Settle(s);
            s.Set("1R", true);
            Settle(s);
            Pulse120(s, false, "R falling: stop");
            s.Set("1S2", false);
            Settle(s);
            s.Set("1S2", true);
            Settle(s);
            Pulse120(s, true, "S2 falling with R H: start");
        }

        [Test]
        public void The74118_GivesTheDatasheetsTruthTable()
        {
            // 7-99 (scan PDF page 425), TI 1984: S Reset -> Q (each latch): 0 X -> 1, 1 0 -> 0, 1 1 -> Store;
            // the reset is common to all six latches
            ChipStepper s = new(Chip("74118"));
            for (int r = 0; r < 2; r++)
            {
                Step118(s, set: false, reset: r == 1);
                Assert.That(s.Output("Q1"), Is.EqualTo("H"), "S 0, Reset " + r + ": Q 1");
                Assert.That(s.Output("Q2"), Is.EqualTo("L"), "the other latches are not set");
            }
            Step118(s, true, true);
            Assert.That(s.Output("Q1"), Is.EqualTo("H"), "S 1 Reset 1 stores the 1");
            Step118(s, true, false);
            Assert.That(s.Output("Q1"), Is.EqualTo("L"), "S 1 Reset 0: Q 0");
            Step118(s, true, true);
            Assert.That(s.Output("Q1"), Is.EqualTo("L"), "S 1 Reset 1 stores the 0");
        }

        [Test]
        public void A7474_RunsThroughClockPresetAndClear()
        {
            ChipStepper s = new(Chip("7474"));
            Assert.That(Q(s), Is.EqualTo("X X"), "nothing set yet: not known");
            Apply(s, true, false, false, false);
            Assert.That(Q(s), Is.EqualTo("L H"), "clear low: Q low at once");
            Apply(s, true, true, false, true);
            Assert.That(Q(s), Is.EqualTo("L H"), "clear back high, clock low: holds");
            Apply(s, true, true, true, true);
            Assert.That(Q(s), Is.EqualTo("H L"), "clock up with D high");
            Apply(s, true, true, true, false);
            Assert.That(Q(s), Is.EqualTo("H L"), "D changes while the clock stays high: no edge, holds");
            Apply(s, true, true, false, false);
            Assert.That(Q(s), Is.EqualTo("H L"), "clock down: holds");
            Apply(s, true, true, true, false);
            Assert.That(Q(s), Is.EqualTo("L H"), "clock up with D low");
            Apply(s, false, true, true, false);
            Assert.That(Q(s), Is.EqualTo("H L"), "preset low: Q high at once, whatever the clock");
            Apply(s, true, true, false, false);
            Apply(s, true, true, true, false);
            Assert.That(Q(s), Is.EqualTo("L H"), "preset released, clock up with D low");
            Apply(s, false, false, false, false);
            Assert.That(Q(s), Is.EqualTo("H H"), "preset and clear both low: both outputs high");
            Apply(s, true, true, false, false);
            Assert.That(Q(s), Is.EqualTo("X X"), "both released together: the datasheet says it is not stable");
            Assert.That(s.Output("2Q"), Is.EqualTo("X"), "the other flip-flop was never touched");
        }

        [Test]
        public void TheStepper_RefusesAOneShot()
        {
            Assert.Throws<NotSupportedException>(() => new ChipStepper(Chip("74121")));
        }

        // ---- step 5: the card ----

        [Test]
        public void The74153Card_HasTheTwoHalvesBox_WithTheSheetsNames()
        {
            SheetSession s = new(Sheet2A50, SymbolStyle.NorskData, CatalogFolder);
            PartInfo p = s.PartInfoOf("13C")!;
            ChipHowItWorks how = p.How!;
            Assert.That(how.Sentence, Does.StartWith("Dual 4-line-to-1-line data selector/multiplexer: 2 outputs from 12 inputs"));
            Assert.That(how.Groups, Has.Count.EqualTo(1));
            HowGroup g = how.Groups[0];
            Assert.That(g.Outputs, Is.EqualTo(new[] { "1Y", "2Y" }));
            Assert.That(g.Band, Is.EqualTo("select (both halves)"));
            Assert.That(g.Shared, Is.EqualTo(new[] { "B", "A" }));
            Assert.That(g.Sections[0].Title, Is.EqualTo("half 1"));
            Assert.That(g.Sections[0].Pins, Is.EqualTo(new[] { "/1G", "1C0", "1C1", "1C2", "1C3", "1Y" }));
            Assert.That(g.Sections[1].Pins, Is.EqualTo(new[] { "/2G", "2C0", "2C1", "2C2", "2C3", "2Y" }));
            // the sheet's own names: the select pins are on signals of this card
            Assert.That(p.PinSignals.ContainsKey("A"), Is.True);
            Assert.That(p.PinSignals.ContainsKey("B"), Is.True);
            Assert.That(g.Table.Rows[0].ToString(), Is.EqualTo("X X X X X X H : L"), "the output-enable row first");
        }

        [Test]
        public void The157Card_SharesSelectAndStrobe_OverFourSections()
        {
            ChipHowItWorks how = ChipHowItWorks.Of(Chip("74157"))!;
            HowGroup g = how.Groups[0];
            Assert.That(g.Outputs, Has.Count.EqualTo(4));
            Assert.That(g.Band, Is.EqualTo("select (all 4 sections)"));
            Assert.That(g.Shared, Is.EqualTo(new[] { "/STROBE", "SELECT" }));
        }

        [Test]
        public void The7474Card_HasClockAsyncAndOutputLines()
        {
            ChipHowItWorks how = ChipHowItWorks.Of(Chip("7474"))!;
            List<string> lines = new();
            for (int i = 0; i < how.Rows.Count; i++)
                lines.Add(how.Rows[i].Kind + ": " + how.Rows[i].Text);
            Assert.That(lines, Does.Contain("clock: 1CK up (L->H): FF1 = 1D"));
            Assert.That(lines, Does.Contain("async: /1PR low: FF1 = 1 at once"));
            Assert.That(lines, Does.Contain("async: /1CLR low: FF1 = 0 at once"));
            Assert.That(lines, Does.Contain("output: 1Q = FF1 OR (/1PR' AND /1CLR')"));
            Assert.That(how.Sentence, Does.Contain("2 stored bits changed by 1CK, 2CK"));
        }

        [Test]
        public void A74240Card_HasAnOutputEnableRow_ThatFloats()
        {
            ChipHowItWorks how = ChipHowItWorks.Of(Chip("74240"))!;
            TruthTable t = how.Groups[0].Table;
            Assert.That(t.Refused, Is.Empty);
            Assert.That(t.Rows[0].Output, Is.EqualTo("Z"));
        }

        [Test]
        public void AFallingClock_IsCalledDown()
        {
            Assert.That(ChipHowItWorks.EdgeWords("falling"), Is.EqualTo("down (H->L)"));
            Assert.That(ChipHowItWorks.EdgeWords("rising"), Is.EqualTo("up (L->H)"));
        }

        [TestCaseSource(typeof(ChipBehaviourTests), nameof(ChipBehaviourTests.ChipIds))]
        public void EveryChip_GetsACard(string id)
        {
            ChipInfo c = Chip(id);
            ChipHowItWorks? how = ChipHowItWorks.Of(c);
            Assert.That(how, Is.Not.Null);
            Assert.That(how!.Sentence, Is.Not.Empty);
        }

        private static ChipPin Pin(ChipInfo c, int number)
        {
            for (int i = 0; i < c.Pins.Count; i++)
            {
                if (c.Pins[i].Number == number)
                    return c.Pins[i];
            }
            throw new InvalidOperationException("no pin " + number);
        }

        // the generated table of an output, rows written in the datasheet's column order, equals
        // the datasheet's rows (as sets: the books do not all use one row order)
        private static void Same(string id, string output, string[] columns, string[] datasheet)
        {
            ChipInfo c = Chip(id);
            BehaviourOutput? o = null;
            for (int i = 0; i < c.Behaviour!.Outputs.Count; i++)
            {
                if (c.Behaviour.Outputs[i].Pin == output)
                    o = c.Behaviour.Outputs[i];
            }
            TruthTable t = ChipTruthTables.Of(c, o!);
            Assert.That(t.Refused, Is.Empty);
            Assert.That(t.Columns, Is.EquivalentTo(columns));
            List<string> got = new();
            for (int r = 0; r < t.Rows.Count; r++)
            {
                string[] cells = new string[columns.Length];
                for (int k = 0; k < columns.Length; k++)
                    cells[k] = t.Rows[r].Inputs[t.Columns.IndexOf(columns[k])];
                got.Add(string.Join(" ", cells) + " : " + t.Rows[r].Output);
            }
            Assert.That(got, Is.EquivalentTo(datasheet), id + " generated:\n" + string.Join("\n", got));
        }

        // every datasheet row (all inputs H or L) is covered by exactly the generated rows that give its output
        private static void Covers(string id, string output, string[] columns, string[] datasheet)
        {
            ChipInfo c = Chip(id);
            BehaviourOutput? o = null;
            for (int i = 0; i < c.Behaviour!.Outputs.Count; i++)
            {
                if (c.Behaviour.Outputs[i].Pin == output)
                    o = c.Behaviour.Outputs[i];
            }
            TruthTable t = ChipTruthTables.Of(c, o!);
            Assert.That(t.Refused, Is.Empty);
            Assert.That(t.Columns, Is.EquivalentTo(columns));
            for (int d = 0; d < datasheet.Length; d++)
            {
                string[] parts = datasheet[d].Split(" : ");
                string[] cells = parts[0].Split(' ');
                int matched = 0;
                for (int r = 0; r < t.Rows.Count; r++)
                {
                    bool fits = true;
                    for (int k = 0; k < columns.Length && fits; k++)
                    {
                        string g = t.Rows[r].Inputs[t.Columns.IndexOf(columns[k])];
                        fits = g == "X" || g == cells[k];
                    }
                    if (!fits)
                        continue;
                    matched++;
                    Assert.That(t.Rows[r].Output, Is.EqualTo(parts[1]), id + " " + output + ": datasheet row " + datasheet[d]);
                }
                Assert.That(matched, Is.GreaterThan(0), id + " " + output + ": no generated row covers " + datasheet[d]);
            }
        }

        private static ChipStepper Start(ChipInfo c, bool high)
        {
            ChipStepper s = new(c);
            Apply(s, !high, high, false, false);
            Apply(s, true, true, false, false);
            return s;
        }

        private static void Apply(ChipStepper s, bool pr, bool clr, bool ck, bool d)
        {
            s.Set("/1PR", pr);
            s.Set("/1CLR", clr);
            s.Set("1CK", ck);
            s.Set("1D", d);
            s.Step();
        }

        private static void Step75(ChipStepper s, bool d, bool g)
        {
            s.Set("1D", d);
            s.Set("G12", g);
            Settle(s);
        }

        private static void Step191(ChipStepper s, bool load, bool g, bool down, int data, bool ck)
        {
            s.Set("/LOAD", load);
            s.Set("/G", g);
            s.Set("/D/U", down);
            s.Set("A", (data & 1) != 0);
            s.Set("B", (data & 2) != 0);
            s.Set("C", (data & 4) != 0);
            s.Set("D", (data & 8) != 0);
            s.Set("CLOCK", ck);
            Settle(s);
        }

        // outputs enabled (M and N low); data enables, data (dPin) and clock for flip-flop 1
        private static void Step173(ChipStepper s, string dPin, bool clear, bool g1, bool g2, bool d, bool ck)
        {
            s.Set("/M", false);
            s.Set("/N", false);
            s.Set("CLEAR", clear);
            s.Set("/G1", g1);
            s.Set("/G2", g2);
            s.Set(dPin, d);
            s.Set("CLOCK", ck);
            Settle(s);
        }

        // TI 7-273 Table 2, M = H (logic functions), select code S3 S2 S1 S0 as a number; four-bit values
        private static int Table2Logic(int sel, int a, int b)
        {
            int na = ~a & 15, nb = ~b & 15;
            int[] f =
            {
                na, ~(a | b) & 15, na & b, 0,
                ~(a & b) & 15, nb, a ^ b, a & nb,
                na | b, ~(a ^ b) & 15, b, a & b,
                15, a | nb, a | b, a,
            };
            return f[sel];
        }

        // TI 7-273 Table 2, M = L, Cn high (no carry): the arithmetic column; "MINUS 1" is adding 15 in four bits
        private static int Table2Sum(int sel, int a, int b)
        {
            int nb = ~b & 15;
            int[] f =
            {
                a, a | b, a | nb, 15,
                a + (a & nb), (a | b) + (a & nb), a + nb, (a & nb) + 15,
                a + (a & b), a + b, (a | nb) + (a & b), (a & b) + 15,
                a + a, (a | b) + a, (a | nb) + a, a + 15,
            };
            return f[sel];
        }

        // 7497 rate inputs F E D C B A as a six-bit number, F the high bit (the table's column order)
        private static void Step97Rate(ChipStepper s, int m)
        {
            string[] pins = { "A", "B", "C", "D", "E", "F" };
            for (int i = 0; i < 6; i++)
                s.Set(pins[i], ((m >> i) & 1) != 0);
        }

        // clears the 7497, then runs 64 clock pulses with CLEAR, ENABLE and STROBE low; counts the clock periods
        // in which Y is high, Z is low and ENABLE OUTPUT is low (each read while the clock is low, where the
        // rate gates are open), as "Y Z ENABLE"; a level other than H or L fails the test
        private static string Count97(ChipStepper s, int m, bool unity)
        {
            Step97Rate(s, m);
            s.Set("/UNITY/CASCADE", unity);
            s.Set("CLOCK", false);
            s.Set("CLEAR", true);
            Settle(s);
            s.Set("CLEAR", false);
            s.Set("/ENABLE INPUT", false);
            s.Set("/STROBE", false);
            int y = 0, z = 0, e = 0;
            for (int n = 0; n < 64; n++)
            {
                s.Set("CLOCK", false);
                Settle(s);
                string ys = s.Output("Y"), zs = s.Output("/Z"), es = s.Output("/ENABLE OUTPUT");
                Assert.That((ys + zs + es).Replace("H", "").Replace("L", ""), Is.Empty, "clock " + n + ": " + ys + zs + es);
                if (ys == "H")
                    y++;
                if (zs == "L")
                    z++;
                if (es == "L")
                    e++;
                s.Set("CLOCK", true);
                Settle(s);
            }
            return y + " " + z + " " + e;
        }

        private static string Q175(ChipStepper s) => s.Output("1Q") + " " + s.Output("/1Q");

        private static void Step174(ChipStepper s, bool clear, bool ck, bool d)
        {
            s.Set("/CLEAR", clear);
            s.Set("CLOCK", ck);
            s.Set("1D", d);
            s.Step();
        }

        private static void Latch(ChipStepper s, string enable, bool oc, bool en, bool d)
        {
            s.Set("/OC", oc);
            s.Set(enable, en);
            s.Set("1D", d);
            s.Step();
        }

        // a ripple counter's stages each clock from the one before: one step per stage lets it settle
        // one J-K clock pulse (high, then low) with the given J and K
        private static void PulseJk(ChipStepper s, int f, string clock, bool j, bool k)
        {
            s.Set(f + "J", j);
            s.Set(f + "K", k);
            s.Set(f + clock, true);
            Settle(s);
            s.Set(f + clock, false);
            Settle(s);
        }

        private static void Set193Data(ChipStepper s, int v)
        {
            s.Set("A", (v & 1) != 0);
            s.Set("B", (v & 2) != 0);
            s.Set("C", (v & 4) != 0);
            s.Set("D", (v & 8) != 0);
        }

        // 74193 QD QC QB QA as a number; -1 when any is not H or L
        private static int Count193(ChipStepper s)
        {
            string[] q = { "QA", "QB", "QC", "QD" };
            int n = 0;
            for (int i = 0; i < 4; i++)
            {
                string v = s.Output(q[i]);
                if (v != "H" && v != "L")
                    return -1;
                if (v == "H")
                    n |= 1 << i;
            }
            return n;
        }

        // 74164 outputs as a number, QA the low bit (the bit shifted in last); -1 when any is not H or L
        private static int Shift164(ChipStepper s)
        {
            string q = "ABCDEFGH";
            int n = 0;
            for (int i = 0; i < 8; i++)
            {
                string v = s.Output("Q" + q.Substring(i, 1));
                if (v != "H" && v != "L")
                    return -1;
                if (v == "H")
                    n |= 1 << (7 - i);
            }
            // QA is bit 7 here; turn it round so QA is the newest bit, bit 0
            int r = 0;
            for (int i = 0; i < 8; i++)
            {
                if ((n & (1 << i)) != 0)
                    r |= 1 << (7 - i);
            }
            return r;
        }

        // loads v into the 74195 (A = bit 0 .. D = bit 3) with a rising clock
        private static void Load195(ChipStepper s, int v)
        {
            s.Set("/SHIFT/LOAD", false);
            s.Set("A", (v & 1) != 0);
            s.Set("B", (v & 2) != 0);
            s.Set("C", (v & 4) != 0);
            s.Set("D", (v & 8) != 0);
            s.Set("CLOCK", false);
            Settle(s);
            s.Set("CLOCK", true);
            Settle(s);
        }

        // 74195 QA QB QC QD QD-bar as letters
        private static string Reg195(ChipStepper s)
        {
            return s.Output("QA") + s.Output("QB") + s.Output("QC") + s.Output("QD") + s.Output("/QD");
        }

        // the letters Reg195 gives for a register value (QA = bit 0)
        private static string Bits195(int v)
        {
            string r = "";
            for (int i = 0; i < 4; i++)
                r += (v & (1 << i)) != 0 ? "H" : "L";
            return r + ((v & 8) != 0 ? "L" : "H");
        }

        private static void Step161(ChipStepper s, bool clear, bool load, bool p, bool t, int data, bool ck)
        {
            s.Set("/CLEAR", clear);
            s.Set("/LOAD", load);
            s.Set("ENABLE P", p);
            s.Set("ENABLE T", t);
            s.Set("A", (data & 1) != 0);
            s.Set("B", (data & 2) != 0);
            s.Set("C", (data & 4) != 0);
            s.Set("D", (data & 8) != 0);
            s.Set("CLOCK", ck);
            Settle(s);
        }

        // QD QC QB QA as a number; -1 when any is not H or L
        private static int Count161(ChipStepper s)
        {
            string[] q = { "QA", "QB", "QC", "QD" };
            int n = 0;
            for (int i = 0; i < 4; i++)
            {
                string v = s.Output(q[i]);
                if (v != "H" && v != "L")
                    return -1;
                if (v == "H")
                    n |= 1 << i;
            }
            return n;
        }

        // input A and the two reset inputs; QA wired back to input B (datasheet note C), so B follows QA as
        // it settles
        // 7490 with one output wired back to the other count input: sets the count input and the reset pins, then
        // steps, copying the wired output to the input it drives before each step
        private static void Step90(ChipStepper s, string input, string wiredInput, string wiredFrom, bool level, bool r01, bool r02, bool r91, bool r92)
        {
            s.Set(input, level);
            s.Set("R0(1)", r01);
            s.Set("R0(2)", r02);
            s.Set("R9(1)", r91);
            s.Set("R9(2)", r92);
            for (int i = 0; i < 8; i++)
            {
                string q = s.Output(wiredFrom);
                if (q == "H" || q == "L")
                    s.Set(wiredInput, q == "H");
                s.Step();
            }
        }

        // 7490 QD QC QB QA as letters
        private static string Count90(ChipStepper s)
        {
            return s.Output("QD") + s.Output("QC") + s.Output("QB") + s.Output("QA");
        }

        private static void Set95Data(ChipStepper s, int v)
        {
            s.Set("A", (v & 8) != 0);
            s.Set("B", (v & 4) != 0);
            s.Set("C", (v & 2) != 0);
            s.Set("D", (v & 1) != 0);
        }

        // 7495 QA QB QC QD as letters
        private static string Reg95(ChipStepper s)
        {
            return s.Output("QA") + s.Output("QB") + s.Output("QC") + s.Output("QD");
        }

        // the letters Reg95 gives for a value with QA as bit 3 (so a shift right moves SERIAL into bit 3)
        private static string Bits95(int v)
        {
            return ((v & 8) != 0 ? "H" : "L") + ((v & 4) != 0 ? "H" : "L") + ((v & 2) != 0 ? "H" : "L") + ((v & 1) != 0 ? "H" : "L");
        }

        // 7496 QA..QE as letters
        private static string Reg96(ChipStepper s)
        {
            return s.Output("QA") + s.Output("QB") + s.Output("QC") + s.Output("QD") + s.Output("QE");
        }

        // 74198 QA..QH as letters
        private static string Reg198(ChipStepper s)
        {
            string q = "ABCDEFGH";
            string r = "";
            for (int i = 0; i < 8; i++)
                r += s.Output("Q" + q.Substring(i, 1));
            return r;
        }

        // one 74198 clock pulse (low, then rising) with the mode S1 S0
        private static void Clock198(ChipStepper s, bool s1, bool s0)
        {
            s.Set("S1", s1);
            s.Set("S0", s0);
            s.Set("CLOCK", false);
            Settle(s);
            s.Set("CLOCK", true);
            Settle(s);
        }

        // 74279: the S-bar inputs of one latch, bit i of pattern for input i (1 = high)
        private static void SetS279(ChipStepper s, string[] pins, int pattern)
        {
            for (int i = 0; i < pins.Length; i++)
                s.Set(pins[i], ((pattern >> i) & 1) != 0);
        }

        private static void Clock199(ChipStepper s, string clock)
        {
            s.Set(clock, true);
            Settle(s);
            s.Set(clock, false);
            Settle(s);
        }

        private static int Reg199(ChipStepper s)
        {
            string[] q = { "QA", "QB", "QC", "QD", "QE", "QF", "QG", "QH" };
            int reg = 0;
            for (int i = 0; i < 8; i++)
            {
                string v = s.Output(q[i]);
                if (v == "H")
                    reg |= 1 << i;
                else if (v != "L")
                    return -1;
            }
            return reg;
        }

        private static void Pulse120(ChipStepper s, bool passes, string row)
        {
            s.Set("1C", true);
            Settle(s);
            Assert.That(s.Output("1Y"), Is.EqualTo(passes ? "H" : "L"), row + ", 1Y with C high");
            Assert.That(s.Output("/1Y"), Is.EqualTo(passes ? "L" : "H"), row + ", /1Y with C high");
            s.Set("1C", false);
            Settle(s);
            Assert.That(s.Output("1Y"), Is.EqualTo("L"), row + ", 1Y with C low");
            Assert.That(s.Output("/1Y"), Is.EqualTo("H"), row + ", /1Y with C low");
        }

        private static void SetIo8553(ChipStepper s, int word)
        {
            for (int i = 1; i <= 8; i++)
                s.Set("IO" + i, ((word >> (i - 1)) & 1) != 0);
        }

        private static void Read8553(ChipStepper s, string want, string row)
        {
            for (int i = 1; i <= 8; i++)
                Assert.That(s.Output("IO" + i), Is.EqualTo(want), row + ", IO" + i);
        }

        private static void Step93(ChipStepper s, bool a, bool r1, bool r2)
        {
            s.Set("A", a);
            s.Set("R0(1)", r1);
            s.Set("R0(2)", r2);
            for (int i = 0; i < 6; i++)
            {
                string qa = s.Output("QA");
                if (qa == "H" || qa == "L")
                    s.Set("B", qa == "H");
                s.Step();
            }
        }

        // latch 1's set and the common reset; the other five sets held high (not setting)
        private static void Step118(ChipStepper s, bool set, bool reset)
        {
            s.Set("/S1", set);
            for (int i = 2; i <= 6; i++)
                s.Set("/S" + i, true);
            s.Set("/R", reset);
            Settle(s);
        }

        private static void Settle(ChipStepper s)
        {
            for (int i = 0; i < 5; i++)
                s.Step();
        }

        private static string Count393(ChipStepper s)
            => s.Output("1QD") + " " + s.Output("1QC") + " " + s.Output("1QB") + " " + s.Output("1QA");

        private static string Q(ChipStepper s) => s.Output("1Q") + " " + s.Output("/1Q");
    }
}
