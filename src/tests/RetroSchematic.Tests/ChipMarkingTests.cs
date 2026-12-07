//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// Chip prints taken apart: maker, type numbers, package, date and country (prints from card 1002).
    /// </summary>
    [TestFixture]
    public sealed class ChipMarkingTests
    {
        [Test]
        public void ANationalRam_IsThe74189_WithItsOwnNumberBeside_AndAThreeDigitDate()
        {
            ChipMarking m = ChipMarking.Decode("DM8599N DM74189N /730", 1970);
            Assert.That(m.Type, Is.EqualTo("74189"), "the 74 number, not National's own number on the first line");
            Assert.That(m.Types, Is.EqualTo(new List<string> { "8599", "74189" }));
            Assert.That(m.Maker, Is.EqualTo("National Semiconductor"));
            Assert.That((m.Year, m.Week), Is.EqualTo((1977, 30)));
            Assert.That(m.Describe(), Does.Contain("SNOA039C"), "the date rule names its source");
        }

        [Test]
        public void AThreeDigitDate_WithoutADecade_LeavesTheYearOpen()
        {
            ChipMarking m = ChipMarking.Decode("DM8599N DM74189N /730");
            Assert.That((m.Year, m.Week), Is.EqualTo((0, 30)));
            Assert.That(m.Describe(), Does.Contain("a year ending in 7"));
        }

        [Test]
        public void ATiChip_GivesMakerTypePackageAndDate_AndKeepsWhatIsNotUnderstood()
        {
            ChipMarking m = ChipMarking.Decode("SN74161N UK 7827");
            Assert.That((m.Maker, m.Type, m.Year, m.Week), Is.EqualTo(("Texas Instruments", "74161", 1978, 27)));
            string d = m.Describe();
            Assert.That(d, Does.Contain("package: N = plastic DIP"));
            Assert.That(d, Does.Contain("not understood: UK"));
        }

        [Test]
        public void AFairchildChip_KeepsTheAOfTheType_AndTheCountry()
        {
            ChipMarking m = ChipMarking.Decode("F 74157PC 7827 INDONESIA");
            Assert.That((m.Type, m.Year), Is.EqualTo(("74157", 1978)));
            Assert.That(m.Describe(), Does.Contain("made in: INDONESIA"));
            Assert.That(ChipMarking.Decode("SN74151AN F 7718").Type, Is.EqualTo("74151A"));
            Assert.That(ChipMarking.Decode("DS8831N 7833").Type, Is.EqualTo("8831"));
        }

        [Test]
        public void TheBoardsDecade_ComesFromItsFourDigitDates()
        {
            Assert.That(ChipMarking.BoardDecade(new List<string?> { "SN7404N G7827", "DM8599N DM74189N /730", null }), Is.EqualTo(1970));
            Assert.That(ChipMarking.BoardDecade(new List<string?> { "DM8599N DM74189N /730" }), Is.EqualTo(0));
        }
    }
}
