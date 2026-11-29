//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.Collections.Generic;
using System.IO;
using System.Text;
using System.Text.Json.Nodes;
using Json.Schema;
using ModelContextProtocol;
using NUnit.Framework;
using RetroSchematic.Mcp;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// Several named layouts in one sheet (docs/FORMAT.md, "Several layouts"): the connections
    /// stored once, each layout with its own places, the shown one edited.
    /// </summary>
    [TestFixture]
    public class NamedLayoutTests
    {
        private static readonly string Demo = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "demo", "demo-gates.rsc");
        private static readonly string Sheet3207 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-100", "3207-scsi-floppy.rsc");
        private static readonly string Schemas = Path.Combine(TestContext.CurrentContext.TestDirectory, "schema");
        private static readonly string Catalog = Path.Combine(TestContext.CurrentContext.TestDirectory, "catalog", "chips");

        private static SheetEditor Editor(string path)
        {
            SheetEditor e = new(NetlistReader.ReadFile(path), new ChipCatalog(Catalog));
            e.ReadOnly = false;
            e.MovesAllowed = true;
            return e;
        }

        // where chip 1A is drawn: every gate of the demo's 1A is measured, so moving the chip
        // moves its gates' positions (and the chip itself has none); null when not placed
        private static double? X1A(Netlist n)
        {
            for (int i = 0; i < n.Gates.Count; i++)
            {
                if (n.Gates[i].Id == "1A/1" || n.Gates[i].Id == "1Z/1")
                    return n.Gates[i].Position?.X;
            }
            throw new AssertionException("no gate 1A/1");
        }

        [Test]
        public void AnOldSheet_WithOneLayout_WritesBackWithoutLayoutNames()
        {
            string[] files = { Demo, Sheet3207 };
            for (int f = 0; f < files.Length; f++)
            {
                Netlist n = NetlistReader.ReadFile(files[f]);
                Assert.That(n.Layouts, Is.Null);
                Assert.That(n.LayoutName, Is.Null);
                string written = NetlistReader.Write(n);
                Assert.That(written, Does.Not.Contain("\"layouts\""));
                Assert.That(written, Does.Not.Contain("\"layoutName\""));
                // the same content as the file holds
                JsonNode? original = JsonNode.Parse(SheetFile.ReadText(files[f]));
                Assert.That(JsonNode.DeepEquals(original, JsonNode.Parse(written)), Is.True, files[f]);
            }
        }

        [Test]
        public void ACopiedLayout_KeepsItsOwnPlaces_AndTheConnectionsAreShared()
        {
            SheetEditor e = Editor(Demo);
            e.MovePart("1A", 100, 50);
            double? moved = X1A(e.Root);
            Assert.That(moved, Is.Not.EqualTo(20));
            e.CopyLayout("tidy");
            Assert.That(e.LayoutNames, Is.EqualTo(new List<string> { "main", "tidy" }));
            Assert.That(e.ShownLayout, Is.EqualTo("tidy"));
            Assert.That(X1A(e.Root), Is.EqualTo(moved), "a copy starts with the same places");
            e.MovePart("1A", 300, 80);
            double? otherX = X1A(e.Root);
            Assert.That(otherX, Is.Not.EqualTo(moved));
            string connections = NetlistReader.ToJson(e.Root.Nets);

            e.ChooseLayout("main");
            Assert.That(X1A(e.Root), Is.EqualTo(moved));
            Assert.That(NetlistReader.ToJson(e.Root.Nets), Is.EqualTo(connections));

            // saved and read back: both layouts are there, the shown one in the sheet's own fields
            Netlist back = NetlistReader.Parse(NetlistReader.Write(e.Root));
            Assert.That(back.LayoutName, Is.EqualTo("main"));
            Assert.That(back.Layouts!.Count, Is.EqualTo(2));
            Assert.That(SheetLayouts.IsEmpty(back.Layouts[0]), Is.True);
            SheetLayouts.Choose(back, "tidy");
            Assert.That(X1A(back), Is.EqualTo(otherX));
        }

        [Test]
        public void EachLayoutChange_IsOneUndoStep()
        {
            SheetEditor e = Editor(Demo);
            e.MovePart("1A", 100, 50);
            double? moved = X1A(e.Root);
            Assert.That(moved, Is.Not.EqualTo(20));
            e.AddLayout("empty");
            Assert.That(X1A(e.Root), Is.Null, "a new layout has no places");
            e.RenameLayout("empty", "auto");
            Assert.That(e.LayoutNames, Is.EqualTo(new List<string> { "main", "auto" }));
            e.DeleteLayout("auto");
            Assert.That(e.LayoutNames, Is.EqualTo(new List<string> { "main" }));
            Assert.That(X1A(e.Root), Is.EqualTo(moved));
            e.Undo();
            Assert.That(e.ShownLayout, Is.EqualTo("auto"));
            e.Undo();
            Assert.That(e.LayoutNames, Is.EqualTo(new List<string> { "main", "empty" }));
            e.Undo();
            Assert.That(e.Root.Layouts, Is.Null);
            Assert.That(X1A(e.Root), Is.EqualTo(moved));
        }

        [Test]
        public void RefusedLayoutChanges_LeaveTheSheetAndUndoAlone()
        {
            SheetEditor e = Editor(Demo);
            Assert.Throws<SheetEditException>(() => e.DeleteLayout("main"));
            Assert.That(e.CanUndo, Is.False);
            e.CopyLayout("b");
            Assert.Throws<SheetEditException>(() => e.CopyLayout("B"));
            Assert.Throws<SheetEditException>(() => e.AddLayout(" "));
            Assert.Throws<SheetEditException>(() => e.ChooseLayout("nope"));
            Assert.Throws<SheetEditException>(() => e.RenameLayout("b", "main"));
            e.Undo();
            Assert.That(e.CanUndo, Is.False);
        }

        [Test]
        public void BlockPlaces_PortPlaces_AndWirePaths_FollowTheLayout()
        {
            SheetEditor e = Editor(Sheet3207);
            e.SetBlockOffset("F_ND_INT", 40, 60);
            e.SetPortPosition("SCSI", "BINACK_0", PortSide.Top, 0);
            string blockLayout = NetlistReader.ToJson(Hierarchy.FindBlock(e.Root, "F_ND_INT")!.Layout);
            e.AddLayout("plain");
            Assert.That(e.Root.Layout?.Blocks, Is.Null);
            Assert.That(Hierarchy.FindBlock(e.Root, "SCSI")!.Ports[0].Side, Is.Null);
            Assert.That(Hierarchy.FindBlock(e.Root, "F_ND_INT")!.Layout, Is.Null);
            e.ChooseLayout("main");
            Assert.That(e.Root.Layout!.Blocks![0].X, Is.EqualTo(40));
            Assert.That(Hierarchy.FindBlock(e.Root, "SCSI")!.Ports[0].Side, Is.EqualTo(PortSide.Top));
            Assert.That(NetlistReader.ToJson(Hierarchy.FindBlock(e.Root, "F_ND_INT")!.Layout), Is.EqualTo(blockLayout));
        }

        [Test]
        public void RenamingAPart_IsCarriedIntoTheOtherLayouts()
        {
            SheetEditor e = Editor(Demo);
            e.MovePart("1A", 100, 50);
            double? moved = X1A(e.Root);
            Assert.That(moved, Is.Not.EqualTo(20));
            e.CopyLayout("b");
            e.ChooseLayout("main");
            e.RenamePart("1A", "1Z");
            e.ChooseLayout("b");
            Assert.That(X1A(e.Root), Is.EqualTo(moved));
            Assert.That(SheetLayouts.Stale(e.Root), Is.Empty);
        }

        [Test]
        public void ThePlaceOfAPartThatIsGone_IsReportedByTheCheck()
        {
            SheetEditor e = Editor(Demo);
            e.MovePart("1A", 100, 50);
            double? moved = X1A(e.Root);
            Assert.That(moved, Is.Not.EqualTo(20));
            e.CopyLayout("b");
            e.ChooseLayout("main");
            e.Root.Layouts![1].Gates![0].Id = "9Z/1";
            SheetCheckResult r = SheetCheck.Run(e.Root, null);
            Assert.That(r.Problems, Does.Contain("layout \"b\" places gate 9Z/1, which is not in the sheet"));
        }

        [Test]
        public void TheReader_RefusesBrokenLayouts()
        {
            Netlist good = NetlistReader.ReadFile(Demo);
            SheetLayouts.Add(good, "b", copy: false);
            NetlistReader.Parse(NetlistReader.Write(good));

            Netlist n = NetlistReader.Clone(good);
            n.LayoutName = null;
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.Write(n)));

            n = NetlistReader.Clone(good);
            n.Layouts![0].Name = "B";
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.Write(n)), "two names that differ only in case");

            n = NetlistReader.Clone(good);
            n.Layouts![1].Parts = new List<PartPlace> { new() { Ref = "1A", X = 1, Y = 1 } };
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.Write(n)), "the shown entry holds places");

            // a stored layout gets the sheet's own checks: every gate of a chip on its own is refused
            n = NetlistReader.Clone(good);
            List<GatePlace> gates = new();
            for (int i = 0; i < n.Gates.Count; i++)
            {
                if (n.Gates[i].Part == "1A")
                    gates.Add(new GatePlace { Id = n.Gates[i].Id, Place = new Point { X = 10 * i, Y = 0 } });
            }
            n.Layouts![0].Gates = gates;
            NetlistException? ex = Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.Write(n)));
            Assert.That(ex!.Message, Does.StartWith("Layout \"main\": "));

            n = NetlistReader.Clone(good);
            n.Layouts![0].Ports = new List<PortPlace> { new() { Block = "X", Port = "Y" } };
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.Write(n)), "a version 1 file has no port places");
        }

        [Test]
        public void SheetsWithLayouts_PassTheSchemaOfTheirVersion()
        {
            string[] files = { Demo, Sheet3207 };
            StringBuilder problems = new();
            for (int f = 0; f < files.Length; f++)
            {
                SheetEditor e = Editor(files[f]);
                e.CopyLayout("copy");
                e.AddLayout("empty");
                if (files[f] == Sheet3207)
                {
                    e.ChooseLayout("copy");
                    e.SetPortPosition("SCSI", "BINACK_0", PortSide.Top, 0);
                    e.ChooseLayout("empty");
                }
                string json = NetlistReader.Write(e.Root);
                JsonNode doc = JsonNode.Parse(json)!;
                int version = doc["formatVersion"]!.GetValue<int>();
                JsonSchema schema = JsonSchema.FromText(File.ReadAllText(Path.Combine(Schemas, "nd-netlist-" + version + ".schema.json")));
                if (!schema.Evaluate(doc).IsValid)
                    problems.Append(Path.GetFileName(files[f])).Append(" fails version ").Append(version).Append('\n');
                Assert.That(json, Does.Contain("\"layouts\""));
            }
            Assert.That(problems.ToString(), Is.Empty);
        }

        [Test]
        public void TheMcpTools_ListChooseAddCopyRenameDelete()
        {
            SheetTools t = new(TestContext.CurrentContext.TestDirectory);
            t.OpenSheet(Demo);
            Assert.That(t.ListLayouts(), Is.EqualTo("* main\n"));
            Assert.That(t.CopyLayout("b"), Does.Contain("b"));
            t.AddLayout("c");
            Assert.That(t.ListLayouts(), Is.EqualTo("  main\n  b\n* c\n"));
            t.ChooseLayout("b");
            t.RenameLayout("b", "bee");
            t.DeleteLayout("c");
            Assert.That(t.ListLayouts(), Is.EqualTo("  main\n* bee\n"));
            Assert.Throws<McpException>(() => t.ChooseLayout("c"));
        }
    }
}
