//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System.Collections.Generic;
using System.IO;
using System.Threading.Tasks;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Controls.ApplicationLifetimes;
using Avalonia.Markup.Xaml;
using RetroFrame.Avalonia.Themes;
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
            // The tests choose their own settings folder before the app starts (TestAppBuilder); then no folder of
            // the user's is made, copied or read.
            bool ownFolders = UiSettings.DirectoryOverride == null;
            if (ownFolders && ApplicationLifetime is IClassicDesktopStyleApplicationLifetime asking && AppFiles.HomeMissing)
            {
                // The data root was moved to a place that is not there now (a drive unplugged; UI style guide section
                // 17). Nothing may be read from it yet, so the question is painted in the default theme, and the
                // program waits for the answer instead of closing for want of a window.
                ThemeManager.Instance.Initialize(this, null, null);
                asking.ShutdownMode = ShutdownMode.OnExplicitShutdown;
                _ = StartWhenHomeIsFoundAsync(asking);
            }
            else
            {
                Start(ApplicationLifetime as IClassicDesktopStyleApplicationLifetime, ownFolders, showNow: false);
            }

            base.OnFrameworkInitializationCompleted();
        }

        // Asks where the missing data root is; quits when the user chooses to, otherwise starts as normal.
        private async Task StartWhenHomeIsFoundAsync(IClassicDesktopStyleApplicationLifetime desktop)
        {
            RetroFrame.Storage.AppFolders folders = RetroFrame.Storage.AppFolders.For("RetroSchematic");
            if (!await RetroFrame.Avalonia.Controls.HomeFolderCheck.ResolveMissingHomeAsync(folders))
            {
                desktop.Shutdown();
                return;
            }

            AppFiles.Prepare(folders);
            // back to Avalonia's normal rule: the program ends when its last window closes
            desktop.ShutdownMode = ShutdownMode.OnLastWindowClose;
            Start(desktop, ownFolders: true, showNow: true);
        }

        // Sets up the folders, the user's themes and the theme, then makes and shows the main window.
        private void Start(IClassicDesktopStyleApplicationLifetime? desktop, bool ownFolders, bool showNow)
        {
            // the user's own themes and drawing colours come from the data root's Themes folder, read before the
            // theme manager applies the saved choice (which may be one of them)
            IReadOnlyList<string> skipped = System.Array.Empty<string>();
            if (ownFolders)
                skipped = ThemeManager.Instance.LoadUserThemes(AppFiles.Folders.Themes);

            // RetroFrame's theme manager with the saved choice, then the drawing colours, before any window is
            // made, so the first frame already has the right colours. An older single theme id ("Dark") is
            // understood by the theme manager.
            ThemeManager.Instance.Initialize(this, UiSettings.Instance.Theme, SaveTheme);
            DrawingColours.Register();

            if (desktop != null)
            {
                MainWindow window = new();
                // a theme file that could not be read is named in the error strip; the others still load
                if (skipped.Count > 0)
                    window.Frame.ErrorMessage = "Themes not read: " + string.Join("; ", skipped);
                RetroFrame.Storage.CopyResult[] copied = ownFolders ? AppFiles.TakeCopied() : System.Array.Empty<RetroFrame.Storage.CopyResult>();
                if (copied.Length > 0)
                    window.TellCopiedSettings(copied);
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
                if (showNow)
                    window.Show();
            }
        }

        // the theme picker applies and saves at once (UI style guide section 4)
        private static void SaveTheme(string choice)
        {
            UiSettings.Instance.Theme = choice;
            UiSettings.Instance.Save();
        }
    }
}
