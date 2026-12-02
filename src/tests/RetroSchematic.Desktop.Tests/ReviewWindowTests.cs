//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.IO;
using Avalonia.Controls;
using Avalonia.Headless;
using Avalonia.Headless.NUnit;
using Avalonia.Input;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Desktop.Tests
{
    /// <summary>
    /// The chip-box review panel on the Original view: it lists every pre-marked chip box of
    /// the card, picking one zooms the page to it and draws it in the pick colour, Accept and
    /// Reject store the verdict with the comment and go on to the next box not checked, a Fix
    /// drag stores the box dragged and keeps the finder's own, and the verdicts are written into
    /// the card file on save.
    /// </summary>
    [TestFixture]
    public class ReviewWindowTests
    {
        private static readonly string Sheet1001 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1001-main-arithmetic.rsc");

        [AvaloniaTest]
        public void ListPickAcceptRejectFix_AndSave()
        {
            int count = NetlistReader.ReadFile(Sheet1001).ReviewBoxes!.Count;
            Assert.That(count, Is.GreaterThan(3), "the test needs the pre-marked boxes of card 1001");
            MainWindow w = new() { Width = 1400, Height = 900 };
            w.Show();
            w.OpenSheet(Sheet1001);
            w.KeyPress(Key.F6, RawInputModifiers.None, PhysicalKey.F6, null);
            Border panel = w.FindControl<Border>("ReviewPanel")!;
            Assert.That(panel.IsVisible, Is.False, "off until asked for");

            w.ShowReview(true);
            Assert.That(panel.IsVisible, Is.True);
            Assert.That(w.ReviewLines, Has.Count.EqualTo(count), "every box of the card is listed");
            Assert.That(w.Original.Finds, Has.Count.EqualTo(count), "the boxes of the page are drawn");

            // picking a box zooms in on it: the box is bigger on screen than when the page is fitted
            w.Original.Fit();
            double fitted = w.Original.Zoom;
            w.PickReviewBox(2);
            Assert.That(w.ReviewPickedBox, Is.EqualTo(2));
            Assert.That(w.Original.Zoom, Is.GreaterThan(fitted));
            Assert.That(w.Original.Finds![1].Picked, Is.True, "the picked box is drawn in the pick colour");

            w.FindControl<TextBox>("ReviewComment")!.Text = "two chips in one box";
            Assert.That(w.SetPickedReview(ReviewState.Rejected), Is.True);
            ReviewBox b2 = w.Session!.Editor.Root.ReviewBoxes![1];
            Assert.That((b2.State, b2.Comment), Is.EqualTo((ReviewState.Rejected, "two chips in one box")));
            Assert.That(w.ReviewPickedBox, Is.EqualTo(3), "on to the next box not checked");

            w.FindControl<TextBox>("ReviewComment")!.Text = "";
            Assert.That(w.SetPickedReview(ReviewState.Accepted), Is.True);
            Assert.That(w.Session.Editor.Root.ReviewBoxes[2].State, Is.EqualTo(ReviewState.Accepted));

            // Fix: a drag inside the picked box moves it by the drag
            w.PickReviewBox(1);
            ReviewBox b1 = w.Session.Editor.Root.ReviewBoxes[0];
            double x = b1.X, y = b1.Y, width = b1.Width;
            // the middle of the box: near a corner (12 screen pixels) a press sizes it instead
            GridPoint mid = new(x + (width / 2), y + (b1.Height / 2));
            Assert.That(w.StartReviewDrag(mid), Is.False, "not armed: the drag moves the view");
            w.ArmReviewFix();
            Assert.That(w.StartReviewDrag(mid), Is.True);
            w.MoveReviewDrag(new GridPoint(mid.X + 20, mid.Y + 10));
            w.EndReviewDrag();
            b1 = w.Session.Editor.Root.ReviewBoxes[0];
            Assert.That((b1.State, b1.X, b1.Y, b1.Width), Is.EqualTo((ReviewState.Fixed, x + 20, y + 10, width)));
            Assert.That(b1.Found!.X, Is.EqualTo(x), "the finder's own box is kept");

            // the filter shows one state
            w.FindControl<ComboBox>("ReviewFilter")!.SelectedItem = "rejected";
            Assert.That(w.ReviewLines, Has.Count.EqualTo(1));
            Assert.That(w.ReviewLines[0], Does.StartWith("2  page 1"));

            // a chip the finder missed: armed, dragged, picked, and taken back again
            w.FindControl<ComboBox>("ReviewFilter")!.SelectedItem = "All boxes";
            w.ArmReviewAdd("chip");
            Assert.That(w.StartReviewDrag(new GridPoint(60, 40)), Is.True);
            w.MoveReviewDrag(new GridPoint(160, 240));
            w.EndReviewDrag();
            Assert.That(w.Session.Editor.Root.ReviewBoxes, Has.Count.EqualTo(count + 1));
            ReviewBox added = w.Session.Editor.Root.ReviewBoxes[count];
            Assert.That((added.State, added.Kind, added.X, added.Y, added.Width, added.Height), Is.EqualTo((ReviewState.Added, "chip", 60.0, 40.0, 100.0, 200.0)));
            Assert.That(added.Comment, Is.Null, "the comment of the box picked before does not follow");
            Assert.That(w.ReviewPickedBox, Is.EqualTo(count + 1));
            Assert.That(w.StartReviewDrag(new GridPoint(60, 40)), Is.False, "one drag adds one box");
            Assert.That(w.SetPickedReview(ReviewState.NotChecked), Is.True);
            Assert.That(w.Session.Editor.Root.ReviewBoxes, Has.Count.EqualTo(count));

            // least certain first: the list starts with the lowest score and goes on in that order
            w.FindControl<CheckBox>("ReviewLeastCertain")!.IsChecked = true;
            w.FilterReviewKind(null);
            double last = -1;
            for (int i = 0; i < w.ReviewLines.Count; i++)
            {
                int box = int.Parse(w.ReviewLines[i].Substring(0, w.ReviewLines[i].IndexOf(' ')), System.Globalization.CultureInfo.InvariantCulture);
                double score = w.Session.Editor.Root.ReviewBoxes[box - 1].Score;
                Assert.That(score, Is.GreaterThanOrEqualTo(last));
                last = score;
            }
            Assert.That(w.ReviewLines, Has.Count.EqualTo(count));

            // saved into the card file, here a copy in the test's work folder
            string folder = Path.Combine(TestContext.CurrentContext.WorkDirectory, "review-save");
            if (Directory.Exists(folder))
                Directory.Delete(folder, true);
            Directory.CreateDirectory(folder);
            try
            {
                string saved = Path.Combine(folder, "1001-main-arithmetic.rsc");
                w.Session.Editor.Save(saved);
                Netlist back = NetlistReader.ReadFile(saved);
                Assert.That(back.ReviewBoxes![0].State, Is.EqualTo(ReviewState.Fixed));
                Assert.That(back.ReviewBoxes[1].Comment, Is.EqualTo("two chips in one box"));
                Assert.That(back.ReviewBoxes[2].State, Is.EqualTo(ReviewState.Accepted));
            }
            finally
            {
                Directory.Delete(folder, true);
            }
            w.Close();
        }
    }
}
