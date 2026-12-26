//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Mcp;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The MCP tools for assisted reading: analyse_page, accept_find, set_symbol_box and
    /// connect_pin_on_page on sheet 2A50 and its source page, as an agent would drive them.
    /// </summary>
    [TestFixture]
    public class McpReadingTests
    {
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory,
            "sheets", "nord-10", "1050-sync-modem-buffer.rsc");

        // the find number on the report line of the chip read as code
        private static int FindNumber(string report, string kind, string code)
        {
            string[] lines = report.Split('\n');
            for (int i = 1; i < lines.Length; i++)
            {
                if (lines[i].Contains(": " + kind + " ", StringComparison.Ordinal) && lines[i].Contains(" code " + code + " ", StringComparison.Ordinal))
                    return int.Parse(lines[i].Substring(0, lines[i].IndexOf(':')), System.Globalization.CultureInfo.InvariantCulture);
            }
            return -1;
        }

        [Test]
        public void ReadChipBoxes_PutsThePageReadersCodeAndTypeOnTheBoxes_AndKeepsAPersonsReading()
        {
            // a card nobody has checked yet: 2026-12-11 moved from 1057 to 1109, because Ronny checked
            // every box of 1057 (round 1) and a checked box is left as it is; 1109 is checked in round 2.
            // 2026-12-24 moved from 1109 to 1050: the boxes of 1109 are checked now (its box 3 is no
            // longer the finder's box 1820,193 93x387). Card 1050 (sheet 2A50) is the worked example
            // that the box review never touches, so its boxes stay not checked.
            string card = Sheet2A50;
            SheetTools t = new(TestContext.CurrentContext.TestDirectory);
            t.OpenSheet(card, true);
            // box 1 (15B, a 74157 by the reader) read by a person first: it must stay as the person left it
            t.SetReviewBox(1, "not-checked", null, 0, 0, 0, 0, null, "15B", "7400");
            string r = t.ReadChipBoxes(1);
            Assert.That(r, Does.StartWith("Source page 1: "), r);
            Assert.That(r, Does.Contain(" left as they are"), r);
            string list = t.ListReviewBoxes();
            Assert.That(list, Does.Contain("chip 15B 7400,"), list);
            // box 5, a 74153, takes the reader's type
            Assert.That(list, Does.Contain("box 2635,1449 94x364, chip 5D 74153"), list);
        }

        [Test]
        public void AnAgentFindsAcceptsAndConnects()
        {
            SheetTools t = new(TestContext.CurrentContext.TestDirectory);
            t.OpenSheet(Sheet2A50, true);
            string report = t.AnalysePage(1);
            Assert.That(report, Does.StartWith("Source page 1: "));
            // 2026-12-10: 81 -> 90 with a code; analyser version 3 reads the inside of a code-less
            // gate box (NORD-10 codes written inside small gates, B40); of the new codes 1A, 1C, 1D,
            // 3B, 7B, 13E are chips of card 1050, 2D and 7C are not (wrong)
            // 2026-12-26: the hand-drawn page finder is round R001 (models/README.md, put in use
            // on the owner's word; card 1050 is never trained on): 432 finds -> 376, chips 19 -> 25,
            // gates 74 -> 71, with a code 90 -> 88. Which of the 25 chip finds are chips of the
            // card was not counted on this page; the round is measured on the kept-out pages
            Assert.That(report, Does.Contain("(25 chips, 71 gates, 88 with a code), style hand (det-L3)"));
            int id = FindNumber(report, "chip", "15B");
            Assert.That(id, Is.GreaterThan(0), report);

            Assert.That(t.AcceptFind(id), Does.Contain("is now the box of 15B (74157)"));
            Assert.That(FindNumber(t.AnalysePage(1), "chip", "15B"), Is.EqualTo(id));
            Assert.That(t.AnalysePage(1), Does.Contain("code 15B type 74157 (read \"157\") sure - boxed as 15B"));

            // a wire end just above the 74157 box (2219,1081 92x418): pin 1 onto signal of 13D.1's net, or a new one
            string r = t.ConnectPinOnPage(1, 2260, 1070, 16, "13D.16");
            Assert.That(r, Does.StartWith("Pin 15B.16 is on signal "));
            Assert.That(r, Does.Contain("Pinout of 15B: 1="));

            t.Undo();
            t.Undo();
            Assert.That(t.AnalysePage(1), Does.Not.Contain("boxed as"));

            Assert.That(t.SetSymbolBox(1, 10, 10, 30, 30, "circle", text: "P.81"), Is.EqualTo("Symbol box 1 set."));
            Assert.That(t.SetSymbolBox(1, 50, 10, 30, 20, "offpage", net: "SMN3"), Is.EqualTo("Symbol box 2 set."));
            Assert.Throws<ModelContextProtocol.McpException>(() => t.SetSymbolBox(1, 90, 10, 30, 20, "offpage", net: "NOSUCH"));
            Assert.Throws<ModelContextProtocol.McpException>(() => t.AcceptFind(9999));
            Assert.Throws<ModelContextProtocol.McpException>(() => t.ConnectPinOnPage(1, 5, 3000, 1, "13D.1"));
        }

        [Test]
        public void ASecondAnalysisUsesTheKeptOneAndACircleTakesItsPin()
        {
            SheetTools t = new(TestContext.CurrentContext.TestDirectory);
            t.OpenSheet(Sheet2A50, true);
            string first = t.AnalysePage(1);
            Assert.That(first, Does.StartWith("Source page 1: "), "the first run is a real run");
            string second = t.AnalysePage(1);
            Assert.That(second, Does.StartWith("Kept analysis from "));
            Assert.That(second.Substring(second.IndexOf('\n') + 1, 60), Is.EqualTo(first.Substring(0, 60)), "the same finds");
            Assert.That(t.AnalysePage(1, again: true), Does.StartWith("Source page 1: "));

            int circle = -1;
            string[] lines = first.Split('\n');
            for (int i = 1; i < lines.Length && circle < 0; i++)
            {
                if (lines[i].Contains(": circle at ", StringComparison.Ordinal))
                    circle = int.Parse(lines[i].Substring(0, lines[i].IndexOf(':')), System.Globalization.CultureInfo.InvariantCulture);
            }
            Assert.That(circle, Is.GreaterThan(0), "the page has a circle find");
            Assert.That(t.AcceptFind(circle, text: "P.32"), Does.Contain("without a part, text P.32"));
            Assert.Throws<ModelContextProtocol.McpException>(() => t.AcceptFind(circle, text: "32"));
        }

        [Test]
        public void ReadOnlyRefusesAcceptingButAllowsAnalysing()
        {
            SheetTools t = new(TestContext.CurrentContext.TestDirectory);
            t.OpenSheet(Sheet2A50);
            Assert.That(t.AnalysePage(1), Does.StartWith("Source page 1"));
            Assert.That(Assert.Throws<ModelContextProtocol.McpException>(() => t.AcceptFind(1))!.Message, Does.Contain("read-only"));
        }
    }
}
