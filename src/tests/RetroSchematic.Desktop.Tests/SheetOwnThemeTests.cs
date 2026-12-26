//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using System.Text;
using Avalonia.Controls;
using Avalonia.Headless.NUnit;
using Avalonia.Threading;
using NUnit.Framework;
using RetroFrame.Avalonia.Themes;
using RetroSchematic.Desktop.Themes;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Tests
{
    /// <summary>
    /// A sheet's own theme (Settings, the This sheet column). The list there offers every theme of the window, and
    /// every one of them must work: until 2026-12-26 only the eight with a row in <see cref="SchematicTheme"/> did,
    /// and the others (Retro Dark, Workbench Blue and so on) were dropped without a word. The themes are read from
    /// RetroFrame when the test runs, so one added there later is tested too.
    /// </summary>
    [TestFixture]
    public class SheetOwnThemeTests
    {
        private static readonly string Sheet3207 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3207-scsi-floppy.rsc");
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1050-sync-modem-buffer.rsc");

        private string? _savedTheme;

        [SetUp]
        public void StartInLight()
        {
            _savedTheme = UiSettings.Instance.Theme;
            ThemeManager.Instance.Apply("Light", persist: false);
            // as the program keeps it: the whole choice in one line, not one theme id
            UiSettings.Instance.Theme = ThemeManager.Instance.SavedChoice;
        }

        [TearDown]
        public void PutTheThemeBack()
        {
            UiSettings.Instance.Theme = _savedTheme;
            ThemeManager.Instance.SetTheme(ThemeManager.DefaultDarkThemeId, persist: false);
            ThemeManager.Instance.Apply("Light", persist: false);
        }

        [AvaloniaTest]
        public void EveryThemeInTheThisSheetList_IsShownAndDrawn_AndUseDefaultGoesBack()
        {
            MainWindow w = new() { Width = 1400, Height = 900 };
            w.Show();
            w.OpenSheet(Sheet2A50);
            string drawing = w.PageTabStrip.SelectedKey!;
            SettingsPage s = w.OpenSettings();
            string settings = w.PageTabStrip.SelectedKey!;
            ComboBox list = s.SheetControls["theme"];
            IReadOnlyList<ThemeDefinition> themes = ThemeManager.Instance.Themes;
            Assert.That(list.ItemCount, Is.EqualTo(themes.Count + 1), "Use default, and every theme");
            StringBuilder problems = new();
            for (int i = 0; i < themes.Count; i++)
            {
                ThemeDefinition theme = themes[i];
                list.SelectedIndex = i + 1;
                s.ApplyChoices();
                Dispatcher.UIThread.RunJobs();
                if (ThemeManager.Instance.ActiveThemeId != theme.Id)
                {
                    problems.AppendLine(theme.DisplayName + ": the window still shows " + ThemeManager.Instance.ActiveThemeId);
                    continue;
                }

                // the drawing itself, in the drawing colours of the theme's kind
                w.PageTabStrip.Show(drawing);
                Dispatcher.UIThread.RunJobs();
                string row = ThemeManager.KindOf(theme) switch
                {
                    AppColourKind.Light => "Light",
                    AppColourKind.Dark => "Dark",
                    _ => "HighContrast",
                };
                MainWindowTests.Counts drawn = MainWindowTests.Count(w, SchematicTheme.Find(row)!);
                if (drawn.Paper <= 10000 || drawn.Ink == 0)
                    problems.AppendLine(theme.DisplayName + ": paper " + drawn.Paper + " and ink " + drawn.Ink + " pixels in the " + row + " drawing colours");
                w.PageTabStrip.Show(settings);
            }
            Assert.That(problems.ToString(), Is.Empty);

            list.SelectedIndex = 0;
            s.ApplyChoices();
            Assert.That(ThemeManager.Instance.ActiveThemeId, Is.EqualTo("Light"), "Use default: the program's own theme is back");
            Assert.That(UiSettings.Instance.Theme, Is.EqualTo(ThemeManager.Instance.SavedChoice), "the program's choice was never changed");
            w.Close();
        }

        [AvaloniaTest]
        public void OpeningASheetWithoutItsOwnTheme_GoesBackToTheProgramsTheme()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet2A50);
            w.Session!.SetSheetDisplay(new RetroSchematic.Model.SheetDisplay { Theme = "WorkbenchBlue" });
            w.ApplyDisplay();
            Assert.That(ThemeManager.Instance.ActiveThemeId, Is.EqualTo("WorkbenchBlue"));

            // a theme name nobody has: the default applies, as for every value that cannot be read
            w.Session.SetSheetDisplay(new RetroSchematic.Model.SheetDisplay { Theme = "NoSuch" });
            w.ApplyDisplay();
            Assert.That(ThemeManager.Instance.ActiveThemeId, Is.EqualTo("Light"));

            w.Session.SetSheetDisplay(new RetroSchematic.Model.SheetDisplay { Theme = "WorkbenchBlue" });
            w.ApplyDisplay();
            w.OpenSheet(Sheet3207);
            Assert.That(ThemeManager.Instance.ActiveThemeId, Is.EqualTo("Light"), "the other sheet has no theme of its own");
            Assert.That(ThemeManager.Instance.SavedChoice, Is.EqualTo(UiSettings.Instance.Theme), "and nothing of the sheet's theme is left in the choice");
            w.Close();
        }
    }
}
