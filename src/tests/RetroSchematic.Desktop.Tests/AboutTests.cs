//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using Avalonia.Headless.NUnit;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Desktop.Tests
{
    /// <summary>
    /// Help > About opens Settings at About, which shows which build is running, from the build stamp.
    /// </summary>
    [TestFixture]
    public class AboutTests
    {
        /// <summary>
        /// About is the section shown, and it names the version, the commit line and the build date.
        /// </summary>
        [AvaloniaTest]
        public void HelpAbout_OpensSettingsAtAbout_WithTheBuildFacts()
        {
            MainWindow w = new();
            w.Show();
            RetroFrame.Avalonia.Controls.SettingsTab tab = w.ShowAbout();
            Assert.That(w.PageTabStrip.SelectedKey, Is.EqualTo("settings"));
            Assert.That(tab.SelectedSection, Is.EqualTo(RetroFrame.Avalonia.Controls.SettingsTab.AboutTitle));
            Assert.That(tab.About, Does.Contain("Version " + BuildIdentity.Version));
            Assert.That(tab.About, Does.Contain(BuildIdentity.CommitLine()));
            Assert.That(tab.About, Does.Contain(BuildIdentity.BuildDate));
            w.Close();
        }
    }
}
