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
            Assert.That(rows[0].ToMm, Is.EqualTo(13), "1 mm under the top line at 12 mm");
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

        private static List<string> Labels(MainWindow w)
        {
            List<string> t = new();
            for (int i = 0; w.Front.GridLabels != null && i < w.Front.GridLabels.Count; i++)
                t.Add(w.Front.GridLabels[i].Text);
            return t;
        }
    }
}
