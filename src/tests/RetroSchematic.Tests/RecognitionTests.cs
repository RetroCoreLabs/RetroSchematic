//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using System.Text.Json;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Recognition;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The page analyser (RetroSchematic.Recognition, src/models/README.md) against the offline
    /// Python prototype it is ported from. The prototype's numbers are in Data/p64-prototype.json:
    /// made by running the prototype on the 2A50 page (NORD-10 drawings page 64, the source page
    /// stored with sheet 2A50) with the detector only (DETMODE=replace FIX6 FIX7 FIX10 FIX11, det-L3,
    /// letters-A, threshold 0.3). The page was never used to train any of the networks.
    /// </summary>
    /// <remarks>
    /// These tests prove that the program's code does what the prototype's code did, so they run
    /// on the networks the prototype's numbers were made with, whatever the program uses today:
    /// the hand-drawn page finder of before round R001 (<c>models/det-L3-before-R001.onnx</c>)
    /// and the chip type network of 2026-12-10 (<c>models/types-A.onnx</c>), put under the names
    /// the program loads in a folder of their own (<see cref="Load"/>). On 2026-12-26 the owner
    /// put round R001 and <c>types-B</c> in use; with those the page gives 25 chips and 71 gates
    /// where the prototype's file has 19 and 74, and no script in the repository makes that file
    /// again. What the networks in use find is pinned in <c>McpReadingTests</c> and measured on
    /// the kept-out pages in <c>models/README.md</c>.
    /// </remarks>
    [TestFixture]
    public class RecognitionTests
    {
        private static readonly string PagePng = Path.Combine(TestContext.CurrentContext.TestDirectory,
            "sheets", "nord-10", "1050-sync-modem-buffer-files", "sources", "2A50-sync-modem-buffer-1050-p64.png");

        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory,
            "sheets", "nord-10", "1050-sync-modem-buffer.rsc");

        private static PageAnalyser? analyser;
        private static GreyImage? page;
        private static JsonElement proto;
        private static string? frozenModels;

        [OneTimeSetUp]
        public void Load()
        {
            // the networks of the prototype's day, under the names the program loads (class remarks)
            string models = PageAnalyser.DefaultModelsDir;
            frozenModels = Path.Combine(Path.GetTempPath(), "retroschematic-prototype-models-" + Guid.NewGuid().ToString("N"));
            Directory.CreateDirectory(frozenModels);
            File.Copy(Path.Combine(models, "det-L3-before-R001.onnx"), Path.Combine(frozenModels, "det-L3.onnx"));
            File.Copy(Path.Combine(models, "det-A.onnx"), Path.Combine(frozenModels, "det-A.onnx"));
            File.Copy(Path.Combine(models, "letters-A.onnx"), Path.Combine(frozenModels, "letters-A.onnx"));
            File.Copy(Path.Combine(models, "types-A.onnx"), Path.Combine(frozenModels, TypeNet.ModelFile));
            File.Copy(Path.Combine(models, "types-A.txt"), Path.Combine(frozenModels, Path.ChangeExtension(TypeNet.ModelFile, ".txt")));
            analyser = new PageAnalyser(frozenModels);
            page = GreyImage.FromFile(PagePng);
            proto = JsonDocument.Parse(File.ReadAllText(Path.Combine(TestContext.CurrentContext.TestDirectory, "Data", "p64-prototype.json"))).RootElement;
        }

        [OneTimeTearDown]
        public void Unload()
        {
            analyser?.Dispose();
            if (frozenModels != null && Directory.Exists(frozenModels))
                Directory.Delete(frozenModels, true);
        }

        /// <summary>
        /// The prototype's test crop: rows 1000-1511, columns 2000-2511 of the page.
        /// </summary>
        private static GreyImage Crop()
        {
            byte[] c = new byte[512 * 512];
            for (int y = 0; y < 512; y++)
            {
                Array.Copy(page!.Pixels, ((1000 + y) * page.Width) + 2000, c, y * 512, 512);
            }

            return new GreyImage(512, 512, c);
        }

        [Test]
        public void ThePageReadsAsTheGreyThePrototypeRead()
        {
            Assert.That(page!.Width, Is.EqualTo(3507));
            Assert.That(page.Height, Is.EqualTo(2496));
            ImageOps.OtsuInk(page, out int t);
            Assert.That(t, Is.EqualTo(proto.GetProperty("otsu").GetDouble()));
            Assert.That(PageAnalyser.LetterSize(page), Is.EqualTo(proto.GetProperty("letter_size").GetDouble()));
        }

        [Test]
        public void RotateTurnsByQuarterTurnsAndRefusesAnyOtherAngle()
        {
            // 3 x 2:  1 2 3 / 4 5 6
            GreyImage g = new GreyImage(3, 2, new byte[] { 1, 2, 3, 4, 5, 6 });
            GreyImage cw = g.Rotate(90);
            Assert.That(cw.Width, Is.EqualTo(2));
            Assert.That(cw.Height, Is.EqualTo(3));
            Assert.That(cw.Pixels, Is.EqualTo(new byte[] { 4, 1, 5, 2, 6, 3 }));
            Assert.That(g.Rotate(-90).Pixels, Is.EqualTo(g.Rotate(270).Pixels));
            Assert.That(g.Rotate(270).Pixels, Is.EqualTo(new byte[] { 3, 6, 2, 5, 1, 4 }));
            Assert.That(g.Rotate(180).Pixels, Is.EqualTo(new byte[] { 6, 5, 4, 3, 2, 1 }));
            Assert.That(g.Rotate(360), Is.SameAs(g));
            Assert.Throws<ArgumentException>(() => g.Rotate(45));
        }

        [Test]
        public void OpeningABarShiftsTheRunOnePixelAsOpenCvDoes()
        {
            // measured with OpenCV 4: a run at 5..69 opened with a 60-long bar comes out at 6..70
            byte[] m = new byte[100];
            for (int i = 5; i <= 69; i++)
            {
                m[i] = 255;
            }

            byte[] o = ImageOps.OpenBar(m, 100, 1, 60, true);
            Assert.That(o[5], Is.EqualTo(0));
            Assert.That(o[6], Is.EqualTo(255));
            Assert.That(o[70], Is.EqualTo(255));
            Assert.That(o[71], Is.EqualTo(0));
        }

        [Test]
        public void LetterPiecesAndStyleMeasuresMatchThePrototype()
        {
            List<Blob> pcs = PageAnalyser.PageWork.LetterPieces(page!);
            Assert.That(pcs.Count, Is.EqualTo(proto.GetProperty("pieces_of").GetInt32()));
            PageAnalyser.PageWork w = new PageAnalyser.PageWork(page!, analyser!.Letters, BoardGrid.Nord10);
            (double spread, double thick) = w.StyleMeasures();
            Assert.That(spread, Is.EqualTo(proto.GetProperty("spread").GetDouble()).Within(1e-9));
            Assert.That(thick, Is.EqualTo(proto.GetProperty("thick").GetDouble()).Within(1e-9));
            Assert.That(PageAnalyser.StyleOf(w), Is.EqualTo(PageStyle.Hand));
        }

        [Test]
        public void HandDetectorOnTheCropGivesThePrototypesShapeAndFinds()
        {
            CheckDetector(analyser!.HandDetector, "crop_dets");
        }

        [Test]
        public void CadDetectorOnTheCropGivesThePrototypesShapeAndFinds()
        {
            CheckDetector(analyser!.CadDetector, "crop_dets_A");
        }

        private static void CheckDetector(SymbolDetector d, string key)
        {
            List<Detection> found = d.Detect(Crop(), 0.3);
            Assert.That(d.LastShape, Is.EqualTo((14, 128, 128)));
            JsonElement want = proto.GetProperty(key);

            // the prototype's five strongest finds are all here, same class, box within a pixel
            for (int i = 0; i < want.GetArrayLength(); i++)
            {
                JsonElement wv = want[i];
                string cls = wv.GetProperty("cls").GetString()!;
                JsonElement box = wv.GetProperty("box");
                bool hit = false;
                for (int k = 0; k < found.Count && !hit; k++)
                {
                    Detection f = found[k];
                    hit = SymbolDetector.Classes[f.Class] == cls
                        && Math.Abs(f.X - box[0].GetInt32()) <= 1 && Math.Abs(f.Y - box[1].GetInt32()) <= 1
                        && Math.Abs(f.W - box[2].GetInt32()) <= 1 && Math.Abs(f.H - box[3].GetInt32()) <= 1
                        && Math.Abs(f.Score - wv.GetProperty("score").GetDouble()) <= 0.002;
                }

                Assert.That(hit, Is.True, "prototype find " + wv.ToString());
            }

            if (key == "crop_dets")
            {
                Assert.That(found.Count, Is.EqualTo(proto.GetProperty("crop_dets_n").GetInt32()));
            }
        }

        [Test]
        public void LetterNetworkReadsTheCropsLettersAsThePrototypeDid()
        {
            JsonElement want = proto.GetProperty("crop_letters");
            List<(int X, int Y)> cs = new List<(int X, int Y)>();
            for (int i = 0; i < want.GetArrayLength(); i++)
            {
                JsonElement p = want[i].GetProperty("piece");
                cs.Add((p[0].GetInt32() + (p[2].GetInt32() / 2), p[1].GetInt32() + (p[3].GetInt32() / 2)));
            }

            float[] pr = analyser!.Letters.Probabilities(Crop(), cs);
            int nc = LetterNet.Classes.Length;
            Assert.That(pr.Length, Is.EqualTo(cs.Count * nc));
            for (int i = 0; i < cs.Count; i++)
            {
                int best = 0;
                for (int c = 1; c < nc; c++)
                {
                    if (pr[(i * nc) + c] > pr[(i * nc) + best])
                    {
                        best = c;
                    }
                }

                Assert.That(LetterNet.Classes[best], Is.EqualTo(want[i].GetProperty("cls").GetString()), "piece " + i);
                Assert.That(pr[(i * nc) + best], Is.EqualTo(want[i].GetProperty("p").GetDouble()).Within(0.002), "piece " + i);
            }
        }

        [Test]
        public void SnapTakesTheOneNearestCatalogueName()
        {
            HashSet<string> ids = new HashSet<string> { "74157", "74158", "7400" };
            Assert.That(PageAnalyser.Snap("74I57", ids), Is.EqualTo("74157"), "I reads as 1 at no cost");
            Assert.That(PageAnalyser.Snap("7415", ids), Is.EqualTo("7415"), "74157 and 74158 are equally near");
            Assert.That(PageAnalyser.Snap("7400", ids), Is.EqualTo("7400"));
        }

        // gate box corner (x,y) on page 2A50 -> the code analyser version 3 gives where it differs
        // from the prototype (see ThePageIsAnalysedLikeThePrototypeAndQuickly)
        private static readonly Dictionary<string, string> Version3Codes = new()
        {
            { "1572,302", "3B" }, { "2968,1710", "2D" }, { "785,1718", "1A" }, { "782,1808", "1C" }, { "1210,1475", "7B" },
            { "1972,1063", "1D" }, { "1981,204", "7C" }, { "2390,2014", "1D" }, { "2390,2188", "13E" },
            // version 3 also prefers a code with an extra leading digit when almost as sure
            // (2026-12-10): 191,2193 reads 11D where the prototype read 1D - the drawing says 11D,
            // right; 2066,2100 reads 13D where the prototype read 3D - it is the 13A line receiver
            // with its code inside, so both are wrong
            { "191,2193", "11D" }, { "2066,2100", "13D" },
        };

        [Test]
        public void ThePageIsAnalysedLikeThePrototypeAndQuickly()
        {
            ChipCatalog cat = new ChipCatalog(ChipCatalog.Find(Sheet2A50)!);
            PageAnalysis a = analyser!.Analyse(page!, BoardGrid.Nord10, new HashSet<string>(cat.Types()));
            int chips = 0;
            int gates = 0;
            int coded = 0;
            int typed = 0;
            for (int i = 0; i < a.Finds.Count; i++)
            {
                PageFind f = a.Finds[i];
                if (f.Kind == "chip")
                {
                    chips++;
                    typed += f.TypeId != null ? 1 : 0;
                }

                if (f.Kind == "gate")
                {
                    gates++;
                }

                if ((f.Kind == "chip" || f.Kind == "gate") && f.Code != null)
                {
                    coded++;
                }
            }

            int pChips = proto.GetProperty("chips").GetArrayLength();
            int pGates = proto.GetProperty("gates").GetArrayLength();
            TestContext.Out.WriteLine($"C#: {chips} chips ({typed} typed), {gates} gates, {coded} codes, turn {a.TurnCw}, style {a.Style}, {a.Pieces} pieces, {a.Milliseconds} ms (turn {a.TurnMs}, pieces {a.PiecesMs}, detector {a.DetectMs}); prototype {pChips} chips, {pGates} gates");
            Assert.That(a.TurnCw, Is.EqualTo(0));
            Assert.That(a.Scale, Is.EqualTo(1.0));
            Assert.That(a.Style, Is.EqualTo(PageStyle.Hand));

            // the port finds exactly the prototype's chips and gates
            Assert.That(chips, Is.EqualTo(pChips));
            Assert.That(gates, Is.EqualTo(pGates));
            Assert.That(a.Milliseconds, Is.LessThan(15000), "a few seconds on a desktop CPU");

            // same symbols: every prototype chip and gate has a find of the same kind at the same place
            int sameBox = 0;
            int sameCode = 0;
            int sameType = 0;
            int total = 0;
            List<string> misses = new List<string>();
            string[] kinds = { "chips", "gates" };
            for (int k = 0; k < kinds.Length; k++)
            {
                JsonElement list = proto.GetProperty(kinds[k]);
                for (int i = 0; i < list.GetArrayLength(); i++)
                {
                    total++;
                    JsonElement b = list[i].GetProperty("box");
                    JsonElement r = list[i].GetProperty("ref");
                    bool boxHit = false;
                    for (int j = 0; j < a.Finds.Count; j++)
                    {
                        PageFind f = a.Finds[j];
                        if (f.Kind == kinds[k].TrimEnd('s') && Math.Abs(f.X - b[0].GetInt32()) <= 2 && Math.Abs(f.Y - b[1].GetInt32()) <= 2
                            && Math.Abs(f.Width - b[2].GetInt32()) <= 2 && Math.Abs(f.Height - b[3].GetInt32()) <= 2)
                        {
                            sameBox++;
                            boxHit = true;
                            string? want = r.ValueKind == JsonValueKind.String ? r.GetString() : null;
                            // analyser version 3 (2026-12-10, B40) reads the inside of a gate box that
                            // got no code from any code box; the prototype left these nine gates
                            // without a code. 1A, 1C, 1D, 3B, 7B, 13E are chips of card 1050; 2D and
                            // 7C are not (wrong, kept here so any other change still fails)
                            if (kinds[k] == "gates" && Version3Codes.TryGetValue(b[0].GetInt32() + "," + b[1].GetInt32(), out string? v3))
                            {
                                want = v3;
                            }

                            sameCode += f.Code == want ? 1 : 0;
                            if (f.Code != want)
                            {
                                misses.Add($"code {kinds[k]} {i} box {b}: want {want ?? "null"} got {f.Code ?? "null"}");
                            }

                            if (k == 0)
                            {
                                JsonElement t = list[i].GetProperty("type");
                                string? wt = t.ValueKind == JsonValueKind.String ? t.GetString() : null;
                                sameType += f.TypeId == wt ? 1 : 0;
                                if (f.TypeId != wt)
                                {
                                    misses.Add($"type chips {i} box {b}: want {wt ?? "null"} got {f.TypeId ?? "null"}");
                                }
                            }
                            break;
                        }
                    }

                    if (!boxHit)
                    {
                        misses.Add($"box {kinds[k]} {i} box {b} ref {r}");
                    }
                }
            }

            TestContext.Out.WriteLine($"same box {sameBox} of {total}, same code {sameCode} of {total}, same chip type {sameType} of {pChips}");
            // every prototype symbol must match in box, position code and chip type; each miss is named
            Assert.That(misses, Is.Empty, string.Join("; ", misses));
            Assert.That(sameType, Is.EqualTo(pChips));
            Assert.That(sameBox, Is.EqualTo(total));
            Assert.That(sameCode, Is.EqualTo(total));
        }
    }
}
