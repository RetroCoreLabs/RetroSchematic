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
        public void Card3207_TabsAreTheBackplanes_AndStayOnThePhotos()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet3207);
            w.ShowView(MainWindow.ViewDrawing);
            string tabs = TabTitles(w);
            Assert.That(tabs, Does.Contain("Backplane A").And.Contain("Backplane B").And.Contain("Backplane C"));

            // the strip stays on the photos (the view switch lives at its end); the page tabs stay as they were
            w.ShowView(MainWindow.ViewFront);
            Assert.That(w.PageTabStrip.IsVisible, Is.True, "the view switch must stay reachable on the photos");
            Assert.That(TabTitles(w), Is.EqualTo(tabs));
            w.ShowView(MainWindow.ViewDrawing);

            bool photoGroup = false;
            for (int i = 0; i < w.ToolRow.Groups.Count; i++)
                photoGroup |= w.ToolRow.Groups[i].Name == "On photos";
            Assert.That(photoGroup, Is.True, "the photo marks have their own named group");
            w.Close();
        }

        /// <summary>
        /// The page tabs are the window's own: the user cannot close them (no close button, middle click and Ctrl+W
        /// leave them), while the Settings tab closes as any tab does.
        /// </summary>
        [AvaloniaTest]
        public void PageTabs_TheUserCannotCloseThem_ButSettingsCloses()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet3207);
            int pages = w.PageTabStrip.Keys.Count;
            Assert.That(w.PageTabStrip.CloseByUser("card"), Is.False);
            Assert.That(w.PageTabStrip.CloseByUser("page:0"), Is.False);
            Assert.That(w.PageTabStrip.Keys.Count, Is.EqualTo(pages));
            w.OpenSettings();
            Assert.That(w.PageTabStrip.Keys.Count, Is.EqualTo(pages + 1));
            // RetroFrame's Appearance section has the editor of the app's own colours, for the drawing colours
            Avalonia.Threading.Dispatcher.UIThread.RunJobs();
            Control? editor = null;
            System.Collections.Generic.IEnumerable<Avalonia.LogicalTree.ILogical> all = Avalonia.LogicalTree.LogicalExtensions.GetLogicalDescendants(w);
            // an IEnumerable has no index: foreach is the only way through it
            foreach (Avalonia.LogicalTree.ILogical l in all)
            {
                if (l is Control c && c.Name == "AppColoursEditor")
                    editor = c;
            }
            Assert.That(editor, Is.Not.Null, "the colour editor is in Settings");
            RetroFrame.Avalonia.Themes.ThemeManager themes = RetroFrame.Avalonia.Themes.ThemeManager.Instance;
            Assert.That(themes.AppColourApps, Does.Contain("RetroSchematic"), "the drawing colours are registered");
            // it shows once there is a themes folder for the user's set: the app makes one at start, the tests
            // keep away from the user's folders
            Assert.That(editor!.IsVisible, Is.EqualTo(themes.ThemesFolder != null));
            Assert.That(w.PageTabStrip.CloseByUser(w.PageTabStrip.Keys[w.PageTabStrip.Keys.Count - 1]), Is.True, "Settings closes");
            Assert.That(w.PageTabStrip.Keys.Count, Is.EqualTo(pages));
            w.Close();
        }

        [AvaloniaTest]
        public void Card3207_OriginalView_TheArrowsStepThePages()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet3207);
            w.ShowView(MainWindow.ViewOriginal);
            // the page picker and the reading tools sit in the one bar over the drawing: X or Esc closes it,
            // the next view brings it back
            Assert.That(w.ContextBarShown, Is.True, "the Original view has a page picker and the reading tools");
            w.CloseContextBar();
            Assert.That(w.ContextBarShown, Is.False);
            w.ShowView(MainWindow.ViewDrawing);
            Assert.That(w.ContextBarShown, Is.False, "the drawing of 3207 has no bar");
            w.ShowView(MainWindow.ViewOriginal);
            Assert.That(w.ContextBarShown, Is.True, "a closed bar comes back with the next view");
            ComboBox picker = w.FindControl<ComboBox>("PagePicker")!;
            Assert.That(picker.ItemCount, Is.EqualTo(24), "3207 has many original pages");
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

            w.Close();
        }

        // Fit must show the whole plane of a big card. Card 3207's plane is more than ten times the
        // window each way; the drawing control once refused to zoom out below 10 percent, and Fit then
        // showed a part of the plane only (found 2026-12-24 in the web page, same control).
        [AvaloniaTest]
        public void Card3207_WholeCardView_Fit_ShowsTheWholePlane()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet3207);
            w.ShowView(MainWindow.ViewCard);
            Assert.That(w.Session!.WholeCard, Is.True);
            RetroSchematic.Desktop.Controls.SchematicCanvas canvas = w.FindControl<RetroSchematic.Desktop.Controls.SchematicCanvas>("Canvas")!;
            canvas.FitToWindow();
            Assert.That(canvas.Bounds.Width, Is.GreaterThan(0));
            Assert.That(canvas.Bounds.Height, Is.GreaterThan(0));
            Assert.That(w.Session.Drawing.Width * canvas.Zoom, Is.LessThanOrEqualTo(canvas.Bounds.Width + 0.001),
                "plane " + w.Session.Drawing.Width + " wide at zoom " + canvas.Zoom + " in " + canvas.Bounds.Width);
            Assert.That(w.Session.Drawing.Height * canvas.Zoom, Is.LessThanOrEqualTo(canvas.Bounds.Height + 0.001),
                "plane " + w.Session.Drawing.Height + " high at zoom " + canvas.Zoom + " in " + canvas.Bounds.Height);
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
            // a click turns the tick over, then runs the named command ui.card.tick-block
            second.IsChecked = false;
            Press.On(second);
            Assert.That(w.Session.HiddenBlocks.Contains(blocks[1]), Is.True);
            // by name it is turned over the same way: the block shows again
            Assert.That(w.RunCommand("ui.card.tick-block " + blocks[1]), Is.Null);
            Assert.That(w.Session.HiddenBlocks.Contains(blocks[1]), Is.False);
            Assert.That(w.RunCommand("ui.card.tick-block " + blocks[1]), Is.Null);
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

        /// <summary>
        /// Joins the text of every tab in the page strip, separated by bars.
        /// </summary>
        /// <param name="w">
        /// The window.
        /// </param>
        /// <returns>
        /// The joined tab texts.
        /// </returns>
        internal static string TabTitles(MainWindow w)
        {
            string tabs = "";
            for (int i = 0; i < w.PageTabTitles.Count; i++)
                tabs += w.PageTabTitles[i] + "|";
            return tabs;
        }
    }
}
