//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;

namespace RetroSchematic.Model
{
    /// <summary>
    /// The reader's checks of the card and I/O sections (docs/FORMAT.md, "Card library
    /// facts"): every named page, link and I/O entry has its key field, a page's source place is
    /// in the sources list, and every conflict keeps at least one side.
    /// </summary>
    public static class CardCheck
    {
        /// <summary>
        /// Checks the card and I/O sections of a sheet.
        /// </summary>
        /// <param name="n">
        /// The sheet just read.
        /// </param>
        /// <exception cref="NetlistException">
        /// A rule is broken; the message says where.
        /// </exception>
        public static void Check(Netlist n)
        {
            CardSection? c = n.Card;
            int sources = n.Sources?.Count ?? 0;
            for (int i = 0; c?.OriginalPages != null && i < c.OriginalPages.Count; i++)
            {
                CardOriginalPage p = c.OriginalPages[i];
                string where = "card.originalPages[" + i + "]";
                Need(p.Document, where, "document");
                if (p.PdfPage != null && p.PdfPage < 1)
                    throw new NetlistException(where + ": pdfPage starts at 1.");
                if (p.Source != null && (p.Source < 1 || p.Source > sources))
                    throw new NetlistException(where + ": source " + p.Source + " is not a place in the sources list (it has " + sources + ").");
            }
            for (int i = 0; c?.PhotoLinks != null && i < c.PhotoLinks.Count; i++)
                Url(c.PhotoLinks[i].Url, "card.photoLinks[" + i + "]");
            for (int i = 0; c?.Links != null && i < c.Links.Count; i++)
                Url(c.Links[i].Url, "card.links[" + i + "]");

            IoSection? io = n.Io;
            if (io == null)
                return;
            for (int i = 0; io.Addresses != null && i < io.Addresses.Count; i++)
                Need(io.Addresses[i].Range, "io.addresses[" + i + "]", "range");
            for (int i = 0; io.Registers != null && i < io.Registers.Count; i++)
                Need(io.Registers[i].Offset, "io.registers[" + i + "]", "offset");
            for (int i = 0; io.Bits != null && i < io.Bits.Count; i++)
            {
                Need(io.Bits[i].Register, "io.bits[" + i + "]", "register");
                Need(io.Bits[i].Bit, "io.bits[" + i + "]", "bit");
            }
            for (int i = 0; io.Facts != null && i < io.Facts.Count; i++)
                Need(io.Facts[i].Text, "io.facts[" + i + "]", "text");
            for (int i = 0; io.Conflicts != null && i < io.Conflicts.Count; i++)
            {
                Need(io.Conflicts[i].What, "io.conflicts[" + i + "]", "what");
                if (io.Conflicts[i].Sides.Count == 0)
                    throw new NetlistException("io.conflicts[" + i + "]: a conflict keeps what the sources say (sides is empty).");
            }
            for (int i = 0; io.Emulators != null && i < io.Emulators.Count; i++)
                Need(io.Emulators[i].Emulator, "io.emulators[" + i + "]", "emulator");
        }

        private static void Need(string? value, string where, string field)
        {
            if (string.IsNullOrWhiteSpace(value))
                throw new NetlistException(where + ": " + field + " is empty.");
        }

        private static void Url(string? url, string where)
        {
            if (string.IsNullOrWhiteSpace(url) || !(url.StartsWith("http://", StringComparison.OrdinalIgnoreCase) || url.StartsWith("https://", StringComparison.OrdinalIgnoreCase)))
                throw new NetlistException(where + ": the url must start with http:// or https://, not \"" + url + "\".");
        }
    }
}
