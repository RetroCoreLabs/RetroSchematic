//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Globalization;
using System.IO;
using NUnit.Framework;
using RetroSchematic.Model;

namespace RetroSchematic.Tests
{
    /// <summary>
    /// The command-line tool, called through its <c>Main</c> with standard output and standard
    /// error caught: each command's exit code and what it prints or writes, and the wrong command
    /// lines it refuses with exit code 2.
    /// </summary>
    [TestFixture]
    public class CliTests
    {
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "1050-sync-modem-buffer.rsc");
        private string _out = "";

        [SetUp]
        public void SetUp()
        {
            _out = Path.Combine(TestContext.CurrentContext.WorkDirectory, "cli-" + TestContext.CurrentContext.Test.Name);
        }

        [TearDown]
        public void TearDown()
        {
            string dir = Path.GetDirectoryName(_out)!;
            string[] files = Directory.GetFiles(dir, Path.GetFileName(_out) + "*");
            for (int i = 0; i < files.Length; i++)
                File.Delete(files[i]);
        }

        // runs the tool and gives its exit code, standard output and standard error
        private static int Run(out string output, out string error, params string[] args)
        {
            TextWriter oldOut = Console.Out, oldError = Console.Error;
            StringWriter o = new(), e = new();
            Console.SetOut(o);
            Console.SetError(e);
            try
            {
                int code = RetroSchematic.Cli.Program.Main(args);
                output = o.ToString();
                error = e.ToString();
                return code;
            }
            finally
            {
                Console.SetOut(oldOut);
                Console.SetError(oldError);
            }
        }

        [Test]
        public void Settings_ListsEveryFixedNumber_WithItsDefault()
        {
            Assert.That(Run(out string output, out string error, "settings"), Is.EqualTo(0), error);
            Assert.That(output, Does.Contain("not there: every value is its default"));
            Assert.That(output, Does.Contain("pages.chipsPerPage = 16 chips (default 16)"));
            Assert.That(output, Does.Contain("layout.maxWiredPins = 6 pins (default 6)"));
            Assert.That(output, Does.Contain("wholeCard.longHop = 3000 drawing units (default 3000)"));
        }

