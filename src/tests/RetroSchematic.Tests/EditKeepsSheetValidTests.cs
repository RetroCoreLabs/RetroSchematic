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
    /// Edits that once left a sheet the reader refuses (so it could no longer be saved), or
    /// named the wrong thing after a rename, on the real 2A50 sheet.
    /// </summary>
    [TestFixture]
    public class EditKeepsSheetValidTests
    {
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "2A50-sync-modem-buffer-1050.rsc");

        private static readonly string[] AddressDecode = { "13E", "13D", "11C", "9E", "11E" };

        private static SheetEditor Editor()
            => new(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(DemoSheetLayoutTests.Catalog)) { ReadOnly = false };

        // the sheet as it would be saved, read back: throws when the reader refuses it
        private static void ReadsBack(SheetEditor e) => NetlistReader.Parse(NetlistReader.Write(e.Root));

        [Test]
        public void DeletePart_APassiveThatServedIt_ServesNothing_AndTheSheetReadsBack()
        {
            SheetEditor e = Editor();
            string r = e.AddPassive("R", null, "13D", "1k", null);
            e.DeletePart("13D");
            Assert.That(e.FindPart(r)!.Serves, Is.Null);
            Assert.DoesNotThrow(() => ReadsBack(e));
        }

        [Test]
        public void SetPartInfo_APassiveMadeAChip_MustLoseItsValue_AndServesNothing()
        {
            SheetEditor e = Editor();
            string r = e.AddPassive("R", null, "13D", "1k", null);
            Assert.Throws<SheetEditException>(() => e.SetPartInfo(r, "7400", null, null, null), "the value would stay on a chip");
            e.SetPartInfo(r, "7400", null, null, null, "", "");
            Part p = e.FindPart(r)!;
            Assert.That(p.Type, Is.EqualTo("7400"));
            Assert.That(p.Value, Is.Null);
            Assert.That(p.Serves, Is.Null);
            Assert.DoesNotThrow(() => ReadsBack(e));
        }

        [Test]
        public void DeleteNet_ASignalABlockPortCarries_IsRefused()
        {
            SheetEditor e = Editor();
            e.MakeBlock("address-decode", "U1", new List<string>(AddressDecode), null);
            PortConnection pc = e.Root.Instances![0].Connections![0];
            Net carried = NetlistReader.FindNet(e.Netlist.Nets, pc.Nets[0])!;
            Assert.Throws<SheetEditException>(() => e.DeleteNet(SheetLayout.NetKey(carried)));
            Assert.DoesNotThrow(() => ReadsBack(e));
        }

        [Test]
        public void Disconnect_TheLastPinOfASignalABlockPortCarries_KeepsTheSignal()
        {
            SheetEditor e = Editor();
            e.MakeBlock("address-decode", "U1", new List<string>(AddressDecode), null);
            // a carried signal with pins here, all on chips (a switch lever's pin has rules of its
            // own, see BUGS.md B12): take every pin off it
            Net? carried = null;
            List<PortConnection> conns = e.Root.Instances![0].Connections!;
            for (int c = 0; carried == null && c < conns.Count; c++)
            {
                Net n = NetlistReader.FindNet(e.Netlist.Nets, conns[c].Nets[0])!;
                bool chipsOnly = n.Pins.Count > 0;
                for (int j = 0; j < n.Pins.Count; j++)
                {
                    Part? p = e.FindPart(n.Pins[j].PartRef);
                    chipsOnly &= p != null && !PassiveParts.IsPassive(p.Type);
                }
                if (chipsOnly)
                    carried = n;
            }
            Assert.That(carried, Is.Not.Null);
            while (carried!.Pins.Count > 0)
                e.Disconnect(carried.Pins[0].At);
            Assert.That(e.Netlist.Nets.Contains(carried), Is.True, "the port still carries it");
            Assert.DoesNotThrow(() => ReadsBack(e));
        }

        [Test]
        public void DissolveInstance_ARenamedChip_TakesItsPassiveAndItsSignalsWirePathWithIt()
        {
            SheetEditor e = Editor();
            string r = e.AddPassive("R", null, "13D", "1k", null);
            List<string> members = new(AddressDecode) { r };
            e.MakeBlock("address-decode", "U1", members, null);
            BlockDefinition b = Hierarchy.FindBlock(e.Root, "address-decode")!;
            // a signal wholly inside the block (no port carries it), given a fixed path inside
            Net? inside = null;
            for (int i = 0; inside == null && i < b.Nets.Count; i++)
            {
                bool onPort = false;
                for (int q = 0; q < b.Ports.Count; q++)
                {
                    for (int k = 0; k < b.Ports[q].Signals.Count; k++)
                        onPort |= NetlistReader.FindNet(b.Nets, b.Ports[q].Signals[k]) == b.Nets[i];
                }
                if (!onPort && b.Nets[i].Pins.Count >= 2)
                    inside = b.Nets[i];
            }
            Assert.That(inside, Is.Not.Null, "address-decode has a signal of its own");
            string name = inside!.Name;
            ActiveLevel level = inside.Active;
            ActiveLevel? stored = level == ActiveLevel.None ? null : level;
            e.EnterInstance("U1");
            e.SetWirePath(name, new List<List<Point>> { new() { new Point { X = 0, Y = 0 }, new Point { X = 10, Y = 0 } } }, stored);
            e.LeaveInstance();

            // the top level gets a chip 13D and a signal of that name again, so both are taken
            e.PlacePart("7400", 10, 10, "13D");
            e.AddNet(name, level);
            e.DissolveInstance("U1");

            Assert.That(e.FindPart("U1-13D"), Is.Not.Null);
            Assert.That(e.FindPart(r)!.Serves, Is.EqualTo("U1-13D"), "the passive follows its chip");
            Assert.That(e.WirePathOf("U1/" + name, stored), Is.Not.Null, "the path follows its signal");
            Assert.That(e.WirePathOf(name, stored), Is.Null, "the top level's own signal got no path");
            Assert.DoesNotThrow(() => ReadsBack(e));
        }
    }
}
