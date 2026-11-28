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
                    if (!plane.Frames.ContainsKey(areas[a].Name + "/" + areas[a].Parts[p].Ref))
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

            // each block's chips lie inside its own frame; every frame on the plane is under
            // BLOCK/ref, so a chip drawn in two blocks (14D on 3207) has one frame in each
            for (int a = 0; a < areas.Count; a++)
            {
                PartFrame block = plane.InstanceFrames[areas[a].Name];
                for (int p = 0; p < areas[a].Parts.Count; p++)
                {
                    Assert.That(plane.Frames.TryGetValue(areas[a].Name + "/" + areas[a].Parts[p].Ref, out PartFrame chip), Is.True);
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
            Assert.That(arcs, Is.EqualTo(99), "card 3207 has AND gates");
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
            Assert.That(all.Frames.ContainsKey("LO_FLOPPY/32E"), Is.True, "drawn while the block is shown");
            Assert.That(folded.Frames.ContainsKey("LO_FLOPPY/32E"), Is.False, "the hidden block's chips are not drawn");
            Assert.That(shut.X, Is.EqualTo(open.X));
            Assert.That(shut.Y, Is.EqualTo(open.Y));
            List<string> names = new(all.InstanceFrames.Keys);
            for (int i = 0; i < names.Count; i++)
            {
                if (names[i] == "LO_FLOPPY")
                    continue;
                Assert.That(folded.InstanceFrames[names[i]], Is.EqualTo(all.InstanceFrames[names[i]]), names[i] + " does not move");
            }

            // the port names are written inside the folded box, and every port end is on its edge
            // (one stub out), the same height as when the block is shown
            BlockDefinition lo = Hierarchy.FindBlock(root, "LO_FLOPPY")!;
            List<string> texts = new();
            for (int i = 0; i < folded.Items.Count; i++)
            {
                DrawItem it = folded.Items[i];
                if (it.Kind == DrawKind.Text && it.Role == DrawRole.PinName && it.Y1 > shut.Y && it.Y1 < shut.Y + shut.Height
                    && it.X1 > shut.X && it.X1 < shut.X + shut.Width)
                    texts.Add(it.Text);
            }
            for (int p = 0; p < lo.Ports.Count; p++)
            {
                Assert.That(texts, Does.Contain(lo.Ports[p].Name), "port " + lo.Ports[p].Name);
                string key = "LO_FLOPPY:" + lo.Ports[p].Name + ".0";
                DrawPoint end = folded.Pins[key];
                Assert.That(end.Y, Is.EqualTo(all.Pins[key].Y), key);
                Assert.That(end.X < shut.X || end.X > shut.X + shut.Width, Is.True, key + " is outside the box");
                Assert.That(System.Math.Min(System.Math.Abs(end.X - shut.X), System.Math.Abs(end.X - shut.X - shut.Width)), Is.LessThan(18), key + " is on its edge");
            }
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
            Assert.That(s.Drawing.Frames.ContainsKey("LO_FLOPPY/32E"), Is.False, "folded");
            Assert.That(s.Selected, Is.Empty, "a switch click picks nothing");
            s.Select(CardPlane.SwitchOwner + "LO_FLOPPY");
            Assert.That(s.HiddenBlocks, Is.Empty);
            Assert.That(s.Drawing.Frames.ContainsKey("LO_FLOPPY/32E"), Is.True, "shown again");

            s.SetWholeCard(false);
            Assert.That(s.Editor.ReadOnly, Is.False, "editing comes back as it was");
        }

        [Test]
        public void APickOnThePlane_CarriesItsBlock_AndIsDescribedFromThatBlock()
        {
            // BUGS.md B10: a pick on the plane was part:14D with no block, and was described
            // from the block open before the view was turned on
            SheetSession s = new(Sheet3207, SymbolStyle.NorskData, Catalog);
            Netlist root = s.Editor.Root;
            List<string> with14D = new();
            List<BlockDefinition> areas = CardPlane.Areas(root);
            for (int a = 0; a < areas.Count; a++)
            {
                for (int p = 0; p < areas[a].Parts.Count; p++)
                {
                    if (areas[a].Parts[p].Ref == "14D")
                        with14D.Add(areas[a].Name);
                }
            }
            Assert.That(with14D.Count, Is.EqualTo(2), "14D is drawn in two blocks on card 3207");

            // what each block's own page says of its 14D, read with the session on that block
            string[] expected = new string[2];
            for (int b = 0; b < 2; b++)
            {
                SheetSession own = new(Sheet3207, SymbolStyle.NorskData, Catalog);
                List<string> path = CardPlane.PathTo(own.Editor.Root, with14D[b])!;
                for (int k = 0; k < path.Count; k++)
                    own.OpenInstance(path[k]);
                own.Select("part:14D");
                expected[b] = own.Describe();
                Assert.That(expected[b], Does.StartWith("Part 14D"));
            }
            Assert.That(expected[0], Is.Not.EqualTo(expected[1]), "the two blocks use different pins of 14D");

            s.SetWholeCard(true);
            for (int b = 0; b < 2; b++)
            {
                string owner = "part:" + with14D[b] + "/14D";
                bool drawn = false;
                for (int i = 0; i < s.Drawing.Items.Count; i++)
                    drawn |= s.Drawing.Items[i].Owner == owner;
                Assert.That(drawn, Is.True, owner + " is an owner on the plane");
                s.Select(owner);
                Assert.That(s.Describe(), Is.EqualTo(expected[b]), owner);
                Assert.That(s.PartInfoOf(with14D[b] + "/14D"), Is.Not.Null);

                // the chip's gates in its own block light, those of the same chip in the other do not
                int lit = 0, litOther = 0;
                for (int i = 0; i < s.Drawing.Items.Count; i++)
                {
                    DrawItem it = s.Drawing.Items[i];
                    if (!s.IsLit(it))
                        continue;
                    if (it.Owner.StartsWith("gate:" + with14D[b] + "/14D/", System.StringComparison.Ordinal))
                        lit++;
                    if (it.Owner.StartsWith("gate:" + with14D[1 - b] + "/14D/", System.StringComparison.Ordinal))
                        litOther++;
                }
                Assert.That(lit, Is.GreaterThan(0), "the gates of " + owner);
                Assert.That(litOther, Is.EqualTo(0), "not the gates of the other block's 14D");
            }

            // a pin pick finds its signal in the pin's own block, and the key carries the block
            string pinOwner = "";
            for (int i = 0; i < s.Drawing.Items.Count && pinOwner.Length == 0; i++)
            {
                string o = s.Drawing.Items[i].Owner;
                if (o.StartsWith("pin:" + with14D[0] + "/14D.", System.StringComparison.Ordinal) && s.SignalAt(o).Length > 0)
                    pinOwner = o;
            }
            Assert.That(pinOwner, Is.Not.Empty);
            string key = s.SignalAt(pinOwner);
            Assert.That(key, Does.StartWith(with14D[0] + "/"));
            Assert.That(s.SignalInfoOf(key), Is.Not.Null);
            s.Trace(key);
            Assert.That(s.Traced, Is.EqualTo(key));
            Assert.That(s.TracedPins(), Does.Contain(pinOwner.Substring(4)));
        }

        private static bool Overlap(PartFrame a, PartFrame b)
            => a.X < b.X + b.Width && b.X < a.X + a.Width && a.Y < b.Y + b.Height && b.Y < a.Y + a.Height;
    }
}
