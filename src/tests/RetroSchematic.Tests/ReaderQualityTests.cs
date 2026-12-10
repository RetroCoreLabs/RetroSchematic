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
        /// Per card and in total for five NORD-10 cards: hand-read boxes, how many the reader finds,
        /// and how many of those get the same position code and the same chip type.
        /// </summary>
        /// <remarks>
        /// The key is tools/recognition/data/hand-readings/nord-10, one reader by eye, not checked by
        /// a person (2026-12-10). Wrong codes are listed as key, then what the reader gave.
        /// </remarks>
        [Test]
        public void Nord10FiveCards_TheReadersCodesAndTypes_AgainstTheHandReadings()
        {
            string? src = TestContext.CurrentContext.TestDirectory;
            while (src != null && !Directory.Exists(Path.Combine(src, "tools", "recognition", "data", "hand-readings")))
                src = Path.GetDirectoryName(src);
            Assert.That(src, Is.Not.Null, "the src folder with tools/recognition/data/hand-readings");
            string[] cards = { "1057-process-output", "1056-process-input", "1041-16-bit-digital-input", "1042-16-bit-digital-output-register-with-line", "1026-punch-interface" };
            using PageAnalyser analyser = new(PageAnalyser.DefaultModelsDir);
            int[] all = new int[8];
            StringBuilder sb = new();
            StringBuilder wrong = new();
            Dictionary<string, int> kindToType = new();
            Dictionary<string, int> untyped = new();
            // RECOG_DUMP names a file that gets one line per hand-read box: card, code, key type, the app's type
            string? dumpPath = Environment.GetEnvironmentVariable("RECOG_DUMP");
            StringBuilder dump = new();
            for (int ci = 0; ci < cards.Length; ci++)
            {
                string card = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", cards[ci] + ".rsc");
                Netlist n = NetlistReader.ReadFile(card);
                SheetEditor e = new(n, null) { Files = SheetAttachments.Load(card) };
                ChipCatalog cat = new(ChipCatalog.Find(card)!);
                PageAnalysis a = analyser.Analyse(GreyImage.FromEncoded(e.SourcePicture(1, 300, out _)), BoardGrid.Nord10, new HashSet<string>(cat.Types()), null, cat);
                string num = cards[ci].Substring(0, 4);
                sb.Append(num).Append(" parts list: ").Append(string.Join(" ", PartsListTypes.Find(a.Words, new HashSet<string>(cat.Types())))).Append('\n');
                using System.Text.Json.JsonDocument key = System.Text.Json.JsonDocument.Parse(File.ReadAllText(Path.Combine(src!, "tools", "recognition", "data", "hand-readings", "nord-10", num + ".json")));
                System.Text.Json.JsonElement chips = key.RootElement.GetProperty("chips");
                // keys, found, code given, code right, type key, type given, type right, (unused)
                int[] c = new int[8];
                for (int i = 0; i < chips.GetArrayLength(); i++)
                {
                    System.Text.Json.JsonElement r = chips[i];
                    System.Text.Json.JsonElement bx = r.GetProperty("box");
                    ReviewBox b = new() { X = bx[0].GetInt32(), Y = bx[1].GetInt32(), Width = bx[2].GetInt32(), Height = bx[3].GetInt32() };
                    string code = r.GetProperty("code").GetString() ?? "";
                    string? type = r.TryGetProperty("type", out System.Text.Json.JsonElement t) && t.ValueKind == System.Text.Json.JsonValueKind.String ? t.GetString() : null;
                    c[0]++;
                    PageFind? f = Best(a, b);
                    if (f == null)
                        continue;
                    c[1]++;
                    if (string.Equals(f.Code, code, StringComparison.OrdinalIgnoreCase))
                        c[3]++;
                    else
                        wrong.Append(num).Append(' ').Append(code).Append(" read ").Append(f.Code ?? "-").Append('\n');
                    if (!string.IsNullOrEmpty(f.Code))
                        c[2]++;
                    dump.Append(num).Append('\t').Append(i).Append('\t').Append(type ?? "").Append('\t').Append(f.TypeId ?? "").Append('\n');
                    if (f.Kind == ReviewBoxes.KindGate)
                    {
                        // the detector's gate kind against the hand-read type
                        string pair = (f.GateKind ?? "-") + " -> " + (type ?? "-");
                        kindToType[pair] = kindToType.TryGetValue(pair, out int nk) ? nk + 1 : 1;
                    }

                    if (!string.IsNullOrEmpty(type))
                    {
                        c[4]++;
                        if (!string.IsNullOrEmpty(f.TypeId))
                        {
                            c[5]++;
                            if (string.Equals(f.TypeId, type, StringComparison.OrdinalIgnoreCase))
                                c[6]++;
                            else
                                wrong.Append(num).Append(' ').Append(code).Append(" type ").Append(type).Append(" read ").Append(f.TypeId).Append(" (").Append(f.GateKind ?? f.Kind).Append(", ").Append(f.TypeText).Append(")\n");
                        }
                        else
                        {
                            string miss = (f.GateKind ?? f.Kind) + " -> " + type;
                            untyped[miss] = untyped.TryGetValue(miss, out int um) ? um + 1 : 1;
                        }
                    }
                }
                Line(sb, num, c);
                for (int k = 0; k < 8; k++)
                    all[k] += c[k];
            }
            Line(sb, "all", all);
            // a foreach over a Dictionary: indexing is not possible
            foreach (KeyValuePair<string, int> kv in untyped)
                sb.Append("untyped ").Append(kv.Key).Append(": ").Append(kv.Value).AppendLine();
            // a foreach over a Dictionary: indexing is not possible
            foreach (KeyValuePair<string, int> kv in kindToType)
                sb.Append("gate kind ").Append(kv.Key).Append(": ").Append(kv.Value).AppendLine();
            TestContext.Out.WriteLine(sb.ToString());
            TestContext.Out.WriteLine(wrong.ToString());
            if (!string.IsNullOrEmpty(dumpPath))
                File.WriteAllText(dumpPath, dump.ToString());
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

        /// <summary>
        /// What the reader sees at NORD-10 boxes whose code it reads wrong: the ink pieces in and
        /// above the box top, which of them the letter limits keep, and the code boxes the detector
        /// finds there (card 1042: codes inside small gates; card 1026: a lost leading 1).
        /// </summary>
        /// <remarks>
        /// The boxes come from the hand readings (tools/recognition/data/hand-readings), one
        /// reader by eye, not checked: on 2026-12-10 the app left every such gate without a code.
        /// </remarks>
        [TestCase("1042-16-bit-digital-output-register-with-line", "1921,1497,64,74;2166,1261,54,66;1323,400,55,59;1200,464,43,58;637,880,34,51;1202,820,32,52")]
        [TestCase("1026-punch-interface", "1450,1159,95,479;1463,1755,78,430;1420,293,84,577")]
        public void Nord10_ThePiecesAtWronglyReadCodes(string cardName, string boxList)
        {
            string card = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", cardName + ".rsc");
            Netlist n = NetlistReader.ReadFile(card);
            SheetEditor e = new(n, null) { Files = SheetAttachments.Load(card) };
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
            PageAnalyser.PageWork work = new(g, net, BoardGrid.Nord10);
            StringBuilder sb = new();
            sb.Append("letter size ").Append(size.ToString("0.0", System.Globalization.CultureInfo.InvariantCulture)).Append(", scale ").Append(f.ToString("0.00", System.Globalization.CultureInfo.InvariantCulture)).Append('\n');
            // boxes (page pixels) from the hand readings, x,y,w,h separated by ';'
            string[] parts = boxList.Split(';');
            for (int i = 0; i < parts.Length; i++)
            {
                string[] q = parts[i].Split(',');
                int[] b = { int.Parse(q[0], System.Globalization.CultureInfo.InvariantCulture), int.Parse(q[1], System.Globalization.CultureInfo.InvariantCulture), int.Parse(q[2], System.Globalization.CultureInfo.InvariantCulture), int.Parse(q[3], System.Globalization.CultureInfo.InvariantCulture) };
                // the box and room above it for a code written over the symbol
                double x0 = (b[0] - 10) * f, y0 = (b[1] - 70) * f, x1 = (b[0] + b[2] + 10) * f, y1 = (b[1] + Math.Min(b[3], 80) + 10) * f;
                sb.Append("gate box ").Append(b[0]).Append(',').Append(b[1]).Append(' ').Append(b[2]).Append('x').Append(b[3]).Append(":\n");
                for (int k = 0; k < all.Count; k++)
                {
                    Blob p = all[k];
                    if (p.X < x0 || p.X + p.W > x1 || p.Y < y0 || p.Y + p.H > y1)
                        continue;
                    sb.Append("   ").Append(p.X).Append(',').Append(p.Y).Append(' ').Append(p.W).Append('x').Append(p.H).Append(" ink ").Append(p.Area).Append(kept.Contains(p) ? " kept" : " DROPPED").Append('\n');
                }
                for (int k = 0; k < dets.Count; k++)
                {
                    Detection d = dets[k];
                    if (SymbolDetector.Classes[d.Class] != "poscode" || d.X + d.W < x0 || d.X > x1 || d.Y + d.H < y0 || d.Y > y1)
                        continue;
                    (string? code, double sc) = work.Read(new double[] { d.X, d.Y, d.W, d.H });
                    sb.Append("   code box ").Append(d.X).Append(',').Append(d.Y).Append(' ').Append(d.W).Append('x').Append(d.H).Append(" score ").Append(d.Score.ToString("0.00", System.Globalization.CultureInfo.InvariantCulture))
                        .Append(" read ").Append(code ?? "-").Append(' ').Append(sc.ToString("0.00", System.Globalization.CultureInfo.InvariantCulture)).Append('\n');
                }
                // the inside of the box read as one code box, as SetCode's union would
                (string? whole, double ws) = work.Read(new double[] { b[0] * f, b[1] * f, b[2] * f, b[3] * f });
                sb.Append("   whole box read ").Append(whole ?? "-").Append(' ').Append(ws.ToString("0.00", System.Globalization.CultureInfo.InvariantCulture)).Append('\n');
            }
            TestContext.Out.WriteLine(sb.ToString());
            Assert.That(all.Count, Is.GreaterThan(0));
        }

        /// <summary>
        /// The words the letter reader makes on a NORD-10 page that hold three digits or more, with
        /// their place: to see whether the parts list ("2 pk 7402") can be read at all.
        /// </summary>
        [TestCase("1026-punch-interface")]
        [TestCase("1042-16-bit-digital-output-register-with-line")]
        [TestCase("1041-16-bit-digital-input")]
        [TestCase("1057-process-output")]
        [TestCase("1056-process-input")]
        public void Nord10_TheWordsWithNumbers(string cardName)
        {
            string card = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", cardName + ".rsc");
            Netlist n = NetlistReader.ReadFile(card);
            SheetEditor e = new(n, null) { Files = SheetAttachments.Load(card) };
            ChipCatalog cat = new(ChipCatalog.Find(card)!);
            using PageAnalyser analyser = new(PageAnalyser.DefaultModelsDir);
            PageAnalysis a = analyser.Analyse(GreyImage.FromEncoded(e.SourcePicture(1, 300, out _)), BoardGrid.Nord10, new HashSet<string>(cat.Types()));
            StringBuilder sb = new();
            for (int i = 0; i < a.Words.Count; i++)
            {
                PageFind w = a.Words[i];
                string t = w.TypeText ?? "";
                int digits = 0;
                for (int k = 0; k < t.Length; k++)
                    digits += char.IsDigit(t[k]) ? 1 : 0;
                if (digits >= 3)
                    sb.Append(w.X).Append(',').Append(w.Y).Append(' ').Append(w.Width).Append('x').Append(w.Height).Append(' ').Append(t).Append('\n');
            }
            List<PageFind> big = analyser.WordsAtLargerScale(GreyImage.FromEncoded(e.SourcePicture(1, 300, out _)), PageAnalyser.RangeOf(BoardGrid.Nord10), a.Scale, 1.6);
            sb.Append("larger: ").Append(string.Join(" ", PartsListTypes.Find(big, new HashSet<string>(cat.Types())))).AppendLine();
            TestContext.Out.WriteLine(sb.ToString());
            Assert.That(a.Words.Count, Is.GreaterThan(0));
        }

        /// <summary>
        /// Reads every NORD-10 card page with the app's own reader (chip catalogue given, so the
        /// parts list types the gates) and writes each typed gate and chip as training material:
        /// one line per box (card, kind, gate kind, type, where the type came from, box) in
        /// <c>boxes.tsv</c> in the folder named by <c>RECOG_HARVEST</c>. The five hand-read cards and
        /// card 1050 (page 2A50) are left out: they are the measure.
        /// </summary>
        [Test]
        public void Nord10_HarvestTypedBoxes()
        {
            string? outDir = Environment.GetEnvironmentVariable("RECOG_HARVEST");
            Assume.That(!string.IsNullOrEmpty(outDir), "RECOG_HARVEST names the output folder");
            string dir = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10");
            string[] files = Directory.GetFiles(dir, "*.rsc");
            Array.Sort(files, StringComparer.Ordinal);
            string[] held = { "1026", "1041", "1042", "1056", "1057", "1050" };
            using PageAnalyser analyser = new(PageAnalyser.DefaultModelsDir);
            StringBuilder sb = new();
            int pages = 0, boxes = 0;
            for (int i = 0; i < files.Length; i++)
            {
                string name = Path.GetFileNameWithoutExtension(files[i]);
                if (Array.IndexOf(held, name.Substring(0, 4)) >= 0)
                    continue;
                Netlist n = NetlistReader.ReadFile(files[i]);
                if (n.Sources == null || n.Sources.Count == 0)
                    continue;
                SheetEditor e = new(n, null) { Files = SheetAttachments.Load(files[i]) };
                string? catDir = ChipCatalog.Find(files[i]);
                if (catDir == null)
                    continue;
                ChipCatalog cat = new(catDir);
                for (int src = 1; src <= n.Sources.Count; src++)
                {
                    byte[] pic;
                    try
                    {
                        pic = e.SourcePicture(src, 300, out _);
                    }
                    catch (SheetEditException ex)
                    {
                        TestContext.Out.WriteLine(name + " page " + src + ": " + ex.Message);
                        continue;
                    }

                    PageAnalysis a = analyser.Analyse(GreyImage.FromEncoded(pic), BoardGrid.Nord10, new HashSet<string>(cat.Types()), null, cat);
                    pages++;
                    File.WriteAllBytes(Path.Combine(outDir!, name + "-p" + src + ".png"), pic);
                    for (int k = 0; k < a.Finds.Count; k++)
                    {
                        PageFind f = a.Finds[k];
                        if (string.IsNullOrEmpty(f.TypeId) || (f.Kind != "gate" && f.Kind != "chip"))
                            continue;
                        boxes++;
                        sb.Append(name).Append("-p").Append(src).Append('\t').Append(f.Kind).Append('\t').Append(f.GateKind ?? "").Append('\t').Append(f.TypeId)
                            .Append('\t').Append(f.TypeText == PartsListTypes.FromList ? "list" : "text").Append('\t')
                            .Append(f.X).Append(',').Append(f.Y).Append(',').Append(f.Width).Append(',').Append(f.Height).Append('\n');
                    }
                }
            }

            File.WriteAllText(Path.Combine(outDir!, "boxes.tsv"), sb.ToString());
            TestContext.Out.WriteLine(pages + " pages, " + boxes + " typed boxes");
            Assert.That(pages, Is.GreaterThan(0));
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
