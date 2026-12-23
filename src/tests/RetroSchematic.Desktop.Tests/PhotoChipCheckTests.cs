//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using Avalonia.Controls;
using Avalonia.Headless.NUnit;
using NUnit.Framework;
using RetroSchematic.Desktop;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// Checking the chips on the component-side photo on the PCB front (card 1002, whose photos
    /// have their chips stored).
    /// </summary>
    [TestFixture]
    public class PhotoChipCheckTests
    {
        private static readonly string Sheet1002 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1002-registers.rsc");

        [AvaloniaTest]
        public void ClickAChip_AcceptItWithAType_AndTheNextNotCheckedIsPicked()
        {
            MainWindow w = new() { Width = 1400, Height = 900 };
            w.Show();
            w.OpenSheet(Sheet1002);
            w.ShowView(MainWindow.ViewFront);
            Border bar = w.FindControl<Border>("PhotoCheckPanel")!;
            Assert.That(bar.IsVisible, Is.True, "the check panel shows on the right of the PCB front, as the drawing check does");
            Assert.That(w.Front.ShowBoxes && w.Front.ShowGrid, Is.True, "chips and grid are switched on for checking");
            Assert.That(w.Front.GridLabels, Is.Not.Null.And.Count.GreaterThan(38), "19 column numbers twice, and the row letters");
            Netlist n = w.Session!.Editor.Root;
            // the front view shows the first component photo
            BoardPhoto photo = n.Photos![0];
            Assert.That(photo.Side, Is.EqualTo(BoardSide.Component));
            Assert.That(photo.Chips, Is.Not.Null.And.Count.GreaterThan(2));
            // the card's own chips are checked as work goes on (photo 1 was checked 2026-12-23), so the
            // test sets its own start: every chip not checked and without a type, in memory only
            for (int i = 0; i < photo.Chips!.Count; i++)
            {
                photo.Chips[i].State = ReviewState.NotChecked;
                photo.Chips[i].Type = null;
            }
            PhotoChip first = photo.Chips![0];
            Assert.That(first.State, Is.EqualTo(ReviewState.NotChecked));

            // a click in the middle of chip 1 picks it
            w.Front.ClickAt(new GridPoint(first.X + (first.Width / 2.0), first.Y + (first.Height / 2.0)));
            TextBlock text = w.FindControl<TextBlock>("PhotoChipText")!;
            Assert.That(text.Text, Does.StartWith("Chip 1 at " + first.Code));
            Assert.That(w.FindControl<DataGrid>("PhotoCheckList")!.SelectedItem, Is.InstanceOf<PhotoChipRow>(), "the list follows the pick");
            Assert.That(w.FindControl<RetroSchematic.Desktop.Controls.DetailsPanel>("Details")!.PlainText, Does.Contain("Position: " + first.Code), "Details shows the picked chip");
            Assert.That(w.FindControl<RetroSchematic.Desktop.Controls.DetailsPanel>("Details")!.PlainText, Does.Contain("Photo against drawing: "), "Details holds the photo against the drawing");
            Assert.That(w.FindControl<TextBlock>("PhotoChipMatch")!.Text, Does.Contain("Drawing: "), "the panel says what the drawing has at this place");
            // the chip drawing and the decoded print are two sections, one under the other: the print
            // must never take the chip drawing's place
            Expander print = w.FindControl<Expander>("PhotoChipMarkingSection")!;
            Assert.That(print.Parent, Is.SameAs(w.FindControl<Grid>("RightStack")), "The print decoded is its own section in the right column");
            Assert.That(Grid.GetRow(print), Is.GreaterThan(Grid.GetRow(w.FindControl<Expander>("PhotoChipSection")!)), "below the Chip section");
            Assert.That(print.IsVisible, Is.True);
            PhotoChipRow row = (PhotoChipRow)w.FindControl<DataGrid>("PhotoCheckList")!.SelectedItem!;
            Assert.That(row.Match, Is.Not.Empty, "the list has the match column");
            if (row.Type.Length == 0)
            {
                // a chip whose type is not known: said in words, no empty drawing and no Logical / Physical
                Assert.That(w.FindControl<TextBlock>("PhotoChipPinsTitle")!.Text, Is.EqualTo("Chip type unknown"));
                Assert.That(w.FindControl<TextBlock>("PhotoChipPinsNone")!.IsVisible, Is.True);
                Assert.That(w.FindControl<StackPanel>("PhotoChipWays")!.IsVisible, Is.False);
            }
            if (row.Type.Length > 0)
                Assert.That(w.FindControl<TextBlock>("PhotoChipPinsTitle")!.Text, Does.StartWith(row.Type.TrimEnd('?')), "the chip with its pins stands at the right");

            // a type, then Accept: stored, and the next chip not checked is picked
            w.FindControl<TextBox>("PhotoChipType")!.Text = "74157";
            Assert.That(w.RunCommand("ui.photo-chip.accept"), Is.Null);
            Assert.That(first.State, Is.EqualTo(ReviewState.Accepted));
            Assert.That(first.Type, Is.EqualTo("74157"));
            Assert.That(text.Text, Does.StartWith("Chip 2 at "));

            // Reject without a type stores no type; Not checked takes it back
            Assert.That(w.RunCommand("ui.photo-chip.reject"), Is.Null);
            Assert.That(photo.Chips[1].State, Is.EqualTo(ReviewState.Rejected));
            Assert.That(photo.Chips[1].Type, Is.Null);

            // Fix: F arms it, a drag inside the picked box moves it; the verdict is "fixed"
            w.RunCommand("ui.photo-chip.next");
            int at = ((PhotoChipRow)w.FindControl<DataGrid>("PhotoCheckList")!.SelectedItem!).Chip - 1;
            PhotoChip fix = photo.Chips[at];
            int x0 = fix.X, y0 = fix.Y;
            Assert.That(w.RunCommand("ui.photo-chip.fix"), Is.Null);
            GridPoint mid = new(fix.X + (fix.Width / 2.0), fix.Y + (fix.Height / 2.0));
            // through the photo view's own drag hooks, as the mouse does: before 2026-12-12 the board-corner
            // drag was hooked on after the photo check and replaced it, so Fix moved nothing (Ronny)
            ImageView front = w.Front;
            Assert.That(front.EditStart!(mid, false), Is.True, "Fix takes the drag on the photo");
            front.EditMove!(new GridPoint(mid.X + 12, mid.Y + 7));
            front.EditEnd!();
            Assert.That((fix.X, fix.Y, fix.State), Is.EqualTo((x0 + 12, y0 + 7, ReviewState.Fixed)));
            // Fix stays on, as on Original: a second drag at the bottom-right corner sizes the box
            GridPoint corner = new(fix.X + fix.Width, fix.Y + fix.Height);
            Assert.That(front.EditStart!(corner, false), Is.True, "Fix is still on after one drag");
            front.EditMove!(new GridPoint(corner.X + 10, corner.Y + 20));
            front.EditEnd!();
            Assert.That((fix.X, fix.Y), Is.EqualTo((x0 + 12, y0 + 7)), "the top-left corner stays");
            w.RunCommand("ui.photo-chip.next");
            Assert.That(w.StartPhotoDrag(mid), Is.False, "picking another chip ends Fix");

            // Add chip: a drawn box becomes a new chip, verdict "added", picked
            int count = photo.Chips.Count;
            Assert.That(w.RunCommand("ui.photo-chip.add"), Is.Null);
            Assert.That(w.StartPhotoDrag(new GridPoint(20, 20)), Is.True);
            w.MovePhotoDrag(new GridPoint(70, 140));
            w.EndPhotoDrag();
            Assert.That(photo.Chips, Has.Count.EqualTo(count + 1));
            PhotoChip added = photo.Chips[count];
            Assert.That((added.X, added.Y, added.Width, added.Height, added.State), Is.EqualTo((20, 20, 50, 120, ReviewState.Added)));
            Assert.That(text.Text, Does.StartWith("Chip " + (count + 1) + " at "));

            // the bar is gone on another view
            w.ShowView(MainWindow.ViewDrawing);
            Assert.That(bar.IsVisible, Is.False);
            w.Close();
        }

        [AvaloniaTest]
        public void ClearUnchecked_RemovesTheFindersBoxes_AndKeepsTheDecidedOnes()
        {
            MainWindow w = new() { Width = 1400, Height = 900 };
            w.Show();
            w.OpenSheet(System.IO.Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1056-process-input.rsc"));
            w.ShowView(MainWindow.ViewFront);
            // its own chips, not the card's (Ronny checks that photo, so its list changes): one
            // decided, two the finder left not checked
            w.Session!.Editor.Root.Photos![0].Chips = new List<PhotoChip>
            {
                new() { X = 100, Y = 100, Width = 100, Height = 300, State = ReviewState.Rejected },
                new() { X = 400, Y = 100, Width = 100, Height = 300 },
                new() { X = 700, Y = 100, Width = 100, Height = 300 },
            };
            Assert.That(w.RunCommand("ui.photo-chip.clear"), Is.Null);
            List<PhotoChip> left = w.Session.Editor.Root.Photos![0].Chips!;
            Assert.That(left, Has.Count.EqualTo(1), "only the decided chip stays");
            Assert.That(left[0].State, Is.EqualTo(ReviewState.Rejected));
            // and the photo stays cleared: no finder boxes come back on it, now that it is looked at
            w.RunCommand("ui.photo-chip.clear");
            Assert.That(w.Session.Editor.Root.Photos![0].Chips, Is.Not.Null.And.Count.EqualTo(1));
            w.Close();
        }

        [AvaloniaTest]
        public void TextTypedForAChip_IsKept_WhenNextIsPressedWithoutAVerdict()
        {
            // Ronny, 2026-12-14: he changed the code and the comment, pressed Next, and lost both
            MainWindow w = new() { Width = 1400, Height = 900 };
            w.Show();
            w.OpenSheet(System.IO.Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1056-process-input.rsc"));
            w.Session!.Editor.Root.Photos![0].Chips = new List<PhotoChip>
            {
                new() { X = 100, Y = 100, Width = 100, Height = 300 },
                new() { X = 400, Y = 100, Width = 100, Height = 300 },
            };
            w.ShowView(MainWindow.ViewFront);
            // Next from no pick picks the first chip not checked
            Assert.That(w.RunCommand("ui.photo-chip.next"), Is.Null);
            w.FindControl<TextBox>("PhotoChipCode")!.Text = "3C";
            w.FindControl<TextBox>("PhotoChipComment")!.Text = "under a capacitor";
            Assert.That(w.RunCommand("ui.photo-chip.next"), Is.Null);
            PhotoChip first = w.Session.Editor.Root.Photos![0].Chips![0];
            Assert.That(first.Code, Is.EqualTo("3C"));
            Assert.That(first.Comment, Is.EqualTo("under a capacitor"));
            Assert.That(first.State, Is.EqualTo(ReviewState.NotChecked), "keeping the text gives no verdict");
            w.Close();
        }
    }
}
