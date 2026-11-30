//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using System.Text.Json;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Recognition;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The ND-100 board grid (catalog/boards/nd100-card.json): three generations of numbers
    /// counted from the plug-C corner, the shared letter bands, and card 3207's own letters,
    /// checked against chip bodies measured on the 3207 component photo without the grid
    /// (Data/3207-chip-bodies.json says how).
    /// </summary>
    [TestFixture]
    public class Nd100GridTests
    {
        private static readonly string Catalog = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");
        private static readonly string Sheet3207 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3207-scsi-floppy.rsc");
        private static readonly string Bodies = Path.Combine(TestContext.CurrentContext.TestDirectory, "Data", "3207-chip-bodies.json");

        private static BoardTemplate Nd100() => BoardTemplate.Find(Catalog, "nd100-card")!;

        [Test]
        public void TheThreeGenerations_AndTheSharedLetters_Load()
        {
            BoardTemplate t = Nd100();
            Assert.That(t.Generations!.Count, Is.EqualTo(3));
            GridColumns g5 = t.ColumnsFor("nd100-0.5in")!, g45 = t.ColumnsFor("nd100-0.45in")!, g4 = t.ColumnsFor("nd100-0.4in")!;
            Assert.That((g5.Last, g5.PitchMm), Is.EqualTo((28, 12.70)));
            Assert.That((g45.Last, g45.PitchMm), Is.EqualTo((31, 11.43)));
            Assert.That((g4.Last, g4.PitchMm), Is.EqualTo((35, 10.16)));
            Assert.That(g4.CountFrom, Is.EqualTo("right"), "number 1 is at the plug-C corner");
            Assert.That(t.ColumnsFor(null), Is.Null, "no generation named: no columns");
            Assert.That(t.ColumnsFor("no-such"), Is.Null);
            string letters = "";
            for (int i = 0; i < t.Rows!.Count; i++)
                letters += t.Rows[i].Name;
            Assert.That(letters, Is.EqualTo("ABCDEFGHJ"), "no I");
        }

        [Test]
        public void TheBoardSize_Is367By280_AndEveryNd100CardFileAgrees()
        {
            // owner rule 2026-11-29: all ND-100 bus cards are one size. 75 of the 77 ND-100
            // boards in the ND PCB catalogue are 367 x 280 mm; 3401 and 3402 are boards mounted
            // in a PC with their own type (catalog/boards/nd110-pcx-card.json, B39)
            BoardTemplate t = Nd100();
            Assert.That((t.Size.WidthMm, t.Size.HeightMm), Is.EqualTo((367.0, 280.0)));
            string[] files = Directory.GetFiles(Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100"), "*.rsc");
            int withSize = 0;
            for (int i = 0; i < files.Length; i++)
            {
                Netlist sheet = NetlistReader.ReadFile(files[i]);
                // the rule is for the cards; a backplane is a board of its own size (324409: 98 x 267 mm)
                if (sheet.Io?.Role == CardRole.Backplane)
                    continue;
                BoardSize? s = sheet.Board?.Specifications?.Size;
                if (s == null)
                    continue;
                withSize++;
                Assert.That((s.WidthMm, s.HeightMm), Is.EqualTo((t.Size.WidthMm, t.Size.HeightMm)), files[i]);
            }
            Assert.That(withSize, Is.EqualTo(31), "3004 and 3107 have no size in the catalogue");
        }

        [Test]
        public void ThePcBoards3401And3402_AreTheirOwnBoardType()
        {
            // pcb.json: both '336 x 120 mm', and its text says they are mounted in a PC
            BoardTemplate pc = BoardTemplate.Find(Catalog, "nd110-pcx-card")!;
            Assert.That((pc.Size.WidthMm, pc.Size.HeightMm), Is.EqualTo((336.0, 120.0)));
            Assert.That(pc.Note, Does.Contain("3401").And.Contain("3402"));
            Assert.That(pc.Confidence, Is.EqualTo(Confidence.Read));
            Assert.That(pc.Generations, Is.Null, "no position-code grid is known for them");
            Assert.That(Nd100().Measured, Does.Contain("nd110-pcx-card").And.Not.Contain("taken as wrong"));
        }

        // B39: a true perspective fitted to the four saved corners of the 3207 component photo
        // against the corner blend PcbGrid.ToPhoto uses. If the photo were taken at a slant
        // strong enough to explain the 26-pixel drift, the two would differ by that much.
        [Test]
        public void ThePhotoCorners_ShowNoSlantThatMovesTheGrid()
        {
            Netlist n = NetlistReader.ReadFile(Sheet3207);
            BoardTemplate t = Nd100();
            List<PhotoPoint> pc = n.Photos![0].Corners!;
            GridPoint[] corners = new GridPoint[4];
            for (int i = 0; i < 4; i++)
                corners[i] = new GridPoint(pc[i].X, pc[i].Y);
            double[] h = Homography(corners, t.Size.WidthMm, t.Size.HeightMm);
            double most = 0;
            for (int i = 0; i <= 40; i++)
            {
                for (int j = 0; j <= 40; j++)
                {
                    double u = t.Size.WidthMm * i / 40, v = t.Size.HeightMm * j / 40;
                    GridPoint blend = PcbGrid.ToPhoto(corners, t.Size, false, new GridPoint(u, v));
                    double w = (h[6] * u) + (h[7] * v) + 1;
                    double x = ((h[0] * u) + (h[1] * v) + h[2]) / w, y = ((h[3] * u) + (h[4] * v) + h[5]) / w;
                    most = System.Math.Max(most, System.Math.Sqrt(((x - blend.X) * (x - blend.X)) + ((y - blend.Y) * (y - blend.Y))));
                }
            }
            // measured 2026-11-29: 3.24 pixels at most; the drift B39 is about is 26 pixels
            Assert.That(most, Is.EqualTo(3.24).Within(0.01));
        }

        [Test]
        public void NumberOne_IsAtThePlugCEnd_CountingAwayFromIt()
        {
            BoardTemplate t = Nd100();
            // number n runs 5.1 + 10.16 (n-1) .. 5.1 + 10.16 n mm from the plug-C end (the right edge)
            Assert.That(PcbGrid.Cell(t, "nd100-0.4in", t.Rows, "1A", out double x, out double y, out double w, out double h), Is.True);
            Assert.That(x, Is.EqualTo(367 - 5.1 - 10.16).Within(1e-9));
            Assert.That(w, Is.EqualTo(10.16).Within(1e-9));
            Assert.That((y, h), Is.EqualTo((0.0, 49.0)));
            Assert.That(PcbGrid.Cell(t, "nd100-0.4in", t.Rows, "35J", out x, out y, out w, out _), Is.True);
            Assert.That(x, Is.EqualTo(367 - 5.1 - (35 * 10.16)).Within(1e-9));
            Assert.That(y, Is.EqualTo(259));
            // a code over two numbers spans both cells, whichever edge they count from
            Assert.That(PcbGrid.Cell(t, "nd100-0.4in", t.Rows, "20-21F", out x, out _, out w, out _), Is.True);
            Assert.That(x, Is.EqualTo(367 - 5.1 - (21 * 10.16)).Within(1e-9));
            Assert.That(w, Is.EqualTo(20.32).Within(1e-9));
            Assert.That(PcbGrid.Cell(t, "nd100-0.4in", t.Rows, "36A", out _, out _, out _, out _), Is.False, "35 is the last number");
            Assert.That(PcbGrid.Cell(t, "nd100-0.5in", t.Rows, "29A", out _, out _, out _, out _), Is.False, "28 is the last number");
        }

        [Test]
        public void TheCodeRange_ComesFromTheBoardType()
        {
            BoardTemplate t = Nd100();
            Assert.That(t.CodeRangeFor("nd100-0.4in", null)!.ToString(), Is.EqualTo("1-35 ABCDEFGHJ"));
            Assert.That(t.CodeRangeFor("nd100-0.45in", null)!.ToString(), Is.EqualTo("1-31 ABCDEFGHJ"));
            Assert.That(t.CodeRangeFor("nd100-0.5in", null)!.ToString(), Is.EqualTo("1-28 ABCDEFGHJ"));
            Assert.That(t.CodeRangeFor(null, null)!.ToString(), Is.EqualTo("1-35 ABCDEFGHJ"), "no generation: every number any generation has");
            Netlist n = NetlistReader.ReadFile(Sheet3207);
            Assert.That(n.Pcb!.Generation, Is.EqualTo("nd100-0.4in"));
            Assert.That(BoardTemplate.CodeRangeOf(Catalog, n)!.ToString(), Is.EqualTo("1-35 ABCDEFGHJ"));
            // a NORD-10 sheet without rows has no letters in its board type file
            Assert.That(BoardTemplate.Find(Catalog, "nord10-card")!.CodeRangeFor(null, null), Is.Null);
        }

        [Test]
        public void TheGeneration_SurvivesWriteAndRead()
        {
            Netlist n = NetlistReader.ReadFile(Sheet3207);
            Netlist back = NetlistReader.Parse(NetlistReader.ToJson(n));
            Assert.That(back.Pcb!.Generation, Is.EqualTo("nd100-0.4in"));
            Assert.That(back.Pcb.Rows!.Count, Is.EqualTo(9));
        }

        // 2026-11-30: the inverter first read 38G on sheet 10 is 30G (a slashed zero on the
        // drawing; the photo shows an SN74LS04N at 30G; docs/3207-readings/p10.txt). Every
        // number-then-letter chip code of the card is now inside the board's 1-35.
        [Test]
        public void EveryChipCodeOf3207_IsInsideTheBoardNumbers_And30GHasTheSheet10Inverter()
        {
            Netlist n = NetlistReader.ReadFile(Sheet3207);
            List<string> outside = new();
            bool found = false;
            for (int b = 0; b < n.Blocks!.Count; b++)
            {
                for (int p = 0; p < n.Blocks[b].Parts.Count; p++)
                {
                    string r = n.Blocks[b].Parts[p].Ref;
                    System.Text.RegularExpressions.Match m = System.Text.RegularExpressions.Regex.Match(r, "^([0-9]+)([A-J])$");
                    if (m.Success && int.Parse(m.Groups[1].Value, System.Globalization.CultureInfo.InvariantCulture) > 35)
                        outside.Add(r);
                }
                for (int g = 0; g < n.Blocks[b].Gates.Count; g++)
                {
                    if (n.Blocks[b].Gates[g].Part == "30G" && n.Blocks[b].Gates[g].Output == 10)
                        found = true;
                }
            }
            Assert.That(outside, Is.Empty);
            Assert.That(found, Is.True, "30G pin 11 -> 10 on sheet 10");
        }

        // Every chip body measured on the 3207 photo (without the grid) lies in the cell of a
        // chip position code of the 3207 sheet, in its own letter band, and no two in one cell.
        [Test]
        public void EveryMeasuredChipOn3207_LandsOnAChipCode()
        {
            Netlist n = NetlistReader.ReadFile(Sheet3207);
            BoardTemplate t = Nd100();
            List<PhotoPoint> pc = n.Photos![0].Corners!;
            GridPoint[] corners = new GridPoint[4];
            for (int i = 0; i < 4; i++)
                corners[i] = new GridPoint(pc[i].X, pc[i].Y);

            // the chip codes of the card (parts inside every block): number then letter
            HashSet<string> codes = new();
            for (int b = 0; b < n.Blocks!.Count; b++)
            {
                for (int p = 0; p < n.Blocks[b].Parts.Count; p++)
                {
                    string r = n.Blocks[b].Parts[p].Ref;
                    if (PcbGrid.ParseCode(r, out _, out _, out _, out _))
                        codes.Add(r);
                }
            }

            using JsonDocument doc = JsonDocument.Parse(File.ReadAllText(Bodies));
            JsonElement bodies = doc.RootElement.GetProperty("bodies");
            Dictionary<string, int> taken = new();
            List<string> wrong = new();
            int chips = 0;
            for (int i = 0; i < bodies.GetArrayLength(); i++)
            {
                JsonElement e = bodies[i];
                if (e.TryGetProperty("what", out _))
                    continue; // looked at by eye: not a chip body (the reason is in the file)
                chips++;
                string letter = e.GetProperty("letter").GetString()!;
                GridPoint at = new(e.GetProperty("x").GetDouble(), (e.GetProperty("y0").GetDouble() + e.GetProperty("y1").GetDouble()) / 2);
                string? found = null;
                for (int num = 1; num <= 35 && found == null; num++)
                {
                    string code = num.ToString(System.Globalization.CultureInfo.InvariantCulture) + letter;
                    if (!PcbGrid.Area(t, n.Pcb, code, out GridPoint[] mm, out _))
                        continue;
                    GridPoint[] q = new GridPoint[4];
                    for (int k = 0; k < 4; k++)
                        q[k] = PcbGrid.ToPhoto(corners, t.Size, false, n.Photos[0].Scale, mm[k]);
                    if (PcbGrid.Inside(q, at))
                        found = code;
                }
                if (found == null || !codes.Contains(found))
                {
                    wrong.Add($"body {i} ({letter}, y {e.GetProperty("y0").GetInt32()}-{e.GetProperty("y1").GetInt32()}) lands on {found ?? "no cell"}, which is no chip of the sheet");
                    continue;
                }
                if (taken.TryGetValue(found, out int other))
                    wrong.Add($"bodies {other} and {i} both land on {found}");
                taken[found] = i;
            }
            Assert.That(chips, Is.EqualTo(160), "the measured chip bodies in the data file");
            Assert.That(wrong, Is.Empty);
            Assert.That(taken.Count, Is.EqualTo(160), "each measured chip on its own code");
        }

        // B39, owner decision 2026-11-30 "correct it": the photo's own two scales, measured from
        // its holes, are stored with the photo; measuring again gives the stored numbers
        [Test]
        public void ThePhotoScale_IsMeasuredFromThePhotoItself()
        {
            Netlist n = NetlistReader.ReadFile(Sheet3207);
            BoardPhoto photo = n.Photos![0];
            Assert.That(photo.Scale, Is.Not.Null, "the component photo has its measured scale");
            GridPoint[] corners = Corners(photo);
            GreyImage image = GreyImage.FromFile(Path.Combine(Path.GetDirectoryName(Sheet3207)!, photo.File));
            PhotoScale s = PhotoPitch.MeasureScale(image, corners, Nd100().Size, 10.16, out PitchResult along, out PitchResult across);
            Assert.That(s.AlongPxPerMm, Is.EqualTo(photo.Scale!.AlongPxPerMm).Within(1e-9));
            Assert.That(s.AcrossPxPerMm, Is.EqualTo(photo.Scale.AcrossPxPerMm).Within(1e-9));
            // measured 2026-11-30: 72.666 px per chip-row step, 18.121 px per 0.1 inch pin pitch;
            // the pin pitch is the cleaner repeat (each peak within 1.6 px of the line)
            Assert.That(along.Px, Is.EqualTo(72.666).Within(0.001));
            Assert.That(across.Px, Is.EqualTo(18.121).Within(0.001));
            Assert.That(across.WorstPx, Is.LessThan(2));
            Assert.That(along.WorstPx, Is.LessThan(12));
            // the two directions differ by 0.25 percent, not the 1.4 percent B39 first read
            Assert.That(s.AlongPxPerMm / s.AcrossPxPerMm, Is.EqualTo(1.0025).Within(0.0005));
        }

        // With the measured scale the number cells keep step with the chip rows from number 1
        // to 35. Mean offset of the measured chip centres from their cell centre along the
        // board, pixels, per group of five numbers: with the scale it stays between -8.1 and
        // -1.2 (no drift, a constant offset of about 0.7 mm); with the four-corner stretch it
        // ran from -3.2 to +11.6.
        [Test]
        public void WithTheScale_TheCellsNoLongerDriftFromTheChipRows()
        {
            Netlist n = NetlistReader.ReadFile(Sheet3207);
            BoardTemplate t = Nd100();
            GridPoint[] corners = Corners(n.Photos![0]);
            double[] scaled = GroupOffsets(corners, t, n.Photos[0].Scale, out double worstScaled);
            double[] stretched = GroupOffsets(corners, t, null, out _);
            double lo = double.MaxValue, hi = double.MinValue;
            for (int g = 0; g < scaled.Length; g++)
            {
                lo = System.Math.Min(lo, scaled[g]);
                hi = System.Math.Max(hi, scaled[g]);
            }
            Assert.That(lo, Is.EqualTo(-8.1).Within(0.05));
            Assert.That(hi, Is.EqualTo(-1.2).Within(0.05));
            Assert.That(stretched[0], Is.EqualTo(-3.2).Within(0.05));
            Assert.That(stretched[6], Is.EqualTo(11.6).Within(0.05));
            // the end-to-end change: 6 px with the scale against 14.8 with the stretch
            Assert.That(scaled[6] - scaled[0], Is.EqualTo(6.0).Within(0.05));
            // one body sits 30.4 px off its cell centre, still inside its cell (a cell is
            // 72.7 px long)
            Assert.That(worstScaled, Is.EqualTo(30.4).Within(0.05));
        }

        // a solder-side photo is the board turned over: the scale mapping mirrors it, and the
        // reverse mapping gives the board point back on both sides
        [Test]
        public void TheScaleMapping_GoesBothWays_OnBothSides()
        {
            GridPoint[] c = { new(2090, 87), new(2087, 2693), new(67, 2696), new(67, 74) };
            BoardSize size = new() { WidthMm = 367, HeightMm = 280 };
            PhotoScale s = new() { AlongPxPerMm = 7.15, AcrossPxPerMm = 7.13 };
            GridPoint plugC = PcbGrid.ToPhoto(c, size, false, s, new GridPoint(367, 0));
            Assert.That((plugC.X, plugC.Y), Is.EqualTo((2087.0, 2693.0)), "component side: the plug-C corner is the saved top right");
            GridPoint mirrored = PcbGrid.ToPhoto(c, size, true, s, new GridPoint(367, 0));
            Assert.That((mirrored.X, mirrored.Y), Is.EqualTo((2090.0, 87.0)), "solder side: it is the saved top left");
            for (int side = 0; side < 2; side++)
            {
                GridPoint p = new(123.4, 56.7);
                GridPoint px = PcbGrid.ToPhoto(c, size, side == 1, s, p);
                GridPoint back = PcbGrid.FromPhoto(c, size, side == 1, s, px);
                Assert.That(back.X, Is.EqualTo(p.X).Within(1e-9));
                Assert.That(back.Y, Is.EqualTo(p.Y).Within(1e-9));
                GridPoint bpx = PcbGrid.ToPhoto(c, size, side == 1, null, p);
                GridPoint bback = PcbGrid.FromPhoto(c, size, side == 1, null, bpx);
                Assert.That(bback.X, Is.EqualTo(p.X).Within(1e-6), "the corner blend reverses too");
                Assert.That(bback.Y, Is.EqualTo(p.Y).Within(1e-6));
            }
            // 100 mm along is 715 px at 7.15 px/mm, 100 mm across 713 px at 7.13
            GridPoint a = PcbGrid.ToPhoto(c, size, false, s, new GridPoint(267, 0)), b = PcbGrid.ToPhoto(c, size, false, s, new GridPoint(367, 100));
            Assert.That(System.Math.Sqrt(((a.X - plugC.X) * (a.X - plugC.X)) + ((a.Y - plugC.Y) * (a.Y - plugC.Y))), Is.EqualTo(715).Within(1e-9));
            Assert.That(System.Math.Sqrt(((b.X - plugC.X) * (b.X - plugC.X)) + ((b.Y - plugC.Y) * (b.Y - plugC.Y))), Is.EqualTo(713).Within(1e-9));
        }

        private static GridPoint[] Corners(BoardPhoto photo)
        {
            GridPoint[] corners = new GridPoint[4];
            for (int i = 0; i < 4; i++)
                corners[i] = new GridPoint(photo.Corners![i].X, photo.Corners[i].Y);
            return corners;
        }

        // the mean signed distance (cell centre minus body centre, photo y) of the measured
        // bodies, per group of five numbers (1-5, 6-10, .. 31-35), each body taken to the
        // nearest number centre; also the largest single distance
        private static double[] GroupOffsets(GridPoint[] corners, BoardTemplate t, PhotoScale? scale, out double worst)
        {
            using JsonDocument doc = JsonDocument.Parse(File.ReadAllText(Bodies));
            JsonElement bodies = doc.RootElement.GetProperty("bodies");
            double[] sum = new double[7];
            int[] count = new int[7];
            worst = 0;
            for (int i = 0; i < bodies.GetArrayLength(); i++)
            {
                JsonElement e = bodies[i];
                if (e.TryGetProperty("what", out _))
                    continue;
                double y = (e.GetProperty("y0").GetDouble() + e.GetProperty("y1").GetDouble()) / 2;
                int bestNum = 0;
                double best = double.MaxValue;
                for (int num = 1; num <= 35; num++)
                {
                    double u = t.Size.WidthMm - 5.1 - (10.16 * (num - 0.5));
                    double d = PcbGrid.ToPhoto(corners, t.Size, false, scale, new GridPoint(u, 140)).Y - y;
                    if (System.Math.Abs(d) < System.Math.Abs(best))
                    {
                        best = d;
                        bestNum = num;
                    }
                }
                worst = System.Math.Max(worst, System.Math.Abs(best));
                sum[(bestNum - 1) / 5] += best;
                count[(bestNum - 1) / 5]++;
            }
            for (int g = 0; g < 7; g++)
                sum[g] = System.Math.Round(sum[g] / count[g], 1);
            worst = System.Math.Round(worst, 1);
            return sum;
        }

        // the eight numbers of the perspective that takes the board rectangle (mm, corners in
        // the order top left, top right, bottom right, bottom left) to the photo corners
        private static double[] Homography(GridPoint[] photo, double width, double height)
        {
            double[] us = { 0, width, width, 0 }, vs = { 0, 0, height, height };
            double[,] a = new double[8, 9];
            for (int k = 0; k < 4; k++)
            {
                double u = us[k], v = vs[k], x = photo[k].X, y = photo[k].Y;
                double[] r1 = { u, v, 1, 0, 0, 0, -u * x, -v * x, x };
                double[] r2 = { 0, 0, 0, u, v, 1, -u * y, -v * y, y };
                for (int c = 0; c < 9; c++)
                {
                    a[2 * k, c] = r1[c];
                    a[(2 * k) + 1, c] = r2[c];
                }
            }
            // Gauss elimination with the largest pivot
            for (int c = 0; c < 8; c++)
            {
                int best = c;
                for (int r = c + 1; r < 8; r++)
                {
                    if (System.Math.Abs(a[r, c]) > System.Math.Abs(a[best, c]))
                        best = r;
                }
                for (int k = 0; k < 9; k++)
                    (a[c, k], a[best, k]) = (a[best, k], a[c, k]);
                for (int r = 0; r < 8; r++)
                {
                    if (r == c)
                        continue;
                    double f = a[r, c] / a[c, c];
                    for (int k = c; k < 9; k++)
                        a[r, k] -= f * a[c, k];
                }
            }
            double[] h = new double[8];
            for (int c = 0; c < 8; c++)
                h[c] = a[c, 8] / a[c, c];
            return h;
        }
    }
}
