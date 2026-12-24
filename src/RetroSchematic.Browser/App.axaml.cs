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
        public override void Initialize()
        {
            AvaloniaXamlLoader.Load(this);
        }

        /// <summary>
        /// Sets up the theme and the drawing colours, then makes the one view.
        /// </summary>
        public override void OnFrameworkInitializationCompleted()
        {
            // no saved choice and nothing to save to: the page follows the browser's light or dark
            // setting, as the desktop program's first run follows Windows
            ThemeManager.Instance.Initialize(this, null, null);
            DrawingColours.Register();

            if (ApplicationLifetime is ISingleViewApplicationLifetime single)
                single.MainView = new MainView(new WebPageData());

            base.OnFrameworkInitializationCompleted();
        }
    }
}
