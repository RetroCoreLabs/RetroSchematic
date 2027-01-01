//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// The board photos a card links instead of carrying (<c>card.photoLinks</c>) that the program
    /// can show: those with a place in the ND PCB catalogue, fetched from the catalogue's web site.
    /// </summary>
    /// <remarks>
    /// A card without our drawing carries no photo files, only links. A link with
    /// <see cref="CardPhotoLink.CatalogueFile"/> names the picture in the catalogue, and the
    /// catalogue's site keeps it under that name (<see cref="PcbCatalogue.WebAddress"/>; the site's
    /// address is the setting <c>catalogue.webAddress</c>). A link without it is listed with the
    /// card's facts and cannot be shown.
    /// </remarks>
    public static class LinkedPhotos
    {
        /// <summary>
        /// The linked photos of one side of a card that can be shown, in the card's order.
        /// </summary>
        /// <param name="netlist">
        /// The card.
        /// </param>
        /// <param name="side">
        /// The side of the board.
        /// </param>
        /// <returns>
        /// The links of that side that have a place in the catalogue; empty when there is none.
        /// </returns>
        public static List<CardPhotoLink> Of(Netlist netlist, BoardSide side)
        {
            ArgumentNullException.ThrowIfNull(netlist);
            List<CardPhotoLink> list = new();
            List<CardPhotoLink>? links = netlist.Card?.PhotoLinks;
            for (int i = 0; links != null && i < links.Count; i++)
            {
                if (links[i].Side == side && links[i].CatalogueFile != null)
                    list.Add(links[i]);
            }
            return list;
        }

        /// <summary>
        /// The name of a linked photo in a picker: its caption, else its file name in the
        /// catalogue, and the variant when the caption does not say it.
        /// </summary>
        /// <param name="link">
        /// The link.
        /// </param>
        /// <returns>
        /// The text.
        /// </returns>
        public static string Title(CardPhotoLink link)
        {
            ArgumentNullException.ThrowIfNull(link);
            string file = link.CatalogueFile ?? link.Url;
            string t = link.Caption ?? file.Substring(file.LastIndexOf('/') + 1);
            if (link.Variant != null && link.Caption == null)
                t += " (" + link.Variant + ")";
            return t;
        }

        /// <summary>
        /// The web address a linked photo is fetched from.
        /// </summary>
        /// <param name="link">
        /// A link with a place in the catalogue.
        /// </param>
        /// <returns>
        /// The address on the catalogue's site.
        /// </returns>
        /// <exception cref="ArgumentException">
        /// The link has no place in the catalogue, or the place is not a folder and a file name.
        /// </exception>
        public static string Address(CardPhotoLink link)
        {
            ArgumentNullException.ThrowIfNull(link);
            if (link.CatalogueFile == null)
                throw new ArgumentException("The linked photo " + link.Url + " has no place in the ND PCB catalogue.", nameof(link));
            return PcbCatalogue.WebAddress(link.CatalogueFile);
        }
    }
}
