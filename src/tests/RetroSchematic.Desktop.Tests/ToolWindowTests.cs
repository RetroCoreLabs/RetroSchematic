//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using Avalonia.Headless.NUnit;
using NUnit.Framework;

namespace RetroSchematic.Desktop.Tests
{
    /// <summary>
    /// The tool windows (UI style guide section 5): one copy each, owned by the main window, opening at the size
    /// and place they had when last closed.
    /// </summary>
    [TestFixture]
    public class ToolWindowTests
    {
        /// <summary>
        /// The Card library opens once, belongs to the main window and keeps its size after closing.
        /// </summary>
        [AvaloniaTest]
        public void CardLibrary_OneCopy_Owned_AndKeepsItsSize()
        {
            MainWindow w = new();
            w.Show();
            CardLibraryWindow first = w.OpenCardLibrary();
            Assert.That(first.Owner, Is.SameAs(w), "a tool window belongs to the main window");
            Assert.That(w.OpenCardLibrary(), Is.SameAs(first), "a second open brings the same window forward");

            first.Width = 777;
            first.Height = 555;
            first.Close();
            Assert.That(MainWindow.ToolPlace("card-library").Width, Is.EqualTo(777).Within(1));

            CardLibraryWindow second = w.OpenCardLibrary();
            Assert.That(second, Is.Not.SameAs(first), "a closed window opens anew");
            Assert.That(second.Width, Is.EqualTo(777).Within(1), "it opens at the size it had");
            Assert.That(second.Height, Is.EqualTo(555).Within(1));
            second.Close();
            w.Close();
        }
    }
}
