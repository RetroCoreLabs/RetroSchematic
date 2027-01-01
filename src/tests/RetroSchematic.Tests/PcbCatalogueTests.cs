//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.IO;
using System.Text;
using NUnit.Framework;
using RetroSchematic.Model;
using RetroSchematic.Render;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The ND PCB catalogue reader (<see cref="PcbCatalogue"/>) and the import into a sheet
    /// (<see cref="SheetEditor.ImportFromCatalogue"/>). The real catalogue is outside the
    /// repository, so these tests write a small one in the shape of pcb.json (two boards, one
    /// card number shared) with tiny photo files.
    /// </summary>
    [TestFixture]
    public class PcbCatalogueTests
    {
        // the 322049 entry as pcb.json has it (shortened description), plus a second board
        // that shares card number 1050 to test the match by card number
        private const string Json = """
        { "pcbs": [
          { "number": "1050", "partNumber": "322049", "title": "Synchronous Modem Buffer", "ndSystem": "10", "group": "1C",
            "description": "Synchronous modem buffer.", "printVersion": "I", "ecoVersion": "3",
            "printVersions": [ { "print": "I", "eco": "3", "note": "" } ],
            "specifications": { "size": "156 x 149 mm", "layers": 2 }, "releaseDate": "",
            "chipset": [ { "name": "COM2601", "description": "USRT", "text": "COM2601 - USRT", "url": "http://sintran.com/library/libother/extern/COM2601.pdf" } ],
            "leds": [ { "id": "OCTO", "color": "yellow", "description": "Octobus activity.", "text": "OCTO (yellow): Octobus activity." } ],
            "straps": [],
            "switches": [
              { "id": "", "description": "x", "text": "IDENT (position E1), binary inverted value * 4" },
              { "id": "", "description": "x", "text": "First device number (position E15), binary value * 8" },
              { "id": "", "description": "x", "text": "Test (position C9), not on the sheet" } ],
            "connectors": [ { "id": "", "type": "Standard NORD-10 bus", "text": "Standard NORD-10 bus" } ],
            "images": [
              { "type": "component_side", "filename": "322049-Component Side - PCB Version I old.jpg", "version": "I", "variant": "old", "caption": "Component side, PCB version I, old", "source": "nd-322049-3.jpg" },
              { "type": "solder_side", "filename": "322049-Solder Side - PCB Version I old.jpg", "version": "I", "variant": "old", "caption": "Solder side, PCB version I, old", "source": "nd-322049-4.jpg" },
              { "type": "component_side", "filename": "322049-Component Side - PCB Version I new.jpg", "version": "I", "variant": "new", "caption": "Component side, PCB version I, new", "source": "nd-322049-1.jpg" },
              { "type": "other", "filename": "box.jpg" } ],
            "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322049.html", "folder": "322049" },
          { "number": "1050", "partNumber": "322999", "title": "Another board", "ndSystem": "5000", "specifications": { "size": "", "layers": 4 }, "images": [], "folder": "322999" }
        ] }
        """;

        private string _dir = "";

        [SetUp]
        public void MakeCatalogue()
        {
            _dir = Path.Combine(TestContext.CurrentContext.WorkDirectory, "pcb-" + TestContext.CurrentContext.Test.Name);
            if (Directory.Exists(_dir))
                Directory.Delete(_dir, recursive: true);
            Directory.CreateDirectory(Path.Combine(_dir, "catalogue", "322049"));
            File.WriteAllText(Path.Combine(_dir, "catalogue", "pcb.json"), Json, new UTF8Encoding(false));
            Photo("322049-Component Side - PCB Version I old.jpg", 1);
            Photo("322049-Solder Side - PCB Version I old.jpg", 2);
            Photo("322049-Component Side - PCB Version I new.jpg", 3);
        }

        [TearDown]
        public void RemoveCatalogue()
        {
            if (Directory.Exists(_dir))
                Directory.Delete(_dir, recursive: true);
        }

        private string CatalogueFile => Path.Combine(_dir, "catalogue", "pcb.json");

        // a "photo": a few bytes that differ per photo
        private void Photo(string name, byte mark)
            => File.WriteAllBytes(Path.Combine(_dir, "catalogue", "322049", name), new byte[] { 0xFF, 0xD8, mark, 0xFF, 0xD9 });

        [Test]
        public void Positions_AreRowLetterFirst_InTheCatalogue()
        {
            Assert.That(PcbCatalogue.SwitchPosition("IDENT (position E1), binary inverted value * 4"), Is.EqualTo("1E"));
            Assert.That(PcbCatalogue.SwitchPosition("First device number (position E15), binary value * 8"), Is.EqualTo("15E"));
            Assert.That(PcbCatalogue.SwitchPosition("no position here"), Is.Null);
            Assert.That(PcbCatalogue.MachineName("10"), Is.EqualTo("NORD-10"));
            Assert.That(PcbCatalogue.MachineName("100"), Is.EqualTo("ND-100"));
            // 2026-12-30: the ND-500 became a sheet machine (Nd500MachineTests); the ND-5000 is not one
            Assert.That(PcbCatalogue.MachineName("500"), Is.EqualTo("ND-500"));
            Assert.That(PcbCatalogue.MachineName("5000"), Is.Null);
            BoardSize s = PcbCatalogue.ParseSize("156 x 149 mm")!;
            Assert.That(s.WidthMm, Is.EqualTo(156));
            Assert.That(s.HeightMm, Is.EqualTo(149));
            Assert.That(PcbCatalogue.ParseSize(""), Is.Null);
        }

        [Test]
        public void Find_ByPartNumber_ThenByCardNumber()
        {
            PcbCatalogue c = PcbCatalogue.Load(CatalogueFile);
            Assert.That(c.Count, Is.EqualTo(2));
            Assert.That(c.Find("322049"), Has.Count.EqualTo(1));
            Assert.That(c.Find("ND-322049"), Has.Count.EqualTo(1));
            Assert.That(c.Find("1050"), Has.Count.EqualTo(2), "two boards share the card number");
            Assert.That(c.Find("12345"), Is.Empty);
            CatalogueEntry e = c.Find("322049")[0];
            BoardSection b = e.Board;
            Assert.That(b.Number, Is.EqualTo("1050"));
            Assert.That(b.Title, Is.EqualTo("Synchronous Modem Buffer"));
            Assert.That(b.NdSystem, Is.EqualTo("NORD-10"));
            Assert.That(b.Specifications!.Size!.WidthMm, Is.EqualTo(156));
            Assert.That(b.Specifications.Layers, Is.EqualTo(2));
            Assert.That(b.Chipset![0].Url, Is.EqualTo("http://sintran.com/library/libother/extern/COM2601.pdf"));
            Assert.That(b.Leds![0].Color, Is.EqualTo("yellow"));
            Assert.That(b.Straps, Is.Null, "an empty list is not written");
            Assert.That(b.ReleaseDate, Is.Null, "an empty value is not a fact");
            Assert.That(b.FactSources!.ContainsKey("releaseDate"), Is.False);
            // every fact filled names the catalogue and the board's page
            string[] filled = { "number", "partNumber", "title", "ndSystem", "group", "description", "printVersion", "ecoVersion", "printVersions", "specifications", "chipset", "leds", "switches", "connectors" };
            Assert.That(b.FactSources.Count, Is.EqualTo(filled.Length));
            for (int i = 0; i < filled.Length; i++)
            {
                DescriptionSource f = b.FactSources[filled[i]];
                Assert.That(f.Kind, Is.EqualTo(SourceKind.Catalogue), filled[i]);
                Assert.That(f.Place, Is.EqualTo("http://norsk-data.com/hardware/nd-10/nd-322049.html"), filled[i]);
            }
            Assert.That(e.Photos, Has.Count.EqualTo(3), "only component and solder side pictures");

            CatalogueEntry other = c.Find("322999")[0];
            // the example was an ND-500 board until 2026-12-30, when the ND-500 became a sheet machine
            Assert.That(other.Board.NdSystem, Is.Null, "ND-5000 is not a sheet machine");
            Assert.That(other.CatalogueSystem, Is.EqualTo("5000"));
            Assert.That(other.Board.Specifications!.Size, Is.Null);
        }

        [Test]
        public void NotACatalogue_IsRefused()
        {
            string bad = Path.Combine(_dir, "bad.json");
            File.WriteAllText(bad, "{ \"boards\": [] }");
            Assert.Throws<IOException>(() => PcbCatalogue.Load(bad));
        }

        /// <summary>
        /// A sheet not saved yet holds the photos inside; the board facts, the photo variants
        /// and the switch text all arrive; one undo takes it all back; a second import changes
        /// nothing more.
        /// </summary>
        [Test]
        public void Import_FillsTheBoard_Photos_AndSwitchSources_InOneUndoStep()
        {
            Netlist n = SheetEditor.NewSheet("2A50", "test", MachineBus.Nord10);
            n.Switches = new()
            {
                new SwitchBlock { Ref = "15E", LeverCount = 4 },
                new SwitchBlock { Ref = "1E", LeverCount = 4, Function = "ident" },
            };
            n.Board = new BoardSection { Note = "typed by hand" };
            SheetEditor e = new(n, null) { ReadOnly = false };
            CatalogueEntry entry = PcbCatalogue.Load(CatalogueFile).Find("322049")[0];

            string said = e.ImportFromCatalogue(entry, null);
            Assert.That(said, Does.Contain("names no switch block"), "the C9 text has no block");
            Netlist r = e.Root;
            Assert.That(r.Board!.PartNumber, Is.EqualTo("322049"));
            Assert.That(r.Board.Note, Is.EqualTo("typed by hand"), "the old note is kept");
            Assert.That(r.Photos, Has.Count.EqualTo(3));
            Assert.That(r.Photos![0].File, Is.EqualTo("photos/322049-component-side-I-old.jpg"));
            Assert.That(r.Photos[2].File, Is.EqualTo("photos/322049-component-side-I-new.jpg"));
            Assert.That(r.Photos[2].Variant, Is.EqualTo("new"));
            Assert.That(r.Photos[1].Side, Is.EqualTo(BoardSide.Solder));
            Assert.That(r.Photos[0].Source!.Quote, Does.Contain("nd-322049-3.jpg"));
            Assert.That(e.Files.Holds("photos/322049-component-side-I-new.jpg"), Is.True);
            Assert.That(e.Files.Read("photos/322049-component-side-I-new.jpg")![2], Is.EqualTo(3));
            Assert.That(r.Switches![1].MoreSources![0].Quote, Is.EqualTo("IDENT (position E1), binary inverted value * 4"));
            Assert.That(r.Switches[1].MoreSources![0].Note, Does.Contain("E1 is our 1E"));
            Assert.That(r.Switches[1].Function, Is.EqualTo("ident"), "nothing else of the block changes");
            Assert.That(r.Switches[0].MoreSources![0].Quote, Does.Contain("(position E15)"));

            // again: the same photos are found by their bytes, the catalogue source replaced
            e.ImportFromCatalogue(entry, null);
            Assert.That(e.Root.Photos, Has.Count.EqualTo(3));
            Assert.That(e.Root.Switches![1].MoreSources, Has.Count.EqualTo(1));

            e.Undo();
            e.Undo();
            Assert.That(e.Root.Board!.PartNumber, Is.Null);
            Assert.That(e.Root.Photos, Is.Null);
            Assert.That(e.Root.Switches![1].MoreSources, Is.Null);
        }

        /// <summary>
        /// Two photos of one board with the same side, print version and variant (two boards of
        /// that version were photographed: 324159 in the real catalogue) are both imported, each
        /// under its own name: the name of its picture on the catalogue's page is added.
        /// </summary>
        [Test]
        public void Import_TwoPhotosOfOneVersionAndVariant_GetDifferentNames()
        {
            string dir = Path.Combine(_dir, "twice");
            Directory.CreateDirectory(Path.Combine(dir, "324159"));
            File.WriteAllText(Path.Combine(dir, "pcb.json"), """
            { "pcbs": [
              { "number": "5402", "partNumber": "324159", "title": "N-570 8K CS RAM", "ndSystem": "500", "specifications": { "size": "405 x 280 mm", "layers": 4 },
                "images": [
                  { "type": "component_side", "filename": "a.jpg", "version": "A", "variant": "IMS1423", "caption": "one board", "source": "nd-324159-A5.jpg" },
                  { "type": "component_side", "filename": "b.jpg", "version": "A", "variant": "IMS1423", "caption": "another board", "source": "nd-324159-A1.jpg" },
                  { "type": "component_side", "filename": "c.jpg", "version": "A", "variant": "TMM2068", "caption": "a third", "source": "nd-324159-A3.jpg" } ],
                "sourceUrl": "http://norsk-data.com/hardware/nd-500/nd-324159.html", "folder": "324159" }
            ] }
            """, new UTF8Encoding(false));
            File.WriteAllBytes(Path.Combine(dir, "324159", "a.jpg"), new byte[] { 0xFF, 0xD8, 1, 0xFF, 0xD9 });
            File.WriteAllBytes(Path.Combine(dir, "324159", "b.jpg"), new byte[] { 0xFF, 0xD8, 2, 0xFF, 0xD9 });
            File.WriteAllBytes(Path.Combine(dir, "324159", "c.jpg"), new byte[] { 0xFF, 0xD8, 3, 0xFF, 0xD9 });
            CatalogueEntry entry = PcbCatalogue.Load(Path.Combine(dir, "pcb.json")).Find("324159")[0];
            SheetEditor e = new(SheetEditor.NewSheet("5402", "test", MachineBus.Nd500), null) { ReadOnly = false };

            e.ImportFromCatalogue(entry, null);
            Assert.That(e.Root.Board!.NdSystem, Is.EqualTo("ND-500"));
            Assert.That(e.Root.Photos, Has.Count.EqualTo(3));
            Assert.That(e.Root.Photos![0].File, Is.EqualTo("photos/324159-component-side-A-IMS1423-nd-324159-A5.jpg"));
            Assert.That(e.Root.Photos[1].File, Is.EqualTo("photos/324159-component-side-A-IMS1423-nd-324159-A1.jpg"));
            Assert.That(e.Root.Photos[2].File, Is.EqualTo("photos/324159-component-side-A-TMM2068.jpg"), "a name nobody shares stays as it was");
            Assert.That(e.Files.Read(e.Root.Photos[0].File)![2], Is.EqualTo(1));
            Assert.That(e.Files.Read(e.Root.Photos[1].File)![2], Is.EqualTo(2));
            // each photo says where it is in the catalogue: the board's folder and the catalogue's own file name
            Assert.That(e.Root.Photos[0].CatalogueFile, Is.EqualTo("324159/a.jpg"));
            Assert.That(e.Root.Photos[2].CatalogueFile, Is.EqualTo("324159/c.jpg"));
            // a photo the card had already gets it too, when the board is imported again
            e.Root.Photos[1].CatalogueFile = null;
            e.ImportFromCatalogue(entry, null);
            Assert.That(e.Root.Photos, Has.Count.EqualTo(3));
            Assert.That(e.Root.Photos[1].CatalogueFile, Is.EqualTo("324159/b.jpg"));
            // written to the card file and read back
            Netlist back = NetlistReader.Parse(NetlistReader.Write(e.Root));
            Assert.That(back.Photos![1].CatalogueFile, Is.EqualTo("324159/b.jpg"));
        }

        /// <summary>
        /// The web address of a catalogue photo is the catalogue site's photo folder, the board's
        /// folder and the file name, each escaped on its own. The first address is one the site
        /// answered with the photo (2026-12-30).
        /// </summary>
        [Test]
        public void WebAddress_IsTheSitesFolderAndTheEscapedName()
        {
            Assert.That(PcbCatalogue.WebAddress("324306/324306-Component Side - PCB Version E.jpg"),
                Is.EqualTo("https://ndlib.hackercorp.no/pcb/324306/324306-Component%20Side%20-%20PCB%20Version%20E.jpg"));
            Assert.That(PcbCatalogue.WebAddress("324159/324159-Component Side - PCB Version A IMS1423 (nd-324159-A1).jpg"),
                Is.EqualTo("https://ndlib.hackercorp.no/pcb/324159/324159-Component%20Side%20-%20PCB%20Version%20A%20IMS1423%20%28nd-324159-A1%29.jpg"));
            Assert.That(PcbCatalogue.CatalogueFileProblem("324306/a.jpg"), Is.Null);
            string[] bad = { "", "a.jpg", "/a.jpg", "324306/", "a/b/c.jpg", "..\\x/a.jpg", "../a.jpg", "324306/.." };
            for (int i = 0; i < bad.Length; i++)
            {
                Assert.That(PcbCatalogue.CatalogueFileProblem(bad[i]), Is.Not.Null, bad[i]);
                Assert.Throws<ArgumentException>(() => PcbCatalogue.WebAddress(bad[i]), bad[i]);
            }
        }

        /// <summary>
        /// A card whose photo names a place in the catalogue that is not a folder and a file name
        /// is refused when it is read.
        /// </summary>
        [Test]
        public void ACardWithABrokenCatalogueFile_IsRefused()
        {
            Netlist n = SheetEditor.NewSheet("5106", "test", MachineBus.Nd500);
            n.Photos = new List<BoardPhoto> { new() { File = "photos/a.jpg", Side = BoardSide.Component, CatalogueFile = "324306/a.jpg" } };
            string good = NetlistReader.Write(n);
            Assert.That(NetlistReader.Parse(good).Photos![0].CatalogueFile, Is.EqualTo("324306/a.jpg"));
            NetlistException? ex = Assert.Throws<NetlistException>(() => NetlistReader.Parse(good.Replace("324306/a.jpg", "../a.jpg", StringComparison.Ordinal)));
            Assert.That(ex!.Message, Does.Contain("Photo 1 (photos/a.jpg)").And.Contain("folder name and a file name"));
        }

        /// <summary>
        /// A card without our drawing links its photos instead of holding them: each link is
        /// the picture's name on the board's catalogue page, taken relative to that page.
        /// </summary>
        [Test]
        public void Import_WithLinks_CopiesNoPhoto_AndLinksEachOne()
        {
            SheetEditor e = new(SheetEditor.NewSheet("2A50", "test", MachineBus.Nord10), null) { ReadOnly = false };
            CatalogueEntry entry = PcbCatalogue.Load(CatalogueFile).Find("322049")[0];
            string said = e.ImportFromCatalogue(entry, null, false);
            Assert.That(said, Does.Contain("3 photo(s) linked"));
            Assert.That(e.Root.Photos, Is.Null);
            Assert.That(e.Files.Holds("photos/322049-component-side-I-old.jpg"), Is.False);
            Assert.That(e.Root.Board!.PartNumber, Is.EqualTo("322049"));
            List<CardPhotoLink> links = e.Root.Card!.PhotoLinks!;
            Assert.That(links, Has.Count.EqualTo(3));
            Assert.That(links[0].Url, Is.EqualTo("http://norsk-data.com/hardware/nd-10/nd-322049-3.jpg"));
            Assert.That(links[1].Side, Is.EqualTo(BoardSide.Solder));
            Assert.That(links[0].Note, Is.Null, "the picture is in the local catalogue");
            // the place the program fetches it from: the catalogue's folder and file name
            Assert.That(links[0].CatalogueFile, Does.StartWith("322049/").And.EndWith(".jpg"));
            Assert.That(PcbCatalogue.CatalogueFileProblem(links[0].CatalogueFile), Is.Null);
            Assert.That(PcbCatalogue.WebAddress(links[0].CatalogueFile!), Does.StartWith("https://ndlib.hackercorp.no/pcb/322049/"));

            // written and read back with the card, and a place that is no folder and file name is refused
            Netlist back = NetlistReader.Parse(NetlistReader.Write(e.Root));
            Assert.That(back.Card!.PhotoLinks![0].CatalogueFile, Is.EqualTo(links[0].CatalogueFile));
            back.Card.PhotoLinks[0].CatalogueFile = "no-folder.jpg";
            Assert.Throws<NetlistException>(() => NetlistReader.Parse(NetlistReader.Write(back)));
            Assert.That(e.Root.Card.Links![0].Url, Is.EqualTo("http://norsk-data.com/hardware/nd-10/nd-322049.html"));
            Assert.That(CardFacts.Detect(e.Root).ComponentPhoto, Is.EqualTo(CardHas.Linked));
        }

        [Test]
        public void Import_PhotoNotOnDisk_StopsByDefault_LeftOutAndNamedWhenAsked()
        {
            // card 3094: the catalogue named print version B photos its folder did not have
            CatalogueEntry entry = PcbCatalogue.Load(CatalogueFile).Find("322049")[0];
            string missing = Path.Combine(Path.GetDirectoryName(entry.Photos[0].Path)!, "not-there.jpg");
            entry.Photos.Add(new CataloguePhoto { Path = missing, Side = BoardSide.Solder, Version = "B" });

            SheetEditor a = new(SheetEditor.NewSheet("T", "t", MachineBus.Nord10), null) { ReadOnly = false };
            Assert.Throws<SheetEditException>(() => a.ImportFromCatalogue(entry, null, true));
            Assert.That(a.Root.Photos, Is.Null, "nothing changes when it stops");

            SheetEditor b = new(SheetEditor.NewSheet("T", "t", MachineBus.Nord10), null) { ReadOnly = false };
            string said = b.ImportFromCatalogue(entry, null, true, true);
            Assert.That(said, Does.Contain("not-there.jpg is not there; left out."));
            Assert.That(b.Root.Photos, Has.Count.EqualTo(3), "the three photos on disk come in");
        }

        [Test]
        public void Import_NeedsEditMode()
        {
            SheetEditor e = new(SheetEditor.NewSheet("T", "t", MachineBus.Nord10), null);
            CatalogueEntry entry = PcbCatalogue.Load(CatalogueFile).Find("322049")[0];
            Assert.Throws<SheetEditException>(() => e.ImportFromCatalogue(entry, null));
        }

        /// <summary>
        /// A .rsc gets the new photos on disk beside the photos it has, and a photo it has
        /// already (the same bytes) keeps its own file.
        /// </summary>
        [Test]
        public void Import_IntoRsc_CopiesBesideItsPhotos_AndKeepsTheSameOnes()
        {
            string sheetDir = Path.Combine(_dir, "sheet");
            Directory.CreateDirectory(Path.Combine(sheetDir, "my-files", "photos"));
            File.Copy(Path.Combine(_dir, "catalogue", "322049", "322049-Component Side - PCB Version I old.jpg"), Path.Combine(sheetDir, "my-files", "photos", "front.jpg"));
            string rsc = Path.Combine(sheetDir, "card.rsc");
            Netlist n = SheetEditor.NewSheet("T", "t", MachineBus.Nord10);
            n.Photos = new() { new BoardPhoto { File = "my-files/photos/front.jpg", Side = BoardSide.Component } };
            SheetEditor e = new(n, null) { ReadOnly = false, Files = new SheetAttachments { Folder = sheetDir } };
            e.ImportFromCatalogue(PcbCatalogue.Load(CatalogueFile).Find("322049")[0], rsc);
            Assert.That(e.Root.Photos, Has.Count.EqualTo(3));
            Assert.That(e.Root.Photos![0].File, Is.EqualTo("my-files/photos/front.jpg"));
            Assert.That(e.Root.Photos[0].Variant, Is.EqualTo("old"));
            Assert.That(e.Root.Photos[1].File, Is.EqualTo("my-files/photos/322049-solder-side-I-old.jpg"));
            Assert.That(File.Exists(Path.Combine(sheetDir, "my-files", "photos", "322049-component-side-I-new.jpg")), Is.True);
            Assert.That(e.Files.Holds(e.Root.Photos[1].File), Is.False, "a .rsc links");
        }

        /// <summary>
        /// A refused import writes no file at all: the clash with the last photo is found
        /// before the photos ahead of it are copied.
        /// </summary>
        [Test]
        public void Import_IntoRsc_WithAClashingFile_WritesNothing()
        {
            string sheetDir = Path.Combine(_dir, "sheet");
            string photos = Path.Combine(sheetDir, "card-files", "photos");
            Directory.CreateDirectory(photos);
            File.WriteAllBytes(Path.Combine(photos, "322049-component-side-I-new.jpg"), new byte[] { 1, 2, 3 });
            SheetEditor e = new(SheetEditor.NewSheet("T", "t", MachineBus.Nord10), null) { ReadOnly = false, Files = new SheetAttachments { Folder = sheetDir } };
            SheetEditException ex = Assert.Throws<SheetEditException>(() => e.ImportFromCatalogue(PcbCatalogue.Load(CatalogueFile).Find("322049")[0], Path.Combine(sheetDir, "card.rsc")))!;
            Assert.That(ex.Message, Does.Contain("A different file is already at"));
            Assert.That(File.Exists(Path.Combine(photos, "322049-component-side-I-old.jpg")), Is.False, "the first photo was not copied");
            Assert.That(File.Exists(Path.Combine(photos, "322049-solder-side-I-old.jpg")), Is.False, "the second photo was not copied");
            Assert.That(e.Root.Photos, Is.Null);
        }

        /// <summary>
        /// The catalogue may put more than one space after "position"; the note still gives the
        /// catalogue's own spelling of the position.
        /// </summary>
        [Test]
        public void Import_SwitchTextWithTwoSpaces_GivesTheCatalogueSpellingInTheNote()
        {
            File.WriteAllText(CatalogueFile, Json.Replace("(position E1)", "(position  E1)", System.StringComparison.Ordinal), new UTF8Encoding(false));
            Netlist n = SheetEditor.NewSheet("T", "t", MachineBus.Nord10);
            n.Switches = new() { new SwitchBlock { Ref = "1E", LeverCount = 4 } };
            SheetEditor e = new(n, null) { ReadOnly = false };
            e.ImportFromCatalogue(PcbCatalogue.Load(CatalogueFile).Find("322049")[0], null);
            Assert.That(e.Root.Switches![0].MoreSources![0].Note, Is.EqualTo("The catalogue writes the position row letter first: its E1 is our 1E."));
        }
    }
}
