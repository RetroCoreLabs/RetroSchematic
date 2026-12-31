//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Text;
using RetroSchematic.Model;

namespace RetroSchematic.Render
{
    /// <summary>
    /// Bringing the pages of a scanned drawing (a PDF) into a card as original pages: steps 1 and 2
    /// of docs/IMPORT-WORKFLOW.md ("Pick the pages", "Turn and render").
    /// </summary>
    public sealed partial class SheetEditor
    {
        /// <summary>
        /// Adds pages of a PDF to the card as original pages. Each page is drawn to a PNG at the
        /// pack resolution (<see cref="SheetAttachments.PackDpi"/>, 300 dpi) and stored with the
        /// card: beside a .rsc in <c>SHEETNAME-files/sources/</c>, inside a .rsx. The PDF itself
        /// is not stored; each page says which PDF and page it was drawn from.
        /// </summary>
        /// <param name="pdfPath">
        /// The PDF file.
        /// </param>
        /// <param name="sheetPath">
        /// The card's file, or null for a card not saved yet (the pictures are then held with it).
        /// </param>
        /// <param name="first">
        /// The first PDF page to add, 1 = first; 0 for the first page of the file.
        /// </param>
        /// <param name="last">
        /// The last PDF page to add; 0 for the last page of the file.
        /// </param>
        /// <param name="note">
        /// A note stored on every page added (who scanned it, for whom), or null.
        /// </param>
        /// <param name="render">
        /// What draws a PDF page; null for <see cref="PdfPages.RenderForKeeping"/>. A test gives its own.
        /// </param>
        /// <returns>
        /// What was done, one line per page. A page of this PDF the card already holds is named
        /// and left as it is, so the same command can be given again.
        /// </returns>
        /// <exception cref="SheetEditException">
        /// The file is not there, the page range is not in the PDF, or a different picture is
        /// already stored under a name a page would get. Nothing is changed then.
        /// </exception>
        public string AddPdfPages(string pdfPath, string? sheetPath, int first, int last, string? note, PdfPageRenderer? render = null)
        {
            ArgumentNullException.ThrowIfNull(pdfPath);
            CheckWritable();
            if (!File.Exists(pdfPath))
                throw new SheetEditException("There is no file " + pdfPath + ".");
            byte[] pdf = File.ReadAllBytes(pdfPath);
            int count;
            try
            {
                count = PdfPages.Count(pdf);
            }
            catch (IOException e)
            {
                throw new SheetEditException(pdfPath + ": " + e.Message, e);
            }
            int from = first <= 0 ? 1 : first;
            int to = last <= 0 ? count : last;
            if (from > to || to > count)
                throw new SheetEditException(string.Create(CultureInfo.InvariantCulture, $"{Path.GetFileName(pdfPath)} has {count} pages; pages {from} to {to} are not in it."));

            int dpi = SheetAttachments.PackDpi;
            PdfPageRenderer draw = render ?? PdfPages.RenderForKeeping;
            string document = Path.GetFileName(pdfPath);
            string stem = Safe(Path.GetFileNameWithoutExtension(pdfPath));
            bool hold = sheetPath == null || SheetFile.IsZipPath(sheetPath);
            string folder = hold ? "sources" : Path.GetFileNameWithoutExtension(sheetPath!) + "-files/sources";
            string? sheetFolder = hold ? null : Path.GetDirectoryName(Path.GetFullPath(sheetPath!));

            // everything is drawn and every clash found before anything is written or changed
            List<SourcePage> pages = new();
            List<byte[]> pictures = new();
            List<bool> there = new();
            StringBuilder said = new();
            for (int p = from; p <= to; p++)
            {
                if (HasPdfPage(document, p))
                {
                    said.Append("Page ").Append(p.ToString(CultureInfo.InvariantCulture)).Append(" of ").Append(document).Append(" is in the card already; left as it is.\n");
                    continue;
                }
                byte[] png;
                try
                {
                    png = draw(pdf, p, dpi);
                }
                catch (IOException e)
                {
                    throw new SheetEditException(document + ": " + e.Message, e);
                }
                string link = folder + "/" + stem + "-p-" + p.ToString("00", CultureInfo.InvariantCulture) + ".png";
                bool same = false;
                if (hold)
                {
                    if (Files.Holds(link))
                    {
                        if (!Same(Files.Read(link)!, png))
                            throw new SheetEditException("The card already holds a different file " + link + "; nothing was added.");
                        same = true;
                    }
                }
                else
                {
                    string path = Path.Combine(sheetFolder!, link.Replace('/', Path.DirectorySeparatorChar));
                    if (File.Exists(path))
                    {
                        if (!Same(File.ReadAllBytes(path), png))
                            throw new SheetEditException("A different file is already at " + path + "; nothing was added.");
                        same = true;
                    }
                }
                pages.Add(new SourcePage
                {
                    File = link,
                    Title = string.Create(CultureInfo.InvariantCulture, $"{Path.GetFileNameWithoutExtension(pdfPath)}, PDF page {p} of {count}"),
                    Note = string.IsNullOrWhiteSpace(note) ? null : note,
                    Original = new SourceOrigin { File = document, PdfPage = p, Dpi = dpi },
                });
                pictures.Add(png);
                there.Add(same);
            }
            if (pages.Count == 0)
                return said.Append("Nothing was added.\n").ToString();

            // the files first: a failed write changes nothing in the card
            for (int i = 0; i < pages.Count; i++)
            {
                if (there[i])
                    continue;
                if (hold)
                {
                    Files.Put(pages[i].File, pictures[i]);
                    continue;
                }
                string path = Path.Combine(sheetFolder!, pages[i].File.Replace('/', Path.DirectorySeparatorChar));
                Directory.CreateDirectory(Path.GetDirectoryName(path)!);
                File.WriteAllBytes(path, pictures[i]);
            }
            Snapshot();
            Root.Sources ??= new List<SourcePage>();
            for (int i = 0; i < pages.Count; i++)
            {
                Root.Sources.Add(pages[i]);
                said.Append("Source page ").Append(Root.Sources.Count.ToString(CultureInfo.InvariantCulture)).Append(": ").Append(pages[i].File)
                    .Append(" (").Append(pages[i].Title).Append(", ").Append(dpi.ToString(CultureInfo.InvariantCulture)).Append(" dpi).\n");
            }
            Done();
            return said.ToString();
        }

        // true when an original page of the card was drawn from this page of this PDF
        private bool HasPdfPage(string document, int page)
        {
            for (int i = 0; Root.Sources != null && i < Root.Sources.Count; i++)
            {
                SourceOrigin? o = Root.Sources[i].Original;
                if (o != null && o.PdfPage == page && string.Equals(o.File, document, StringComparison.OrdinalIgnoreCase))
                    return true;
            }
            return false;
        }
    }
}
