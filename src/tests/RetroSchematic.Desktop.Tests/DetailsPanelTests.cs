//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using Avalonia.Controls;
using Avalonia.Headless;
using Avalonia.Headless.NUnit;
using NUnit.Framework;
using RetroFrame.Avalonia.Themes;
using RetroSchematic.Desktop.Themes;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Tests
{
    /// <summary>
    /// The Details panel: cards for a traced signal and for a picked part, folding, and pin rows
    /// that move the view. With RETROSCHEMATIC_PANEL_PNG set to a folder, the window is also
    /// saved as a picture in a light and a dark theme, to look at the panel.
    /// </summary>
    [TestFixture]
    public class DetailsPanelTests
    {
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1050-sync-modem-buffer.rsc");

        [AvaloniaTest]
        public void ATracedSignal_ShowsItsSections_AndAPinRowCentresTheView()
        {
            MainWindow w = Open();
            w.PickFromList("net:LEV12_0");
            Controls.DetailsPanel d = w.FindControl<Controls.DetailsPanel>("Details")!;
            int pins = w.Session!.SignalInfoOf("LEV12_0")!.Pins.Count;
            Assert.That(d.Sections, Is.EqualTo(new[] { "Signal", "Description", "Electrical", "Where it goes", "Pins (" + pins + ")" }));
            string text = d.AllText();
            Assert.That(text, Does.Contain("active low"));
            Assert.That(text, Does.Contain("OPEN-COLLECTOR"));
            Assert.That(text, Does.Contain("backplane 35 BINT12"));
            Save(w, "panel-signal");

            // a pin row moves the view to that pin
            Controls.SchematicCanvas canvas = w.FindControl<Controls.SchematicCanvas>("Canvas")!;
            string pin = d.PinRows[d.PinRows.Count - 1];
            canvas.CentreOn(0, 0);
            // in the window the rows carry named commands (ui.details.pin), so the press runs the command
            Press.On(Find(d, b => b.Classes.Contains("pin-row") && (string?)b.Tag == pin)!);
            DrawPoint at = w.Session.Drawing.Pins[pin];
            Assert.That(canvas.IsOnScreen(at.X, at.Y), Is.True);
            // the same by name, as the MCP server runs it
            canvas.CentreOn(0, 0);
            Assert.That(w.RunCommand("ui.details.pin " + pin), Is.Null);
            Assert.That(canvas.IsOnScreen(at.X, at.Y), Is.True);
            w.Close();
        }

        [AvaloniaTest]
        public void APickedPart_ShowsItsHeaderAndPins_AndASignalLinkTracesIt()
        {
            MainWindow w = Open();
            w.PickFromList("part:13D");
            Controls.DetailsPanel d = w.FindControl<Controls.DetailsPanel>("Details")!;
            Assert.That(d.Sections[0], Is.EqualTo("Part"));
            Assert.That(d.Sections[1], Does.StartWith("Pins ("));
            Assert.That(d.AllText(), Does.Contain("13D  7442"));
            Assert.That(d.PinRows, Does.Contain("13D.1"));
            Save(w, "panel-part");
            Button? link = Find(d, b => b.Classes.Contains("signal-link"));
            Assert.That(link, Is.Not.Null);
            string key = (string)link!.Tag!;
            Press.On(link);
            Assert.That(w.Session!.Traced, Is.EqualTo(key));
            // by name: the section heading folds, as its click does; the part's headings went with the part
            Assert.That(w.RunCommand("ui.details.fold Part"), Does.Contain("has no Part now"));
            Assert.That(w.RunCommand("ui.details.fold Signal"), Is.Null);
            w.Close();
        }

        [AvaloniaTest]
        public void ThePickedBackplaneConnector_ListsItsSignals_AndARowTracesIt()
        {
            MainWindow w = Open();
            w.Session!.Select("conn:P");
            Controls.DetailsPanel d = w.FindControl<Controls.DetailsPanel>("Details")!;
            Assert.That(d.Sections[0], Is.EqualTo("Connector"));
            Assert.That(d.AllText(), Does.Contain("/LEV12"));
            Save(w, "panel-connector");
            Press.On(Find(d, b => b.Classes.Contains("pin-row") && (string?)b.Tag == "LEV12_0")!);
            Assert.That(w.Session.Traced, Is.EqualTo("LEV12_0"));
            Assert.That(w.Session.Selected, Is.EqualTo("net:LEV12_0"));
            Assert.That(d.Sections[0], Is.EqualTo("Signal"), "the panel switches to the signal");
            w.Close();
        }

        [AvaloniaTest]
        public void ACard_Folds_AndStaysFolded()
        {
            MainWindow w = Open();
            w.PickFromList("net:LEV12_0");
            Controls.DetailsPanel d = w.FindControl<Controls.DetailsPanel>("Details")!;
            Assert.That(d.ToggleFold("Pins"), Is.True);
            w.PickFromList("net:LEV10_0");
            Control? table = Find(d, b => b.Classes.Contains("pin-row"));
            Assert.That(table!.IsEffectivelyVisible, Is.False, "the folded table is hidden");
            Assert.That(d.ToggleFold("Pins"), Is.False);
            w.Close();
        }

        [AvaloniaTest]
        public void DrivenBy_ListsTheGatesInputs_AndAClickFollowsOne()
        {
            // N_3B_8 is driven by the 7451 AND-OR-INVERT 3B/1 (inputs 9, 10, 13, 1)
            MainWindow w = Open();
            w.PickFromList("net:N_3B_8");
            Controls.DetailsPanel d = w.FindControl<Controls.DetailsPanel>("Details")!;
            Assert.That(d.AllText(), Does.Contain("3B.9").And.Contain("3B.10").And.Contain("3B.13").And.Contain("3B.1"));
            Save(w, "aoi-nd");
            w.PickFromList("part:3B");
            Save(w, "aoi-nd-part");
            w.PickFromList("net:N_3B_8");
            Button? input = Find(d, b => b.Classes.Contains("driver-input"));
            Assert.That(input, Is.Not.Null);
            string key = (string)input!.Tag!;
            Assert.That(key, Is.Not.Empty);
            Press.On(input);
            Assert.That(w.Session!.Traced, Is.EqualTo(key), "the input's signal is traced");
            w.Session.SetStyle(RetroSchematic.Render.SymbolStyle.Modern);
            w.PickFromList("net:N_3B_8");
            Save(w, "aoi-modern");
            w.Close();
        }

        /// <summary>
        /// A picked 74153 shows what each pin does in the pin table and the generated "How it
        /// works" card with the two-halves box and its shared select band.
        /// </summary>
        [AvaloniaTest]
        public void APickedMux_ShowsPinTexts_AndTheHowItWorksCard()
        {
            MainWindow w = Open();
            w.PickFromList("part:13C");
            Controls.DetailsPanel d = w.FindControl<Controls.DetailsPanel>("Details")!;
            Assert.That(d.Sections, Does.Contain("How it works"));
            string text = d.AllText();
            Assert.That(text, Does.Contain("What it does"));
            Assert.That(text, Does.Contain("strobe of section 1, active low"));
            Assert.That(text, Does.Contain("select (both halves): B = "));
            Assert.That(text, Does.Contain("half 1"));
            Assert.That(text, Does.Contain("half 2"));
            Save(w, "panel-how-it-works");
            w.Close();
        }

        [AvaloniaTest]
        public void InEditMode_ASignalIsRenamed_AndItsDriveAndPullUpSet_WithTheFileRulesChecked()
        {
            MainWindow w = Open();
            w.PickFromList("net:BD0_0");
            Assert.That(w.SignalFactsEditor.IsVisible, Is.False, "read-only: no editor");
            w.SetEditMode(true);
            w.PickFromList("net:BD0_0");
            Assert.That(w.SignalFactsEditor.IsVisible, Is.True);
            Assert.That(w.SignalFacts.Drive.SelectedIndex, Is.EqualTo(4), "three-state bus");

            // a pull-up on a three-state line: refused, with the reason in the status bar
            w.SignalFacts.PullUp.Text = "1k to +5V";
            Assert.That(w.SaveSignalFacts(), Is.False);
            Assert.That(w.FindControl<TextBlock>("StatusText")!.Text, Does.Contain("open-collector"));
            Assert.That(w.Session!.Editor.FindNetByKey("BD0_0")!.PullUp, Is.Null);

            // open-collector shared with a pull-up, and renamed to active high
            w.SignalFacts.Drive.SelectedIndex = 2;
            w.SignalFacts.Name.Text = "DB0";
            w.SignalFacts.Level.SelectedIndex = 0;
            Assert.That(w.SaveSignalFacts(), Is.True, w.FindControl<TextBlock>("StatusText")!.Text);
            Net n = w.Session.Editor.FindNetByKey("DB0_1")!;
            Assert.That(n.Drive, Is.EqualTo(LineDrive.OpenCollector));
            Assert.That(n.PullUp, Is.EqualTo("1k to +5V"));
            Assert.That(w.Session.Selected, Is.EqualTo("net:DB0_1"), "the pick follows the rename");
            Assert.That(w.Session.Editor.FindNetByKey("BD0_0"), Is.Null);
            w.Session.Editor.Undo();
            Assert.That(w.Session.Editor.FindNetByKey("DB0_1"), Is.Null, "the rename is its own undo step");
            Assert.That(w.Session.Editor.FindNetByKey("BD0_0")!.PullUp, Is.EqualTo("1k to +5V"));
            w.Close();
        }

        [AvaloniaTest]
        public void InEditMode_APartsAndAPinsConfidenceAreSet()
        {
            MainWindow w = Open();
            w.SetEditMode(true);
            w.PickFromList("part:13E");
            Assert.That(w.PartEditor.IsVisible, Is.True);
            w.PartFacts.Confidence.SelectedIndex = 1;
            Assert.That(w.SavePartConfidence(), Is.True);
            Assert.That(w.Session!.Editor.FindPart("13E")!.Confidence, Is.EqualTo(Confidence.Inferred));
            w.PickFromList("part:13E");
            int at = -1;
            for (int i = 0; i < w.PartFacts.Pin.ItemCount; i++)
            {
                if (((string)w.PartFacts.Pin.Items[i]!).StartsWith("13E.4 ", System.StringComparison.Ordinal))
                    at = i;
            }
            Assert.That(at, Is.GreaterThanOrEqualTo(0), "pin 13E.4 is in the list");
            w.PartFacts.Pin.SelectedIndex = at;
            w.PartFacts.PinConfidence.SelectedIndex = 2;
            Assert.That(w.SavePinConfidence(), Is.True);
            Net smn3 = w.Session.Editor.FindNet("SMN3")!;
            Confidence c = Confidence.Read;
            for (int i = 0; i < smn3.Pins.Count; i++)
            {
                if (smn3.Pins[i].At == "13E.4")
                    c = smn3.Pins[i].Confidence;
            }
            Assert.That(c, Is.EqualTo(Confidence.Open));
            w.SetEditMode(false);
            Assert.That(w.PartEditor.IsVisible, Is.False);
            w.Close();
        }

        [AvaloniaTest]
        public void InEditMode_APartsAndAPinsNoteAreSet_OneUndoStepEach()
        {
            MainWindow w = Open();
            w.SetEditMode(true);
            w.PickFromList("part:13E");
            string? before = w.Session!.Editor.FindPart("13E")!.Note;
            Assert.That(w.PartFacts.Note.Text ?? "", Is.EqualTo(before ?? ""), "the box shows the part's note");
            w.PartFacts.Note.Text = "checked against the photo";
            Assert.That(w.SavePartConfidence(), Is.True);
            Assert.That(w.Session.Editor.FindPart("13E")!.Note, Is.EqualTo("checked against the photo"));

            w.PickFromList("part:13E");
            int at = -1;
            for (int i = 0; i < w.PartFacts.Pin.ItemCount; i++)
            {
                if (((string)w.PartFacts.Pin.Items[i]!).StartsWith("13E.4 ", System.StringComparison.Ordinal))
                    at = i;
            }
            Assert.That(at, Is.GreaterThanOrEqualTo(0), "pin 13E.4 is in the list");
            w.PartFacts.Pin.SelectedIndex = at;
            w.PartFacts.PinNote.Text = "trace hidden under the chip";
            Assert.That(w.SavePinConfidence(), Is.True);
            Assert.That(PinNote(w, "13E.4"), Is.EqualTo("trace hidden under the chip"));

            w.Session.Editor.Undo();
            Assert.That(PinNote(w, "13E.4"), Is.Null, "the pin note is its own undo step");
            Assert.That(w.Session.Editor.FindPart("13E")!.Note, Is.EqualTo("checked against the photo"));
            w.Session.Editor.Undo();
            Assert.That(w.Session.Editor.FindPart("13E")!.Note, Is.EqualTo(before), "the part note is its own undo step");
            w.Close();
        }

        private static string? PinNote(MainWindow w, string pin)
        {
            List<Net> nets = w.Session!.Editor.Netlist.Nets;
            for (int i = 0; i < nets.Count; i++)
            {
                for (int j = 0; j < nets[i].Pins.Count; j++)
                {
                    if (nets[i].Pins[j].At == pin)
                        return nets[i].Pins[j].Note;
                }
            }
            return "no such pin";
        }

        private static MainWindow Open()
        {
            MainWindow w = new() { Width = 1500, Height = 1000 };
            w.Show();
            w.OpenSheet(Sheet2A50);
            return w;
        }

        private static Button? Find(Control c, System.Func<Button, bool> match)
        {
            if (c is Button b && match(b))
                return b;
            if (c is ContentControl cc && cc.Content is Control inner && Find(inner, match) is Button x)
                return x;
            if (c is Decorator dec && dec.Child != null && Find(dec.Child, match) is Button y)
                return y;
            if (c is Panel p)
            {
                for (int i = 0; i < p.Children.Count; i++)
                {
                    if (Find(p.Children[i], match) is Button z)
                        return z;
                }
            }
            return null;
        }

        // saves the window as a picture in a light and a dark theme, when asked to
        internal static void Save(MainWindow w, string name)
        {
            string? folder = System.Environment.GetEnvironmentVariable("RETROSCHEMATIC_PANEL_PNG");
            if (string.IsNullOrEmpty(folder))
                return;
            Controls.SchematicCanvas canvas = w.FindControl<Controls.SchematicCanvas>("Canvas")!;
            canvas.TracePulse = false;
            string[] themes = { "Light", "Dark" };
            for (int i = 0; i < themes.Length; i++)
            {
                // CaptureRenderedFrame renders the frame itself. Pumping the dispatcher here first
                // (RunJobs) ran a render tick that sometimes never came back (see docs/BUGS.md B1).
                ThemeManager.Instance.Apply(themes[i], persist: false);
                using Avalonia.Media.Imaging.WriteableBitmap? frame = w.CaptureRenderedFrame();
                frame?.Save(Path.Combine(folder, name + "-" + themes[i].ToLowerInvariant() + ".png"), Avalonia.Media.Imaging.PngBitmapEncoderOptions.Default);
            }
            ThemeManager.Instance.Apply("Light", persist: false);
            canvas.TracePulse = true;
        }
    }
}