        // new-card makes an empty card for a machine, add-pages draws a PDF's pages into it: the
        // start of a card whose drawing is a PDF of its own (the ND-500 cards)
        /// <summary>
        /// analyse-page on sheet 1 of the ND-500 sequencer card (324306): every column of chips comes out
        /// as one box per chip. The 32 places are a count by eye on the sheet, 2026-12-30.
        /// </summary>
        /// <remarks>
        /// The position codes written in the boxes are read right on 27 of the 32 (17 before the letter
        /// network letters-B, which was taught the hand of the ND-500 drawings and never saw this card)
        /// and the type notes at the foot of the columns on 11 of the 13 (the note network notes-A, which
        /// never saw this card either; none before it). The 27 codes and the 11 notes are held here, and
        /// so is that the two notes not read (4xF374 and 2xF374, both with a 4 drawn as an open hook run
        /// into the 7) give no type and not a wrong one. The types are a reading by eye of the notes on
        /// the sheet, 2026-12-31. The 74F158 has no chip file, so its chips carry the note's text and no
        /// catalogue chip.
        /// </remarks>
        [Test]
        public void AnalysePage_OnAnNd500Sheet_GivesOneChipBoxPerChipOfAColumn()
        {
            string card = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nd-500", "324306-5106-sequencer.rsc");
            Assert.That(Run(out string output, out string error, "analyse-page", card, "3"), Is.EqualTo(0), error);

            // left edge, top edge, height, and the code where the reader has it right ("" = not held)
            (int X, int Y, int H, string Code, string Type)[] want =
            {
                (331, 354, 261, "33A", "74F240"), (331, 614, 261, "33B", "74F240"), (331, 874, 260, "33C", "74F240"), (331, 1133, 260, "33D", "74F240"),
                (470, 1636, 261, "6B", "74F138"),
                (846, 352, 263, "", "74F240"), (846, 614, 261, "32B", "74F240"), (846, 874, 261, "32C", "74F240"), (846, 1134, 259, "32D", "74F240"),
                (1013, 2113, 119, "", "74F74"),
                (1479, 354, 262, "26A", "74F245"), (1479, 615, 261, "26B", "74F245"), (1477, 960, 261, "24A", "74F245"), (1477, 1220, 259, "24B", "74F245"),
                (1766, 355, 261, "27A", ""), (1766, 615, 261, "27B", ""), (1766, 875, 260, "27C", ""), (1766, 1134, 261, "27D", ""),
                (2023, 357, 262, "28A", "74S240"), (2023, 618, 258, "28B", "74S240"), (2023, 875, 262, "28C", "74S240"), (2023, 1136, 258, "28D", "74S240"),
                (2308, 992, 260, "", "74F374"),
                (2480, 1753, 132, "30C", ""), (2480, 1884, 133, "30D", ""), (2480, 2016, 131, "30C", ""), (2480, 2146, 132, "30D", ""),
                (2567, 360, 263, "30A", "74F245"), (2567, 622, 260, "30B", "74F245"), (2563, 995, 259, "", "74F244"),
                (2997, 365, 261, "", "74F158"), (2997, 625, 260, "27G", "74F158"),
            };
            string[] lines = output.Split('\n');
            Assert.That(lines[0], Does.StartWith("page\t"));
            bool[] met = new bool[want.Length];
            int chips = 0;
            int notesGiven = 0;
            int notesNotGiven = 0;
            for (int i = 0; i < lines.Length; i++)
            {
                string[] f = lines[i].TrimEnd('\r').Split('\t');
                if (f[0] == "type note")
                {
                    // one line per note looked for, with what became of it, so a note that was never
                    // found can be told from one that was found and dropped
                    Assert.That(f[6], Is.AnyOf("given", "no writing", "no reading", "score", "margin"), lines[i]);
                    if (f[6] == "given")
                        notesGiven++;
                    else
                        notesNotGiven++;
                    continue;
                }
                if (f[0] != "chip")
                    continue;
                chips++;
                int x = int.Parse(f[1], CultureInfo.InvariantCulture);
                int y = int.Parse(f[2], CultureInfo.InvariantCulture);
                int h = int.Parse(f[4], CultureInfo.InvariantCulture);
                int at = -1;
                for (int k = 0; k < want.Length && at < 0; k++)
                {
                    if (!met[k] && Math.Abs(want[k].X - x) <= 3 && Math.Abs(want[k].Y - y) <= 3 && Math.Abs(want[k].H - h) <= 4)
                        at = k;
                }
                Assert.That(at, Is.GreaterThanOrEqualTo(0), "a chip box where the sheet has no chip: " + lines[i]);
                met[at] = true;
                if (want[at].Code.Length > 0)
                    Assert.That(f[6], Is.EqualTo(want[at].Code), "the code of the chip at " + x + "," + y);
                Assert.That(f[8], Is.EqualTo(want[at].Type), "the type read from the note under the chip at " + x + "," + y);
                Assert.That(f[9], Is.EqualTo(want[at].Type == "74F158" ? string.Empty : want[at].Type), "the catalogue chip of the chip at " + x + "," + y);
            }
            Assert.That(chips, Is.EqualTo(want.Length));
            Assert.That(notesGiven, Is.GreaterThanOrEqualTo(11), "the 11 notes read are listed as given");
            Assert.That(notesNotGiven, Is.GreaterThanOrEqualTo(2), "the 2 notes not read are listed with the reason");
            Assert.That(output, Does.Contain("\nsmall word\t"), "the words read with the page made larger are listed too");

            Assert.That(Run(out _, out error, "analyse-page", card), Is.EqualTo(2));
            Assert.That(Run(out _, out error, "analyse-page", card, "3", "--scale", "9"), Is.EqualTo(2));
        }

