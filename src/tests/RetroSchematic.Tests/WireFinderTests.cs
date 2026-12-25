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
    /// The wire finder, measured on the one scanned page whose connections are known: card 1050
    /// (sheet 2A50). A wire that ends at two boxes is right when the saved card has a signal with a
    /// pin of both chips (docs/PLAN.md, "Full reading of a new scan", step 3).
    /// </summary>
    public class WireFinderTests
    {
        private static readonly string Dir = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10");

        [Test]
        public void TheWiresOfCard1050_EndAtChipsTheSavedCardJoins_Measured()
        {
            Netlist n = NetlistReader.ReadFile(Path.Combine(Dir, "1050-sync-modem-buffer.rsc"));
            GreyImage page = GreyImage.FromFile(Path.Combine(Dir, "1050-sync-modem-buffer-files", "sources", "2A50-sync-modem-buffer-1050-p64.png"));
            List<WireBox> boxes = new();
            List<string?> codes = new();
            for (int i = 0; i < n.ReviewBoxes!.Count; i++)
            {
                ReviewBox b = n.ReviewBoxes[i];
                if (b.Source != 1 || (b.Kind != ReviewBoxes.KindChip && b.Kind != ReviewBoxes.KindGate) || b.State == ReviewState.Rejected)
                    continue;
                boxes.Add(new WireBox((int)b.X, (int)b.Y, (int)b.Width, (int)b.Height));
                codes.Add(b.Code);
            }

            WireFinding f = WireFinder.Find(page, boxes);

            // the signals each chip is on
            Dictionary<string, HashSet<int>> netsOf = new(StringComparer.Ordinal);
            Dictionary<string, Dictionary<int, int>> pinsOn = new(StringComparer.Ordinal);
            for (int i = 0; i < n.Nets.Count; i++)
            {
                for (int k = 0; k < n.Nets[i].Pins.Count; k++)
                {
                    string at = n.Nets[i].Pins[k].At;
                    int dot = at.IndexOf('.');
                    if (dot < 0)
                        continue;
                    string part = at.Substring(0, dot);
                    if (!netsOf.TryGetValue(part, out HashSet<int>? set))
                    {
                        set = new HashSet<int>();
                        netsOf.Add(part, set);
                        pinsOn.Add(part, new Dictionary<int, int>());
                    }
                    set.Add(i);
                    pinsOn[part][i] = pinsOn[part].GetValueOrDefault(i) + 1;
                }
            }

            int wires = 0, loops = 0, withTwo = 0, pairs = 0, right = 0, unknown = 0, boxEnds = 0, openEnds = 0;
            List<string> wrong = new();
            for (int g = 0; g < f.Wires.Count; g++)
            {
                WireGroup wire = f.Wires[g];
                List<WireEnd> at = new();
                for (int e = 0; e < wire.Ends.Count; e++)
                {
                    if (wire.Ends[e].Box >= 0)
                        at.Add(wire.Ends[e]);
                    else
                        openEnds++;
                }
                boxEnds += at.Count;
                if (at.Count == 0)
                    continue;
                wires++;
                if (wire.HasLoop)
                {
                    loops++;
                    continue;
                }
                if (at.Count < 2)
                    continue;
                withTwo++;
                for (int a = 0; a < at.Count; a++)
                {
                    for (int b = a + 1; b < at.Count; b++)
                    {
                        string? ca = codes[at[a].Box], cb = codes[at[b].Box];
                        if (ca == null || cb == null || !netsOf.ContainsKey(ca) || !netsOf.ContainsKey(cb))
                        {
                            unknown++;
                            continue;
                        }
                        pairs++;
                        bool ok = false;
                        // HashSet enumeration: no index to loop over
                        foreach (int net in netsOf[ca])
                        {
                            if (ca == cb ? pinsOn[ca][net] >= 2 : netsOf[cb].Contains(net))
                            {
                                ok = true;
                                break;
                            }
                        }
                        if (ok)
                            right++;
                        else
                            wrong.Add(ca + " (" + at[a].X + "," + at[a].Y + " " + at[a].Side + ") - " + cb + " (" + at[b].X + "," + at[b].Y + " " + at[b].Side + ")");
                    }
                }
            }

            TestContext.Out.WriteLine("pieces " + f.Segments.Count + ", box pieces " + f.BoxPieces + ", through a box " + f.ThroughBox + ", plain crossings " + f.PlainCrossings);
            TestContext.Out.WriteLine("wires that reach a box " + wires + " (ends at boxes " + boxEnds + "), with a loop " + loops + ", reaching two or more boxes " + withTwo);
            TestContext.Out.WriteLine("chip pairs " + pairs + ", right " + right + ", a box without a known chip " + unknown);
            for (int i = 0; i < wrong.Count; i++)
                TestContext.Out.WriteLine("wrong: " + wrong[i]);
            // measured 2026-12-25: 359 wires reach a box, 60 of them reach two or more boxes, and of
            // the 76 chip pairs those give, 65 are joined in the saved card. Ten of the 11 others
            // have a box at one end whose position code is wrong on this page (the boxes of this
            // card are the finder's, not checked: 11E read as 11B, 13B as 13A, 17C as 17A, 11D as
            // 1D); the last is one chip against itself. The earlier trial joined 5.9 % of the
            // pin pairs. First version: 98 pairs, 79 right; then a line cut in two by a line
            // that crosses it stopped counting as a joint there, which took out wrong joins.
            Assert.That(wires, Is.EqualTo(359));
            Assert.That(pairs, Is.EqualTo(76));
            Assert.That(right, Is.EqualTo(65));
        }

        // The finder's boxes on card 1050 are not checked, and some carry a wrong position code.
        // These are the ones seen wrong on the page while the wires were measured (2026-12-25):
        // a point inside the box, and the code written there on the drawing. The card itself is
        // not changed: its boxes stay as the finder left them (other tests need that).
        private static readonly (int X, int Y, string Code)[] CodesReadOnThePage =
        {
            (2545, 135, "11E"), (2545, 225, "11E"), (375, 565, "11E"),
            (1235, 1260, "1B"), (1235, 1345, "1B"), (1235, 1435, "1B"), (1235, 1520, "1B"),
            (2115, 1100, "13B"), (2115, 1160, "13B"),
            (205, 2150, "11D"), (205, 2215, "11D"), (205, 2290, "11D"),
        };

        [Test]
        public void ThePinsTheWiresOfCard1050Join_AreJoinedInTheSavedCard_Measured()
        {
            Netlist n = NetlistReader.ReadFile(Path.Combine(Dir, "1050-sync-modem-buffer.rsc"));
            GreyImage page = GreyImage.FromFile(Path.Combine(Dir, "1050-sync-modem-buffer-files", "sources", "2A50-sync-modem-buffer-1050-p64.png"));
            ChipCatalog catalog = new(ChipCatalog.Find(Path.Combine(Dir, "1050-sync-modem-buffer.rsc"))!);
            Dictionary<string, string> typeOf = new(StringComparer.Ordinal);
            for (int i = 0; i < n.Parts.Count; i++)
                typeOf[n.Parts[i].Ref] = n.Parts[i].Type;
            List<WirePart> parts = new();
            for (int i = 0; i < n.ReviewBoxes!.Count; i++)
            {
                ReviewBox b = n.ReviewBoxes[i];
                if (b.Source != 1 || (b.Kind != ReviewBoxes.KindChip && b.Kind != ReviewBoxes.KindGate) || b.State == ReviewState.Rejected)
                    continue;
                string? code = b.Code;
                for (int c = 0; c < CodesReadOnThePage.Length; c++)
                {
                    (int x, int y, string onPage) = CodesReadOnThePage[c];
                    if (x >= b.X && x <= b.X + b.Width && y >= b.Y && y <= b.Y + b.Height)
                        code = onPage;
                }
                ChipInfo? chip = code != null && typeOf.TryGetValue(code, out string? type) ? catalog.Get(type) : null;
                parts.Add(new WirePart(new WireBox((int)b.X, (int)b.Y, (int)b.Width, (int)b.Height), chip == null ? null : code, chip, b.Kind == ReviewBoxes.KindGate));
            }

            using PageAnalyser analyser = new(PageAnalyser.DefaultModelsDir);
            WireReading r = WireReader.Read(page, parts, analyser);

            Dictionary<string, int> netOf = new(StringComparer.Ordinal);
            int keyPairs = 0;
            for (int i = 0; i < n.Nets.Count; i++)
            {
                int chipPins = 0;
                for (int k = 0; k < n.Nets[i].Pins.Count; k++)
                {
                    string at = n.Nets[i].Pins[k].At;
                    netOf[at] = i;
                    int dot = at.IndexOf('.');
                    if (dot > 0 && typeOf.ContainsKey(at.Substring(0, dot)))
                        chipPins++;
                }
                keyPairs += chipPins * (chipPins - 1) / 2;
            }

            int ends = r.Ends.Count, noInk = 0, settled = 0, settledNotInCard = 0;
            Dictionary<string, int> why = new(StringComparer.Ordinal);
            for (int i = 0; i < ends; i++)
            {
                WirePinEnd e = r.Ends[i];
                if (e.Text.Length == 0)
                    noInk++;
                if (e.Pin != 0)
                {
                    settled++;
                    if (!netOf.ContainsKey(e.Part + "." + e.Pin))
                        settledNotInCard++;
                }
                else
                {
                    string reason = e.Why.Contains('(') ? e.Why.Substring(0, e.Why.IndexOf('(')).Trim() : e.Why;
                    why[reason] = why.GetValueOrDefault(reason) + 1;
                }
            }
            int pairs = 0, right = 0, notInCard = 0;
            List<string> wrong = new();
            for (int g = 0; g < r.Joined.Count; g++)
            {
                List<string> pins = r.Joined[g];
                for (int a = 0; a < pins.Count; a++)
                {
                    for (int b = a + 1; b < pins.Count; b++)
                    {
                        if (!netOf.TryGetValue(pins[a], out int na) || !netOf.TryGetValue(pins[b], out int nb))
                        {
                            notInCard++;
                            continue;
                        }
                        pairs++;
                        if (na == nb)
                            right++;
                        else
                            wrong.Add(pins[a] + " (" + n.Nets[na].Name + ") - " + pins[b] + " (" + n.Nets[nb].Name + ")");
                    }
                }
            }

            TestContext.Out.WriteLine("wire ends on boxes " + ends + ", no number found " + noInk + ", pin settled " + settled + " (of them not a pin on any signal of the card: " + settledNotInCard + ")");
            // a Dictionary has no index to loop over
            foreach (KeyValuePair<string, int> pair in why)
                TestContext.Out.WriteLine("  not settled, " + pair.Value + ": " + pair.Key);
            TestContext.Out.WriteLine("wires joining two or more settled pins " + r.Joined.Count + "; pin pairs " + pairs + ", right " + right + ", with a pin the card has on no signal " + notInCard);
            TestContext.Out.WriteLine("pin pairs between chips in the saved card: " + keyPairs);
            for (int i = 0; i < wrong.Count; i++)
                TestContext.Out.WriteLine("wrong: " + wrong[i]);
            // measured 2026-12-25, pin numbers read by the letter network: 433 wire ends on boxes,
            // 201 get a pin, 17 wires join two or more of them, 19 pin pairs, 16 right. Not good
            // enough to write into a card. Many boxes of this card carry a wrong code or outline
            // (they are the finder's, not checked), so this number is lower than the reader's own.
            Assert.That(settled, Is.EqualTo(201));
            Assert.That(pairs, Is.EqualTo(19));
            Assert.That(right, Is.EqualTo(16));
        }

        /// <summary>
        /// The pin settled at each wire end of card 1002 against the pin numbers a person checked
        /// on that page (404 boxes): how many ends get a pin, and how many of those are right.
        /// </summary>
        [Test]
        public void ThePinsSettledOnCard1002_AgainstThePinNumbersAPersonChecked_Measured()
        {
            string file = Path.Combine(Dir, "1002-registers.rsc");
            Netlist n = NetlistReader.ReadFile(file);
            GreyImage page = GreyImage.FromFile(Path.Combine(Dir, "1002-registers-files", "sources", "2A02-p5.png"));
            ChipCatalog catalog = new(ChipCatalog.Find(file)!);
            Dictionary<string, string> typeOf = new(StringComparer.Ordinal);
            for (int i = 0; i < n.Parts.Count; i++)
                typeOf[n.Parts[i].Ref] = n.Parts[i].Type;
            List<WirePart> parts = new();
            for (int i = 0; i < n.SymbolBoxes!.Count; i++)
            {
                SymbolBox b = n.SymbolBoxes[i];
                if (b.Source != 1 || (b.Kind != "chip" && b.Kind != "gate"))
                    continue;
                ChipInfo? chip = b.Ref != null && typeOf.TryGetValue(b.Ref, out string? type) ? catalog.Get(type) : null;
                parts.Add(new WirePart(new WireBox((int)b.X, (int)b.Y, (int)b.Width, (int)b.Height), b.Ref, chip, b.Kind == "gate"));
            }

            using PageAnalyser analyser = new(PageAnalyser.DefaultModelsDir);
            WireReading r = WireReader.Read(page, parts, analyser);

            int ends = 0, withKey = 0, settled = 0, right = 0, open = 0, textRight = 0;
            List<string> wrong = new();
            Dictionary<string, int> why = new(StringComparer.Ordinal);
            for (int i = 0; i < r.Ends.Count; i++)
            {
                WirePinEnd e = r.Ends[i];
                if (e.Part == null)
                    continue;
                ends++;
                WireEnd at = r.Wires.Wires[e.Wire].Ends[e.End];
                // the checked pin box nearest the end, within the reader's own reach
                string? key = null;
                double best = 60;
                for (int b = 0; b < n.ReviewBoxes!.Count; b++)
                {
                    ReviewBox box = n.ReviewBoxes[b];
                    if (box.Source != 1 || box.Kind != ReviewBoxes.KindPin || box.State == ReviewState.Rejected || box.State == ReviewState.NotChecked || box.Text == null)
                        continue;
                    double cx = box.X + (box.Width / 2), cy = box.Y + (box.Height / 2);
                    double d = Math.Abs(cx - at.X) + Math.Abs(cy - at.Y);
                    if (d < best)
                    {
                        best = d;
                        key = box.Text;
                    }
                }
                if (key == null)
                    continue;
                withKey++;
                if (e.Text == key)
                    textRight++;
                if (e.Pin == 0)
                {
                    open++;
                    string reason = e.Why.Contains('(') ? e.Why.Substring(0, e.Why.IndexOf('(')).Trim() : e.Why;
                    why[reason] = why.GetValueOrDefault(reason) + 1;
                    continue;
                }
                settled++;
                if (e.Pin.ToString(System.Globalization.CultureInfo.InvariantCulture) == key)
                    right++;
                else
                    wrong.Add(e.Part + " at " + at.X + "," + at.Y + " " + at.Side + ": checked " + key + ", settled " + e.Pin + " (read " + e.Text + ", sure " + e.Sure.ToString("0.00", System.Globalization.CultureInfo.InvariantCulture) + ")");
            }
            TestContext.Out.WriteLine("wire ends on boxes with a part " + ends + ", of them with a checked pin number near " + withKey);
            TestContext.Out.WriteLine("read right with nothing else known " + textRight + "; settled " + settled + ", right " + right + ", wrong " + (settled - right) + "; not settled " + open);
            // a Dictionary has no index to loop over
            foreach (KeyValuePair<string, int> pair in why)
                TestContext.Out.WriteLine("  not settled, " + pair.Value + ": " + pair.Key);
            for (int i = 0; i < wrong.Count; i++)
                TestContext.Out.WriteLine("wrong: " + wrong[i]);
            // measured 2026-12-25: the card is drawn as wide register slices that are not placed
            // as chips (codes such as 15-16BC), so only 44 wire ends lie on a placed part and 24
            // of those have a checked pin number near: 13 settled, 10 right, 3 wrong
            Assert.That(withKey, Is.EqualTo(24));
            Assert.That(settled, Is.EqualTo(13));
            Assert.That(right, Is.EqualTo(10));
        }
    }
}
