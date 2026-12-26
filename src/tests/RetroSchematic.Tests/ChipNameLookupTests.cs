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

        [Test]
        public void ANameAFileListsAsAlsoNamed_FindsThatFile()
        {
            // card 1029 prints MSD 047 in the boxes of 12A and 10A, and its parts list prints
            // "2 - MSD 047 (7447)": 7447.json answers to MSD047 (catalog/chips/FORMAT.md, Names)
            ChipInfo? chip = new ChipCatalog(CatalogFolder).Get("MSD047");
            Assert.That(chip, Is.Not.Null);
            Assert.That((chip!.Id, chip.ReadFrom, chip.Pins.Count), Is.EqualTo(("7447", "7447", 16)));
        }

        [Test]
        public void EveryAlsoNamedEntry_HasANameWithNoFileOfItsOwn_AndASource()
        {
            string[] files = Directory.GetFiles(Path.Combine(CatalogFolder, "chips"), "*.json");
            ChipCatalog catalog = new(CatalogFolder);
            int names = 0;
            for (int f = 0; f < files.Length; f++)
            {
                using System.Text.Json.JsonDocument doc = System.Text.Json.JsonDocument.Parse(File.ReadAllText(files[f]));
                if (!doc.RootElement.TryGetProperty("alsoNamed", out System.Text.Json.JsonElement list))
                    continue;
                string id = Path.GetFileNameWithoutExtension(files[f]);
                for (int i = 0; i < list.GetArrayLength(); i++)
                {
                    string name = list[i].GetProperty("name").GetString()!;
                    string where = id + ", also named " + name;
                    Assert.That(name, Is.Not.Empty.And.Not.Contain(" "), where + ": written as a card writes a type");
                    Assert.That(list[i].GetProperty("source").GetString(), Is.Not.Empty, where + ": the source that ties the name to this chip");
                    Assert.That(File.Exists(Path.Combine(CatalogFolder, "chips", name + ".json")), Is.False, where + ": a file of its own would win");
                    Assert.That(catalog.Get(name)?.ReadFrom, Is.EqualTo(id), where);
                    names++;
                }
            }
            // 2026-12-26: MSD047 on 7447 is the one so far
            Assert.That(names, Is.GreaterThanOrEqualTo(1));
        }
    }
}