        [Test]
        public void NewCard_ThenAddPages_MakesACardWithItsOriginalPages()
        {
            string dir = _out + "-dir";
            if (Directory.Exists(dir))
                Directory.Delete(dir, true);
            Directory.CreateDirectory(dir);
            try
            {
                string card = Path.Combine(dir, "324305-5105-cache-module.rsc");
                string pdf = Path.Combine(dir, "ND-324305-E1-EN.pdf");
                File.WriteAllBytes(pdf, BoardFileTests.TinyPdf(2));
                Assert.That(Run(out string output, out string error, "new-card", card, "5105", "nd-500", "CACHE MODULE", "--source", "ND-324305-E1-EN.pdf", "--note", "a note",
                    "--part", "324305", "ND-324305-E1-EN.pdf"), Is.EqualTo(0), error);
                Assert.That(output, Does.Contain("card 5105, ND-500"));
                Netlist n = NetlistReader.ReadFile(card);
                Assert.That((n.Sheet.Id, n.Sheet.Title, n.Sheet.Machine, n.Sheet.Bus), Is.EqualTo(("5105", "CACHE MODULE", "ND-500", (MachineBus?)MachineBus.Nd500)));
                Assert.That((n.Sheet.Source!.Document, n.Sheet.Note), Is.EqualTo(("ND-324305-E1-EN.pdf", "a note")));
                Assert.That((n.Board!.Number, n.Board.PartNumber, n.Board.Title, n.Board.NdSystem), Is.EqualTo(("5105", "324305", "CACHE MODULE", "ND-500")));
                Assert.That(n.Board.FactSources!["partNumber"].Document, Is.EqualTo("ND-324305-E1-EN.pdf"));
                Assert.That(n.Board.FactSources["ndSystem"].Confidence, Is.EqualTo(Confidence.Inferred), "the title block does not print the machine");

                // the file is there: refused, and left as it is
                Assert.That(Run(out _, out error, "new-card", card, "1", "nd-100", "other"), Is.EqualTo(1));
                Assert.That(error, Does.Contain("is there already"));
                Assert.That(NetlistReader.ReadFile(card).Sheet.Id, Is.EqualTo("5105"));
                Assert.That(Run(out _, out error, "new-card", Path.Combine(dir, "x.rsc"), "1", "vme", "t"), Is.EqualTo(2));
                Assert.That(error, Does.Contain("nord-10, nd-100, nd-500 or unknown"));

                Assert.That(Run(out output, out error, "add-pages", card, pdf, "2-2", "--note", "Scan by a test"), Is.EqualTo(0), error);
                Assert.That(output, Does.Contain("ND-324305-E1-EN-p-02.png"));
                n = NetlistReader.ReadFile(card);
                Assert.That(n.Sources!, Has.Count.EqualTo(1));
                Assert.That((n.Sources![0].Original!.File, n.Sources[0].Original!.PdfPage, n.Sources[0].Note), Is.EqualTo(("ND-324305-E1-EN.pdf", (int?)2, "Scan by a test")));
                Assert.That(File.Exists(Path.Combine(dir, "324305-5105-cache-module-files", "sources", "ND-324305-E1-EN-p-02.png")), Is.True);
                // a page the PDF does not have: exit 1, the card as it was
                Assert.That(Run(out _, out error, "add-pages", card, pdf, "3-4"), Is.EqualTo(1));
                Assert.That(error, Does.Contain("has 2 pages"));
                Assert.That(NetlistReader.ReadFile(card).Sources!, Has.Count.EqualTo(1));
                Assert.That(Run(out _, out _, "add-pages", card), Is.EqualTo(2));
            }
            finally
            {
                Directory.Delete(dir, true);
            }
        }

        [Test]
        public void Simulate_WritesJsonPerStep_AndAVcdFile()
        {
            string script = _out + ".sim";
            File.WriteAllText(script, "mode logic-only\nbus nord-10\nwatch IOXE_0\nset IOXE 1\nset BA = 0o103\nstable\nexpect BA = 0o103\nread BA\npulse IOXE 100 ns\n");
            Assert.That(Run(out string output, out string error, "simulate", Sheet2A50, script, _out + ".json", "--vcd", _out + ".vcd"), Is.EqualTo(0), error);
            Assert.That(output, Does.Contain("Wrote " + _out + ".json"));
            using System.Text.Json.JsonDocument doc = System.Text.Json.JsonDocument.Parse(File.ReadAllText(_out + ".json"));
            System.Text.Json.JsonElement root = doc.RootElement;
            Assert.That(root.GetProperty("mode").GetString(), Is.EqualTo("logic-only"));
            Assert.That(root.GetProperty("bus").GetString(), Is.EqualTo("NORD-10"));
            Assert.That(root.GetProperty("ok").GetBoolean(), Is.True);
            System.Text.Json.JsonElement steps = root.GetProperty("steps");
            Assert.That(steps.GetArrayLength(), Is.EqualTo(9));
            System.Text.Json.JsonElement read = steps[7];
            Assert.That(read.GetProperty("step").GetString(), Is.EqualTo("read BA"));
            Assert.That(read.GetProperty("value").GetProperty("value").GetInt64(), Is.EqualTo(0x43));
            Assert.That(File.ReadAllText(_out + ".vcd"), Does.Contain("$var wire 1 ! IOXE_0 $end"));
        }

