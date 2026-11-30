//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The fixed numbers in settings.json (<see cref="ToolSettings"/>): the defaults are the
    /// numbers the code held before, the file is read and written, a value from the file is used,
    /// and a sheet may set its own chips per page.
    /// </summary>
    [TestFixture]
    public class ToolSettingsTests
    {
        private static readonly string Sheet3207 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3207-scsi-floppy.rsc");

        private string _file = "";

        [SetUp]
        public void SetUp() => _file = Path.Combine(Path.GetTempPath(), "retroschematic-settings-" + Guid.NewGuid().ToString("N") + ".json");

        [TearDown]
        public void TearDown()
        {
            ToolSettings.Current = new ToolSettings();
            if (File.Exists(_file))
                File.Delete(_file);
        }

        [Test]
        public void TheDefaults_AreTheNumbersTheCodeHeldBefore()
        {
            ToolSettings d = new();
            Assert.That(d.ChipsPerPage, Is.EqualTo(16));
            Assert.That(d.MaxWiredPins, Is.EqualTo(6));
            Assert.That(d.WireReach, Is.EqualTo(420));
            Assert.That(d.WholeCardLongHop, Is.EqualTo(3000));
            Assert.That(d.WholeCardReach, Is.EqualTo(240));
            Assert.That(d.RouterBendCost, Is.EqualTo(6));
            Assert.That(d.TruthTableMaxInputs, Is.EqualTo(8));
            Assert.That(d.SimMaxPassesAtOneMoment, Is.EqualTo(100_000));
            Assert.That(d.PassivesMaxCount, Is.EqualTo(32));
            Assert.That(d.PackDpi, Is.EqualTo(300));
            Assert.That(d.EditMoveThreshold, Is.EqualTo(3));
            Assert.That(d.EditWireReach, Is.EqualTo(3));
            Assert.That(d.McpPort, Is.EqualTo(5720));
            Assert.That(d.Changed(), Is.Empty);
            Assert.That(ToolSettings.All.Count, Is.EqualTo(13));
        }

        [Test]
        public void TheFile_IsWrittenWithDefaultAndReason_AndReadBack()
        {
            ToolSettings s = new();
            s.Set("pages.chipsPerPage", 12);
            s.Save(_file);
            string text = File.ReadAllText(_file);
            Assert.That(text, Does.Contain("\"key\": \"pages.chipsPerPage\"").And.Contain("\"default\": 16").And.Contain("\"reason\":"));
            ToolSettings back = ToolSettings.Load(_file);
            Assert.That(back.ChipsPerPage, Is.EqualTo(12));
            Assert.That(back.Changed(), Is.EqualTo("pages.chipsPerPage = 12 (default 16)\n"));
        }

        [Test]
        public void NoFile_GivesTheDefaults_AndABadValueIsRefused()
        {
            Assert.That(ToolSettings.Load(_file).Changed(), Is.Empty);
            File.WriteAllText(_file, "{\"settings\": [{\"key\": \"layout.maxWiredPins\", \"value\": 2.5}]}");
            Assert.Throws<InvalidDataException>(() => ToolSettings.Load(_file));
            File.WriteAllText(_file, "{\"settings\": [{\"key\": \"no.such\", \"value\": 2}]}");
            Assert.Throws<InvalidDataException>(() => ToolSettings.Load(_file));
        }

        [Test]
        public void AValueFromTheFile_IsUsed_AndASheetMaySetItsOwnChipsPerPage()
        {
            Netlist n = NetlistReader.ReadFile(Sheet3207);
            Assert.That(PageSet.ChipLimitFor(n), Is.EqualTo(16));
            ToolSettings s = new();
            s.Set("pages.chipsPerPage", 12);
            s.Set("layout.maxWiredPins", 9);
            ToolSettings.Current = s;
            Assert.That(PageSet.DefaultChipLimit, Is.EqualTo(12));
            Assert.That(PageSet.ChipLimitFor(n), Is.EqualTo(12));
            Assert.That(SheetLayout.MaxWiredPins, Is.EqualTo(9));
            n.Display = new SheetDisplay { ChipsPerPage = 20 };
            Assert.That(PageSet.ChipLimitFor(n), Is.EqualTo(20), "the sheet's own wins");
        }

        [Test]
        public void ASheetsChipsPerPage_IsKeptInTheFile()
        {
            // a small sheet with no linked files, so it saves anywhere
            Netlist n = new() { Format = "nd-netlist", FormatVersion = 1 };
            n.Parts.Add(new Part { Ref = "U1", Type = "7400" });
            n.Display = new SheetDisplay { ChipsPerPage = 20 };
            string path = _file.Replace(".json", ".rsc", StringComparison.Ordinal);
            try
            {
                new SheetEditor(n, null).Save(path);
                Assert.That(NetlistReader.ReadFile(path).Display!.ChipsPerPage, Is.EqualTo(20));
            }
            finally
            {
                File.Delete(path);
            }
        }
    }
}
