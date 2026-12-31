//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using System.Runtime.CompilerServices;
using System.Text;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Recognition;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// Kept page analyses (docs/FORMAT.md, "Kept page analyses"): a run is kept in the sheet's
    /// files, written with a .rsc (in SHEETNAME-files/analysis/) and a .rsx (zip entries), read back
    /// on open, and refused - never reused - when the picture, a model file, the analyser version,
    /// the board grid or the catalogue differ.
    /// </summary>
    [TestFixture]
    public class StoredAnalysisTests
    {
        // the analyser's source files and the SHA-256 of their text (LF line ends) at
        // StoredAnalysis.AnalyserVersion; a change to them must raise the version (or show that
        // the finds stay the same) and then update this hash.
        // 2026-12-10: PageAnalysis.Words and WordsAtLargerScale added (the words read are kept for
        // measuring, B40); the finds stay the same: ReaderQualityTests gave the same 181 boxes, 121
        // codes (63 right) and 5 types before and after, so the version stays
        // 2026-12-10 (later): PageWork.Read made internal so ReaderQualityTests can read each code
        // box (B40); no behaviour change, the finds stay the same (63 of 121 codes right), version stays
        // 2026-12-10 (version 3): a code stacked number-over-letter takes the whole run of digits
        // from its leftmost piece (no wider-than-tall piece in it), and a gate other than a buffer
        // with no code from any code box reads the inside of its own box (NORD-10 codes written
        // inside small gates, B40); the finds change: NORD-10 five cards 151 -> 158 of 220 codes
        // right, card 3094 63 -> 65, 2A50 keeps every prototype code and 8 code-less gates get one
        // 2026-12-10 (version 4): a chip also reads the inside of its own box (NORD-10 codes
        // written inside chips), and in SetCode a code that is another with an extra leading digit
        // wins when within 0.5 of its score (scores are averages per piece, which favoured "4B" over
        // "14B"); NORD-10 five cards 158 -> 166 of 220, card 3094 65 -> 74, 2A50 1D -> 11D (right)
        // and 3D -> 13D (both wrong, it is 13A)
        // 2026-12-10 (version 5): with the chip catalogue given, gates without a type take the one
        // parts-list type of the detector's gate kind (PartsListTypes); NORD-10 five cards chip
        // types right 14 -> 36 of 198
        // 2026-12-10 (version 6): a parts-list line read as one word ("2PK7408", card 1041) gives
        // the type after the PK; PartsListTypes.cs added to the hashed files (version 5 missed it);
        // NORD-10 five cards chip types right 36 -> 52 of 198
        // 2026-12-10 (version 7): the parts list is also looked for among words read with the page
        // 1.6 times larger (lists are written small); NORD-10 five cards chip types right 52 -> 66
        // of 198, wrong 13 -> 13; card 1056 right 7 -> 4 because its list now shows both 74132 and
        // 7438 (both NAND), so its NAND gates are left empty instead of guessed
        // same day, still version 7: a chip type made from two digits counts only when it is on the
        // page's parts list (pin "11" gave 7411), and a lone "74" never becomes the 7474; NORD-10
        // five cards chip types wrong 13 -> 7, right stays 66
        // 2026-12-10 (version 8): a buffer gate takes a listed type whose gates are all buffers or
        // whose catalogue title says line driver (ND draws each 8831 channel as a buffer gate);
        // NORD-10 five cards chip types right 66 -> 97 of 198, wrong 7 -> 8
        // 2026-12-10 (version 9): a chip or gate still without a type takes the type its drawn
        // shape shows (new chip type network models/types-A.onnx, TypeNet.cs added to the hashed
        // files), when at least 95 % sure and on the parts list; right 97 -> 100, wrong stays 8
        // 2026-12-26 (version 10), on the owner's word: the chip type network is models/types-B.onnx
        // (five hand-read cards: 162 of 171 known boxes right, types-A 105 of 162), and a type drawn
        // as the same box as another type (models/types-B-alike.txt: 8123 and 74157) is never
        // taken from the network. The symbol finder det-L3.onnx is round R001 from the same day;
        // its file is in the stored key by its own hash (StoredAnalysis.ModelFiles)
        // 2026-12-30 (version stays 10): the ND-500 board grid was added (BoardGrid.Nd500, numbers
        // 1-34 and letters A-H, and PageAnalyser.GridOf, which picks the grid from the card's bus).
        // A NORD-10 or ND-100 page is read exactly as before, and no ND-500 page had a stored
        // reading, so nothing stored can differ from a new run
        // 2026-12-30 (version stays 10): columns of chips are split into their chips, and the code
        // written in each part is read (ChipStacks.cs, now one of the sources; PageWork.SplitStacks),
        // only for a board type marked stackedChips, which is the ND-500 type alone. A NORD-10 or
        // ND-100 page takes none of the new steps, and still no ND-500 page has a stored reading
        // 2026-12-31 (version stays 10): a board type can name its letter network (letters-B for the
        // ND-500 type; PageAnalyser.LettersFor), and a stored reading's key then holds that file too.
        // Six NORD-10 and ND-100 pages were read before and after and gave the same finds
        // 2026-12-31 (version stays 10): on a board type marked stackedChips (the ND-500 type alone)
        // a chip's type is read from the note under the chip or its column (TypeNotes.cs, now one of
        // the sources; PageWork.TypeFromFootNote, with the network notes-A, whose file is in the
        // stored key of such a page) and from nothing else: the words in a box there are pin numbers
        // and the drawn shape of a part of a column says nothing. A NORD-10 or ND-100 page takes none
        // of the new steps: six of them were read before and after and gave the same finds
        // 2026-12-31 (version stays 10): a type note of two lines ("74S182/" over "74F182") is read
        // as a pair (TypeNotes.FindLines, ReadPair), and a note's reading is dropped under a higher
        // floor (-0.6); both only on the path of a board type with stackedChips
        // 2026-12-31 (version stays 10): a type note is also looked for beside the box's lower right
        // corner (TypeNotes.FindAtCorner), and what became of each note looked for is kept
        // (PageAnalysis.TypeNotes); again only on the path of a board type with stackedChips, and no
        // ND-500 card has a kept reading
        // 2026-12-31 (version stays 10): a type note that names a part that is not a 74-series chip is
        // read by the whole name of a catalogue chip (TypeNotes.Others, the others of TypeNotes.Read);
        // again only on the path of a board type with stackedChips, and no ND-500 card has a kept reading
        private const string AnalyserSourceHash = "60e6e8c97d263da027a51db0525c55bd3631a05dbd52268a9e93db92d36e075e";

        private static readonly string[] AnalyserSources = { "PageAnalyser.cs", "Networks.cs", "ImageOps.cs", "GreyImage.cs", "PageFind.cs", "PartsListTypes.cs", "TypeNet.cs", "ChipStacks.cs", "TypeNotes.cs" };

        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory,
            "sheets", "nord-10", "1050-sync-modem-buffer.rsc");

        private string _dir = "";

        [SetUp]
        public void MakeFolder()
        {
            _dir = Path.Combine(Path.GetTempPath(), "rsc-kept-" + Guid.NewGuid().ToString("N"));
            Directory.CreateDirectory(_dir);
        }

        [TearDown]
        public void RemoveFolder()
        {
            if (Directory.Exists(_dir))
                Directory.Delete(_dir, true);
        }

        // this source file's path, as the compiler saw it
        private static string ThisFile([CallerFilePath] string here = "") => here;

        private static PageAnalysis Sample()
        {
            PageAnalysis a = new() { Style = PageStyle.Hand, Detector = "det-L3", TurnCw = 0, Scale = 1, LetterSize = 19.5, Pieces = 12, Milliseconds = 4321 };
            a.Finds.Add(new PageFind { Id = 1, Kind = "chip", X = 2219, Y = 1081, Width = 92, Height = 418, Score = 0.909, Code = "15B", CodeScore = 0.8, TypeText = "157", TypeId = "74157" });
            a.Finds.Add(new PageFind { Id = 2, Kind = "circle", X = 10, Y = 20, Width = 30, Height = 30, Score = 0.5 });
            return a;
        }

        private static AnalysisKey Key(byte[] picture, string modelsDir, BoardGrid board = BoardGrid.Nord10, string[]? ids = null)
            => StoredAnalysis.KeyFor(picture, null, board, null, ids ?? new[] { "74157", "7400" }, modelsDir, PageAnalyser.DefaultThreshold, true);

        private string FakeModels(string tag)
        {
            string d = Path.Combine(_dir, "models-" + tag);
            Directory.CreateDirectory(d);
            for (int i = 0; i < StoredAnalysis.ModelFiles.Length; i++)
                File.WriteAllText(Path.Combine(d, StoredAnalysis.ModelFiles[i]), StoredAnalysis.ModelFiles[i] + tag);
            return d;
        }

        [Test]
        public void AKeptRunComesBackWithEveryFind()
        {
            SheetAttachments files = new();
            byte[] picture = Encoding.ASCII.GetBytes("a page");
            AnalysisKey key = Key(picture, PageAnalyser.DefaultModelsDir);
            string name = StoredAnalysis.Keep(files, key, Sample(), "sources/p.png", null, new DateTimeOffset(2026, 11, 29, 12, 0, 0, TimeSpan.Zero));
            Assert.That(name, Is.EqualTo("analysis/" + StoredAnalysis.Hash(picture) + ".json"));
            PageAnalysis? back = StoredAnalysis.Find(files, Key(picture, PageAnalyser.DefaultModelsDir), out string? why, out string? made);
            Assert.That(why, Is.Null);
            Assert.That(made, Is.EqualTo("2026-11-29T12:00:00+00:00"));
            Assert.That(back, Is.Not.Null);
            Assert.That(back!.Finds, Has.Count.EqualTo(2));
            PageFind f = back.Finds[0];
            Assert.That((f.Id, f.Kind, f.X, f.Y, f.Width, f.Height, f.Score, f.Code, f.TypeId, f.TypeText, f.IsSure),
                Is.EqualTo((1, "chip", 2219, 1081, 92, 418, 0.909, "15B", "74157", "157", true)));
            Assert.That((back.Detector, back.Pieces, back.Milliseconds, back.LetterSize), Is.EqualTo(("det-L3", 12, 4321L, 19.5)));
        }

        [Test]
        public void AnotherPictureFindsNothingKept()
        {
            SheetAttachments files = new();
            StoredAnalysis.Keep(files, Key(Encoding.ASCII.GetBytes("a page"), PageAnalyser.DefaultModelsDir), Sample(), "sources/p.png", null, DateTimeOffset.Now);
            Assert.That(StoredAnalysis.Find(files, Key(Encoding.ASCII.GetBytes("another page"), PageAnalyser.DefaultModelsDir), out string? why, out _), Is.Null);
            Assert.That(why, Is.Null, "no run is kept for that picture");
        }

        [Test]
        public void AnotherModelFileIsRefused()
        {
            SheetAttachments files = new();
            byte[] picture = Encoding.ASCII.GetBytes("a page");
            StoredAnalysis.Keep(files, Key(picture, FakeModels("one")), Sample(), "sources/p.png", null, DateTimeOffset.Now);
            string other = FakeModels("two");
            Assert.That(StoredAnalysis.Find(files, Key(picture, other), out string? why, out _), Is.Null);
            Assert.That(why, Does.Contain("det-L3.onnx"));
        }

        [Test]
        public void AnotherGridOrCatalogueIsRefused()
        {
            SheetAttachments files = new();
            byte[] picture = Encoding.ASCII.GetBytes("a page");
            StoredAnalysis.Keep(files, Key(picture, PageAnalyser.DefaultModelsDir), Sample(), "sources/p.png", null, DateTimeOffset.Now);
            Assert.That(StoredAnalysis.Find(files, Key(picture, PageAnalyser.DefaultModelsDir, BoardGrid.Nd100), out string? why, out _), Is.Null);
            Assert.That(why, Does.Contain("nord-10 board grid"));
            Assert.That(StoredAnalysis.Find(files, Key(picture, PageAnalyser.DefaultModelsDir, ids: new[] { "74157" }), out why, out _), Is.Null);
            Assert.That(why, Does.Contain("catalogue"));
        }

        [Test]
        public void AnotherAnalyserVersionIsRefused()
        {
            SheetAttachments files = new();
            byte[] picture = Encoding.ASCII.GetBytes("a page");
            AnalysisKey key = Key(picture, PageAnalyser.DefaultModelsDir);
            string name = StoredAnalysis.Keep(files, key, Sample(), "sources/p.png", null, DateTimeOffset.Now);
            // the file as an older program would have written it
            string json = Encoding.UTF8.GetString(files.ReadAnalysis(name)!);
            string old = "\"analyser\": " + StoredAnalysis.AnalyserVersion;
            Assert.That(json, Does.Contain(old));
            files.PutAnalysis(name, Encoding.UTF8.GetBytes(json.Replace(old, "\"analyser\": 0", StringComparison.Ordinal)));
            Assert.That(StoredAnalysis.Find(files, key, out string? why, out _), Is.Null);
            Assert.That(why, Does.Contain("analyser version 0"));
        }

        [Test]
        public void ARunAgainReplacesTheOldRunOfThatPage()
        {
            SheetAttachments files = new();
            StoredAnalysis.Keep(files, Key(Encoding.ASCII.GetBytes("old"), PageAnalyser.DefaultModelsDir), Sample(), "sources/p.png", null, DateTimeOffset.Now);
            StoredAnalysis.Keep(files, Key(Encoding.ASCII.GetBytes("other page"), PageAnalyser.DefaultModelsDir), Sample(), "sources/q.png", null, DateTimeOffset.Now);
            StoredAnalysis.Keep(files, Key(Encoding.ASCII.GetBytes("new"), PageAnalyser.DefaultModelsDir), Sample(), "sources/p.png", null, DateTimeOffset.Now);
            List<string> names = new(files.AnalysisNames);
            names.Sort(StringComparer.Ordinal);
            List<string> want = new()
            {
                "analysis/" + StoredAnalysis.Hash(Encoding.ASCII.GetBytes("new")) + ".json",
                "analysis/" + StoredAnalysis.Hash(Encoding.ASCII.GetBytes("other page")) + ".json",
            };
            want.Sort(StringComparer.Ordinal);
            Assert.That(names, Is.EqualTo(want));
        }

        [TestCase(".rsc")]
        [TestCase(".rsx")]
        public void AKeptRunIsSavedWithTheSheetAndReadBack(string ending)
        {
            SheetEditor e = new(NetlistReader.ReadFile(Sheet2A50), null) { Files = SheetAttachments.Load(Sheet2A50) };
            byte[] picture = e.SourcePicture(1, 300, out int? dpi);
            AnalysisKey key = StoredAnalysis.KeyFor(picture, dpi, BoardGrid.Nord10, null, new[] { "74157" }, PageAnalyser.DefaultModelsDir, PageAnalyser.DefaultThreshold, true);
            string name = StoredAnalysis.Keep(e.Files, key, Sample(), e.Root.Sources![0].File, null, DateTimeOffset.Now);
            e.MarkAnalysisKept();
            Assert.That(e.Modified, Is.True, "a kept run is something to save");
            string path = Path.Combine(_dir, "card" + ending);
            e.Save(path);
            if (ending == ".rsc")
                Assert.That(File.Exists(Path.Combine(_dir, "card-files", "analysis", name.Substring("analysis/".Length))), Is.True);

            SheetAttachments back = SheetAttachments.Load(path);
            Assert.That(new List<string>(back.AnalysisNames), Is.EqualTo(new List<string> { name }));
            Assert.That(back.HeldNames, Has.No.Member(name), "a kept run is not a linked file");
            SheetEditor again = new(NetlistReader.ReadFile(path), null) { Files = back };
            byte[] picture2 = again.SourcePicture(1, 300, out int? dpi2);
            AnalysisKey key2 = StoredAnalysis.KeyFor(picture2, dpi2, BoardGrid.Nord10, null, new[] { "74157" }, PageAnalyser.DefaultModelsDir, PageAnalyser.DefaultThreshold, true);
            Assert.That(StoredAnalysis.Find(back, key2, out string? why, out _)!.Finds, Has.Count.EqualTo(2), why);

            // a run removed is gone from disk too after the next save
            back.RemoveAnalysis(name);
            again.Save(path);
            Assert.That(SheetAttachments.Load(path).AnalysisNames, Is.Empty);
        }

        /// <summary>
        /// A kept run follows its page when a save gives the page a new link (packed into a .rsx), and a run of a
        /// page removed from the card is dropped on the next save.
        /// </summary>
        [Test]
        public void AKeptRunFollowsItsPage_AndGoesWithIt()
        {
            SheetEditor e = new(NetlistReader.ReadFile(Sheet2A50), null) { Files = SheetAttachments.Load(Sheet2A50) };
            byte[] picture = e.SourcePicture(1, 300, out int? dpi);
            AnalysisKey key = StoredAnalysis.KeyFor(picture, dpi, BoardGrid.Nord10, null, new[] { "74157" }, PageAnalyser.DefaultModelsDir, PageAnalyser.DefaultThreshold, true);
            string name = StoredAnalysis.Keep(e.Files, key, Sample(), e.Root.Sources![0].File, e.Root.Sources[0].PdfPage, DateTimeOffset.Now);
            e.MarkAnalysisKept();
            string path = Path.Combine(_dir, "packed.rsx");
            e.Save(path);

            SheetAttachments back = SheetAttachments.Load(path);
            Netlist packed = NetlistReader.ReadFile(path);
            string kept = Encoding.UTF8.GetString(back.ReadAnalysis(name)!);
            Assert.That(kept, Does.Contain("\"file\": \"" + packed.Sources![0].File + "\""), "the run names the page's link inside the .rsx");

            // a run of a page that is not on the card (removed since): dropped on save, the page's own run stays
            string gone = StoredAnalysis.Keep(back, Key(Encoding.ASCII.GetBytes("a removed page"), PageAnalyser.DefaultModelsDir), Sample(), "sources/removed.png", null, DateTimeOffset.Now);
            SheetEditor again = new(packed, null) { Files = back };
            again.MarkAnalysisKept();
            again.Save(path);
            Assert.That(new List<string>(SheetAttachments.Load(path).AnalysisNames), Is.EqualTo(new List<string> { name }), "only the run of a page on the card stays, not " + gone);
        }

        [Test]
        public void AKeptRunNamesOnlyTheAnalysisFolder()
        {
            SheetAttachments files = new();
            Assert.Throws<ArgumentException>(() => files.PutAnalysis("sources/x.json", new byte[1]));
            Assert.Throws<ArgumentException>(() => files.PutAnalysis("analysis/a/b.json", new byte[1]));
        }

        [Test]
        public void TheAnalyserSourcesMatchTheVersion()
        {
            string dir = Path.GetFullPath(Path.Combine(Path.GetDirectoryName(ThisFile())!, "..", "..", "RetroSchematic.Recognition"));
            StringBuilder all = new();
            for (int i = 0; i < AnalyserSources.Length; i++)
                all.Append(AnalyserSources[i]).Append('\n').Append(File.ReadAllText(Path.Combine(dir, AnalyserSources[i])).Replace("\r\n", "\n", StringComparison.Ordinal));
            string hash = StoredAnalysis.Hash(Encoding.UTF8.GetBytes(all.ToString()));
            Assert.That(hash, Is.EqualTo(AnalyserSourceHash),
                "The analyser's source changed. If what it finds can change, raise StoredAnalysis.AnalyserVersion; then put this hash here.");
            Assert.That(StoredAnalysis.AnalyserVersion, Is.EqualTo(10));
        }
    }
}
