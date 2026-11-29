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
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// docs/BUGS.md B34: a gate drawn on its own (gates[].place) is counted when the chips and
    /// the connector boxes are placed: no chip lands on it, and a connector box is lined up with
    /// its pins where it stands.
    /// </summary>
    [TestFixture]
    public class GateApartPlacingTests
    {
        private static readonly string Demo = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "demo", "demo-gates.rsc");
        private static readonly string Catalog = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog", "chips");

        private static SchematicDrawing Draw(Netlist n)
            => SheetLayout.Build(n, SymbolStyle.NorskData, new LayoutOptions { Catalog = new ChipCatalog(Catalog) });

        private static Gate GateOf(Netlist n, string id)
        {
            for (int i = 0; i < n.Gates.Count; i++)
            {
                if (n.Gates[i].Id == id)
                    return n.Gates[i];
            }
            throw new AssertionException("no gate " + id);
        }

        private static bool Overlap(PartFrame a, PartFrame b)
            => a.X < b.X + b.Width && b.X < a.X + a.Width && a.Y < b.Y + b.Height && b.Y < a.Y + a.Height;

        // puts gate 1A/2 on its own, its top left where chip 3A's frame is drawn, and checks that
        // no chip frame is drawn over it. Taking a gate out of its frame changes the chips' sides
        // towards the connector boxes and so the room on the left, so the gate is first put in
        // 3A's column far below everything; then only its height changes, onto 3A's row, which
        // moves nothing sideways.
        private static void NoChipOnTheGate(Netlist n)
        {
            Gate g = GateOf(n, "1A/2");
            g.Place = new Point { X = 0, Y = 300 };
            SchematicDrawing d = Draw(n);
            // moved sideways until the gate's box starts where 3A's frame does
            for (int step = 0; step < 4 && d.GateFrames["1A/2"].X != d.Frames["3A"].X; step++)
            {
                g.Place = new Point { X = g.Place.X + ((d.Frames["3A"].X - d.GateFrames["1A/2"].X) / SheetLayout.UnitsPerMm), Y = 300 };
                d = Draw(n);
            }
            PartFrame target = d.Frames["3A"];
            double shift = d.ShiftX;
            Assert.That(d.GateFrames["1A/2"].X, Is.EqualTo(target.X), "3A's column is found");
            // a stored place in mm is drawn at the page margin plus the mm (SheetLayout.FromMm)
            g.Place = new Point { X = g.Place.X, Y = (target.Y - SheetLayout.FromMm(0)) / SheetLayout.UnitsPerMm };

            d = Draw(n);
            Assert.That(d.ShiftX, Is.EqualTo(shift), "the room on the left did not change");
            PartFrame gate = d.GateFrames["1A/2"];
            Assert.That(gate.X, Is.EqualTo(target.X), "the gate stands in 3A's column");
            Assert.That(gate.Y, Is.EqualTo(target.Y), "the gate stands on 3A's row");
            string[] chips = { "1A", "2A", "3A", "4A", "5A" };
            for (int i = 0; i < chips.Length; i++)
                Assert.That(Overlap(d.Frames[chips[i]], gate), Is.False, "chip " + chips[i] + " is drawn over gate 1A/2");
        }


        [Test]
        public void AnInstanceBox_DoesNotLandOnAGateOnItsOwn()
        {
            // the B34 follow-up (owner, 2026-11-29): a gate on its own where an instance box
            // stands pushes the box down, as a chip does
            SheetEditor e = new(NetlistReader.ReadFile(Demo), new ChipCatalog(Path.GetDirectoryName(Catalog)!)) { ReadOnly = false };
            string inst = e.MakeBlock("B", null, new List<string> { "5A" }, null);
            BlockInstance bi = Hierarchy.FindInstance(e.Netlist.Instances, inst)!;
            Assert.That(bi.Position, Is.Not.Null, "Make block gives the box a place");
            Gate g = GateOf(e.Netlist, "1A/2");
            g.Place = new Point { X = bi.Position!.X, Y = bi.Position.Y };
            SchematicDrawing d = Draw(e.Netlist);
            Assert.That(Overlap(d.InstanceFrames[inst], d.GateFrames["1A/2"]), Is.False, "the instance box is drawn over gate 1A/2");
        }

        [Test]
        public void AChipOfTheBoardGrid_DoesNotLandOnAGateOnItsOwn()
        {
            Netlist n = NetlistReader.ReadFile(Demo);
            // no gate measured: every chip goes on the board grid
            for (int i = 0; i < n.Gates.Count; i++)
                n.Gates[i].Position = null;
            NoChipOnTheGate(n);
        }

        [Test]
        public void AChipPlacedByHand_DoesNotLandOnAGateOnItsOwn()
        {
            NoChipOnTheGate(NetlistReader.ReadFile(Demo));
        }

        [Test]
        public void AConnectorBox_LinesUpWithThePinsOfAGateOnItsOwn()
        {
            Netlist n = NetlistReader.ReadFile(Demo);
            // P.10 and P.11 go to 1A.1, 1A.4 and 1A.2, 1A.5; P.12 and P.20 to four pins of 5A.
            // Gate 1A/2 (pins 4 and 5) is drawn far below everything.
            GateOf(n, "1A/2").Place = new Point { X = 20, Y = 220 };
            SchematicDrawing d = Draw(n);
            string[] pins = { "1A.1", "1A.4", "1A.2", "1A.5", "5A.2", "5A.5", "5A.3", "5A.6" };
            double sum = 0;
            for (int i = 0; i < pins.Length; i++)
                sum += d.Pins[pins[i]].Y;
            PartFrame box = d.ConnectorFrames["P"];
            // as the layout lines a box up: its middle at the mean of the pins, onto the grid
            double wanted = Math.Ceiling(((sum / pins.Length) - (box.Height / 2)) / SheetLayout.UnitsPerMm) * SheetLayout.UnitsPerMm;
            Assert.That(box.Y, Is.EqualTo(wanted));
        }
    }
}
