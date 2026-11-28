//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using NUnit.Framework;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The screen draws only the drawing steps it can show: a step outside the visible area,
    /// or a text too small to read, is skipped; group marks are always kept.
    /// </summary>
    [TestFixture]
    public class VisibleTests
    {
        [Test]
        public void AStepInside_IsDrawn_AndOneOutside_IsSkipped()
        {
            DrawItem inside = new() { Kind = DrawKind.Rect, X1 = 10, Y1 = 10, X2 = 20, Y2 = 20 };
            DrawItem outside = new() { Kind = DrawKind.Rect, X1 = 500, Y1 = 500, X2 = 20, Y2 = 20 };
            DrawItem across = new() { Kind = DrawKind.Line, X1 = -50, Y1 = 50, X2 = 300, Y2 = 50 };
            DrawItem circle = new() { Kind = DrawKind.Circle, X1 = 105, Y1 = 50, X2 = 6 };
            Assert.That(SchematicDrawing.Visible(inside, 0, 0, 100, 100, 0), Is.True);
            Assert.That(SchematicDrawing.Visible(outside, 0, 0, 100, 100, 0), Is.False);
            Assert.That(SchematicDrawing.Visible(across, 0, 0, 100, 100, 0), Is.True, "a line crossing the view");
            Assert.That(SchematicDrawing.Visible(circle, 0, 0, 100, 100, 0), Is.True, "a circle reaching in from the edge");
        }

        [Test]
        public void APathsBox_HoldsItsCurves_AndTheRoundFrontOfAnAndGate()
        {
            // an AND body from x 0 to 20, its round front of radius 10 reaching x 30
            DrawItem and = new()
            {
                Kind = DrawKind.Path,
                Path = new[]
                {
                    new PathSegment(PathOp.MoveTo, 0, 0),
                    new PathSegment(PathOp.LineTo, 20, 0),
                    new PathSegment(PathOp.ArcClockwiseTo, 20, 20, 10),
                    new PathSegment(PathOp.LineTo, 0, 20),
                    new PathSegment(PathOp.Close, 0, 0),
                },
            };
            SchematicDrawing.Bounds(and, out double l, out double t, out double r, out double b);
            Assert.That(r, Is.EqualTo(30), "the front of the arc");
            Assert.That(SchematicDrawing.Visible(and, 25, 5, 100, 15, 0), Is.True, "only the round front is in view");

            DrawItem curve = new()
            {
                Kind = DrawKind.Path,
                Path = new[] { new PathSegment(PathOp.MoveTo, 0, 0), new PathSegment(PathOp.QuadTo, 0, 20, 30, 10) },
            };
            SchematicDrawing.Bounds(curve, out l, out t, out r, out b);
            Assert.That(r, Is.EqualTo(30), "the control point");
        }

        [Test]
        public void TextTooSmall_IsSkipped_AndGroupMarks_AreKept()
        {
            DrawItem text = new() { Kind = DrawKind.Text, X1 = 10, Y1 = 20, Text = "13D", FontSize = 4 };
            Assert.That(SchematicDrawing.Visible(text, 0, 0, 100, 100, 3), Is.True);
            Assert.That(SchematicDrawing.Visible(text, 0, 0, 100, 100, 5), Is.False);
            DrawItem group = new() { Kind = DrawKind.GroupStart, Owner = "part:13D", X1 = 900, Y1 = 900 };
            Assert.That(SchematicDrawing.Visible(group, 0, 0, 100, 100, 5), Is.True);
        }
    }
}
