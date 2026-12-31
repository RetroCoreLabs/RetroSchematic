//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System.Threading.Tasks;

namespace RetroSchematic.Browser
{
    /// <summary>
    /// Everything the page gets from, and hands to, the place it runs in: the data files, the
    /// folder to keep them in, the page address's query, and a file handed out as a download.
    /// </summary>
    /// <remarks>
    /// <para>
    /// In a browser this is <c>WebPageData</c> (the web server and the browser's download). The
    /// tests of the page give it the repository's own files instead, so the page's code runs
    /// there unchanged, without a web server and without a browser.
    /// </para>
    /// </remarks>
    internal interface IPageData
    {
        /// <summary>
        /// The folder the fetched files are kept in, with forward slashes and no slash at the
        /// end. The files under it have the same layout as <c>data/</c> on the web server.
        /// </summary>
        string Root { get; }

        /// <summary>
        /// The query of the page's address (<c>?card=...</c>), or empty.
        /// </summary>
        string Query { get; }

        /// <summary>
        /// Fetches one data file.
        /// </summary>
        /// <param name="relative">
        /// The file's name under <c>data/</c>, with forward slashes.
        /// </param>
        /// <returns>
        /// The file's bytes.
        /// </returns>
        Task<byte[]> FetchAsync(string relative);

        /// <summary>
        /// Fetches a file from another web site by its full address: a board photo that this
        /// page does not carry, from the ND PCB catalogue's site. The other site must allow this
        /// page to read it; when it does not, the fetch fails and the page says so.
        /// </summary>
        /// <param name="address">
        /// The file's full web address.
        /// </param>
        /// <returns>
        /// The file's bytes.
        /// </returns>
        Task<byte[]> FetchWebAsync(string address);

        /// <summary>
        /// Hands a text file to the person as a download.
        /// </summary>
        /// <param name="name">
        /// The file name to save under.
        /// </param>
        /// <param name="text">
        /// The file's text.
        /// </param>
        void Download(string name, string text);

        /// <summary>
        /// Hands a picture to the browser as a download.
        /// </summary>
        /// <param name="name">
        /// The file name to save under.
        /// </param>
        /// <param name="bytes">
        /// The picture file's bytes.
        /// </param>
        void Download(string name, byte[] bytes);

        /// <summary>
        /// Gives a text kept on this computer at an earlier visit.
        /// </summary>
        /// <param name="name">
        /// The name it was kept under.
        /// </param>
        /// <returns>
        /// The text, or null when nothing is kept under that name.
        /// </returns>
        string? Kept(string name);

        /// <summary>
        /// Keeps a short text on this computer for the next visit (the settings).
        /// </summary>
        /// <param name="name">
        /// The name to keep it under.
        /// </param>
        /// <param name="text">
        /// The text.
        /// </param>
        /// <returns>
        /// Null when kept, else why it could not be kept.
        /// </returns>
        string? Keep(string name, string text);
    }
}
