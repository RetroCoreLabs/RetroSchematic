//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Recognition;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// How well the app's own letter network reads the checked pin numbers of card 1002 page 1
    /// (docs/PLAN.md, "Full reading of a new scan", step 2): the starting point a pin-number
    /// reader must beat.
    /// </summary>
    public class PinNumberReadingTests
    {
        // the height range of the pieces read as digits
        private const int MinH = 10;
        private const int MaxH = 26;

        // A reading made by a pin-number network holds the chance of each whole number: its text
        // is the best number, and any number can be asked for (WireReader does, for every pin of
        // the chip).
        [Test]
        public void AReadingByThePinNumberNetwork_GivesItsBestNumberAndTheChanceOfEachNumber()
        {
            float[] chances = new float[PinNumberNet.Highest];
            chances[11] = 0.7f; // pin 12
            chances[1] = 0.2f;  // pin 2
            chances[0] = 0.1f;  // pin 1
            PinNumberReading r = new PinNumberReading(3, 1, chances);

            Assert.That((r.Wire, r.End), Is.EqualTo((3, 1)));
            Assert.That(r.Text, Is.EqualTo("12"));
            Assert.That(r.Digits, Is.EqualTo(2), "the count of digits of the best number");
            Assert.That(r.Chance(12), Is.EqualTo(0.7).Within(1e-6));
            Assert.That(r.Chance(2), Is.EqualTo(0.2).Within(1e-6));
            Assert.That(r.Chance(7), Is.EqualTo(0.0));
            Assert.That(r.Chance(0), Is.EqualTo(0.0), "there is no pin 0");
            Assert.That(r.Chance(PinNumberNet.Highest + 1), Is.EqualTo(0.0), "a number the network does not know");
        }

        [Test]
        public void TheLetterNetwork_ReadsTheCheckedPinNumbersOf1002_Measured()
        {
            string dir = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10");
            Netlist n = NetlistReader.ReadFile(Path.Combine(dir, "1002-registers.rsc"));
            GreyImage source = GreyImage.FromFile(Path.Combine(dir, "1002-registers-files", "sources", "2A02-p5.png"));

            // the page as the analyser reads it: contrast stretched, letters scaled to the trained size
            GreyImage g = ImageOps.StretchContrast(source);
            double size = PageAnalyser.LetterSize(g);
            double f = Math.Clamp(PageAnalyser.TargetLetterSize / size, 0.33, 3.0);
            if (Math.Abs(f - 1.0) <= 0.1)
            {
                f = 1.0;
            }

            if (f != 1.0)
            {
                g = ImageOps.Scale(g, f);
            }

            List<Blob> pieces = PageAnalyser.PageWork.LetterPieces(g, MinH, MaxH, 2, 15);
            using PageAnalyser analyser = new PageAnalyser(PageAnalyser.DefaultModelsDir);
            int nc = LetterNet.Classes.Length;
            int boxes = 0, right = 0, noPiece = 0, wrongCount = 0;
            List<string> wrong = new List<string>();
            for (int b = 0; b < n.ReviewBoxes!.Count; b++)
            {
                ReviewBox box = n.ReviewBoxes[b];
                if (box.Source != 1 || box.Kind != ReviewBoxes.KindPin || box.State == ReviewState.Rejected || !ReviewBoxes.IsTextOf(box.Kind, box.Text))
                {
                    continue;
                }

                boxes++;

                // the ink pieces whose centre lies in the box, left to right
                List<Blob> inBox = new List<Blob>();
                for (int i = 0; i < pieces.Count; i++)
                {
                    double cx = (pieces[i].X + (pieces[i].W / 2.0)) / f;
                    double cy = (pieces[i].Y + (pieces[i].H / 2.0)) / f;
                    if (cx >= box.X && cx <= box.X + box.Width && cy >= box.Y && cy <= box.Y + box.Height)
                    {
                        int at = 0;
                        while (at < inBox.Count && inBox[at].X < pieces[i].X)
                        {
                            at++;
                        }

                        inBox.Insert(at, pieces[i]);
                    }
                }

                if (inBox.Count == 0)
                {
                    noPiece++;
                    continue;
                }

                if (inBox.Count != box.Text!.Length)
                {
                    wrongCount++;
                }

                List<(int X, int Y)> cs = new List<(int X, int Y)>(inBox.Count);
                for (int i = 0; i < inBox.Count; i++)
                {
                    cs.Add((inBox[i].X + (inBox[i].W / 2), inBox[i].Y + (inBox[i].H / 2)));
                }

                // each piece read as the most likely digit (a pin number holds digits only)
                float[] p = analyser.Letters.Probabilities(g, cs);
                char[] read = new char[inBox.Count];
                for (int i = 0; i < inBox.Count; i++)
                {
                    float best = -1;
                    for (int c = 0; c < nc; c++)
                    {
                        string cl = LetterNet.Classes[c];
                        if (cl.Length == 1 && char.IsDigit(cl[0]) && p[(i * nc) + c] > best)
                        {
                            best = p[(i * nc) + c];
                            read[i] = cl[0];
                        }
                    }
                }

                string r = new string(read);
                if (r == box.Text)
                {
                    right++;
                }
                else if (wrong.Count < 15)
                {
                    wrong.Add("box " + (b + 1) + ": " + box.Text + " read " + r);
                }
            }

            TestContext.Out.WriteLine($"scale {f:0.000}; {boxes} pin boxes, {right} read right, {noPiece} with no ink piece, {wrongCount} with a piece count unlike the digit count");
            TestContext.Out.WriteLine(string.Join("\n", wrong));
            Assert.That(boxes, Is.EqualTo(404));
            // measured 2026-12-09: with the piece finder's own text sizes (18 to 38 high, area 40)
            // 85 right and 207 boxes empty; pin digits are mostly 12 to 22 high, so with 10 to 26,
            // width 2 and area 15: 219 right, 44 boxes empty, 75 with too many or too few pieces
            // (a 0 is often read as 9: the network learned larger letters)
            Assert.That(right, Is.EqualTo(219));
        }
    }
}
