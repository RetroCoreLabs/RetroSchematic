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
    /// The 74123 retrigger lockout, TI SN54122 datasheet (SDLS043) page 2, note to Figure 1:
    /// "Retrigger pulses starting before 0.22 Cext (in picofarads) nanoseconds after the initial
    /// trigger pulse will be ignored and the output duration will remain unchanged." With Cext
    /// 10 nF the lockout is 0.22 x 10000 = 2200 ns.
    /// </summary>
    [TestFixture]
    public class LogicSimRetriggerTests
    {
        private static readonly string CatalogFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        private const long Ns = 1000;

        [Test]
        public void ARetriggerInsideTheLockout_IsIgnored()
        {
            long plain = PulseEnd(-1);
            Assert.That(PulseEnd(1000), Is.EqualTo(plain), "a retrigger 1000 ns after the trigger, inside 2200 ns, changes nothing");
            Assert.That(PulseEnd(2100), Is.EqualTo(plain), "2100 ns is still inside");
        }

        [Test]
        public void ARetriggerAfterTheLockout_RestartsThePulse()
        {
            long plain = PulseEnd(-1);
            Assert.That(PulseEnd(3000), Is.EqualTo(plain + 3000 * Ns), "the pulse ends tw after the retrigger");
            Assert.That(PulseEnd(2200), Is.EqualTo(plain + 2200 * Ns), "at 2200 ns the retrigger is no longer before the lockout end");
        }

        [Test]
        public void TheLockout_IsNamedInTheNotes()
        {
            LogicSim s = Sheet();
            Assert.That(string.Join("\n", s.Notes), Does.Contain("U1 P1: a retrigger sooner than 2200 ns = 0.22 x C1 10000 pF"));
        }

        // triggers on B rising at 100 ns, retriggers (B falls and rises again) at a time after the
        // trigger (-1: never), and gives the time Q falls
        private static long PulseEnd(long retriggerNs)
        {
            LogicSim s = Sheet();
            s.Set("P.1", SimValue.Low);
            s.Set("P.2", SimValue.Low);
            s.Set("P.3", SimValue.High);
            s.RunFor(100 * Ns);
            s.Set("P.2", SimValue.High);
            if (retriggerNs >= 0)
            {
                s.RunFor(retriggerNs * Ns - 100 * Ns);
                s.Set("P.2", SimValue.Low);
                s.RunFor(100 * Ns);
                s.Set("P.2", SimValue.High);
            }
            Assert.That(s.RunUntilStable(1_000_000_000), Is.True);
            long fall = -1;
            for (int i = 0; i < s.Changes.Count; i++)
            {
                if (s.Changes[i].Net == "Q" && s.Changes[i].Value == SimValue.Low && s.Changes[i].TimePs > 100 * Ns)
                    fall = s.Changes[i].TimePs;
            }
            Assert.That(fall, Is.GreaterThan(0), s.Explain("Q"));
            return fall;
        }

        private static LogicSim Sheet()
        {
            Netlist n = new() { Format = "nd-netlist", FormatVersion = 1 };
            n.Parts.Add(new Part { Ref = "U1", Type = "74123" });
            n.Parts.Add(new Part { Ref = "R1", Type = "R", Value = "10k" });
            n.Parts.Add(new Part { Ref = "C1", Type = "C", Value = "10nF" });
            string[] nets = { "A:U1.1 P.1", "B:U1.2 P.2", "CLR:U1.3 P.3", "QN:U1.4", "Q:U1.13", "CX:U1.14 C1.1", "RCX:U1.15 C1.2 R1.2", "VCC:U1.16 R1.1", "GND:U1.8" };
            for (int i = 0; i < nets.Length; i++)
            {
                int colon = nets[i].IndexOf(':');
                Net net = new() { Name = nets[i].Substring(0, colon), Active = ActiveLevel.None };
                string[] pins = nets[i].Substring(colon + 1).Split(' ', StringSplitOptions.RemoveEmptyEntries);
                for (int k = 0; k < pins.Length; k++)
                    net.Pins.Add(new PinReference { At = pins[k], Confidence = Confidence.Read });
                n.Nets.Add(net);
            }
            return new LogicSim(n, new ChipCatalog(CatalogFolder));
        }
    }
}
