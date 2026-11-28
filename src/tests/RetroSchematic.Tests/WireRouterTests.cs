//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using NUnit.Framework;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The wire router on its own: what it lays and what it takes back.
    /// </summary>
    [TestFixture]
    public class WireRouterTests
    {
        [Test]
        public void FindPath_TakesBackOnlyItsOwnCells_AWireItCrossedStaysLaid()
        {
            WireRouter router = new(300, 200);
            // one wire, level along y = 60 from x = 60 to x = 240
            List<DrawPoint> pins = new() { new DrawPoint(60, 60), new DrawPoint(240, 60) };
            List<int> outward = new() { 1, -1 };
            List<double[]> segments = new();
            List<DrawPoint> junctions = new();
            Assert.That(router.Route(1, pins, outward, 60, segments, junctions), Is.True);
            for (double x = 66; x <= 234; x += WireRouter.Step)
                Assert.That(router.IsFree(x, 60, x, 60), Is.False, "the wire is laid at x = " + x);

            // a bus path found from above the wire to below it crosses the wire once; finding it
            // lays nothing, so the wire must still be there afterwards, crossing cell and all
            List<DrawPoint> path = new();
            Assert.That(router.FindPath(5, new DrawPoint(150, 12), new DrawPoint(150, 150), path), Is.True);
            Assert.That(path.Count, Is.GreaterThanOrEqualTo(2));
            for (double x = 66; x <= 234; x += WireRouter.Step)
                Assert.That(router.IsFree(x, 60, x, 60), Is.False, "the wire is still laid at x = " + x);
            // and the bus path itself was taken back off, everywhere off the wire's row
            for (int i = 1; i < path.Count; i++)
            {
                double dx = Math.Sign(path[i].X - path[i - 1].X) * WireRouter.Step;
                double dy = Math.Sign(path[i].Y - path[i - 1].Y) * WireRouter.Step;
                for (double x = path[i - 1].X, y = path[i - 1].Y; ; x += dx, y += dy)
                {
                    if (y != 60)
                        Assert.That(router.IsFree(x, y, x, y), Is.True, "the bus path is taken back at " + x + ", " + y);
                    if (x == path[i].X && y == path[i].Y)
                        break;
                }
            }
        }
    }
}
