//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// Moving one gate of a chip to a place of its own (gates[].place): Alt and drag in edit mode,
    /// the fixed wire on its pin follows, the file keeps it, one undo step, and a chip keeps one
    /// gate in its frame.
    /// </summary>
    [TestFixture]
    public class GateMoveTests
    {
        private static SheetSession Demo()
        {
            SheetSession s = new(DemoSheetLayoutTests.Demo, SymbolStyle.NorskData, DemoSheetLayoutTests.Catalog);
            s.Editor.ReadOnly = false;
            return s;
        }

        private static Gate GateOf(SheetSession s, string id)
        {
            for (int i = 0; i < s.Editor.Netlist.Gates.Count; i++)
            {
                if (s.Editor.Netlist.Gates[i].Id == id)
                    return s.Editor.Netlist.Gates[i];
            }
            throw new AssertionException("no gate " + id);
        }

        [Test]
        public void AltDraggingAGate_DrawsItOnItsOwn_AndItsFixedWireFollows()
        {
            SheetSession s = Demo();
            string start = NetlistReader.Write(s.Editor.Root);
            // NAB2 runs from gate 1A/2's output (1A.6) to 2A.3; fix its wire first
            string key = SheetLayout.NetKey(s.Editor.FindNet("NAB2")!);
            s.FixWire(key);
            Assert.That(s.Editor.WirePathOf("NAB2"), Is.Not.Null);
            PartFrame gf = s.Drawing.GateFrames["1A/2"];
            PartFrame chip = s.Drawing.Frames["1A"];
            DrawPoint pin = s.Drawing.Pins["1A.6"];
            DrawPoint other = s.Drawing.Pins["1A.3"];

            EditTool tool = new(s);
            double dx = 0, dy = 30 * SheetLayout.UnitsPerMm;
            double x = gf.X + (gf.Width / 2), y = gf.Y + (gf.Height / 2);
            tool.PointerDown(x, y, false, true);
            Assert.That(tool.Gesture, Is.EqualTo(EditGesture.MoveGate), "Alt on a gate grabs the gate alone");
            tool.PointerMove(x + dx, y + dy);
            tool.PointerUp(x + dx, y + dy);
            Assert.That(tool.Message, Does.StartWith("Moved gate 1A/2"), tool.Message);

            Assert.That(GateOf(s, "1A/2").Place, Is.Not.Null);
            Assert.That(s.Drawing.GateFrames["1A/2"].Y, Is.EqualTo(gf.Y + dy));
            Assert.That(s.Drawing.Pins["1A.6"].Y, Is.EqualTo(pin.Y + dy), "the gate's pins go with it");
            Assert.That(s.Drawing.Pins["1A.3"].Y, Is.EqualTo(other.Y), "the gate left in the frame stays");
            Assert.That(s.Drawing.Frames["1A"].Height, Is.LessThan(chip.Height), "the frame holds one gate fewer");
            Assert.That(s.Drawing.KeptWires, Does.Contain(key), string.Join("; ", s.Drawing.RerouteReasons));
            bool ends = false;
            List<List<DrawPoint>> w = s.Drawing.WireBranches[key];
            for (int b = 0; b < w.Count; b++)
            {
                for (int k = 0; k < w[b].Count; k++)
                    ends |= w[b][k].X == s.Drawing.Pins["1A.6"].X && w[b][k].Y == s.Drawing.Pins["1A.6"].Y;
            }
            Assert.That(ends, Is.True, "the kept wire ends on the moved pin");

            // the file keeps the place, and reads back
            Netlist back = NetlistReader.Parse(NetlistReader.Write(s.Editor.Root));
            Gate g = null!;
            for (int i = 0; i < back.Gates.Count; i++)
            {
                if (back.Gates[i].Id == "1A/2")
                    g = back.Gates[i];
            }
            Assert.That(g.Place, Is.Not.Null);

            // dragged again (no Alt): it moves on its own
            PartFrame now = s.Drawing.GateFrames["1A/2"];
            tool.PointerDown(now.X + (now.Width / 2), now.Y + (now.Height / 2), false, false);
            Assert.That(tool.Gesture, Is.EqualTo(EditGesture.MoveGate));
            tool.PointerUp(now.X + (now.Width / 2) + 60, now.Y + (now.Height / 2));
            Assert.That(s.Drawing.GateFrames["1A/2"].X, Is.EqualTo(now.X + 60));

            s.Editor.Undo();
            s.Editor.Undo();
            s.Editor.Undo();
            Assert.That(NetlistReader.Write(s.Editor.Root), Is.EqualTo(start), "fix, move, move: three undo steps");
        }

        [Test]
        public void MoveGate_KeepsOneGateInTheFrame_PutsAGateBack_AndIsRefusedReadOnly()
        {
            SheetSession s = Demo();
            Assert.Throws<SheetEditException>(() => s.Editor.MoveGate("3A/1", 100, 100), "3A has one gate");
            s.Editor.MoveGate("5A/1", 150, 120);
            SheetEditException ex = Assert.Throws<SheetEditException>(() => s.Editor.MoveGate("5A/2", 150, 150))!;
            Assert.That(ex.Message, Does.Contain("keeps one gate"));
            s.Editor.MoveGate("5A/1", null, 0);
            Assert.That(GateOf(s, "5A/1").Place, Is.Null, "back in the frame");
            Assert.Throws<SheetEditException>(() => s.Editor.MoveGate("9Z/1", 1, 1));
            s.Editor.ReadOnly = true;
            Assert.Throws<SheetEditException>(() => s.Editor.MoveGate("5A/1", 150, 120));
        }

        [Test]
        public void TheReader_RefusesAChipWithEveryGateOnItsOwn()
        {
            SheetEditor e = new(NetlistReader.ReadFile(DemoSheetLayoutTests.Demo), null) { ReadOnly = false };
            for (int i = 0; i < e.Netlist.Gates.Count; i++)
            {
                if (e.Netlist.Gates[i].Part == "3A")
                    e.Netlist.Gates[i].Place = new Point { X = 10, Y = 10 };
            }
            NetlistException ex = Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.Write(e.Netlist)))!;
            Assert.That(ex.Message, Does.Contain("keeps at least one gate"));
        }
    }
}
