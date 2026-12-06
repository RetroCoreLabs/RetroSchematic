//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using System.IO.Compression;
using System.Text;
using System.Text.Json.Nodes;

namespace RetroSchematic.Model
{
    /// <summary>
    /// Renders one page of a PDF as a PNG picture.
    /// </summary>
    /// <param name="pdf">
    /// The PDF file's bytes.
    /// </param>
    /// <param name="page">
    /// The page, 1 = first.
    /// </param>
    /// <param name="dpi">
    /// The resolution, dots per inch.
    /// </param>
    /// <returns>
    /// The PNG file's bytes.
    /// </returns>
    public delegate byte[] PdfPageRenderer(byte[] pdf, int page, int dpi);

    /// <summary>
    /// The files a sheet points at: its source pages and board photos (docs/FORMAT.md, "Board,
    /// sources, photos, switches"). A plain-text sheet (.rsc) links them by a path relative to
    /// the sheet file. A zipped sheet (.rsx) stores them inside the zip, beside "sheet.json", as
    /// "sources/..." and "photos/...", so one file carries everything.
    /// <para>
    /// The store holds the bytes of every file it has been given (read from a .rsx, or imported
    /// in the window) and reads any other name from disk, relative to <see cref="Folder"/>.
    /// It is not part of the undo history: undo changes the links, and a file no link names is
    /// simply not written.
    /// </para>
    /// </summary>
    public sealed class SheetAttachments
    {
        /// <summary>
        /// The resolution a PDF page is rendered at when it is packed into a .rsx.
        /// </summary>
        public static int PackDpi => ToolSettings.Current.PackDpi; // settings file, pack.dpi (default 300)

        /// <summary>
        /// The folder name kept page analyses live under: a zip entry folder in a .rsx, and a
        /// folder inside "SHEETNAME-files" beside a .rsc (docs/FORMAT.md, "Kept page analyses").
        /// </summary>
        public const string AnalysisFolder = "analysis/";

        private readonly Dictionary<string, byte[]> _held = new(StringComparer.Ordinal);

        // the kept page analyses, by name ("analysis/HASH.json"); no link in the sheet names them,
        // so they are kept apart from the linked files and are always written with the sheet
        private readonly Dictionary<string, byte[]> _analyses = new(StringComparer.Ordinal);

        /// <summary>
        /// The folder of the sheet file, which relative links start from; null for a sheet not
        /// saved yet.
        /// </summary>
        public string? Folder { get; set; }

        /// <summary>
        /// The names held in memory (the entries of a .rsx and every imported file).
        /// </summary>
        public IReadOnlyCollection<string> HeldNames => _held.Keys;

        /// <summary>
        /// The names of the kept page analyses (<c>analysis/HASH.json</c>).
        /// </summary>
        public IReadOnlyCollection<string> AnalysisNames => _analyses.Keys;

        /// <summary>
        /// The store for a sheet file: the zip entries of a .rsx are read into memory, the links
        /// of a .rsc are read from disk when asked for.
        /// </summary>
        /// <param name="sheetPath">
        /// The sheet file.
        /// </param>
        /// <returns>
        /// The store.
        /// </returns>
        public static SheetAttachments Load(string sheetPath)
        {
            SheetAttachments a = new() { Folder = Path.GetDirectoryName(Path.GetFullPath(sheetPath)) };
            byte[] bytes = File.ReadAllBytes(sheetPath);
            if (!SheetFile.IsZip(bytes))
            {
                // a .rsc keeps its analyses in SHEETNAME-files/analysis/ beside it
                string dir = Path.Combine(a.Folder!, SideFolder(sheetPath), "analysis");
                if (Directory.Exists(dir))
                {
                    string[] kept = Directory.GetFiles(dir, "*.json");
                    for (int i = 0; i < kept.Length; i++)
                        a._analyses[AnalysisFolder + Path.GetFileName(kept[i])] = File.ReadAllBytes(kept[i]);
                }
                return a;
            }
            using MemoryStream ms = new(bytes, writable: false);
            using ZipArchive zip = new(ms, ZipArchiveMode.Read);
            for (int i = 0; i < zip.Entries.Count; i++)
            {
                ZipArchiveEntry e = zip.Entries[i];
                if (e.FullName == SheetFile.ZipEntryName || e.FullName.EndsWith('/'))
                    continue;
                using Stream s = e.Open();
                using MemoryStream copy = new();
                s.CopyTo(copy);
                if (e.FullName.StartsWith(AnalysisFolder, StringComparison.Ordinal))
                    a._analyses[e.FullName] = copy.ToArray();
                else
                    a._held[e.FullName] = copy.ToArray();
            }
            return a;
        }

