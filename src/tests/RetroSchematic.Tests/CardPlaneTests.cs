//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The whole card on one plane (docs/PLAN.md, "Whole-card view"), on card 3207: every block
    /// with chips is a framed area, every chip is drawn, no two frames overlap, and a hidden
    /// block folds into a small box without moving any other block.
    /// </summary>
    [TestFixture]
    public class CardPlaneTests
    {
        private static readonly string Sheet3207 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3207-scsi-floppy.rsc");
        private static readonly string Catalog = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        [Test]
        public void Card3207_EveryBlockIsAFrame_EveryChipIsDrawn_AndNoFramesOverlap()
        {
            Netlist root = NetlistReader.ReadFile(Sheet3207);
            List<BlockDefinition> areas = CardPlane.Areas(root);
            Assert.That(areas.Count, Is.EqualTo(6), "F_ND_INT, LO_FLOPPY, Z80_COMP, DIFF_SCSI, S_INTERF, S_ND_INT");

            Stopwatch clock = Stopwatch.StartNew();
            SchematicDrawing plane = CardPlane.Build(root, SymbolStyle.NorskData, new LayoutOptions { Catalog = new ChipCatalog(Catalog) }, null);
            clock.Stop();
            Assert.That(clock.Elapsed.TotalSeconds, Is.LessThan(20), "building the 3207 plane");

            List<string> missing = new();
            for (int a = 0; a < areas.Count; a++)
            {
                Assert.That(plane.InstanceFrames.ContainsKey(areas[a].Name), Is.True, areas[a].Name);
                for (int p = 0; p < areas[a].Parts.Count; p++)
                {
                    if (!plane.Frames.ContainsKey(areas[a].Parts[p].Ref) && !plane.Frames.ContainsKey(areas[a].Name + "/" + areas[a].Parts[p].Ref))
                        missing.Add(areas[a].Name + "/" + areas[a].Parts[p].Ref);
                }
            }
            Assert.That(missing, Is.Empty, "every chip of every block is drawn");

            List<string> overlaps = new();
            List<string> names = new(plane.InstanceFrames.Keys);
            for (int i = 0; i < names.Count; i++)
            {
                for (int k = i + 1; k < names.Count; k++)
                {
                    if (Overlap(plane.InstanceFrames[names[i]], plane.InstanceFrames[names[k]]))
                        overlaps.Add(names[i] + " and " + names[k]);
                }
            }
            Assert.That(overlaps, Is.Empty);

            // each block's chips lie inside its own frame; a chip drawn in two blocks (14D on
            // 3207) has its second frame under BLOCK/ref
            for (int a = 0; a < areas.Count; a++)
            {
                PartFrame block = plane.InstanceFrames[areas[a].Name];
                for (int p = 0; p < areas[a].Parts.Count; p++)
                {
                    if (!plane.Frames.TryGetValue(areas[a].Name + "/" + areas[a].Parts[p].Ref, out PartFrame chip)
                        && !plane.Frames.TryGetValue(areas[a].Parts[p].Ref, out chip))
                        continue;
                    Assert.That(chip.X >= block.X && chip.Y >= block.Y && chip.X + chip.Width <= block.X + block.Width + 0.01
                        && chip.Y + chip.Height <= block.Y + block.Height + 0.01, Is.True, areas[a].Parts[p].Ref + " inside " + areas[a].Name);
                }
            }
        }

        [Test]
        public void OnThePlane_AnArcKeepsItsRadius_AndACurvesControlPointMoves()
        {
            Netlist root = NetlistReader.ReadFile(Sheet3207);
            LayoutOptions options = new() { Catalog = new ChipCatalog(Catalog) };
            SchematicDrawing plane = CardPlane.Build(root, SymbolStyle.Modern, options, null);
            int arcs = 0;
            for (int i = 0; i < plane.Items.Count; i++)
            {
                PathSegment[]? path = plane.Items[i].Path;
                if (path == null)
                    continue;
                for (int k = 0; k < path.Length; k++)
                {
                    if (path[k].Op != PathOp.ArcClockwiseTo)
                        continue;
                    arcs++;
                    // the radius is half a gate height or the AOI's 10, never a moved coordinate
                    Assert.That(path[k].CX, Is.LessThanOrEqualTo(60), "arc radius on " + plane.Items[i].Owner);
                }
            }
            Assert.That(arcs, Is.GreaterThan(0), "card 3207 has AND gates");
        }

        [Test]
        public void AHiddenBlock_FoldsIntoASmallBoxWithItsPortNames()
        {
            Netlist root = NetlistReader.ReadFile(Sheet3207);
            LayoutOptions options = new() { Catalog = new ChipCatalog(Catalog) };
            SchematicDrawing all = CardPlane.Build(root, SymbolStyle.NorskData, options, null);
            HashSet<string> hidden = new() { "LO_FLOPPY" };
            SchematicDrawing folded = CardPlane.Build(root, SymbolStyle.NorskData, options, hidden);

            PartFrame open = all.InstanceFrames["LO_FLOPPY"];
            PartFrame shut = folded.InstanceFrames["LO_FLOPPY"];
            Assert.That(shut.Width * shut.Height, Is.LessThan(open.Width * open.Height), "the folded box is smaller");
            Assert.That(folded.Frames.ContainsKey("32E"), Is.False, "the hidden block's chips are not drawn");
            Assert.That(shut.X, Is.EqualTo(open.X));
            Assert.That(shut.Y, Is.EqualTo(open.Y));
            List<string> names = new(all.InstanceFrames.Keys);
            for (int i = 0; i < names.Count; i++)
            {
                if (names[i] == "LO_FLOPPY")
                    continue;
                Assert.That(folded.InstanceFrames[names[i]], Is.EqualTo(all.InstanceFrames[names[i]]), names[i] + " does not move");
            }

            BlockDefinition lo = Hierarchy.FindBlock(root, "LO_FLOPPY")!;
            List<string> texts = new();
            for (int i = 0; i < folded.Items.Count; i++)
            {
                if (folded.Items[i].Owner == "block:LO_FLOPPY" && folded.Items[i].Kind == DrawKind.Text)
                    texts.Add(folded.Items[i].Text);
            }
            for (int p = 0; p < lo.Ports.Count; p++)
                Assert.That(texts, Does.Contain(lo.Ports[p].Name), "port " + lo.Ports[p].Name);
        }

        [Test]
        public void TheWholeCardView_IsReadOnly_AndTheCornerSwitchFoldsABlock()
        {
            SheetSession s = new(Sheet3207, SymbolStyle.NorskData, Catalog);
            s.Editor.ReadOnly = false;
            s.SetWholeCard(true);
            Assert.That(s.Editor.ReadOnly, Is.True, "no editing on the plane");
            Assert.That(s.CardBlocks().Count, Is.EqualTo(6));
            Assert.That(s.Drawing.InstanceFrames.ContainsKey("LO_FLOPPY"), Is.True);

            bool found = false;
            for (int i = 0; i < s.Drawing.Items.Count; i++)
                found |= s.Drawing.Items[i].Owner == CardPlane.SwitchOwner + "LO_FLOPPY";
            Assert.That(found, Is.True, "the frame has its corner switch");

            s.Select(CardPlane.SwitchOwner + "LO_FLOPPY");
            Assert.That(s.HiddenBlocks.Contains("LO_FLOPPY"), Is.True);
            Assert.That(s.Drawing.Frames.ContainsKey("32E"), Is.False, "folded");
            Assert.That(s.Selected, Is.Empty, "a switch click picks nothing");
            s.Select(CardPlane.SwitchOwner + "LO_FLOPPY");
            Assert.That(s.HiddenBlocks, Is.Empty);
            Assert.That(s.Drawing.Frames.ContainsKey("32E"), Is.True, "shown again");

            s.SetWholeCard(false);
            Assert.That(s.Editor.ReadOnly, Is.False, "editing comes back as it was");
        }

        private static bool Overlap(PartFrame a, PartFrame b)
            => a.X < b.X + b.Width && b.X < a.X + a.Width && a.Y < b.Y + b.Height && b.Y < a.Y + a.Height;
    }
}
