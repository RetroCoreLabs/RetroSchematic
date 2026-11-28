//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.IO;
using ModelContextProtocol;
using NUnit.Framework;
using RetroSchematic.Mcp;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// MCP tools that had no test, and the faults the third code review found in the MCP server:
    /// a bus path cut short or crashing, a port edge that is not one of the four, a page analysis
    /// used for another sheet or another page, and "all" pages of a card without pages written to a name ending in a dash.
    /// </summary>
    [TestFixture]
    public class McpReviewTests
    {
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "2A50-sync-modem-buffer-1050.rsc");
        private string _out = "";

        [SetUp]
        public void SetUp()
        {
            _out = Path.Combine(TestContext.CurrentContext.WorkDirectory, "mcp-review-" + TestContext.CurrentContext.Test.Name);
        }

        [TearDown]
        public void TearDown()
        {
            string dir = Path.GetDirectoryName(_out)!;
            string[] files = Directory.GetFiles(dir, Path.GetFileName(_out) + "*");
            for (int i = 0; i < files.Length; i++)
                File.Delete(files[i]);
        }

        private static SheetTools Tools() => new(TestContext.CurrentContext.TestDirectory);

        [Test]
        public void DisconnectPin_TakesThePinOff_AndRefusesAPinOnNoSignal()
        {
            SheetTools t = Tools();
            t.OpenSheet(Sheet2A50, true);
            Assert.That(t.TraceSignal("BA0_1"), Does.Contain("13D.15"));
            Assert.That(t.DisconnectPin("13D.15"), Is.EqualTo("Disconnected 13D.15."));
            Assert.That(t.TraceSignal("BA0_1"), Does.Not.Contain("13D.15"));
            Assert.That(Assert.Throws<McpException>(() => t.DisconnectPin("13D.15"))!.Message, Does.StartWith("Refused: "));
            t.Undo();
            Assert.That(t.TraceSignal("BA0_1"), Does.Contain("13D.15"));
        }

        [Test]
        public void RemoveSource_RemovesByNumber_AndRefusesANumberNotThere()
        {
            SheetTools t = Tools();
            t.OpenSheet(Sheet2A50, true);
            int before = t.Editor!.Root.Sources!.Count;
            Assert.That(t.RemoveSource(1), Is.EqualTo("Removed source page 1."));
            Assert.That(t.Editor.Root.Sources?.Count ?? 0, Is.EqualTo(before - 1));
            Assert.Throws<McpException>(() => t.RemoveSource(99));
            Assert.Throws<McpException>(() => t.RemoveSource(0));
        }

        [Test]
        public void BusPath_WithNoPointsOrWithBranches_IsRefused()
        {
            SheetTools t = Tools();
            t.OpenSheet(Sheet2A50, true);
            // a ';' used to drop every branch after the first without a word
            McpException two = Assert.Throws<McpException>(() => t.CreateBus("TESTBUS", "BA0_1", "120,50 120,220; 130,50 130,80"))!;
            Assert.That(two.Message, Does.Contain("one line of x,y points"));
            Assert.That(t.Editor!.FindBus("TESTBUS"), Is.Null);
            // and a path of only ';' used to crash with an index out of range
            Assert.That(Assert.Throws<McpException>(() => t.CreateBus("TESTBUS", "BA0_1", ";"))!.Message, Does.Contain("one line of x,y points"));
            t.CreateBus("TESTBUS", "BA0_1");
            Assert.That(Assert.Throws<McpException>(() => t.SetBusPath("TESTBUS", ""))!.Message, Does.Contain("one line of x,y points"));
        }

        [Test]
        public void PortPosition_MustBeOneOfTheFourEdges()
        {
            SheetTools t = Tools();
            t.NewSheet("T1", "test");
            t.CreateBlock("B");
            // "left,right" parses as an enum list and used to give an edge that is none of the four
            Assert.That(Assert.Throws<McpException>(() => t.SetPortPosition("B", "X", "left,right"))!.Message, Does.Contain("left, right, top or bottom"));
            Assert.That(Assert.Throws<McpException>(() => t.SetPortPosition("B", "X", "2"))!.Message, Does.Contain("left, right, top or bottom"));
        }

        [Test]
        public void PageAnalysis_IsNotUsedForAnotherSheetOrAnotherPage()
        {
            SheetTools t = Tools();
            t.OpenSheet(Sheet2A50, true);
            t.AnalysePage(1);
            // opening a sheet again forgets the analyses of the one before
            t.OpenSheet(Sheet2A50, true);
            Assert.That(Assert.Throws<McpException>(() => t.AcceptFind(1))!.Message, Does.Contain("has not been analysed"));

            t.AnalysePage(1);
            t.RemoveSource(1);
            // source 1 is now another page, or none: the old finds must not be stored on it
            Assert.That(Assert.Throws<McpException>(() => t.AcceptFind(1))!.Message, Does.Contain("not the page that was analysed"));
        }

        [Test]
        public void ExportSvg_AllOnACardWithoutPages_WritesThePathAsGiven()
        {
            SheetTools t = Tools();
            t.NewSheet("T1", "test");
            Assert.That(t.Editor!.Root.Pages, Is.Null, "the test needs a card without pages");
            string svg = _out + ".svg";
            string report = t.ExportSvg(svg, "all");
            Assert.That(report, Does.StartWith("Wrote " + svg + "\n"));
            Assert.That(File.Exists(svg), Is.True);
            Assert.That(File.Exists(_out + "-.svg"), Is.False);
        }
    }
}
