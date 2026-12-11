//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The drawing's chip boxes and the board photo's chips checking each other.
    /// </summary>
    [TestFixture]
    public sealed class BoardCheckTests
    {
        [Test]
        public void ADrawingBox_GetsThePhotosAnswer_AgreeDifferNoChipOrColumnOnly()
        {
            Netlist n = new()
            {
                Photos = new List<BoardPhoto>
                {
                    new()
                    {
                        File = "front.jpg",
                        Chips = new List<PhotoChip>
                        {
                            new() { Code = "6B", Print = "SN74S157N 7820" },
                            new() { Code = "4A", Type = "74155" },
                            new() { Code = "7C" },
                            new() { Code = "9D", Type = "7400", State = ReviewState.Rejected },
                        },
                    },
                },
            };
            Assert.That(BoardCheck.ForBox(n, 0, "6B", "74S157", true).Match, Is.EqualTo(BoxPhotoMatch.Agrees));
            BoxPhotoRow differs = BoardCheck.ForBox(n, 0, "4A", "7442", true);
            Assert.That(differs.Match, Is.EqualTo(BoxPhotoMatch.Differs));
            Assert.That(differs.Text, Does.Contain("74155").And.Contain("7442"));
            Assert.That(BoardCheck.ForBox(n, 0, "7C", "7474", true).Match, Is.EqualTo(BoxPhotoMatch.PhotoHasNoType));
            // a rejected photo chip is no evidence
            Assert.That(BoardCheck.ForBox(n, 0, "9D", "7400", true).Match, Is.EqualTo(BoxPhotoMatch.NoChipThere));
            Assert.That(BoardCheck.ForBox(n, 0, "12A", "7400", true).Match, Is.EqualTo(BoxPhotoMatch.NoChipThere));
            Assert.That(BoardCheck.ForBox(n, -1, "6B", "74S157", true).Match, Is.EqualTo(BoxPhotoMatch.NoPhoto));

            // rows not set: the photo chips have only their column
            n.Photos[0].Chips = new List<PhotoChip> { new() { Code = "7?" }, new() { Code = "7?" } };
            BoxPhotoRow column = BoardCheck.ForBox(n, 0, "7C", "7474", false);
            Assert.That(column.Match, Is.EqualTo(BoxPhotoMatch.ColumnOnly));
            Assert.That(column.Chips, Is.EqualTo(new[] { 0, 1 }));
            Assert.That(BoardCheck.ForBox(n, 0, "8C", "7474", false).Match, Is.EqualTo(BoxPhotoMatch.NoChipThere));
        }

        [Test]
        public void RowsAreSuggested_FromColumnsWhereDrawingAndPhotoHaveAsManyChips()
        {
            // rows 20 mm high starting at 12 mm: A middle 22, B 42, C 62, D 82, E 102
            string[] drawing = { "4A", "4D", "5D", "6B", "6D", "7-8C-D" };
            List<(int, double)> photo = new()
            {
                (4, 21.0), (4, 83.0), // pairs 4A and 4D
                (5, 81.0),            // pairs 5D
                (6, 60.0),            // one chip, two drawn: left out
                (7, 62.0),            // the big chip's code spans columns: left out
            };
            List<GridRow>? rows = BoardCheck.RowsFromDrawing(drawing, photo, "ABCDE", out int used, out double worst, out _);
            Assert.That(rows, Is.Not.Null);
            Assert.That(used, Is.EqualTo(3));
            Assert.That(rows!.Count, Is.EqualTo(5));
            Assert.That(rows[0].Name, Is.EqualTo("A"));
            Assert.That((rows[0].FromMm + rows[0].ToMm) / 2, Is.EqualTo(21.0).Within(0.2));
            Assert.That(rows[1].ToMm - rows[1].FromMm, Is.EqualTo(20.3).Within(0.2));
            Assert.That(worst, Is.LessThan(1.5));
        }

        [Test]
        public void APairWithTheWrongCode_IsDropped_NotAveragedIn()
        {
            // 9C paired with a chip in row E's place (the finder missed the real 9C)
            string[] drawing = { "4A", "4D", "5B", "9C" };
            List<(int, double)> photo = new() { (4, 22.0), (4, 82.0), (5, 42.0), (9, 102.0) };
            List<GridRow>? rows = BoardCheck.RowsFromDrawing(drawing, photo, "ABCDE", out int used, out double worst, out _);
            Assert.That(rows, Is.Not.Null);
            Assert.That(used, Is.EqualTo(3));
            Assert.That(worst, Is.LessThan(0.5));
            Assert.That(rows![2].FromMm, Is.EqualTo(52).Within(0.2));
        }

        [Test]
        public void RowsThatLeaveAChipOutside_AreNotSuggested()
        {
            string[] drawing = { "4A", "4B" };
            List<(int, double)> photo = new() { (4, 22.0), (4, 42.0), (9, 140.0) };
            List<GridRow>? rows = BoardCheck.RowsFromDrawing(drawing, photo, "ABCDE", out _, out _, out string outside);
            Assert.That(rows, Is.Null);
            Assert.That(outside, Is.EqualTo("9? at 140 mm"));
        }

        [Test]
        public void NoRowsAreSuggested_WhenOnlyOneRowHasAPair()
        {
            List<GridRow>? rows = BoardCheck.RowsFromDrawing(new[] { "4A", "5A" }, new List<(int, double)> { (4, 20), (5, 21) }, "ABCDE", out int used, out _, out _);
            Assert.That(rows, Is.Null);
            Assert.That(used, Is.EqualTo(0));
        }
    }
}
