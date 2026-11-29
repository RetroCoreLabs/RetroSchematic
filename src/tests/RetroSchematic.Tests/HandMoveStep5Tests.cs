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
    /// Moving things by hand, PLAN step 5: dragging a name label to a place of its own
    /// (<c>layout.labels</c>), dragging a port pin of a block box to another place or edge, the
    /// two moves the whole-card plane allows, and fixed wire paths kept through a signal rename
    /// and dropped (and named) when their part goes to another page.
    /// </summary>
    [TestFixture]
    public class HandMoveStep5Tests
    {
        private static readonly string Sheet3207 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3207-scsi-floppy.rsc");
        private const double U = SheetLayout.UnitsPerMm;
        private string _scratch = "";

        [SetUp]
        public void SetUp() => _scratch = Path.Combine(TestContext.CurrentContext.WorkDirectory, "step5-" + TestContext.CurrentContext.Test.Name + ".rsc");

        [TearDown]
        public void TearDown()
        {
            if (File.Exists(_scratch))
                File.Delete(_scratch);
        }

        [Test]
        public void DraggingALabel_StoresItsPlace_DrawsItThere_Undoes_AndSurvivesSaveAndLoad()
        {
            SheetSession s = Labelled();
            EditTool tool = new(s);
            string pin = FreeLabel(s, out LabelSpot spot, out double step);
            // press on the label's name, drag it 4 mm outwards and 2 mm down
            double px = spot.Box.X + (spot.Box.Width / 2), py = spot.Box.Y + (spot.Box.Height / 2);
            tool.PointerDown(px, py);
            Assert.That(tool.Gesture, Is.EqualTo(EditGesture.MoveLabel));
            tool.PointerMove(px + (step * 4 * U), py + (2 * U));
            Assert.That(tool.DragBox(out PartFrame ghost), Is.True, "an outline shows where it goes");
            Assert.That(ghost.X, Is.EqualTo(spot.Box.X + (step * 4 * U)));
            tool.PointerUp(px + (step * 4 * U), py + (2 * U));

            LabelPlace? l = s.Editor.LabelPlaceOf(pin);
            Assert.That(l, Is.Not.Null, tool.Message);
            Assert.That(s.Drawing.LabelNotes, Is.Empty);
            Assert.That(s.Drawing.Labels[pin].Start.X, Is.EqualTo(spot.Start.X + (step * 4 * U)), tool.Message);
            Assert.That(s.Drawing.Labels[pin].Start.Y, Is.EqualTo(spot.Start.Y + (2 * U)));

            s.SaveAs(_scratch);
            Assert.That(File.ReadAllText(_scratch), Does.Contain("\"labels\": ["));
            SheetSession back = new(_scratch, SymbolStyle.NorskData, DemoSheetLayoutTests.Catalog);
            Assert.That(back.Drawing.Labels[pin].Start.X, Is.EqualTo(spot.Start.X + (step * 4 * U)), "the place is in the file");
            Assert.That(back.Drawing.Labels[pin].Start.Y, Is.EqualTo(spot.Start.Y + (2 * U)));

            tool.Undo();
            Assert.That(s.Editor.LabelPlaceOf(pin), Is.Null, "one undo drops the place");
            Assert.That(s.Drawing.Labels[pin].Start.X, Is.EqualTo(spot.Start.X));
        }

        [Test]
        public void ALabelPlaceOnAChip_IsNotUsed_TheLabelStaysAtItsPin_AndTheReasonIsGiven()
        {
            SheetSession s = Labelled();
            string pin = FreeLabel(s, out LabelSpot spot, out _);
            // the middle of the pin's own chip
            string chip = pin.Substring(0, pin.LastIndexOf('.'));
            PartFrame f = s.Drawing.Frames[chip];
            s.Editor.SetLabelPlace(pin, SheetLayout.XToMm(s.Drawing, f.X + (f.Width / 2)), SheetLayout.ToMm(f.Y + (f.Height / 2)));
            Assert.That(s.Drawing.Labels[pin].Start.X, Is.EqualTo(spot.Start.X), "drawn at its pin");
            Assert.That(s.Drawing.LabelNotes.Count, Is.EqualTo(1));
            Assert.That(s.Drawing.LabelNotes[0], Does.StartWith(pin + ": "));
            Assert.That(s.Drawing.LabelNotes[0], Does.Contain("is drawn at its pin"));
            Assert.That(s.Editor.LabelPlaceOf(pin), Is.Not.Null, "the stored place stays in the file");
        }

        [Test]
        public void APlacedLabel_FollowsItsMovedChip_AndItsRenamedChip_AndGoesWithItsPin()
        {
            SheetSession s = Labelled();
            string pin = FreeLabel(s, out LabelSpot spot, out double step);
            s.Editor.SetLabelPlace(pin, SheetLayout.XToMm(s.Drawing, spot.Start.X) + (step * 3), SheetLayout.ToMm(spot.Start.Y));
            LabelPlace l = s.Editor.LabelPlaceOf(pin)!;
            double x0 = l.X, y0 = l.Y;
            string chip = pin.Substring(0, pin.LastIndexOf('.'));
            PartFrame f = s.Drawing.Frames[chip];
            s.Editor.MovePart(chip, SheetLayout.XToMm(s.Drawing, f.X), SheetLayout.ToMm(f.Y) + 5);
            l = s.Editor.LabelPlaceOf(pin)!;
            Assert.That(l.X, Is.EqualTo(x0));
            Assert.That(l.Y, Is.EqualTo(y0 + 5), "the place moves with its pin");

            // a renamed chip: the place follows the pin's new name
            s.Editor.RenamePart(chip, "39Z");
            string renamed = "39Z" + pin.Substring(chip.Length);
            Assert.That(s.Editor.LabelPlaceOf(pin), Is.Null);
            Assert.That(s.Editor.LabelPlaceOf(renamed), Is.Not.Null);

            // the pin taken off its signal: its label and the place go
            s.Editor.Disconnect(renamed);
            Assert.That(s.Editor.LabelPlaceOf(renamed), Is.Null);
            Assert.That(s.Editor.Netlist.Layout?.Labels, Is.Null, "an empty list is not written");
        }

        [Test]
        public void TheReader_RefusesABrokenLabelPlace()
        {
            string text = File.ReadAllText(DemoSheetLayoutTests.Demo);
            Assert.That(NetlistReader.Parse(WithLabels(text, "{\"net\": \"DATA\", \"pin\": \"3A.2\", \"x\": 10, \"y\": 20}")).Layout!.Labels!.Count, Is.EqualTo(1));
            Assert.That(Assert.Throws<NetlistException>(() => NetlistReader.Parse(WithLabels(text, "{\"net\": \"\", \"pin\": \"3A.2\", \"x\": 10, \"y\": 20}")))!.Message, Does.Contain("needs a net and a pin"));
            Assert.That(Assert.Throws<NetlistException>(() => NetlistReader.Parse(WithLabels(text, "{\"net\": \"DATA\", \"pin\": \"3A.2\", \"x\": 10, \"y\": 20}, {\"net\": \"DATA\", \"pin\": \"3A.2\", \"x\": 1, \"y\": 2}")))!.Message, Does.Contain("twice"));
            Assert.That(Assert.Throws<NetlistException>(() => NetlistReader.Parse(WithLabels(text, "{\"net\": \"DATA\", \"pin\": \"3A.2\", \"x\": 10.5, \"y\": 20}")))!.Message, Does.Contain("whole mm"));
        }

        [Test]
        public void DraggingAPortToTheOtherEdge_PutsItThere_InPlace_AndUndoes()
        {
            string sheet = TestCards.Blocks2A50();
            SheetSession s = new(sheet, SymbolStyle.NorskData, ChipCatalog.Find(sheet));
            s.Editor.ReadOnly = false;
            EditTool tool = new(s);
            BlockInstance inst = Hierarchy.FindInstance(s.Netlist.Instances, "U4")!;
            BlockDefinition b = Hierarchy.FindBlock(s.Editor.Root, inst.Block)!;
            // a single port drawn on the left edge
            BlockPort? port = null;
            for (int i = 0; i < b.Ports.Count && port == null; i++)
            {
                if (SheetLayout.SideOf(b.Ports[i]) == PortSide.Left && s.Drawing.PortEdges.ContainsKey("U4:" + b.Ports[i].Name))
                    port = b.Ports[i];
            }
            Assert.That(port, Is.Not.Null, "U4 has a port on its left edge");
            PortSide? sideBefore = port!.Side;
            DrawPoint edge = s.Drawing.PortEdges["U4:" + port.Name];
            PartFrame f = s.Drawing.InstanceFrames["U4"];
            // press on the port's pin line, just outside the box
            tool.PointerDown(edge.X - 4, edge.Y);
            Assert.That(tool.Gesture, Is.EqualTo(EditGesture.MovePort), s.Drawing.HitTest(edge.X - 4, edge.Y));
            // let go on the right edge, above every port there
            tool.PointerUp(f.X + f.Width, f.Y + 1);
            BlockDefinition after = Hierarchy.FindBlock(s.Editor.Root, inst.Block)!;
            BlockPort moved = Port(after, port.Name);
            Assert.That(moved.Side, Is.EqualTo(PortSide.Right), tool.Message);
            Assert.That(moved.Order, Is.EqualTo(0), "first on its new edge");
            DrawPoint now = s.Drawing.PortEdges["U4:" + port.Name];
            Assert.That(now.X, Is.EqualTo(f.X + f.Width), "drawn on the right edge");

            tool.Undo();
            Assert.That(Port(Hierarchy.FindBlock(s.Editor.Root, inst.Block)!, port.Name).Side, Is.EqualTo(sideBefore), "one undo puts it back");
        }

        [Test]
        public void PlacePort_PutsAPortAmongTheOthers_AndNumbersTheEdge()
        {
            string sheet = TestCards.Blocks2A50();
            SheetEditor e = new(NetlistReader.ReadFile(sheet), null) { ReadOnly = false };
            BlockDefinition b = Hierarchy.FindBlock(e.Root, Hierarchy.FindInstance(e.Root.Instances, "U4")!.Block)!;
            List<BlockPort> left = new();
            for (int i = 0; i < b.Ports.Count; i++)
            {
                if (SheetLayout.SideOf(b.Ports[i]) == PortSide.Left)
                    left.Add(b.Ports[i]);
            }
            Assert.That(left.Count, Is.GreaterThanOrEqualTo(3));
            // the last of the left edge goes to place 1
            e.PlacePort(b.Name, left[^1].Name, PortSide.Left, 1);
            b = Hierarchy.FindBlock(e.Root, b.Name)!;
            Assert.That(Port(b, left[^1].Name).Order, Is.EqualTo(1));
            Assert.That(Port(b, left[0].Name).Order, Is.EqualTo(0));
            Assert.That(Port(b, left[1].Name).Order, Is.EqualTo(2));
            Assert.Throws<SheetEditException>(() => e.PlacePort(b.Name, "NOPE", PortSide.Left, 0));
            Assert.Throws<SheetEditException>(() => e.PlacePort(b.Name, left[0].Name, PortSide.Left, -1));
        }

        [Test]
        public void OnThePlane_AFrameMovesByItsHeader_StoredInMm_AndUndoes()
        {
            SheetSession s = Plane3207();
            EditTool tool = new(s);
            PartFrame f = s.Drawing.InstanceFrames["LO_FLOPPY"];
            tool.PointerDown(f.X + 40, f.Y + 10);
            Assert.That(tool.Gesture, Is.EqualTo(EditGesture.MoveBlockFrame));
            tool.PointerUp(f.X + 40 + (50 * U), f.Y + 10 + (20 * U));
            BlockOffset? o = s.Editor.FindBlockOffset("LO_FLOPPY");
            Assert.That(o, Is.Not.Null, tool.Message);
            Assert.That(o!.X, Is.EqualTo(System.Math.Round(f.X / U, System.MidpointRounding.AwayFromZero) + 50), "stored in mm");
            Assert.That(o.Y, Is.EqualTo(System.Math.Round(f.Y / U, System.MidpointRounding.AwayFromZero) + 20));
            Assert.That(s.Drawing.InstanceFrames["LO_FLOPPY"].X, Is.EqualTo(o.X * U), "the frame stands there");

            tool.Undo();
            Assert.That(s.Editor.FindBlockOffset("LO_FLOPPY"), Is.Null, "one undo: packed again");
            Assert.That(s.Drawing.InstanceFrames["LO_FLOPPY"].X, Is.EqualTo(f.X));
        }

        [Test]
        public void OnThePlane_AChipMove_WritesTheSamePositionAsTheBlocksOwnPage()
        {
            SheetSession s = Plane3207();
            EditTool tool = new(s);
            PartFrame f = s.Drawing.Frames["LO_FLOPPY/32E"];
            tool.PointerDown(f.X + (f.Width / 2), f.Y + (f.Height / 2));
            Assert.That(tool.Gesture, Is.EqualTo(EditGesture.MovePlaneChip), s.Drawing.HitTest(f.X + (f.Width / 2), f.Y + (f.Height / 2)));
            tool.PointerUp(f.X + (f.Width / 2) + (7 * U), f.Y + (f.Height / 2) + (3 * U));
            Assert.That(s.Drawing.Frames["LO_FLOPPY/32E"].X, Is.EqualTo(f.X + (7 * U)), tool.Message);
            Assert.That(s.Drawing.Frames["LO_FLOPPY/32E"].Y, Is.EqualTo(f.Y + (3 * U)));
            Assert.That(s.Editor.LevelPath, Is.Empty, "the level shown is unchanged");

            // the block's own page, opened in a second editor on the same card: the same move
            SheetEditor own = new(s.Editor.Root, s.Editor.Catalog);
            List<string> path = CardPlane.PathTo(s.Editor.Root, "LO_FLOPPY")!;
            for (int i = 0; i < path.Count; i++)
                own.EnterInstance(path[i]);
            SchematicDrawing page = SheetLayout.Build(own.Netlist, SymbolStyle.NorskData, new LayoutOptions { Catalog = s.Editor.Catalog });
            SheetSession fresh = new(Sheet3207, SymbolStyle.NorskData, ChipCatalog.Find(Sheet3207));
            for (int i = 0; i < path.Count; i++)
                fresh.OpenInstance(path[i]);
            Assert.That(page.Frames["32E"].X, Is.EqualTo(fresh.Drawing.Frames["32E"].X + (7 * U)), "one shared set of positions");
            Assert.That(page.Frames["32E"].Y, Is.EqualTo(fresh.Drawing.Frames["32E"].Y + (3 * U)));

            tool.Undo();
            Assert.That(s.Drawing.Frames["LO_FLOPPY/32E"].X, Is.EqualTo(f.X), "undo works on the plane");
        }

        [Test]
        public void OnThePlane_OnlyMovesAreAllowed_AndNoneWhenOpenedReadOnly()
        {
            SheetSession s = Plane3207();
            EditTool tool = new(s);
            Assert.That(s.Editor.ReadOnly, Is.True);
            Assert.That(s.Editor.MovesAllowed, Is.True);
            s.Select("part:LO_FLOPPY/32E");
            Assert.Throws<SheetEditException>(() => s.Editor.SetLabelPlace("32E.1", 0, 0));
            Assert.Throws<SheetEditException>(() => s.Editor.MovePart("32E", 0, 0));
            s.SetWholeCard(false);
            Assert.That(s.Editor.ReadOnly, Is.False);
            Assert.That(s.Editor.MovesAllowed, Is.False);

            SheetSession ro = new(Sheet3207, SymbolStyle.NorskData, ChipCatalog.Find(Sheet3207));
            ro.SetWholeCard(true);
            EditTool look = new(ro);
            PartFrame f = ro.Drawing.InstanceFrames["LO_FLOPPY"];
            look.PointerDown(f.X + 40, f.Y + 10);
            Assert.That(look.Gesture, Is.EqualTo(EditGesture.None), "read-only: the plane only picks");
            Assert.Throws<SheetEditException>(() => ro.MoveBlockOnPlane("LO_FLOPPY", 0, 0));
        }

        [Test]
        public void ARenamedSignal_KeepsItsFixedWirePath_AndAPathWithNoLevel_StaysWithItsOwnSignal()
        {
            SheetSession s = Demo();
            string key = KeyOf(s, "DATA");
            s.FixWire(key);
            s.Editor.SetNet(key, "DATA2", null, null, null, null);
            string renamed = KeyOf(s, "DATA2");
            Assert.That(s.Editor.WirePathOf("DATA2"), Is.Not.Null);
            Assert.That(s.Drawing.KeptWires, Does.Contain(renamed), string.Join("; ", s.Drawing.RerouteReasons));

            // a path stored with no level names the FIRST signal of its name: renaming a second
            // signal of that name must not take the path along
            SheetSession t = Demo();
            string clk = KeyOf(t, "CLK");
            t.FixWire(clk);
            WirePath w = t.Editor.WirePathOf("CLK")!;
            t.Editor.SetWirePath("CLK", w.Branches, null);
            Net first = t.Editor.FindNet("CLK")!;
            ActiveLevel other = first.Active == ActiveLevel.High ? ActiveLevel.Low : ActiveLevel.High;
            string second = t.Editor.AddNet("CLK", other);
            t.Editor.SetNet(second, "CLKB", null, null, null, null);
            Assert.That(t.Editor.WirePathOf("CLK"), Is.Not.Null, "the path stays with the first CLK");
            Assert.That(t.Editor.WirePathOf("CLKB"), Is.Null);
            Assert.That(t.Drawing.KeptWires, Does.Contain(clk));
        }

        [Test]
        public void APartGoingToAnotherPage_DropsTheFixedPathsThatEndOnIt_AndNamesThem()
        {
            SheetEditor e = new(NetlistReader.ReadFile(Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "2A50-sync-modem-buffer-1050.rsc")), null) { ReadOnly = false };
            e.ConvertToPages();
            string p2 = e.AddPage("Second", null, null);
            // a signal on 13D and one that is not, each with a fixed path on page 1
            Net? on = null, off = null;
            for (int i = 0; i < e.Netlist.Nets.Count && (on == null || off == null); i++)
            {
                Net n = e.Netlist.Nets[i];
                bool has = false;
                for (int k = 0; k < n.Pins.Count; k++)
                    has |= n.Pins[k].PartRef == "13D";
                if (has && on == null)
                    on = n;
                else if (!has && off == null && n.Pins.Count >= 2)
                    off = n;
            }
            List<List<Point>> path = new() { new List<Point> { new() { X = 0, Y = 0 }, new() { X = 10, Y = 0 } } };
            e.SetWirePath(on!.Name, path, on.Active);
            e.SetWirePath(off!.Name, path, off.Active);

            List<string> dropped = e.SetPartPage("13D", p2);
            Assert.That(dropped, Is.EqualTo(new List<string> { SheetLayout.NetKey(on) }));
            Assert.That(e.WirePathOf(on.Name, on.Active), Is.Null);
            Assert.That(e.WirePathOf(off.Name, off.Active), Is.Not.Null, "a path that does not end on 13D stays");
            e.Undo();
            Assert.That(e.WirePathOf(on.Name, on.Active), Is.Not.Null, "one undo brings it back");
        }

        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "2A50-sync-modem-buffer-1050.rsc");

        // 2A50: a sheet with many name labels (the demo sheet wires every signal)
        private static SheetSession Labelled()
        {
            SheetSession s = new(Sheet2A50, SymbolStyle.NorskData, DemoSheetLayoutTests.Catalog);
            s.Editor.ReadOnly = false;
            return s;
        }

        private static SheetSession Demo()
        {
            SheetSession s = new(DemoSheetLayoutTests.Demo, SymbolStyle.NorskData, DemoSheetLayoutTests.Catalog);
            s.Editor.ReadOnly = false;
            return s;
        }

        private static SheetSession Plane3207()
        {
            SheetSession s = new(Sheet3207, SymbolStyle.NorskData, ChipCatalog.Find(Sheet3207));
            s.Editor.ReadOnly = false;
            s.SetWholeCard(true);
            return s;
        }

        // a drawn label whose place 4 mm outwards and 2 mm down is free (the layout uses it):
        // its pin, its spot, and +1 for a label right of its pin, -1 for one left
        private static string FreeLabel(SheetSession s, out LabelSpot spot, out double step)
        {
            List<string> pins = new(s.Drawing.Labels.Keys);
            pins.Sort(System.StringComparer.Ordinal);
            for (int i = 0; i < pins.Count; i++)
            {
                LabelSpot c = s.Drawing.Labels[pins[i]];
                double st = c.Box.X >= c.Start.X ? 1 : -1;
                if (pins[i].IndexOf('.') <= 0 || ConnectorPins.IsConnector(pins[i].Substring(0, pins[i].LastIndexOf('.'))))
                    continue;
                s.Editor.SetLabelPlace(pins[i], SheetLayout.XToMm(s.Drawing, c.Start.X) + (4 * st), SheetLayout.ToMm(c.Start.Y) + 2);
                bool used = s.Drawing.LabelNotes.Count == 0;
                s.Editor.Undo();
                if (used)
                {
                    spot = c;
                    step = st;
                    return pins[i];
                }
            }
            System.Text.StringBuilder why = new();
            for (int i = 0; i < pins.Count && i < 8; i++)
            {
                LabelSpot c = s.Drawing.Labels[pins[i]];
                double st = c.Box.X >= c.Start.X ? 1 : -1;
                s.Editor.SetLabelPlace(pins[i], SheetLayout.XToMm(s.Drawing, c.Start.X) + (4 * st), SheetLayout.ToMm(c.Start.Y) + 2);
                why.Append(string.Join(" | ", s.Drawing.LabelNotes)).Append('\n');
                s.Editor.Undo();
            }
            Assert.Fail("no label on the demo sheet can move 4 mm out and 2 mm down:\n" + why);
            spot = default;
            step = 0;
            return "";
        }

        private static BlockPort Port(BlockDefinition b, string name)
        {
            for (int i = 0; i < b.Ports.Count; i++)
            {
                if (b.Ports[i].Name == name)
                    return b.Ports[i];
            }
            Assert.Fail("no port " + name);
            return null!;
        }

        private static string KeyOf(SheetSession s, string name)
        {
            for (int i = 0; i < s.Netlist.Nets.Count; i++)
            {
                if (s.Netlist.Nets[i].Name == name)
                    return SheetLayout.NetKey(s.Netlist.Nets[i]);
            }
            Assert.Fail("no signal " + name);
            return "";
        }

        // the file's text with a layout.labels list added on the top level
        private static string WithLabels(string text, string entries)
        {
            int at = text.LastIndexOf('}');
            return text.Substring(0, at).TrimEnd() + ",\n  \"layout\": { \"wires\": [], \"labels\": [ " + entries + " ] }\n}";
        }
    }
}
