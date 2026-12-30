//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Globalization;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The file stamp (FORMAT.md, "File stamp"): every sheet file in the library carries a
    /// revision and the time of its last save, and every save raises the revision by one.
    /// </summary>
    [TestFixture]
    public class FileStampTests
    {
        private static readonly string Sheets = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets");
        private static readonly string Demo = Path.Combine(Sheets, "demo", "demo-gates.rsc");

        [Test]
        public void EverySheetInTheLibrary_HasAStamp_AndNoneIsStoredZipped()
        {
            string[] files = Directory.GetFiles(Sheets, "*.*", SearchOption.AllDirectories);
            int sheets = 0;
            for (int i = 0; i < files.Length; i++)
            {
                Assert.That(SheetFile.IsZipPath(files[i]), Is.False, "no card is stored zipped: " + files[i]);
                if (!files[i].EndsWith(SheetFile.TextEnding, StringComparison.OrdinalIgnoreCase))
                    continue;
                sheets++;
                Netlist n = NetlistReader.ReadFile(files[i]);
                Assert.That(n.File, Is.Not.Null, files[i]);
                Assert.That(n.File!.Revision, Is.GreaterThanOrEqualTo(1), files[i]);
                Assert.That(DateTime.TryParseExact(n.File.Modified, "yyyy-MM-ddTHH:mm:ssZ", CultureInfo.InvariantCulture, DateTimeStyles.AdjustToUniversal, out _), Is.True, files[i] + ": " + n.File.Modified);
            }
            Assert.That(sheets, Is.EqualTo(248), "the demo sheet and the card library (34 ND-100 with the 4-slot backwiring, 166 NORD-10; 2026-12-30: 47 ND-500 card files added, 30 boards with a drawing and 17 with board facts only)");
        }

        [TestCase(".rsc")]
        [TestCase(".rsx")]
        public void EverySave_RaisesTheRevisionByOne_AndSetsTheTime(string ending)
        {
            string work = Path.Combine(TestContext.CurrentContext.WorkDirectory, "stamp" + ending);
            try
            {
                int before = NetlistReader.ReadFile(Demo).File!.Revision;
                // the stamp keeps whole seconds, so the start is taken a second early
                DateTime start = DateTime.UtcNow.AddSeconds(-1);
                SheetEditor editor = new(NetlistReader.ReadFile(Demo), null);
                editor.Save(work);
                DateTime end = DateTime.UtcNow.AddSeconds(1);
                Netlist once = NetlistReader.ReadFile(work);
                Assert.That(once.File!.Revision, Is.EqualTo(before + 1));
                DateTime saved = DateTime.ParseExact(once.File.Modified, "yyyy-MM-ddTHH:mm:ssZ", CultureInfo.InvariantCulture, DateTimeStyles.AdjustToUniversal);
                Assert.That(saved, Is.InRange(start, end), "the stamp is the time of the save");

                editor.Save(work);
                Assert.That(NetlistReader.ReadFile(work).File!.Revision, Is.EqualTo(before + 2));
            }
            finally
            {
                File.Delete(work);
            }
        }

        [Test]
        public void AnOldFileWithoutAStamp_GetsRevisionOne_OnItsFirstSave()
        {
            Netlist old = NetlistReader.ReadFile(Demo);
            old.File = null;
            string work = Path.Combine(TestContext.CurrentContext.WorkDirectory, "unstamped.rsc");
            try
            {
                new SheetEditor(old, null).Save(work);
                Assert.That(NetlistReader.ReadFile(work).File!.Revision, Is.EqualTo(1));
            }
            finally
            {
                File.Delete(work);
            }
        }
    }
}
