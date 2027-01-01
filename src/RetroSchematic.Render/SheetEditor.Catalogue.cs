//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using System.Text;
using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    /// <summary>
    /// Importing a board from the ND PCB catalogue (<see cref="PcbCatalogue"/>): the board
    /// facts, the photos and the catalogue's switch text. One undo step.
    /// </summary>
    public sealed partial class SheetEditor
    {
        /// <summary>
        /// Fills the board section from a catalogue entry, copies its component- and
        /// solder-side photos into the sheet, and adds the catalogue's switch text as a further
        /// source on the switch blocks it names.
        /// </summary>
        /// <remarks>
        /// <para>
        /// Board: the catalogue's values replace the section; the old note is kept.
        /// </para>
        /// <para>
        /// Photos: a photo the sheet already has (the same bytes) keeps its file and gets the
        /// catalogue's version, variant, caption and source; a new one is copied. A .rsc gets the
        /// file on disk in the folder the sheet's photos are in already, else in
        /// SHEETNAME-files/photos/; a .rsx (or a sheet not saved yet) holds it inside.
        /// </para>
        /// <para>
        /// Switches: "(position E1)" in the catalogue is our 1E (row letter first there); a block
        /// of the sheet at that position gets the text as a source with kind catalogue, replacing
        /// an older catalogue source. Nothing else of the block changes.
        /// </para>
        /// </remarks>
        /// <param name="entry">
        /// The catalogue entry.
        /// </param>
        /// <param name="sheetPath">
        /// The sheet file (.rsc links, .rsx holds), or null for a sheet not saved yet (holds).
        /// </param>
        /// <returns>
        /// What was done, one line per change.
        /// </returns>
        public string ImportFromCatalogue(CatalogueEntry entry, string? sheetPath) => ImportFromCatalogue(entry, sheetPath, true);

        /// <summary>
        /// Fills the board section from a catalogue entry, as the other overload does; with
        /// <paramref name="copyPhotos"/> false the photos are not copied but written as web links
        /// in the card section (<c>card.photoLinks</c>), the way a card without our drawing keeps
        /// them (docs/CARD-LIBRARY.md).
        /// </summary>
        /// <param name="entry">
        /// The catalogue entry.
        /// </param>
        /// <param name="sheetPath">
        /// The sheet file, or null for a sheet not saved yet.
        /// </param>
        /// <param name="copyPhotos">
        /// True to copy the photos into the sheet, false to link them.
        /// </param>
        /// <returns>
        /// What was done, one line per change.
        /// </returns>
        public string ImportFromCatalogue(CatalogueEntry entry, string? sheetPath, bool copyPhotos) =>
            ImportFromCatalogue(entry, sheetPath, copyPhotos, false);

        /// <summary>
        /// Fills the board section from a catalogue entry, as the other overloads do; with
        /// <paramref name="skipMissing"/> true a catalogue photo whose file is not on disk is left
        /// out and named in the result, instead of stopping the whole import.
        /// </summary>
        /// <remarks>
        /// Card 3094 (2026-12-09): the catalogue lists print version B photos the catalogue folder
        /// does not have; versions C, E and G are there, and G is the version of the schematic.
        /// </remarks>
        /// <param name="entry">
        /// The catalogue entry.
        /// </param>
        /// <param name="sheetPath">
        /// The sheet file, or null for a sheet not saved yet.
        /// </param>
        /// <param name="copyPhotos">
        /// True to copy the photos into the sheet, false to link them.
        /// </param>
        /// <param name="skipMissing">
        /// True to import the photos that are on disk and name the missing ones.
        /// </param>
        /// <returns>
        /// What was done, one line per change.
        /// </returns>
        public string ImportFromCatalogue(CatalogueEntry entry, string? sheetPath, bool copyPhotos, bool skipMissing)
        {
            CheckWritable();
            if (!copyPhotos)
                return LinkFromCatalogue(entry);
            bool hold = sheetPath == null || SheetFile.IsZipPath(sheetPath);
            StringBuilder said = new();

            // read every photo before anything changes, so a missing file changes nothing
            // (unless skipMissing: then it is left out and named)
            List<byte[]> bytes = new();
            List<CataloguePhoto> here = new();
            for (int i = 0; i < entry.Photos.Count; i++)
            {
                if (!File.Exists(entry.Photos[i].Path))
                {
                    if (!skipMissing)
                        throw new SheetEditException("The catalogue photo " + entry.Photos[i].Path + " is not there.");
                    said.Append("The catalogue photo ").Append(entry.Photos[i].Path).Append(" is not there; left out.\n");
                    continue;
                }
                here.Add(entry.Photos[i]);
                bytes.Add(File.ReadAllBytes(entry.Photos[i].Path));
            }

            DescriptionSource src = new() { Kind = SourceKind.Catalogue, Document = PcbCatalogue.DocumentName, Place = entry.Board.SourceUrl, Confidence = Confidence.Read };
            List<BoardPhoto> photos = Root.Photos == null ? new List<BoardPhoto>() : NetlistReader.Clone(Root.Photos);
            string? diskFolder = hold ? null : PhotoFolder(photos, sheetPath!);
            List<(string Path, byte[] Bytes)> toWrite = new();
            List<(string Name, byte[] Bytes)> toHold = new();
            for (int i = 0; i < here.Count; i++)
            {
                CataloguePhoto cp = here[i];
                int at = SamePhoto(photos, bytes[i]);
                BoardPhoto p;
                if (at >= 0)
                {
                    p = photos[at];
                    said.Append("Photo ").Append(p.File).Append(" is the catalogue's ").Append(Path.GetFileName(cp.Path)).Append("; kept.\n");
                }
                else
                {
                    string name = PhotoNameAmong(entry, cp);
                    string link;
                    if (hold)
                    {
                        link = "photos/" + name;
                        toHold.Add((link, bytes[i]));
                    }
                    else
                    {
                        link = diskFolder + "/" + name;
                        toWrite.Add((Path.Combine(Path.GetDirectoryName(Path.GetFullPath(sheetPath!))!, link.Replace('/', Path.DirectorySeparatorChar)), bytes[i]));
                    }
                    p = new BoardPhoto { File = link };
                    photos.Add(p);
                    said.Append("Photo ").Append(link).Append(" copied from ").Append(Path.GetFileName(cp.Path)).Append(".\n");
                }
                p.Side = cp.Side;
                p.Version = cp.Version;
                p.Variant = cp.Variant;
                p.Caption = cp.Caption;
                // where the same picture is in the catalogue, also for a photo the card had already
                p.CatalogueFile = cp.CatalogueFile;
                p.Source = new DescriptionSource { Kind = SourceKind.Catalogue, Document = PcbCatalogue.DocumentName, Place = entry.Board.SourceUrl, Confidence = Confidence.Read, Quote = cp.Original == null ? null : "picture " + cp.Original + " on the board's page" };
            }

            // the switch text, as a further source on the blocks it names
            List<SwitchBlock>? switches = Root.Switches == null ? null : NetlistReader.Clone(Root.Switches);
            for (int i = 0; entry.Board.Switches != null && i < entry.Board.Switches.Count; i++)
            {
                string? text = entry.Board.Switches[i].Text;
                string? at = PcbCatalogue.SwitchPosition(text);
                SwitchBlock? block = null;
                for (int j = 0; at != null && switches != null && j < switches.Count; j++)
                {
                    if (string.Equals(switches[j].Ref, at, StringComparison.OrdinalIgnoreCase))
                        block = switches[j];
                }
                if (block == null)
                {
                    said.Append("Catalogue switch text \"").Append(text).Append("\" names no switch block of the sheet; kept in the board section only.\n");
                    continue;
                }
                block.MoreSources ??= new List<DescriptionSource>();
                for (int j = block.MoreSources.Count - 1; j >= 0; j--)
                {
                    if (block.MoreSources[j].Kind == SourceKind.Catalogue)
                        block.MoreSources.RemoveAt(j);
                }
                // the catalogue's own spelling, row letter(s) then column: "1E" was written "E1".
                // Built from the position found, since the catalogue may put more than one space
                // after "position", which a search for "(position " would miss.
                int digits = 0;
                while (digits < at!.Length && char.IsAsciiDigit(at[digits]))
                    digits++;
                string written = at.Substring(digits) + at.Substring(0, digits);
                block.MoreSources.Add(new DescriptionSource
                {
                    Kind = SourceKind.Catalogue,
                    Document = PcbCatalogue.DocumentName,
                    Place = entry.Board.SourceUrl,
                    Confidence = Confidence.Read,
                    Quote = text,
                    Note = "The catalogue writes the position row letter first: its " + written + " is our " + block.Ref + ".",
                });
                said.Append("Switch ").Append(block.Ref).Append(": the catalogue's text added as a source.\n");
            }

            // every clash is found before any file is written, so a refusal leaves the disk and
            // the sheet as they were: a different file already at a place, or two catalogue
            // photos that would get the same name
            bool[] there = new bool[toWrite.Count];
            for (int i = 0; i < toWrite.Count; i++)
            {
                for (int j = 0; j < i; j++)
                {
                    if (string.Equals(toWrite[j].Path, toWrite[i].Path, StringComparison.OrdinalIgnoreCase))
                        throw new SheetEditException("Two catalogue photos would both be written to " + toWrite[i].Path + "; nothing was imported.");
                }
                if (!File.Exists(toWrite[i].Path))
                    continue;
                if (!Same(File.ReadAllBytes(toWrite[i].Path), toWrite[i].Bytes))
                    throw new SheetEditException("A different file is already at " + toWrite[i].Path + "; nothing was imported.");
                there[i] = true;
            }
            for (int i = 0; i < toHold.Count; i++)
            {
                for (int j = 0; j < i; j++)
                {
                    if (string.Equals(toHold[j].Name, toHold[i].Name, StringComparison.OrdinalIgnoreCase))
                        throw new SheetEditException("Two catalogue photos would both be held as " + toHold[i].Name + "; nothing was imported.");
                }
                // a held file of that name with other bytes is another photo: never written over
                if (Files.Holds(toHold[i].Name) && !Same(Files.Read(toHold[i].Name)!, toHold[i].Bytes))
                    throw new SheetEditException("The sheet already holds a different file " + toHold[i].Name + "; nothing was imported.");
            }
            // now change: files first (a failed write changes nothing in the sheet)
            for (int i = 0; i < toWrite.Count; i++)
            {
                if (there[i])
                    continue;
                Directory.CreateDirectory(Path.GetDirectoryName(toWrite[i].Path)!);
                File.WriteAllBytes(toWrite[i].Path, toWrite[i].Bytes);
            }
            Snapshot();
            for (int i = 0; i < toHold.Count; i++)
                Files.Put(toHold[i].Name, toHold[i].Bytes);
            BoardSection b = NetlistReader.Clone(entry.Board);
            b.Note = Root.Board?.Note;
            Root.Board = b;
            Root.Photos = photos.Count == 0 ? null : photos;
            Root.Switches = switches;
            Done();
            said.Insert(0, "Board facts imported from the catalogue entry " + (b.PartNumber ?? "?") + " (card " + (b.Number ?? "?") + ").\n");
            if (b.NdSystem == null && entry.CatalogueSystem != null)
                said.Append("The catalogue's machine \"").Append(entry.CatalogueSystem).Append("\" is not NORD-10, ND-100 or ND-500, so ndSystem is left empty.\n");
            return said.ToString();
        }

        // the board facts and the catalogue's page and photos as web links; no file is copied.
        // A picture's address is its name on the board's catalogue page, taken relative to that
        // page (the page's img tags name "nd-322049-3.jpg" beside "nd-322049.html").
        private string LinkFromCatalogue(CatalogueEntry entry)
        {
            StringBuilder said = new();
            string? url = entry.Board.SourceUrl;
            int slash = url == null ? -1 : url.LastIndexOf('/');
            CardSection card = Root.Card == null ? new CardSection() : NetlistReader.Clone(Root.Card);
            List<CardPhotoLink> links = new();
            for (int i = 0; i < entry.Photos.Count; i++)
            {
                CataloguePhoto cp = entry.Photos[i];
                if (cp.Original == null || slash < 0)
                {
                    said.Append("Photo ").Append(Path.GetFileName(cp.Path)).Append(": the catalogue gives no web picture for it; not linked.\n");
                    continue;
                }
                links.Add(new CardPhotoLink
                {
                    Url = url!.Substring(0, slash + 1) + cp.Original,
                    // where the program fetches the picture from; only when the catalogue's copy holds it
                    CatalogueFile = File.Exists(cp.Path) ? cp.CatalogueFile : null,
                    Side = cp.Side,
                    Version = cp.Version,
                    Variant = cp.Variant,
                    Caption = cp.Caption,
                    Note = File.Exists(cp.Path) ? null : "the catalogue lists it; the picture is not in the local copy of the catalogue",
                });
            }
            card.PhotoLinks = links.Count == 0 ? null : links;
            if (url != null)
            {
                card.Links ??= new List<CardLink>();
                bool have = false;
                for (int i = 0; i < card.Links.Count; i++)
                    have |= string.Equals(card.Links[i].Url, url, StringComparison.OrdinalIgnoreCase);
                if (!have)
                    card.Links.Insert(0, new CardLink { Url = url, What = "ND PCB catalogue page (norsk-data.com)" });
            }
            Snapshot();
            BoardSection b = NetlistReader.Clone(entry.Board);
            b.Note = Root.Board?.Note;
            Root.Board = b;
            Root.Card = card;
            Done();
            said.Insert(0, "Board facts imported from the catalogue entry " + (b.PartNumber ?? "?") + " (card " + (b.Number ?? "?") + "); "
                + links.Count.ToString(System.Globalization.CultureInfo.InvariantCulture) + " photo(s) linked, none copied.\n");
            return said.ToString();
        }

        // The photo's name, made different when another photo of the same board would get the same one. The
        // catalogue can hold two boards of one print version and variant (324159 has two "version A, IMS1423"
        // pairs); each of those then also carries the name of its picture on the catalogue's page (nd-324159-A1).
        private static string PhotoNameAmong(CatalogueEntry entry, CataloguePhoto photo)
        {
            string name = PhotoName(entry, photo);
            bool shared = false;
            for (int i = 0; i < entry.Photos.Count && !shared; i++)
                shared = !ReferenceEquals(entry.Photos[i], photo) && string.Equals(PhotoName(entry, entry.Photos[i]), name, StringComparison.OrdinalIgnoreCase);
            if (!shared || string.IsNullOrWhiteSpace(photo.Original))
                return name;
            string ext = Path.GetExtension(name);
            return name.Substring(0, name.Length - ext.Length) + "-" + Safe(Path.GetFileNameWithoutExtension(photo.Original)) + ext;
        }

        /// <summary>
        /// The file name a catalogue photo gets in the sheet: part number, side, print version
        /// and variant, such as "322049-component-side-I-new.jpg".
        /// </summary>
        /// <param name="entry">
        /// The board.
        /// </param>
        /// <param name="photo">
        /// The photo.
        /// </param>
        /// <returns>
        /// The name.
        /// </returns>
        public static string PhotoName(CatalogueEntry entry, CataloguePhoto photo)
        {
            StringBuilder sb = new();
            sb.Append(entry.PartNumber ?? entry.Number ?? "board");
            sb.Append(photo.Side == BoardSide.Component ? "-component-side" : "-solder-side");
            if (photo.Version != null)
                sb.Append('-').Append(Safe(photo.Version));
            if (photo.Variant != null)
                sb.Append('-').Append(Safe(photo.Variant));
            sb.Append(Path.GetExtension(photo.Path).ToLowerInvariant());
            return sb.ToString();
        }

        // the index of a photo with these bytes, or -1
        private int SamePhoto(List<BoardPhoto> photos, byte[] bytes)
        {
            for (int i = 0; i < photos.Count; i++)
            {
                byte[]? b = Files.Read(photos[i].File);
                if (b != null && Same(b, bytes))
                    return i;
            }
            return -1;
        }

        // where a .rsc's new photos go: beside the photos it has, else SHEETNAME-files/photos
        private static string PhotoFolder(List<BoardPhoto> photos, string sheetPath)
        {
            for (int i = 0; i < photos.Count; i++)
            {
                int slash = photos[i].File.LastIndexOf('/');
                if (slash > 0 && !photos[i].File.StartsWith("../", StringComparison.Ordinal))
                    return photos[i].File.Substring(0, slash);
            }
            return Path.GetFileNameWithoutExtension(sheetPath) + "-files/photos";
        }

        // letters and digits kept, every run of anything else becomes one '-'
        private static string Safe(string text)
        {
            StringBuilder sb = new();
            bool dash = false;
            for (int i = 0; i < text.Length; i++)
            {
                char c = text[i];
                if (char.IsAsciiLetterOrDigit(c))
                {
                    sb.Append(c);
                    dash = false;
                }
                else if (!dash && sb.Length > 0)
                {
                    sb.Append('-');
                    dash = true;
                }
            }
            return sb.ToString().TrimEnd('-');
        }
    }
}
