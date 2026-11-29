//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Text.Json;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The whole-card plane drawn again after a change: only the block that changed is laid out
    /// again, and the result is the same, item by item, as a plane built from scratch.
    /// </summary>
    [TestFixture]
    public class CardPlaneSpeedTests
    {
        private static readonly string Sheet3207 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3207-scsi-floppy.rsc");

        [Test]
        public void AChipMove_LaysOutOnlyItsBlock_AndThePlaneIsTheSameAsAFullRebuild()
        {
            SheetEditor ed = new(NetlistReader.ReadFile(Sheet3207), new ChipCatalog(ChipCatalog.Find(Sheet3207)!)) { ReadOnly = false };
            LayoutOptions options = new() { Catalog = ed.Catalog };
            CardPlaneCache cache = new();
            List<BlockDefinition> areas = CardPlane.Areas(ed.Root);
            CardPlane.Build(ed.Root, SymbolStyle.NorskData, options, null, cache);
            Assert.That(cache.LastLaidOut, Is.EqualTo(areas.Count), "the first plane lays out every block");

            // a chip of the second block moved 2 mm right, one of the third 3 mm down
            ed.MovePartIn(CardPlane.PathTo(ed.Root, areas[1].Name)!, areas[1].Parts[0].Ref, 2, 0);
            SchematicDrawing kept = CardPlane.Build(ed.Root, SymbolStyle.NorskData, options, null, cache);
            Assert.That(cache.LastLaidOut, Is.EqualTo(1), "only the block that changed");
            AssertSame(kept, CardPlane.Build(ed.Root, SymbolStyle.NorskData, options, null));

            ed.MovePartIn(CardPlane.PathTo(ed.Root, areas[2].Name)!, areas[2].Parts[0].Ref, 0, 3);
            HashSet<string> hidden = new() { areas[0].Name };
            kept = CardPlane.Build(ed.Root, SymbolStyle.NorskData, options, hidden, cache);
            Assert.That(cache.LastLaidOut, Is.EqualTo(1));
            AssertSame(kept, CardPlane.Build(ed.Root, SymbolStyle.NorskData, options, hidden));

            // undo brings the old block back: laid out again, the same as from scratch
            ed.Undo();
            kept = CardPlane.Build(ed.Root, SymbolStyle.NorskData, options, null, cache);
            AssertSame(kept, CardPlane.Build(ed.Root, SymbolStyle.NorskData, options, null));

            // a setting changes every block
            options.ShowPinNumbers = false;
            kept = CardPlane.Build(ed.Root, SymbolStyle.NorskData, options, null, cache);
            Assert.That(cache.LastLaidOut, Is.EqualTo(areas.Count));
            AssertSame(kept, CardPlane.Build(ed.Root, SymbolStyle.NorskData, options, null));
            kept = CardPlane.Build(ed.Root, SymbolStyle.Modern, options, null, cache);
            Assert.That(cache.LastLaidOut, Is.EqualTo(areas.Count));
        }

        [Test]
        public void TheSession_MovingAChipOnThePlane_MatchesAFullRebuild()
        {
            SheetSession s = new(Sheet3207, SymbolStyle.NorskData, ChipCatalog.Find(Sheet3207));
            s.Editor.ReadOnly = false;
            s.SetWholeCard(true);
            List<BlockDefinition> areas = CardPlane.Areas(s.Editor.Root);
            s.MoveChipOnPlane("part:" + areas[3].Name + "/" + areas[3].Parts[0].Ref, 4 * SheetLayout.UnitsPerMm, 2 * SheetLayout.UnitsPerMm);
            // the same card opened afresh draws the plane with no kept block drawings
            string file = Path.Combine(TestContext.CurrentContext.WorkDirectory, "plane-speed-" + TestContext.CurrentContext.Test.Name + ".rsc");
            try
            {
                s.SaveAs(file);
                SheetSession fresh = new(file, SymbolStyle.NorskData, ChipCatalog.Find(Sheet3207));
                fresh.SetWholeCard(true);
                AssertSame(s.Drawing, fresh.Drawing);
            }
            finally
            {
                File.Delete(file);
            }
        }

        // every drawing step, point, frame, wire branch and name tag the same, in the same order
        private static void AssertSame(SchematicDrawing a, SchematicDrawing b)
        {
            Assert.That(a.Width, Is.EqualTo(b.Width));
            Assert.That(a.Height, Is.EqualTo(b.Height));
            Assert.That(a.Items.Count, Is.EqualTo(b.Items.Count), "drawing steps");
            for (int i = 0; i < a.Items.Count; i++)
                Assert.That(JsonSerializer.Serialize(a.Items[i]), Is.EqualTo(JsonSerializer.Serialize(b.Items[i])), "step " + i);
            Assert.That(JsonSerializer.Serialize(a.Pins), Is.EqualTo(JsonSerializer.Serialize(b.Pins)), "pins");
            Assert.That(JsonSerializer.Serialize(a.Frames), Is.EqualTo(JsonSerializer.Serialize(b.Frames)), "frames");
            Assert.That(JsonSerializer.Serialize(a.InstanceFrames), Is.EqualTo(JsonSerializer.Serialize(b.InstanceFrames)), "block frames");
            Assert.That(JsonSerializer.Serialize(a.ConnectorFrames), Is.EqualTo(JsonSerializer.Serialize(b.ConnectorFrames)), "connector frames");
            Assert.That(JsonSerializer.Serialize(a.WireBranches), Is.EqualTo(JsonSerializer.Serialize(b.WireBranches)), "wires");
            Assert.That(JsonSerializer.Serialize(a.NameTags), Is.EqualTo(JsonSerializer.Serialize(b.NameTags)), "name tags");
        }

        [Test, Explicit("a measurement: prints times, checks nothing")]
        public void Measure_ChipMoveOnThePlane()
        {
            SheetSession s = new(Sheet3207, SymbolStyle.NorskData, ChipCatalog.Find(Sheet3207));
            s.Editor.ReadOnly = false;
            s.SetWholeCard(true);
            Netlist root = s.Editor.Root;
            LayoutOptions options = new() { Catalog = new ChipCatalog(ChipCatalog.Find(Sheet3207)!) };
            List<BlockDefinition> areas = CardPlane.Areas(root);
            Stopwatch clock = new();
            for (int round = 0; round < 8; round++)
            {
                double blocks = 0;
                for (int i = 0; i < areas.Count; i++)
                {
                    clock.Restart();
                    SheetLayout.Build(Hierarchy.ViewOf(root, areas[i]), SymbolStyle.NorskData, options);
                    blocks += clock.Elapsed.TotalSeconds;
                }
                clock.Restart();
                CardPlane.Signals(root);
                double signals = clock.Elapsed.TotalSeconds;
                clock.Restart();
                CardPlane.Build(root, SymbolStyle.NorskData, options, null);
                double whole = clock.Elapsed.TotalSeconds;
                clock.Restart();
                s.MoveChipOnPlane("part:" + areas[1].Name + "/" + areas[1].Parts[0].Ref, 2 * SheetLayout.UnitsPerMm, 0);
                double move = clock.Elapsed.TotalSeconds;
                TestContext.Out.WriteLine($"blocks {blocks:F3} s, signals {signals:F3} s, plane {whole:F3} s, chip move {move:F3} s");
            }
        }
    }
}
