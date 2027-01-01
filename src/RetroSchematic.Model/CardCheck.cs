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
    /// in the sources list, every conflict keeps at least one side, a CPU card has no IOX
    /// addresses of its own and a device card starts no bus cycles.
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
            {
                Url(c.PhotoLinks[i].Url, "card.photoLinks[" + i + "]");
                // its place in the ND PCB catalogue, when given, is a folder and a file name: the
                // address the picture is fetched from is built from it
                string? problem = c.PhotoLinks[i].CatalogueFile == null ? null : PcbCatalogue.CatalogueFileProblem(c.PhotoLinks[i].CatalogueFile);
                if (problem != null)
                    throw new NetlistException("card.photoLinks[" + i + "]: " + problem + ".");
            }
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
            for (int i = 0; io.Drives != null && i < io.Drives.Count; i++)
                Need(io.Drives[i].Signal, "io.drives[" + i + "]", "signal");
            for (int i = 0; io.Cycles != null && i < io.Cycles.Count; i++)
                Need(io.Cycles[i].Name, "io.cycles[" + i + "]", "name");
            for (int i = 0; io.BuiltIn != null && i < io.BuiltIn.Count; i++)
                Need(io.BuiltIn[i].Name, "io.builtIn[" + i + "]", "name");
            // a CPU issues IOX; it answers none at addresses of its own (owner, 2026-11-30)
            if (io.Role == CardRole.Cpu)
            {
                if ((io.Addresses?.Count ?? 0) > 0)
                    throw new NetlistException("io: a card with role cpu issues IOX and answers at no address of its own; a device on the CPU board goes in io.builtIn.");
                // a register on a CPU card belongs to a device built onto it: its note names it
                for (int i = 0; io.Registers != null && i < io.Registers.Count; i++)
                {
                    if (!NamesBuiltIn(io.Registers[i].Note, io))
                        throw new NetlistException("io.registers[" + i + "]: on a card with role cpu a register belongs to a device in io.builtIn; its note starts with that device's name.");
                }
            }
            if (io.Role == CardRole.Device && ((io.Drives?.Count ?? 0) > 0 || (io.Cycles?.Count ?? 0) > 0))
                throw new NetlistException("io: a card with role device answers IOX; drives and cycles are for the card that issues them (role cpu).");
            // a backplane only carries the bus between slots: no IOX of its own (2026-11-30)
            if (io.Role == CardRole.Backplane && ((io.Addresses?.Count ?? 0) > 0 || (io.Registers?.Count ?? 0) > 0
                || (io.Drives?.Count ?? 0) > 0 || (io.Cycles?.Count ?? 0) > 0))
                throw new NetlistException("io: a card with role backplane carries the bus between slots; it has no addresses, registers, drives or cycles.");
            for (int i = 0; io.Emulators != null && i < io.Emulators.Count; i++)
                Need(io.Emulators[i].Emulator, "io.emulators[" + i + "]", "emulator");
        }

        // true when the text starts with the name of one of the card's built-in devices
        private static bool NamesBuiltIn(string? text, IoSection io)
        {
            for (int i = 0; text != null && io.BuiltIn != null && i < io.BuiltIn.Count; i++)
            {
                if (io.BuiltIn[i].Name.Length > 0 && text.StartsWith(io.BuiltIn[i].Name, StringComparison.Ordinal))
                    return true;
            }
            return false;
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
