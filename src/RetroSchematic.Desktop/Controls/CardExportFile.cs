//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// One file an export made: its extension and its text.
    /// </summary>
    public sealed class CardExportFile
    {
        /// <summary>
        /// Makes the file.
        /// </summary>
        /// <param name="extension">
        /// The extension with its dot, such as <c>.net</c>.
        /// </param>
        /// <param name="text">
        /// The whole text.
        /// </param>
        public CardExportFile(string extension, string text)
        {
            Extension = extension;
            Text = text;
        }

        /// <summary>
        /// Gets the extension with its dot.
        /// </summary>
        public string Extension { get; }

        /// <summary>
        /// Gets the whole text of the file.
        /// </summary>
        public string Text { get; }
    }
}
