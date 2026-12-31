//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.IO;
using Avalonia.Controls;
using Avalonia.Headless.NUnit;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Desktop.Tests
{
    /// <summary>
    /// The machine bus in the window: the title bar, the new-sheet choice and the Settings row.
    /// </summary>
    [TestFixture]
    public class MachineBusWindowTests
    {
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1050-sync-modem-buffer.rsc");

        [AvaloniaTest]
        public void TheTitleBar_SaysTheBus()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet2A50);
            Assert.That(w.Title, Does.Contain("(NORD-10)"));
            w.Close();
        }

        [AvaloniaTest]
        public void ANewSheet_TakesItsBus_AndAnUnknownOneWarns()
        {
            MainWindow w = new();
            w.Show();
            w.NewSheet(MachineBus.Nd100);
            Assert.That(w.Session!.Bus, Is.EqualTo(MachineBus.Nd100));
            Assert.That(w.Title, Does.Contain("(ND-100)"));
            w.NewSheet(MachineBus.Nd500);
            Assert.That(w.Session!.Bus, Is.EqualTo(MachineBus.Nd500));
            Assert.That(w.Title, Does.Contain("(ND-500)"));
            w.NewSheet();
            Assert.That(w.Title, Does.Contain("(unknown bus)"));
            Assert.That(w.FindControl<TextBlock>("StatusText")!.Text, Does.Contain("does not say which machine bus"));
            w.Close();
        }

        [AvaloniaTest]
        public void TheSettingsWindow_ShowsAndChangesTheSheetsBus()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet2A50);
            SettingsPage s = w.OpenSettings();
            Assert.That(s.SheetControls["bus"].SelectedItem, Is.EqualTo("NORD-10"));
            s.SheetControls["bus"].SelectedIndex = 1;
            s.ApplyChoices();
            s.Close();
            Assert.That(w.Session!.Bus, Is.EqualTo(MachineBus.Nd100));
            Assert.That(w.Session.Editor.Modified, Is.True);
            Assert.That(w.Title, Does.Contain("(ND-100)"));
            w.Close();
        }

        [AvaloniaTest]
        public void TheSettingsWindow_OffersNd500()
        {
            MainWindow w = new();
            w.Show();
            w.OpenSheet(Sheet2A50);
            SettingsPage s = w.OpenSettings();
            ComboBox bus = s.SheetControls["bus"];
            bus.SelectedItem = "ND-500";
            Assert.That(bus.SelectedIndex, Is.GreaterThanOrEqualTo(0), "ND-500 is one of the choices");
            s.ApplyChoices();
            s.Close();
            Assert.That(w.Session!.Bus, Is.EqualTo(MachineBus.Nd500));
            Assert.That(w.Title, Does.Contain("(ND-500)"));
            w.Close();
        }

        [AvaloniaTest]
        public void TheNewSheetMenu_HasAnNd500Card()
        {
            MainWindow w = new();
            w.Show();
            MenuItem item = w.FindControl<MenuItem>("UiFileNewSheetNd500Card")!;
            Assert.That(item.Header, Is.EqualTo("ND-500 card"));
            item.RaiseEvent(new Avalonia.Interactivity.RoutedEventArgs(MenuItem.ClickEvent));
            Assert.That(w.Session!.Bus, Is.EqualTo(MachineBus.Nd500));
            w.Close();
        }
    }
}
