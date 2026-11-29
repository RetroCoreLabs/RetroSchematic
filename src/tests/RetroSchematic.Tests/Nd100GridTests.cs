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
                BoardSize? s = NetlistReader.ReadFile(files[i]).Board?.Specifications?.Size;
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
                        q[k] = PcbGrid.ToPhoto(corners, t.Size, false, mm[k]);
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
