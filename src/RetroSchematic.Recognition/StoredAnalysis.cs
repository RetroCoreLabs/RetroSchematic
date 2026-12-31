//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using System.Text.Json.Serialization;
using System.Text.Json.Serialization.Metadata;
using RetroSchematic.Model;

namespace RetroSchematic.Recognition
{
    /// <summary>
    /// Keeps the page analyser's result in the sheet's own files (docs/FORMAT.md, "Kept page
    /// analyses"), so reopening the sheet does not need a new run. One JSON file per analysed page
    /// picture, named by the picture's SHA-256. The file records everything the result depends on:
    /// the picture's hash, the three model files' hashes, the analyser's version, the board grid,
    /// the drawing style asked for, the detector threshold, whether the page turn was looked for, and
    /// a hash of the chip names the catalogue knew. A kept analysis is used only when every one of
    /// these is the same now; otherwise it is refused with the reason, never reused.
    /// </summary>
    public static partial class StoredAnalysis
    {
        /// <summary>
        /// The version of the analyser's steps. Raise it whenever <see cref="PageAnalyser"/> or the
        /// code it runs changes what it finds; the test <c>StoredAnalysisTests</c> keeps a hash of
        /// those source files beside this number and fails when they change without a decision.
        /// </summary>
        public const int AnalyserVersion = 10;

        /// <summary>
        /// The format name written in every kept analysis file.
        /// </summary>
        public const string FormatName = "retroschematic-page-analysis";

        /// <summary>
        /// The version of the kept analysis file's own layout.
        /// </summary>
        public const int FormatVersion = 1;

        /// <summary>
        /// The model files the analyser loads, in the order their hashes are written.
        /// </summary>
        public static readonly string[] ModelFiles = { "det-L3.onnx", "det-A.onnx", "letters-A.onnx" };

        private static readonly JsonSerializerOptions s_options = new()
        {
            PropertyNamingPolicy = JsonNamingPolicy.CamelCase,
            WriteIndented = true,
            DefaultIgnoreCondition = JsonIgnoreCondition.WhenWritingNull,
            UnmappedMemberHandling = JsonUnmappedMemberHandling.Disallow,
            // the JSON code made by the compiler (KeptJsonContext below), not reflection
            TypeInfoResolver = KeptJsonContext.Default,
        };

        // the model hashes of each models folder, worked out once (the files are a few MB)
        private static readonly Dictionary<string, string[]> s_modelHashes = new(StringComparer.OrdinalIgnoreCase);
        private static readonly object s_lock = new();

        /// <summary>
        /// What a run on a page picture depends on, worked out before the run (or before a kept one is
        /// used).
        /// </summary>
        /// <param name="picture">
        /// The picture bytes the analyser reads (a PNG or JPEG; a PDF page as rendered for reading).
        /// </param>
        /// <param name="dpi">
        /// The dpi a PDF page was rendered at, or null for a picture source.
        /// </param>
        /// <param name="board">
        /// The board grid.
        /// </param>
        /// <param name="style">
        /// The drawing style asked for, or null for the page-style rule.
        /// </param>
        /// <param name="chipIds">
        /// The chip names the catalogue knows.
        /// </param>
        /// <param name="modelsDir">
        /// The folder with the model files.
        /// </param>
        /// <param name="threshold">
        /// The detector threshold (<see cref="PageAnalyser.Threshold"/>).
        /// </param>
        /// <param name="findTurn">
        /// Whether the page turn is looked for (<see cref="PageAnalyser.FindTurn"/>).
        /// </param>
        /// <returns>
        /// The key.
        /// </returns>
        /// <exception cref="IOException">
        /// A model file cannot be read.
        /// </exception>
        public static AnalysisKey KeyFor(byte[] picture, int? dpi, BoardGrid board, PageStyle? style, IReadOnlyCollection<string> chipIds, string modelsDir, double threshold, bool findTurn)
            => WithLetterNetwork(KeyFor(picture, dpi, board == BoardGrid.Nd100 ? "nd-100" : board == BoardGrid.Nd500 ? "nd-500" : "nord-10", style, chipIds, modelsDir, threshold, findTurn),
                PageAnalyser.RangeOf(board), modelsDir);

