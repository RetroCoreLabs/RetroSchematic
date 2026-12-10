//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using System.Text;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Recognition;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// How well the app's own page reader does on card 3094, measured against the codes and types
    /// stored at its chip and gate boxes.
    /// </summary>
    /// <remarks>
    /// The stored readings are an eye reading, not yet checked by a person: a rough answer key. The
    /// figures go to the test output; the test fails only when the reader finds none of the boxes.
    /// </remarks>
    [TestFixture]
    [Explicit("measures the page reader on five large pages, about two minutes")]
    public class ReaderQualityTests
    {
        private static readonly string Card3094 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3094-n-100-ethernet-if-ii.rsc");

        /// <summary>
        /// Per page and in total: boxes with a stored reading, how many the reader finds, and how many of
        /// those it gives the same position code and the same chip type.
        /// </summary>
        [Test]
        public void Card3094_TheReadersCodesAndTypes_AgainstTheStoredReadings()
        {
            Netlist n = NetlistReader.ReadFile(Card3094);
            SheetEditor e = new(n, null) { Files = SheetAttachments.Load(Card3094) };
            ChipCatalog cat = new(ChipCatalog.Find(Card3094)!);
            HashSet<string> ids = new(cat.Types());
            using PageAnalyser analyser = new(PageAnalyser.DefaultModelsDir);
            int[] all = new int[8];
            StringBuilder sb = new();
            StringBuilder wrong = new();
            for (int s = 1; s <= 5; s++)
            {
                // the card's own board type gives the code range, as the app does (3094: nd100-0.45in, 31 columns)
                CodeRange range = BoardTemplate.CodeRangeOf(cat.Folder, n)!;
                PageAnalysis a = analyser.Analyse(GreyImage.FromEncoded(e.SourcePicture(s, 300, out _)), range, ids);
                // keys, found, code given, code right, type key, type given, type right, kind right
                int[] c = new int[8];
                for (int i = 0; i < n.ReviewBoxes!.Count; i++)
                {
                    ReviewBox b = n.ReviewBoxes[i];
                    if (b.Source != s || (b.Kind != ReviewBoxes.KindChip && b.Kind != ReviewBoxes.KindGate) || b.ReadBy == null)
                        continue;
                    c[0]++;
                    PageFind? f = Best(a, b);
                    if (f == null)
                        continue;
                    c[1]++;
                    if (f.Kind == b.Kind)
                        c[7]++;
                    if (!string.IsNullOrEmpty(f.Code))
                    {
                        c[2]++;
                        if (string.Equals(f.Code, b.Code, StringComparison.OrdinalIgnoreCase))
                            c[3]++;
                        else
                            wrong.Append("p").Append(s).Append(" code ").Append(b.Code).Append(" read ").Append(f.Code).Append('\n');
                    }
                    if (!string.IsNullOrEmpty(b.Type))
                    {
                        c[4]++;
                        if (!string.IsNullOrEmpty(f.TypeId))
                        {
                            c[5]++;
                            if (string.Equals(f.TypeId, b.Type, StringComparison.OrdinalIgnoreCase))
                                c[6]++;
                            else
                                wrong.Append("p").Append(s).Append(' ').Append(b.Code).Append(" type ").Append(b.Type).Append(" read ").Append(f.TypeId).Append('\n');
                        }
                    }
                }
                Line(sb, "page " + s, c);
                for (int k = 0; k < 8; k++)
                    all[k] += c[k];
            }
            Line(sb, "all", all);
            TestContext.Out.WriteLine(sb.ToString());
            TestContext.Out.WriteLine(wrong.ToString());
            Assert.That(all[1], Is.GreaterThan(0));
        }

        /// <summary>
        /// Where the chip type is written round a box: for every box with a stored type, the words the
        /// letter reader made that hold the type's number, with their place against the box (left,
        /// right, above, below, inside) in box sizes; and how many boxes have no such word at all.
        /// </summary>
        [Test]
        public void Card3094_WhereTheTypeTextLies_AroundEachBox()
        {
            Netlist n = NetlistReader.ReadFile(Card3094);
            SheetEditor e = new(n, null) { Files = SheetAttachments.Load(Card3094) };
            ChipCatalog cat = new(ChipCatalog.Find(Card3094)!);
            using PageAnalyser analyser = new(PageAnalyser.DefaultModelsDir);
            StringBuilder sb = new();
            int keys = 0, seen = 0;
            Dictionary<string, int> places = new();
            for (int s = 1; s <= 5; s++)
            {
                PageAnalysis a = analyser.Analyse(GreyImage.FromEncoded(e.SourcePicture(s, 300, out _)), BoardGrid.Nd100, new HashSet<string>(cat.Types()));
                for (int i = 0; i < n.ReviewBoxes!.Count; i++)
                {
                    ReviewBox b = n.ReviewBoxes[i];
                    if (b.Source != s || string.IsNullOrEmpty(b.Type) || b.ReadBy == null)
                        continue;
                    keys++;
                    string digits = Number(b.Type!);
                    bool any = false;
                    for (int k = 0; k < a.Words.Count; k++)
                    {
                        PageFind w = a.Words[k];
                        if (digits.Length < 2 || !w.TypeText.Contains(digits.Substring(digits.Length - 2), StringComparison.Ordinal))
                            continue;
                        double cx = w.X + w.Width / 2.0, cy = w.Y + w.Height / 2.0;
                        double dx = cx < b.X ? (cx - b.X) / b.Width : cx > b.X + b.Width ? (cx - b.X - b.Width) / b.Width : 0;
                        double dy = cy < b.Y ? (cy - b.Y) / b.Height : cy > b.Y + b.Height ? (cy - b.Y - b.Height) / b.Height : 0;
                        if (Math.Abs(dx) > 3 || Math.Abs(dy) > 3)
                            continue;
                        string place = (dx == 0 && dy == 0) ? "inside" : (dy < 0 ? "above" : dy > 0 ? "below" : "") + (dx < 0 ? "-left" : dx > 0 ? "-right" : "");
                        places[place] = places.TryGetValue(place, out int c) ? c + 1 : 1;
                        sb.Append("p").Append(s).Append(' ').Append(b.Kind).Append(' ').Append(b.Code).Append(' ').Append(b.Type).Append(": \"").Append(w.TypeText)
                            .Append("\" ").Append(place).Append(string.Create(System.Globalization.CultureInfo.InvariantCulture, $" dx {dx:0.0} dy {dy:0.0}")).Append('\n');
                        any = true;
                    }
                    if (any)
                        seen++;
                }
            }
            TestContext.Out.WriteLine(keys + " boxes with a type, " + seen + " with a word holding the type's last two digits within 3 box sizes");
            // a Dictionary cannot be indexed: foreach is the only way through it
            foreach (KeyValuePair<string, int> kv in places)
                TestContext.Out.WriteLine("place " + kv.Key + ": " + kv.Value);
            TestContext.Out.WriteLine(sb.ToString());
            Assert.That(keys, Is.GreaterThan(0));
        }

        // the number in a type name: 74LS244 -> 74244 is not wanted, the part after the letters: 244
        private static string Number(string type)
        {
            int end = type.Length;
            while (end > 0 && !char.IsDigit(type[end - 1]))
                end--;
            int start = end;
            while (start > 0 && char.IsDigit(type[start - 1]))
                start--;
            return type.Substring(start, end - start);
        }

        /// <summary>
        /// The words the letter reader made just below and beside each chip box of page 1, where ND-100
        /// drawings write the type ("LS175" under the box's lower right corner).
        /// </summary>
        [Test]
        public void Card3094_TheWordsBelowEachChipBox_OfPage1()
        {
            Netlist n = NetlistReader.ReadFile(Card3094);
            SheetEditor e = new(n, null) { Files = SheetAttachments.Load(Card3094) };
            ChipCatalog cat = new(ChipCatalog.Find(Card3094)!);
            using PageAnalyser analyser = new(PageAnalyser.DefaultModelsDir);
            PageAnalysis a = analyser.Analyse(GreyImage.FromEncoded(e.SourcePicture(1, 300, out _)), BoardGrid.Nd100, new HashSet<string>(cat.Types()));
            StringBuilder sb = new();
            for (int i = 0; i < n.ReviewBoxes!.Count; i++)
            {
                ReviewBox b = n.ReviewBoxes[i];
                if (b.Source != 1 || b.Kind != ReviewBoxes.KindChip || b.ReadBy == null)
                    continue;
                sb.Append(b.Code).Append(' ').Append(b.Type).Append(':');
                for (int k = 0; k < a.Words.Count; k++)
                {
                    PageFind w = a.Words[k];
                    double cx = w.X + w.Width / 2.0, cy = w.Y + w.Height / 2.0;
                    if (cx > b.X - b.Width && cx < b.X + 2.5 * b.Width && cy > b.Y + b.Height - 10 && cy < b.Y + b.Height + 60)
                        sb.Append(" \"").Append(w.TypeText).Append('"');
                }
                sb.Append('\n');
            }
            TestContext.Out.WriteLine(a.Words.Count + " words on the page");
            TestContext.Out.WriteLine(sb.ToString());
            Assert.That(a.Words.Count, Is.GreaterThan(0));
        }

        /// <summary>
        /// Reading the words with the page made larger: for each factor, how many boxes of pages 1-5 with
        /// a stored type have a word below or beside them that holds the type without its 74 (LS175).
        /// </summary>
        [Test]
        public void Card3094_TypeWordsFound_AtLargerScales()
        {
            Netlist n = NetlistReader.ReadFile(Card3094);
            SheetEditor e = new(n, null) { Files = SheetAttachments.Load(Card3094) };
            ChipCatalog cat = new(ChipCatalog.Find(Card3094)!);
            HashSet<string> ids = new(cat.Types());
            using PageAnalyser analyser = new(PageAnalyser.DefaultModelsDir);
            double[] factors = { 1.0, 1.3, 1.45, 1.6, 1.8 };
            int[] hits = new int[factors.Length];
            int keys = 0;
            StringBuilder sb = new();
            CodeRange range = PageAnalyser.RangeOf(BoardGrid.Nd100);
            for (int s = 1; s <= 5; s++)
            {
                GreyImage src = GreyImage.FromEncoded(e.SourcePicture(s, 300, out _));
                PageAnalysis a = analyser.Analyse(src, BoardGrid.Nd100, ids);
                List<PageFind>[] words = new List<PageFind>[factors.Length];
                for (int f = 0; f < factors.Length; f++)
                    words[f] = analyser.WordsAtLargerScale(src, range, a.Scale, factors[f]);
                for (int i = 0; i < n.ReviewBoxes!.Count; i++)
                {
                    ReviewBox b = n.ReviewBoxes[i];
                    if (b.Source != s || b.Kind != ReviewBoxes.KindChip || string.IsNullOrEmpty(b.Type) || b.ReadBy == null)
                        continue;
                    keys++;
                    string want = b.Type!.StartsWith("74", StringComparison.Ordinal) ? b.Type.Substring(2) : b.Type;
                    sb.Append('p').Append(s).Append(' ').Append(b.Code).Append(' ').Append(b.Type).Append(':');
                    for (int f = 0; f < factors.Length; f++)
                    {
                        string near = "";
                        bool hit = false;
                        for (int k = 0; k < words[f].Count; k++)
                        {
                            PageFind w = words[f][k];
                            double cx = w.X + w.Width / 2.0, cy = w.Y + w.Height / 2.0;
                            if (cx > b.X - b.Width && cx < b.X + b.Width + 120 && cy > b.Y + b.Height - 15 && cy < b.Y + b.Height + 50)
                            {
                                near += " " + w.TypeText;
                                if (w.TypeText.Contains(want, StringComparison.Ordinal))
                                    hit = true;
                            }
                        }
                        if (hit)
                            hits[f]++;
                        sb.Append(" [").Append(factors[f].ToString(System.Globalization.CultureInfo.InvariantCulture)).Append(':').Append(near).Append(']');
                    }
                    sb.Append('\n');
                }
            }
            for (int f = 0; f < factors.Length; f++)
                TestContext.Out.WriteLine("factor " + factors[f].ToString(System.Globalization.CultureInfo.InvariantCulture) + ": " + hits[f] + " of " + keys + " chip boxes have a word below them holding their type");
            TestContext.Out.WriteLine(sb.ToString());
            Assert.That(keys, Is.GreaterThan(0));
        }

        /// <summary>
        /// The ink pieces round some wrongly read codes of card 3094 page 1, at the analyser's own
        /// scale: each with its size, and whether the normal letter-piece limits keep it.
        /// </summary>
        [Test]
        public void Card3094_ThePiecesRoundWronglyReadCodes_OfPage1()
        {
            Netlist n = NetlistReader.ReadFile(Card3094);
            SheetEditor e = new(n, null) { Files = SheetAttachments.Load(Card3094) };
            GreyImage g = ImageOps.StretchContrast(GreyImage.FromEncoded(e.SourcePicture(1, 300, out _)));
            double size = PageAnalyser.LetterSize(g);
            double f = Math.Clamp(PageAnalyser.TargetLetterSize / size, 0.33, 3.0);
            if (Math.Abs(f - 1.0) <= 0.1)
                f = 1.0;
            if (f != 1.0)
                g = ImageOps.Scale(g, f);
            List<Blob> kept = PageAnalyser.PageWork.LetterPieces(g);
            List<Blob> all = PageAnalyser.PageWork.LetterPieces(g, 8, 60, 1, 10);
            using SymbolDetector det = new(Path.Combine(PageAnalyser.DefaultModelsDir, "det-L3.onnx"));
            List<Detection> dets = det.Detect(g, PageAnalyser.DefaultThreshold);
            using LetterNet net = new(Path.Combine(PageAnalyser.DefaultModelsDir, "letters-A.onnx"));
            PageAnalyser.PageWork work = new(g, net, BoardTemplate.CodeRangeOf(new ChipCatalog(ChipCatalog.Find(Card3094)!).Folder, n)!);
            StringBuilder sb = new();
            sb.Append("letter size ").Append(size.ToString("0.0", System.Globalization.CultureInfo.InvariantCulture)).Append(", scale ").Append(f.ToString("0.00", System.Globalization.CultureInfo.InvariantCulture)).Append('\n');
            string[] codes = { "21F", "8C", "27F", "12A", "26G" };
            for (int i = 0; i < n.ReviewBoxes!.Count; i++)
            {
                ReviewBox b = n.ReviewBoxes[i];
                if (b.Source != 1 || Array.IndexOf(codes, b.Code) < 0 || (b.Kind != ReviewBoxes.KindChip && b.Kind != ReviewBoxes.KindGate))
                    continue;
                // the box and 40 page pixels round it, at the analyser's scale
                double x0 = (b.X - 40) * f, y0 = (b.Y - 40) * f, x1 = (b.X + b.Width + 40) * f, y1 = (b.Y + b.Height + 40) * f;
                sb.Append(b.Code).Append(" box ").Append(b.X).Append(',').Append(b.Y).Append(":\n");
                for (int k = 0; k < all.Count; k++)
                {
                    Blob p = all[k];
                    if (p.X < x0 || p.X + p.W > x1 || p.Y < y0 || p.Y + p.H > y1)
                        continue;
                    bool keep = kept.Contains(p);
                    sb.Append("   ").Append(p.X).Append(',').Append(p.Y).Append(' ').Append(p.W).Append('x').Append(p.H).Append(" ink ").Append(p.Area).Append(keep ? " kept" : " DROPPED").Append('\n');
                }
                // the code boxes the hand-drawing detector finds in the same area
                for (int k = 0; k < dets.Count; k++)
                {
                    Detection d = dets[k];
                    if (SymbolDetector.Classes[d.Class] != "poscode" || d.X < x0 || d.X + d.W > x1 || d.Y < y0 || d.Y + d.H > y1)
                        continue;
                    (string? code, double sc) = work.Read(new double[] { d.X, d.Y, d.W, d.H });
                    sb.Append("   code box ").Append(d.X).Append(',').Append(d.Y).Append(' ').Append(d.W).Append('x').Append(d.H).Append(" score ").Append(d.Score.ToString("0.00", System.Globalization.CultureInfo.InvariantCulture))
                        .Append(" read ").Append(code ?? "-").Append(' ').Append(sc.ToString("0.00", System.Globalization.CultureInfo.InvariantCulture)).Append('\n');
                }
            }
            TestContext.Out.WriteLine(sb.ToString());
            Assert.That(all.Count, Is.GreaterThan(0));
        }

        private static void Line(StringBuilder sb, string name, int[] c)
            => sb.Append(name).Append(": ").Append(c[0]).Append(" boxes, ").Append(c[1]).Append(" found (").Append(c[7]).Append(" as the same kind); code given ")
                .Append(c[2]).Append(", right ").Append(c[3]).Append("; type in key ").Append(c[4]).Append(", given ").Append(c[5]).Append(", right ").Append(c[6]).Append('\n');

        // the find of chip or gate kind that overlaps the box most, at least a third of the smaller one
        private static PageFind? Best(PageAnalysis a, ReviewBox b)
        {
            PageFind? best = null;
            double bestShare = 0;
            for (int i = 0; i < a.Finds.Count; i++)
            {
                PageFind f = a.Finds[i];
                if (f.Kind != ReviewBoxes.KindChip && f.Kind != ReviewBoxes.KindGate)
                    continue;
                double w = Math.Min(b.X + b.Width, f.X + f.Width) - Math.Max(b.X, f.X);
                double h = Math.Min(b.Y + b.Height, f.Y + f.Height) - Math.Max(b.Y, f.Y);
                if (w <= 0 || h <= 0)
                    continue;
                double share = w * h / Math.Min(b.Width * b.Height, (double)f.Width * f.Height);
                if (share > bestShare)
                {
                    bestShare = share;
                    best = f;
                }
            }
            return bestShare >= 1.0 / 3 ? best : null;
        }
    }
}
