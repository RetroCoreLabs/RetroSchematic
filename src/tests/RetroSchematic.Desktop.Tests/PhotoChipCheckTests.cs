//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.IO;
using Avalonia.Controls;
using Avalonia.Headless.NUnit;
using NUnit.Framework;
using RetroSchematic.Desktop;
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
            StackPanel bar = w.FindControl<StackPanel>("PhotoChipBar")!;
            Assert.That(bar.IsVisible, Is.True, "the check bar shows on the PCB front");
            Netlist n = w.Session!.Editor.Root;
            // the front view shows the first component photo
            BoardPhoto photo = n.Photos![0];
            Assert.That(photo.Side, Is.EqualTo(BoardSide.Component));
            Assert.That(photo.Chips, Is.Not.Null.And.Count.GreaterThan(2));
            PhotoChip first = photo.Chips![0];
            Assert.That(first.State, Is.EqualTo(ReviewState.NotChecked));

            // a click in the middle of chip 1 picks it
            w.Front.ClickAt(new GridPoint(first.X + (first.Width / 2.0), first.Y + (first.Height / 2.0)));
            TextBlock text = w.FindControl<TextBlock>("PhotoChipText")!;
            Assert.That(text.Text, Does.StartWith("Chip 1 at " + first.Code));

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

            // the bar is gone on another view
            w.ShowView(MainWindow.ViewDrawing);
            Assert.That(bar.IsVisible, Is.False);
            w.Close();
        }
    }
}
