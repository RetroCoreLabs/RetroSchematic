//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// Moving things by hand in the drawing view (PLAN step 4): dragging a chip, a connector box
    /// and a block box, undo of each, the new place kept through save and load; a hand-kept wire
    /// that follows its moved chip; and sliding a piece of wire sideways.
    /// </summary>
    [TestFixture]
    public class HandMoveTests
    {
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "2A50-sync-modem-buffer-1050.rsc");
        private const double U = SheetLayout.UnitsPerMm;
        private string _scratch = "";

        [SetUp]
        public void SetUp() => _scratch = Path.Combine(TestContext.CurrentContext.WorkDirectory, "handmove-" + TestContext.CurrentContext.Test.Name + ".rsc");

        [TearDown]
        public void TearDown()
        {
            if (File.Exists(_scratch))
                File.Delete(_scratch);
        }

        [Test]
        public void DraggingAChip_Moves_Undoes_AndSurvivesSaveAndLoad()
        {
            SheetSession s = Demo();
            EditTool tool = new(s);
            PartFrame f = s.Drawing.Frames["4A"];
            tool.PointerDown(f.X + (f.Width / 2), f.Y + (f.Height / 2));
            Assert.That(tool.Gesture, Is.EqualTo(EditGesture.Move));
            tool.PointerMove(f.X + (f.Width / 2) + (10 * U), f.Y + (f.Height / 2) + (5 * U));
            Assert.That(s.Drawing.Frames["4A"].X, Is.EqualTo(f.X), "nothing moves before the button comes up");
            tool.PointerUp(f.X + (f.Width / 2) + (10 * U), f.Y + (f.Height / 2) + (5 * U));
            Assert.That(s.Drawing.Frames["4A"].X, Is.EqualTo(f.X + (10 * U)), tool.Message);
            Assert.That(s.Drawing.Frames["4A"].Y, Is.EqualTo(f.Y + (5 * U)));

            s.SaveAs(_scratch);
            SheetSession back = new(_scratch, SymbolStyle.NorskData, DemoSheetLayoutTests.Catalog);
            Assert.That(back.Drawing.Frames["4A"].X, Is.EqualTo(f.X + (10 * U)), "the new place is in the file");
            Assert.That(back.Drawing.Frames["4A"].Y, Is.EqualTo(f.Y + (5 * U)));

            tool.Undo();
            Assert.That(s.Drawing.Frames["4A"].X, Is.EqualTo(f.X), "one undo puts it back");
            Assert.That(s.Drawing.Frames["4A"].Y, Is.EqualTo(f.Y));
        }

        [Test]
        public void DraggingAConnectorBox_Moves_Undoes_AndSurvivesSaveAndLoad()
        {
            SheetSession s = new(Sheet2A50, SymbolStyle.NorskData, DemoSheetLayoutTests.Catalog);
            s.Editor.ReadOnly = false;
            EditTool tool = new(s);
            PartFrame f = s.Drawing.ConnectorFrames["P"];
            tool.PointerDown(f.X + 4, f.Y + 4);
            Assert.That(tool.Gesture, Is.EqualTo(EditGesture.MoveConnector));
            tool.PointerUp(f.X + 4 + (8 * U), f.Y + 4 + (12 * U));
            Assert.That(s.Drawing.ConnectorFrames["P"].X, Is.EqualTo(f.X + (8 * U)), tool.Message);
            Assert.That(s.Drawing.ConnectorFrames["P"].Y, Is.EqualTo(f.Y + (12 * U)));

            s.SaveAs(_scratch);
            SheetSession back = new(_scratch, SymbolStyle.NorskData, DemoSheetLayoutTests.Catalog);
            Assert.That(back.Drawing.ConnectorFrames["P"].X, Is.EqualTo(f.X + (8 * U)));
            Assert.That(back.Drawing.ConnectorFrames["P"].Y, Is.EqualTo(f.Y + (12 * U)));

            tool.Undo();
            Assert.That(s.Drawing.ConnectorFrames["P"].X, Is.EqualTo(f.X));
            Assert.That(s.Drawing.ConnectorFrames["P"].Y, Is.EqualTo(f.Y));
        }

        [Test]
        public void DraggingABlockBox_Moves_Undoes_AndSurvivesSaveAndLoad()
        {
            string sheet = TestCards.Blocks2A50();
            SheetSession s = new(sheet, SymbolStyle.NorskData, ChipCatalog.Find(sheet));
            s.Editor.ReadOnly = false;
            EditTool tool = new(s);
            PartFrame f = s.Drawing.InstanceFrames["U4"];
            tool.PointerDown(f.X + 20, f.Y + 20);
            Assert.That(tool.Gesture, Is.EqualTo(EditGesture.MoveInstance));
            tool.PointerUp(f.X + 20 + (10 * U), f.Y + 20 + (4 * U));
            Assert.That(s.Drawing.InstanceFrames["U4"].X, Is.EqualTo(f.X + (10 * U)), tool.Message);
            Assert.That(s.Drawing.InstanceFrames["U4"].Y, Is.EqualTo(f.Y + (4 * U)));

            s.SaveAs(_scratch);
            SheetSession back = new(_scratch, SymbolStyle.NorskData, ChipCatalog.Find(sheet));
            Assert.That(back.Drawing.InstanceFrames["U4"].X, Is.EqualTo(f.X + (10 * U)));
            Assert.That(back.Drawing.InstanceFrames["U4"].Y, Is.EqualTo(f.Y + (4 * U)));

            tool.Undo();
            Assert.That(s.Drawing.InstanceFrames["U4"].X, Is.EqualTo(f.X));
            Assert.That(s.Drawing.InstanceFrames["U4"].Y, Is.EqualTo(f.Y));
        }

        [Test]
        public void AHandKeptWire_FollowsItsMovedChip_Square_AndStillKept()
        {
            SheetSession s = Demo();
            string key = KeyOf(s, "DATA");
            s.FixWire(key);
            string before = Shape(s.Drawing, key);
            EditTool tool = new(s);
            PartFrame f = s.Drawing.Frames["3A"];
            tool.PointerDown(f.X + (f.Width / 2), f.Y + (f.Height / 2));
            tool.PointerUp(f.X + (f.Width / 2), f.Y + (f.Height / 2) + (4 * U));
            Assert.That(s.Drawing.Frames["3A"].Y, Is.EqualTo(f.Y + (4 * U)), tool.Message);

            Assert.That(s.Drawing.RerouteReasons, Is.Empty);
            Assert.That(s.Drawing.KeptWires, Does.Contain(key), "the fixed path was stretched, not dropped");
            Assert.That(Shape(s.Drawing, key), Is.Not.EqualTo(before));
            AssertSquare(s.Editor.WirePathOf("DATA")!);
            // the stretched path ends on both pins where they are now
            WirePath w = s.Editor.WirePathOf("DATA")!;
            AssertEndsOn(s, w, "3A.2");
            AssertEndsOn(s, w, "4A.2");

            tool.Undo();
            Assert.That(Shape(s.Drawing, key), Is.EqualTo(before), "one undo brings chip and wire back");
        }

        [Test]
        public void Follow_KeepsBends_AndAddsAStepToASinglePiece()
        {
            // a branch of one level piece: its end moves up by 3, so a step goes in the middle
            List<List<Point>> one = new() { new List<Point> { P(0, 10), P(20, 10) } };
            Assert.That(WireStretch.Follow(one, new List<Point> { P(0, 10) }, new List<Point> { P(0, 7) }), Is.True);
            Assert.That(Text(one), Is.EqualTo("0,7 10,7 10,10 20,10"));

            // a bend after the end piece slides along the upright piece after it
            List<List<Point>> bent = new() { new List<Point> { P(0, 10), P(8, 10), P(8, 30), P(20, 30) } };
            WireStretch.Follow(bent, new List<Point> { P(0, 10) }, new List<Point> { P(-2, 14) });
            Assert.That(Text(bent), Is.EqualTo("-2,14 8,14 8,30 20,30"));

            // both ends on the moved chip: the branch moves whole
            List<List<Point>> both = new() { new List<Point> { P(0, 10), P(5, 10), P(5, 20), P(0, 20) } };
            WireStretch.Follow(both, new List<Point> { P(0, 10), P(0, 20) }, new List<Point> { P(4, 12), P(4, 22) });
            Assert.That(Text(both), Is.EqualTo("4,12 9,12 9,22 4,22"));

            // an end that is not on a moved pin: nothing changes
            Assert.That(WireStretch.Follow(bent, new List<Point> { P(99, 99) }, new List<Point> { P(0, 0) }), Is.False);
        }

        [Test]
        public void Follow_TakesASideBranchAlong_WhenItJoinedTheStretchedEndPiece()
        {
            // B16: the first branch's end piece (0,10)-(8,10) moves down 4 with its pin; the side
            // branch joined it at (4,10), so its joining point slides to (4,14) and it keeps its
            // own bend at (4,30)
            List<List<Point>> tree = new()
            {
                new List<Point> { P(0, 10), P(8, 10), P(8, 40), P(20, 40) },
                new List<Point> { P(30, 30), P(4, 30), P(4, 10) },
            };
            WireStretch.Follow(tree, new List<Point> { P(0, 10) }, new List<Point> { P(0, 14) });
            Assert.That(Text(tree), Is.EqualTo("0,14 8,14 8,40 20,40 | 30,30 4,30 4,14"));

            // a branch moved whole takes its side branch along by the same step
            List<List<Point>> both = new()
            {
                new List<Point> { P(0, 10), P(5, 10), P(5, 20), P(0, 20) },
                new List<Point> { P(20, 15), P(5, 15) },
            };
            WireStretch.Follow(both, new List<Point> { P(0, 10), P(0, 20) }, new List<Point> { P(0, 12), P(0, 22) });
            Assert.That(Text(both), Is.EqualTo("0,12 5,12 5,22 0,22 | 20,15 5,15"), "an upright piece moved along itself: the join stays on it");

            // a join on a piece that did not move stays as it is
            List<List<Point>> far = new()
            {
                new List<Point> { P(0, 10), P(8, 10), P(8, 40), P(20, 40) },
                new List<Point> { P(30, 25), P(8, 25) },
            };
            WireStretch.Follow(far, new List<Point> { P(0, 10) }, new List<Point> { P(0, 14) });
            Assert.That(Text(far), Is.EqualTo("0,14 8,14 8,40 20,40 | 30,25 8,25"));
        }

        [Test]
        public void MovePiece_StretchesNeighbours_AndAddsAStubAtABranchEnd()
        {
            // the middle upright piece moves 4 right: the level pieces on each side stretch
            List<List<Point>> z = new() { new List<Point> { P(0, 10), P(8, 10), P(8, 30), P(20, 30) } };
            WireStretch.MovePiece(z, 0, 1, 4);
            Assert.That(Text(z), Is.EqualTo("0,10 12,10 12,30 20,30"));

            // the end piece moves down 3: the pin end stays and a short upright piece joins it
            List<List<Point>> end = new() { new List<Point> { P(0, 10), P(8, 10), P(8, 30) } };
            WireStretch.MovePiece(end, 0, 0, 3);
            Assert.That(Text(end), Is.EqualTo("0,10 0,13 8,13 8,30"));

            // a later branch that ended on the slid piece comes along
            List<List<Point>> tree = new()
            {
                new List<Point> { P(0, 10), P(8, 10), P(8, 30), P(20, 30) },
                new List<Point> { P(30, 20), P(8, 20) },
            };
            WireStretch.MovePiece(tree, 0, 1, 4);
            Assert.That(Text(tree), Is.EqualTo("0,10 12,10 12,30 20,30 | 30,20 12,20"));

            Assert.Throws<System.ArgumentException>(() => WireStretch.MovePiece(z, 0, 9, 1));
        }

        [Test]
        public void DraggingAPieceOfARoutedWire_FixesItsPath_InOneUndoStep()
        {
            SheetSession s = Demo();
            string key = KeyOf(s, "CLK");
            Assert.That(s.Editor.WirePathOf("CLK"), Is.Null, "routed, not fixed, to start with");
            List<List<DrawPoint>> branches = s.Drawing.WireBranches[key];
            // an upright piece that is not a branch end on either side
            int branch = -1, piece = -1;
            for (int b = 0; b < branches.Count && branch < 0; b++)
            {
                for (int i = 1; i + 2 < branches[b].Count && branch < 0; i++)
                {
                    if (branches[b][i].X == branches[b][i + 1].X)
                    {
                        branch = b;
                        piece = i;
                    }
                }
            }
            Assert.That(branch, Is.GreaterThanOrEqualTo(0), "CLK has an upright middle piece: " + Shape(s.Drawing, key));
            DrawPoint a = branches[branch][piece], c = branches[branch][piece + 1];
            double x = a.X, y = (a.Y + c.Y) / 2;
            EditTool tool = new(s);
            tool.PointerDown(x, y);
            Assert.That(tool.Gesture, Is.EqualTo(EditGesture.MoveWire));
            tool.PointerMove(x + (2 * U), y + 7);
            List<DrawPoint> ghost = tool.WirePreview();
            Assert.That(ghost.Count, Is.GreaterThanOrEqualTo(2), "an outline of the moved piece is shown while dragging");
            Assert.That(ghost[piece].X, Is.EqualTo(a.X + (2 * U)), "the outline moves sideways only, in whole grid steps");
            tool.PointerUp(x + (2 * U), y + 7);

            WirePath? w = s.Editor.WirePathOf("CLK");
            Assert.That(w, Is.Not.Null, tool.Message);
            Assert.That(s.Drawing.KeptWires, Does.Contain(key), string.Join("; ", s.Drawing.RerouteReasons));
            AssertSquare(w!);
            bool found = false;
            List<List<DrawPoint>> now = s.Drawing.WireBranches[key];
            for (int b = 0; b < now.Count; b++)
            {
                for (int i = 0; i + 1 < now[b].Count; i++)
                {
                    if (now[b][i].X == a.X + (2 * U) && now[b][i + 1].X == a.X + (2 * U))
                        found = true;
                }
            }
            Assert.That(found, Is.True, "the upright piece is now 2 grid steps right: " + Shape(s.Drawing, key));

            tool.Undo();
            Assert.That(s.Editor.WirePathOf("CLK"), Is.Null, "one undo: routed again");
        }

        [Test]
        public void ADragThatWouldRunThroughAChip_IsRefused_AndChangesNothing()
        {
            SheetSession s = Demo();
            string key = KeyOf(s, "DATA");
            List<List<DrawPoint>> branches = s.Drawing.WireBranches[key];
            DrawPoint a = branches[0][0], c = branches[0][1];
            EditTool tool = new(s);
            tool.PointerDown((a.X + c.X) / 2, (a.Y + c.Y) / 2);
            Assert.That(tool.Gesture, Is.EqualTo(EditGesture.MoveWire));
            // far over the top of the paper: off the grid
            tool.PointerUp((a.X + c.X) / 2, -5000);
            Assert.That(tool.Message, Does.StartWith("That wire cannot go there"));
            Assert.That(s.Editor.WirePathOf("DATA"), Is.Null);
            Assert.That(s.Editor.CanRedo, Is.False, "a refused drag leaves nothing to redo");
        }

        private static SheetSession Demo()
        {
            SheetSession s = new(DemoSheetLayoutTests.Demo, SymbolStyle.NorskData, DemoSheetLayoutTests.Catalog);
            s.Editor.ReadOnly = false;
            return s;
        }

        private static Point P(double x, double y) => new() { X = x, Y = y };

        private static string Text(List<List<Point>> branches)
        {
            System.Text.StringBuilder sb = new();
            for (int b = 0; b < branches.Count; b++)
            {
                if (b > 0)
                    sb.Append(" | ");
                for (int i = 0; i < branches[b].Count; i++)
                    sb.Append(i > 0 ? " " : "").Append(branches[b][i].X).Append(',').Append(branches[b][i].Y);
            }
            return sb.ToString();
        }

        private static string KeyOf(SheetSession s, string name)
        {
            for (int i = 0; i < s.Netlist.Nets.Count; i++)
            {
                if (s.Netlist.Nets[i].Name == name)
                    return SheetLayout.NetKey(s.Netlist.Nets[i]);
            }
            Assert.Fail("no signal " + name);
            return "";
        }

        private static void AssertSquare(WirePath w)
        {
            for (int b = 0; b < w.Branches.Count; b++)
            {
                for (int i = 1; i < w.Branches[b].Count; i++)
                {
                    Point p = w.Branches[b][i - 1], q = w.Branches[b][i];
                    Assert.That(p.X == q.X || p.Y == q.Y, Is.True, "slanted piece in branch " + b + " at " + i);
                }
            }
        }

        private static void AssertEndsOn(SheetSession s, WirePath w, string pin)
        {
            DrawPoint p = s.Drawing.Pins[pin];
            double x = SheetLayout.XToMm(s.Drawing, p.X), y = SheetLayout.ToMm(p.Y);
            for (int b = 0; b < w.Branches.Count; b++)
            {
                List<Point> pts = w.Branches[b];
                if ((pts[0].X == x && pts[0].Y == y) || (pts[^1].X == x && pts[^1].Y == y))
                    return;
            }
            Assert.Fail("no branch ends on " + pin);
        }

        private static string Shape(SchematicDrawing d, string key)
        {
            List<List<DrawPoint>> branches = d.WireBranches[key];
            System.Text.StringBuilder sb = new();
            for (int b = 0; b < branches.Count; b++)
            {
                for (int i = 0; i < branches[b].Count; i++)
                    sb.Append(branches[b][i].X).Append(',').Append(branches[b][i].Y).Append("  ");
                sb.Append('|');
            }
            return sb.ToString();
        }
    }
}
