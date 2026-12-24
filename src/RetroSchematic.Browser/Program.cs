//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System.Threading.Tasks;
using Avalonia;
using Avalonia.Browser;

namespace RetroSchematic.Browser
{
    /// <summary>
    /// Start-up of the web page: the browser loads .NET, then calls <see cref="Main"/>.
    /// </summary>
    internal static class Program
    {
        /// <summary>
        /// The address of the folder the page was loaded from, ending in a slash; the data files
        /// are fetched from <c>data/</c> under it.
        /// </summary>
        public static string BaseUrl { get; private set; } = "";

        /// <summary>
        /// The part of the page's address from the question mark on (<c>?card=...&amp;show=...</c>), or
        /// empty: which card to open at the start, read by <see cref="MainView"/>.
        /// </summary>
        public static string Query { get; private set; } = "";

        /// <summary>
        /// Starts Avalonia inside the page element with the id <c>out</c>.
        /// </summary>
        /// <param name="args">
        /// Two values from wwwroot/main.js: the page's base address, and the part of the address
        /// after the question mark.
        /// </param>
        /// <returns>
        /// A task that ends when the start-up is done.
        /// </returns>
        private static Task Main(string[] args)
        {
            BaseUrl = args.Length > 0 ? args[0] : "";
            Query = args.Length > 1 ? args[1] : "";
            return BuildAvaloniaApp().WithInterFont().StartBrowserAppAsync("out");
        }

        /// <summary>
        /// The Avalonia set-up.
        /// </summary>
        /// <returns>
        /// The Avalonia application set up for this page.
        /// </returns>
        public static AppBuilder BuildAvaloniaApp() => AppBuilder.Configure<App>();
    }
}