        /// <summary>
        /// Puts a file's bytes into the store under a name (replacing one of that name).
        /// </summary>
        /// <param name="name">
        /// The link name, with forward slashes, such as "sources/2A50-p64.png".
        /// </param>
        /// <param name="bytes">
        /// The file's bytes.
        /// </param>
        public void Put(string name, byte[] bytes) => _held[name] = bytes;

        /// <summary>
        /// Keeps a page analysis file (replacing one of that name); it is written with the sheet.
        /// </summary>
        /// <param name="name">
        /// The name, starting with <see cref="AnalysisFolder"/>.
        /// </param>
        /// <param name="bytes">
        /// The JSON file's bytes.
        /// </param>
        /// <exception cref="ArgumentException">
        /// The name is not in the analysis folder, or names a sub-folder.
        /// </exception>
        public void PutAnalysis(string name, byte[] bytes)
        {
            if (!name.StartsWith(AnalysisFolder, StringComparison.Ordinal) || name.IndexOf('/', AnalysisFolder.Length) >= 0 || name.IndexOf('\\') >= 0)
                throw new ArgumentException("A kept analysis is named " + AnalysisFolder + "NAME.json.", nameof(name));
            _analyses[name] = bytes;
        }

        /// <summary>
        /// The bytes of a kept page analysis, or null.
        /// </summary>
        /// <param name="name">
        /// The name.
        /// </param>
        /// <returns>
        /// The bytes, or null.
        /// </returns>
        public byte[]? ReadAnalysis(string name) => _analyses.TryGetValue(name, out byte[]? b) ? b : null;

        /// <summary>
        /// Removes a kept page analysis; the next save no longer writes it.
        /// </summary>
        /// <param name="name">
        /// The name.
        /// </param>
        public void RemoveAnalysis(string name) => _analyses.Remove(name);

        /// <summary>
        /// True when the store holds the bytes itself (not just a link to disk).
        /// </summary>
        /// <param name="name">
        /// The link name.
        /// </param>
        /// <returns>
        /// True when held in memory.
        /// </returns>
        public bool Holds(string name) => _held.ContainsKey(name);

        /// <summary>
        /// The full path a link names on disk, or null when there is no folder.
        /// </summary>
        /// <param name="name">
        /// The link, relative to the sheet.
        /// </param>
        /// <returns>
        /// The full path, or null.
        /// </returns>
        public string? PathOf(string name)
            => Folder == null ? (Path.IsPathRooted(name) ? name : null) : Path.GetFullPath(Path.Combine(Folder, name.Replace('/', Path.DirectorySeparatorChar)));

        /// <summary>
        /// The bytes of a linked file: held ones first, else read from disk; null when neither
        /// has it.
        /// </summary>
        /// <param name="name">
        /// The link name.
        /// </param>
        /// <returns>
        /// The bytes, or null.
        /// </returns>
        public byte[]? Read(string name)
        {
            if (_held.TryGetValue(name, out byte[]? b))
                return b;
            string? path = PathOf(name);
            return path != null && File.Exists(path) ? File.ReadAllBytes(path) : null;
        }

