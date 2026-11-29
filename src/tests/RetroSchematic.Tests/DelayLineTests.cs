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
    /// The DC10-35T delay line (catalog/chips/DC1035T.json, pins and tap times from ND-13.003.01
    /// page 57 and the NORD-10 drawings): each tap is the input delayed by its time, and a pulse
    /// shorter than the delay still comes out (a passive line, transport delay).
    /// </summary>
    [TestFixture]
    public class DelayLineTests
    {
        private static readonly string CatalogFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        [TestCase(2, 10)]
        [TestCase(6, 50)]
        [TestCase(12, 60)]
        [TestCase(9, 90)]
        [TestCase(8, 100)]
        public void EachTap_IsTheInputDelayedByItsTime(int pin, int ns)
        {
            LogicSim s = Line(pin);
            s.Set("IN", SimValue.High);
            s.RunFor(ns * 1000L - 1);
            Assert.That(s.Read("T"), Is.EqualTo(SimValue.Low));
            s.RunFor(1);
            Assert.That(s.Read("T"), Is.EqualTo(SimValue.High));
        }

        [Test]
        public void APulseShorterThanTheDelay_StillComesOut()
        {
            // a 5 ns pulse into the 50 ns tap: out from 50 to 55 ns
            LogicSim s = Line(6);
            s.Set("IN", SimValue.High);
            s.RunFor(5_000);
            s.Set("IN", SimValue.Low);
            s.RunFor(45_000);
            Assert.That(s.Read("T"), Is.EqualTo(SimValue.High));
            s.RunFor(5_000);
            Assert.That(s.Read("T"), Is.EqualTo(SimValue.Low));
        }

        [Test]
        public void TheFile_HasNoSupplyPin()
        {
            ChipInfo chip = new ChipCatalog(CatalogFolder).Get("DC1035T")!;
            int power = 0;
            for (int i = 0; i < chip.Pins.Count; i++)
                power += chip.Pins[i].Role == "power" ? 1 : 0;
            Assert.That(power, Is.EqualTo(0));
            Assert.That(chip.Pins.Count, Is.EqualTo(13));
        }

        private static LogicSim Line(int tapPin)
        {
            Netlist n = new() { Format = "nd-netlist", FormatVersion = 1 };
            n.Parts.Add(new Part { Ref = "D1", Type = "DC1035T" });
            string[] nets = { "IN:D1.1", "T:D1." + tapPin.ToString(System.Globalization.CultureInfo.InvariantCulture), "GND:D1.7" };
            for (int i = 0; i < nets.Length; i++)
            {
                int colon = nets[i].IndexOf(':');
                Net net = new() { Name = nets[i].Substring(0, colon), Active = ActiveLevel.None };
                net.Pins.Add(new PinReference { At = nets[i].Substring(colon + 1), Confidence = Confidence.Read });
                n.Nets.Add(net);
            }
            LogicSim s = new(n, new ChipCatalog(CatalogFolder));
            s.Set("IN", SimValue.Low);
            Assert.That(s.RunUntilStable(1_000_000), Is.True);
            Assert.That(s.Read("T"), Is.EqualTo(SimValue.Low));
            return s;
        }
    }
}
