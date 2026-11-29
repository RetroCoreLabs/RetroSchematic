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
    /// The OR gate and the open-collector buffer are drawn in ND style as ND-13.003.01 draws
    /// them (7432 on page 10, 7407 on page 6), not as a box with the kind written in it. A buffer
    /// that the manual does not show (the three-state 74125) still shows its kind (BUGS.md B32).
    /// </summary>
    [TestFixture]
    public class NdOrBufferShapeTests
    {
        private static List<DrawItem> GateItems(SchematicDrawing d, string gate)
        {
            List<DrawItem> list = new();
            for (int i = 0; i < d.Items.Count; i++)
            {
                if (d.Items[i].Owner == "gate:" + gate && d.Items[i].Role == DrawRole.Symbol)
                    list.Add(d.Items[i]);
            }
            return list;
        }

        private static int Count(List<DrawItem> items, DrawKind kind)
        {
            int n = 0;
            for (int i = 0; i < items.Count; i++)
            {
                if (items[i].Kind == kind)
                    n++;
            }
            return n;
        }

        private static bool HasLine(List<DrawItem> items, double x1, double y1, double x2, double y2)
        {
            for (int i = 0; i < items.Count; i++)
            {
                DrawItem it = items[i];
                if (it.Kind != DrawKind.Line)
                    continue;
                bool same = Near(it.X1, x1) && Near(it.Y1, y1) && Near(it.X2, x2) && Near(it.Y2, y2);
                bool turned = Near(it.X1, x2) && Near(it.Y1, y2) && Near(it.X2, x1) && Near(it.Y2, y1);
                if (same || turned)
                    return true;
            }
            return false;
        }

        private static bool Near(double a, double b) => System.Math.Abs(a - b) < 1e-6;

        private static SchematicDrawing Draw()
        {
            Netlist n = new() { Format = "nd-netlist", FormatVersion = 1 };
            n.Sheet.Id = "T";
            n.Parts.Add(new Part { Ref = "1A", Type = "7432", Confidence = Confidence.Read });
            n.Parts.Add(new Part { Ref = "2A", Type = "7407", Confidence = Confidence.Read });
            n.Parts.Add(new Part { Ref = "3A", Type = "74125", Confidence = Confidence.Read });
            n.Gates.Add(new Gate { Id = "1A/1", Part = "1A", Kind = GateKind.Or, Inputs = new List<int> { 1, 2 }, Output = 3, Confidence = Confidence.Read });
            n.Gates.Add(new Gate { Id = "2A/1", Part = "2A", Kind = GateKind.Buffer, Inputs = new List<int> { 1 }, Output = 2, Confidence = Confidence.Read });
            n.Gates.Add(new Gate { Id = "3A/1", Part = "3A", Kind = GateKind.Buffer, Inputs = new List<int> { 2 }, Output = 3, Confidence = Confidence.Read });
            // the second gate of the 74125 with its enable pin 4 (/2G) listed as an input
            n.Gates.Add(new Gate { Id = "3A/2", Part = "3A", Kind = GateKind.Buffer, Inputs = new List<int> { 4, 5 }, Output = 6, Confidence = Confidence.Read });
            string catalog = ChipCatalog.Find(TestContext.CurrentContext.TestDirectory)!;
            return SheetLayout.Build(n, SymbolStyle.NorskData, new LayoutOptions { Catalog = new ChipCatalog(catalog) });
        }

        /// <summary>
        /// 7432: one box split down the middle, an X in the left half, a triangle in the right
        /// half with its point on the middle of the right edge.
        /// </summary>
        [Test]
        public void Or_IsTheSplitBox_WithAnXAndATriangle()
        {
            List<DrawItem> g = GateItems(Draw(), "1A/1");
            Assert.That(Count(g, DrawKind.Text), Is.Zero, "no kind written in the box");
            Assert.That(Count(g, DrawKind.Rect), Is.EqualTo(1));
            DrawItem box = g[0];
            for (int i = 0; i < g.Count; i++)
            {
                if (g[i].Kind == DrawKind.Rect)
                    box = g[i];
            }
            double x = box.X1, y = box.Y1, r = box.X1 + box.X2, b = box.Y1 + box.Y2, half = x + (box.X2 / 2), m = y + (box.Y2 / 2);
            Assert.That(Count(g, DrawKind.Line), Is.EqualTo(5));
            Assert.That(HasLine(g, half, y, half, b), Is.True, "split down the middle");
            Assert.That(HasLine(g, x, y, half, b), Is.True, "X, first stroke");
            Assert.That(HasLine(g, x, b, half, y), Is.True, "X, second stroke");
            Assert.That(HasLine(g, half, y, r, m), Is.True, "triangle, top edge");
            Assert.That(HasLine(g, r, m, half, b), Is.True, "triangle, bottom edge");
        }

        /// <summary>
        /// 7407: one box split down the middle, the left half empty, one diagonal in the right
        /// half from its bottom left corner to the middle of the right edge.
        /// </summary>
        [Test]
        public void OpenCollectorBuffer_IsTheSplitBox_WithOneDiagonal()
        {
            List<DrawItem> g = GateItems(Draw(), "2A/1");
            Assert.That(Count(g, DrawKind.Text), Is.Zero, "no kind written in the box");
            DrawItem box = g[0];
            Assert.That(box.Kind, Is.EqualTo(DrawKind.Rect));
            double y = box.Y1, r = box.X1 + box.X2, b = box.Y1 + box.Y2, half = box.X1 + (box.X2 / 2), m = y + (box.Y2 / 2);
            Assert.That(Count(g, DrawKind.Line), Is.EqualTo(2));
            Assert.That(HasLine(g, half, y, half, b), Is.True, "split down the middle");
            Assert.That(HasLine(g, half, b, r, m), Is.True, "the open-collector diagonal");
        }

        /// <summary>
        /// The three-state 74125 is not in ND-13.003.01 (BUGS.md B32): our own mark is the split
        /// box with no open-collector diagonal, and an outline triangle at the enable input
        /// when the gate lists that pin.
        /// </summary>
        [Test]
        public void ThreeStateBuffer_IsTheSplitBox_WithNoDiagonal_AndAnEnableMark()
        {
            List<DrawItem> g = GateItems(Draw(), "3A/1");
            Assert.That(Count(g, DrawKind.Text), Is.Zero, "no kind written in the box");
            Assert.That(Count(g, DrawKind.Line), Is.EqualTo(1), "only the middle line");
            Assert.That(Count(g, DrawKind.Path), Is.Zero, "the gate lists no enable pin");

            List<DrawItem> e = GateItems(Draw(), "3A/2");
            Assert.That(Count(e, DrawKind.Text), Is.Zero);
            Assert.That(Count(e, DrawKind.Line), Is.EqualTo(1));
            Assert.That(Count(e, DrawKind.Path), Is.EqualTo(1), "the enable mark");
        }
    }
}