        /// <summary>
        /// True when a link names a PDF (by its ending).
        /// </summary>
        /// <param name="name">
        /// The link name.
        /// </param>
        /// <returns>
        /// True for a PDF.
        /// </returns>
        public static bool IsPdf(string name) => name.EndsWith(".pdf", StringComparison.OrdinalIgnoreCase);

        /// <summary>
        /// Writes a sheet with its files.
        /// - .rsx: one zip holding "sheet.json" and every source page and photo
        ///   as "sources/NAME" and "photos/NAME"; the links in the written sheet name those
        ///   entries. A PDF source stores only its page, rendered as PNG at
        ///   <see cref="PackDpi"/> dpi ("sources/NAME-pN.png"), and keeps the PDF's name and page
        ///   in <c>original</c>.
        /// - .rsc: the JSON as text. Links stay links, made relative to the new
        ///   sheet's folder; a file the store only holds in memory is written beside the sheet in
        ///   "SHEETNAME-files/sources/" or ".../photos/".
        /// The netlist given is not changed; the one written is returned, and this store is set
        /// up for it (folder, held files), so the session can carry on with it.
        /// </summary>
        /// <param name="path">
        /// The sheet file to write.
        /// </param>
        /// <param name="netlist">
        /// The sheet.
        /// </param>
        /// <param name="toJson">
        /// Turns a netlist into the checked JSON text to write.
        /// </param>
        /// <param name="pdf">
        /// Renders a PDF page; needed only when a .rsx is written with a PDF source.
        /// </param>
        /// <returns>
        /// The netlist as written, with its links.
        /// </returns>
        /// <exception cref="IOException">
        /// A linked file cannot be found, or a PDF source cannot be rendered.
        /// </exception>
        public Netlist Save(string path, Netlist netlist, Func<Netlist, string> toJson, PdfPageRenderer? pdf)
        {
            Netlist copy = NetlistReader.Clone(netlist);
            string folder = Path.GetDirectoryName(Path.GetFullPath(path))!;
            // each source page's link (and PDF page) before and after the save, for the kept analyses
            List<SourceMove> moves = new();
            for (int i = 0; copy.Sources != null && i < copy.Sources.Count; i++)
                moves.Add(new SourceMove(copy.Sources[i].File, copy.Sources[i].PdfPage));
            if (SheetFile.IsZipPath(path))
            {
                Dictionary<string, byte[]> entries = new(StringComparer.Ordinal);
                for (int i = 0; copy.Sources != null && i < copy.Sources.Count; i++)
                {
                    SourcePage s = copy.Sources[i];
                    byte[] data = Need(s.File);
                    if (IsPdf(s.File))
                    {
                        if (s.PdfPage == null)
                            throw new IOException("Source " + s.File + " is a PDF without a page number.");
                        if (pdf == null)
                            throw new IOException("Source " + s.File + " is a PDF, and no PDF renderer was given to store its page as a picture.");
                        int page = s.PdfPage.Value;
                        byte[] png = pdf(data, page, PackDpi);
                        string name = Unique(entries, "sources/" + Path.GetFileNameWithoutExtension(s.File) + "-p" + page.ToString(System.Globalization.CultureInfo.InvariantCulture) + ".png");
                        entries[name] = png;
                        s.Original = new SourceOrigin { File = s.File, PdfPage = page, Dpi = PackDpi };
                        s.PdfPage = null;
                        s.File = name;
                    }
                    else
                    {
                        string name = Unique(entries, "sources/" + FileName(s.File));
                        entries[name] = data;
                        s.File = name;
                    }
                }
                for (int i = 0; copy.Photos != null && i < copy.Photos.Count; i++)
                {
                    BoardPhoto p = copy.Photos[i];
                    byte[] data = Need(p.File);
                    string name = Unique(entries, "photos/" + FileName(p.File));
                    entries[name] = data;
                    p.File = name;
                }
                for (int i = 0; copy.Sources != null && i < copy.Sources.Count; i++)
                    moves[i] = moves[i] with { NewFile = copy.Sources[i].File, NewPage = copy.Sources[i].PdfPage };
                MoveAnalyses(moves);
                string json = toJson(copy);
                using (FileStream fs = new(path, FileMode.Create, FileAccess.Write))
                using (ZipArchive zip = new(fs, ZipArchiveMode.Create))
                {
                    WriteEntry(zip, SheetFile.ZipEntryName, new UTF8Encoding(false).GetBytes(json), CompressionLevel.Optimal);
                    // a dictionary has no index, so foreach walks it
                    foreach (KeyValuePair<string, byte[]> e in _analyses)
                        WriteEntry(zip, e.Key, e.Value, CompressionLevel.Optimal);
                    // a dictionary has no index, so foreach walks it
                    foreach (KeyValuePair<string, byte[]> e in entries)
                    {
                        // pictures are compressed already; deflating them again gains nothing
                        WriteEntry(zip, e.Key, e.Value, CompressionLevel.NoCompression);
                    }
                }
                _held.Clear();
                // a dictionary has no index, so foreach walks it
                foreach (KeyValuePair<string, byte[]> e in entries)
                    _held[e.Key] = e.Value;
                Folder = folder;
                return copy;
            }

            // plain text: links, relative to the new folder
            string sideFolder = SideFolder(path);
            // the held file each side-folder link was written from, so two held files with one
            // file name never land on the same link
            Dictionary<string, string> written = new(StringComparer.Ordinal);
            for (int i = 0; copy.Sources != null && i < copy.Sources.Count; i++)
                copy.Sources[i].File = Relink(copy.Sources[i].File, folder, sideFolder + "/sources/", written);
            for (int i = 0; copy.Photos != null && i < copy.Photos.Count; i++)
                copy.Photos[i].File = Relink(copy.Photos[i].File, folder, sideFolder + "/photos/", written);
            for (int i = 0; copy.Sources != null && i < copy.Sources.Count; i++)
                moves[i] = moves[i] with { NewFile = copy.Sources[i].File, NewPage = copy.Sources[i].PdfPage };
            MoveAnalyses(moves);
            SheetFile.WriteText(path, toJson(copy));
            WriteAnalyses(Path.Combine(folder, sideFolder, "analysis"));
            _held.Clear();
            Folder = folder;
            return copy;
        }

