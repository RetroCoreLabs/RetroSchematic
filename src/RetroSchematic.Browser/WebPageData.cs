//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
// RetroSchematic - viewer for Norsk Data circuit diagrams
//

using System;
using System.Net.Http;
using System.Threading.Tasks;

namespace RetroSchematic.Browser
{
    /// <summary>
    /// The page's data in a browser: files come from <c>data/</c> beside the page on the web
    /// server, are kept in the page's in-memory files, and a download goes to the browser.
    /// </summary>
    internal sealed class WebPageData : IPageData
    {
        private readonly HttpClient _http = new();

        /// <summary>
        /// The folder in the page's in-memory files.
        /// </summary>
        public string Root => "/data";

        /// <summary>
        /// The query of the page's address.
        /// </summary>
        public string Query => Program.Query;

        /// <summary>
        /// Fetches one file from <c>data/</c> on the web server. Each part of the name is escaped
        /// on its own, so a space or a # in a file name does not cut the address short.
        /// </summary>
        /// <param name="relative">
        /// The file's name under <c>data/</c>.
        /// </param>
        /// <returns>
        /// The file's bytes.
        /// </returns>
        public Task<byte[]> FetchAsync(string relative)
        {
            string[] parts = relative.Split('/');
            for (int i = 0; i < parts.Length; i++)
                parts[i] = Uri.EscapeDataString(parts[i]);
            return _http.GetByteArrayAsync(Program.BaseUrl + "data/" + string.Join('/', parts));
        }

        /// <summary>
        /// Fetches a file from another web site by its full address.
        /// </summary>
        /// <param name="address">
        /// The file's full web address.
        /// </param>
        /// <returns>
        /// The file's bytes.
        /// </returns>
        public Task<byte[]> FetchWebAsync(string address) => _http.GetByteArrayAsync(address);

        /// <summary>
        /// Hands a text file to the browser as a download.
        /// </summary>
        /// <param name="name">
        /// The file name to save under.
        /// </param>
        /// <param name="text">
        /// The file's text.
        /// </param>
        public void Download(string name, string text) => BrowserFiles.Download(name, text);

        /// <summary>
        /// Hands a picture to the browser as a download.
        /// </summary>
        /// <param name="name">
        /// The file name to save under.
        /// </param>
        /// <param name="bytes">
        /// The picture file's bytes.
        /// </param>
        public void Download(string name, byte[] bytes) => BrowserFiles.DownloadBytes(name, System.Convert.ToBase64String(bytes));

        /// <inheritdoc/>
        public string? Kept(string name) => BrowserFiles.Kept(name);

        /// <inheritdoc/>
        public string? Keep(string name, string text)
        {
            string problem = BrowserFiles.Keep(name, text);
            return problem.Length == 0 ? null : problem;
        }
    }
}
