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
    /// Supply ports (decided 2026-11-29): Make block keeps a port for every supply line that
    /// crosses the block edge (GND, +5V, H), so the connections stay right; the "show supply
    /// ports" setting only leaves those ports out of the drawing.
    /// </summary>
    [TestFixture]
    public class SupplyPortTests
    {
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "2A50-sync-modem-buffer-1050.rsc");
        private static readonly string[] AddressDecode = { "13E", "13D", "11C", "9E", "11E" };

        private static SheetEditor Open()
            => new(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(ChipCatalog.Find(Sheet2A50)!)) { ReadOnly = false };

        // the names of the ports of block 0 that carry only supply lines on the top level
        private static List<string> SupplyPorts(SheetEditor e, out List<string> others)
        {
            List<string> supply = new();
            others = new List<string>();
            BlockInstance inst = e.Root.Instances![0];
            BlockDefinition b = e.Root.Blocks![0];
            for (int i = 0; i < b.Ports.Count; i++)
            {
                if (SheetLayout.IsSupplyPort(e.Root, inst, b.Ports[i]))
                    supply.Add(b.Ports[i].Name);
                else
                    others.Add(b.Ports[i].Name);
            }
            return supply;
        }

        private static int Owned(SchematicDrawing d, string owner)
        {
            int n = 0;
            for (int i = 0; i < d.Items.Count; i++)
            {
                if (d.Items[i].Owner == owner)
                    n++;
            }
            return n;
        }

        [Test]
        public void MakeBlock_KeepsAPortForEachSupplyLine()
        {
            SheetEditor e = Open();
            string before = Hierarchy.Connections(e.Root);
            e.MakeBlock("address-decode", null, new List<string>(AddressDecode), null);
            List<string> supply = SupplyPorts(e, out _);
            Assert.That(supply, Does.Contain("GND"), "the chips inside are on ground, so ground crosses the edge as a port");
            Assert.That(Hierarchy.Connections(e.Root), Is.EqualTo(before));
        }

        [Test]
        public void HidingSupplyPorts_LeavesThemOutOfTheInstanceBox_AndChangesNoConnection()
        {
            SheetEditor e = Open();
            e.MakeBlock("address-decode", null, new List<string>(AddressDecode), null);
            string connections = Hierarchy.Connections(e.Root);
            string file = NetlistReader.Write(e.Root);
            List<string> supply = SupplyPorts(e, out List<string> others);
            Assert.That(supply.Count, Is.GreaterThan(0));
            Assert.That(others.Count, Is.GreaterThan(0));
            string inst = e.Root.Instances![0].Name;

            SchematicDrawing shown = SheetLayout.Build(e.Netlist, SymbolStyle.NorskData, new LayoutOptions { Catalog = e.Catalog });
            SchematicDrawing hidden = SheetLayout.Build(e.Netlist, SymbolStyle.NorskData, new LayoutOptions { Catalog = e.Catalog, ShowSupplyPorts = false });
            for (int i = 0; i < supply.Count; i++)
            {
                string owner = "port:" + inst + ":" + supply[i];
                Assert.That(Owned(shown, owner), Is.GreaterThan(0), owner + " is drawn by default");
                Assert.That(Owned(hidden, owner), Is.EqualTo(0), owner + " is left out when hidden");
                Assert.That(hidden.PortEdges.ContainsKey(inst + ":" + supply[i]), Is.False);
            }
            for (int i = 0; i < others.Count; i++)
                Assert.That(Owned(hidden, "port:" + inst + ":" + others[i]), Is.GreaterThan(0), others[i] + " is not a supply and stays");
            // only the drawing changed
            Assert.That(Hierarchy.Connections(e.Root), Is.EqualTo(connections));
            Assert.That(NetlistReader.Write(e.Root), Is.EqualTo(file));
        }

        [Test]
        public void HidingSupplyPorts_LeavesThemOffTheWholeCardPlane()
        {
            SheetEditor e = Open();
            e.MakeBlock("address-decode", null, new List<string>(AddressDecode), null);
            List<string> supply = SupplyPorts(e, out _);
            SchematicDrawing shown = CardPlane.Build(e.Root, SymbolStyle.NorskData, new LayoutOptions { Catalog = e.Catalog }, null);
            SchematicDrawing hidden = CardPlane.Build(e.Root, SymbolStyle.NorskData, new LayoutOptions { Catalog = e.Catalog, ShowSupplyPorts = false }, null);
            string block = e.Root.Blocks![0].Name;
            int shownSupply = 0, hiddenSupply = 0;
            for (int i = 0; i < supply.Count; i++)
            {
                shownSupply += CountMentions(shown, block, supply[i]);
                hiddenSupply += CountMentions(hidden, block, supply[i]);
            }
            Assert.That(shownSupply, Is.GreaterThan(0));
            Assert.That(hiddenSupply, Is.EqualTo(0));
        }

        // the port ends on the plane of one port of the block (keys are block:port.member)
        private static int CountMentions(SchematicDrawing d, string block, string port)
        {
            int n = 0;
            string start = block + ":" + port + ".";
            // dictionaries with string keys have no index to walk, so foreach is used here
            foreach (string key in d.Pins.Keys)
            {
                if (key.StartsWith(start, System.StringComparison.Ordinal))
                    n++;
            }
            return n;
        }
    }
}