        // a link for a sheet in another folder: a held file is written out beside the sheet, a
        // file on disk keeps its place and gets a new relative path. Two held files with the same
        // file name (from different folders) get -2, -3 ... so neither overwrites the other
        private string Relink(string name, string folder, string sidePrefix, Dictionary<string, string> written)
        {
            if (_held.TryGetValue(name, out byte[]? bytes))
            {
                string first = sidePrefix + FileName(name);
                string link = first;
                string stem = first.Substring(0, first.Length - Path.GetExtension(first).Length);
                for (int n = 2; written.TryGetValue(link, out string? from) && from != name; n++)
                    link = stem + "-" + n.ToString(System.Globalization.CultureInfo.InvariantCulture) + Path.GetExtension(first);
                if (written.ContainsKey(link))
                    return link;
                written[link] = name;
                string full = Path.Combine(folder, link.Replace('/', Path.DirectorySeparatorChar));
                Directory.CreateDirectory(Path.GetDirectoryName(full)!);
                File.WriteAllBytes(full, bytes);
                return link;
            }
            string? old = PathOf(name) ?? throw new IOException("Linked file " + name + " has no folder to be found in.");
            if (!File.Exists(old))
                throw new IOException("Linked file " + name + " was not found at " + old + ".");
            return Path.GetRelativePath(folder, old).Replace('\\', '/');
        }

