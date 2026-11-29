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
    /// The await step (a handshake in simulated time) and the IOX cycles the bus catalogues hold,
    /// played on the 2A50 card. Expected latch and status values come from docs/2A50-reading.md,
    /// the same values the logic-only card tests use (LogicSim2A50CardTests); the cycle comes from
    /// ND-06.004.01 (catalog/signals/nd-bus-nord10.json).
    /// </summary>
    [TestFixture]
    public class LogicSimIoxCycleTests
    {
        private static readonly string CatalogFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "2A50-sync-modem-buffer-1050.rsc");

        // modem 1 (IOX 100-107 octal), master-cleared, INIDENT and INGRANT not active (as LogicSim2A50CardTests)
        private const string Start =
            "bus nord-10\nswitch 15E 1 off\nswitch 15E 2 off\nswitch 15E 3 off\nswitch 15E 4 off\n"
            + "set IOXE 1\nset INIDENT 1\nset INGRANT 1\nset BA = 0\nset BD = 0\nset MC 0\nstable\nset MC 1\nstable\n";

        private static (LogicSim Sim, SimScriptResult Result) Run(string script)
        {
            LogicSim sim = new(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(CatalogFolder));
            SimScriptResult r = SimScript.Run(sim, script);
            TestContext.Out.WriteLine(r.Steps);
            return (sim, r);
        }

        private static SimStepResult LastStep(SimScriptResult r) => r.StepResults[r.StepResults.Count - 1];

        private static void Bit(SimBusValue v, int bit, int want, string what)
        {
            long m = 1L << bit;
            Assert.That((v.Unknown & m) == 0 && (v.NotDriven & m) == 0, Is.True, what + ": bit " + bit + " is not 0 or 1 in " + v);
            Assert.That((v.Value & m) != 0 ? 1 : 0, Is.EqualTo(want), what + ": bit " + bit + " in " + v);
        }

        [Test]
        public void Await_ALineThatNeverComes_FailsAtTheTimeGiven_AndSaysWhatTheLineDoes()
        {
            // nothing starts an IOX, so the card never gives CONNECT
            (LogicSim s, SimScriptResult r) = Run(Start + "await BCON active max 300 ns");
            SimStepResult last = LastStep(r);
            Assert.That(last.Failed, Is.True, r.Steps);
            Assert.That(s.NowPs - last.TimePs, Is.EqualTo(300_000), "the step stops at the time given");
            Assert.That(r.Failures[0], Does.Contain("BCON did not go active (0) within 300 ns"));
        }

        [Test]
        public void Await_ALineThatIsThere_GoesOnAtOnce()
        {
            // IOXE is held not active (1) by the start
            (LogicSim s, SimScriptResult r) = Run(Start + "await BIOXE inactive max 1 us");
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures));
            Assert.That(s.NowPs, Is.EqualTo(LastStep(r).TimePs));
        }

        [Test]
        public void Await_InLogicOnlyMode_ChecksTheSettledValueAtOnce()
        {
            (LogicSim s, SimScriptResult r) = Run("mode logic-only\n" + Start + "await BCON active max 5 us");
            Assert.That(LastStep(r).Failed, Is.True, r.Steps);
            Assert.That(s.NowPs, Is.EqualTo(LastStep(r).TimePs), "logic-only mode has no time to wait");
            Assert.That(r.Failures[0], Does.Contain("once the card was settled"));
        }

        [Test]
        public void Await_BadWords_AreRefused()
        {
            Assert.Throws<ArgumentException>(() => Run(Start + "await BCON active 5 us"));
            Assert.Throws<ArgumentException>(() => Run(Start + "await BCON high max 5 us"));
            Assert.Throws<ArgumentException>(() => Run(Start + "await NOSUCH active max 5 us"));
            Assert.Throws<ArgumentException>(() => Run("await BCON active max 5 us"));
        }

        [Test]
        public void IoxWrite2215ToIcw_WithDelays_LatchesAsTheCardTestsDo()
        {
            // ICW 2215 = bits 0, 2, 3, 7, 10 (2A50-reading.md): IRFTIE and IACTIVE set, IERRIE,
            // CARREN and HALF not (the bits LogicSim2A50CardTests reads back from ISR)
            (LogicSim s, SimScriptResult r) = Run(Start + "iox write 0o103 0o2215\nstable");
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures));
            Assert.That(r.Steps, Does.Contain("cycle from ND-06.004.01"));
            Assert.That(s.Read("IRFTIE_1"), Is.EqualTo(SimValue.High), s.Explain("IRFTIE_1"));
            Assert.That(s.Read("IACTIVE_1"), Is.EqualTo(SimValue.High), s.Explain("IACTIVE_1"));
            Assert.That(s.Read("IERRIE_1"), Is.EqualTo(SimValue.Low), s.Explain("IERRIE_1"));
            Assert.That(s.Read("CARREN_1"), Is.EqualTo(SimValue.Low), s.Explain("CARREN_1"));
            Assert.That(s.Read("HALF_1"), Is.EqualTo(SimValue.Low), s.Explain("HALF_1"));
        }

        [Test]
        public void IoxReadIsr_AfterIoxWrite2215_WithDelays_GivesTheEnablesAndActive()
        {
            // ISR bit 0 IRFTIE, 1 IERRIE, 2 IACTIVE, 9 CARREN, 15 HALF (2A50-reading.md "Status words")
            (_, SimScriptResult r) = Run(Start + "iox write 0o103 0o2215\nstable\niox read 0o102");
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures));
            SimBusValue v = LastStep(r).Value!.Value;
            Bit(v, 0, 1, "ISR IRFTIE");
            Bit(v, 1, 0, "ISR IERRIE");
            Bit(v, 2, 1, "ISR IACTIVE");
            Bit(v, 9, 0, "ISR CARREN");
            Bit(v, 15, 0, "ISR HALF");
        }

        [Test]
        public void IoxWrite2215_LeavesBaAndBdDriven_NotFloating()
        {
            // the lines that floated before (BA1 and BD0 reached the register latch as X): BA0-11
            // are always driven (NORD-10 drawings sheet 2A10, 1010/VI) and BD is driven by the CPU
            // except while BINPUT is active (sheet 2A11, 1011/II)
            (LogicSim s, SimScriptResult r) = Run(Start + "iox write 0o103 0o2215\nstable");
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures));
            Assert.That(s.Read(s.Bus!.PinOrName("BA1")), Is.EqualTo(SimValue.Low), s.Explain(s.Bus.PinOrName("BA1")));
            Assert.That(s.Read(s.Bus.PinOrName("BD0")), Is.EqualTo(SimValue.Low), s.Explain(s.Bus.PinOrName("BD0")));
        }

        [Test]
        public void IoxReadOsr_AnIdleBdLine_ReadsZeroFromTheBusPullUp()
        {
            // OSR bits 8 and 9: the card does not drive them (2A50 sheet), so the 1K to +5 V on the
            // CPU's I/O DATA card holds them at +5 V = logical 0 (ND-06.012.01 figure 7.4)
            (LogicSim s, SimScriptResult r) = Run(Start + "iox write 0o107 0o5\nstable\niox read 0o106");
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures));
            SimBusValue v = LastStep(r).Value!.Value;
            Bit(v, 8, 0, "OSR bit 8");
            Bit(v, 9, 0, "OSR bit 9");
            Assert.That(s.Explain(s.Bus!.PinOrName("BD8")), Does.Contain("bus pull-up 1 kohm to +5V"));
        }

        [Test]
        public void IoxRead_TheCpuLetsBdGoWhileTheCardHoldsBinput_AndDrivesItAgainAfter()
        {
            // the CPU drives all ones; were its BD drivers still on during the read, bits 8 and 9
            // (not driven by the card) would read 1 or fight; they read 0, the bus pull-up
            (LogicSim s, SimScriptResult r) = Run(Start + "iox write 0o107 0o5\nstable\nset BD = 0o177777\nstable\niox read 0o106");
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures));
            SimBusValue v = LastStep(r).Value!.Value;
            Bit(v, 8, 0, "OSR bit 8 while BINPUT is active");
            Bit(v, 9, 0, "OSR bit 9 while BINPUT is active");
            // once the card drops BINPUT (when IOXE drops) the CPU's value comes back
            (LogicSim s2, SimScriptResult r2) = Run(Start + "iox write 0o107 0o5\nstable\nset BD = 0o177777\nstable\niox read 0o106\nstable");
            Assert.That(r2.Failures, Is.Empty, string.Join("\n", r2.Failures));
            Assert.That(s2.Read(s2.Bus!.PinOrName("BINPUT")), Is.EqualTo(SimValue.High), s2.Explain(s2.Bus.PinOrName("BINPUT")));
            SimBusValue after = s2.Bus.ReadGroup(s2, "BD");
            Assert.That(after.Value, Is.EqualTo(0xFFFF), after.ToString());
            Assert.That(after.Unknown | after.NotDriven, Is.EqualTo(0), after.ToString());
            Assert.That(s.Read(s.Bus!.PinOrName("BINPUT")), Is.Not.EqualTo(SimValue.Unknown));
        }

        [Test]
        public void IoxRead_TheCpuDriversComeBackAfterTheGateAndDriverDelays()
        {
            // the path BINPUT -> 74132 (sheet 2A27, 7E) -> DM8831 disable (sheet 2A11) with the
            // chip files' typical times: on again 15 + 14 ns (to high) or 15 + 18 ns (to low)
            (LogicSim s, SimScriptResult r) = Run(Start + "iox write 0o107 0o5\nstable\nset BD = 0o177777\nstable\niox read 0o106\nstable");
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures));
            bool noted = false;
            for (int i = 0; i < s.Notes.Count; i++)
                noted |= s.Notes[i].Contains("switch off 21-29 ns and on 29-33 ns after BINPUT", System.StringComparison.Ordinal);
            Assert.That(noted, Is.True, string.Join("\n", s.Notes));
            // what the simulator shows, written to the test output (docs/BUGS.md B36): with the
            // path delays there is no fight at the end of the read any more (the CPU comes back
            // 29-33 ns after the card drops BINPUT); at the start the card turns its BD drivers
            // on 18 ns after its own BINPUT while the CPU's take 21-29 ns to let go, so lines the
            // two drive to different values fight for a few ns. That is what these delays give;
            // wire and backplane delays are not counted.
            long ioxeEnd = -1, binputOn = -1;
            for (int i = 0; i < s.Changes.Count; i++)
            {
                SimChange c = s.Changes[i];
                if (c.Net == "IOXE_0" && c.Value == SimValue.High)
                    ioxeEnd = c.TimePs;
                if (c.Net == "INPUT_0" && c.Value == SimValue.Low)
                    binputOn = c.TimePs;
            }
            Assert.That(ioxeEnd, Is.GreaterThan(0));
            for (int i = 0; i < s.Conflicts.Count; i++)
            {
                TestContext.Out.WriteLine(s.Conflicts[i].ToString());
                Assert.That(s.Conflicts[i].TimePs, Is.GreaterThan(binputOn).And.LessThan(binputOn + 29_000), "only while the CPU's drivers are letting go: " + s.Conflicts[i]);
            }
        }

        [Test]
        public void IoxWrite_InLogicOnlyMode_LatchesTheSame()
        {
            (LogicSim s, SimScriptResult r) = Run("mode logic-only\n" + Start + "iox write 0o103 0o101402");
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures));
            // ICW bits 1, 8, 9, 15 (2A50-reading.md "ICW, offset 3")
            Assert.That(s.Read("IERRIE_1"), Is.EqualTo(SimValue.High), s.Explain("IERRIE_1"));
            Assert.That(s.Read("SCEE_1"), Is.EqualTo(SimValue.High), s.Explain("SCEE_1"));
            Assert.That(s.Read("CARREN_1"), Is.EqualTo(SimValue.High), s.Explain("CARREN_1"));
            Assert.That(s.Read("HALF_1"), Is.EqualTo(SimValue.High), s.Explain("HALF_1"));
        }

        [Test]
        public void IoxToAnAddressNoCardAnswers_FailsAtTheFiveMicrosecondTimeout()
        {
            // 0o700: switch 15E all off puts the card at 100-107 octal (2A50-reading.md)
            (LogicSim s, SimScriptResult r) = Run(Start + "iox write 0o700 0o1");
            SimStepResult last = LastStep(r);
            Assert.That(last.Failed, Is.True, r.Steps);
            Assert.That(r.Failures[0], Does.Contain("BCON did not go active (0) within 5 us"));
            // t0 200 ns, then 5 us of waiting for CONNECT; the rest of the cycle is not played
            Assert.That(s.NowPs - last.TimePs, Is.EqualTo(200_000 + 5_000_000));
            Assert.That(r.Steps, Does.Contain("the IOX cycle stopped here"));
        }

        [Test]
        public void IoxRead_WithAWdaValue_DrivesBdUntilConnect_AndBadWordsAreRefused()
        {
            (_, SimScriptResult r) = Run(Start + "iox read 0o102 wda=0o7");
            Assert.That(r.Failures, Is.Empty, string.Join("\n", r.Failures));
            Assert.That(r.Steps, Does.Contain("WDA 0o7").And.Contain("BD = 0o7"));
            Assert.Throws<ArgumentException>(() => Run(Start + "iox read 0o102 wda"));
            Assert.Throws<ArgumentException>(() => Run(Start + "iox read 0o102 0o7"));
            Assert.Throws<ArgumentException>(() => Run(Start + "iox write 0o103 1 2"));
        }
    }
}
