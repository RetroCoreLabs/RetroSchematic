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
    /// "Why unknown" names only the inputs the X output depends on, not the other gates or
    /// flip-flops of the same package.
    /// </summary>
    [TestFixture]
    public class LogicSimWhyUnknownTests
    {
        private static readonly string CatalogFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        [Test]
        public void AGateOutput_NamesOnlyItsOwnInputs()
        {
            // 7400: gate 1 is 1A pin 1, 1B pin 2, 1Y pin 3; gate 2 is 2A pin 4, 2B pin 5, 2Y pin 6
            LogicSim s = new(Sheet("7400", "A1:U1.1", "B1:U1.2", "Y1:U1.3", "A2:U1.4", "B2:U1.5", "Y2:U1.6", "VCC:U1.14", "GND:U1.7"), new ChipCatalog(CatalogFolder));
            s.Set("B1", SimValue.High);
            s.Set("B2", SimValue.High);
            s.RunUntilStable(1_000_000);
            Assert.That(s.Read("Y1"), Is.EqualTo(SimValue.Unknown));
            string why = s.RootCauses("Y1");
            Assert.That(why, Does.Contain("A1"), why);
            Assert.That(why, Does.Not.Contain("A2"), why);
            string explain = s.Explain("U1.3");
            Assert.That(explain, Does.Contain("1A"), explain);
            Assert.That(explain, Does.Not.Contain("2A"), explain);
        }

        [Test]
        public void AFlipFlopOutput_NamesTheInputsBehindItsStoredBit_NotTheOtherFlipFlops()
        {
            // 7474: 1CLR 1, 1D 2, 1CK 3, 1PR 4, 1Q 5; 2D 12, 2CK 11 (the other flip-flop)
            LogicSim s = new(Sheet("7474", "CLR1:U1.1", "D1:U1.2", "CK1:U1.3", "PR1:U1.4", "Q1:U1.5", "D2:U1.12", "CK2:U1.11", "VCC:U1.14", "GND:U1.7"), new ChipCatalog(CatalogFolder));
            s.Set("CLR1", SimValue.High);
            s.Set("PR1", SimValue.High);
            s.RunUntilStable(1_000_000);
            Assert.That(s.Read("Q1"), Is.EqualTo(SimValue.Unknown));
            string why = s.RootCauses("Q1");
            Assert.That(why, Does.Contain("D1"), why);
            Assert.That(why, Does.Contain("CK1"), why);
            Assert.That(why, Does.Not.Contain("D2"), why);
            Assert.That(why, Does.Not.Contain("CK2"), why);
            Assert.That(why, Does.Not.Contain("FF2"), why);
        }

        private static Netlist Sheet(string type, params string[] nets)
        {
            Netlist n = new() { Format = "nd-netlist", FormatVersion = 1 };
            n.Parts.Add(new Part { Ref = "U1", Type = type });
            for (int i = 0; i < nets.Length; i++)
            {
                int colon = nets[i].IndexOf(':');
                Net net = new() { Name = nets[i].Substring(0, colon), Active = ActiveLevel.None };
                net.Pins.Add(new PinReference { At = nets[i].Substring(colon + 1), Confidence = Confidence.Read });
                n.Nets.Add(net);
            }
            return n;
        }
    }
}