        // A board type with a letter network of its own (CodeRange.LetterNetwork): its file is one more
        // model of the run, after the three every run has. A board type whose drawings stack chips into
        // columns (CodeRange.StackedChips) has its chip type notes read with the note network, which is
        // then one more model as well.
        private static AnalysisKey WithLetterNetwork(AnalysisKey key, CodeRange range, string modelsDir)
        {
            if (range.LetterNetwork != null)
                key.Models = WithModel(key.Models, PageAnalyser.LetterNetworkFile(range.LetterNetwork), modelsDir);
            if (range.StackedChips)
                key.Models = WithModel(key.Models, PageAnalyser.NoteNetworkFile, modelsDir);
            return key;
        }

        private static string[] WithModel(string[] have, string file, string modelsDir)
        {
            string[] models = new string[have.Length + 1];
            Array.Copy(have, models, have.Length);
            models[^1] = file + ":" + Hash(File.ReadAllBytes(Path.Combine(modelsDir, file)));
            return models;
        }

        /// <summary>
        /// The key of a run that reads codes in a range from a board type file.
        /// </summary>
        /// <param name="picture">
        /// The page picture's bytes.
        /// </param>
        /// <param name="dpi">
        /// The picture's dpi, or null.
        /// </param>
        /// <param name="range">
        /// The position-code range read.
        /// </param>
        /// <param name="style">
        /// The page style asked for, or null.
        /// </param>
        /// <param name="chipIds">
        /// The catalogue chip ids.
        /// </param>
        /// <param name="modelsDir">
        /// The model folder.
        /// </param>
        /// <param name="threshold">
        /// The detector threshold.
        /// </param>
        /// <param name="findTurn">
        /// Whether the page turn is looked for.
        /// </param>
        /// <returns>
        /// The key; its board text is the range, such as <c>1-35 ABCDEFGHJ</c>.
        /// </returns>
        public static AnalysisKey KeyFor(byte[] picture, int? dpi, CodeRange range, PageStyle? style, IReadOnlyCollection<string> chipIds, string modelsDir, double threshold, bool findTurn)
        {
            ArgumentNullException.ThrowIfNull(range);
            return WithLetterNetwork(KeyFor(picture, dpi, range.ToString(), style, chipIds, modelsDir, threshold, findTurn), range, modelsDir);
        }

        private static AnalysisKey KeyFor(byte[] picture, int? dpi, string board, PageStyle? style, IReadOnlyCollection<string> chipIds, string modelsDir, double threshold, bool findTurn)
        {
            ArgumentNullException.ThrowIfNull(picture);
            ArgumentNullException.ThrowIfNull(chipIds);
            List<string> ids = new(chipIds);
            ids.Sort(StringComparer.Ordinal);
            return new AnalysisKey
            {
                Image = Hash(picture),
                Dpi = dpi,
                Models = ModelHashes(modelsDir),
                Analyser = AnalyserVersion,
                Board = board,
                Style = style == null ? null : style == PageStyle.Cad ? "cad" : "hand",
                Threshold = threshold,
                FindTurn = findTurn,
                Catalogue = Hash(Encoding.UTF8.GetBytes(string.Join("\n", ids))),
            };
        }

        /// <summary>
        /// The held-file name the analysis of a picture is kept under.
        /// </summary>
        /// <param name="key">
        /// The key of the run.
        /// </param>
        /// <returns>
        /// The name, such as <c>analysis/3fa0...e1.json</c>.
        /// </returns>
        public static string NameOf(AnalysisKey key) => SheetAttachments.AnalysisFolder + key.Image + ".json";

