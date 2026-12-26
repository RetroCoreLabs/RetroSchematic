//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using System.Text.Json;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// A chip in several cases in one chip file (catalog/chips/FORMAT.md, Cases): the type as
    /// written, with the maker's case letter (75361P), picks the case, and the chip then has
    /// that case's pin numbers everywhere a pin is named by number.
    /// </summary>
    [TestFixture]
    public class ChipCaseTests
    {
        private static readonly string CatalogFolder = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        // a chip with a main case of 6 pins (one with nothing inside) and a case S of 5 pins
        // whose numbers run the other way; G controls the output, named by number in three places
        private const string Small = """
            {"id": "X1", "package": "DIP-6",
             "cases": [{"case": "S", "package": "SIP-5", "pins": {"VCC": 1, "Y": 2, "G": 3, "A": 4, "GND": 5}}],
             "pins": [
               {"pin": 6, "name": "VCC", "role": "power"},
               {"pin": 3, "name": "GND", "role": "ground"},
               {"pin": 1, "name": "A", "role": "input"},
               {"pin": 2, "name": "G", "role": "enable", "active": "low", "controls": ["5"], "whenInactive": "float"},
               {"pin": 4, "name": "NC", "role": "nc"},
               {"pin": 5, "name": "Y", "role": "output", "outputType": "three-state", "enabledBy": "2"}],
             "functions": [{"output": "5", "formula": "Y = NOT A"}]}
            """;

        [Test]
        public void A75361P_IsThe8PinCaseOfThe75361File()
        {
            // TI Interface Circuits Data Book 1974, page 5-15, "P dual-in-line package (top view)":
            // 1A 1, E 2, 2A 3, GND 4, VCC2 5, 2Y 6, 1Y 7, VCC1 8
            ChipInfo chip = new ChipCatalog(CatalogFolder).Get("75361P")!;
            Assert.That(chip, Is.Not.Null);
            Assert.That((chip.ReadFrom, chip.Case, chip.Package), Is.EqualTo(("75361", "P", "DIP-8")));
            Assert.That(chip.Pins, Has.Count.EqualTo(8), "the six pins with nothing inside are the 14-pin case's");
            Dictionary<string, int> numberOf = new(StringComparer.Ordinal);
            for (int i = 0; i < chip.Pins.Count; i++)
                numberOf[chip.Pins[i].Name] = chip.Pins[i].Number;
            Assert.That(numberOf, Is.EquivalentTo(new Dictionary<string, int>
            {
                ["1A"] = 1,
                ["E"] = 2,
                ["2A"] = 3,
                ["GND"] = 4,
                ["VCC2"] = 5,
                ["2Y"] = 6,
                ["1Y"] = 7,
                ["VCC1"] = 8,
            }));
            // the behaviour names its pins by name, so it is the same in every case
            ChipInfo main = new ChipCatalog(CatalogFolder).Get("75361")!;
            Assert.That(chip.Behaviour, Is.Not.Null);
            Assert.That(chip.Behaviour!.Outputs.Count, Is.EqualTo(main.Behaviour!.Outputs.Count));
            // the file's formulas ("1Y = NOT (1A AND E)") make no drawn gate in either case; that
            // gates made from formulas carry a case's numbers is tested on the small chip below
            Assert.That(chip.Gates.Count, Is.EqualTo(main.Gates.Count));
        }

        [Test]
        public void ThePlainTypeAndTheMainCasesLetters_KeepTheFilesOwnPins()
        {
            // 75361, and 75361N or J (the 14-pin case of page 5-15), are the file as written
            ChipCatalog catalog = new(CatalogFolder);
            string[] types = { "75361", "75361N", "75361J", "75361A" };
            for (int i = 0; i < types.Length; i++)
            {
                ChipInfo chip = catalog.Get(types[i])!;
                Assert.That(chip, Is.Not.Null, types[i]);
                Assert.That((chip.Case, chip.Package, chip.Pins.Count), Is.EqualTo(((string?)null, "DIP-14", 14)), types[i]);
                Assert.That(chip.Cases, Is.EqualTo(new[] { new ChipCase("P", "DIP-8") }), types[i]);
            }
        }

        [Test]
        public void ARevisionLetterBeforeTheCaseLetter_GivesTheRevisionInThatCase()
        {
            ChipInfo chip = new ChipCatalog(CatalogFolder).Get("75361AP")!;
            Assert.That(chip, Is.Not.Null);
            Assert.That((chip.Revision, chip.Case, chip.Pins.Count), Is.EqualTo(("A", "P", 8)));
        }

        [Test]
        public void Apply_RenumbersEveryPlaceThatNamesAPinByNumber()
        {
            string text = ChipCases.Apply(Small, "S")!;
            using JsonDocument doc = JsonDocument.Parse(text);
            JsonElement root = doc.RootElement;
            Assert.That(root.GetProperty("package").GetString(), Is.EqualTo("SIP-5"));
            Assert.That(root.GetProperty("case").GetString(), Is.EqualTo("S"));
            JsonElement pins = root.GetProperty("pins");
            Assert.That(pins.GetArrayLength(), Is.EqualTo(5), "the pin with nothing inside is left out");
            for (int i = 0; i < pins.GetArrayLength(); i++)
            {
                string name = pins[i].GetProperty("name").GetString()!;
                if (name == "G")
                    Assert.That(pins[i].GetProperty("controls")[0].GetString(), Is.EqualTo("2"), "controls names Y's new number");
                if (name == "Y")
                    Assert.That(pins[i].GetProperty("enabledBy").GetString(), Is.EqualTo("3"), "enabledBy names G's new number");
            }
            Assert.That(root.GetProperty("functions")[0].GetProperty("output").GetString(), Is.EqualTo("2"));
            ChipInfo chip = ChipCatalog.Parse(text)!;
            Assert.That(chip.Gates, Has.Count.EqualTo(1));
            Assert.That((chip.Gates[0].Output, chip.Gates[0].Inputs[0]), Is.EqualTo((2, 4)));
        }

        [Test]
        public void Apply_ACaseTheFileDoesNotList_GivesNull()
        {
            Assert.That(ChipCases.Apply(Small, "Q"), Is.Null);
            Assert.That(ChipCases.Apply("{\"id\": \"X2\", \"pins\": []}", "S"), Is.Null, "a file with one case");
        }

        [Test]
        public void Apply_ACaseThatDoesNotFitTheFile_IsRefusedWithTheReason()
        {
            // a pin that is not nc must have a number in every case
            string missing = Small.Replace("\"A\": 4, ", "", StringComparison.Ordinal);
            Assert.That(() => ChipCases.Apply(missing, "S"), Throws.TypeOf<FormatException>().With.Message.Contains("pin A"));
            // a number given twice
            string twice = Small.Replace("\"A\": 4", "\"A\": 3", StringComparison.Ordinal);
            Assert.That(() => ChipCases.Apply(twice, "S"), Throws.TypeOf<FormatException>().With.Message.Contains("two pins"));
            // a name the file does not have
            string unknown = Small.Replace("\"GND\": 5}", "\"GND\": 5, \"B\": 6}", StringComparison.Ordinal);
            Assert.That(() => ChipCases.Apply(unknown, "S"), Throws.TypeOf<FormatException>().With.Message.Contains("pin B"));
        }

        [Test]
        public void EveryCaseOfEveryChipFile_FitsItsFile_AndCanBeWrittenAsAType()
        {
            string[] files = Directory.GetFiles(Path.Combine(CatalogFolder, "chips"), "*.json");
            ChipCatalog catalog = new(CatalogFolder);
            int cases = 0;
            for (int f = 0; f < files.Length; f++)
            {
                string json = File.ReadAllText(files[f]);
                using JsonDocument doc = JsonDocument.Parse(json);
                if (!doc.RootElement.TryGetProperty("cases", out JsonElement list))
                    continue;
                string id = doc.RootElement.GetProperty("id").GetString()!;
                for (int i = 0; i < list.GetArrayLength(); i++)
                {
                    JsonElement c = list[i];
                    string name = c.GetProperty("case").GetString()!;
                    string where = id + ", case " + name;
                    // the case letter is one the lookup drops from a written type, so id + letter finds it
                    Assert.That(ChipCatalog.PackageSuffixes, Does.Contain(name), where);
                    Assert.That(c.GetProperty("package").GetString(), Is.Not.Empty, where);
                    Assert.That(c.GetProperty("sources").GetArrayLength(), Is.GreaterThan(0), where + ": the page the pin numbers were read from");
                    Assert.That(File.Exists(Path.Combine(CatalogFolder, "chips", id + name + ".json")), Is.False, where + ": a file of its own would win over the case");
                    Assert.That(ChipCases.Apply(json, name), Is.Not.Null, where);
                    ChipInfo chip = catalog.Get(id + name)!;
                    Assert.That(chip, Is.Not.Null, where);
                    Assert.That(chip.Case, Is.EqualTo(name), where);
                    cases++;
                }
            }
            // 2026-12-26: the 75361 is the one chip with a second case so far
            Assert.That(cases, Is.GreaterThanOrEqualTo(1));
        }
    }
}
