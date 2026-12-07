//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The piece of a board photo shown for a position code while boxes are checked.
    /// </summary>
    [TestFixture]
    public sealed class PhotoCutTests
    {
        private static readonly string Catalog = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        [Test]
        public void WithoutRows_TheWholeColumnIsCut()
        {
            BoardTemplate t = BoardTemplate.Find(Catalog, "nord10-card")!;
            Assert.That(PhotoCut.AreaMm(t, null, "3C", out GridPoint[] mm, out bool rowsKnown), Is.True);
            Assert.That(rowsKnown, Is.False);
            // column 3 centred at 9.99 + 2 x 7.62 = 25.23 mm, one step wide, the whole 149 mm
            Assert.That(mm[0].X, Is.EqualTo(25.23 - 3.81).Within(0.001));
            Assert.That(mm[1].X, Is.EqualTo(25.23 + 3.81).Within(0.001));
            Assert.That(mm[0].Y, Is.EqualTo(0));
            Assert.That(mm[2].Y, Is.EqualTo(149));
        }

        [Test]
        public void WithRows_TheCellIsCut_AndAWideCodeTakesBothColumns()
        {
            BoardTemplate t = BoardTemplate.Find(Catalog, "nord10-card")!;
            PcbLayout layout = new() { Rows = new List<GridRow> { new() { Name = "C", FromMm = 60, ToMm = 86 }, new() { Name = "D", FromMm = 86, ToMm = 112 } } };
            Assert.That(PhotoCut.AreaMm(t, layout, "7-8C-D", out GridPoint[] mm, out bool rowsKnown), Is.True);
            Assert.That(rowsKnown, Is.True);
            Assert.That(mm[1].X - mm[0].X, Is.EqualTo(2 * 7.62).Within(0.001));
            Assert.That(mm[0].Y, Is.EqualTo(60));
            Assert.That(mm[2].Y, Is.EqualTo(112));
            Assert.That(PhotoCut.AreaMm(t, layout, "notacode", out _, out _), Is.False);
            Assert.That(PhotoCut.AreaMm(t, layout, "25C", out _, out _), Is.False, "column 25 is off the 19-column grid");
        }

        [Test]
        public void Rect_TakesTheAreaToPhotoPixels_WithItsMargin_CutToThePicture()
        {
            BoardTemplate t = BoardTemplate.Find(Catalog, "nord10-card")!;
            // a photo of exactly the board at 10 pixels per mm
            GridPoint[] corners = { new(0, 0), new(1560, 0), new(1560, 1490), new(0, 1490) };
            GridPoint[] mm = { new(20, 60), new(30, 60), new(30, 86), new(20, 86) };
            Assert.That(PhotoCut.Rect(mm, corners, t.Size, false, null, 3, 1560, 1490, out int x, out int y, out int w, out int h), Is.True);
            Assert.That((x, y, w, h), Is.EqualTo((170, 570, 160, 320)));
            // the whole column runs off the top and bottom with its margin: cut to the picture there
            // (column 1 starts at 9.99 - 3.81 = 6.18 mm, so 3.18 mm with the margin: pixel 31)
            Assert.That(PhotoCut.AreaMm(t, null, "1A", out GridPoint[] col, out _), Is.True);
            Assert.That(PhotoCut.Rect(col, corners, t.Size, false, null, 3, 1560, 1490, out x, out y, out w, out h), Is.True);
            Assert.That(x, Is.EqualTo(31));
            Assert.That(y, Is.EqualTo(0));
            Assert.That(h, Is.EqualTo(1490));
        }
    }
}
