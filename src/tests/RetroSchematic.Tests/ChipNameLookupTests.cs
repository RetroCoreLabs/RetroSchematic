//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The chip name lookup (catalog/chips/FORMAT.md, Names): maker prefixes, package suffixes and
    /// the slash form are tried when no file has the exact name, and the exact file wins.
    /// </summary>
    [TestFixture]
    public class ChipNameLookupTests
    {
        private static readonly string CatalogFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        [TestCase("VP12/12", "VP12")]
        [TestCase("SN74LS00N", "74LS00")]
        [TestCase("SN7474J", "7474")]
        [TestCase("DM8160", "8160")]
        [TestCase("N8T26", null)]
        [TestCase("SN74LS74AN", "74LS74")]
        [TestCase("DC10-35T", "DC1035T")]
        public void ATypeWithAPrefixSuffixOrSlash_FindsTheFile(string type, string? file)
        {
            ChipInfo? chip = new ChipCatalog(CatalogFolder).Get(type);
            if (file == null)
            {
                Assert.That(chip, Is.Null);
                return;
            }
            Assert.That(chip, Is.Not.Null, type);
            Assert.That(chip!.ReadFrom, Is.EqualTo(file));
        }

        [Test]
        public void ARevisionWithASuffix_KeepsItsRevision()
        {
            Assert.That(new ChipCatalog(CatalogFolder).Get("SN74LS74AN")!.Revision, Is.EqualTo("A"));
        }

        [TestCase("MC4007")]
        [TestCase("MC14536BCP")]
        [TestCase("MC8T26A")]
        public void TheExactFile_Wins(string type)
        {
            ChipInfo chip = new ChipCatalog(CatalogFolder).Get(type)!;
            Assert.That(chip.ReadFrom, Is.Null);
            Assert.That(chip.Id, Is.EqualTo(type));
        }

        [Test]
        public void TheFormsAreTriedInOrder()
        {
            List<string> forms = ChipCatalog.NameForms("SN74LS00N");
            Assert.That(forms, Is.EqualTo(new List<string> { "74LS00N", "SN74LS00", "74LS00" }));
            Assert.That(ChipCatalog.NameForms("VP12/12"), Is.EqualTo(new List<string> { "VP12" }));
            Assert.That(ChipCatalog.NameForms("7400"), Is.Empty);
            Assert.That(ChipCatalog.NameForms("DC10-35T"), Is.EqualTo(new List<string> { "DC1035T" }));
        }
    }
}
