//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using System.Text.Json;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The chip formula reader: a ' is part of a pin name when the chip has that pin, and NOT
    /// otherwise; names side by side are ANDed; free text is refused with a reason.
    /// </summary>
    [TestFixture]
    public class ChipFormulaTests
    {
        private static readonly string Chips = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog", "chips");

        private static bool Eval(ChipFormula f, params (string Pin, bool High)[] levels)
        {
            Dictionary<string, bool> d = new();
            for (int i = 0; i < levels.Length; i++)
                d[levels[i].Pin] = levels[i].High;
            return f.Expression.Evaluate(d);
        }

        private static ChipFormula Read(string text, params string[] pins)
        {
            Assert.That(ChipFormula.TryParse(text, pins, out ChipFormula? f, out string? error), Is.True, error);
            return f!;
        }

        [Test]
        public void APrimeAfterANameThatIsNotAPin_IsNot_AndNamesSideBySide_AreAnded()
        {
            // 74155 (TI SN74155 function table): 2Y1 = NOT(2G' AND 2C' AND B'A); the chip has pins
            // 2G and 2C written without the prime in this test, so each ' is a NOT
            ChipFormula f = Read("2Y1 = NOT(2G' AND 2C' AND B'A)", "2Y1", "2G", "2C", "A", "B");
            Assert.That(f.ToString(), Is.EqualTo("2Y1 = NOT(NOT(2G) AND NOT(2C) AND NOT(B) AND A)"));
            Assert.That(Eval(f, ("2G", false), ("2C", false), ("B", false), ("A", true)), Is.False);
            Assert.That(Eval(f, ("2G", false), ("2C", false), ("B", true), ("A", true)), Is.True);
        }

        [Test]
        public void APrimeThatIsPartOfAPinName_IsThatPin()
        {
            // a chip with both 1Q and 1Q' pins: "1Q'" is the pin, never NOT 1Q
            ChipFormula f = Read("1Y = 1Q' AND A", "1Y", "1Q", "1Q'", "A");
            Assert.That(f.ToString(), Is.EqualTo("1Y = 1Q' AND A"));
            List<string> pins = new();
            f.Expression.CollectPins(pins);
            Assert.That(pins, Is.EqualTo(new[] { "1Q'", "A" }));
            // the same text on a chip that has only 1Q is NOT 1Q
            Assert.That(Read("1Y = 1Q' AND A", "1Y", "1Q", "A").ToString(), Is.EqualTo("1Y = NOT(1Q) AND A"));
            // and a pin name with a prime can be the output
            Assert.That(Read("1Q' = NOT A", "1Q'", "A").Target, Is.EqualTo("1Q'"));
        }

        [Test]
        public void RunTogetherSelectNames_SplitOnThePinList()
        {
            // 74170: RB'RA' is NOT RB AND NOT RA
            ChipFormula f = Read("Q1 = RB'RA' AND W0B1", "Q1", "RA", "RB", "W0B1");
            Assert.That(f.ToString(), Is.EqualTo("Q1 = NOT(RB) AND NOT(RA) AND W0B1"));
        }

        [Test]
        public void OrBindsLooserThanAnd_AndBracketsWork()
        {
            ChipFormula f = Read("Y = A AND B OR C", "Y", "A", "B", "C");
            Assert.That(f.ToString(), Is.EqualTo("Y = (A AND B) OR C"));
            Assert.That(Eval(f, ("A", false), ("B", true), ("C", true)), Is.True);
            ChipFormula g = Read("Y = A AND (B OR C)", "Y", "A", "B", "C");
            Assert.That(Eval(g, ("A", false), ("B", true), ("C", true)), Is.False);
            ChipFormula x = Read("Y = A XOR B", "Y", "A", "B");
            Assert.That(Eval(x, ("A", true), ("B", true)), Is.False);
            Assert.That(Eval(x, ("A", true), ("B", false)), Is.True);
        }

        [Test]
        public void KeywordsAreWholeWords_SoPinsStartingWithOrAreNames()
        {
            ChipFormula f = Read("Y = ORFT OR ANDY", "Y", "ORFT", "ANDY");
            Assert.That(f.ToString(), Is.EqualTo("Y = ORFT OR ANDY"));
        }

        [TestCase("1Q = FF1", "not a pin name")]
        [TestCase("Y = A when G' = L", "not a pin name")]
        [TestCase("Y = NOT(A", "not closed")]
        [TestCase("Z = A", "not a pin name of the chip")]
        [TestCase("Y equals A", "no \" = \"")]
        public void FreeText_IsRefused_WithAReason(string text, string why)
        {
            Assert.That(ChipFormula.TryParse(text, new[] { "Y", "A", "G", "1Q" }, out ChipFormula? f, out string? error), Is.False);
            Assert.That(f, Is.Null);
            Assert.That(error, Does.Contain(why));
        }

        [Test]
        public void AMissingPinLevel_IsAnError_NotAQuietZero()
        {
            ChipFormula f = Read("Y = A AND B", "Y", "A", "B");
            Assert.Throws<KeyNotFoundException>(() => Eval(f, ("A", true)));
        }

        /// <summary>
        /// Every formula in the catalogue is either read in full or refused; the plain gates
        /// (7400, 7402, 7404, 7410, 7420, 7430, 7486) are all read. The refused ones are the
        /// free-text formulas that item 6 of the plan turns into structured behaviour. Both counts
        /// are exact (measured 2026-11-28): a change to the reader or to a chip file shows here.
        /// Six of the refused ones are faults in the 74181 and 74182 files, BUGS.md B15.
        /// </summary>
        [Test]
        public void TheCatalogue_PlainGatesAreAllRead_AndTheRestIsReadOrRefused()
        {
            int read = 0, refused = 0;
            string[] files = Directory.GetFiles(Chips, "*.json");
            for (int i = 0; i < files.Length; i++)
            {
                using JsonDocument doc = JsonDocument.Parse(File.ReadAllText(files[i]));
                JsonElement root = doc.RootElement;
                List<string> pins = new();
                JsonElement pinArray = root.GetProperty("pins");
                // an active-low pin is named /X in a formula, the same as the behaviour check
                // reads it; with the bare names every formula on such a pin was refused
                for (int k = 0; k < pinArray.GetArrayLength(); k++)
                {
                    string name = pinArray[k].GetProperty("name").GetString()!;
                    bool inv = pinArray[k].TryGetProperty("inverted", out JsonElement iv) && iv.ValueKind == JsonValueKind.True;
                    pins.Add(ChipPin.KeyOf(name, inv));
                }
                if (!root.TryGetProperty("functions", out JsonElement fns) || fns.ValueKind != JsonValueKind.Array)
                    continue;
                string id = Path.GetFileNameWithoutExtension(files[i]);
                bool plain = id is "7400" or "7402" or "7404" or "7410" or "7420" or "7430" or "7486";
                for (int k = 0; k < fns.GetArrayLength(); k++)
                {
                    JsonElement fn = fns[k];
                    if (!fn.TryGetProperty("formula", out JsonElement t) || t.ValueKind != JsonValueKind.String)
                        continue;
                    bool ok = ChipFormula.TryParse(t.GetString()!, pins, out _, out string? error);
                    if (plain)
                        Assert.That(ok, Is.True, id + ": " + t.GetString() + ": " + error);
                    if (ok)
                        read++;
                    else
                    {
                        refused++;
                        TestContext.Out.WriteLine("refused " + id + ": " + t.GetString() + " -> " + error);
                    }
                }
            }
            TestContext.Out.WriteLine("formulas read: " + read + ", refused: " + refused);
            // 2026-11-29: six more read (252 -> 258, 279 -> 273), the 74181 A=B and the five 74182
            // texts rewritten with the slash names from the TI data sheet (BUGS.md B15)
            // 2026-11-29: 42 family files added (74LS00 ... 74F191, BUGS.md B25), each a copy of its
            // plain file's functions list, so the counts grow by those copies (258 -> 364 read,
            // 273 -> 353 refused); the refused ones are the same texts the plain files hold
            // 2026-11-29: 74LS51 (2, its own pins, B26), 74LS11 (3) and 74LS138 (8, copies of the
            // plain files' functions) added: 364 -> 377 read, refused unchanged
            // 2026-11-29: nine family files (74S240, 74S244, 74LS245, 74LS373, 74LS374, 74LS461,
            // 74LS469, 74F260, 74S200; BUGS.md B27), each a copy of its plain file's functions list:
            // 377 -> 379 read, 353 -> 420 refused (the same texts the plain files hold)
            // 2026-11-29: 74LS123 added (B22/B23 work), a copy of the 74123 functions list whose four
            // texts name the one-shot as PULSE1/PULSE2, which is not a pin: 420 -> 424 refused
            // 2026-11-29: DC1035T filled from the ND pages (delay line): ten new tap formulas
            // (T10 = IN ... T100 = IN), all read: 379 -> 389
            // 2026-12-09: 74LS148 (5), 74S260 (2) and 74LS165 (1) added from the TI 1976 data book for
            // the card 3094 drawing; the PALs and the TBP24S10 have no formulas: 389 -> 397 read
            // 2026-12-09: 74F138 (8) and 74LS27 (3) added for card 3094: 397 -> 408 read
            // 2026-12-26: thirteen files added from their datasheets for the chips the checked
            // boxes name (2147, 6305, 74253, 7454, 74LS54, 74LS161, 74LS163, 74LS257, 74S201,
            // 75110, 8837, 8838, and the A set in 8820): 408 -> 416 read
            // 2026-12-26: twelve more files from their datasheets for types the check comments
            // name (74S158, 74LS158, 74S299, 74194, 74LS490, 74LS266, 74LS208, 9403, 9318, 3341,
            // 2942, 8578); those with formulas a reader takes are the two 74158 files, 74LS266
            // and 9318: 416 -> 433 read
            // 2026-12-26: 74180 added from the TI 1976 data book (2: SUM EVEN and SUM ODD); TMS6011
            // and TIXL113 have no formulas: 433 -> 435 read
            // 2026-12-26: 7447 added from the TI 1976 data book (8: BI/RBO and the seven
            // segment outputs): 435 -> 443 read
            // 2026-12-31: eighteen files added from their datasheets for the types the ND-500
            // drawings write under their chips (Fairchild FAST 1985: 74F139, 74F153, 74F157, 74F169,
            // 74F182, 74F240, 74F241, 74F244, 74F258, 74F280, 74F350, 74F373, 74F374, 74F533,
            // 74F534; TI 1976: 74S85, 74S138, 74S153): 443 -> 483 read
            // 2026-12-31: eight more files from their datasheets for types the ND-500 chip type notes
            // name and the catalogue had no chip number for (Fairchild FAST 1985 and 1981: 74F151,
            // 74F189, 74F251, 74F381, 74F399, 74F521; TI 1976: 74S381; TI 1977: 74S472):
            // 483 -> 488 read
            // 2026-12-31: eight files from their datasheets for parts the ND-500 drawings name that are
            // not 74-series (2918, 25LS2569, 63S081, 67S380, 67558, HM6147H-35, IMS1421, TBP28S42):
            // 488 -> 491 read
            Assert.That(read, Is.EqualTo(491));
            // 2026-11-29: 74118 filled from the TI 1984 data book; its one functions entry is
            // "Q = latch state" in words, as the 74279's is (its behaviour is in "stored"):
            // 424 -> 425 refused
            // 2026-12-09: 74LS165 added, a copy of the 74165 text "QH = register bit H (last stage)"
            // (in words, as the plain file's is): 425 -> 426 refused
            // 2026-12-09: 74F245 (16) and 74LS126A (4) added for card 3094, written in the same
            // "(/OE' AND DIR') ? B1 : Z" form the 74LS245 and 74125 files use: 426 -> 446 refused
            // 2026-12-09: 74F174 added; its "Q0 = FF0" ... "Q5 = FF5" name the flip-flops in words,
            // refused as the 74174's are: 446 -> 452 refused
            // 2026-12-09: 74S373 added, a copy of the 74LS373 output texts "1Q = /OC' ? L1 : Z" ... 8Q:
            // 452 -> 460 refused
            // 2026-12-26: the same thirteen files; refused are the texts in words or with a
            // three-state note: 74253 (2, "Z when /1G high"), 74LS161 and 74LS163 (1 each, copies
            // of the plain files' "QA,QB,QC,QD = counter state"), 74S201 (1, the memory in
            // words), 75110 (2, "Y on (low) = ..."), 8837 (2) and 8838 (2), written per receiver
            // as OUTn / BUSn: 460 -> 471 refused
            // 2026-12-26: the same twelve files; refused are texts in words: 74194 (1,
            // "QA..QD = Q[0..3]"), 74LS208 (4, the memory in words), 74LS490 (2, "counter bits"),
            // 74S299 (3, the register bits and the three-state note): 471 -> 481 refused
            // 2026-12-26: 7492 (4, "QA = stateA" as in the 7493), 26LS31 (8) and 26LS32 (4), written
            // "... when G OR NOT /G; Z otherwise" as the 8831 is; what they do is in "behaviour" and
            // is held to the data sheets by LineDriverAndCounterChipTests: 481 -> 497 refused
            // 2026-12-31: the same eighteen files have 100 formulas, 40 read and 60 refused. Refused:
            // the 56 outputs of the seven 3-state parts (74F240, 74F241, 74F244, 74F373, 74F374,
            // 74F533, 74F534), written "/OE' ? ... : Z" as the 74F245 is; the 2 of the 74F169 in
            // words ("Q0,Q1,Q2,Q3 = counter state bits 0..3"); and 2 among those of the 74S85 and
            // the 74S153, which are written letter for letter as the 7485 and 74153 files write
            // theirs: 497 -> 557 refused
            // 2026-12-31: the eight files added for the ND-500 chip type notes (74F151, 74F189, 74F251,
            // 74F381, 74F399, 74F521, 74S381, 74S472) hold 14 formulas a reader does not take, counted
            // by this test and not looked at one by one: 557 -> 571 refused
            // 2026-12-31: the eight files added for the ND-500 parts that are not 74-series (2918,
            // 25LS2569, 63S081, 67S380, 67558, HM6147H-35, IMS1421, TBP28S42) hold 21 formulas a reader
            // does not take, counted by this test and not looked at one by one: 571 -> 592 refused
            Assert.That(refused, Is.EqualTo(592));
        }
    }
}