        [Test]
        public void Simulate_AFailedExpect_GivesExit1_AndABusStepWithNoBusIsRefused()
        {
            string script = _out + ".sim";
            File.WriteAllText(script, "set P.11 1\nstable\nexpect IOXE_0 0\n");
            Assert.That(Run(out _, out string error, "simulate", Sheet2A50, script, _out + ".json"), Is.EqualTo(1));
            Assert.That(error, Does.Contain("FAILED: IOXE_0 is 1, expected 0"));
            File.WriteAllText(script, "set BD = 0x12\n");
            Assert.That(Run(out _, out string refused, "simulate", Sheet2A50, script, _out + ".json"), Is.EqualTo(1));
            Assert.That(refused, Does.Contain("no bus is named"));
            Assert.That(Run(out _, out _, "simulate", Sheet2A50, script, _out + ".json", "--mode", "fast"), Is.EqualTo(2));
        }

        [Test]
        public void Version_AndAWrongCommandLine()
        {
            Assert.That(Run(out string version, out _, "--version"), Is.EqualTo(0));
            Assert.That(version, Does.StartWith("retroschematic"));
            Assert.That(Run(out _, out string help), Is.EqualTo(2));
            Assert.That(help, Does.Contain("retroschematic stats <sheet.rsc>"));
            Assert.That(Run(out _, out _, "nonsense", Sheet2A50), Is.EqualTo(2));
        }

        [Test]
        public void Check_ReadsTheSheet_AndAFileThatIsNotASheetGivesOne()
        {
            int code = Run(out string output, out _, "check", Sheet2A50);
            Assert.That(output, Does.Contain("1050-sync-modem-buffer.rsc: format version "));
            Assert.That(output, Does.Contain("62 parts"));
            Assert.That(code, Is.EqualTo(0), output);
            string bad = _out + ".rsc";
            File.WriteAllText(bad, "{ not json");
            Assert.That(Run(out _, out string error, "check", bad), Is.EqualTo(1));
            Assert.That(error, Does.Contain("Invalid netlist"));
            Assert.That(Run(out string missingOut, out string missing, "check", _out + "-missing.rsc"), Is.EqualTo(1));
            Assert.That(missing, Does.Contain("-missing.rsc: cannot be read: "), "a file that cannot be read gives the reason");
            Assert.That(missingOut, Does.Not.Contain("OK"), "and no check report");
        }

        [Test]
        public void Stats_MeasuresTheDrawing()
        {
            Assert.That(Run(out string output, out _, "stats", Sheet2A50), Is.EqualTo(0));
            Assert.That(output, Does.Contain("grid steps in"));
            Assert.That(output, Does.Contain("crossings"));
        }

        [Test]
        public void Pages_MeasuresBothLayouts_AndRefusesABadLimit()
        {
            Assert.That(Run(out string output, out _, "pages", Sheet2A50, "--limit", "8"), Is.EqualTo(0));
            Assert.That(output.Length, Is.GreaterThan(0));
            // a limit that is not a number used to crash the tool; a missing one was ignored
            Assert.That(Run(out _, out string error, "pages", Sheet2A50, "--limit", "many"), Is.EqualTo(2));
            Assert.That(error, Does.Contain("--limit <n>"));
            Assert.That(Run(out _, out _, "pages", Sheet2A50, "--limit"), Is.EqualTo(2));
            Assert.That(Run(out _, out _, "pages", Sheet2A50, "--limit", "0"), Is.EqualTo(2));
            Assert.That(Run(out _, out _, "pages", Sheet2A50, "--other"), Is.EqualTo(2));
        }

