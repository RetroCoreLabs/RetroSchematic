//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System.IO;
using Avalonia;
using Avalonia.Controls.ApplicationLifetimes;
using Avalonia.Markup.Xaml;
using RetroSchematic.Desktop.Themes;
using RetroSchematic.Model;

namespace RetroSchematic.Desktop
{
    /// <summary>
    /// The application: loads the styles, sets up the theme, opens the main window.
    /// </summary>
    public partial class App : Application
    {
        /// <inheritdoc/>
        public override void Initialize()
        {
            AvaloniaXamlLoader.Load(this);
        }

        /// <inheritdoc/>
        public override void OnFrameworkInitializationCompleted()
        {
            // brushes first, so the first frame already has the right colours
            ThemeManager.Instance.Initialize(this);

            if (ApplicationLifetime is IClassicDesktopStyleApplicationLifetime desktop)
            {
                MainWindow window = new();
                // a sheet named on the command line, else the one open last time
                string? path = desktop.Args != null && desktop.Args.Length > 0 ? desktop.Args[0] : UiSettings.Instance.LastSheet;
                // a file that cannot be read any more is reported in the status bar, so the
                // program still starts
                if (!string.IsNullOrEmpty(path) && File.Exists(path))
                    window.TryOpen(path);
                desktop.MainWindow = window;
                // the MCP server is part of this program: it serves on 127.0.0.1:mcp.port while
                // the window is open; a port already taken is said in the status bar (no other
                // port is tried). The headless tests start it themselves on a free port.
                window.StartMcp(ToolSettings.Current.McpPort);
            }
            base.OnFrameworkInitializationCompleted();
        }
    }
}
