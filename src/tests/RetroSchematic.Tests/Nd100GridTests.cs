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
            // owner rule 2026-11-29: all ND-100 cards are one size. 75 of the 77 ND-100 boards
            // in the ND PCB catalogue are 367 x 280 mm; 3401 and 3402 are the outliers (B39)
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
            Assert.That(withSize, Is.EqualTo(29), "3004 and 3107 have no size in the catalogue");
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
    }
}
