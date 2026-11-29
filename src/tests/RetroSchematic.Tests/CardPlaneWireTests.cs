//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Mcp;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The whole-card plane, step 2 (docs/PLAN.md, "Whole-card view"), on card 3207: the wires
    /// and name tags between the frames, the stored place of a frame (<c>layout.blocks</c>), the
    /// search over every block, and a chip picked on the board photo.
    /// </summary>
    [TestFixture]
    public class CardPlaneWireTests
    {
        private static readonly string Sheet3207 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3207-scsi-floppy.rsc");
        private static readonly string Catalog = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");
        private string _out = "";

        [SetUp]
        public void SetUp()
        {
            _out = Path.Combine(TestContext.CurrentContext.WorkDirectory, "card-plane-" + TestContext.CurrentContext.Test.Name);
        }

        [TearDown]
        public void TearDown()
        {
            string dir = Path.GetDirectoryName(_out)!;
            string[] files = Directory.GetFiles(dir, Path.GetFileName(_out) + "*");
            for (int i = 0; i < files.Length; i++)
                File.Delete(files[i]);
        }

        // measured 2026-11-29: with each port on the edge facing the blocks it joins (the
        // default since 2026-11-29) 60 wires, 100 long hops, 7 with no clean route; with the
        // fixed rule (inputs left, setting off) 26, 137 and 4, as before that change
        [TestCase(true, 60, 100, 7)]
        [TestCase(false, 26, 137, 4)]
        public void Card3207_EveryPortSignal_IsJoined_ByAWireOrNameTags(bool face, int wiresWanted, int longHopWanted, int noRouteWanted)
        {
            Netlist root = NetlistReader.ReadFile(Sheet3207);
            SchematicDrawing plane = CardPlane.Build(root, SymbolStyle.NorskData, new LayoutOptions { Catalog = new ChipCatalog(Catalog), PlanePortsFacePartners = face }, null);
            List<CardSignal> signals = CardPlane.Signals(root);

            // the card signal keys are the names the flattened card gives the same signals
            HashSet<string> flat = new(StringComparer.Ordinal);
            Netlist f = Hierarchy.Flatten(root);
            for (int i = 0; i < f.Nets.Count; i++)
                flat.Add(SheetLayout.NetKey(f.Nets[i]));

            int ends = 0, multi = 0, single = 0, singleOff = 0, wires = 0, longHop = 0, noRoute = 0, offPlane = 0;
            for (int i = 0; i < signals.Count; i++)
            {
                CardSignal c = signals[i];
                Assert.That(flat.Contains(c.Key), Is.True, c.Key + " is a signal of the flattened card");
                ends += c.Ends.Count;
                bool wired = plane.WireBranches.ContainsKey(c.Key);
                bool tagged = plane.NameTags.TryGetValue(c.Key, out string? why);
                Assert.That(wired && tagged, Is.False, c.Key + " has a wire or tags, not both");
                if (c.Ends.Count > 1)
                {
                    multi++;
                    Assert.That(wired || tagged, Is.True, c.Key + " is joined");
                }
                else
                {
                    single++;
                    if (c.Elsewhere)
                        singleOff++;
                    Assert.That(tagged, Is.EqualTo(c.Elsewhere), c.Key + ": one end gets a tag exactly when the signal goes on off the plane");
                }
                if (wired)
                    wires++;
                else if (why == CardPlane.TagLongHop)
                    longHop++;
                else if (why == CardPlane.TagNoRoute)
                    noRoute++;
                else if (why == CardPlane.TagOffPlane)
                    offPlane++;
            }
            TestContext.Out.WriteLine($"card 3207: {signals.Count} card signals, {ends} port ends; {multi} with two or more ends: {wires} wires, {longHop} long hops, {noRoute} no clean route; {single} with one end, {singleOff} of them go off the plane");
            // measured 2026-11-29 with LongHop 3000 (docs/PLAN.md has the numbers for other limits)
            Assert.That(signals.Count, Is.EqualTo(260));
            Assert.That(ends, Is.EqualTo(442));
            Assert.That(multi, Is.EqualTo(167));
            Assert.That(wires, Is.EqualTo(wiresWanted));
            Assert.That(longHop, Is.EqualTo(longHopWanted));
            Assert.That(noRoute, Is.EqualTo(noRouteWanted));
            Assert.That(single, Is.EqualTo(93));
            Assert.That(offPlane, Is.EqualTo(singleOff));
            Assert.That(singleOff, Is.EqualTo(88));
        }

        [Test]
        public void Card3207_AWireRunsFromPortEndToPortEnd_RoundEveryFrame_AndNoTagLiesOnAWire()
        {
            Netlist root = NetlistReader.ReadFile(Sheet3207);
            SchematicDrawing plane = CardPlane.Build(root, SymbolStyle.NorskData, new LayoutOptions { Catalog = new ChipCatalog(Catalog) }, null);
            List<CardSignal> signals = CardPlane.Signals(root);
            List<PartFrame> frames = new(plane.InstanceFrames.Values);
            List<DrawItem> wires = new();
            for (int i = 0; i < plane.Items.Count; i++)
            {
                DrawItem it = plane.Items[i];
                if (it.Role == DrawRole.Wire && plane.WireBranches.ContainsKey(it.Owner.Substring(4)))
                    wires.Add(it);
            }
            Assert.That(wires.Count, Is.GreaterThan(0));
            for (int w = 0; w < wires.Count; w++)
            {
                DrawItem it = wires[w];
                Assert.That(it.X1 == it.X2 || it.Y1 == it.Y2, Is.True, "level or upright");
                for (int k = 0; k < frames.Count; k++)
                    Assert.That(Crosses(it, frames[k]), Is.False, it.Owner + " runs into a frame");
            }
            // every end of a wired signal is a point of its wire
            for (int i = 0; i < signals.Count; i++)
            {
                if (!plane.WireBranches.TryGetValue(signals[i].Key, out List<List<DrawPoint>>? branches))
                    continue;
                for (int e = 0; e < signals[i].Ends.Count; e++)
                {
                    DrawPoint end = plane.Pins[signals[i].Ends[e].Key];
                    bool on = false;
                    for (int b = 0; b < branches.Count; b++)
                    {
                        for (int p = 0; p < branches[b].Count; p++)
                            on |= branches[b][p].X == end.X && branches[b][p].Y == end.Y;
                    }
                    Assert.That(on, Is.True, signals[i].Ends[e].Key + " is on the wire of " + signals[i].Key);
                }
            }
            // a name tag's text lies on its end's row; no wire of another signal runs through it
            int tags = 0;
            for (int i = 0; i < plane.Items.Count; i++)
            {
                DrawItem t = plane.Items[i];
                if (t.Kind != DrawKind.Text || t.Role != DrawRole.SignalName || !plane.NameTags.ContainsKey(t.Owner.Substring(4)))
                    continue;
                tags++;
                double y = t.Y1 - 3, left = t.X1, right = t.X1 + SheetLayout.TextWidth(t.Text, t.Subscript, t.FontSize);
                for (int w = 0; w < wires.Count; w++)
                {
                    DrawItem it = wires[w];
                    bool through = it.Y1 == it.Y2
                        ? Math.Abs(it.Y1 - y) < 4 && Math.Max(it.X1, it.X2) > left && Math.Min(it.X1, it.X2) < right
                        : it.X1 > left && it.X1 < right && Math.Min(it.Y1, it.Y2) < y && Math.Max(it.Y1, it.Y2) > y;
                    Assert.That(through, Is.False, "the tag " + t.Text + " lies on the wire of " + it.Owner);
                }
            }
            Assert.That(tags, Is.GreaterThan(0));
        }

        [Test]
        public void TracingACardSignal_LightsItsWire_AndItsPinsInEveryBlock()
        {
            SheetSession s = new(Sheet3207, SymbolStyle.NorskData, Catalog);
            s.SetWholeCard(true);
            CardSignal? c = null;
            List<CardSignal> signals = CardPlane.Signals(s.Editor.Root);
            for (int i = 0; i < signals.Count && c == null; i++)
            {
                if (s.Drawing.WireBranches.ContainsKey(signals[i].Key) && signals[i].Ends[0].Block != signals[i].Ends[1].Block)
                    c = signals[i];
            }
            Assert.That(c, Is.Not.Null, "a wire between two blocks");
            string owner = "net:" + c!.Key;
            Assert.That(s.SignalAt(owner), Is.EqualTo(c.Key));
            s.PickAndTrace(owner);
            Assert.That(s.Traced, Is.EqualTo(c.Key));
            Assert.That(s.Describe(), Is.Not.Empty, "described from the signal's own level");
            Assert.That(s.SignalInfoOf(c.Key), Is.Not.Null);
            Assert.That(s.AreaOf(owner, out _, out _), Is.True);

            int wire = 0, inside = 0;
            for (int i = 0; i < s.Drawing.Items.Count; i++)
            {
                DrawItem it = s.Drawing.Items[i];
                if (it.Owner == owner && it.Role == DrawRole.Wire)
                {
                    wire++;
                    Assert.That(s.TraceOf(it), Is.EqualTo(TraceRole.Signal));
                    Assert.That(s.IsLit(it), Is.True, "the pick lights the wire");
                }
                for (int e = 0; e < c.Ends.Count; e++)
                {
                    if (it.Owner == "net:" + c.Ends[e].Block + "/" + SheetLayout.NetKey(c.Ends[e].Inner))
                    {
                        inside++;
                        Assert.That(s.TraceOf(it), Is.EqualTo(TraceRole.Signal), it.Owner);
                    }
                }
            }
            Assert.That(wire, Is.GreaterThan(0));
            Assert.That(inside, Is.GreaterThan(0), "the signal's wires and labels inside the blocks light too");
            List<string> pins = s.TracedPins();
            for (int e = 0; e < c.Ends.Count; e++)
            {
                List<PinReference> inner = c.Ends[e].Inner.Pins;
                for (int k = 0; k < inner.Count; k++)
                    Assert.That(pins, Does.Contain(c.Ends[e].Block + "/" + inner[k].At));
            }
        }

        [Test]
        public void AStoredPlace_PutsTheFrameThere_TheOthersArePackedRoundIt_AndItIsSavedAndUndone()
        {
            SheetEditor ed = new(NetlistReader.ReadFile(Sheet3207), new ChipCatalog(Catalog)) { ReadOnly = false };
            LayoutOptions options = new() { Catalog = new ChipCatalog(Catalog) };
            SchematicDrawing packed = CardPlane.Build(ed.Root, SymbolStyle.NorskData, options, null);
            Assert.That(packed.InstanceFrames["LO_FLOPPY"].X, Is.Not.EqualTo(600 * SheetLayout.UnitsPerMm));

            // LO_FLOPPY at the top left, where DIFF_SCSI was packed
            ed.SetBlockOffset("LO_FLOPPY", 600, 300);
            Assert.That(ed.FindBlockOffset("LO_FLOPPY"), Is.Not.Null);
            SchematicDrawing placed = CardPlane.Build(ed.Root, SymbolStyle.NorskData, options, null);
            // the place is stored in mm; the plane is in drawing units (UnitsPerMm to the mm)
            Assert.That(placed.InstanceFrames["LO_FLOPPY"].X, Is.EqualTo(600 * SheetLayout.UnitsPerMm));
            Assert.That(placed.InstanceFrames["LO_FLOPPY"].Y, Is.EqualTo(300 * SheetLayout.UnitsPerMm));
            List<string> names = new(placed.InstanceFrames.Keys);
            for (int i = 0; i < names.Count; i++)
            {
                for (int k = i + 1; k < names.Count; k++)
                    Assert.That(Overlap(placed.InstanceFrames[names[i]], placed.InstanceFrames[names[k]]), Is.False, names[i] + " and " + names[k]);
            }

            // saved in the file, and read back
            string text = NetlistReader.Write(ed.Root);
            Assert.That(text, Does.Contain("\"blocks\": ["));
            Netlist back = NetlistReader.Parse(text);
            Assert.That(back.Layout!.Blocks![0].Block, Is.EqualTo("LO_FLOPPY"));
            Assert.That(back.Layout.Blocks[0].X, Is.EqualTo(600));

            // one undo step; clearing drops the entry
            ed.Undo();
            Assert.That(ed.FindBlockOffset("LO_FLOPPY"), Is.Null);
            ed.Redo();
            Assert.That(ed.FindBlockOffset("LO_FLOPPY")!.Y, Is.EqualTo(300));
            ed.ClearBlockOffset("LO_FLOPPY");
            Assert.That(ed.Root.Layout!.Blocks, Is.Null);
            Assert.That(CardPlane.Build(ed.Root, SymbolStyle.NorskData, options, null).InstanceFrames["LO_FLOPPY"], Is.EqualTo(packed.InstanceFrames["LO_FLOPPY"]));

            Assert.Throws<SheetEditException>(() => ed.SetBlockOffset("SCSI", 0, 0), "SCSI holds no chips");
            Assert.Throws<SheetEditException>(() => ed.SetBlockOffset("NOPE", 0, 0));
            Assert.Throws<SheetEditException>(() => ed.SetBlockOffset("LO_FLOPPY", -6, 0));
            Assert.Throws<SheetEditException>(() => ed.ClearBlockOffset("LO_FLOPPY"));
            ed.ReadOnly = true;
            Assert.Throws<SheetEditException>(() => ed.SetBlockOffset("LO_FLOPPY", 0, 0));
        }

        [Test]
        public void TheReader_RefusesABrokenBlockPlace()
        {
            string text = File.ReadAllText(Sheet3207);
            Assert.That(NetlistReader.Parse(WithBlocks(text, "{\"block\": \"LO_FLOPPY\", \"x\": 6, \"y\": 6}")).Layout!.Blocks!.Count, Is.EqualTo(1));
            Assert.That(Assert.Throws<NetlistException>(() => NetlistReader.Parse(WithBlocks(text, "{\"block\": \"NOPE\", \"x\": 6, \"y\": 6}")))!.Message, Does.Contain("not in the file"));
            Assert.That(Assert.Throws<NetlistException>(() => NetlistReader.Parse(WithBlocks(text, "{\"block\": \"LO_FLOPPY\", \"x\": 6, \"y\": 6}, {\"block\": \"LO_FLOPPY\", \"x\": 0, \"y\": 0}")))!.Message, Does.Contain("twice"));
            Assert.That(Assert.Throws<NetlistException>(() => NetlistReader.Parse(WithBlocks(text, "{\"block\": \"LO_FLOPPY\", \"x\": -1, \"y\": 6}")))!.Message, Does.Contain("0 or more"));
        }

        [Test]
        public void SetBlockOffset_TheMcpTool_SavesThePlace()
        {
            SheetTools t = new(TestContext.CurrentContext.TestDirectory);
            t.OpenSheet(Sheet3207);
            Assert.Throws<ModelContextProtocol.McpException>(() => t.SetBlockOffset("LO_FLOPPY", 60, 60), "read-only");
            t.SetEditMode(true);
            Assert.That(t.SetBlockOffset("LO_FLOPPY", 60, 120), Does.Contain("60, 120 mm"));
            Assert.Throws<ModelContextProtocol.McpException>(() => t.SetBlockOffset("SCSI", 0, 0));
            string file = _out + ".rsc";
            t.SaveSheet(file);
            Netlist back = NetlistReader.ReadFile(file);
            Assert.That(back.Layout!.Blocks!.Count, Is.EqualTo(1));
            Assert.That(back.Layout.Blocks[0].Y, Is.EqualTo(120));
            Assert.That(t.SetBlockOffset("LO_FLOPPY", clear: true), Does.Contain("packed"));
        }

        [Test]
        public void SearchOnThePlane_FindsEveryBlock_EachResultWithItsBlock()
        {
            SheetSession s = new(Sheet3207, SymbolStyle.NorskData, Catalog);
            // the top level of card 3207 holds no chips: a search there finds no 14D
            Assert.That(s.Search("14D"), Is.Empty);
            s.SetWholeCard(true);
            List<string> found = s.Search("14D");
            List<string> parts = new();
            for (int i = 0; i < found.Count; i++)
            {
                if (found[i].StartsWith("part:", StringComparison.Ordinal))
                    parts.Add(found[i]);
            }
            Assert.That(parts.Count, Is.EqualTo(2), "14D is drawn in two blocks");
            for (int i = 0; i < parts.Count; i++)
            {
                Assert.That(s.Drawing.Frames.ContainsKey(parts[i].Substring(5)), Is.True, parts[i] + " is on the plane");
                s.PickAndTrace(parts[i]);
                Assert.That(s.Describe(), Does.StartWith("Part 14D"));
                Assert.That(s.PageLabelOf(parts[i]), Is.Empty, "the plane has no pages");
            }
            // a pin search carries the block too, and a card signal is found by its name
            List<string> pins = s.Search("32E.2");
            Assert.That(pins, Does.Contain("pin:LO_FLOPPY/32E.2"));
            List<string> nets = s.Search("BDAP");
            Assert.That(nets, Does.Contain("net:BDAP_0"), "the card signal on the top level");
        }

        [Test]
        public void APickOnTheBoardPhoto_SelectsTheChipInItsBlock()
        {
            // on the plane: the owner carries the block; a chip in two blocks keeps the block
            // already picked, else the first shown block that holds it
            SheetSession s = new(Sheet3207, SymbolStyle.NorskData, Catalog);
            s.SetWholeCard(true);
            s.PickChip("part:32E");
            Assert.That(s.Selected, Is.EqualTo("part:LO_FLOPPY/32E"));
            Assert.That(s.PartRefOf(s.Selected), Is.EqualTo("32E"));
            Assert.That(s.Describe(), Does.StartWith("Part 32E"));
            List<string> with14D = new();
            List<BlockDefinition> areas = CardPlane.Areas(s.Editor.Root);
            for (int a = 0; a < areas.Count; a++)
            {
                for (int p = 0; p < areas[a].Parts.Count; p++)
                {
                    if (areas[a].Parts[p].Ref == "14D")
                        with14D.Add(areas[a].Name);
                }
            }
            Assert.That(s.OwnerOnView("part:14D"), Is.EqualTo("part:" + with14D[0] + "/14D"));
            s.Select("part:" + with14D[1] + "/14D");
            Assert.That(s.OwnerOnView("part:14D"), Is.EqualTo("part:" + with14D[1] + "/14D"), "stays in the block picked");
            s.Select("");
            s.SetBlockShown(with14D[0], false);
            Assert.That(s.OwnerOnView("part:14D"), Is.EqualTo("part:" + with14D[1] + "/14D"), "a shown block first");

            // on a block's own drawing: the block that holds the chip is opened
            SheetSession own = new(Sheet3207, SymbolStyle.NorskData, Catalog);
            Assert.That(own.Editor.LevelPath, Is.Empty);
            own.PickChip("part:32E");
            Assert.That(string.Join("/", own.Editor.LevelPath), Is.EqualTo(string.Join("/", CardPlane.PathTo(own.Editor.Root, "LO_FLOPPY")!)));
            Assert.That(own.Selected, Is.EqualTo("part:32E"));
            Assert.That(own.Describe(), Does.StartWith("Part 32E"));
        }

        // the file's text with layout.blocks added on the top level (3207 has no top layout)
        private static string WithBlocks(string text, string entries)
        {
            int at = text.IndexOf("\"parts\"", StringComparison.Ordinal);
            return text.Substring(0, at) + "\"layout\": { \"wires\": [], \"blocks\": [ " + entries + " ] },\n  " + text.Substring(at);
        }

        // does a level or upright wire piece run inside a frame (touching its edge is allowed)?
        private static bool Crosses(DrawItem w, PartFrame f)
        {
            double l = Math.Min(w.X1, w.X2), r = Math.Max(w.X1, w.X2), t = Math.Min(w.Y1, w.Y2), b = Math.Max(w.Y1, w.Y2);
            return r > f.X && l < f.X + f.Width && b > f.Y && t < f.Y + f.Height;
        }

        private static bool Overlap(PartFrame a, PartFrame b)
            => a.X < b.X + b.Width && b.X < a.X + a.Width && a.Y < b.Y + b.Height && b.Y < a.Y + a.Height;
    }
}
