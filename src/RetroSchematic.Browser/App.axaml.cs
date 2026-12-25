//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using Avalonia;
using Avalonia.Controls.ApplicationLifetimes;
using Avalonia.Markup.Xaml;
using RetroFrame.Avalonia.Themes;
using RetroSchematic.Desktop.Themes;

namespace RetroSchematic.Browser
{
    /// <summary>
    /// The application of the web page. A browser shows one view and no separate windows, so the
    /// whole program is <see cref="MainView"/>.
    /// </summary>
    internal sealed partial class App : Application
    {
        /// <summary>
        /// Loads the styles of App.axaml.
        /// </summary>
        // the place the page runs in, made at start
        private static WebPageData? _data;

        // the theme picked in Settings > Appearance: kept with the other settings
        private static void SaveTheme(string choice)
        {
            UiSettings.Instance.Theme = choice;
            UiSettings.Instance.Save();
            if (_data != null)
                PageSettings.Keep(_data);
        }

        public override void Initialize()
        {
            AvaloniaXamlLoader.Load(this);
        }

        /// <summary>
        /// Sets up the theme and the drawing colours, then makes the one view.
        /// </summary>
        public override void OnFrameworkInitializationCompleted()
        {
            // the settings of earlier visits, kept by the browser, go back into the two files the
            // desktop program's settings are read from, before anything reads them
            _data = new WebPageData();
            string folder = _data.Root + "/settings";
            UiSettings.DirectoryOverride = folder;
            RetroSchematic.Model.ToolSettings.DirectoryOverride = folder;
            PageSettings.Restore(_data, folder);
            string? numbersProblem = RetroSchematic.Model.ToolSettings.LoadDefaultFile();

            // the saved theme choice; with none the page follows the browser's light or dark
            // setting, as the desktop program's first run follows Windows
            ThemeManager.Instance.Initialize(this, UiSettings.Instance.Theme, SaveTheme);
            DrawingColours.Register();

            if (ApplicationLifetime is ISingleViewApplicationLifetime single)
            {
                MainView view = new(_data);
                // a settings text that could not be read is named; the defaults are used
                string? problem = UiSettings.Instance.LoadProblem ?? numbersProblem;
                if (problem != null)
                    view.Status = problem;
                single.MainView = view;
            }

            base.OnFrameworkInitializationCompleted();
        }
    }
}
