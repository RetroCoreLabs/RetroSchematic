//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using Avalonia.Headless.NUnit;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Desktop.Tests
{
    /// <summary>
    /// The board rows on the PCB photo grid: a card without rows shows starting lines marked
    /// "A?" (never stored), and dragging a row line stores the card's rows; an overlap between two
    /// rows stays as it was (Ronny, 2026-12-11: the grid showed no A to E on nine NORD-10 cards).
    /// </summary>
    [TestFixture]
    public class BoardRowsTests
    {
        private static readonly string Sheet1056 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1056-process-input.rsc");
        private static readonly string Sheet1002 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1002-registers.rsc");

        [AvaloniaTest]
        public void ACardWithoutRows_ShowsAQuestionMark_AndARowLineDragStoresTheRows()
        {
            MainWindow w = new() { Width = 1400, Height = 900 };
            w.Show();
            w.OpenSheet(Sheet1056);
            Assert.That(w.RowsStored, Is.False, "card 1056 has no board rows yet");
            w.ShowView(MainWindow.ViewFront);
            w.SetBoardGrid(true);
            Assert.That(Labels(w), Does.Contain("A?").And.Contain("E?"), "starting lines are marked as not set");
            Assert.That(w.Session!.Editor.Root.Pcb?.Rows, Is.Null, "showing the starting lines stores nothing");

            Assert.That(w.RunCommand("ui.board.row-line 1 40"), Is.EqualTo("Setting the board rows needs edit mode."));
            w.SetEditMode(true);
            Assert.That(w.RunCommand("ui.board.row-line 1 40"), Is.Null);
            List<GridRow> rows = w.Session.Editor.Root.Pcb!.Rows!;
            Assert.That(rows, Has.Count.EqualTo(5));
            Assert.That(rows[0].Name + rows[4].Name, Is.EqualTo("AE"));
            Assert.That(rows[0].ToMm, Is.EqualTo(40));
            Assert.That(rows[1].FromMm, Is.EqualTo(40));
            Assert.That(w.Session.Editor.Root.Pcb.Template, Is.EqualTo("nord10-card"));
            Assert.That(w.Session.Editor.Root.Pcb.RowsSource!.Place, Does.Contain("dragged by hand"));
            Assert.That(Labels(w), Does.Contain("A").And.Not.Contain("A?"), "stored rows have no question mark");
            BoardViewTests.Save(w, "board-rows");
            // the photo chips found before the rows were set had only their column ("7?"): now each
            // not-checked chip on the board has a full code such as 7B
            List<PhotoChip> chips = w.Session.Editor.Root.Photos![0].Chips!;
            int full = 0;
            for (int i = 0; i < chips.Count; i++)
            {
                if (chips[i].Code != null && !chips[i].Code!.EndsWith('?'))
                    full++;
            }
            Assert.That(full, Is.GreaterThan(chips.Count / 2), "most chips get row and column");
            // a line never passes its neighbour
            Assert.That(w.RunCommand("ui.board.row-line 1 5"), Is.Null);
            Assert.That(rows = w.Session.Editor.Root.Pcb.Rows!, Is.Not.Null);
            Assert.That(rows[0].ToMm, Is.EqualTo(rows[0].FromMm + 1), "1 mm under the top line");
            w.Close();
        }

        [AvaloniaTest]
        public void MovingALine_KeepsTheOverlapBetweenTwoRows()
        {
            MainWindow w = new() { Width = 1400, Height = 900 };
            w.Show();
            w.OpenSheet(Sheet1002);
            w.SetEditMode(true);
            // 1002: A 12-46 and B 34-58 overlap on purpose; their line is at 40
            Assert.That(w.RunCommand("ui.board.row-line 1 42"), Is.Null);
            List<GridRow> rows = w.Session!.Editor.Root.Pcb!.Rows!;
            Assert.That(rows[0].ToMm, Is.EqualTo(48));
            Assert.That(rows[1].FromMm, Is.EqualTo(36));
            Assert.That(rows[2].FromMm, Is.EqualTo(57), "the other rows stay");
            w.Close();
        }

        /// <summary>
        /// Card 1056 has no rows. Its drawing codes pair with only three photo chips, and rows fitted to
        /// them leave the bottom chip row outside row E (seen on the test picture, 2026-12-11), so they
        /// are refused and the even split is shown with the reason. A drawing chip box still gets the
        /// photo's answer by column; Use rows stores the lines shown.
        /// </summary>
        [AvaloniaTest]
        public void RowsFromTheDrawingAreRefused_WhenAChipFallsOutside_AndABoxGetsThePhotosAnswer()
        {
            MainWindow w = new() { Width = 1700, Height = 900 };
            w.Show();
            w.OpenSheet(Sheet1056);
            // the colour finder's 15 boxes on this photo (2026-12-12), most on bare board: written here,
            // not read from the card, because the card's photo has since been checked
            int[] junk = { 917, 709, 136, 102, 860, 991, 245, 139, 652, 501, 142, 339, 2293, 515, 111, 193, 1920, 518, 216, 145, 2555, 777, 148, 113, 2555, 891, 148, 207, 1911, 911, 185, 145, 2304, 1307, 99, 170, 831, 1529, 136, 293, 572, 1541, 111, 333, 307, 1584, 128, 270, 2555, 2096, 111, 313, 188, 2099, 256, 356, 584, 2384, 108, 190 };
            List<PhotoChip> boxes = new();
            for (int i = 0; i < junk.Length; i += 4)
                boxes.Add(new PhotoChip { X = junk[i], Y = junk[i + 1], Width = junk[i + 2], Height = junk[i + 3] });
            w.Session!.Editor.Root.Photos![0].Chips = boxes;
            w.ShowView(MainWindow.ViewFront);
            w.SetBoardGrid(true);
            TestContext.Out.WriteLine(w.RowsShownFrom);
            Assert.That(w.RowsShownFrom, Does.StartWith("an even split").And.Contain("refused").And.Contain("outside every row"));

            w.ShowView(MainWindow.ViewOriginal);
            w.ShowReview(true);
            // box 11 is 5D 8097; with no rows only the column can be matched
            w.PickReviewBox(11);
            string state = w.ReviewStateText();
            TestContext.Out.WriteLine(state);
            Assert.That(state, Does.Contain("found in column 5 of the photo").Or.Contain("not even in its column"));

            Assert.That(w.RunCommand("ui.board.rows-accept"), Is.Null);
            Assert.That(w.RowsStored, Is.False, "read-only: nothing stored");
            w.SetEditMode(true);
            Assert.That(w.RunCommand("ui.board.rows-accept"), Is.Null);
            Assert.That(w.RowsStored, Is.True);
            w.PickReviewBox(11);
            Assert.That(w.ReviewStateText(), Does.Not.Contain("rows are not set"), "after the rows are stored the full code is matched");
            // the trained photo finder is in the models folder since 2026-12-23 (photo-chips-A.onnx, round t4
            // of the chip-finder trial): finding again runs it instead of the colour rule, and says so
            w.ShowView(MainWindow.ViewFront);
            Assert.That(w.RunCommand("ui.photo-chip.find"), Is.Null);
            Assert.That(w.ChipFinderUsed, Does.StartWith("the trained photo finder"));
            w.Close();
        }

        [AvaloniaTest]
        public void TheCheckedChipsOf1056_GiveRowsSuggestedFromTheDrawing()
        {
            // card 1056's photo with its 31 chips boxed by reading the photo (2026-12-14): the rows fitted
            // to the drawing's codes leave no chip outside, so they are suggested
            MainWindow w = new() { Width = 1700, Height = 900 };
            w.Show();
            w.OpenSheet(Sheet1056);
            w.ShowView(MainWindow.ViewFront);
            w.SetBoardGrid(true);
            TestContext.Out.WriteLine(w.RowsShownFrom);
            Assert.That(w.RowsShownFrom, Does.StartWith("suggested from the drawing"));
            w.Close();
        }

        private static List<string> Labels(MainWindow w)
        {
            List<string> t = new();
            for (int i = 0; w.Front.GridLabels != null && i < w.Front.GridLabels.Count; i++)
                t.Add(w.Front.GridLabels[i].Text);
            return t;
        }
    }
}
