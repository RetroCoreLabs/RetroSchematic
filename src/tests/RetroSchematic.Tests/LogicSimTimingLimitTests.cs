//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.IO;
using System.Text.Json;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// Setup, hold and pulse-width limits (timingLimits in the chip files) checked by the
    /// simulator: a 7474 with the SN7474 limits of 7474.json (TI TTL Data Book 1976, 6-46..6-48:
    /// setup 20 ns, hold 5 ns, clock high 30 ns, clock low 37 ns, preset and clear low 30 ns) and a
    /// 74LS74A with the SN74LS74A set of 74LS74.json (6-56, 6-57: setup 25 ns for high-level data,
    /// 20 ns for low-level data, hold 5 ns, clock high 25 ns).
    /// </summary>
    [TestFixture]
    public class LogicSimTimingLimitTests
    {
        private static readonly string CatalogFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        private const long Ns = 1000;

        [Test]
        public void TheLimitsUsed_AreTheChipFilesOwn()
        {
            JsonElement ff = Limits("7474.json", null);
            Assert.That(Min(ff, "setup", "D"), Is.EqualTo(20));
            Assert.That(Min(ff, "hold", "D"), Is.EqualTo(5));
            Assert.That(Min(ff, "pulse width low", "CK"), Is.EqualTo(37));
            Assert.That(Min(ff, "pulse width low", "/PR"), Is.EqualTo(30));
            JsonElement ls = Limits("74LS74.json", "A");
            Assert.That(Min(ls, "setup", "D (high-level data)"), Is.EqualTo(25));
            Assert.That(Min(ls, "setup", "D (low-level data)"), Is.EqualTo(20));
        }

        [Test]
        public void A7474_DataChanged10nsBeforeTheClock_IsASetupFault()
        {
            LogicSim s = Ready("7474");
            Change(s, "P.2", 1, 10);
            Change(s, "P.3", 1, 100);
            Assert.That(s.TimingFaults.Count, Is.EqualTo(1), Faults(s));
            SimTimingFault f = s.TimingFaults[0];
            Assert.That(f.Chip, Is.EqualTo("U1"));
            Assert.That(f.Pin, Is.EqualTo("U1.2 (1D)"));
            Assert.That(f.What, Is.EqualTo("setup to 1CK rising"));
            Assert.That(f.LimitNs, Is.EqualTo(20));
            Assert.That(f.MeasuredPs, Is.EqualTo(10 * Ns));
            Assert.That(f.TimePs, Is.EqualTo(110 * Ns));
        }

        [Test]
        public void A7474_DataChanged25nsBeforeTheClock_IsNoFault()
        {
            LogicSim s = Ready("7474");
            Change(s, "P.2", 1, 25);
            Change(s, "P.3", 1, 100);
            Assert.That(s.TimingFaults, Is.Empty, Faults(s));
        }

        [Test]
        public void A7474_DataChanged3nsAfterTheClock_IsAHoldFault()
        {
            LogicSim s = Ready("7474");
            Change(s, "P.3", 1, 3);
            Change(s, "P.2", 1, 100);
            Assert.That(s.TimingFaults.Count, Is.EqualTo(1), Faults(s));
            Assert.That(s.TimingFaults[0].What, Is.EqualTo("hold to 1CK rising"));
            Assert.That(s.TimingFaults[0].LimitNs, Is.EqualTo(5));
            Assert.That(s.TimingFaults[0].MeasuredPs, Is.EqualTo(3 * Ns));
        }

        [Test]
        public void A7474_ClockLowFor30ns_IsAPulseWidthFault()
        {
            LogicSim s = Ready("7474");
            Change(s, "P.3", 1, 100);
            Change(s, "P.3", 0, 30);
            Change(s, "P.3", 1, 100);
            Assert.That(s.TimingFaults.Count, Is.EqualTo(1), Faults(s));
            Assert.That(s.TimingFaults[0].Pin, Is.EqualTo("U1.3 (1CK)"));
            Assert.That(s.TimingFaults[0].What, Is.EqualTo("pulse width low"));
            Assert.That(s.TimingFaults[0].LimitNs, Is.EqualTo(37));
            Assert.That(s.TimingFaults[0].MeasuredPs, Is.EqualTo(30 * Ns));
        }

        [Test]
        public void A7474_PresetLowFor20ns_IsAPulseWidthFault()
        {
            LogicSim s = Ready("7474");
            Change(s, "P.4", 0, 20);
            Change(s, "P.4", 1, 100);
            Assert.That(s.TimingFaults.Count, Is.EqualTo(1), Faults(s));
            Assert.That(s.TimingFaults[0].Pin, Is.EqualTo("U1.4 (/1PR)"));
            Assert.That(s.TimingFaults[0].LimitNs, Is.EqualTo(30));
            Assert.That(s.TimingFaults[0].MeasuredPs, Is.EqualTo(20 * Ns));
        }

        [Test]
        public void A74LS74A_HighLevelData22nsBefore_IsAFault_LowLevelDataIsNot()
        {
            // high-level data: 25 ns needed, 22 ns given
            LogicSim s = Ready("74LS74A");
            Change(s, "P.2", 1, 22);
            Change(s, "P.3", 1, 100);
            Assert.That(s.TimingFaults.Count, Is.EqualTo(1), Faults(s));
            Assert.That(s.TimingFaults[0].What, Is.EqualTo("setup (high-level data) to 1CK rising"));
            Assert.That(s.TimingFaults[0].LimitNs, Is.EqualTo(25));
            Assert.That(s.TimingFaults[0].MeasuredPs, Is.EqualTo(22 * Ns));

            // low-level data: 20 ns needed, 22 ns given
            LogicSim t = Ready("74LS74A", 1);
            Change(t, "P.2", 0, 22);
            Change(t, "P.3", 1, 100);
            Assert.That(t.TimingFaults, Is.Empty, Faults(t));
        }

        [Test]
        public void AChangeFromX_IsNotMeasured()
        {
            // D comes out of X (not driven) 2 ns before the clock: its time is not known, so no fault
            LogicSim s = Ready("7474");
            s.Set("P.2", SimValue.NotDriven);
            s.RunFor(100 * Ns);
            Change(s, "P.2", 1, 2);
            Change(s, "P.3", 1, 100);
            Assert.That(s.TimingFaults, Is.Empty, Faults(s));
        }

        [Test]
        public void LimitsThatAreNotChecked_AreNamed()
        {
            // the 7474's clock frequency is checked now; the 74161's "pulse width" of pin word
            // "CLOCK" gives no level, so it is named
            LogicSim s = Ready("7474");
            for (int i = 0; i < s.TimingLimitsNotChecked.Count; i++)
                Assert.That(s.TimingLimitsNotChecked[i], Does.Not.StartWith("7474: max clock frequency"));
            System.Collections.Generic.List<string> notChecked = new();
            ChipInfo counter = new ChipCatalog(CatalogFolder).Get("74161")!;
            ChipTimingLimits.Read(Path.Combine(CatalogFolder, "chips", "74161.json"), null, counter.Pins, notChecked);
            bool named = false;
            for (int i = 0; i < notChecked.Count; i++)
                named |= notChecked[i].StartsWith("pulse width CLOCK: ", StringComparison.Ordinal);
            Assert.That(named, Is.True, string.Join("\n", notChecked));
        }

        [Test]
        public void LogicOnlyMode_ChecksNoLimits()
        {
            LogicSim s = new(Sheet("7474"), new ChipCatalog(CatalogFolder), SimMode.LogicOnly);
            Assert.That(SimScript.Run(s, "set P.1 1\nset P.4 1\nset P.3 0\nset P.2 0\nwait 1 ns\nset P.2 1\nset P.3 1\nwait 1 ns").Failures, Is.Empty);
            Assert.That(s.TimingFaults, Is.Empty);
            Assert.Throws<ArgumentException>(() => SimScript.Run(s, "expect no timing faults"));
        }

        [Test]
        public void TheScriptStep_FailsOnAFault_AndTheResultAndJsonListIt()
        {
            LogicSim s = new(Sheet("7474"), new ChipCatalog(CatalogFolder));
            SimScriptResult ok = SimScript.Run(s, "set P.1 1\nset P.4 1\nset P.3 0\nset P.2 0\nwait 100 ns\nset P.2 1\nwait 30 ns\nset P.3 1\nwait 100 ns\nexpect no timing faults");
            Assert.That(ok.Failures, Is.Empty, ok.Steps);
            Assert.That(ok.Steps, Does.Contain("ok, no timing faults"));

            LogicSim t = new(Sheet("7474"), new ChipCatalog(CatalogFolder));
            SimScriptResult bad = SimScript.Run(t, "set P.1 1\nset P.4 1\nset P.3 0\nset P.2 0\nwait 100 ns\nset P.2 1\nwait 10 ns\nset P.3 1\nwait 100 ns\nexpect no timing faults");
            Assert.That(bad.Failures.Count, Is.EqualTo(1));
            Assert.That(bad.Failures[0], Does.Contain("1 timing fault(s)").And.Contain("U1 (7474) pin U1.2 (1D), setup to 1CK rising: at least 20 ns needed, 10 ns measured"));
            Assert.That(bad.TimingFaults.Count, Is.EqualTo(1));
            using JsonDocument doc = JsonDocument.Parse(SimScriptJson.Write(t, bad, "test"));
            JsonElement faults = doc.RootElement.GetProperty("timingFaults");
            Assert.That(faults.GetArrayLength(), Is.EqualTo(1));
            Assert.That(faults[0].GetProperty("chip").GetString(), Is.EqualTo("U1"));
            Assert.That(faults[0].GetProperty("limitNs").GetDouble(), Is.EqualTo(20));
            Assert.That(faults[0].GetProperty("measuredPs").GetInt64(), Is.EqualTo(10 * Ns));
            Assert.That(faults[0].GetProperty("timePs").GetInt64(), Is.EqualTo(110 * Ns));
        }

        [Test]
        public void A7474_ClockRisingAgainAfter66ns_IsAClockPeriodFault_After80nsItIsNot()
        {
            // 7474.json: max clock frequency, min 15 MHz -> rising edges at least 66.67 ns apart.
            // High 31 ns and low 35 ns: the low pulse (37 ns) is short as well
            LogicSim s = Ready("7474");
            Change(s, "P.3", 1, 31);
            Change(s, "P.3", 0, 35);
            Change(s, "P.3", 1, 100);
            SimTimingFault? period = null;
            for (int i = 0; i < s.TimingFaults.Count; i++)
            {
                if (s.TimingFaults[i].What.StartsWith("clock period", StringComparison.Ordinal))
                    period = s.TimingFaults[i];
            }
            Assert.That(period, Is.Not.Null, Faults(s));
            Assert.That(period!.What, Is.EqualTo("clock period (from the max clock frequency)"));
            Assert.That(period.Pin, Is.EqualTo("U1.3 (1CK)"));
            Assert.That(period.LimitNs, Is.EqualTo(1000.0 / 15).Within(0.001));
            Assert.That(period.MeasuredPs, Is.EqualTo(66 * Ns));
            Assert.That(s.TimingFaults.Count, Is.EqualTo(2), Faults(s));

            // 40 ns high, 40 ns low: 80 ns apart, nothing broken
            LogicSim t = Ready("7474");
            Change(t, "P.3", 1, 40);
            Change(t, "P.3", 0, 40);
            Change(t, "P.3", 1, 40);
            Change(t, "P.3", 0, 100);
            Assert.That(t.TimingFaults, Is.Empty, Faults(t));
        }

        [Test]
        public void AClockPeriodEntry_IsAClockPeriodCheck_ACycleTimeIsNamed()
        {
            // Z80A_CTC.json: "clock period", pin CLK, 250 ns (TcC); the CLK/TRG entry has no minimum
            ChipCatalog catalog = new(CatalogFolder);
            System.Collections.Generic.List<TimingLimitCheck> into = new();
            ChipInfo ctc = catalog.Get("Z80A_CTC")!;
            Assert.That(ChipTimingLimits.Resolve("clock period", "CLK", "", 250, ctc.Pins, into), Is.Empty);
            Assert.That(into.Count, Is.EqualTo(1));
            Assert.That(into[0].Kind, Is.EqualTo(TimingLimitKind.ClockPeriod));
            Assert.That(into[0].What, Is.EqualTo("clock period"));
            Assert.That(into[0].MinNs, Is.EqualTo(250));

            // TMS4030.json: two cycle times on CE (470 and 710 ns) by the kind of cycle: not checked
            into.Clear();
            Assert.That(ChipTimingLimits.Resolve("cycleTime", "CE", "", 470, catalog.Get("TMS4030")!.Pins, into), Does.StartWith("not a kind the simulator checks"));
            Assert.That(into, Is.Empty);
        }

        [Test]
        public void APulseWidthWithTheLevelInThePinWord_IsChecked_OneWithNoLevelIsNamed()
        {
            // 74107.json (TI 1976): "pulse width", pin "CLK high" 20 ns, "CLK low" 47 ns, "/CLR low" 25 ns;
            // the dual part gives one check per section
            ChipCatalog catalog = new(CatalogFolder);
            ChipInfo jk = catalog.Get("74107")!;
            System.Collections.Generic.List<string> notChecked = new();
            System.Collections.Generic.List<TimingLimitCheck> checks = ChipTimingLimits.Read(Path.Combine(CatalogFolder, "chips", "74107.json"), null, jk.Pins, notChecked);
            int high = 0;
            int low = 0;
            for (int i = 0; i < checks.Count; i++)
            {
                if (checks[i].Kind == TimingLimitKind.PulseWidthHigh && jk.Pins[checks[i].Pin].Key.EndsWith("CLK", StringComparison.Ordinal) && checks[i].MinNs == 20)
                    high++;
                if (checks[i].Kind == TimingLimitKind.PulseWidthLow && jk.Pins[checks[i].Pin].Key.StartsWith("/", StringComparison.Ordinal) && checks[i].MinNs == 25)
                    low++;
            }
            Assert.That(high, Is.EqualTo(2), string.Join("\n", notChecked));
            Assert.That(low, Is.EqualTo(2), string.Join("\n", notChecked));

            // the datasheet's symbol in brackets after the level is left out: 2107B "CE high (tCE)"
            System.Collections.Generic.List<TimingLimitCheck> into = new();
            ChipInfo ram = catalog.Get("2107B")!;
            Assert.That(ChipTimingLimits.Resolve("pulseWidth", "CE high (tCE)", "", 230, ram.Pins, into), Is.Empty);
            Assert.That(into.Count, Is.EqualTo(1));
            Assert.That(into[0].Kind, Is.EqualTo(TimingLimitKind.PulseWidthHigh));
            Assert.That(ram.Pins[into[0].Pin].Key, Is.EqualTo("CE"));

            // no level in the pin word: named, not guessed (74161 "CLOCK")
            into.Clear();
            Assert.That(ChipTimingLimits.Resolve("pulse width", "CLOCK", "", 25, catalog.Get("74161")!.Pins, into), Does.Contain("does not end in high or low"));
            Assert.That(into, Is.Empty);
        }

        // a flip-flop with CLR and PR high, CK and D at a known level for 100 ns
        private static LogicSim Ready(string type, int data = 0)
        {
            LogicSim s = new(Sheet(type), new ChipCatalog(CatalogFolder));
            s.Set("P.1", SimValue.High);
            s.Set("P.4", SimValue.High);
            s.Set("P.3", SimValue.Low);
            s.Set("P.2", data == 1 ? SimValue.High : SimValue.Low);
            s.RunFor(100 * Ns);
            Assert.That(s.TimingFaults, Is.Empty);
            return s;
        }

        // sets a connector pin now, then runs on for a number of ns
        private static void Change(LogicSim s, string pin, int v, long ns)
        {
            s.Set(pin, v == 1 ? SimValue.High : SimValue.Low);
            s.RunFor(ns * Ns);
        }

        private static Netlist Sheet(string type)
        {
            Netlist n = new() { Format = "nd-netlist", FormatVersion = 1 };
            n.Parts.Add(new Part { Ref = "U1", Type = type });
            string[] nets = { "CLR:U1.1 P.1", "D:U1.2 P.2", "CK:U1.3 P.3", "PR:U1.4 P.4", "Q:U1.5", "QN:U1.6", "VCC:U1.14", "GND:U1.7" };
            for (int i = 0; i < nets.Length; i++)
            {
                int colon = nets[i].IndexOf(':');
                Net net = new() { Name = nets[i].Substring(0, colon), Active = ActiveLevel.None };
                string[] pins = nets[i].Substring(colon + 1).Split(' ');
                for (int k = 0; k < pins.Length; k++)
                    net.Pins.Add(new PinReference { At = pins[k], Confidence = Confidence.Read });
                n.Nets.Add(net);
            }
            return n;
        }

        private static string Faults(LogicSim s)
        {
            string text = "";
            for (int i = 0; i < s.TimingFaults.Count; i++)
                text += s.TimingFaults[i] + "\n";
            return text;
        }

        private static JsonElement Limits(string file, string? revision)
        {
            using JsonDocument doc = JsonDocument.Parse(File.ReadAllText(Path.Combine(CatalogFolder, "chips", file)));
            JsonElement root = doc.RootElement;
            if (revision != null)
            {
                JsonElement revs = root.GetProperty("revisions");
                for (int i = 0; i < revs.GetArrayLength(); i++)
                {
                    if (revs[i].GetProperty("revision").GetString() == revision)
                        return revs[i].GetProperty("timingLimits").Clone();
                }
                Assert.Fail("no revision " + revision);
            }
            return root.GetProperty("timingLimits").Clone();
        }

        private static double Min(JsonElement limits, string what, string pin)
        {
            for (int i = 0; i < limits.GetArrayLength(); i++)
            {
                if (limits[i].GetProperty("what").GetString() == what && limits[i].GetProperty("pin").GetString() == pin)
                    return limits[i].GetProperty("minNs").GetDouble();
            }
            return -1;
        }
    }
}
