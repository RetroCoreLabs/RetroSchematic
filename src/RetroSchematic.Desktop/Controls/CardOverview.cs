//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Desktop.Controls
{
    /// <summary>
    /// The words of the card overview: the card's title, its board, and one row for each of its
    /// pages with the count of chips and parts and the original page it was read from. One copy
    /// for the desktop window's Overview view and the web page's Overview panel.
    /// </summary>
    public static class CardOverview
    {
        /// <summary>
        /// The overview's first line: the card's id and title.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <returns>
        /// The line.
        /// </returns>
        public static string Title(Netlist n) => n.Sheet.Id + "  " + n.Sheet.Title;

        /// <summary>
        /// The line about the board, when the card names its board or its part number.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <returns>
        /// The line, or null when the card says neither.
        /// </returns>
        public static string? BoardLine(Netlist n)
        {
            if (n.Board?.Title == null && n.Board?.PartNumber == null)
                return null;
            return "Board: " + (n.Board!.Title ?? "") + (n.Board.PartNumber == null ? "" : "  (part " + n.Board.PartNumber + ")");
        }

        /// <summary>
        /// The heading over the page list: the count of pages, or that the sheet has none.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <param name="noPagesHint">
        /// What to add when the sheet has no pages list: where in the program one is made.
        /// </param>
        /// <returns>
        /// The heading.
        /// </returns>
        public static string PagesHeading(Netlist n, string noPagesHint)
            => CardPages.HasPages(n)
                ? "Pages (" + n.Pages!.Count.ToString(CultureInfo.InvariantCulture) + ")"
                : "Pages: this sheet has no pages list" + noPagesHint;

        /// <summary>
        /// The rows of the page list: each card page, and under a split page the drawn pages it
        /// became.
        /// </summary>
        /// <param name="n">
        /// The card.
        /// </param>
        /// <returns>
        /// The rows, in the order they are listed; empty for a sheet without a pages list.
        /// </returns>
        public static List<CardOverviewRow> Pages(Netlist n)
        {
            List<CardOverviewRow> rows = new();
            if (n.Pages == null)
                return rows;
            PageSet set = PageSet.Of(n);
            Dictionary<string, string> partPages = CardPages.PartPages(n);
            for (int p = 0; p < n.Pages.Count; p++)
            {
                CardPage page = n.Pages[p];
                int chips = 0, parts = 0;
                for (int i = 0; i < n.Parts.Count; i++)
                {
                    if (partPages[n.Parts[i].Ref] != page.Id)
                        continue;
                    parts++;
                    if (!PassiveParts.IsPassive(n.Parts[i].Type))
                        chips++;
                }
                string line = page.Id + ".  " + (page.Title ?? "(no title)");
                if (page.SheetNumber != null)
                    line += "   sheet " + page.SheetNumber;
                line += "   " + chips.ToString(CultureInfo.InvariantCulture) + " chips, " + parts.ToString(CultureInfo.InvariantCulture) + " parts";
                if (page.Source != null && n.Sources != null && page.Source <= n.Sources.Count)
                    line += "   read from " + BoardPanel.PageTitle(n.Sources[page.Source.Value - 1], page.Source.Value - 1);
                rows.Add(new CardOverviewRow(line, page.Id, Math.Max(0, set.FirstOfCardPage(page.Id)), false));
                // a split page: its drawn pages under it
                for (int d = 0; d < set.Pages.Count; d++)
                {
                    if (set.Pages[d].CardPage != page.Id || set.Pages[d].Id == page.Id)
                        continue;
                    rows.Add(new CardOverviewRow("      drawn page " + set.Pages[d].Id + ": " + set.Pages[d].Parts.Count.ToString(CultureInfo.InvariantCulture) + " parts", set.Pages[d].Id, d, true));
                }
            }
            return rows;
        }
    }
}
