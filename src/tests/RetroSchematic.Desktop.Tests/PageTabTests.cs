//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.IO;
using Avalonia.Controls;
using Avalonia.Controls.Primitives;
using Avalonia.Headless.NUnit;
using NUnit.Framework;

namespace RetroSchematic.Desktop.Tests
{
    /// <summary>
    /// The page tabs of a card with pages: named by what each page is (card 3207: Backplane A,
    /// C, B), shown on the drawing and hidden on the PCB photos; and the toolbar label that sets
    /// the photo-mark buttons apart from the view buttons.
    /// </summary>
    [TestFixture]
    public class PageTabTests
    {
        private static readonly string Sheet3207 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3207-scsi-floppy.rsc");

        [AvaloniaTest]
        public void Card3207_TabsAreTheBackplanes_AndHiddenOnThePhotos()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet3207);
            w.ShowView(MainWindow.ViewDrawing);
            Assert.That(w.PageTabStrip.IsVisible, Is.True);
            string tabs = "";
            for (int i = 0; i < w.PageTabStrip.Children.Count; i++)
            {
                if (w.PageTabStrip.Children[i] is ToggleButton t)
                    tabs += t.Content + "|";
            }
            Assert.That(tabs, Does.Contain("Backplane A").And.Contain("Backplane B").And.Contain("Backplane C"));

            w.ShowView(MainWindow.ViewFront);
            Assert.That(w.PageTabStrip.IsVisible, Is.False, "no drawing pages on the component side photo");
            w.ShowView(MainWindow.ViewBack);
            Assert.That(w.PageTabStrip.IsVisible, Is.False, "no drawing pages on the solder side photo");
            w.ShowView(MainWindow.ViewDrawing);
            Assert.That(w.PageTabStrip.IsVisible, Is.True);

            Assert.That(w.FindControl<TextBlock>("PhotoMarksLabel")!.Text, Is.EqualTo("On photos:"));
            w.Close();
        }

        [AvaloniaTest]
        public void Card3207_OriginalView_HasNoPageTabs_AndTheArrowsStepThePages()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet3207);
            w.ShowView(MainWindow.ViewOriginal);
            Assert.That(w.PageTabStrip.IsVisible, Is.False, "the Backplane tabs belong to the drawing, not the original pages");
            ComboBox picker = w.FindControl<ComboBox>("PagePicker")!;
            Assert.That(picker.ItemCount, Is.GreaterThan(2), "3207 has many original pages");
            picker.SelectedIndex = 0;

            w.StepOriginal(1);
            Assert.That(w.OriginalPageShown, Is.EqualTo(1));
            Assert.That(w.FindControl<CheckBox>("PageByHand")!.IsChecked, Is.True, "a stepped page stays");
            w.StepOriginal(-1);
            w.StepOriginal(-1);
            Assert.That(w.OriginalPageShown, Is.EqualTo(0), "no wrap before the first page");
            picker.SelectedIndex = picker.ItemCount - 1;
            w.StepOriginal(1);
            Assert.That(w.OriginalPageShown, Is.EqualTo(picker.ItemCount - 1), "no wrap after the last page");

            w.ShowView(MainWindow.ViewDrawing);
            Assert.That(w.PageTabStrip.IsVisible, Is.True);
            w.Close();
        }

        [AvaloniaTest]
        public void Card3207_WholeCardView_TicksFoldBlocks_AreRemembered_AndTheArrowsSkipHiddenBlocks()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet3207);
            w.ShowView(MainWindow.ViewCard);
            Assert.That(w.Session!.WholeCard, Is.True);
            Assert.That(w.Session.Editor.ReadOnly, Is.True);
            StackPanel list = w.FindControl<StackPanel>("CardBlockList")!;
            Assert.That(list.Children.Count, Is.EqualTo(6));

            // untick the second block in the list: it folds, and the arrows skip it
            System.Collections.Generic.List<string> blocks = w.Session.CardBlocks();
            CheckBox second = (CheckBox)list.Children[1];
            Assert.That(second.Tag, Is.EqualTo(blocks[1]));
            second.IsChecked = false;
            Assert.That(w.Session.HiddenBlocks.Contains(blocks[1]), Is.True);
            w.StepCardBlock(1);
            Assert.That(w.CardBlockShown, Is.EqualTo(blocks[0]));
            w.StepCardBlock(1);
            Assert.That(w.CardBlockShown, Is.EqualTo(blocks[2]), "the hidden block is skipped");
            w.StepCardBlock(-1);
            w.StepCardBlock(-1);
            Assert.That(w.CardBlockShown, Is.EqualTo(blocks[blocks.Count - 1]), "the arrows wrap round");

            // the ticks are kept for this card: leaving and coming back keeps the block folded
            w.ShowView(MainWindow.ViewDrawing);
            Assert.That(w.Session.WholeCard, Is.False);
            w.Session.HiddenBlocks.Clear();
            w.ShowView(MainWindow.ViewCard);
            Assert.That(w.Session.HiddenBlocks.Contains(blocks[1]), Is.True, "remembered in the settings");
            Assert.That(((CheckBox)w.FindControl<StackPanel>("CardBlockList")!.Children[1]).IsChecked, Is.False);
            w.Close();
        }
    }
}
