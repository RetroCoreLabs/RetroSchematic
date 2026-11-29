//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// Where the whole-card plane puts the block ports (owner, 2026-11-29): by default on the
    /// frame edge facing the blocks each port joins; with the setting off, the fixed rule
    /// (inputs left, the others right). Each stub carries a direction arrow.
    /// </summary>
    [TestFixture]
    public class CardPlanePortSideTests
    {
        private static readonly string Sheet3207 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3207-scsi-floppy.rsc");
        private static readonly string Catalog = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        [Test]
        public void ByDefault_EachPortFacesTheBlocksItJoins()
        {
            Netlist root = NetlistReader.ReadFile(Sheet3207);
            SchematicDrawing plane = CardPlane.Build(root, SymbolStyle.NorskData, new LayoutOptions { Catalog = new ChipCatalog(Catalog) }, null);
            List<CardSignal> signals = CardPlane.Signals(root);
            int faced = 0, againstFixedRule = 0;
            List<string> wrong = new();
            for (int s = 0; s < signals.Count; s++)
            {
                for (int k = 0; k < signals[s].Ends.Count; k++)
                {
                    CardPortEnd e = signals[s].Ends[k];
                    PartFrame mine = plane.InstanceFrames[e.Block];
                    double sum = 0;
                    int n = 0;
                    for (int o = 0; o < signals[s].Ends.Count; o++)
                    {
                        if (signals[s].Ends[o].Block == e.Block)
                            continue;
                        PartFrame f = plane.InstanceFrames[signals[s].Ends[o].Block];
                        sum += f.X + (f.Width / 2);
                        n++;
                    }
                    bool onLeft = plane.Pins[e.Key].X < mine.X;
                    bool expected = n == 0 ? e.Port.Direction == PortDirection.Input : sum / n < mine.X + (mine.Width / 2);
                    if (onLeft != expected)
                        wrong.Add(e.Key);
                    if (n > 0)
                        faced++;
                    if (onLeft != (e.Port.Direction == PortDirection.Input))
                        againstFixedRule++;
                }
            }
            Assert.That(wrong, Is.Empty, "every end faces its partners (an end with none keeps the fixed rule)");
            Assert.That(faced, Is.GreaterThan(0));
            Assert.That(againstFixedRule, Is.GreaterThan(0), "on 3207 some ends leave the fixed rule's side");
        }

        [Test]
        public void WithTheSettingOff_InputsAreLeft_AndTheOthersRight()
        {
            Netlist root = NetlistReader.ReadFile(Sheet3207);
            LayoutOptions options = new() { Catalog = new ChipCatalog(Catalog), PlanePortsFacePartners = false };
            SchematicDrawing plane = CardPlane.Build(root, SymbolStyle.NorskData, options, null);
            List<CardSignal> signals = CardPlane.Signals(root);
            int ends = 0;
            for (int s = 0; s < signals.Count; s++)
            {
                for (int k = 0; k < signals[s].Ends.Count; k++)
                {
                    CardPortEnd e = signals[s].Ends[k];
                    bool onLeft = plane.Pins[e.Key].X < plane.InstanceFrames[e.Block].X;
                    Assert.That(onLeft, Is.EqualTo(e.Port.Direction == PortDirection.Input), e.Key);
                    ends++;
                }
            }
            Assert.That(ends, Is.GreaterThan(0));
        }

        [TestCase(SymbolStyle.NorskData)]
        [TestCase(SymbolStyle.Modern)]
        public void EveryInputStub_HasAnArrowIntoItsFrame(SymbolStyle style)
        {
            Netlist root = NetlistReader.ReadFile(Sheet3207);
            SchematicDrawing plane = CardPlane.Build(root, style, new LayoutOptions { Catalog = new ChipCatalog(Catalog) }, null);
            List<CardSignal> signals = CardPlane.Signals(root);
            int inputs = 0;
            for (int s = 0; s < signals.Count; s++)
            {
                for (int k = 0; k < signals[s].Ends.Count; k++)
                {
                    CardPortEnd e = signals[s].Ends[k];
                    if (e.Port.Direction != PortDirection.Input)
                        continue;
                    inputs++;
                    DrawPoint end = plane.Pins[e.Key];
                    PartFrame f = plane.InstanceFrames[e.Block];
                    bool left = end.X < f.X;
                    bool found = false;
                    for (int i = 0; i < plane.Items.Count && !found; i++)
                    {
                        DrawItem a = plane.Items[i];
                        if (a.Role != DrawRole.PortArrow || a.Owner != "net:" + e.Signal.Key || a.Path == null || a.Path[0].Y != end.Y)
                            continue;
                        // the tip (first point) is nearer the frame than the base: it points in
                        double tip = a.Path[0].X, bas = a.Path[1].X;
                        found = left ? tip > bas && tip <= f.X : tip < bas && tip >= f.X + f.Width;
                    }
                    Assert.That(found, Is.True, "arrow into the frame on " + e.Key);
                }
            }
            Assert.That(inputs, Is.GreaterThan(0));

            LayoutOptions off = new() { Catalog = new ChipCatalog(Catalog), ShowPortArrows = false };
            SchematicDrawing bare = CardPlane.Build(root, style, off, null);
            for (int i = 0; i < bare.Items.Count; i++)
                Assert.That(bare.Items[i].Role, Is.Not.EqualTo(DrawRole.PortArrow), "port arrows off");
        }
    }
}
