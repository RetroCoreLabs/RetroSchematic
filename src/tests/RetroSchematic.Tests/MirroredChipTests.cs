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
    /// A chip whose line pins (pins wired to a connector box) all face away from the box is drawn
    /// turned round, so its wires leave towards the box instead of looping round the chip. On 2A50
    /// the modem pins have a box of their own on the right edge, as on ND's drawing
    /// (connectors[].boxes, owner 2026-11-29): the 75154 line receivers (inputs from the modem pins)
    /// turn round, the 75150 line drivers (outputs to them) already face it. With the box put on
    /// the left it is the other way round.
    /// </summary>
    [TestFixture]
    public class MirroredChipTests
    {
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "2A50-sync-modem-buffer-1050.rsc");
        private static readonly string Catalog = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        private static SchematicDrawing Draw(SheetEditor e) => SheetLayout.Build(e.Netlist, SymbolStyle.NorskData, new LayoutOptions { Catalog = e.Catalog });

        // true when the pin end is left of its chip's frame
        private static bool OnLeft(SchematicDrawing d, string pin)
        {
            PartFrame f = d.Frames[pin.Substring(0, pin.LastIndexOf('.'))];
            DrawPoint p = d.Pins[pin];
            Assert.That(p.X < f.X || p.X > f.X + f.Width, Is.True, pin + " is outside its frame");
            return p.X < f.X;
        }

        // the gate symbols turn with their chip: they stay inside its frame
        private static void SymbolsInside(SchematicDrawing d, string chip)
        {
            PartFrame f = d.Frames[chip];
            int seen = 0;
            for (int i = 0; i < d.Items.Count; i++)
            {
                DrawItem it = d.Items[i];
                if (!it.Owner.StartsWith("gate:" + chip + "/", System.StringComparison.Ordinal) || it.Role != DrawRole.Symbol)
                    continue;
                SchematicDrawing.Bounds(it, out double l, out _, out double r, out _);
                Assert.That(l, Is.GreaterThanOrEqualTo(f.X - 0.01));
                Assert.That(r, Is.LessThanOrEqualTo(f.X + f.Width + 0.01));
                seen++;
            }
            Assert.That(seen, Is.GreaterThan(0));
        }

        [Test]
        public void TheReceivers_TurnRound_ToFaceTheModemBoxOnTheRight_AndTheDriversDoNot()
        {
            SheetEditor e = new(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(Catalog));
            SchematicDrawing d = Draw(e);
            Assert.That(d.ConnectorFrames["P#modem"].X, Is.GreaterThan(d.Frames["19A"].X + d.Frames["19A"].Width), "the modem box is right of the chips");
            // 75154 receivers: inputs right, outputs left (turned round)
            Assert.That(OnLeft(d, "15A.4"), Is.False, "receiver inputs face the box");
            Assert.That(OnLeft(d, "15A.13"), Is.True);
            Assert.That(OnLeft(d, "13A.5"), Is.False);
            SymbolsInside(d, "15A");
            // 75150 drivers as drawn normally: outputs (11, 12) right, inputs left
            Assert.That(OnLeft(d, "17A.12"), Is.False, "driver outputs face the box as drawn normally");
            Assert.That(OnLeft(d, "17A.11"), Is.False);
            Assert.That(OnLeft(d, "17A.2"), Is.True);
            Assert.That(OnLeft(d, "19A.12"), Is.False);
            Assert.That(OnLeft(d, "19A.3"), Is.True);
        }

        [Test]
        public void WithTheModemBoxOnTheLeft_TheDriversTurnRound_AndTheReceiversDoNot()
        {
            SheetEditor e = new(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(Catalog));
            e.FindConnectorBox("P", "modem")!.Side = "left";
            SchematicDrawing d = Draw(e);
            Assert.That(d.ConnectorFrames["P#modem"].X, Is.LessThan(d.Frames["17A"].X), "the box is left of the drivers");
            // 75150 drivers: outputs (11, 12) left, inputs right
            Assert.That(OnLeft(d, "17A.12"), Is.True);
            Assert.That(OnLeft(d, "17A.11"), Is.True);
            Assert.That(OnLeft(d, "17A.2"), Is.False);
            Assert.That(OnLeft(d, "19A.12"), Is.True);
            Assert.That(OnLeft(d, "19A.3"), Is.False);
            // 75154 receivers already face the box: inputs left, outputs right
            Assert.That(OnLeft(d, "15A.4"), Is.True);
            Assert.That(OnLeft(d, "15A.13"), Is.False);
            Assert.That(OnLeft(d, "13A.5"), Is.True);
            SymbolsInside(d, "17A");
            // a wire from a driver output leaves it towards the box
            int seen = 0;
            for (int i = 0; i < e.Netlist.Nets.Count; i++)
            {
                Net n = e.Netlist.Nets[i];
                if (n.Name != "CONNECT TO LINE" && n.Name != "REQUEST TO SEND")
                    continue;
                if (!d.WireBranches.TryGetValue(SheetLayout.NetKey(n), out List<List<DrawPoint>>? br))
                    continue;
                string pin = n.Name == "CONNECT TO LINE" ? "17A.11" : "17A.12";
                DrawPoint end = d.Pins[pin];
                for (int b = 0; b < br.Count; b++)
                {
                    for (int k = 0; k < 2; k++)
                    {
                        DrawPoint q = k == 0 ? br[b][0] : br[b][^1], next = k == 0 ? br[b][1] : br[b][^2];
                        if (System.Math.Abs(q.X - end.X) > WireRouter.Step / 2 || System.Math.Abs(q.Y - end.Y) > WireRouter.Step / 2)
                            continue;
                        Assert.That(next.X, Is.LessThan(q.X), n.Name + " leaves the driver to the left");
                        seen++;
                    }
                }
            }
            Assert.That(seen, Is.GreaterThan(0), "a driver output is wired");
        }
    }
}
