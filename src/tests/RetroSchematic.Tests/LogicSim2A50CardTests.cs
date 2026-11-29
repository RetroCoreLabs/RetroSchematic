//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// Whole-card tests of 2A50 run through the sheet's own chips. Every expected value is
    /// taken from docs/2A50-reading.md (the drawing and the SINTRAN driver values cited there),
    /// never from what the simulator gave.
    /// </summary>
    /// <remarks>
    /// <para>
    /// No document in the repository gives the NORD-10 IOX cycle's order or timing (docs/BUGS.md
    /// B36), so these tests run in logic-only mode, where there is no time at all, and hold the
    /// lines as levels: address and data on the bus, then IOXE active, then IOXE not active. For
    /// a read the data lines are let go (Z) and BD is read while IOXE is active. That the card
    /// answers a level held this way is the only thing assumed; no strobe width is chosen.
    /// </para>
    /// <para>
    /// Modem 1 (IOX 100-107 octal): switch 15E all levers off. The card is master-cleared first
    /// (MC active, then not active), as the bus does at power-up; INIDENT and INGRANT stay at
    /// their not-active level, high.
    /// </para>
    /// </remarks>
    [TestFixture]
    public class LogicSim2A50CardTests
    {
        private static readonly string CatalogFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "2A50-sync-modem-buffer-1050.rsc");

        private const string Start =
            "mode logic-only\nbus nord-10\nswitch 15E 1 off\nswitch 15E 2 off\nswitch 15E 3 off\nswitch 15E 4 off\n"
            + "set IOXE 1\nset INIDENT 1\nset INGRANT 1\nset BA = 0\nset BD = 0\nset MC 0\nstable\nset MC 1\nstable\n";

        private static string Write(int address, string octal)
            => "set BA = 0o" + Convert.ToString(address, 8) + "\nset BD = 0o" + octal + "\nstable\nset IOXE 0\nstable\nset IOXE 1\nstable\n";

        private static string Read(int address)
            => "set BD = Z\nset BA = 0o" + Convert.ToString(address, 8) + "\nstable\nset IOXE 0\nstable\nread BD\n";

        private static (LogicSim Sim, SimScriptResult Result) Run(string script)
        {
            LogicSim sim = new(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(CatalogFolder));
            SimScriptResult r = SimScript.Run(sim, script);
            TestContext.Out.WriteLine(r.Steps);
            return (sim, r);
        }

        private static SimBusValue LastRead(SimScriptResult r)
        {
            for (int i = r.StepResults.Count - 1; i >= 0; i--)
            {
                if (r.StepResults[i].Value != null)
                    return r.StepResults[i].Value!.Value;
            }
            throw new InvalidOperationException("no read step");
        }

        private static void Bit(SimBusValue v, int bit, int want, string what)
        {
            long m = 1L << bit;
            Assert.That((v.Unknown & m) == 0 && (v.NotDriven & m) == 0, Is.True, what + ": bit " + bit + " is not 0 or 1 in " + v);
            Assert.That((v.Value & m) != 0 ? 1 : 0, Is.EqualTo(want), what + ": bit " + bit + " in " + v);
        }

        [Test]
        public void IcwBits_1_8_9_15_SetIerrieSceeCarrenHalf()
        {
            // ICW table: bit 1 IERRIE, 8 SCEE, 9 CARREN, 15 HALF; bits 0, 2, 3 off
            // (2A50-reading.md "ICW, offset 3"); 101402 octal = bits 1, 8, 9, 15
            (LogicSim s, SimScriptResult r) = Run(Start + Write(0x43, "101402"));
            Assert.That(r.Failures, Is.Empty);
            Assert.That(s.Read("IERRIE_1"), Is.EqualTo(SimValue.High), s.Explain("IERRIE_1"));
            Assert.That(s.Read("SCEE_1"), Is.EqualTo(SimValue.High), s.Explain("SCEE_1"));
            Assert.That(s.Read("CARREN_1"), Is.EqualTo(SimValue.High), s.Explain("CARREN_1"));
            Assert.That(s.Read("HALF_1"), Is.EqualTo(SimValue.High), s.Explain("HALF_1"));
            Assert.That(s.Read("IRFTIE_1"), Is.EqualTo(SimValue.Low), s.Explain("IRFTIE_1"));
            Assert.That(s.Read("IACTIVE_1"), Is.EqualTo(SimValue.Low), s.Explain("IACTIVE_1"));
            Assert.That(s.Read("TEST_1"), Is.EqualTo(SimValue.Low), s.Explain("TEST_1"));
        }

        [Test]
        public void OcwWrite5_SetsOrftieAndRequestToSend()
        {
            // OCW table: bit 0 ORFTIE, 1 OERRIE, 2 PRQTS; the driver's 5 = interrupt on, request
            // to send on (2A50-reading.md "OCW, offset 7")
            // PRQTS is cleared while CDSTL is off, so ICW 2204 (DTR on) comes first, as the driver does
            (LogicSim s, _) = Run(Start + Write(0x43, "2204") + Write(0x47, "5"));
            Assert.That(s.Read("ORFTIE_1"), Is.EqualTo(SimValue.High), s.Explain("ORFTIE_1"));
            Assert.That(s.Read("OERRIE_1"), Is.EqualTo(SimValue.Low), s.Explain("OERRIE_1"));
            Assert.That(s.Read("PRQTS_1"), Is.EqualTo(SimValue.High), s.Explain("PRQTS_1"));
        }

        [Test]
        public void OcwWrite0_SwitchesBothOff()
        {
            (LogicSim s, _) = Run(Start + Write(0x43, "2204") + Write(0x47, "5") + Write(0x47, "0"));
            Assert.That(s.Read("ORFTIE_1"), Is.EqualTo(SimValue.Low), s.Explain("ORFTIE_1"));
            Assert.That(s.Read("PRQTS_1"), Is.EqualTo(SimValue.Low), s.Explain("PRQTS_1"));
        }

        [Test]
        public void IsrRead_AfterIcw2215_GivesTheEnablesAndActive()
        {
            // 2215 = bits 0, 2, 3, 7, 10 (2A50-reading.md); ISR bit 0 IRFTIE, 1 IERRIE,
            // 2 IACTIVE, 9 CARREN, 15 HALF ("Status words")
            (_, SimScriptResult r) = Run(Start + Write(0x43, "2215") + Read(0x42));
            SimBusValue v = LastRead(r);
            Bit(v, 0, 1, "ISR IRFTIE");
            Bit(v, 1, 0, "ISR IERRIE");
            Bit(v, 2, 1, "ISR IACTIVE");
            Bit(v, 9, 0, "ISR CARREN");
            Bit(v, 15, 0, "ISR HALF");
        }

        [Test]
        public void OsrRead_AfterOcw5_GivesTheEnables_Bits6And7Zero_Bits8And9HeldByTheBusPullUp()
        {
            // OSR bit 0 ORFTIE, 1 OERRIE, bits 6 and 7 are 0 (2A50-reading.md "Status words");
            // the card does not drive bits 8 and 9, so they read the bus pull-up: 1K to +5 V on
            // the CPU's I/O DATA card (NORD-10 drawings sheet 2A11, 1011/II, PDF page 14) = 0
            (_, SimScriptResult r) = Run(Start + Write(0x47, "5") + Read(0x46));
            SimBusValue v = LastRead(r);
            Bit(v, 0, 1, "OSR ORFTIE");
            Bit(v, 1, 0, "OSR OERRIE");
            Bit(v, 6, 0, "OSR bit 6");
            Bit(v, 7, 0, "OSR bit 7");
            Bit(v, 8, 0, "OSR bit 8 (bus pull-up)");
            Bit(v, 9, 0, "OSR bit 9 (bus pull-up)");
        }

        [Test]
        public void IcwBit10_InLogicOnlyMode_TheReceiverResetOneShotSaysItNeedsDelayMode()
        {
            // ICW bit 10 (RR) pulses the one-shot 74221 17D to COM 2601 pin 15
            // (2A50-reading.md "ICW, offset 3"); a pulse is a time, so logic-only mode gives X
            (LogicSim s, _) = Run(Start + Write(0x43, "2000"));
            Assert.That(s.Read("RR_1"), Is.EqualTo(SimValue.Unknown), s.Explain("RR_1"));
            Assert.That(s.Explain("RR_1"), Does.Contain("needs delay mode"));
        }

        [Test]
        public void IcwBit10_WithDelays_TheReceiverResetPulseEnds()
        {
            // with delays the one-shot gives its pulse and ends it: RR goes 1, then back to 0.
            // The width is the 74221 formula with the drawing's R-17D-2 10 kohm and C-17D-2
            // 220 pF (0.6931 x 220 pF x 10 kohm = 1524.82 ns). The reading does not say whether
            // the pulse starts with the strobe or at its end; on this netlist it starts at the end
            // (ICW going not active), so the line is checked 1 us after the end of the strobe
            // (longer than the datasheet's 70 ns maximum trigger delay, shorter than the pulse)
            // and 0 once the card is stable
            LogicSim s = new(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(CatalogFolder));
            SimScriptResult r = SimScript.Run(s, Start.Replace("mode logic-only\n", "", StringComparison.Ordinal)
                + "set BA = 0o103\nset BD = 0o2000\nstable\nset IOXE 0\nstable\nset IOXE 1\nwait 1 us\nexpect RR_1 1\nstable\nexpect RR_1 0");
            TestContext.Out.WriteLine(r.Steps);
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures));
            Assert.That(string.Join("\n", s.Notes), Does.Contain("17D P1: pulse 1524.82 ns"));
        }
    }
}
