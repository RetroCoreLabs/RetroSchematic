//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// One row of the card overview's page list (<see cref="CardOverview"/>): the words on its
    /// button and the drawn page the button shows.
    /// </summary>
    public sealed class CardOverviewRow
    {
        /// <summary>
        /// Makes the row.
        /// </summary>
        /// <param name="text">
        /// The words on the button.
        /// </param>
        /// <param name="pageId">
        /// The id of the page (a card page, or one of the drawn pages a split page became).
        /// </param>
        /// <param name="drawnPage">
        /// The drawn page the button shows, 0 = first.
        /// </param>
        /// <param name="part">
        /// True for a drawn page listed under the split card page it is a part of.
        /// </param>
        public CardOverviewRow(string text, string pageId, int drawnPage, bool part)
        {
            Text = text;
            PageId = pageId;
            DrawnPage = drawnPage;
            Part = part;
        }

        /// <summary>
        /// Gets the words on the button.
        /// </summary>
        public string Text { get; }

        /// <summary>
        /// Gets the id of the page.
        /// </summary>
        public string PageId { get; }

        /// <summary>
        /// Gets the drawn page the button shows, 0 = first.
        /// </summary>
        public int DrawnPage { get; }

        /// <summary>
        /// Gets a value indicating whether this is a drawn page under a split card page.
        /// </summary>
        public bool Part { get; }
    }
}
