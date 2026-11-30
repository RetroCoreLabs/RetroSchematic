//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.ComponentModel;
using System.Globalization;
using System.Text;
using ModelContextProtocol.Server;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Mcp
{
    /// <summary>
    /// The card library tools: the card and I/O sections of the open sheet (docs/CARD-LIBRARY.md)
    /// and what the card has, found from the file. Values go in and out as JSON in the file's
    /// own field names.
    /// </summary>
    public sealed partial class SheetTools
    {
        /// <summary>
        /// The card and I/O sections and what the card has.
        /// </summary>
        /// <returns>
        /// The marks, then {"card": ..., "io": ...}.
        /// </returns>
        [McpServerTool(Name = "get_card_facts"), Description("The open card's library facts: first what it has (component photo, solder photo, original pages, each 'file' = in the file, 'link' = a web link or a page named in a document, '-' = none; our drawing; I/O described), then the card section (originalPages, photoLinks, links, note) and the io section (addresses, registers, bits, dma, facts, conflicts, emulators, documents; every entry with source and confidence proven/inferred/unknown/emulator-only/unsourced) as JSON. Allowed read-only.")]
        public string GetCardFacts()
        {
            Netlist n = Open().Root;
            CardFacts f = CardFacts.Detect(n);
            StringBuilder sb = new();
            sb.Append("Front photo: ").Append(CardLibrary.Mark(f.ComponentPhoto))
                .Append("; back photo: ").Append(CardLibrary.Mark(f.SolderPhoto))
                .Append("; original pages: ").Append(CardLibrary.Mark(f.OriginalPages))
                .Append(" (").Append(f.PagesInFile.ToString(CultureInfo.InvariantCulture)).Append(" in the file, ")
                .Append(f.PagesKnown.ToString(CultureInfo.InvariantCulture)).Append(" known)")
                .Append("; our drawing: ").Append(f.OurDrawing ? "yes" : "no")
                .Append("; I/O described: ").Append(f.IoDescribed ? "yes" : "no").Append('\n');
            sb.Append("{\"card\": ").Append(n.Card == null ? "null" : NetlistReader.ToJson(n.Card))
                .Append(",\n\"io\": ").Append(n.Io == null ? "null" : NetlistReader.ToJson(n.Io)).Append('}');
            return sb.ToString();
        }

        /// <summary>
        /// Sets the card and I/O sections.
        /// </summary>
        /// <param name="facts">
        /// A JSON object with a card and an io section.
        /// </param>
        /// <returns>
        /// What was done.
        /// </returns>
        [McpServerTool(Name = "set_card_facts"), Description("Set the open card's library facts (edit mode; one undo step), the same as 'retroschematic card'. JSON object with card {originalPages [{document, pdfPage, sheetNumber, revision, title, source, confidence, note}], photoLinks [{url, side, version, variant, caption, note}], links [{url, what}], note} and/or io {summary, addresses [{range, setting, ident, levels, dma, source, confidence, status, note}], registers [{offset, iox, access read/write/read-write/unknown, name, meaning, source, confidence, status, note}], bits [{register, bit, name, meaning, access, source, confidence, status}], dma {text, source, confidence}, facts [...], conflicts [{what, sides [facts]}], emulators [{emulator, code, wired}], documents [text], note}. confidence: proven, inferred, unknown, emulator-only, unsourced. A section left out is kept as it is; each given one is replaced whole.")]
        public string SetCardFacts([Description("{\"card\": {...}, \"io\": {...}}")] string facts)
            => Run(e => e.SetCardFacts(Parse<CardFactsFile>(facts)));
    }
}
