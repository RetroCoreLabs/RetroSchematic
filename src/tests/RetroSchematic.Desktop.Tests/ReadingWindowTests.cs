//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.IO;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Headless;
using Avalonia.Headless.NUnit;
using Avalonia.Input;
using Avalonia.Threading;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Recognition;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Tests
{
    /// <summary>
    /// Assisted reading on the Original view: Analyse page draws the finds, a picked find is
    /// accepted as the part with its code (or linked to one), the accepted box replaces the find
    /// and is saved as a symbol box, wire assist puts a pin of the part at a wire end on a signal,
    /// and undo takes each step back.
    /// </summary>
    [TestFixture]
    public class ReadingWindowTests
    {
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1050-sync-modem-buffer.rsc");

        private static int FindWithCode(PageAnalysis a, string kind, string code)
        {
            for (int i = 0; i < a.Finds.Count; i++)
            {
                if (a.Finds[i].Kind == kind && a.Finds[i].Code == code)
                    return a.Finds[i].Id;
            }
            return -1;
        }

        [AvaloniaTest]
        public void AnalyseAcceptAndWireAssist()
        {
            MainWindow w = new() { Width = 1400, Height = 900 };
            w.Show();
            w.OpenSheet(Sheet2A50);
            w.KeyPress(Key.F6, RawInputModifiers.None, PhysicalKey.F6, null);
            Assert.That(w.FindControl<StackPanel>("ReadBar")!.IsVisible, Is.True);

            w.AnalyseShownPage();
            PageAnalysis a = w.Analysis!;
            // 376 since 2026-12-26: the hand-drawn page finder is round R001 (models/README.md,
            // put in use on the owner's word); with the finder before it the page gave 432
            Assert.That(a.Finds.Count, Is.EqualTo(376));
            Assert.That(w.Original.Finds!.Count, Is.EqualTo(a.Finds.Count), "every find drawn");
            Assert.That(w.Original.Boxes, Is.Empty, "no accepted box yet");
            BoardViewTests.Save(w, "reading-finds");

            int id = FindWithCode(a, "chip", "15B");
            Assert.That(id, Is.GreaterThan(0));
            w.PickFind(id);
            Assert.That(w.FindControl<StackPanel>("FindBar")!.IsVisible, Is.True);
            Assert.That(w.FindControl<TextBox>("FindCode")!.Text, Is.EqualTo("15B"));
            Assert.That(w.FindControl<TextBox>("FindType")!.Text, Is.EqualTo("74157"));

            // read-only: refused, nothing stored
            Assert.That(w.AcceptPickedFind(), Is.Null);
            Assert.That(w.Session!.Editor.Root.SymbolBoxes, Is.Null);

            w.SetEditMode(true);
            w.PickFind(id);
            Assert.That(w.AcceptPickedFind(), Is.EqualTo("15B"));
            SymbolBox b = w.Session!.Editor.Root.SymbolBoxes![0];
            Assert.That((b.Ref, b.By, b.Kind, b.Source), Is.EqualTo(("15B", "tool", "chip", 1)));
            Assert.That(w.Original.Boxes!, Has.Count.EqualTo(1));
            Assert.That(w.Original.Finds!.Count, Is.EqualTo(a.Finds.Count - 1), "the accepted find is drawn as its box");

            // a gate find with a code nobody has: change the code to a free one and make a 7400
            // the first gate find; with none the test must fail here, not go on with another kind
            PageFind? g = null;
            for (int i = 0; i < a.Finds.Count && g == null; i++)
            {
                if (a.Finds[i].Kind == "gate")
                    g = a.Finds[i];
            }
            Assert.That(g, Is.Not.Null, "the page has a gate find");
            w.PickFind(g!.Id);
            w.FindControl<TextBox>("FindCode")!.Text = "19E";
            w.FindControl<TextBox>("FindType")!.Text = "7400";
            Assert.That(w.AcceptPickedFind(), Is.EqualTo("19E"));
            Assert.That(w.Session.Editor.FindPart("19E")!.Confidence, Is.EqualTo(Confidence.Inferred));

            // wire assist: a wire end just above the 74157's box, pin 16, onto 13D.16's signal
            w.FindControl<CheckBox>("WireAssist")!.IsChecked = true;
            Assert.That(w.PickWireEnd(2260, 1070), Is.EqualTo("15B"));
            Assert.That(w.FindControl<StackPanel>("PinBar")!.IsVisible, Is.True);
            ComboBox pins = w.FindControl<ComboBox>("PinPicker")!;
            Assert.That(pins.ItemCount, Is.EqualTo(16));
            pins.SelectedIndex = 15;
            Assert.That((string)pins.SelectedItem!, Does.StartWith("16  "));
            w.FindControl<TextBox>("PinTarget")!.Text = "13D.16";
            string? signal = w.ConnectPickedPin();
            Assert.That(signal, Is.Not.Null);
            Assert.That(w.Session.Editor.NetOf("15B.16")!.Name, Is.EqualTo(signal));
            Assert.That(w.FindControl<TextBox>("PinTarget")!.Text, Is.EqualTo(signal), "the next pin joins the same signal");
            Assert.That(w.PickWireEnd(5, 2400), Is.Null, "no box there");
            BoardViewTests.Save(w, "reading-accepted");

            // undo: the connection, then the new part, then the 15B box
            w.Session.Editor.Undo();
            Assert.That(w.Session.Editor.NetOf("15B.16"), Is.Null);
            w.Session.Editor.Undo();
            Assert.That(w.Session.Editor.FindPart("19E"), Is.Null);
            w.Session.Editor.Undo();
            Assert.That(w.Session.Editor.Root.SymbolBoxes, Is.Null);
            w.Close();
        }

        // the Original view of a sheet, fitted to the window, in edit mode or not
        private static MainWindow OpenOriginal(string sheet, bool edit)
        {
            MainWindow w = new() { Width = 1400, Height = 900 };
            w.Show();
            w.OpenSheet(sheet);
            w.KeyPress(Key.F6, RawInputModifiers.None, PhysicalKey.F6, null);
            Dispatcher.UIThread.RunJobs();
            w.SetEditMode(edit);
            return w;
        }

        // a picture point (page pixels; the 2A50 page is a picture, so shown pixels) as a window point
        private static Avalonia.Point At(MainWindow w, double x, double y)
            => w.Original.TranslatePoint(w.Original.ToScreen(new GridPoint(x, y)), w)!.Value;

        // a mouse drag on the Original view, in picture points, through the real pointer path
        private static void Drag(MainWindow w, double x0, double y0, double x1, double y1)
        {
            // the bars above the page come and go; lay the window out first, as a real run does
            // between two drags
            Dispatcher.UIThread.RunJobs();
            w.MouseDown(At(w, x0, y0), MouseButton.Left);
            w.MouseMove(At(w, (x0 + x1) / 2, (y0 + y1) / 2), RawInputModifiers.LeftMouseButton);
            w.MouseMove(At(w, x1, y1), RawInputModifiers.LeftMouseButton);
            w.MouseUp(At(w, x1, y1), MouseButton.Left);
        }

        [AvaloniaTest]
        public void ABoxIsDrawnMovedAndSizedByHandAndUndone()
        {
            MainWindow w = OpenOriginal(Sheet2A50, true);
            SheetEditor e = w.Session!.Editor;
            w.FindControl<CheckBox>("DrawBox")!.IsChecked = true;

            // draw: the box bar asks what it holds
            Drag(w, 400, 400, 700, 600);
            Assert.That(w.FindControl<StackPanel>("BoxBar")!.IsVisible, Is.True);
            Assert.That(w.BoxBarIndex, Is.EqualTo(-1));
            Assert.That(e.Root.SymbolBoxes, Is.Null, "nothing stored before Store");
            w.FindControl<ComboBox>("BoxKind")!.SelectedItem = "circle";
            w.FindControl<TextBox>("BoxPinText")!.Text = "P.32";
            Assert.That(w.StoreBarBox(), Is.EqualTo(0));
            SymbolBox b = e.Root.SymbolBoxes![0];
            Assert.That((b.Kind, b.Text, b.By, b.Source), Is.EqualTo(("circle", "P.32", "hand", 1)));
            Assert.That(b.X, Is.EqualTo(400).Within(1));
            Assert.That(b.Y, Is.EqualTo(400).Within(1));
            Assert.That(b.Width, Is.EqualTo(300).Within(2));
            Assert.That(b.Height, Is.EqualTo(200).Within(2));
            Assert.That(w.Original.Boxes!, Has.Count.EqualTo(1));

            // move: a drag inside the box (with Draw box still on, it moves, not draws)
            Drag(w, 550, 500, 650, 550);
            Assert.That(e.Root.SymbolBoxes, Has.Count.EqualTo(1));
            b = e.Root.SymbolBoxes![0];
            Assert.That(b.X, Is.EqualTo(500).Within(1));
            Assert.That(b.Y, Is.EqualTo(450).Within(1));
            Assert.That(b.Width, Is.EqualTo(300).Within(2));

            // size: the bottom right corner; the top left stays
            Drag(w, b.X + b.Width, b.Y + b.Height, b.X + b.Width + 100, b.Y + b.Height + 50);
            b = e.Root.SymbolBoxes![0];
            Assert.That(b.X, Is.EqualTo(500).Within(1));
            Assert.That(b.Width, Is.EqualTo(400).Within(2));
            Assert.That(b.Height, Is.EqualTo(250).Within(2));
            BoardViewTests.Save(w, "reading-box-by-hand");

            // each step is one undo step
            e.Undo();
            Assert.That(e.Root.SymbolBoxes![0].Width, Is.EqualTo(300).Within(2));
            e.Undo();
            Assert.That(e.Root.SymbolBoxes![0].X, Is.EqualTo(400).Within(1));
            e.Undo();
            Assert.That(e.Root.SymbolBoxes, Is.Null);

            // read-only: a drag moves the view, never a box
            w.SetEditMode(false);
            Drag(w, 400, 400, 700, 600);
            Assert.That(e.Root.SymbolBoxes, Is.Null);
            w.Close();
        }

        [AvaloniaTest]
        public void ClickingABoxPicksItsPartAndADiamondTakesItsSignal()
        {
            MainWindow w = OpenOriginal(Sheet2A50, true);
            SheetEditor e = w.Session!.Editor;
            e.SetSymbolBox(new SymbolBox { Source = 1, X = 2219, Y = 1081, Width = 92, Height = 418, Kind = "chip", Ref = "15B", By = "hand" });
            e.SetSymbolBox(new SymbolBox { Source = 1, X = 100, Y = 100, Width = 40, Height = 20, Kind = "offpage", By = "hand" });

            w.Original.ClickAt(new GridPoint(2260, 1200));
            Assert.That(w.Session.Selected, Is.EqualTo("part:15B"), "the same pick as a click on 15B in the drawing");
            Assert.That(w.BoxBarIndex, Is.EqualTo(0));
            Assert.That(w.FindControl<ComboBox>("BoxPart")!.SelectedItem, Is.EqualTo("15B"));

            w.Original.ClickAt(new GridPoint(120, 110));
            Assert.That(w.BoxBarIndex, Is.EqualTo(1));
            w.FindControl<TextBox>("BoxNet")!.Text = "NOSUCH";
            Assert.That(w.StoreBarBox(), Is.EqualTo(-1));
            Assert.That(w.FindControl<TextBlock>("ReadStatus")!.Text, Does.Contain("no signal NOSUCH"));
            w.FindControl<TextBox>("BoxNet")!.Text = "SMN3";
            Assert.That(w.StoreBarBox(), Is.EqualTo(1));
            Assert.That(e.Root.SymbolBoxes![1].Net, Is.EqualTo("SMN3"));
            e.Undo();
            Assert.That(e.Root.SymbolBoxes![1].Net, Is.Null);
            w.Close();
        }

        [AvaloniaTest]
        public void TheAnalysisIsKeptWithTheSheetAndAStaleOneIsRefused()
        {
            string dir = Path.Combine(Path.GetTempPath(), "rsc-kept-window-" + Guid.NewGuid().ToString("N"));
            Directory.CreateDirectory(dir);
            try
            {
                MainWindow w = OpenOriginal(Sheet2A50, true);
                w.AnalyseShownPage();
                Assert.That(w.Session!.Editor.Modified, Is.True, "a new run is something to save");
                int finds = w.Analysis!.Finds.Count;

                // a circle find accepted with the connector pin it names
                PageFind? c = null;
                for (int i = 0; i < w.Analysis.Finds.Count && c == null; i++)
                {
                    if (w.Analysis.Finds[i].Kind == "circle")
                        c = w.Analysis.Finds[i];
                }
                Assert.That(c, Is.Not.Null, "the page has a circle find");
                w.PickFind(c!.Id);
                w.FindControl<TextBox>("FindPinText")!.Text = "P.32";
                Assert.That(w.AcceptPickedFind(), Is.Null, "a circle has no part");
                Assert.That(w.Session.Editor.Root.SymbolBoxes![0].Text, Is.EqualTo("P.32"));

                string path = Path.Combine(dir, "card.rsc");
                w.Session.Editor.Save(path);
                w.Close();

                MainWindow again = OpenOriginal(path, false);
                Assert.That(again.Analysis, Is.Not.Null, "the kept run is shown without a new one");
                Assert.That(again.Analysis!.Finds.Count, Is.EqualTo(finds));
                Assert.That(again.FindControl<TextBlock>("ReadStatus")!.Text, Does.StartWith("Kept analysis from "));
                again.Close();

                // a run made by another analyser version is refused, not reused
                string[] kept = Directory.GetFiles(Path.Combine(dir, "card-files", "analysis"), "*.json");
                Assert.That(kept, Has.Length.EqualTo(1));
                string json = File.ReadAllText(kept[0]);
                string version = "\"analyser\": " + StoredAnalysis.AnalyserVersion.ToString(System.Globalization.CultureInfo.InvariantCulture);
                Assert.That(json, Does.Contain(version));
                File.WriteAllText(kept[0], json.Replace(version, "\"analyser\": 0", StringComparison.Ordinal));
                MainWindow stale = OpenOriginal(path, false);
                Assert.That(stale.Analysis, Is.Null);
                Assert.That(stale.FindControl<TextBlock>("ReadStatus")!.Text, Does.Contain("not used").And.Contain("analyser version 0"));
                stale.Close();
            }
            finally
            {
                Directory.Delete(dir, true);
            }
        }
    }
}
