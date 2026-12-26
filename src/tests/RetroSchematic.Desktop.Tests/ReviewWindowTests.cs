//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Headless;
using Avalonia.Headless.NUnit;
using Avalonia.Input;
using Avalonia.VisualTree;
using NUnit.Framework;
using RetroSchematic.Desktop.Controls;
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
        private static readonly string Sheet1001 = Path.Combine(TestContext.CurrentContext.TestDirectory, "fixtures", "review", "nord-10", "1001-main-arithmetic.rsc");

        /// <summary>
        /// The first box picked right after the review opens is centred in the page view as it is once the
        /// panels have their size, not as the view was before (PLAN.md: it was cut off at the right edge).
        /// </summary>
        [AvaloniaTest]
        public void TheFirstPickedBox_IsCentredInThePageView()
        {
            MainWindow w = new() { Width = 1700, Height = 900 };
            w.Show();
            w.OpenSheet(Sheet1001);
            w.ShowView(MainWindow.ViewOriginal);
            w.ShowReview(true);
            w.PickReviewBox(1);
            for (int i = 0; i < 5; i++)
            {
                Avalonia.Threading.Dispatcher.UIThread.RunJobs();
                w.UpdateLayout();
            }
            ReviewBox b = w.Session!.Editor.Root.ReviewBoxes![0];
            Avalonia.Point c = w.Original.ToScreen(new GridPoint(b.X + (b.Width / 2), b.Y + (b.Height / 2)));
            Avalonia.Rect view = w.Original.Bounds;
            Assert.That(c.X, Is.EqualTo(view.Width / 2).Within(2), "the box's middle is the view's middle across");
            Assert.That(c.Y, Is.EqualTo(view.Height / 2).Within(2), "and down");
            w.Close();
        }

        [AvaloniaTest]
        public void AChipBox_ShowsItsCodeAndType_AndAPersonsCorrectionIsStoredWithTheVerdict()
        {
            // a chip box carries the position code and the chip type read at it; the panel shows both
            // for the person to keep or correct, and the verdict stores what the fields say
            // (Ronny, 2026-12-09: the chip type is stored, not only the code)
            MainWindow w = new() { Width = 1700, Height = 900 };
            w.Show();
            w.OpenSheet(Sheet1001);
            w.Session!.Editor.ReadOnly = false;
            w.ShowView(MainWindow.ViewOriginal);
            w.ShowReview(true);
            int index = 0;
            for (int i = 0; i < w.Session.Editor.Root.ReviewBoxes!.Count && index == 0; i++)
            {
                if (w.Session.Editor.Root.ReviewBoxes[i].Kind == "chip")
                    index = i + 1;
            }
            Assert.That(index, Is.GreaterThan(0), "card 1001 has chip boxes");
            w.PickReviewBox(index);
            ReviewBox b = w.Session.Editor.Root.ReviewBoxes[index - 1];
            Assert.That(w.FindControl<StackPanel>("ReviewReadingRow")!.IsVisible, Is.True, "a chip box shows Code and Type");
            Assert.That(w.FindControl<StackPanel>("ReviewTextRow")!.IsVisible, Is.False, "and no Text");
            TextBox code = w.FindControl<TextBox>("ReviewCode")!, type = w.FindControl<TextBox>("ReviewType")!;
            Assert.That((code.Text, type.Text), Is.EqualTo((b.Code ?? "", b.Type ?? "")));
            code.Text = "7c";
            type.Text = "74LS175";
            Assert.That(w.SetPickedReview(ReviewState.Accepted), Is.True);
            b = w.Session.Editor.Root.ReviewBoxes[index - 1];
            Assert.That((b.State, b.Code, b.Type), Is.EqualTo((ReviewState.Accepted, "7C", "74LS175")));
            Assert.That(b.ReadBy, Does.StartWith("a person"));
            // a type the catalogue lacks is refused, and the box keeps what it had
            w.PickReviewBox(index);
            type.Text = "NOPE123";
            Assert.That(w.SetPickedReview(ReviewState.Accepted), Is.False);
            Assert.That(w.Session.Editor.Root.ReviewBoxes[index - 1].Type, Is.EqualTo("74LS175"));
            w.Close();
        }

        /// <summary>
        /// With the list showing only chip boxes, accepting the last chip box does not pick a gate
        /// box the list hides (Ronny, card 1057, 2026-12-10: the window zoomed to a box it did not
        /// draw and looked blank).
        /// </summary>
        [AvaloniaTest]
        public void AcceptingTheLastChipBox_DoesNotPickAHiddenGateBox()
        {
            MainWindow w = new() { Width = 1700, Height = 900 };
            w.Show();
            w.OpenSheet(Sheet1001);
            w.Session!.Editor.ReadOnly = false;
            w.ShowView(MainWindow.ViewOriginal);
            w.ShowReview(true);
            w.FilterReviewKind("chip");
            List<ReviewBox> boxes = w.Session.Editor.Root.ReviewBoxes!;
            Assert.That(w.PickNextUnchecked(), Is.GreaterThan(0));
            int chips = 0;
            for (int i = 0; i < boxes.Count; i++)
            {
                if (boxes[i].Kind == "chip")
                    chips++;
            }
            for (int n = 0; n < chips; n++)
            {
                Assert.That(boxes[w.ReviewPickedBox - 1].Kind, Is.EqualTo("chip"), "accept " + n + ": a chip box is picked");
                Assert.That(w.SetPickedReview(ReviewState.Accepted), Is.True);
                Assert.That(boxes[w.ReviewPickedBox - 1].Kind, Is.EqualTo("chip"), "after accept " + n + ": never a hidden gate box");
            }
            w.Close();
        }

        /// <summary>
        /// A Fix drag stores the box but stays on it with Fix still on, so a second drag can size
        /// the other corner; Accept then keeps the box drawn (Ronny, card 1057, 2026-12-10: the
        /// window jumped to the next box after one corner, and Accept put the finder's box back).
        /// </summary>
        [AvaloniaTest]
        public void AFixDrag_StaysOnTheBox_AndAcceptKeepsTheBoxDrawn()
        {
            MainWindow w = new() { Width = 1700, Height = 900 };
            w.Show();
            w.OpenSheet(Sheet1001);
            w.Session!.Editor.ReadOnly = false;
            w.ShowView(MainWindow.ViewOriginal);
            w.ShowReview(true);
            w.PickReviewBox(1);
            ReviewBox b = w.Session.Editor.Root.ReviewBoxes![0];
            double x = b.X, y = b.Y, width = b.Width, height = b.Height;
            w.ArmReviewFix();
            // the bottom right corner pulled 10 right and 20 down
            Assert.That(w.StartReviewDrag(new GridPoint(x + width, y + height)), Is.True);
            w.MoveReviewDrag(new GridPoint(x + width + 10, y + height + 20));
            w.EndReviewDrag();
            Assert.That(w.ReviewPickedBox, Is.EqualTo(1), "the box stays picked after one drag");
            b = w.Session.Editor.Root.ReviewBoxes[0];
            Assert.That((b.State, b.Width, b.Height), Is.EqualTo((ReviewState.Fixed, width + 10, height + 20)));
            // the top left corner pulled 5 up and left, without pressing Fix again
            Assert.That(w.StartReviewDrag(new GridPoint(x, y)), Is.True, "Fix stays on for the next corner");
            w.MoveReviewDrag(new GridPoint(x - 5, y - 5));
            w.EndReviewDrag();
            b = w.Session.Editor.Root.ReviewBoxes[0];
            Assert.That((b.X, b.Y, b.Width, b.Height), Is.EqualTo((x - 5, y - 5, width + 15, height + 25)));
            // Accept keeps the drawn box and the finder's own
            w.FindControl<TextBox>("ReviewType")!.Text = "74LS175";
            Assert.That(w.SetPickedReview(ReviewState.Accepted), Is.True);
            b = w.Session.Editor.Root.ReviewBoxes[0];
            Assert.That((b.State, b.X, b.Y, b.Width, b.Height, b.Type), Is.EqualTo((ReviewState.Fixed, x - 5, y - 5, width + 15, height + 25, "74LS175")));
            Assert.That(b.Found!.X, Is.EqualTo(x), "the finder's own box is kept");
            Assert.That(w.ReviewPickedBox, Is.Not.EqualTo(1), "Accept moves on");
            w.Close();
        }

        /// <summary>
        /// While Fix is on the picked box is drawn as being edited (dashed frame, corner handles)
        /// and the Fix button says so; picking another box, Esc or another button ends it
        /// (Ronny, 2026-12-11).
        /// </summary>
        [AvaloniaTest]
        public void FixShowsOnTheFrame_AndEndsOnAnotherPickEscOrButton()
        {
            MainWindow w = new() { Width = 1700, Height = 900 };
            w.Show();
            w.OpenSheet(Sheet1001);
            w.Session!.Editor.ReadOnly = false;
            w.ShowView(MainWindow.ViewOriginal);
            w.ShowReview(true);
            Button fix = w.FindControl<Button>("ReviewFix")!;
            w.PickReviewBox(1);
            Assert.That(Editing(w), Is.Zero, "a plain pick is not being edited");
            w.ArmReviewFix();
            Assert.That(Editing(w), Is.EqualTo(1), "Fix: the picked box is drawn as being edited");
            Assert.That(fix.Content, Is.EqualTo("Fixing (Esc ends)"));
            w.PickReviewBox(2);
            Assert.That(Editing(w), Is.Zero, "another pick ends Fix");
            Assert.That(fix.Content, Is.EqualTo("Fix"));
            w.ArmReviewFix();
            w.KeyPress(Key.Escape, RawInputModifiers.None, PhysicalKey.Escape, null);
            Assert.That(Editing(w), Is.Zero, "Esc ends Fix");
            w.ArmReviewFix();
            w.FindControl<Button>("ReviewAddChip")!.RaiseEvent(new Avalonia.Interactivity.RoutedEventArgs(Button.ClickEvent));
            Assert.That(Editing(w), Is.Zero, "another button ends Fix");
            w.Close();
        }

        /// <summary>
        /// A picked gate box shows the type network's three guesses; a click on one puts its type
        /// in the Type field (Ronny, card 1056, 2026-12-11).
        /// </summary>
        [AvaloniaTest]
        public void AGateBox_ShowsTypeGuesses_AndAClickPutsTheTypeInTheTypeField()
        {
            MainWindow w = new() { Width = 1700, Height = 900 };
            w.Show();
            w.OpenSheet(Sheet1001);
            w.ShowView(MainWindow.ViewOriginal);
            w.ShowReview(true);
            List<ReviewBox> boxes = w.Session!.Editor.Root.ReviewBoxes!;
            int gate = 0;
            for (int i = 0; i < boxes.Count && gate == 0; i++)
            {
                if (boxes[i].Kind == "gate")
                    gate = i + 1;
            }
            Assert.That(gate, Is.GreaterThan(0), "card 1001 has gate boxes");
            w.PickReviewBox(gate);
            Assert.That(w.FindControl<StackPanel>("ReviewGuessRow")!.IsVisible, Is.True);
            Assert.That(w.TypeGuesses, Has.Count.EqualTo(3));
            // the box from the page first, then one card per guess (Ronny, 2026-12-11: the 48 px pictures could not be seen)
            StackPanel cards = w.FindControl<StackPanel>("ReviewGuessButtons")!;
            Assert.That(cards.Children, Has.Count.EqualTo(4), "the box picture and one card per guess");
            Assert.That(cards.Children[0], Is.InstanceOf<StackPanel>(), "the box from the page");
            Image boxPicture = (Image)((Border)((StackPanel)cards.Children[0]).Children[1]).Child!;
            Assert.That(boxPicture.Height, Is.EqualTo(120));
            BoardViewTests.Save(w, "type-guesses");
            // key 2 takes the second guess
            w.KeyPress(Key.D2, RawInputModifiers.None, PhysicalKey.Digit2, "2");
            Assert.That(w.FindControl<TextBox>("ReviewType")!.Text, Is.EqualTo(w.TypeGuesses[1]));
            // the button's command, as a click or the MCP server runs it
            Assert.That(w.RunCommand("ui.review.take-type " + w.TypeGuesses[0]), Is.Null);
            Assert.That(w.FindControl<TextBox>("ReviewType")!.Text, Is.EqualTo(w.TypeGuesses[0]));
            w.Close();
        }

        private static int Editing(MainWindow w)
        {
            int n = 0;
            for (int i = 0; w.Original.Finds != null && i < w.Original.Finds.Count; i++)
            {
                if (w.Original.Finds[i].Editing)
                    n++;
            }
            return n;
        }

        [AvaloniaTest]
        public void ListPickAcceptRejectFix_AndSave()
        {
            int count = NetlistReader.ReadFile(Sheet1001).ReviewBoxes!.Count;
            Assert.That(count, Is.GreaterThan(3), "the test needs the pre-marked boxes of card 1001");
            // wide enough that the drawing is above its smallest width with the left panel, the right panel
            // (the chip) and the review panel all open; at 1400 the drawing is already at 200 and the drag
            // edge cannot widen the review panel
            MainWindow w = new() { Width = 1700, Height = 900 };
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

            // the grid: sorted by a header, the sort stays when a verdict is stored; accepted boxes can be hidden
            DataGrid list = w.FindControl<DataGrid>("ReviewList")!;
            w.FindControl<CheckBox>("ReviewLeastCertain")!.IsChecked = false;
            w.FilterReviewKind(null);
            // two clicks on the Box header: up, then down
            Avalonia.Threading.Dispatcher.UIThread.RunJobs();
            DataGridColumnHeader? head = null;
            // no index: the tree is only walked
            foreach (Visual v in list.GetVisualDescendants())
            {
                if (v is DataGridColumnHeader h && h.Content as string == "Box")
                    head = h;
            }
            Avalonia.Point headAt = head!.TranslatePoint(new Avalonia.Point(12, head!.Bounds.Height / 2), w)!.Value;
            for (int i = 0; i < 2; i++)
            {
                w.MouseDown(headAt, MouseButton.Left);
                w.MouseUp(headAt, MouseButton.Left);
                Avalonia.Threading.Dispatcher.UIThread.RunJobs();
            }
            Avalonia.Threading.Dispatcher.UIThread.RunJobs();
            Assert.That(w.ReviewLines[0], Does.StartWith(count + "  "), "n=" + ((Avalonia.Collections.DataGridCollectionView)list.ItemsSource).SortDescriptions.Count + " can " + list.CanUserSortColumns + " " + list.Columns[0].CanUserSort + " " + list.Columns[0].SortMemberPath);
            w.PickReviewBox(count);
            Assert.That(w.SetPickedReview(ReviewState.Accepted), Is.True);
            Assert.That(w.ReviewPickedBox, Is.EqualTo(count - 1), "on down the list as sorted");
            Assert.That(w.ReviewLines[0], Does.StartWith(count + "  "), "still sorted");
            CheckBox hide = w.FindControl<CheckBox>("ReviewHideAccepted")!;
            hide.IsChecked = true;
            w.FilterReviewKind(null);
            Assert.That(w.ReviewLines[0], Does.StartWith((count - 1) + "  "));
            for (int i = 0; i < w.ReviewLines.Count; i++)
                Assert.That(w.ReviewLines[i], Does.Not.Contain("accepted"));
            hide.IsChecked = false;
            list.Columns[0].ClearSort();

            // pin numbers: only the unsettled one is in "to settle"; a wrong text is refused, a right one accepted
            w.FindControl<CheckBox>("ReviewLeastCertain")!.IsChecked = false;
            w.Session.Editor.AddReviewBoxes(1, new System.Collections.Generic.List<ReviewBox>
            {
                new ReviewBox { X = 300, Y = 300, Width = 15, Height = 19, Kind = "pin", Text = "13" },
                new ReviewBox { X = 400, Y = 300, Width = 15, Height = 19, Kind = "pin", Text = "5", Ask = "pin 5 twice on 12B", Code = "12B", Type = "7404" },
                new ReviewBox { X = 450, Y = 300, Width = 15, Height = 19, Kind = "pin", Text = "9", Code = "12B", Type = "7404" },
            });
            w.FilterReviewKind(null);
            Assert.That(w.ReviewLines, Has.Count.EqualTo(count), "texts are not among the chips and gates");
            w.FilterReviewKind("to settle");
            Assert.That(w.ReviewLines, Has.Count.EqualTo(1));
            Assert.That(w.PickNextUnchecked(), Is.EqualTo(count + 2));
            Assert.That(w.FindControl<StackPanel>("ReviewTextRow")!.IsVisible, Is.True);
            TextBox text = w.FindControl<TextBox>("ReviewText")!;
            Assert.That(text.Text, Is.EqualTo("5"));
            // the chip it stands at, following the text typed
            Assert.That(w.ReviewChipText, Does.Contain("Chip: 12B").And.Contain("Type: 7404").And.Contain("Pin 5: 3A, INPUT"));
            ChipView picture = w.FindControl<ChipView>("ReviewChipView")!;
            Assert.That(picture.IsVisible, Is.True);
            Assert.That(picture.Diagram!.IsPhysical, Is.False, "logical first");
            SchematicCanvas gates = w.FindControl<SchematicCanvas>("ReviewChipPicture")!;
            Assert.That(gates.Session!.Editor.Root.Gates, Has.Count.EqualTo(6), "the six inverters");
            Assert.That(gates.Tool, Is.Null, "nothing in it can be edited");
            RadioButton physical = w.FindControl<RadioButton>("ReviewPhysical")!;
            physical.IsChecked = true;
            Press.On(physical);
            Assert.That(picture.Diagram!.IsPhysical, Is.True);
            RadioButton inside = w.FindControl<RadioButton>("ReviewGates")!;
            inside.IsChecked = true;
            Press.On(inside);
            Assert.That((gates.IsVisible, picture.IsVisible), Is.EqualTo((true, false)));
            RadioButton logical = w.FindControl<RadioButton>("ReviewLogical")!;
            logical.IsChecked = true;
            Press.On(logical);
            DataGrid pins = w.FindControl<DataGrid>("ReviewPins")!;
            Assert.That(pins.Columns[3].IsVisible, Is.False, "a 7404 has only inputs, outputs and power");
            // a click on a pin in the grid puts its number in the Text field, not yet accepted
            Avalonia.Threading.Dispatcher.UIThread.RunJobs();
            DataGridCell? outCell = null;
            // no index: the tree is only walked
            foreach (Visual v in pins.GetVisualDescendants())
            {
                if (v is DataGridCell c && c.Classes.Contains("pin-out") && outCell == null && c.Content is TextBlock t && t.Text == "* 2  1Y")
                    outCell = c;
            }
            Assert.That(outCell, Is.Not.Null, "the pin grid is drawn");
            Avalonia.Point pinAt = outCell!.TranslatePoint(new Avalonia.Point(8, 8), w)!.Value;
            w.MouseDown(pinAt, MouseButton.Left);
            w.MouseUp(pinAt, MouseButton.Left);
            Avalonia.Threading.Dispatcher.UIThread.RunJobs();
            Assert.That(text.Text, Is.EqualTo("2"));
            Assert.That(text.IsFocused, Is.True, "Enter accepts it");
            Assert.That(w.ReviewChipText, Does.Contain("Pin 2: 1Y, OUTPUT"));
            Assert.That(w.Session.Editor.Root.ReviewBoxes[count + 1].State, Is.EqualTo(ReviewState.NotChecked));
            // the shortlist: pin 5 waits in this box, the others are not found
            DataGrid brief = w.FindControl<DataGrid>("ReviewShort")!;
            Assert.That(((System.Collections.Generic.List<ShortPin>)brief.ItemsSource)[4].Status, Is.EqualTo("unsure: this box"));
            // the same list as buttons under the Text field, in the panel itself; a click takes the number
            WrapPanel brief2 = w.FindControl<WrapPanel>("ReviewShortButtons")!;
            Assert.That(brief2.Children, Has.Count.EqualTo(12), "14 pins, 9 is settled, 5 is unsure");
            Button unsure = (Button)w.FindControl<WrapPanel>("ReviewUnsureButtons")!.Children[0];
            Assert.That(unsure.Content, Is.EqualTo("5 3A (this box)"));
            Assert.That(ToolTip.GetTip(unsure), Does.Contain("was read in this box, but the reading is not certain"));
            Assert.That(ToolTip.GetTip((Button)brief2.Children[0]), Does.Contain("has no box yet"));
            Assert.That(brief2.Bounds.Height, Is.GreaterThan(20), "in sight");
            Press.On((Button)brief2.Children[0]);
            Avalonia.Threading.Dispatcher.UIThread.RunJobs();
            Assert.That(text.Text, Is.EqualTo("1"));
            // a number the chip has elsewhere: warned first, kept only on a second Enter
            TextBlock warning = w.FindControl<TextBlock>("ReviewWarning")!;
            Assert.That(warning.IsVisible, Is.False);
            text.Text = "9";
            Avalonia.Threading.Dispatcher.UIThread.RunJobs();
            Assert.That(warning.Text, Does.Contain("Pin 9 is already on chip 12B: box " + (count + 3)));
            text.Focus();
            w.KeyPressQwerty(PhysicalKey.Enter, RawInputModifiers.None);
            Avalonia.Threading.Dispatcher.UIThread.RunJobs();
            Assert.That(warning.Text, Does.Contain("Accept once more"));
            Assert.That(w.Session.Editor.Root.ReviewBoxes[count + 1].State, Is.EqualTo(ReviewState.NotChecked), "only warned");
            w.KeyPressQwerty(PhysicalKey.Enter, RawInputModifiers.None);
            Avalonia.Threading.Dispatcher.UIThread.RunJobs();
            Assert.That(w.Session.Editor.Root.ReviewBoxes[count + 1].State, Is.EqualTo(ReviewState.Accepted));
            w.PickReviewBox(count + 2);
            Assert.That(w.SetPickedReview(ReviewState.NotChecked), Is.True);
            w.PickReviewBox(count + 2);
            // the chip is in the Details column, over it the pin grid; the bar between shares the height
            Avalonia.Threading.Dispatcher.UIThread.RunJobs();
            GridSplitter bar = w.FindControl<GridSplitter>("ReviewChipBar")!;
            Border host = w.FindControl<Border>("ReviewChipHost")!;
            DockPanel details = w.FindControl<DockPanel>("DetailsBody")!;
            Assert.That(host.IsVisible && !details.IsVisible, Is.True);
            double chipHeight = picture.Bounds.Height;
            Avalonia.Point grip = bar.TranslatePoint(new Avalonia.Point(100, 4), w)!.Value;
            w.MouseDown(grip, MouseButton.Left);
            w.MouseMove(grip + new Avalonia.Point(0, 10));
            w.MouseMove(grip + new Avalonia.Point(0, 30));
            w.MouseUp(grip + new Avalonia.Point(0, 30), MouseButton.Left);
            Avalonia.Threading.Dispatcher.UIThread.RunJobs();
            Assert.That(picture.Bounds.Height, Is.EqualTo(chipHeight - 30).Within(3));
            // the panel's left edge: dragged left it gets wider, and it keeps its width when hidden and shown
            GridSplitter side = w.FindControl<GridSplitter>("ReviewSideBar")!;
            double panelWidth = panel.Bounds.Width;
            Avalonia.Point edge = side.TranslatePoint(new Avalonia.Point(3, 200), w)!.Value;
            w.MouseDown(edge, MouseButton.Left);
            w.MouseMove(edge + new Avalonia.Point(-10, 0));
            w.MouseMove(edge + new Avalonia.Point(-40, 0));
            w.MouseUp(edge + new Avalonia.Point(-40, 0), MouseButton.Left);
            Avalonia.Threading.Dispatcher.UIThread.RunJobs();
            Assert.That(panel.Bounds.Width, Is.EqualTo(panelWidth + 40).Within(3));
            w.ShowReview(false);
            Avalonia.Threading.Dispatcher.UIThread.RunJobs();
            Assert.That(w.FindControl<Grid>("ViewArea")!.ColumnDefinitions[2].ActualWidth, Is.Zero, "hidden: the drawing has the room");
            Assert.That(details.IsVisible && !host.IsVisible, Is.True, "the details are back");
            w.ShowReview(true);
            w.PickReviewBox(count + 2);
            Avalonia.Threading.Dispatcher.UIThread.RunJobs();
            Assert.That(panel.Bounds.Width, Is.EqualTo(panelWidth + 40).Within(3));
            // the wheel zooms the picture, dragging moves it, Fit shows it all
            Avalonia.Threading.Dispatcher.UIThread.RunJobs();
            double inPanel = picture.Zoom;
            // the middle of the picture, not a fixed point: how high the picture is after the bar was
            // dragged depends on the text heights of the machine (2026-12-26: 58 pixels on a Linux
            // machine, so the point 60, 60 lay under the picture and the wheel reached nothing)
            Avalonia.Point over = picture.TranslatePoint(new Avalonia.Point(picture.Bounds.Width / 2, picture.Bounds.Height / 2), w)!.Value;
            w.MouseWheel(over, new Avalonia.Vector(0, 1));
            Assert.That(picture.Zoom, Is.EqualTo(inPanel * 1.2).Within(1e-9));
            w.MouseDown(over, MouseButton.Left);
            w.MouseMove(over + new Avalonia.Point(20, 0));
            w.MouseUp(over + new Avalonia.Point(20, 0), MouseButton.Left);
            picture.FitToWindow();
            Assert.That(picture.Zoom, Is.EqualTo(inPanel).Within(1e-9));
            // in a window of its own it is bigger and follows the box; closing it puts it back
            Window own = w.OpenReviewChipWindow();
            Avalonia.Threading.Dispatcher.UIThread.RunJobs();
            Assert.That(TopLevel.GetTopLevel(picture), Is.SameAs(own));
            Assert.That(picture.Zoom, Is.GreaterThan(inPanel));
            Assert.That(details.IsVisible, Is.True, "the chip is away, so the details show");
            w.PickReviewBox(1);
            Assert.That(w.ReviewChipText, Does.Contain("Chip: 10B").And.Contain("How known"), "a chip box has its chip too");
            w.PickReviewBox(count + 2);
            Assert.That(w.ReviewChipText, Does.Contain("Chip: 12B"));
            own.Close();
            Avalonia.Threading.Dispatcher.UIThread.RunJobs();
            Assert.That(TopLevel.GetTopLevel(picture), Is.SameAs(w));
            Assert.That(host.IsVisible && !details.IsVisible, Is.True);
            text.Text = "15";
            Avalonia.Threading.Dispatcher.UIThread.RunJobs();
            Assert.That(w.ReviewChipText, Does.Contain("Pin 15: the chip has no such pin"));
            text.Text = "500";
            Assert.That(w.SetPickedReview(ReviewState.Accepted), Is.False);
            text.Text = "15";
            Assert.That(w.SetPickedReview(ReviewState.Accepted), Is.True);
            Assert.That(w.Session.Editor.Root.ReviewBoxes[count + 1].Text, Is.EqualTo("15"));
            Assert.That(w.PickNextUnchecked(), Is.Zero, "nothing waits any more");
            // a pin number the finder missed: draw it, type it
            w.ArmReviewAdd("pin");
            int drawn = w.AddReviewBox("pin", new ReviewRect { X = 500, Y = 300, Width = 15, Height = 19 });
            Assert.That(drawn, Is.EqualTo(count + 4));
            text.Text = "7";
            Assert.That(w.SetPickedReview(ReviewState.Accepted), Is.True);
            Assert.That(w.Session.Editor.Root.ReviewBoxes[drawn - 1].Text, Is.EqualTo("7"));
            Assert.That(w.Session.Editor.Root.ReviewBoxes[drawn - 1].State, Is.EqualTo(ReviewState.Added));
            w.FilterReviewKind(null);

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