        /// <summary>
        /// Keeps an analysis in the sheet's files under <see cref="NameOf"/>. An older analysis of the
        /// same source page (same file and PDF page) is removed, so a page keeps only its last run.
        /// </summary>
        /// <param name="files">
        /// The sheet's files.
        /// </param>
        /// <param name="key">
        /// The key of the run.
        /// </param>
        /// <param name="analysis">
        /// The result.
        /// </param>
        /// <param name="sourceFile">
        /// The source page's file link, for people reading the file and for removing an older run.
        /// </param>
        /// <param name="pdfPage">
        /// The source's PDF page, or null.
        /// </param>
        /// <param name="made">
        /// When the run was made.
        /// </param>
        /// <returns>
        /// The name it is kept under.
        /// </returns>
        public static string Keep(SheetAttachments files, AnalysisKey key, PageAnalysis analysis, string sourceFile, int? pdfPage, DateTimeOffset made)
        {
            ArgumentNullException.ThrowIfNull(files);
            ArgumentNullException.ThrowIfNull(analysis);
            string name = NameOf(key);
            List<string> old = new(files.AnalysisNames);
            for (int i = 0; i < old.Count; i++)
            {
                if (old[i] == name)
                    continue;
                KeptFile? k = Parse(files.ReadAnalysis(old[i]));
                if (k != null && k.Source.File == sourceFile && k.Source.PdfPage == pdfPage)
                    files.RemoveAnalysis(old[i]);
            }

            KeptFile f = new()
            {
                Format = FormatName,
                Version = FormatVersion,
                Made = made.ToString("yyyy-MM-ddTHH:mm:sszzz", CultureInfo.InvariantCulture),
                Source = new KeptSource { File = sourceFile, PdfPage = pdfPage },
                Key = key,
                Result = new KeptResult
                {
                    Style = analysis.Style == PageStyle.Cad ? "cad" : "hand",
                    Detector = analysis.Detector,
                    TurnCw = analysis.TurnCw,
                    Scale = analysis.Scale,
                    LetterSize = analysis.LetterSize,
                    Pieces = analysis.Pieces,
                    Milliseconds = analysis.Milliseconds,
                    Finds = analysis.Finds,
                },
            };
            files.PutAnalysis(name, JsonSerializer.SerializeToUtf8Bytes(f, (JsonTypeInfo<KeptFile>)s_options.GetTypeInfo(typeof(KeptFile))));
            return name;
        }

        /// <summary>
        /// The kept analysis for a run's key, when there is one and it fits the key exactly.
        /// </summary>
        /// <param name="files">
        /// The sheet's files.
        /// </param>
        /// <param name="key">
        /// The key the run would have now.
        /// </param>
        /// <param name="why">
        /// Why a kept analysis was refused (another model, analyser, grid ...), or null when none
        /// was kept for this picture or it was used.
        /// </param>
        /// <param name="made">
        /// When the kept run was made (the text written), or null.
        /// </param>
        /// <returns>
        /// The analysis, or null.
        /// </returns>
        public static PageAnalysis? Find(SheetAttachments files, AnalysisKey key, out string? why, out string? made)
        {
            ArgumentNullException.ThrowIfNull(files);
            why = null;
            made = null;
            byte[]? bytes = files.ReadAnalysis(NameOf(key));
            if (bytes == null)
                return null;
            KeptFile? f = Parse(bytes);
            if (f == null)
            {
                why = "the kept analysis file cannot be read";
                return null;
            }
            why = Differs(f.Key, key);
            if (why != null)
                return null;
            made = f.Made;
            PageAnalysis a = new()
            {
                Style = f.Result.Style == "cad" ? PageStyle.Cad : PageStyle.Hand,
                Detector = f.Result.Detector,
                TurnCw = f.Result.TurnCw,
                Scale = f.Result.Scale,
                LetterSize = f.Result.LetterSize,
                Pieces = f.Result.Pieces,
                Milliseconds = f.Result.Milliseconds,
            };
            a.Finds.AddRange(f.Result.Finds);
            return a;
        }

