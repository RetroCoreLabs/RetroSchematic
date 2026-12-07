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
        public void TheCard1002Photo_GivesMostChips_WithTheBoxesOnTheBodies()
        {
            using Bitmap full = new(Photo);
            int w = ChipFinder.WorkSize * full.PixelSize.Width / Math.Max(full.PixelSize.Width, full.PixelSize.Height);
            int h = ChipFinder.WorkSize * full.PixelSize.Height / Math.Max(full.PixelSize.Width, full.PixelSize.Height);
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
            List<(int X, int Y, int Width, int Height)> found = ChipFinder.Find(pixels, w, h, stride);
            // the board has 33 chips; the method was measured at 27 on this photo (2026-12-07, the
            // prototype the C# follows). A change that finds far fewer, or many false ones, fails here.
            TestContext.Out.WriteLine("found " + found.Count);
            Assert.That(found.Count, Is.InRange(22, 36));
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
        }
    }
}
