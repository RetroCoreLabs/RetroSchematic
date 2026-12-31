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
    /// Chip revisions in one chip file (catalog/chips/FORMAT.md, Revisions): the drawing's exact
    /// type (74LS74A) picks the revision set of the part's file, and the simulator takes that set's
    /// delays; the plain part keeps only the default set.
    /// </summary>
    [TestFixture]
    public class ChipRevisionTests
    {
        private static readonly string CatalogFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        [Test]
        public void A74LS74A_IsReadFromThe74LS74File_RevisionA()
        {
            ChipInfo chip = new ChipCatalog(CatalogFolder).Get("74LS74A")!;
            Assert.That(chip, Is.Not.Null);
            Assert.That(chip.ReadFrom, Is.EqualTo("74LS74"));
            Assert.That(chip.Revision, Is.EqualTo("A"));
            Assert.That(chip.DelaysNotOwn, Is.False);
        }

        [Test]
        public void ARevisionTheFileDoesNotList_IsNotFound()
        {
            Assert.That(new ChipCatalog(CatalogFolder).Get("74LS74B"), Is.Null);
        }

        [Test]
        public void A74LS74A_RunsWithTheRevisionADelay()
        {
            // TI 1976 book page 6-57, SN74LS74A: clock to Q tPLH typ 13 ns
            LogicSim s = Run("74LS74A");
            s.RunFor(12_999);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Low));
            s.RunFor(1);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.High));
        }

        [Test]
        public void APlain74LS74_HasNoFiguresOfItsOwn_AndTakesTheUnitDelay()
        {
            // the 1976 book lists only the SN74LS74A, so the plain part's delays are not known
            LogicSim s = Run("74LS74");
            s.RunFor(1_000);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.High));
            bool named = false;
            for (int i = 0; i < s.Notes.Count; i++)
                named |= s.Notes[i].Contains("74LS74", StringComparison.Ordinal) && s.Notes[i].Contains("1 ns", StringComparison.Ordinal);
            Assert.That(named, Is.True, string.Join(Environment.NewLine, s.Notes));
        }

        [Test]
        public void EveryRevisionSet_NamesItsLetterPartAndSources()
        {
            string[] files = Directory.GetFiles(Path.Combine(CatalogFolder, "chips"), "*.json");
            int sets = 0;
            for (int f = 0; f < files.Length; f++)
            {
                using JsonDocument doc = JsonDocument.Parse(File.ReadAllText(files[f]));
                if (!doc.RootElement.TryGetProperty("revisions", out JsonElement list))
                    continue;
                string id = doc.RootElement.GetProperty("id").GetString()!;
                for (int i = 0; i < list.GetArrayLength(); i++)
                {
                    JsonElement r = list[i];
                    string letter = r.GetProperty("revision").GetString()!;
                    Assert.That(r.GetProperty("part").GetString(), Is.EqualTo(id + letter), files[f]);
                    Assert.That(r.GetProperty("sources").GetArrayLength(), Is.GreaterThan(0), files[f]);
                    Assert.That(new ChipCatalog(CatalogFolder).Get(id + letter)!.Revision, Is.EqualTo(letter), files[f]);
                    sets++;
                }
            }
            // 2026-12-26: four sets added from their datasheets: 8820A (National 1974), 74LS161A
            // and 74LS163A (TI 1976), 74LS257A (TI 1976): 9 -> 13
            // 2026-12-26: the A set of 3341 (Fairchild 1975, one sheet for 3341 and 3341A): 13 -> 14
            // 2026-12-26: the A set of 7447 (the TI 1976 book lists only the SN7447A): 14 -> 15
            // 2026-12-31: the A set of 74F157 (the Fairchild 1985 book lists only the 74F157A; the
            // part with no letter is read from the 1981 book): 15 -> 16
            // 2026-12-31: the A sets of 74F151 and 74F251 (the Fairchild 1985 book lists only the
            // lettered parts; the parts with no letter are read from the 1981 book): 16 -> 18
            // 2026-12-31: the A set of 63S081 (Monolithic Memories 1985: the 63S081A differs in its
            // address access time only): 18 -> 19
            Assert.That(sets, Is.EqualTo(19));
        }

        private static LogicSim Run(string type)
        {
            Netlist n = new() { Format = "nd-netlist", FormatVersion = 1 };
            n.Parts.Add(new Part { Ref = "U1", Type = type });
            string[] nets = { "CLR:U1.1", "D:U1.2", "CK:U1.3", "PR:U1.4", "Q:U1.5", "VCC:U1.14", "GND:U1.7" };
            for (int i = 0; i < nets.Length; i++)
            {
                int colon = nets[i].IndexOf(':');
                Net net = new() { Name = nets[i].Substring(0, colon), Active = ActiveLevel.None };
                net.Pins.Add(new PinReference { At = nets[i].Substring(colon + 1), Confidence = Confidence.Read });
                n.Nets.Add(net);
            }
            LogicSim s = new(n, new ChipCatalog(CatalogFolder));
            s.Set("CLR", SimValue.High);
            s.Set("PR", SimValue.Low);
            s.Set("D", SimValue.Low);
            s.Set("CK", SimValue.Low);
            Assert.That(s.RunUntilStable(1_000_000), Is.True);
            s.Set("PR", SimValue.High);
            Assert.That(s.RunUntilStable(1_000_000), Is.True);
            s.Set("D", SimValue.High);
            Assert.That(s.RunUntilStable(1_000_000), Is.True);
            s.Set("CLR", SimValue.Low);
            Assert.That(s.RunUntilStable(1_000_000), Is.True);
            s.Set("CLR", SimValue.High);
            Assert.That(s.RunUntilStable(1_000_000), Is.True);
            Assert.That(s.Read("Q"), Is.EqualTo(SimValue.Low));
            s.Set("CK", SimValue.High);
            return s;
        }
    }
}
