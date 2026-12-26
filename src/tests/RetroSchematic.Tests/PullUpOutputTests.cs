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
    /// The output kind <c>open-collector-pull-up</c> (catalog/chips/FORMAT.md, Pins): an open
    /// collector with a pull-up resistor inside the chip, which other parts may pull low. The
    /// 7447's BI/RBO pin is one (TI TTL Data Book 1976, pages 7-23 and 7-26): blanking input and
    /// ripple-blanking output on one pin.
    /// </summary>
    [TestFixture]
    public class PullUpOutputTests
    {
        private static readonly string CatalogFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        // one 7447 with every input on a line of its own and segment a pulled up by a resistor;
        // BI/RBO (pin 4) is on a line with NO resistor on the card
        private static LogicSim Chip()
        {
            Netlist n = new() { Format = "nd-netlist", FormatVersion = 1 };
            n.Parts.Add(new Part { Ref = "U1", Type = "7447" });
            n.Parts.Add(new Part { Ref = "R1", Type = "R", Value = "1k" });
            string[] nets = { "A:U1.7", "B:U1.1", "C:U1.2", "D:U1.6", "LT:U1.3", "RBI:U1.5", "BIRBO:U1.4", "SEGA:U1.13,R1.1", "+5V:U1.16,R1.2", "GND:U1.8" };
            for (int i = 0; i < nets.Length; i++)
            {
                int colon = nets[i].IndexOf(':');
                Net net = new() { Name = nets[i].Substring(0, colon), Active = ActiveLevel.None };
                string[] pins = nets[i].Substring(colon + 1).Split(',');
                for (int k = 0; k < pins.Length; k++)
                    net.Pins.Add(new PinReference { At = pins[k], Confidence = Confidence.Read });
                n.Nets.Add(net);
            }
            LogicSim s = new(n, new ChipCatalog(CatalogFolder));
            s.Set("LT", SimValue.High);
            s.Set("RBI", SimValue.High);
            s.Set("A", SimValue.Low);
            s.Set("B", SimValue.Low);
            s.Set("C", SimValue.Low);
            s.Set("D", SimValue.Low);
            Assert.That(s.RunUntilStable(1_000_000), Is.True);
            return s;
        }

        [Test]
        public void TheFilesPinIsOfTheNewKind()
        {
            ChipInfo chip = new ChipCatalog(CatalogFolder).Get("7447")!;
            Assert.That(chip, Is.Not.Null);
            ChipPin? pin = chip.Pins.Find(p => p.Name == "BI/RBO");
            Assert.That(pin, Is.Not.Null);
            Assert.That((pin!.Number, pin.Role, pin.OutputType), Is.EqualTo((4, "output", "open-collector-pull-up")));
        }

        [Test]
        public void WithNothingPullingItLow_TheLineIsHigh_WithNoResistorOnTheCard()
        {
            // code 0 with RBI high: a zero is shown, BI/RBO is let go and its own resistor holds it high
            LogicSim s = Chip();
            Assert.That(s.Read("BIRBO"), Is.EqualTo(SimValue.High));
            Assert.That(s.Read("SEGA"), Is.EqualTo(SimValue.Low), "segment a is on for a zero");
        }

        [Test]
        public void TheChipPullsItLow_ForAZeroWithRippleBlanking()
        {
            // function table note 3: RBI and A, B, C, D low with LT high: every segment off, BI/RBO low
            LogicSim s = Chip();
            s.Set("RBI", SimValue.Low);
            Assert.That(s.RunUntilStable(1_000_000), Is.True);
            Assert.That(s.Read("BIRBO"), Is.EqualTo(SimValue.Low));
            Assert.That(s.Read("SEGA"), Is.EqualTo(SimValue.High), "segment a is off: only its resistor is on the line");
        }

        [Test]
        public void PulledLowFromOutside_ItBlanksTheSegments()
        {
            // function table note 2: a low put on BI/RBO turns every segment off whatever the inputs
            LogicSim s = Chip();
            s.Set("BIRBO", SimValue.Low);
            Assert.That(s.RunUntilStable(1_000_000), Is.True);
            Assert.That(s.Read("SEGA"), Is.EqualTo(SimValue.High));
        }
    }
}
