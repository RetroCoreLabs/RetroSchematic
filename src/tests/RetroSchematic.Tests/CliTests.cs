//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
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
        private static readonly string Sheet2A50 = Path.Combine(TestContext.CurrentContext.TestDirectory, "sheets", "nord-10", "2A50-sync-modem-buffer-1050.rsc");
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
            Assert.That(output, Does.Contain("2A50-sync-modem-buffer-1050.rsc: format version "));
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
