//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.IO;
using NUnit.Framework;
using RetroSchematic.Mcp;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// Turning a chip round by hand (parts[].turned, decided 2026-11-29): the hand choice wins
    /// over the layout's, it is one undo step, it is written and read back, it is kept per named
    /// layout, it goes with the chip when the chip is renamed, and the MCP tool does the same.
    /// On 2A50 the layout turns the 75154 receiver 15A and leaves the 75150 driver 17A as it is.
    /// </summary>
    [TestFixture]
    public class TurnPartTests
    {
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "2A50-sync-modem-buffer-1050.rsc");
        private static readonly string Catalog = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog");

        private static SheetEditor Open() => new(NetlistReader.ReadFile(Sheet2A50), new ChipCatalog(Catalog)) { ReadOnly = false };

        private static SchematicDrawing Draw(SheetEditor e) => SheetLayout.Build(e.Netlist, SymbolStyle.NorskData, new LayoutOptions { Catalog = e.Catalog });

        // true when the pin end is left of its chip's frame
        private static bool OnLeft(SchematicDrawing d, string pin)
        {
            PartFrame f = d.Frames[pin.Substring(0, pin.LastIndexOf('.'))];
            return d.Pins[pin].X < f.X;
        }

        private static Part Part(Netlist n, string reference)
        {
            for (int i = 0; i < n.Parts.Count; i++)
            {
                if (n.Parts[i].Ref == reference)
                    return n.Parts[i];
            }
            throw new AssertionException("no part " + reference);
        }

        [Test]
        public void TurningByHand_MirrorsTheChip_InOneUndoStep()
        {
            SheetEditor e = Open();
            SchematicDrawing before = Draw(e);
            Assert.That(before.Turned.Contains("17A"), Is.False, "the layout leaves the driver as it is");
            Assert.That(OnLeft(before, "17A.12"), Is.False);
            Assert.That(e.TurnPart("17A", true), Is.True);
            SchematicDrawing after = Draw(e);
            Assert.That(after.Turned.Contains("17A"), Is.True);
            Assert.That(OnLeft(after, "17A.12"), Is.True, "the output now leaves on the left");
            Assert.That(OnLeft(after, "17A.2"), Is.False);
            Assert.That(Part(e.Netlist, "17A").Turned, Is.True);
            e.Undo();
            Assert.That(Part(e.Netlist, "17A").Turned, Is.Null, "one undo step takes it back");
            Assert.That(Draw(e).Turned.Contains("17A"), Is.False);
        }

        [Test]
        public void NeverTurned_WinsOverTheLayout()
        {
            SheetEditor e = Open();
            Assert.That(Draw(e).Turned.Contains("15A"), Is.True, "the layout turns the receiver to face the modem box");
            Assert.That(e.TurnPart("15A", false), Is.False);
            SchematicDrawing d = Draw(e);
            Assert.That(d.Turned.Contains("15A"), Is.False);
            Assert.That(OnLeft(d, "15A.4"), Is.True, "inputs on the left, as drawn normally");
            Assert.That(e.TurnPart("15A", null), Is.True, "auto gives the choice back to the layout");
        }

        [Test]
        public void APassivePart_IsRefused()
        {
            SheetEditor e = Open();
            string? passive = null;
            for (int i = 0; i < e.Netlist.Parts.Count && passive == null; i++)
            {
                if (PassiveParts.IsPassive(e.Netlist.Parts[i].Type))
                    passive = e.Netlist.Parts[i].Ref;
            }
            Assert.That(passive, Is.Not.Null);
            Assert.Throws<SheetEditException>(() => e.TurnPart(passive!, true));
            Assert.Throws<SheetEditException>(() => e.TurnPart("NOSUCH", true));
        }

        [Test]
        public void TheTurn_IsWrittenAndReadBack()
        {
            SheetEditor e = Open();
            e.TurnPart("17A", true);
            e.TurnPart("15A", false);
            string text = NetlistReader.Write(e.Root);
            Assert.That(text, Does.Contain("\"turned\": true").And.Contain("\"turned\": false"));
            Netlist back = NetlistReader.Parse(text);
            Assert.That(Part(back, "17A").Turned, Is.True);
            Assert.That(Part(back, "15A").Turned, Is.False);
            Assert.That(NetlistReader.Write(back), Is.EqualTo(text));
        }

        [Test]
        public void TheTurn_IsKeptPerNamedLayout_AndGoesWithARenamedChip()
        {
            SheetEditor e = Open();
            e.TurnPart("17A", true);
            e.AddLayout("plain");
            Assert.That(Draw(e).Turned.Contains("17A"), Is.False, "a new layout starts with no hand choice");
            e.TurnPart("19A", true);
            e.ChooseLayout("main");
            Assert.That(Draw(e).Turned.Contains("17A"), Is.True);
            Assert.That(Draw(e).Turned.Contains("19A"), Is.False);
            // renaming is carried into every layout (B35): the turn of the other layout follows
            e.RenamePart("19A", "19X");
            e.ChooseLayout("plain");
            Assert.That(Part(e.Netlist, "19X").Turned, Is.True);
            Assert.That(Draw(e).Turned.Contains("19X"), Is.True);
            Assert.That(SheetLayouts.Stale(e.Root), Is.Empty);
            // the stored layout is written and read back with its turns
            Netlist back = NetlistReader.Parse(NetlistReader.Write(e.Root));
            SheetLayouts.Choose(back, "main");
            Assert.That(Part(back, "17A").Turned, Is.True);
            Assert.That(Part(back, "19X").Turned, Is.Null);
        }

        [Test]
        public void TheMcpTool_TurnsAChip()
        {
            SheetTools t = new(TestContext.CurrentContext.TestDirectory);
            t.OpenSheet(Sheet2A50);
            t.SetEditMode(true);
            string r = t.TurnPart("17A", "on");
            Assert.That(r, Does.Contain("turned round"));
            Assert.That(t.TurnPart("17A", "off"), Does.Contain("the normal way"));
            ModelContextProtocol.McpException ex = Assert.Throws<ModelContextProtocol.McpException>(() => t.TurnPart("17A", "sideways"))!;
            Assert.That(ex.Message, Does.Contain("on, off or auto"));
        }
    }
}
