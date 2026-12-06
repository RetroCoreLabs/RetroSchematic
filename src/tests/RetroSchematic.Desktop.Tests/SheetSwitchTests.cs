//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.IO;
using Avalonia.Controls;
using Avalonia.Headless.NUnit;
using NUnit.Framework;
using RetroSchematic.Desktop.Controls;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Tests
{
    /// <summary>
    /// What is left over when another sheet is opened (the whole-card view, the windows opened
    /// on the old sheet, a page picked by hand), and files that cannot be read: they are reported,
    /// never thrown.
    /// </summary>
    [TestFixture]
    public class SheetSwitchTests
    {
        private static readonly string Sheet3207 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3207-scsi-floppy.rsc");
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1050-sync-modem-buffer.rsc");

        [AvaloniaTest]
        public void OpeningAnotherSheet_InTheWholeCardView_LeavesNoBlockOfTheOldCard()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet3207);
            w.ShowView(MainWindow.ViewCard);
            w.Session!.SetHiddenBlocks(System.Array.Empty<string>());
            w.StepCardBlock(1);
            Assert.That(w.CardBlockShown, Is.Not.Empty);

            w.OpenSheet(Sheet2A50);
            Assert.That(w.CurrentView, Is.EqualTo(MainWindow.ViewDrawing));
            Assert.That(w.CardBlockShown, Is.Empty, "the block name of card 3207 is not left on the bar");
            Assert.That(w.FindControl<StackPanel>("CardBlockList")!.Children.Count, Is.EqualTo(0));
            w.Close();
        }

        [AvaloniaTest]
        public void WholeCardArrows_GoOnFromTheBlockShown_WhenATickChangesBetween()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet3207);
            w.ShowView(MainWindow.ViewCard);
            w.Session!.SetHiddenBlocks(System.Array.Empty<string>());
            System.Collections.Generic.List<string> blocks = w.Session.CardBlocks();
            w.StepCardBlock(1);
            w.StepCardBlock(1);
            Assert.That(w.CardBlockShown, Is.EqualTo(blocks[1]));

            // hiding a block before the one shown must not make the next arrow skip one
            w.Session.SetBlockShown(blocks[0], false);
            w.StepCardBlock(1);
            Assert.That(w.CardBlockShown, Is.EqualTo(blocks[2]));
            w.Session.SetHiddenBlocks(System.Array.Empty<string>());
            w.Close();
        }

        [AvaloniaTest]
        public void OpeningAnotherSheet_ClosesTheBoardWindowAndSettingsTabOfTheOldOne()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet2A50);
            BoardWindow board = w.OpenBoardWindow()!;
            SettingsPage settings = w.OpenSettings();
            Assert.That(board.IsVisible && w.SettingsOpen, Is.True);
            Assert.That(w.PageTabStrip.SelectedKey, Is.EqualTo("settings"), "Settings opens as a tab");

            w.OpenSheet(Sheet3207);
            Assert.That(board.IsVisible, Is.False, "the Board window would change a sheet no longer shown");
            Assert.That(w.SettingsOpen, Is.False, "the Settings tab would change a sheet no longer shown");
            Assert.That(w.PageTabTitles, Does.Not.Contain("Settings"));
            w.Close();
        }

        [AvaloniaTest]
        public void OpeningAnotherSheet_ThePagePickedByHandFollowsTheDrawnPageAgain()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet3207);
            w.ShowView(MainWindow.ViewOriginal);
            w.StepOriginal(1);
            Assert.That(w.OriginalPickedByHand, Is.True);

            w.OpenSheet(Sheet2A50);
            Assert.That(w.OriginalPickedByHand, Is.False);
            w.Close();
        }

        [AvaloniaTest]
        public void ASheetThatCannotBeRead_IsReported_NotThrown()
        {
            Directory.CreateDirectory(TestAppBuilder.SettingsFolder);
            string broken = Path.Combine(TestAppBuilder.SettingsFolder, "broken.rsc");
            File.WriteAllText(broken, "{ this is not a sheet");
            MainWindow w = new();
            w.Show();
            Assert.That(w.TryOpen(broken), Is.False);
            Assert.That(w.FindControl<TextBlock>("StatusText")!.Text, Does.StartWith("Could not open " + broken));
            Assert.That(w.Session, Is.Null);
            File.Delete(broken);
            w.Close();
        }

        [AvaloniaTest]
        public void APictureThatCannotBeDecoded_SaysSo_InsteadOfThrowing()
        {
            ImageView v = new();
            v.SetPicture(new byte[] { 1, 2, 3, 4, 5 }, "no picture");
            Assert.That(v.Bitmap, Is.Null);
            Assert.That(v.EmptyText, Does.StartWith("The picture cannot be shown"));
        }
    }
}