        /// <summary>
        /// The SHA-256 of each model file, in <see cref="ModelFiles"/> order, lower-case hex.
        /// </summary>
        /// <param name="modelsDir">
        /// The folder with the model files.
        /// </param>
        /// <returns>
        /// The hashes, "name:hash" each.
        /// </returns>
        /// <exception cref="IOException">
        /// A model file cannot be read.
        /// </exception>
        public static string[] ModelHashes(string modelsDir)
        {
            string full = Path.GetFullPath(modelsDir);
            lock (s_lock)
            {
                if (s_modelHashes.TryGetValue(full, out string[]? done))
                    return (string[])done.Clone();
                string[] h = new string[ModelFiles.Length];
                for (int i = 0; i < ModelFiles.Length; i++)
                    h[i] = ModelFiles[i] + ":" + Hash(File.ReadAllBytes(Path.Combine(full, ModelFiles[i])));
                s_modelHashes[full] = h;
                return (string[])h.Clone();
            }
        }

        /// <summary>
        /// The SHA-256 of some bytes, lower-case hex.
        /// </summary>
        /// <param name="bytes">
        /// The bytes.
        /// </param>
        /// <returns>
        /// 64 hex digits.
        /// </returns>
        public static string Hash(byte[] bytes) => Convert.ToHexStringLower(SHA256.HashData(bytes));

        // the first thing that differs between a kept key and the key now, in plain words; null when
        // they are the same
        private static string? Differs(AnalysisKey kept, AnalysisKey now)
        {
            if (kept.Image != now.Image || kept.Dpi != now.Dpi)
                return "it was made from another picture of the page";
            if (kept.Analyser != now.Analyser)
                return "it was made by analyser version " + kept.Analyser.ToString(CultureInfo.InvariantCulture) + ", this program has version " + now.Analyser.ToString(CultureInfo.InvariantCulture);
            if (kept.Models.Length != now.Models.Length)
                return "it was made with other model files";
            for (int i = 0; i < now.Models.Length; i++)
            {
                if (kept.Models[i] != now.Models[i])
                    return "it was made with another " + now.Models[i].Substring(0, now.Models[i].IndexOf(':'));
            }
            if (kept.Board != now.Board)
                return "it was read on the " + kept.Board + " board grid";
            if (kept.Style != now.Style)
                return "it was run with another drawing style";
            if (kept.Threshold != now.Threshold || kept.FindTurn != now.FindTurn)
                return "it was run with other analyser settings";
            if (kept.Catalogue != now.Catalogue)
                return "the chip catalogue has changed since";
            return null;
        }

        private static KeptFile? Parse(byte[]? bytes)
        {
            if (bytes == null)
                return null;
            try
            {
                KeptFile? f = JsonSerializer.Deserialize(bytes, (JsonTypeInfo<KeptFile>)s_options.GetTypeInfo(typeof(KeptFile)));
                return f != null && f.Format == FormatName && f.Version == FormatVersion ? f : null;
            }
            catch (JsonException)
            {
                // a damaged or foreign file is not used; Find says so
                return null;
            }
        }

        // the file as written (docs/FORMAT.md, "Kept page analyses")
        // The kept file's JSON code, written by the compiler so a trimmed download still reads it.
        [JsonSerializable(typeof(KeptFile))]
        private sealed partial class KeptJsonContext : JsonSerializerContext
        {
        }

        private sealed class KeptFile
        {
            public string Format { get; set; } = "";

            public int Version { get; set; }

            public string Made { get; set; } = "";

            public KeptSource Source { get; set; } = new();

            public AnalysisKey Key { get; set; } = new();

            public KeptResult Result { get; set; } = new();
        }

        private sealed class KeptSource
        {
            public string File { get; set; } = "";

            public int? PdfPage { get; set; }
        }

        private sealed class KeptResult
        {
            public string Style { get; set; } = "";

            public string Detector { get; set; } = "";

            public int TurnCw { get; set; }

            public double Scale { get; set; }

            public double LetterSize { get; set; }

            public int Pieces { get; set; }

            public long Milliseconds { get; set; }

            public List<PageFind> Finds { get; set; } = new();
        }
    }
}
