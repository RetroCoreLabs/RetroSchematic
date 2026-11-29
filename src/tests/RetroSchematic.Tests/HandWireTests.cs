//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// Drawing a wire path by hand with the mouse in edit mode (PLAN section 1b): clicks from a
    /// pin to a pin with square corners, kept as the signal's fixed path in one undo step, Esc
    /// drops it, and a path the layout would not keep is refused with the reason.
    /// </summary>
    [TestFixture]
    public class HandWireTests
    {
        private static SheetSession Demo()
        {
            SheetSession s = new(DemoSheetLayoutTests.Demo, SymbolStyle.NorskData, DemoSheetLayoutTests.Catalog);
            s.Editor.ReadOnly = false;
            return s;
        }

        // a routed two-pin signal whose wire is level from pin a, upright, then level to pin b
        private static Net LShaped(SheetSession s, out string a, out string b)
        {
            for (int i = 0; i < s.Netlist.Nets.Count; i++)
            {
                Net n = s.Netlist.Nets[i];
                if (n.Pins.Count != 2 || !s.Drawing.WireBranches.TryGetValue(SheetLayout.NetKey(n), out List<List<DrawPoint>>? br) || br.Count != 1 || br[0].Count != 4)
                    continue;
                List<DrawPoint> w = br[0];
                if (w[0].Y != w[1].Y || w[1].X != w[2].X || w[2].Y != w[3].Y)
                    continue;
                if (!s.Drawing.Pins.TryGetValue(n.Pins[0].At, out DrawPoint p0) || !s.Drawing.Pins.TryGetValue(n.Pins[1].At, out DrawPoint p1))
                    continue;
                // a pin end off the grid is taken to its nearest grid point, as the router does
                bool firstAtA = System.Math.Abs(p0.X - w[0].X) <= WireRouter.Step / 2 && System.Math.Abs(p0.Y - w[0].Y) <= WireRouter.Step / 2;
                a = firstAtA ? n.Pins[0].At : n.Pins[1].At;
                b = firstAtA ? n.Pins[1].At : n.Pins[0].At;
                return n;
            }
            Assert.Fail("the demo sheet has such a two-pin wire");
            a = b = "";
            return null!;
        }

        [Test]
        public void ClicksFromAPinToAPin_FixTheWire_InOneUndoStep()
        {
            SheetSession s = Demo();
            Net n = LShaped(s, out string a, out string b);
            string key = SheetLayout.NetKey(n);
            List<DrawPoint> routed = s.Drawing.WireBranches[key][0];
            EditTool tool = new(s);
            tool.StartHandWire();
            Assert.That(tool.Gesture, Is.EqualTo(EditGesture.HandWire));
            Assert.That(s.PinPoint(a, out double ax, out double ay), Is.True);
            tool.PointerDown(ax, ay);
            tool.PointerUp(ax, ay);
            Assert.That(tool.HandWireFor, Is.EqualTo(key), tool.Message);
            // the two corners, clicked on the old wire (the branch being replaced is not an end)
            tool.PointerDown(routed[1].X, routed[1].Y);
            tool.PointerDown(routed[2].X, routed[2].Y);
            Assert.That(tool.HandWirePoints.Count, Is.EqualTo(3), tool.Message);
            Assert.That(s.PinPoint(b, out double bx, out double by), Is.True);
            tool.PointerDown(bx, by);
            tool.PointerUp(bx, by);
            Assert.That(tool.HandWireFor, Is.Null);
            Assert.That(tool.Message, Does.Contain("drawn and fixed"), tool.Message);
            WirePath? w = s.Editor.WirePathOf(n.Name, n.Active == ActiveLevel.None ? null : n.Active);
            Assert.That(w, Is.Not.Null);
            Assert.That(w!.Branches.Count, Is.EqualTo(1));
            Assert.That(w.Branches[0].Count, Is.EqualTo(4));
            for (int i = 0; i < 4; i++)
            {
                Assert.That(w.Branches[0][i].X, Is.EqualTo(SheetLayout.XToMm(s.Drawing, routed[i].X)));
                Assert.That(w.Branches[0][i].Y, Is.EqualTo(SheetLayout.ToMm(routed[i].Y)));
            }
            Assert.That(s.Drawing.KeptWires, Does.Contain(key));
            // one undo step takes it all away
            s.Editor.Undo();
            Assert.That(s.Editor.WirePathOf(n.Name, n.Active == ActiveLevel.None ? null : n.Active), Is.Null);
            Assert.That(s.Editor.CanUndo, Is.False);
        }

        [Test]
        public void Escape_DropsTheWireBeingDrawn()
        {
            SheetSession s = Demo();
            Net n = LShaped(s, out string a, out _);
            EditTool tool = new(s);
            tool.StartHandWire();
            s.PinPoint(a, out double ax, out double ay);
            tool.PointerDown(ax, ay);
            tool.PointerDown(ax + 60, ay);
            Assert.That(tool.HandWirePoints.Count, Is.EqualTo(2));
            tool.Cancel();
            Assert.That(tool.Gesture, Is.EqualTo(EditGesture.None));
            Assert.That(tool.HandWireFor, Is.Null);
            Assert.That(tool.HandWirePoints.Count, Is.EqualTo(0));
            Assert.That(s.Editor.WirePathOf(n.Name), Is.Null);
            Assert.That(s.Editor.CanUndo, Is.False);
        }

        [Test]
        public void APathThroughAChip_IsRefused_WithTheReason()
        {
            SheetSession s = Demo();
            Net n = LShaped(s, out string a, out string b);
            string key = SheetLayout.NetKey(n);
            string partA = a.Substring(0, a.LastIndexOf('.')), partB = b.Substring(0, b.LastIndexOf('.'));
            PartFrame f = default;
            bool found = false;
            // a dictionary has no index, so foreach walks it
            foreach (KeyValuePair<string, PartFrame> kv in s.Drawing.Frames)
            {
                if (kv.Key != partA && kv.Key != partB)
                {
                    f = kv.Value;
                    found = true;
                    break;
                }
            }
            Assert.That(found, Is.True);
            DrawPoint pa = s.Drawing.Pins[a], pb = s.Drawing.Pins[b];
            double fx = SheetLayout.XToMm(s.Drawing, f.X + (f.Width / 2)), fy = SheetLayout.ToMm(f.Y + (f.Height / 2));
            double ax = SheetLayout.XToMm(s.Drawing, pa.X), ay = SheetLayout.ToMm(pa.Y);
            double bx = SheetLayout.XToMm(s.Drawing, pb.X), by = SheetLayout.ToMm(pb.Y);
            List<Point> through = new()
            {
                new Point { X = ax, Y = ay }, new Point { X = ax, Y = fy }, new Point { X = fx, Y = fy },
                new Point { X = fx, Y = by }, new Point { X = bx, Y = by },
            };
            SheetEditException? e = Assert.Throws<SheetEditException>(() => s.DrawWireBranch(key, through));
            Assert.That(e!.Message, Does.StartWith("That wire cannot go there:").And.Contain("Nothing was changed"));
            Assert.That(s.Editor.WirePathOf(n.Name, n.Active == ActiveLevel.None ? null : n.Active), Is.Null);
            Assert.That(s.Editor.CanUndo, Is.False, "the refused change leaves no undo step");
        }

        [Test]
        public void AWireThatDoesNotEndOnItsSignal_IsRefused()
        {
            SheetSession s = Demo();
            Net n = LShaped(s, out string a, out _);
            DrawPoint pa = s.Drawing.Pins[a];
            double ax = SheetLayout.XToMm(s.Drawing, pa.X), ay = SheetLayout.ToMm(pa.Y);
            List<Point> loose = new() { new Point { X = ax, Y = ay }, new Point { X = ax, Y = ay + 500 } };
            SheetEditException? e = Assert.Throws<SheetEditException>(() => s.DrawWireBranch(SheetLayout.NetKey(n), loose));
            Assert.That(e!.Message, Does.Contain("does not end at a pin"));
        }
    }
}
