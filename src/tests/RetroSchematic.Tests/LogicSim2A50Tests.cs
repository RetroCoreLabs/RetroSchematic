//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The test of PLAN.md section 9: an IOX write of 2215 octal to the input control register
    /// (ICW) of card 2A50, run through the sheet's own chips, must leave the control latches as
    /// docs/2A50-reading.md says that value means.
    /// </summary>
    /// <remarks>
    /// <para>
    /// The bus cycle, from docs/BUS-SIGNALS.md and catalog/signals/nd-bus-nord10.json: the bus is
    /// active low (logical 1 = 0-0.4 V, figure 7.4 of the NORD-10 I/O manual), so a 1 bit is a
    /// low line. The CPU puts the register address on BA0-9 and the data on BD0-15, then IOXE
    /// (active low) is the strobe; the 2A50 decodes write or read from the register address
    /// (odd offsets write, docs/2A50-reading.md "Register decode").
    /// </para>
    /// <para>
    /// NOT DOCUMENTED, chosen here (BUS-SIGNALS.md lists the exact bus handshake as not known):
    /// - address and data are put on the bus and allowed to settle before IOXE goes low;
    /// - IOXE is low for 500 ns;
    /// - address and data stay on the bus until everything has settled after IOXE goes high.
    /// The 74174 (11B) takes its bits at the START of the strobe (its clock is ICW1) and the
    /// 7474s (3C, 1D, 15C) at the END (ICW0 rising), so the data must be valid over the whole
    /// strobe; the choice above gives that.
    /// </para>
    /// <para>
    /// Modem 1 (IOX 100-107 octal): switch 15E all levers off, as the sheet's switch note says
    /// for modem 1. The bus lines this card reads that the cycle does not use (INIDENT,
    /// INGRANT, MASTER CLEAR) stay at their idle level, high.
    /// </para>
    /// </remarks>
    [TestFixture]
    public class LogicSim2A50Tests
    {
        private static readonly string CatalogFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1050-sync-modem-buffer.rsc");

        // backplane pins of BA0-9 and BD0-15 on this card (the sheet's own nets)
        private static readonly int[] BaPins = { 32, 33, 34, 36, 37, 38, 40, 41, 42, 44 };
        private static readonly int[] BdPins = { 10, 12, 13, 14, 16, 17, 18, 20, 21, 22, 24, 25, 26, 28, 29, 30 };

        /// <summary>
        /// The script of the bus cycle: idle bus, then address 103 octal (modem 1, offset 3 =
        /// ICW) and data 2215 octal, IOXE low for 500 ns.
        /// </summary>
        internal static string IoxWrite(int address, int data)
        {
            System.Text.StringBuilder sb = new();
            sb.Append("switch 15E 1 off\nswitch 15E 2 off\nswitch 15E 3 off\nswitch 15E 4 off\n");
            // idle bus: every active-low line high
            sb.Append("set P.11 1\nset P.7 1\nset P.9 1\nset P.55 1\n");
            for (int i = 0; i < BaPins.Length; i++)
                sb.Append("set P.").Append(BaPins[i]).Append(" 1\n");
            for (int i = 0; i < BdPins.Length; i++)
                sb.Append("set P.").Append(BdPins[i]).Append(" 1\n");
            sb.Append("stable 1 ms\n");
            // address and data: a 1 bit is a low line
            for (int i = 0; i < BaPins.Length; i++)
                sb.Append("set P.").Append(BaPins[i]).Append(((address >> i) & 1) == 1 ? " 0\n" : " 1\n");
            for (int i = 0; i < BdPins.Length; i++)
                sb.Append("set P.").Append(BdPins[i]).Append(((data >> i) & 1) == 1 ? " 0\n" : " 1\n");
            sb.Append("stable 1 ms\n");
            // NOT DOCUMENTED: the strobe width (500 ns) is the test's choice
            sb.Append("pulse P.11 0 500 ns\n");
            sb.Append("stable 1 ms\n");
            return sb.ToString();
        }

        [Test]
        public void IoxWrite2215ToIcw_LatchesWhat2A50ReadingSays()
        {
            LogicSim sim = new(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(CatalogFolder));
            SimScriptResult r = SimScript.Run(sim, IoxWrite(0x43, System.Convert.ToInt32("2215", 8)));
            TestContext.Out.WriteLine(r.Steps);
            TestContext.Out.WriteLine(sim.ReadAll());
            for (int i = 0; i < sim.Notes.Count; i++)
                TestContext.Out.WriteLine(sim.Notes[i]);
            Assert.That(sim.Conflicts, Is.Empty);
            // 2215 octal = bits 0, 2, 3, 7, 10 (2A50-reading.md "ICW, offset 3")
            Assert.That(sim.Read("IRFTIE_1"), Is.EqualTo(SimValue.High), sim.Explain("IRFTIE_1"));
            Assert.That(sim.Read("IERRIE_1"), Is.EqualTo(SimValue.Low), sim.Explain("IERRIE_1"));
            Assert.That(sim.Read("IACTIVE_1"), Is.EqualTo(SimValue.High), sim.Explain("IACTIVE_1"));
            Assert.That(sim.Read("TEST_1"), Is.EqualTo(SimValue.High), sim.Explain("TEST_1"));
            Assert.That(sim.Read("SCEE_1"), Is.EqualTo(SimValue.Low), sim.Explain("SCEE_1"));
            Assert.That(sim.Read("CARREN_1"), Is.EqualTo(SimValue.Low), sim.Explain("CARREN_1"));
            Assert.That(sim.Read("HALF_1"), Is.EqualTo(SimValue.Low), sim.Explain("HALF_1"));
            // bit 7: BD7_1 into 74174 11B pin 11, pin 10 drawn TIMEOUTEN_0 (re-read at 600 dpi, BUGS.md B24); the
            // 74174 does not invert, so a 1 gives the not-active level and the 7497 timeout counter stays stopped
            Assert.That(sim.Read("TIMEOUTEN_0"), Is.EqualTo(SimValue.High), sim.Explain("TIMEOUTEN_0"));
        }

        [Test]
        public void AfterTheWrite_Level12_FollowsIrftieAndTheReceiverFlag()
        {
            // LEV12 = (IRFTIE AND IRFT) OR (IERRIE AND IERR) (2A50-reading.md "Interrupts").
            // IRFT and IERR come from the COM 2601, which has no model, so the script gives them
            // as test inputs (PLAN.md section 9)
            LogicSim sim = new(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(CatalogFolder));
            string[] steps =
            {
                "read LEV12_0",
                "expect LEV12_0 X",
                "set IRFT_1 0", "set IERR_1 0", "stable 1 ms",
                // no character: 5A lets go, and the pull-up is on the backplane, not on this card
                "expect LEV12_1 0", "expect 5A.8 Z", "expect LEV12_0 Z",
                "set IRFT_1 1", "stable 1 ms",
                "expect LEV12_1 1", "expect LEV12_0 0",
                // IERRIE is 0 after 2215, so an input error alone gives no interrupt
                "set IRFT_1 0", "set IERR_1 1", "stable 1 ms",
                "expect LEV12_0 Z",
            };
            string nl = System.Environment.NewLine;
            SimScriptResult r = SimScript.Run(sim, IoxWrite(0x43, System.Convert.ToInt32("2215", 8)) + string.Join(nl, steps));
            TestContext.Out.WriteLine(r.Steps);
            Assert.That(r.Failures, Is.Empty, string.Join(nl, r.Failures));
            Assert.That(r.Steps, Does.Contain("first causes:").And.Contain("part 7-8C-D (COM2601) has no logic behaviour"));
        }

        [Test]
        public void AWriteToAnotherModemsAddress_LeavesTheLatchesAsTheyWere()
        {
            // modem 2 (IOX 110-117): BA3 set, but switch 15E lever 4 (BA3) is off, so the
            // comparator 13E does not match and no strobe reaches the latches: they stay X
            LogicSim sim = new(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(CatalogFolder));
            SimScript.Run(sim, IoxWrite(0x4B, System.Convert.ToInt32("2215", 8)));
            Assert.That(sim.Read("DEQL_1"), Is.EqualTo(SimValue.Low));
            Assert.That(sim.Read("IRFTIE_1"), Is.EqualTo(SimValue.Unknown));
            Assert.That(sim.Read("TEST_1"), Is.EqualTo(SimValue.Unknown));
        }

        [Test]
        public void ARun_ReportsEveryChipItCannotRun_AndTheOneShotWidth()
        {
            LogicSim sim = new(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(CatalogFolder));
            string notes = string.Join(System.Environment.NewLine, sim.Notes);
            Assert.That(notes, Does.Contain("part 18-19E (VP12/12) has no logic behaviour in its chip file: a DC-DC converter"));
            Assert.That(notes, Does.Contain("part 7-8C-D (COM2601) has no logic behaviour"));
            // RR one-shot 17D: R-17D-2 10 kohm, C-17D-2 220 pF -> 0.6931 x 220 pF x 10 kohm
            Assert.That(notes, Does.Contain("17D P1: pulse 1524.82 ns"));
        }
    }
}
