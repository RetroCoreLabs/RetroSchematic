//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Recognition;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// Chips drawn side by side in one body (a row of memory chips): the page analyser boxes the first,
    /// <see cref="SideBySide"/> finds the rest from the full-height lines between them.
    /// </summary>
    [TestFixture]
    public class SideBySideTests
    {
        private static readonly string Card3094 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3094-n-100-ethernet-if-ii.rsc");

        /// <summary>
        /// Card 3094 page 4: the box at 17H has 18H-23H beside it (6 chips), the box at 24H has
        /// 17G-24G (8 chips); every other chip box on pages 1-5 stands alone. Measured 2026-12-09.
        /// </summary>
        [Test]
        public void Card3094_TheTwoMemoryRows_GiveTheirFourteenChips_AndNoOtherBoxGrows()
        {
            SheetEditor e = new(NetlistReader.ReadFile(Card3094), null) { Files = SheetAttachments.Load(Card3094) };
            Netlist n = e.Root;
            int[] perPage = new int[6];
            for (int s = 1; s <= 5; s++)
            {
                GreyImage page = GreyImage.FromEncoded(e.SourcePicture(s, 300, out _));
                for (int i = 0; i < n.ReviewBoxes!.Count; i++)
                {
                    ReviewBox b = n.ReviewBoxes[i];
                    if (b.Source != s || b.Kind != ReviewBoxes.KindChip)
                        continue;
                    List<(int X, int Width)> cells = SideBySide.Right(page, (int)b.X, (int)b.Y, (int)b.Width, (int)b.Height);
                    if (b.Code == "17H")
                        Assert.That(cells, Has.Count.EqualTo(6), "18H to 23H");
                    else if (b.Code == "24H")
                        Assert.That(cells, Has.Count.EqualTo(8), "17G to 24G");
                    else
                        Assert.That(cells, Is.Empty, "box " + (i + 1) + " " + b.Code + " stands alone");
                    perPage[s] += cells.Count;
                    for (int k = 0; k < cells.Count; k++)
                        Assert.That(cells[k].Width, Is.InRange(50, 70), "one chip is about 59 pixels wide on that page");
                }
            }
            Assert.That(perPage[4], Is.EqualTo(14));
            // adding them twice adds nothing the second time
            GreyImage p4 = GreyImage.FromEncoded(e.SourcePicture(4, 300, out _));
            List<ReviewBox> found = SideBySide.Boxes(n, 4, p4, System.DateTimeOffset.Now);
            Assert.That(found, Has.Count.EqualTo(14));
            e.AddFoundReviewBoxes(found);
            Assert.That(SideBySide.Boxes(n, 4, p4, System.DateTimeOffset.Now), Is.Empty);
        }
    }
}