        // the kept analyses follow their source page when a save gives it a new link (packed into a .rsx, or a
        // .rsc written in another folder), so a later run of the page still replaces the older one; a run of a
        // page no longer on the card is dropped (FORMAT.md, "Kept page analyses": it can be made again)
        private void MoveAnalyses(List<SourceMove> moves)
        {
            List<string> names = new(_analyses.Keys);
            for (int i = 0; i < names.Count; i++)
            {
                JsonNode? root;
                try
                {
                    root = JsonNode.Parse(_analyses[names[i]]);
                }
                catch (System.Text.Json.JsonException)
                {
                    // not a kept run this program can read: kept as it is, the analyser refuses it when used
                    continue;
                }
                JsonObject? source = root?["source"] as JsonObject;
                if (source == null)
                    continue;
                string? file = source["file"]?.GetValue<string>();
                int? page = source["pdfPage"]?.GetValue<int>();
                int found = -1;
                for (int k = 0; k < moves.Count && found < 0; k++)
                {
                    if (moves[k].OldFile == file && moves[k].OldPage == page)
                        found = k;
                }
                if (found < 0)
                {
                    _analyses.Remove(names[i]);
                    continue;
                }
                SourceMove m = moves[found];
                if (m.NewFile == file && m.NewPage == page)
                    continue;
                source["file"] = m.NewFile;
                if (m.NewPage == null)
                    source.Remove("pdfPage");
                else
                    source["pdfPage"] = m.NewPage.Value;
                _analyses[names[i]] = Encoding.UTF8.GetBytes(root!.ToJsonString(new System.Text.Json.JsonSerializerOptions { WriteIndented = true }));
            }
        }

        // the side folder of a .rsc: SHEETNAME-files
        private static string SideFolder(string sheetPath) => Path.GetFileNameWithoutExtension(sheetPath) + "-files";

        // the kept analyses of a .rsc: written into dir, and a .json there that is no longer kept
        // (a page run again, or removed) is deleted, so reopening never brings back an old run
        private void WriteAnalyses(string dir)
        {
            if (Directory.Exists(dir))
            {
                string[] old = Directory.GetFiles(dir, "*.json");
                for (int i = 0; i < old.Length; i++)
                {
                    if (!_analyses.ContainsKey(AnalysisFolder + Path.GetFileName(old[i])))
                        File.Delete(old[i]);
                }
            }
            if (_analyses.Count == 0)
                return;
            Directory.CreateDirectory(dir);
            // a dictionary has no index, so foreach walks it
            foreach (KeyValuePair<string, byte[]> e in _analyses)
                File.WriteAllBytes(Path.Combine(dir, e.Key.Substring(AnalysisFolder.Length)), e.Value);
        }

        private byte[] Need(string name) => Read(name) ?? throw new IOException("Linked file " + name + " was not found" + (PathOf(name) is string p ? " at " + p : "") + ".");

        private static string FileName(string name)
        {
            int slash = Math.Max(name.LastIndexOf('/'), name.LastIndexOf('\\'));
            return slash < 0 ? name : name.Substring(slash + 1);
        }

        // two files of the same name get -2, -3 ... before the ending
        private static string Unique(Dictionary<string, byte[]> taken, string name)
        {
            if (!taken.ContainsKey(name))
                return name;
            string stem = name.Substring(0, name.Length - Path.GetExtension(name).Length);
            string ext = Path.GetExtension(name);
            for (int n = 2; ; n++)
            {
                string candidate = stem + "-" + n.ToString(System.Globalization.CultureInfo.InvariantCulture) + ext;
                if (!taken.ContainsKey(candidate))
                    return candidate;
            }
        }

        private static void WriteEntry(ZipArchive zip, string name, byte[] data, CompressionLevel level)
        {
            ZipArchiveEntry entry = zip.CreateEntry(name, level);
            using Stream s = entry.Open();
            s.Write(data, 0, data.Length);
        }

        // a source page's link and PDF page before a save, and after it
        private readonly record struct SourceMove(string OldFile, int? OldPage, string? NewFile = null, int? NewPage = null);
    }
}