        [Test]
        public void Render_WritesTheSvg_AndRefusesAnUnknownOption()
        {
            string svg = _out + ".svg";
            Assert.That(Run(out string output, out _, "render", Sheet2A50, svg, "modern", "--no-buses"), Is.EqualTo(0));
            Assert.That(output, Does.StartWith("Wrote " + svg));
            Assert.That(File.ReadAllText(svg), Does.StartWith("<svg"));
            Assert.That(Run(out _, out string error, "render", Sheet2A50, svg, "--bogus"), Is.EqualTo(2));
            Assert.That(error, Does.Contain("--page <id>|all"));
            Assert.That(Run(out _, out _, "render", Sheet2A50, svg, "--theme", "no-such-theme"), Is.EqualTo(2));
            Assert.That(Run(out _, out _, "render", Sheet2A50, svg, "--page", "no-such-page"), Is.EqualTo(2));
        }

        [Test]
        public void Render_AllOnACardWithoutPages_WritesTheNameAsGiven()
        {
            // a version 2 card: a sheet with no pages list
            string sheet = _out + ".rsc";
            File.WriteAllText(sheet, NetlistReader.Write(Render.SheetEditor.NewSheet("T1", "test", MachineBus.Nord10)));
            Assert.That(NetlistReader.ReadFile(sheet).Pages, Is.Null, "the test needs a card without pages");
            string svg = _out + "-out.svg";
            Assert.That(Run(out string output, out _, "render", sheet, svg, "--page", "all"), Is.EqualTo(0), output);
            Assert.That(output, Does.StartWith("Wrote " + svg + Environment.NewLine));
            Assert.That(File.Exists(svg), Is.True);
            Assert.That(File.Exists(_out + "-out-.svg"), Is.False);
        }

        [Test]
        public void ToPages_AndPack_WriteTheirFiles()
        {
            string sheet = _out + ".rsc";
            File.WriteAllText(sheet, NetlistReader.Write(Render.SheetEditor.NewSheet("T1", "test", MachineBus.Nord10)));
            string paged = _out + "-paged.rsc";
            Assert.That(Run(out string output, out _, "to-pages", sheet, paged), Is.EqualTo(0));
            Assert.That(output, Does.Contain("format version 3, one page"));
            Assert.That(NetlistReader.ReadFile(paged).FormatVersion, Is.EqualTo(3));
            Assert.That(Run(out output, out _, "to-pages", paged), Is.EqualTo(0));
            Assert.That(output, Does.Contain("has pages already"));

            string packed = _out + "-packed.rsx";
            Assert.That(Run(out output, out _, "pack", sheet, packed), Is.EqualTo(0));
            Assert.That(output, Does.StartWith("Wrote " + packed));
            Assert.That(NetlistReader.ReadFile(packed).Sheet.Id, Is.EqualTo("T1"));
            Assert.That(Run(out _, out _, "pack", sheet), Is.EqualTo(2));
        }

        [Test]
        public void ImportBoard_FindsByPartNumber_AndRefusesAnAmbiguousCardNumber()
        {
            string sheet = _out + ".rsc";
            File.WriteAllText(sheet, NetlistReader.Write(Render.SheetEditor.NewSheet("T1", "test", MachineBus.Nord10)));
            string catalogue = _out + "-pcb.json";
            File.WriteAllText(catalogue, McpBoardImportTests.TwoBoards);
            Assert.That(Run(out _, out string error, "import-board", sheet, catalogue, "1050"), Is.EqualTo(1));
            Assert.That(error, Does.Contain("matches 2 boards"));
            Assert.That(Run(out string output, out _, "import-board", sheet, catalogue, "322049"), Is.EqualTo(0), output);
            Assert.That(NetlistReader.ReadFile(sheet).Board!.PartNumber, Is.EqualTo("322049"));
            Assert.That(Run(out _, out _, "import-board", sheet, _out + "-missing.json"), Is.EqualTo(1));
        }

        [Test]
        public void Readings_CheckTheFolder_AndAWrongCommandLine()
        {
            string folder = Path.Combine(TestContext.CurrentContext.TestDirectory, "docs", "3207-readings");
            int code = Run(out string output, out _, "readings", "check", folder);
            // the readings folder is kept clean, so the check must pass; the old check took its
            // answer from the output and so could not fail
            Assert.That(code, Is.EqualTo(0), output);
            Assert.That(output, Does.Not.Contain("PROBLEM").And.Contain("0 problem(s)"));
            Assert.That(Run(out _, out _, "readings", "other", folder), Is.EqualTo(2));
            Assert.That(Run(out _, out _, "readings", "sheet", folder), Is.EqualTo(2));
        }
    }
}
