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
            // measured 2026-12-25: 338 wires reach a box, 57 of them reach two or more boxes, and of
            // the 75 chip pairs those give, 67 are joined in the saved card. Each of the 8 others
            // has a box at one end whose position code is wrong on this page (the boxes of this
            // card are the finder's, not checked: 11E read as 11B, 13B as 13A, 17C as 17A). The
            // earlier trial joined 5.9 % of the pin pairs. How it got here: 98 pairs with 79
            // right at first; a line cut in two by a line that crosses it stopped counting as a
            // joint there (76 and 65); strokes of letters stopped counting as wires (75 and 67).
            Assert.That(wires, Is.EqualTo(338));
            Assert.That(pairs, Is.EqualTo(75));
            Assert.That(right, Is.EqualTo(67));
        }

        // The finder's boxes on card 1050 are not checked, and many carry a wrong position code
        // or none. These are the codes written on the drawing at those boxes, read off the page
        // box by box while the wires were measured (2026-12-25), by the box's place in the
        // card's list. An empty code is a box that is no symbol (it lies over pin numbers). The
        // card itself is not changed: its boxes stay as the finder left them (other tests need
        // that). The outlines are not put right here: three boxes lie on chip 7A, one box
        // spans the lower 3C and 1D.
        private static readonly Dictionary<int, string> CodesReadOnThePage = new()
        {
            [20] = "3B",
            [44] = "3B",
            [33] = "3B",
            [21] = "11A",
            [22] = "11A",
            [23] = "11A",
            [32] = "1B",
            [36] = "1B",
            [40] = "1B",
            [48] = "1B",
            [35] = "15A",
            [92] = "15A",
            [37] = "17C",
            [42] = "17C",
            [49] = "17C",
            [85] = "17C",
            [39] = "17B",
            [47] = "17B",
            [45] = "",
            [51] = "11D",
            [84] = "11D",
            [54] = "13A",
            [55] = "13A",
            [58] = "13A",
            [76] = "13A",
            [63] = "11E",
            [67] = "11E",
            [79] = "11E",
            [64] = "7B",
            [82] = "9B",
            [71] = "17A",
            [87] = "19A",
            [83] = "13B",
            [90] = "13B",
            [91] = "13B",
        };

        // Card 1050 as the wire reader is given it: the saved card, its page, and its chip and
        // gate boxes with the codes read on the page.
        private static List<WirePart> Card1050(out Netlist n, out GreyImage page, out Dictionary<string, string> typeOf)
        {
            n = NetlistReader.ReadFile(Path.Combine(Dir, "1050-sync-modem-buffer.rsc"));
            page = GreyImage.FromFile(Path.Combine(Dir, "1050-sync-modem-buffer-files", "sources", "2A50-sync-modem-buffer-1050-p64.png"));
            ChipCatalog catalog = new(ChipCatalog.Find(Path.Combine(Dir, "1050-sync-modem-buffer.rsc"))!);
            typeOf = new(StringComparer.Ordinal);
            for (int i = 0; i < n.Parts.Count; i++)
                typeOf[n.Parts[i].Ref] = n.Parts[i].Type;
            List<WirePart> parts = new();
            for (int i = 0; i < n.ReviewBoxes!.Count; i++)
            {
                ReviewBox b = n.ReviewBoxes[i];
                if (b.Source != 1 || (b.Kind != ReviewBoxes.KindChip && b.Kind != ReviewBoxes.KindGate) || b.State == ReviewState.Rejected)
                    continue;
                string? code = CodesReadOnThePage.TryGetValue(i, out string? onPage) ? onPage : b.Code;
                if (code != null && code.Length == 0)
                    continue;
                ChipInfo? chip = code != null && typeOf.TryGetValue(code, out string? type) ? catalog.Get(type) : null;
                parts.Add(new WirePart(new WireBox((int)b.X, (int)b.Y, (int)b.Width, (int)b.Height), chip == null ? null : code, chip, b.Kind == ReviewBoxes.KindGate));
            }
            return parts;
        }

        /// <summary>
        /// The signal names read at the open ends of card 1050's wires, against the name of the
        /// signal the saved card has on the pins of the same wire.
        /// </summary>
        [Test]
        public void TheNamesReadAtOpenWireEndsOfCard1050_AgainstTheSignalOfThePinOnThatWire_Measured()
        {
            List<WirePart> parts = Card1050(out Netlist n, out GreyImage page, out _);
            using PageAnalyser analyser = new(PageAnalyser.DefaultModelsDir);
            // the wire reader the way the program runs it: with the pin-number network of the models folder
            using PinNumberNet? pinNet = PinNumberNet.InModels(PageAnalyser.DefaultModelsDir);
            WireReading r = WireReader.Read(page, parts, analyser, pinNet: pinNet);
            List<SignalNameReading> names = SignalNameReader.Read(page, r.Wires, analyser);

            Dictionary<string, int> netOf = new(StringComparer.Ordinal);
            for (int i = 0; i < n.Nets.Count; i++)
            {
                for (int k = 0; k < n.Nets[i].Pins.Count; k++)
                    netOf[n.Nets[i].Pins[k].At] = i;
            }
            // the signal of each wire, from its settled pins; -1 none, -2 pins of two signals
            int[] netOfWire = new int[r.Wires.Wires.Count];
            Array.Fill(netOfWire, -1);
            for (int i = 0; i < r.Ends.Count; i++)
            {
                WirePinEnd e = r.Ends[i];
                if (e.Pin == 0 || !netOf.TryGetValue(e.Part + "." + e.Pin, out int net))
                    continue;
                netOfWire[e.Wire] = netOfWire[e.Wire] == -1 || netOfWire[e.Wire] == net ? net : -2;
            }

            int withKey = 0, nameRight = 0, bothRight = 0, levelRead = 0, alike = 0, alikeLevel = 0;
            for (int i = 0; i < names.Count; i++)
            {
                SignalNameReading name = names[i];
                int net = netOfWire[name.Wire];
                if (net < 0)
                    continue;
                Net key = n.Nets[net];
                // a signal the card names after a pin (N_11E_3) has no name on the drawing
                if (key.Name.StartsWith("N_", StringComparison.Ordinal))
                    continue;
                withKey++;
                bool same = name.Text == key.Name;
                bool level = name.Level == (key.Active == ActiveLevel.High ? '1' : '0');
                if (name.Level != ' ')
                    levelRead++;
                if (same)
                    nameRight++;
                if (same && level)
                    bothRight++;
                if (SignalNameReader.LookAlike(name.Text, key.Name))
                {
                    alike++;
                    if (level)
                        alikeLevel++;
                }
                WireEnd at = r.Wires.Wires[name.Wire].Ends[name.End];
                TestContext.Out.WriteLine((same ? (level ? "right " : "name  ") : "wrong ") + at.X + "," + at.Y + " " + at.Side + " read " + name.Text + " level '" + name.Level + "' sure " + name.Sure.ToString("0.00", System.Globalization.CultureInfo.InvariantCulture) + " | card " + key.Name + " active " + key.Active);
            }
            TestContext.Out.WriteLine("names read at open ends " + names.Count + "; on a wire whose pin has a named signal in the card " + withKey + ": name right " + nameRight + ", name and level right " + bothRight + ", a level read " + levelRead
                + "; right when look-alikes count as one (O Q 0, I 1, S 5, G 6): name " + alike + ", name and level " + alikeLevel);
            // measured 2026-12-25, the first name reader: 373 names read; 114 of them stand on a
            // wire whose settled pin has a named signal in the saved card. The name is right on
            // 43, name and level on 40; with look-alikes taken as one, 71 and 61. Part of the
            // misses are a wrong key (the pin of the wire was settled wrongly), the rest are
            // letters the letter network misreads (M as H, D as O) and names cut short.
            // 2026-12-26: the pin numbers are read by the pin-number network (models/pins-A.onnx,
            // in use on the owner's word; card 1050 is never trained on). More wire ends get a
            // pin, so more names have a signal to be held against: 114 -> 172 with a key, name
            // right 43 -> 75, name and level 40 -> 68, with look-alikes 71 -> 113 and 61 -> 98.
            // The name reader itself is unchanged: still 373 names.
            Assert.That(names.Count, Is.EqualTo(373));
            Assert.That(withKey, Is.EqualTo(172));
            Assert.That(nameRight, Is.EqualTo(75));
            Assert.That(bothRight, Is.EqualTo(68));
            Assert.That(alike, Is.EqualTo(113));
            Assert.That(alikeLevel, Is.EqualTo(98));
        }

        [Test]
        public void ThePinsTheWiresOfCard1050Join_AreJoinedInTheSavedCard_Measured()
        {
            List<WirePart> parts = Card1050(out Netlist n, out GreyImage page, out Dictionary<string, string> typeOf);

            using PageAnalyser analyser = new(PageAnalyser.DefaultModelsDir);
            // the wire reader the way the program runs it: with the pin-number network of the models folder
            using PinNumberNet? pinNet = PinNumberNet.InModels(PageAnalyser.DefaultModelsDir);
            WireReading r = WireReader.Read(page, parts, analyser, pinNet: pinNet);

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
            // measured 2026-12-25, pin numbers read by the letter network, the boxes with the
            // codes read on the page: 408 wire ends on boxes, 201 get a pin, 18 wires join two or
            // more of them, 22 pin pairs, 17 right. Not good enough to write into a card. An
            // earlier version had 24 pairs with 21 right, but it gave a pin that two wire ends
            // read to one of them by a toss-up (the build machine tossed the other way and the
            // test failed there); now neither end gets it, and a gate symbol is matched to a
            // gate of its chip as a whole.
            // 2026-12-26: with the pin-number network (models/pins-A.onnx, in use on the owner's
            // word; card 1050 is never trained on) 284 of the 408 ends get a pin, 26 wires join
            // two or more of them, 40 pin pairs, 39 right (wrong: 3D.13 - 3E.14).
            Assert.That(settled, Is.EqualTo(284));
            Assert.That(pairs, Is.EqualTo(40));
            Assert.That(right, Is.EqualTo(39));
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
            // the wire reader the way the program runs it: with the pin-number network of the models folder
            using PinNumberNet? pinNet = PinNumberNet.InModels(PageAnalyser.DefaultModelsDir);
            WireReading r = WireReader.Read(page, parts, analyser, pinNet: pinNet);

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
            // the pictures cut for a pin-number network: one for each end, in the same order
            List<byte[]> crops = PinNumberReader.Crops(page, r.Wires);
            Assert.That(crops.Count, Is.EqualTo(r.Ends.Count));
            for (int i = 0; i < crops.Count; i++)
                Assert.That(crops[i].Length, Is.EqualTo(PinNumberReader.CropWidth * PinNumberReader.CropHeight));

            TestContext.Out.WriteLine("wire ends on boxes with a part " + ends + ", of them with a checked pin number near " + withKey);
            TestContext.Out.WriteLine("read right with nothing else known " + textRight + "; settled " + settled + ", right " + right + ", wrong " + (settled - right) + "; not settled " + open);
            // a Dictionary has no index to loop over
            foreach (KeyValuePair<string, int> pair in why)
                TestContext.Out.WriteLine("  not settled, " + pair.Value + ": " + pair.Key);
            for (int i = 0; i < wrong.Count; i++)
                TestContext.Out.WriteLine("wrong: " + wrong[i]);
            // measured 2026-12-25: the card is drawn as wide register slices that are not placed
            // as chips (codes such as 15-16BC), so only 25 wire ends lie on a placed part and 13
            // of those have a checked pin number near: 6 settled, 5 right, 1 wrong
            // 2026-12-26: with the pin-number network (models/pins-A.onnx) 8 settled, 8 right,
            // none wrong. This card's page was not kept out of the network's training, so the
            // number pins what the program does and is no measure of the network.
            Assert.That(withKey, Is.EqualTo(13));
            Assert.That(settled, Is.EqualTo(8));
            Assert.That(right, Is.EqualTo(8));
        }
    }
}
