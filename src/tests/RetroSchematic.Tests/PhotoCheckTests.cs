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
    /// The chips on a board photo held against what the drawing has read.
    /// </summary>
    [TestFixture]
    public sealed class PhotoCheckTests
    {
        [TestCase("SN74161N UK 7827", "74161")]
        [TestCase("F 74157PC 7827 INDONESIA", "74157")]
        [TestCase("SN74151AN F 7718", "74151A")]
        [TestCase("DM8599N DM74189N /750", "74189")]
        [TestCase("DS8831N 7833", "8831")]
        [TestCase("SN7404N G7827 | F 74157PC", "")]
        [TestCase(null, "")]
        public void TheTypeIsReadOffThePrint(string? print, string type)
        {
            Assert.That(PhotoCheck.TypeFromPrint(print), Is.EqualTo(type));
        }

        [Test]
        public void ABigChip_MatchesTheDrawingAtAnyCellItCovers_AndADifferenceIsSaid()
        {
            Netlist n = new()
            {
                Photos = new List<BoardPhoto>
                {
                    new()
                    {
                        File = "front.jpg",
                        Side = BoardSide.Component,
                        Chips = new List<PhotoChip>
                        {
                            // the 74181 over columns 1-2 and rows B-C; the drawing calls it 1B
                            new() { Code = "2C", Cells = "1-2B-C", Print = "SN74181N 7836" },
                            // a register file the drawing reads as a 7485
                            new() { Code = "10C", Cells = "10C", Print = "DM8599N DM74189N /730" },
                            // confirmed 74157 where the drawing has no type yet
                            new() { Code = "1A", Type = "74157", State = ReviewState.Accepted },
                            // nothing on the drawing here
                            new() { Code = "17A", Print = "SN7404N G 7827" },
                            new() { Code = "3E", Cells = "3E" },
                            // a chip the drawing shows only as gates (a gate box carries the code and type)
                            new() { Code = "31H", Cells = "31G-H", Print = "SN74LS00N" },
                        },
                    },
                },
                ReviewBoxes = new List<ReviewBox>
                {
                    new() { Kind = ReviewBoxes.KindChip, Code = "1B", Type = "74181" },
                    new() { Kind = ReviewBoxes.KindChip, Code = "10C", Type = "7485" },
                    new() { Kind = ReviewBoxes.KindChip, Code = "1A" },
                    new() { Kind = ReviewBoxes.KindChip, Code = "3E", Type = "74151" },
                    // a rejected box is not a reading
                    new() { Kind = ReviewBoxes.KindChip, Code = "17A", Type = "7400", State = ReviewState.Rejected },
                    // one gate of 31H: until 2026-12-09 the check took only chip boxes, so every chip drawn
                    // as gates came out "not on the drawing" (card 3094)
                    new() { Kind = ReviewBoxes.KindGate, Code = "31H", Type = "74LS00" },
                },
            };
            List<PhotoCheckRow> rows = PhotoCheck.Compare(n, 0, null);
            Assert.That(rows, Has.Count.EqualTo(6));
            Assert.That((rows[0].Match, rows[0].DrawingCode, rows[0].Type, rows[0].TypeFromPrint), Is.EqualTo((PhotoMatch.Agrees, "1B", "74181", true)));
            Assert.That((rows[1].Match, rows[1].Drawing), Is.EqualTo((PhotoMatch.Differs, "10C 7485")));
            Assert.That(PhotoCheck.Line(rows[1]), Does.Contain("DIFFERS"));
            Assert.That(rows[2].Match, Is.EqualTo(PhotoMatch.DrawingHasNoType));
            Assert.That(rows[3].Match, Is.EqualTo(PhotoMatch.NotOnDrawing));
            Assert.That(rows[4].Match, Is.EqualTo(PhotoMatch.PhotoHasNoType));
            Assert.That((rows[5].Match, rows[5].DrawingCode), Is.EqualTo((PhotoMatch.Agrees, "31H")), "a gate box is the drawing's reading too");
        }

        [TestCase("8C", "8C", "8C")]
        [TestCase("1B", "2C", "1-2B-C")]
        [TestCase("4C", "4B", "4B-C")]
        public void TheCellsOfABox_AreWrittenInNdsCodeForm(string topLeft, string bottomRight, string cells)
        {
            Assert.That(PhotoCheck.CellsOf(topLeft, bottomRight), Is.EqualTo(cells));
        }
    }
}
