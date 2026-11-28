//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System.IO;
using ModelContextProtocol;
using NUnit.Framework;
using RetroSchematic.Mcp;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The MCP tool import_board_from_catalogue: found by part number, refused for a card number
    /// two boards share, for no key at all, and for a catalogue that cannot be read.
    /// </summary>
    [TestFixture]
    public class McpBoardImportTests
    {
        /// <summary>
        /// Two boards in the shape of pcb.json that share card number 1050, with no photos.
        /// </summary>
        internal const string TwoBoards = """
        { "pcbs": [
          { "number": "1050", "partNumber": "322049", "title": "Synchronous Modem Buffer", "ndSystem": "10", "specifications": { "size": "156 x 149 mm", "layers": 2 }, "images": [], "folder": "322049" },
          { "number": "1050", "partNumber": "322999", "title": "Another board", "ndSystem": "500", "specifications": { "size": "", "layers": 4 }, "images": [], "folder": "322999" }
        ] }
        """;

        private string _out = "";

        [SetUp]
        public void SetUp()
        {
            _out = Path.Combine(TestContext.CurrentContext.WorkDirectory, "mcp-board-" + TestContext.CurrentContext.Test.Name);
        }

        [TearDown]
        public void TearDown()
        {
            string dir = Path.GetDirectoryName(_out)!;
            string[] files = Directory.GetFiles(dir, Path.GetFileName(_out) + "*");
            for (int i = 0; i < files.Length; i++)
                File.Delete(files[i]);
        }

        [Test]
        public void Import_ByPartNumber_FillsTheBoard_AndRefusesWhatItCannotPick()
        {
            string catalogue = _out + "-pcb.json";
            File.WriteAllText(catalogue, TwoBoards);
            SheetTools t = new(TestContext.CurrentContext.TestDirectory);
            t.NewSheet("T1", "test", "nord-10");

            // the new sheet has no part or card number of its own
            Assert.That(Assert.Throws<McpException>(() => t.ImportBoardFromCatalogue(catalogue))!.Message, Does.Contain("no part or card number"));
            Assert.That(Assert.Throws<McpException>(() => t.ImportBoardFromCatalogue(catalogue, "1050"))!.Message, Does.Contain("is used by 2 boards"));
            Assert.That(Assert.Throws<McpException>(() => t.ImportBoardFromCatalogue(catalogue, "777777"))!.Message, Does.StartWith("No board 777777"));
            Assert.Throws<McpException>(() => t.ImportBoardFromCatalogue(_out + "-missing.json", "322049"));

            t.ImportBoardFromCatalogue(catalogue, "322049");
            Assert.That(t.Editor!.Root.Board!.PartNumber, Is.EqualTo("322049"));
            Assert.That(t.Editor.Root.Board.Title, Is.EqualTo("Synchronous Modem Buffer"));
            t.Undo();
            Assert.That(t.Editor.Root.Board, Is.Null);
        }
    }
}
