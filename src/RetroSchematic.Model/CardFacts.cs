//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

namespace RetroSchematic.Model
{
    /// <summary>
    /// Whether a card has a thing: held in the file, only linked (a web address or a page
    /// named in a document), or not at all.
    /// </summary>
    public enum CardHas
    {
        /// <summary>
        /// Neither in the file nor linked.
        /// </summary>
        No,

        /// <summary>
        /// Named or linked, but not in the file.
        /// </summary>
        Linked,

        /// <summary>
        /// In the file (or beside a .rsc, as its linked files).
        /// </summary>
        InFile,
    }

    /// <summary>
    /// What a card file has, found from the file itself (docs/CARD-LIBRARY.md): photos of both
    /// sides, the original schematic pages, our own drawing, and an I/O description. Nothing of
    /// it is stored; it is worked out each time, so it cannot go stale.
    /// </summary>
    public sealed class CardFacts
    {
        /// <summary>
        /// A component-side photo.
        /// </summary>
        public CardHas ComponentPhoto { get; init; }

        /// <summary>
        /// A solder-side photo.
        /// </summary>
        public CardHas SolderPhoto { get; init; }

        /// <summary>
        /// The original schematic pages.
        /// </summary>
        public CardHas OriginalPages { get; init; }

        /// <summary>
        /// How many original pages the file holds (its <c>sources</c>).
        /// </summary>
        public int PagesInFile { get; init; }

        /// <summary>
        /// How many original pages are known, held or only named.
        /// </summary>
        public int PagesKnown { get; init; }

        /// <summary>
        /// True when the file has our drawing: at least one part, on the top level or in a block.
        /// </summary>
        public bool OurDrawing { get; init; }

        /// <summary>
        /// True when the file has an I/O section with at least one address, register, bit, DMA
        /// fact or other fact.
        /// </summary>
        public bool IoDescribed { get; init; }

        /// <summary>
        /// Works out what a card file has.
        /// </summary>
        /// <param name="n">
        /// The card file's content.
        /// </param>
        /// <returns>
        /// What it has.
        /// </returns>
        public static CardFacts Detect(Netlist n)
        {
            int inFile = n.Sources?.Count ?? 0;
            int named = n.Card?.OriginalPages?.Count ?? 0;
            // a named page that points at a held source is the same page, counted once
            int namedOnly = 0;
            for (int i = 0; i < named; i++)
            {
                if (n.Card!.OriginalPages![i].Source == null)
                    namedOnly++;
            }
            bool drawn = n.Parts.Count > 0;
            for (int i = 0; !drawn && n.Blocks != null && i < n.Blocks.Count; i++)
                drawn = n.Blocks[i].Parts.Count > 0;
            IoSection? io = n.Io;
            bool described = io != null && ((io.Addresses?.Count ?? 0) > 0 || (io.Registers?.Count ?? 0) > 0
                || (io.Bits?.Count ?? 0) > 0 || io.Dma != null || (io.Facts?.Count ?? 0) > 0);
            return new CardFacts
            {
                ComponentPhoto = Photo(n, BoardSide.Component),
                SolderPhoto = Photo(n, BoardSide.Solder),
                OriginalPages = inFile > 0 ? CardHas.InFile : namedOnly > 0 ? CardHas.Linked : CardHas.No,
                PagesInFile = inFile,
                PagesKnown = inFile + namedOnly,
                OurDrawing = drawn,
                IoDescribed = described,
            };
        }

        private static CardHas Photo(Netlist n, BoardSide side)
        {
            for (int i = 0; n.Photos != null && i < n.Photos.Count; i++)
            {
                if (n.Photos[i].Side == side)
                    return CardHas.InFile;
            }
            for (int i = 0; n.Card?.PhotoLinks != null && i < n.Card.PhotoLinks.Count; i++)
            {
                if (n.Card.PhotoLinks[i].Side == side)
                    return CardHas.Linked;
            }
            return CardHas.No;
        }
    }
}
