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
    /// The simulator MCP tools on sheet 2A50: reset, set a pin, switch, read, run a script with
    /// a VCD file, and expect, which fails loudly.
    /// </summary>
    [TestFixture]
    public class McpSimTests
    {
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "2A50-sync-modem-buffer-1050.rsc");

        [Test]
        public void TheSimTools_RunTheIoxWrite_AndExpectFailsLoudly()
        {
            SheetTools t = new(TestContext.CurrentContext.TestDirectory);
            t.OpenSheet(Sheet2A50);
            string reset = t.SimReset();
            Assert.That(reset, Does.Contain("Simulation built, time 0.").And.Contain("Model: values 0, 1, X").And.Contain("VP12/12) has no chip file"));
            Assert.That(t.SimSetSwitch("15E", 1, false), Does.Contain("started again at 0"));
            Assert.That(t.SimSetPin("P.11", "1"), Does.StartWith("Connector pin P.11 (IOXE_0) driven 1.").And.Contain("Stable at"));
            Assert.That(t.SimRead("IOXE_0"), Does.Contain("IOXE_0 = 1").And.Contain("P.11 (connector) is driven 1 from outside"));
            Assert.That(t.SimExpect("IOXE_0", "1"), Does.StartWith("ok: IOXE_0 = 1"));
            McpException e = Assert.Throws<McpException>(() => t.SimExpect("IOXE_0", "0"))!;
            Assert.That(e.Message, Does.StartWith("FAILED: IOXE_0 is 1, expected 0"));
            Assert.Throws<McpException>(() => t.SimSetPin("13E.9", "1"));

            string vcd = Path.Combine(TestContext.CurrentContext.WorkDirectory, "mcp-sim.vcd");
            string script = LogicSim2A50Tests.IoxWrite(0x43, Convert.ToInt32("2215", 8)).Replace("pulse P.11", "watch IOXE_0 ICW_0 IRFTIE_1\npulse P.11", StringComparison.Ordinal)
                + "expect IRFTIE_1 1\nexpect TEST_1 1\n";
            string run = t.SimRunScript(script, vcd);
            Assert.That(run, Does.Contain("Timing record:").And.Contain("IRFTIE_1 = 1"));
            Assert.That(File.ReadAllText(vcd), Does.Contain("$var wire 1 ! IOXE_0 $end").And.Contain("$dumpvars"));
            File.Delete(vcd);
            McpException f = Assert.Throws<McpException>(() => t.SimRunScript("expect IRFTIE_1 0"))!;
            Assert.That(f.Message, Does.StartWith("1 expect step(s) failed:"));
            Assert.That(t.SimRead(), Does.Contain("3C 7474: FF1=").And.Contain("IRFTIE_1 = 1"));
        }
    }
}
