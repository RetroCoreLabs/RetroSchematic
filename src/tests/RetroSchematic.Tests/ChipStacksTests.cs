//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using NUnit.Framework;
using RetroSchematic.Recognition;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The splitting of a column of chips into its chips (<see cref="ChipStacks"/>), on ink drawn here.
    /// </summary>
    [TestFixture]
    public class ChipStacksTests
    {
        private const int W = 300;
        private const int H = 700;

        /// <summary>
        /// A column with three full lines across is four chips, whatever part of it the box handed in covers.
        /// </summary>
        [Test]
        public void AColumnWithThreeLinesAcross_IsFourChips_FromABoxThatCoversOnlyAPartOfIt()
        {
            byte[] ink = new byte[W * H];
            Column(ink, 100, 158, 50, 570);
            Across(ink, 100, 158, 180);
            Across(ink, 100, 158, 310);
            Across(ink, 100, 158, 440);

            // the box starts in the second chip, ends in the third, and is a few pixels off at both sides
            List<StackSection>? parts = ChipStacks.Split(ink, W, H, 96, 230, 66, 170, 20);

            Assert.That(parts, Is.Not.Null);
            Assert.That(parts!.Count, Is.EqualTo(4));
            int[] tops = { 51, 180, 310, 440 };
            int[] bottoms = { 180, 310, 440, 569 };
            for (int i = 0; i < 4; i++)
            {
                Assert.That(parts[i].X, Is.InRange(99, 102), "left edge of chip " + i);
                Assert.That(parts[i].X + parts[i].Width - 1, Is.InRange(157, 160), "right edge of chip " + i);
                Assert.That(parts[i].Y, Is.InRange(tops[i] - 2, tops[i] + 2), "top of chip " + i);
                Assert.That(parts[i].Y + parts[i].Height - 1, Is.InRange(bottoms[i] - 2, bottoms[i] + 2), "bottom of chip " + i);
            }
        }

        /// <summary>
        /// A dashed line across (a chip drawn in two halves beside the halves of its neighbour) cuts too.
        /// </summary>
        [Test]
        public void ADashedLineAcross_CutsTheColumn()
        {
            byte[] ink = new byte[W * H];
            Column(ink, 100, 158, 50, 310);
            for (int x = 106; x < 152; x += 12)
                Fill(ink, x, 179, x + 6, 181);

            List<StackSection>? parts = ChipStacks.Split(ink, W, H, 100, 60, 59, 240, 20);

            Assert.That(parts, Is.Not.Null);
            Assert.That(parts!.Count, Is.EqualTo(2));
            Assert.That(parts[0].Y + parts[0].Height - 1, Is.InRange(178, 182));
        }

        /// <summary>
        /// The feet of a position code written across the column, with a pin's stub running in under them,
        /// are not a line: three strokes in one band of rows, with the letters going on above.
        /// </summary>
        [Test]
        public void TheFeetOfAWrittenCode_AreNotALine()
        {
            byte[] ink = new byte[W * H];
            Column(ink, 100, 158, 50, 310);

            // three letters, each a stroke 8 wide and 22 tall, ending on one row
            Fill(ink, 108, 160, 115, 181);
            Fill(ink, 124, 160, 131, 181);
            Fill(ink, 140, 160, 147, 181);

            // a pin's stub that runs a third of the way in, just under the letters
            Fill(ink, 100, 182, 120, 183);

            List<StackSection>? parts = ChipStacks.Split(ink, W, H, 100, 60, 59, 240, 20);

            Assert.That(parts, Is.Not.Null);
            Assert.That(parts!.Count, Is.EqualTo(1), "the writing must not cut the chip in two");
        }

        /// <summary>
        /// A strip too low to hold a chip's code goes with the chip beside it.
        /// </summary>
        [Test]
        public void AStripLowerThanALineOfWriting_IsNoChipOfItsOwn()
        {
            byte[] ink = new byte[W * H];
            Column(ink, 100, 158, 50, 310);
            Across(ink, 100, 158, 70);

            List<StackSection>? parts = ChipStacks.Split(ink, W, H, 100, 60, 59, 240, 20);

            Assert.That(parts, Is.Not.Null);
            Assert.That(parts!.Count, Is.EqualTo(1));
            Assert.That(parts[0].Y, Is.InRange(49, 52));
        }

        /// <summary>
        /// A box with no long side lines under it is not a column: the caller keeps its box.
        /// </summary>
        [Test]
        public void ABoxOnNoRectangle_GivesNull()
        {
            byte[] ink = new byte[W * H];

            // only a left side line
            Fill(ink, 100, 50, 102, 310);
            Assert.That(ChipStacks.Split(ink, W, H, 100, 60, 59, 240, 20), Is.Null);

            // an empty page, and a box that reaches outside the page
            Assert.That(ChipStacks.Split(new byte[W * H], W, H, 100, 60, 59, 240, 20), Is.Null);
            Assert.That(ChipStacks.Split(ink, W, H, 280, 60, 59, 240, 20), Is.Null);
        }

        // a rectangle outline three pixels thick
        private static void Column(byte[] ink, int x0, int x1, int y0, int y1)
        {
            Fill(ink, x0, y0, x0 + 2, y1);
            Fill(ink, x1, y0, x1 + 2, y1);
            Across(ink, x0, x1, y0);
            Across(ink, x0, x1, y1 - 2);
        }

        private static void Across(byte[] ink, int x0, int x1, int y) => Fill(ink, x0, y, x1 + 2, y + 2);

        private static void Fill(byte[] ink, int x0, int y0, int x1, int y1)
        {
            for (int y = y0; y <= y1; y++)
            {
                for (int x = x0; x <= x1; x++)
                    ink[(y * W) + x] = 255;
            }
        }
    }
}
