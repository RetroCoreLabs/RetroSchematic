//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System.Runtime.InteropServices.JavaScript;

namespace RetroSchematic.Browser
{
    /// <summary>
    /// What the page asks the web browser itself to do with a file.
    /// </summary>
    /// <remarks>
    /// <para>
    /// A web page cannot write to the reader's disk and cannot write to the web server it came
    /// from. The one way out for a changed card is the browser's own download: the page hands the
    /// browser a name and the text, and the browser saves it where the reader's downloads go.
    /// The JavaScript side is the function <c>retroSchematicDownload</c> in <c>wwwroot/main.js</c>.
    /// </para>
    /// </remarks>
    internal static partial class BrowserFiles
    {
        /// <summary>
        /// Hands a text file to the browser as a download.
        /// </summary>
        /// <param name="name">
        /// The file name the browser offers, such as <c>1050-sync-modem-buffer.rsc</c>.
        /// </param>
        /// <param name="text">
        /// The whole text of the file.
        /// </param>
        [JSImport("globalThis.retroSchematicDownload")]
        internal static partial void Download(string name, string text);

        /// <summary>
        /// Hands a file that is not text (a PNG picture) to the browser as a download. The bytes
        /// cross to the browser as base64 text; the JavaScript side
        /// (<c>retroSchematicDownloadBytes</c> in <c>wwwroot/main.js</c>) turns them back.
        /// </summary>
        /// <param name="name">
        /// The file name the browser offers.
        /// </param>
        /// <param name="base64">
        /// The file's bytes as base64 text.
        /// </param>
        [JSImport("globalThis.retroSchematicDownloadBytes")]
        internal static partial void DownloadBytes(string name, string base64);

        /// <summary>
        /// Reads a text the browser kept for this site (its local storage).
        /// </summary>
        /// <param name="name">
        /// The name it was kept under.
        /// </param>
        /// <returns>
        /// The text, or null when nothing is kept under that name.
        /// </returns>
        [JSImport("globalThis.retroSchematicKept")]
        internal static partial string? Kept(string name);

        /// <summary>
        /// Hands a text to the browser to keep for this site (its local storage).
        /// </summary>
        /// <param name="name">
        /// The name to keep it under.
        /// </param>
        /// <param name="text">
        /// The text.
        /// </param>
        /// <returns>
        /// Empty when kept, else the browser's own words for why not (storage turned off or full).
        /// </returns>
        [JSImport("globalThis.retroSchematicKeep")]
        internal static partial string Keep(string name, string text);
    }
}
