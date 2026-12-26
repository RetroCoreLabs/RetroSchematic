//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using System.Text.Json;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// Every chip file (catalog/chips) must be readable by the code that uses it: the timing list
    /// through <see cref="ChipTimingReader"/>, and every pin with a role from catalog/chips/FORMAT.md.
    /// </summary>
    [TestFixture]
    public class ChipFileTests
    {
        private static readonly string ChipRoot = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog", "chips");

        private static readonly HashSet<string> Roles = new() { "power", "ground", "input", "clock", "enable", "output", "analog", "nc" };

        private static readonly HashSet<string> OutputTypes = new()
        {
            "totem-pole", "open-collector", "open-collector-high-voltage", "three-state", "open-emitter", "passive",
            // an open collector with a pull-up resistor inside the chip (FORMAT.md, Pins; 2026-12-26)
            "open-collector-pull-up",
        };

        [Test]
        public void EveryFile_WithA74Id_NamesTheFamilyOfItsId()
        {
            // FORMAT.md "Family": 74 + the letters between 74 and the first digit (7400 -> 74,
            // 74LS95B -> 74LS); 74LS95B.json and 74LS642_1.json said "74", 74200.json "74S"
            string[] files = Directory.GetFiles(ChipRoot, "*.json");
            List<string> wrong = new();
            for (int f = 0; f < files.Length; f++)
            {
                using JsonDocument doc = JsonDocument.Parse(File.ReadAllText(files[f]));
                string id = doc.RootElement.GetProperty("id").GetString() ?? "";
                if (id.Length < 3 || id[0] != '7' || id[1] != '4')
                    continue;
                int end = 2;
                while (end < id.Length && char.IsAsciiLetterUpper(id[end]))
                    end++;
                if (end >= id.Length || !char.IsAsciiDigit(id[end]))
                    continue;
                string want = id.Substring(0, end);
                string family = doc.RootElement.TryGetProperty("family", out JsonElement fe) ? fe.GetString() ?? "" : "";
                if (family != want)
                    wrong.Add(Path.GetFileName(files[f]) + ": family '" + family + "', the id says '" + want + "'");
            }
            Assert.That(wrong, Is.Empty, string.Join(System.Environment.NewLine, wrong));
        }

        [Test]
        public void EveryChipFile_TimingReads()
        {
            string[] files = Directory.GetFiles(ChipRoot, "*.json");
            Assert.That(files.Length, Is.GreaterThan(0), "no chip files copied to the test folder");
            for (int i = 0; i < files.Length; i++)
                Assert.DoesNotThrow(() => ChipTimingReader.Read(files[i]), Path.GetFileName(files[i]));
        }

        [Test]
        public void EveryPin_HasAKnownRole_AndEveryOutputAType()
        {
            string[] files = Directory.GetFiles(ChipRoot, "*.json");
            for (int f = 0; f < files.Length; f++)
            {
                string name = Path.GetFileName(files[f]);
                using JsonDocument doc = JsonDocument.Parse(File.ReadAllText(files[f]));
                // every chip file has a pin table (a part with no datasheet found has no file at
                // all), so a file without one is a fault, not a file to step over
                bool hasPins = doc.RootElement.TryGetProperty("pins", out JsonElement pins) && pins.ValueKind == JsonValueKind.Array;
                Assert.That(hasPins, Is.True, name + " has no pin table");
                for (int i = 0; i < pins.GetArrayLength(); i++)
                {
                    string role = pins[i].GetProperty("role").GetString()!;
                    Assert.That(Roles.Contains(role), $"{name} pin {pins[i].GetProperty("pin")}: role '{role}'");
                    if (role == "output")
                    {
                        string type = pins[i].TryGetProperty("outputType", out JsonElement t) ? t.GetString() ?? "" : "";
                        Assert.That(OutputTypes.Contains(type), $"{name} pin {pins[i].GetProperty("pin")}: output type '{type}'");
                    }
                }
            }
        }
    }
}
