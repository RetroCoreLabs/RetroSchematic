//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using Avalonia.Headless;
using Avalonia.Headless.NUnit;
using NUnit.Framework;
using RetroFrame.Avalonia.Themes;
using RetroSchematic.Desktop;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// Every colour the drawing parts look up exists in every built-in theme (UI guide section 9:
    /// a missing key is drawn in magenta, never in a colour that looks right).
    /// </summary>
    [TestFixture]
    public class ThemeColourTests
    {
        private static readonly string Sheet1002 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1002-registers.rsc");

        [AvaloniaTest]
        public void EveryThemeHasEveryColourTheViewsDrawWith()
        {
            MainWindow w = new() { Width = 1400, Height = 900 };
            w.Show();
            w.OpenSheet(Sheet1002);
            string[] views = { MainWindow.ViewDrawing, MainWindow.ViewOriginal, MainWindow.ViewFront };
            IReadOnlyList<ThemeDefinition> themes = ThemeManager.Instance.Themes;
            Assert.That(themes.Count, Is.GreaterThan(1));
            List<string> faults = new();
            for (int t = 0; t < themes.Count; t++)
            {
                ThemeManager.Instance.Apply(themes[t].Id, persist: false);
                ThemeBrushes.Clear();
                for (int v = 0; v < views.Length; v++)
                {
                    w.ShowView(views[v]);
                    Avalonia.Threading.Dispatcher.UIThread.RunJobs();
                    using (w.CaptureRenderedFrame())
                    {
                    }
                }
                Assert.That(ThemeBrushes.UsedKeys(), Has.Count.GreaterThan(5), "the views drew: " + themes[t].Id);
                List<string> missing = ThemeBrushes.MissingKeys();
                for (int k = 0; k < missing.Count; k++)
                    faults.Add(themes[t].Id + ": " + missing[k]);
            }
            ThemeManager.Instance.Apply("Light", persist: false);
            w.Close();
            Assert.That(faults, Is.Empty, "theme colours missing (drawn in magenta)");
        }
    }
}
