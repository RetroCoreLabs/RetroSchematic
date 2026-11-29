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
    /// docs/BUGS.md B35: an edit of the connections made in the layout shown (a rename, a new
    /// block, a dissolve, a delete) does the same to the places of every other named layout, and
    /// the sheet check lists wire paths, labels and buses of another layout that name a signal or
    /// pin no longer there.
    /// </summary>
    [TestFixture]
    public class LayoutCarryTests
    {
        private static readonly string Demo = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "demo", "demo-gates.rsc");
        private static readonly string Catalog = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog", "chips");

        // the demo with a second layout "b" in which every gate of 1A and 3A stands 40 mm lower
        // than in "main", and "main" shown again
        private static SheetEditor TwoLayouts()
        {
            SheetEditor e = new(NetlistReader.ReadFile(Demo), new ChipCatalog(Catalog)) { ReadOnly = false };
            e.CopyLayout("b");
            for (int i = 0; i < e.Netlist.Gates.Count; i++)
            {
                Gate g = e.Netlist.Gates[i];
                if (g.Part == "1A" || g.Part == "3A")
                    g.Position = new Point { X = g.Position!.X, Y = g.Position.Y + 40 };
            }
            e.ChooseLayout("main");
            return e;
        }

        private static NamedLayout Stored(Netlist root, string name)
        {
            for (int i = 0; i < root.Layouts!.Count; i++)
            {
                if (root.Layouts[i].Name == name)
                    return root.Layouts[i];
            }
            throw new AssertionException("no layout " + name);
        }

        private static Point? GateAt(List<Gate> gates, string id)
        {
            for (int i = 0; i < gates.Count; i++)
            {
                if (gates[i].Id == id)
                    return gates[i].Position;
            }
            throw new AssertionException("no gate " + id);
        }

        private static string Lines(List<string> lines) => string.Join("\n", lines);

        [Test]
        public void RenamingASignal_CarriesItsWirePathLabelAndBusIntoTheOtherLayouts()
        {
            SheetEditor e = TwoLayouts();
            e.ChooseLayout("b");
            e.Netlist.Layout = new SheetLayoutSection
            {
                Wires = { new WirePath { Net = "NAB2", Branches = { new List<Point> { new() { X = 30, Y = 30 }, new() { X = 60, Y = 30 } } } } },
                Labels = new List<LabelPlace> { new() { Net = "NAB2", Pin = "1A.6", X = 40, Y = 30 } },
                Buses = new List<BusLine> { new() { Name = "B", Path = { new() { X = 0, Y = 0 }, new() { X = 0, Y = 50 } }, Members = { new BusMember { Net = "NAB2" } } } },
            };
            e.ChooseLayout("main");
            e.SetNet(SheetLayout.NetKey(e.FindNet("NAB2")!), "NAB3", null, null, null, null);

            SheetLayoutSection b = Stored(e.Root, "b").Layout!;
            Assert.That(b.Wires[0].Net, Is.EqualTo("NAB3"));
            Assert.That(b.Labels![0].Net, Is.EqualTo("NAB3"));
            Assert.That(b.Buses![0].Members[0].Net, Is.EqualTo("NAB3"));
            Assert.That(SheetLayouts.Stale(e.Root), Is.Empty, Lines(SheetLayouts.Stale(e.Root)));
        }

        [Test]
        public void RenamingAPart_CarriesItsLabelPlacesIntoTheOtherLayouts()
        {
            SheetEditor e = TwoLayouts();
            e.ChooseLayout("b");
            e.Netlist.Layout = new SheetLayoutSection { Labels = new List<LabelPlace> { new() { Net = "NAB2", Pin = "1A.6", X = 40, Y = 30 } } };
            Point before = GateAt(e.Netlist.Gates, "1A/2")!;
            e.ChooseLayout("main");
            e.RenamePart("1A", "1Z");

            NamedLayout b = Stored(e.Root, "b");
            Assert.That(b.Layout!.Labels![0].Pin, Is.EqualTo("1Z.6"));
            e.ChooseLayout("b");
            Assert.That(GateAt(e.Netlist.Gates, "1Z/2")!.Y, Is.EqualTo(before.Y));
            Assert.That(SheetLayouts.Stale(e.Root), Is.Empty, Lines(SheetLayouts.Stale(e.Root)));
        }

        [Test]
        public void DeletingAPartOrAGate_TakesItsPlacesOutOfTheOtherLayouts()
        {
            SheetEditor e = TwoLayouts();
            e.RemoveGate("1A/3");
            e.DeletePart("3A");
            NamedLayout b = Stored(e.Root, "b");
            for (int i = 0; i < b.Gates!.Count; i++)
            {
                Assert.That(b.Gates[i].Id, Is.Not.EqualTo("1A/3"));
                Assert.That(b.Gates[i].Id, Does.Not.StartWith("3A/"));
            }
            Assert.That(SheetLayouts.Stale(e.Root), Is.Empty, Lines(SheetLayouts.Stale(e.Root)));
            // one undo step each, and the other layout comes back with them
            e.Undo();
            e.Undo();
            Assert.That(Lines(SheetLayouts.Stale(e.Root)), Is.Empty);
            e.ChooseLayout("b");
            Assert.That(GateAt(e.Netlist.Gates, "3A/1"), Is.Not.Null);
        }

        [Test]
        public void MakingABlock_AndDissolvingIt_MovesThePlacesOfTheOtherLayoutsBetweenLevels()
        {
            SheetEditor e = TwoLayouts();
            e.ChooseLayout("b");
            Point inB = GateAt(e.Netlist.Gates, "1A/1")!;
            e.ChooseLayout("main");
            string inst = e.MakeBlock("FRONT", null, new List<string> { "1A" }, null);

            NamedLayout b = Stored(e.Root, "b");
            for (int i = 0; b.Gates != null && i < b.Gates.Count; i++)
                Assert.That(b.Gates[i].Id, Does.Not.StartWith("1A/"), "the top level of b no longer places 1A's gates");
            Assert.That(SheetLayouts.Stale(e.Root), Is.Empty, Lines(SheetLayouts.Stale(e.Root)));
            e.ChooseLayout("b");
            BlockDefinition block = Hierarchy.FindBlock(e.Root, "FRONT")!;
            Assert.That(GateAt(block.Gates, "1A/1")!.Y, Is.EqualTo(inB.Y), "the gate keeps b's place inside the block");
            Assert.That(Hierarchy.FindInstance(e.Root.Instances, inst)!.Position, Is.Not.Null, "b has a place for the new instance box");

            // moving 3A into the block, in layout b this time: main follows
            e.MoveIntoInstance(new List<string> { "3A" }, inst);
            Assert.That(SheetLayouts.Stale(e.Root), Is.Empty, Lines(SheetLayouts.Stale(e.Root)));
            BlockLayout? inMain = null;
            NamedLayout main = Stored(e.Root, "main");
            for (int i = 0; main.Blocks != null && i < main.Blocks.Count; i++)
            {
                if (main.Blocks[i].Block == "FRONT")
                    inMain = main.Blocks[i];
            }
            Assert.That(inMain, Is.Not.Null);
            bool has3A = false;
            for (int i = 0; inMain!.Gates != null && i < inMain.Gates.Count; i++)
                has3A |= inMain.Gates[i].Id == "3A/1";
            Assert.That(has3A, Is.True, "main places 3A inside the block too");

            // dissolved: the gates come back to the top level of every layout
            e.DissolveInstance(inst);
            Assert.That(SheetLayouts.Stale(e.Root), Is.Empty, Lines(SheetLayouts.Stale(e.Root)));
            Assert.That(GateAt(e.Netlist.Gates, "1A/1")!.Y, Is.EqualTo(inB.Y));
            e.ChooseLayout("main");
            Assert.That(GateAt(e.Netlist.Gates, "1A/1")!.Y, Is.EqualTo(inB.Y - 40));
        }

        [Test]
        public void RemovingAnInstance_TakesItsBoxPlaceOutOfTheOtherLayouts()
        {
            SheetEditor e = TwoLayouts();
            string inst = e.MakeBlock("FRONT", null, new List<string> { "1A" }, null);
            e.RemoveInstance(inst);
            Assert.That(Stored(e.Root, "b").Instances, Is.Null);
            Assert.That(SheetLayouts.Stale(e.Root), Is.Empty, Lines(SheetLayouts.Stale(e.Root)));
        }

        [Test]
        public void APlaceThatWasUnusedBefore_IsKeptThroughAnEdit()
        {
            SheetEditor e = TwoLayouts();
            NamedLayout b = Stored(e.Root, "b");
            b.Parts = new List<PartPlace> { new() { Ref = "9Z", X = 1, Y = 2 } };
            e.RenamePart("1A", "1Z");
            b = Stored(e.Root, "b");
            Assert.That(b.Parts, Is.Not.Null);
            Assert.That(b.Parts![0].Ref, Is.EqualTo("9Z"));
            Assert.That(SheetLayouts.Stale(e.Root), Is.EqualTo(new List<string> { "layout \"b\" places part 9Z, which is not in the sheet" }));
        }

        [Test]
        public void TheCheck_ListsWirePathsLabelsAndBusesOfTheShownLayout_ThatNameNothing()
        {
            SheetEditor e = TwoLayouts();
            e.Root.Layout = new SheetLayoutSection
            {
                Wires = { new WirePath { Net = "GONE", Branches = { new List<Point> { new() { X = 0, Y = 0 }, new() { X = 9, Y = 0 } } } } },
                Labels = new List<LabelPlace> { new() { Net = "NAB", Pin = "9Z.1", X = 1, Y = 1 } },
                Buses = new List<BusLine> { new() { Name = "B", Members = { new BusMember { Net = "NAB" }, new BusMember { Net = "LOST" } } } },
            };
            List<string> lines = SheetLayouts.Stale(e.Root);
            Assert.That(lines, Is.EqualTo(new List<string>
            {
                "the shown layout has a wire path for signal GONE, which is not in the sheet",
                "the shown layout places a label at pin 9Z.1, which is on no signal",
                "the shown layout has bus B carry signal LOST, which is not in the sheet",
            }));
            SheetCheckResult r = SheetCheck.Run(e.Root, null);
            Assert.That(r.Problems, Does.Contain("the shown layout has a wire path for signal GONE, which is not in the sheet"));
        }

        [Test]
        public void TheCheck_ListsWirePathsLabelsAndBusesOfAnotherLayout_ThatNameNothing()
        {
            SheetEditor e = TwoLayouts();
            Stored(e.Root, "b").Layout = new SheetLayoutSection
            {
                Wires = { new WirePath { Net = "GONE", Branches = { new List<Point> { new() { X = 0, Y = 0 }, new() { X = 9, Y = 0 } } } } },
                Labels = new List<LabelPlace> { new() { Net = "NAB", Pin = "9Z.1", X = 1, Y = 1 } },
                Buses = new List<BusLine> { new() { Name = "B", Members = { new BusMember { Net = "NAB" }, new BusMember { Net = "LOST" } } } },
            };
            List<string> lines = SheetLayouts.Stale(e.Root);
            Assert.That(lines, Is.EqualTo(new List<string>
            {
                "layout \"b\" has a wire path for signal GONE, which is not in the sheet",
                "layout \"b\" places a label at pin 9Z.1, which is on no signal",
                "layout \"b\" has bus B carry signal LOST, which is not in the sheet",
            }));
            SheetCheckResult r = SheetCheck.Run(e.Root, null);
            Assert.That(r.Problems, Does.Contain(lines[0]));
        }
    }
}
