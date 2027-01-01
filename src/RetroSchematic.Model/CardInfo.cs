//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;

namespace RetroSchematic.Model
{
    /// <summary>
    /// The card library facts of a sheet file (the optional "card" section, docs/FORMAT.md and
    /// docs/CARD-LIBRARY.md): which original schematic pages exist and where, links to board
    /// photos that are not packed in the file, and web pages about the card. The sheet file is
    /// the card file: a card with no drawing is the same file with only facts.
    /// </summary>
    /// <remarks>
    /// <para>
    /// What the file holds itself (packed photos, packed source pages, the drawing) is not
    /// written here: it is found from the file (<see cref="CardFacts.Detect"/>).
    /// </para>
    /// </remarks>
    public sealed class CardSection
    {
        /// <summary>
        /// The original schematic pages known for the card, in order, packed in the file or not.
        /// </summary>
        public List<CardOriginalPage>? OriginalPages { get; set; }

        /// <summary>
        /// Board photos that are not packed in the file, as web links (a card without our
        /// drawing carries its photos this way).
        /// </summary>
        public List<CardPhotoLink>? PhotoLinks { get; set; }

        /// <summary>
        /// Web pages about the card: the ND PCB catalogue page, manuals, datasheets.
        /// </summary>
        public List<CardLink>? Links { get; set; }

        /// <summary>
        /// Free text: how the facts were gathered, what is still to do.
        /// </summary>
        public string? Note { get; set; }
    }

    /// <summary>
    /// One original schematic page of a card, in a document.
    /// </summary>
    public sealed class CardOriginalPage
    {
        /// <summary>
        /// The document, as a path relative to <c>src/</c> when it is in the repository, else
        /// its name and where it is kept, in words.
        /// </summary>
        public string Document { get; set; } = "";

        /// <summary>
        /// The page in the PDF, 1 = first; null when not known.
        /// </summary>
        public int? PdfPage { get; set; }

        /// <summary>
        /// The sheet number in the page's title block, as written ("2A50").
        /// </summary>
        public string? SheetNumber { get; set; }

        /// <summary>
        /// The revision in the page's title block, as written ("1050/II", "1022.G").
        /// </summary>
        public string? Revision { get; set; }

        /// <summary>
        /// The title in the page's title block, as written.
        /// </summary>
        public string? Title { get; set; }

        /// <summary>
        /// The place of this page's picture in the sheet's <c>sources</c> list (1 = first) when
        /// the file holds it; null when the page is only named here.
        /// </summary>
        public int? Source { get; set; }

        /// <summary>
        /// How sure the facts of this page are: <c>proven</c> when the title block was read on
        /// the picture.
        /// </summary>
        public IoConfidence? Confidence { get; set; }

        /// <summary>
        /// Free text.
        /// </summary>
        public string? Note { get; set; }
    }

    /// <summary>
    /// One board photo kept on the web, not in the file.
    /// </summary>
    public sealed class CardPhotoLink
    {
        /// <summary>
        /// The picture's web address.
        /// </summary>
        public string Url { get; set; } = "";

        /// <summary>
        /// The same picture in the ND PCB catalogue: the board's folder and the file name as the
        /// catalogue writes them, such as "322602/322602-Component Side - PCB Version A.jpg", or
        /// null when the catalogue's copy does not hold it. The program shows a linked photo by
        /// fetching it from the catalogue's web site under this name
        /// (<see cref="PcbCatalogue.WebAddress"/>); <see cref="Url"/> stays the page the picture
        /// was first found on.
        /// </summary>
        public string? CatalogueFile { get; set; }

        /// <summary>
        /// Which side of the board it shows.
        /// </summary>
        public BoardSide Side { get; set; }

        /// <summary>
        /// The print version, such as "I".
        /// </summary>
        public string? Version { get; set; }

        /// <summary>
        /// Which board when there are several, such as "old" or "new".
        /// </summary>
        public string? Variant { get; set; }

        /// <summary>
        /// The catalogue's caption.
        /// </summary>
        public string? Caption { get; set; }

        /// <summary>
        /// Free text, such as "the catalogue lists it, the picture was not downloaded".
        /// </summary>
        public string? Note { get; set; }
    }

    /// <summary>
    /// One web page about the card.
    /// </summary>
    public sealed class CardLink
    {
        /// <summary>
        /// The web address.
        /// </summary>
        public string Url { get; set; } = "";

        /// <summary>
        /// What the page is, in words ("ND PCB catalogue page", "COM2601 datasheet").
        /// </summary>
        public string? What { get; set; }
    }
}
