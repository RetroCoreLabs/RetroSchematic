//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using System.Runtime.InteropServices;
using Avalonia;
using Avalonia.Headless.NUnit;
using Avalonia.Media.Imaging;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The chip bodies found on a real board photo (card 1002, the newer component-side photo).
    /// </summary>
    [TestFixture]
    public class ChipFinderTests
    {
        private static readonly string Photo = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1002-registers-files", "photos", "322001-component-side-I-new.jpg");

        [AvaloniaTest]
        public void TheOlderCard1002Photo_GivesEveryChip_AndNothingOnTheMetalStrip()
        {
            // the same 29 chips; the grey metal strip along the right edge (three false boxes before
            // the brightness test, 2026-12-07) is not a chip
            List<(int X, int Y, int Width, int Height)> found = FindOn(Path.Combine(Path.GetDirectoryName(Photo)!, "322001-component-side-I-old.jpg"), out int w, out _);
            Assert.That(found.Count, Is.EqualTo(29));
            for (int i = 0; i < found.Count; i++)
                Assert.That(found[i].X, Is.LessThan(w * 93 / 100), "a box on the metal strip at the right edge");
        }

        [AvaloniaTest]
        public void TheOutlineFinder_MatchesTheCornersSetByHand_OrGivesUp()
        {
            // card 1002, newer photo: corners set by hand 57,52 / 2073,68 / 2062,1984 / 58,1968 (the hand
            // outline is turned a little; the finder gives an upright box). Before 2026-12-08 the finder gave
            // up here: half the busiest row cut off the strip of contact fingers along the top edge
            GridPoint[]? c = Outline(Photo, new BoardSize { WidthMm = 156, HeightMm = 149 });
            Assert.That(c, Is.Not.Null, "the board is found on the newer photo");
            double[] hand = { 57, 52, 2073, 68, 2062, 1984, 58, 1968 };
            for (int i = 0; i < 4; i++)
            {
                TestContext.Out.WriteLine(c![i].X + "," + c[i].Y);
                Assert.That(Math.Abs(c[i].X - hand[2 * i]), Is.LessThan(25), "corner " + (i + 1) + " across");
                Assert.That(Math.Abs(c[i].Y - hand[(2 * i) + 1]), Is.LessThan(25), "corner " + (i + 1) + " down");
            }
            // the older photo (no corners by hand; the board fills the picture) is still found
            Assert.That(Outline(Path.Combine(Path.GetDirectoryName(Photo)!, "322001-component-side-I-old.jpg"), new BoardSize { WidthMm = 156, HeightMm = 149 }), Is.Not.Null);
            // card 3207 lies turned a quarter, with the handles and connectors sticking out: the finder gives up
            // and the corners set by hand are used
            string photos = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3207-scsi-floppy-files", "photos");
            Assert.That(Outline(Path.Combine(photos, "350007-component-side-A.jpg"), new BoardSize { WidthMm = 367, HeightMm = 280 }), Is.Null);
        }

        // the outline finder on a 600-wide copy, as the window runs it, in pixels of the whole photo
        private static GridPoint[]? Outline(string file, BoardSize size)
        {
            using Bitmap bitmap = new(file);
            PixelSize full = bitmap.PixelSize;
            int w = Math.Min(600, full.Width);
            int h = Math.Max(1, (int)Math.Round((double)full.Height * w / full.Width));
            using Bitmap small = bitmap.CreateScaledBitmap(new PixelSize(w, h), BitmapInterpolationMode.LowQuality);
            int stride = w * 4;
            byte[] pixels = new byte[stride * h];
            GCHandle pin = GCHandle.Alloc(pixels, GCHandleType.Pinned);
            try
            {
                small.CopyPixels(new PixelRect(0, 0, w, h), pin.AddrOfPinnedObject(), pixels.Length, stride);
            }
            finally
            {
                pin.Free();
            }
            GridPoint[]? c = PcbGrid.FindOutline(pixels, w, h, stride, size);
            if (c == null)
                return null;
            double k = (double)full.Width / w;
            for (int i = 0; i < 4; i++)
                c[i] = new GridPoint(c[i].X * k, c[i].Y * k);
            return c;
        }

        // the finder on the photo scaled to WorkSize on its long side, as the window does it
        private static List<(int X, int Y, int Width, int Height)> FindOn(string file, out int w, out int h)
        {
            using Bitmap full = new(file);
            w = ChipFinder.WorkSize * full.PixelSize.Width / Math.Max(full.PixelSize.Width, full.PixelSize.Height);
            h = ChipFinder.WorkSize * full.PixelSize.Height / Math.Max(full.PixelSize.Width, full.PixelSize.Height);
            using Bitmap small = full.CreateScaledBitmap(new PixelSize(w, h), BitmapInterpolationMode.MediumQuality);
            int stride = w * 4;
            byte[] pixels = new byte[stride * h];
            GCHandle pin = GCHandle.Alloc(pixels, GCHandleType.Pinned);
            try
            {
                small.CopyPixels(new PixelRect(0, 0, w, h), pin.AddrOfPinnedObject(), pixels.Length, stride);
            }
            finally
            {
                pin.Free();
            }
            // the board's scale, as the window gets it: the top edge of the board over its 156 mm.
            // The newer photo's corners are the ones saved in the card (set by hand; the outline
            // finder missed them before 2026-12-08 and now comes within 25 px); on the older photo
            // the outline finder finds them
            double topEdge;
            if (file.EndsWith("-new.jpg", StringComparison.Ordinal))
            {
                // 1002-registers.rsc, photo 3: corners 57,52 and 2073,68 on the full photo
                topEdge = Math.Sqrt((2016.0 * 2016.0) + (16.0 * 16.0)) * w / full.PixelSize.Width;
            }
            else
            {
                GridPoint[] c = PcbGrid.FindOutline(pixels, w, h, stride, new BoardSize { WidthMm = 156, HeightMm = 149 })!;
                Assert.That(c, Is.Not.Null, "the outline is found on the older photo");
                topEdge = Math.Sqrt(((c[1].X - c[0].X) * (c[1].X - c[0].X)) + ((c[1].Y - c[0].Y) * (c[1].Y - c[0].Y)));
            }
            return ChipFinder.Find(pixels, w, h, stride, topEdge / 156);
        }

        [AvaloniaTest]
        public void TheCard3094Photo_ScaledToTheTunedScale_FindsTheChips_AndThe68000AsOne()
        {
            // card 3094 (ND-100, 367 x 280 mm), photo G, corners set by hand: the finger edge runs
            // from 2460,105 to 2460,3230, so 3125 px over 367 mm. Scaled to a fixed 1000 pixels the
            // board came out at 2.5 px/mm and only 58 chips were found; the MC68000 (64 pins, 81 mm)
            // was cut into three (Ronny, 2026-12-09)
            string file = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3094-n-100-ethernet-if-ii-files", "photos", "324534-component-side-G.jpg");
            double ppm = 3125.0 / 367;
            double k = ppm / ChipFinder.TunedPxPerMm;
            using Bitmap full = new(file);
            int w = (int)Math.Round(full.PixelSize.Width / k), h = (int)Math.Round(full.PixelSize.Height / k);
            using Bitmap small = full.CreateScaledBitmap(new PixelSize(w, h), BitmapInterpolationMode.MediumQuality);
            int stride = w * 4;
            byte[] pixels = new byte[stride * h];
            GCHandle pin = GCHandle.Alloc(pixels, GCHandleType.Pinned);
            try
            {
                small.CopyPixels(new PixelRect(0, 0, w, h), pin.AddrOfPinnedObject(), pixels.Length, stride);
            }
            finally
            {
                pin.Free();
            }
            List<(int X, int Y, int Width, int Height)> found = ChipFinder.Find(pixels, w, h, stride, ChipFinder.TunedPxPerMm);
            TestContext.Out.WriteLine(found.Count + " boxes");
            // the 68000's body lies about x 1106-1818, y 1390-1590 on the full photo: one box holds
            // its middle and is at least 75 mm long
            int hits = 0;
            for (int i = 0; i < found.Count; i++)
            {
                double cx = (found[i].X + (found[i].Width / 2.0)) * k, cy = (found[i].Y + (found[i].Height / 2.0)) * k;
                if (cx > 1106 && cx < 1818 && cy > 1390 && cy < 1590)
                {
                    hits++;
                    Assert.That(Math.Max(found[i].Width, found[i].Height) / ChipFinder.TunedPxPerMm, Is.GreaterThan(75), "the 68000 box is as long as the chip");
                }
            }
            Assert.That(hits, Is.EqualTo(1), "the 68000 is one box");
            Assert.That(found.Count, Is.GreaterThan(130), "most of the board's chips are found");
        }

        [AvaloniaTest]
        public void TheCard1002Photo_GivesMostChips_WithTheBoxesOnTheBodies()
        {
            List<(int X, int Y, int Width, int Height)> found = FindOn(Photo, out _, out _);
            // the board has 29 chips, each found once with the cut along the joints (2026-12-07,
            // counted on the photo with the boxes drawn). A change that loses chips, joins two or
            // marks false ones fails here.
            TestContext.Out.WriteLine("found " + found.Count);
            for (int i = 0; i < found.Count; i++)
                TestContext.Out.WriteLine(found[i].X + " " + found[i].Y + " " + found[i].Width + " " + found[i].Height);
            Assert.That(found.Count, Is.EqualTo(29));
            // the SN74161N in column 12, row B: its body on the 1000-wide copy runs about x 470-530,
            // y 245-370 (read off the picture); exactly one box holds its middle and fits it
            int hits = 0;
            for (int i = 0; i < found.Count; i++)
            {
                (int x, int y, int bw, int bh) = found[i];
                if (x <= 500 && x + bw >= 500 && y <= 305 && y + bh >= 305)
                {
                    hits++;
                    Assert.That(bw, Is.InRange(40, 80), "one chip wide, not two");
                    Assert.That(bh, Is.InRange(95, 150), "one chip long, not two");
                }
            }
            Assert.That(hits, Is.EqualTo(1));

            // two chips end to end in one column are two boxes, not one (Ronny, 2026-12-07: "multiple
            // chips - even of different sizes - identified as one chip, like 1C and 4C"). The middles
            // of each pair on the 1000-wide copy, read off the photo (the full photo's pixels x 0.47):
            // 4C the two 74150s, 8A the 7404 above the 74157, 2C the wide 74181 above the narrow 74157
            AssertTwoBoxes(found, (246, 371), (246, 587), "4C: two 74150s");
            AssertTwoBoxes(found, (407, 174), (407, 329), "8A: 7404 and 74157");
            AssertTwoBoxes(found, (110, 423), (110, 634), "2C: 74181 and 74157");
        }

        // each point lies in a box, and no box holds both
        private static void AssertTwoBoxes(List<(int X, int Y, int Width, int Height)> found, (int X, int Y) a, (int X, int Y) b, string what)
        {
            int inA = -1, inB = -1;
            for (int i = 0; i < found.Count; i++)
            {
                (int x, int y, int bw, int bh) = found[i];
                if (x <= a.X && x + bw >= a.X && y <= a.Y && y + bh >= a.Y)
                    inA = i;
                if (x <= b.X && x + bw >= b.X && y <= b.Y && y + bh >= b.Y)
                    inB = i;
            }
            Assert.That(inA, Is.GreaterThanOrEqualTo(0), what + ": the first chip has no box");
            Assert.That(inB, Is.GreaterThanOrEqualTo(0), what + ": the second chip has no box");
            Assert.That(inA, Is.Not.EqualTo(inB), what + ": both chips are in one box");
        }
    }
}
