//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using RetroSchematic.Model;
using RetroSchematic.Recognition;
using RetroSchematic.Render;

namespace RetroSchematic.Cli
{
    /// <summary>
    /// retroschematic: check and render netlist files.
    /// </summary>
    public static class Program
    {
        private const string Help =
            "retroschematic --version                                  show the build: version, commit, branch, build date and time\n" +
            "retroschematic settings                                   list the fixed numbers (settings.json beside the window's settings)\n" +
            "retroschematic check <sheet.rsc>                          check a netlist file\n" +
            "retroschematic stats <sheet.rsc>                          measure the drawing: wire length, pieces and crossings\n" +
            "retroschematic pack <sheet.rsc> <sheet.rsx>                save as one zipped file with every source page and photo inside\n" +
            "retroschematic new-card <out.rsc> <id> <nord-10|nd-100|nd-500|unknown> <title> [--source <text>] [--note <text>] [--part <part number> <document>]\n" +
            "    make a new, empty card file for that machine (id: the card number, such as 5106); refused when the file is there;\n" +
            "    --source: where the drawing comes from (the document's name); --note: a note on the card\n" +
            "retroschematic add-pages <sheet> <drawing.pdf> [first-last] [--note <text>]   add pages of a scanned drawing as original pages:\n" +
            "    each PDF page (all, or first-last, 1 = first) is drawn to a PNG at 300 dpi into <sheet>-files/sources/ and listed\n" +
            "    in the card with the PDF's name and page; the PDF is not stored; a page the card has already is left as it is\n" +
            "retroschematic import-board <sheet> <pcb.json> [number] [--links] [--skip-missing] fill the board info from the ND PCB catalogue (part or card number;\n" +
            "    default the sheet's own) and save the sheet; the photos are copied in;\n" +
            "    --links: the photos are written as web links in the card section instead (a card without our drawing);\n" +
            "    --skip-missing: a catalogue photo not on disk is left out and named, instead of stopping the import\n" +
            "retroschematic card <sheet> <facts.json>                 write the card library facts (a JSON object with card and io\n" +
            "    sections, docs/CARD-LIBRARY.md) into the sheet and save it\n" +
            "retroschematic measure-photo <sheet> [photo] [--save]       measure a board photo's scale along and across the board\n" +
            "    from its own holes (photo: 1 = first, default every photo with saved corners); --save stores it\n" +
            "    as photos[].scale (docs/FORMAT.md) and saves the sheet\n" +
            "retroschematic read-texts <sheet> <source> <texts.json>  add the pin numbers and position codes two readers read on a page, and\n" +
            "    store the code and chip type read at each chip and gate box (the file's chips list; a type must be in the catalogue)\n" +
            "retroschematic pin-owners <sheet> <source> <chips.json>  store on every pin number box which chip it stands at\n" +
            "retroschematic pin-checks <sheet>                       ask about pin numbers that differ from the same place on the other chips of\n" +
            "    their type, or whose role does not fit where they stand; never changes a number; saves the sheet\n" +
            "retroschematic analyse-page <sheet> <source> [--scale <n>]  print what the page analyser finds on one original page (source:\n" +
            "    its number, 1 = first): a head line, one line per symbol found (kind, box in the page's pixels, score, position\n" +
            "    code, type), one per word read and one per word read with the page made larger (small word), tabs between\n" +
            "    the fields; nothing is stored\n" +
            "retroschematic premark-boxes <sheet>                     run the chip finder on every original page and store the\n" +
            "    chip and gate boxes of each kind the page has none of yet, as not checked; boxes already there and\n" +
            "    their verdicts are kept (docs/CARD-LIBRARY.md, \"Checking the chip boxes\")\n" +
            "retroschematic place-checked <sheet>                     make a part for every chip position whose checked boxes on the\n" +
            "    original pages agree on one chip type the catalogue has, and tie the boxes to it; no wire is made;\n" +
            "    positions it cannot place are listed with the reason (docs/CARD-LIBRARY.md, \"From checked boxes to chips\")\n" +
            "retroschematic read-wires <sheet> [source] [--ends <out.tsv>] [--crops <out.bin>] [--pin-net <net.onnx>] [--digits]  find the wires on the card's original pages (all, or one;\n" +
            "    1 = first) and settle the chip pin at each wire end from the number written beside it; prints what was found\n" +
            "    and the pins each wire joins; changes nothing in the sheet. --ends writes one line per wire end (tabs between\n" +
            "    the fields) for looking at the readings and for training (docs/CARD-LIBRARY.md, \"Reading the wires\");\n" +
            "    --crops writes the picture of the pin-number place at each of those ends (64 by 48 grey values each, in the order of the lines)\n" +
            "    the numbers are read by the pin-number network of the models folder (models/pins-A.onnx, trained by\n" +
            "    tools/recognition/scripts/pinnum.py); --pin-net reads them with another such network, for measuring it;\n" +
            "    --digits reads them digit by digit with no network, the way of the program before 2026-12-26\n" +
            "retroschematic render <sheet.rsc> <out.svg> [nd|modern] [--theme <name>] [--no-buses] [--names slash|tilde|subscript]\n" +
            "    [--page <id>|all] [--split] [--as-original]\n" +
            "    draw it as SVG (default: nd symbols, the Light theme, buses drawn, /NAME for active low; a card with\n" +
            "    pages: the first page in the card's own page layout; all writes out-<page>.svg for every page)\n" +
            "retroschematic to-pages <sheet> [out]                     turn a version 1 or 2 file into format version 3 with one page\n" +
            "    holding every part (written back to the same file unless out is given; .rsc or .rsx)\n" +
            "retroschematic pages <sheet> [--limit n]                  list the drawn pages and measure both page layouts: pages,\n" +
            "    wire length, crossings, labels and off-page markers\n" +
            "retroschematic export <sheet> --kicad <out.net>            KiCad 9: the netlist (out.net) and a schematic beside it\n" +
            "    (out.kicad_sch); every block flattened; an OPEN connection stops it and is listed\n" +
            "retroschematic export <sheet> --logisim <out.circ>         Logisim-evolution 3.8: TTL parts from its TTL library, every\n" +
            "    other part a subcircuit built from its chip file (gates, flip-flops), or empty and named with\n" +
            "    the reason when it cannot be built; an OPEN connection stops it and is listed\n" +
            "retroschematic export <sheet> --verilog <out.v> [script] [--synthesis]   Verilog: a module per chip type from the chip files' behaviour,\n" +
            "    run as the simulator runs it (0, 1, x, z); with a simulator script also out_tb.v, a test bench\n" +
            "    with the script's pin changes, times and checks (iverilog -g2012 out.v out_tb.v); --synthesis writes\n" +
            "    the form for an FPGA tool instead: two values, no delays, clocked registers, buses as multiplexers\n" +
            "retroschematic simulate <sheet> <script> <out.json> [--vcd <out.vcd>] [--mode delays|logic-only]\n" +
            "    run a simulator script (docs/MCP-COVERAGE.md, sim_run_script) on the sheet; writes every step with its time\n" +
            "    and what it did as JSON, and the watched signals as a VCD file; exit 1 when an expect step fails\n" +
            "retroschematic review-progress <src> [--all]               how far the box review has come (src: the repository's src folder)\n" +
            "    and the next card to check (docs/manual-verify.md)\n" +
            "retroschematic review-finish <src> [steps] [--person-only] export every checked box of every card as training pages (the held-out\n" +
            "    pages apart) and start a training round in the background (default 2000 steps; 0 = export only);\n" +
            "    --person-only leaves out the boxes marked as checked by someone other than a person (an AI session)\n" +
            "retroschematic review-status <src> [round]                how a training round is going, and its old and new numbers when done\n" +
            "retroschematic card-index <sheets> <out.txt>             list every card under the sheets folder with its machine, number,\n" +
            "    title, pages, parts, scans, chip boxes and wired signals as one text file (one card per line, tabs between the fields); the web page reads it\n" +
            "    to fill its card picker; a card file that cannot be read is named and the command ends with exit 1\n" +
            "retroschematic readings check <folder>                   check a card's reading files (pNN.txt; docs/3207-readings/README.md)\n" +
            "retroschematic readings sheet <folder> <sheet>            check them and write every read block into the sheet (saved,\n" +
            "    file stamp raised); the same as tools/card-readings.py check / sheet\n";

        // The folder settings.json is read from: the data root's Settings folder when the file is there or no older
        // copy exists, else the roaming folder older versions used. The command-line tool only reads, so it copies
        // nothing; the window program does the copy at its start.
        private static string SettingsFolder()
        {
            RetroFrame.Storage.AppFolders folders = RetroFrame.Storage.AppFolders.For("RetroSchematic");
            if (File.Exists(Path.Combine(folders.Settings, "settings.json")) || folders.Old == null
                || !File.Exists(Path.Combine(folders.Old, "settings.json")))
                return folders.Settings;
            return folders.Old;
        }

        // new-card <out.rsc> <id> <machine> <title> [--source text] [--note text]: step 3 of docs/IMPORT-WORKFLOW.md,
        // "Make the card". The same empty card as File > New sheet in the window, with the machine's own name in it.
        private static int NewCard(string[] args)
        {
            if (args.Length < 5)
            {
                Console.Error.Write(Help);
                return 2;
            }
            string path = args[1];
            if (File.Exists(path))
            {
                Console.Error.WriteLine($"{path} is there already; nothing was written.");
                return 1;
            }
            MachineBus bus = MachineBus.Unknown;
            if (args[3] != "unknown" && !SimBus.TryParseBus(args[3], out bus))
            {
                Console.Error.WriteLine($"The machine is nord-10, nd-100, nd-500 or unknown, not {args[3]}.");
                return 2;
            }
            string? source = null, note = null, part = null, partFrom = null;
            for (int a = 5; a < args.Length; a++)
            {
                if (args[a] == "--source" && a + 1 < args.Length)
                    source = args[++a];
                else if (args[a] == "--note" && a + 1 < args.Length)
                    note = args[++a];
                else if (args[a] == "--part" && a + 2 < args.Length)
                {
                    part = args[++a];
                    partFrom = args[++a];
                }
                else
                {
                    Console.Error.Write(Help);
                    return 2;
                }
            }
            Netlist card = SheetEditor.NewSheet(args[2], args[4], bus);
            if (bus != MachineBus.Unknown)
                card.Sheet.Machine = SheetSession.BusText(bus);
            // a card made here is for a scanned drawing, so the editor's own "drawn in the editor" texts do not fit
            card.Sheet.Source = new SourceReference { Document = source ?? "not named yet" };
            card.Sheet.Note = note;
            if (part != null)
            {
                // a board the ND PCB catalogue lacks gets its number, part number and title by hand
                // (docs/CARD-LIBRARY.md, step 2), each with the document they were read in
                DescriptionSource read = new() { Kind = SourceKind.Drawing, Document = partFrom, Place = "title block", Confidence = Confidence.Read };
                card.Board = new BoardSection
                {
                    Number = args[2],
                    PartNumber = part,
                    Title = args[4],
                    FactSources = new Dictionary<string, DescriptionSource>(StringComparer.Ordinal)
                    {
                        ["number"] = read,
                        ["partNumber"] = read,
                        ["title"] = read,
                    },
                };
                if (bus != MachineBus.Unknown)
                {
                    card.Board.NdSystem = SheetSession.BusText(bus);
                    card.Board.FactSources["ndSystem"] = new DescriptionSource { Kind = SourceKind.Inferred, Note = "the machine the card file was made for", Confidence = Confidence.Inferred };
                }
            }
            string? folder = Path.GetDirectoryName(Path.GetFullPath(path));
            if (folder != null)
                Directory.CreateDirectory(folder);
            SheetEditor maker = new(card, null) { ReadOnly = false };
            maker.Save(path);
            Console.WriteLine($"Wrote {path}: card {args[2]}, {SheetSession.BusText(bus)}.");
            return 0;
        }

        // add-pages <sheet> <drawing.pdf> [first-last] [--note text]: steps 1 and 2 of docs/IMPORT-WORKFLOW.md,
        // "Pick the pages" and "Turn and render" (SheetEditor.AddPdfPages). The pages are stored as they lie in the PDF.
        private static int AddPages(string[] args, Netlist netlist)
        {
            if (args.Length < 3)
            {
                Console.Error.Write(Help);
                return 2;
            }
            int first = 0, last = 0;
            string? note = null;
            for (int a = 3; a < args.Length; a++)
            {
                if (args[a] == "--note" && a + 1 < args.Length)
                {
                    note = args[++a];
                    continue;
                }
                int dash = args[a].IndexOf('-', StringComparison.Ordinal);
                bool ok = dash < 0
                    ? int.TryParse(args[a], System.Globalization.NumberStyles.None, System.Globalization.CultureInfo.InvariantCulture, out first)
                    : int.TryParse(args[a].AsSpan(0, dash), System.Globalization.NumberStyles.None, System.Globalization.CultureInfo.InvariantCulture, out first)
                        && int.TryParse(args[a].AsSpan(dash + 1), System.Globalization.NumberStyles.None, System.Globalization.CultureInfo.InvariantCulture, out last);
                if (dash < 0)
                    last = first;
                if (!ok || first < 1 || last < first)
                {
                    Console.Error.WriteLine($"The pages are one number or first-last (1 = first), not {args[a]}.");
                    return 2;
                }
            }
            SheetEditor adder = new(netlist, null) { Files = SheetAttachments.Load(args[1]), ReadOnly = false };
            Console.Write(adder.AddPdfPages(args[2], args[1], first, last, note));
            if (adder.Modified)
            {
                adder.Save(args[1]);
                Console.WriteLine($"Wrote {args[1]}");
            }
            return 0;
        }

        // card-index <sheets> <out.txt>: every card under the folder as one line of text (CardIndex in the Model).
        // A card that cannot be read would be missing from the web page's picker without anybody seeing it, so it
        // is an error here: each one is named and nothing is written.
        private static int WriteCardIndex(string[] args)
        {
            if (args.Length != 3)
            {
                Console.Error.Write(Help);
                return 2;
            }

            if (!Directory.Exists(args[1]))
            {
                Console.Error.WriteLine($"{args[1]}: there is no such folder");
                return 1;
            }

            List<string> problems = new();
            List<CardEntry> cards = CardLibrary.Scan(args[1], problems);
            if (problems.Count > 0)
            {
                for (int i = 0; i < problems.Count; i++)
                    Console.Error.WriteLine(problems[i]);
                Console.Error.WriteLine($"{problems.Count} card file(s) cannot be read: no index written");
                return 1;
            }

            try
            {
                File.WriteAllText(args[2], CardIndex.Write(cards, args[1]));
            }
            catch (Exception e) when (e is IOException or UnauthorizedAccessException)
            {
                Console.Error.WriteLine($"{args[2]}: cannot be written: {e.Message}");
                return 1;
            }

            Console.WriteLine($"{cards.Count} cards -> {args[2]}");
            return 0;
        }

        /// <summary>
        /// Entry point.
        /// </summary>
        /// <param name="args">
        /// The command (check, stats, pack, import-board, render, to-pages, pages, card-index or readings) and its
        /// file names and options.
        /// </param>
        /// <returns>
        /// 0 when the command worked, 1 when the sheet file is not valid, cannot be read or written,
        /// or the change is refused, 2 for a wrong command line.
        /// </returns>
        public static int Main(string[] args)
        {
            // the build stamp from Directory.Build.props (see RetroSchematic.Model/BuildIdentity.cs)
            if (args.Length == 1 && (args[0] == "--version" || args[0] == "version"))
            {
                Console.WriteLine(BuildIdentity.Describe("retroschematic"));
                return 0;
            }

            // the fixed numbers (page split, wire limits) from the settings file the window and
            // the MCP server read too; a broken file is said, and the defaults are used
            // read from where the window keeps it (UI style guide section 17: the Settings folder of the data root),
            // or from the old roaming folder while the window has not copied it over yet; a test chose its own folder
            ToolSettings.DirectoryOverride ??= SettingsFolder();
            string? settingsProblem = ToolSettings.LoadDefaultFile();
            if (settingsProblem != null)
                Console.Error.WriteLine(settingsProblem);
            if (args.Length == 1 && args[0] == "settings")
            {
                Console.WriteLine("Settings file: " + ToolSettings.DefaultFile + (File.Exists(ToolSettings.DefaultFile) ? "" : " (not there: every value is its default)"));
                for (int i = 0; i < ToolSettings.All.Count; i++)
                {
                    ToolSetting s = ToolSettings.All[i];
                    Console.WriteLine(string.Create(System.Globalization.CultureInfo.InvariantCulture,
                        $"{s.Key} = {ToolSettings.Current.Get(s.Key)} {s.Unit} (default {s.Default}): {s.Reason}"));
                }
                for (int i = 0; i < ToolSettings.Texts.Count; i++)
                {
                    ToolTextSetting s = ToolSettings.Texts[i];
                    Console.WriteLine(s.Key + " = " + ToolSettings.Current.GetText(s.Key) + " (default " + s.Default + "): " + s.Reason);
                }
                return 0;
            }

            if (args.Length < 2)
            {
                Console.Error.Write(Help);
                return 2;
            }

            // reading files are not a sheet: handled before a sheet is read
            if (args[0] == "readings")
                return Readings(args);

            // a new card has no file to read yet
            if (args[0] == "new-card")
                return NewCard(args);

            // the card index is made from the whole library folder, not one sheet
            if (args[0] == "card-index")
                return WriteCardIndex(args);

            // the box review works on the whole library, not one sheet
            if (args[0] == "review-progress" || args[0] == "review-finish" || args[0] == "review-status")
                return Review(args);

            Netlist netlist;
            try
            {
                netlist = NetlistReader.ReadFile(args[1]);
            }
            catch (Exception e) when (e is IOException or UnauthorizedAccessException)
            {
                // nothing was read, so nothing was checked: an error with the reason, not a
                // "not valid" report (owner, 2026-11-29)
                Console.Error.WriteLine($"{args[1]}: cannot be read: {e.Message}");
                return 1;
            }
            catch (NetlistException e)
            {
                Console.Error.WriteLine($"{args[1]}: {e.Message}");
                return 1;
            }

            try
            {
                switch (args[0])
                {
                    case "export":
                        return Export(args, netlist);

                    case "simulate":
                        return Simulate(args, netlist);

                    case "check":
                        {
                            Console.WriteLine($"{args[1]}: format version {netlist.FormatVersion}, {netlist.Parts.Count} parts, {netlist.Gates.Count} gates, {netlist.Nets.Count} nets - OK");
                            // and the catalogue checks on every level: the same as the MCP tool check_sheet
                            string? cat = ChipCatalog.FindForSheet(args[1]);
                            SheetCheckResult result = SheetCheck.Run(netlist, cat == null ? null : new ChipCatalog(cat));
                            Console.Write(SheetCheck.Report(result));
                            return result.Ok ? 0 : 1;
                        }

                    case "stats":
                        {
                            string? cat = ChipCatalog.FindForSheet(args[1]);
                            SchematicDrawing measured = SheetLayout.Build(netlist, SymbolStyle.NorskData, new LayoutOptions { Catalog = cat == null ? null : new ChipCatalog(cat) });
                            WireStats st = WireStats.Measure(measured);
                            Console.WriteLine($"{args[1]}: wire length {st.Length / WireRouter.Step:0} grid steps in {st.Pieces} pieces, {st.Crossings} crossings");
                            return 0;
                        }

                    case "card":
                        {
                            if (args.Length < 3)
                            {
                                Console.Error.Write(Help);
                                return 2;
                            }
                            // the card library facts (docs/CARD-LIBRARY.md) from a JSON file with a
                            // card and an io section, written into the sheet and saved
                            CardFactsFile facts = NetlistReader.FromJson<CardFactsFile>(File.ReadAllText(args[2]));
                            SheetEditor cardEditor = new(netlist, null) { Files = SheetAttachments.Load(args[1]), ReadOnly = false };
                            Console.WriteLine(cardEditor.SetCardFacts(facts));
                            cardEditor.Save(args[1]);
                            Console.WriteLine($"Wrote {args[1]}");
                            return 0;
                        }

                    case "pin-owners":
                        return ApplyPinOwners(args, netlist);
                    case "pin-checks":
                        return PinChecks(args, netlist);
                    case "read-texts":
                        return ReadTextBoxes(args, netlist);
                    case "premark-boxes":
                        return PremarkBoxes(args[1], netlist);
                    case "analyse-page":
                        return AnalysePage(args, netlist);
                    case "place-checked":
                        return PlaceChecked(args[1], netlist);
                    case "read-wires":
                        return ReadWires(args, netlist);

                    case "measure-photo":
                        return MeasurePhoto(args, netlist);

                    case "pack":
                        {
                            if (args.Length < 3)
                            {
                                Console.Error.Write(Help);
                                return 2;
                            }
                            // the same save as the window's Save As: a .rsx stores the linked files
                            // inside the zip, a PDF source as the PNG of its page at 300 dpi
                            SheetEditor packer = new(netlist, null) { Files = SheetAttachments.Load(args[1]) };
                            packer.Save(args[2]);
                            Console.WriteLine($"Wrote {args[2]}");
                            return 0;
                        }

                    case "add-pages":
                        return AddPages(args, netlist);
                    case "import-board":
                        {
                            if (args.Length < 3)
                            {
                                Console.Error.Write(Help);
                                return 2;
                            }
                            // the same import as File > Import board info from the ND PCB
                            // catalogue... in the window, saved back into the same sheet file
                            PcbCatalogue catalogue = PcbCatalogue.Load(args[2]);
                            bool linkOnly = false, skipMissing = false;
                            string? given = null;
                            for (int a = 3; a < args.Length; a++)
                            {
                                if (args[a] == "--links")
                                    linkOnly = true;
                                else if (args[a] == "--skip-missing")
                                    skipMissing = true;
                                else
                                    given = args[a];
                            }
                            string key = given ?? netlist.Board?.PartNumber ?? netlist.Board?.Number ?? "";
                            System.Collections.Generic.List<CatalogueEntry> found = catalogue.Find(key);
                            if (found.Count != 1)
                            {
                                Console.Error.WriteLine(found.Count == 0 ? $"No board \"{key}\" in the catalogue." : $"\"{key}\" matches {found.Count} boards; give the part number.");
                                return 1;
                            }
                            SheetEditor importer = new(netlist, null) { Files = SheetAttachments.Load(args[1]), ReadOnly = false };
                            Console.Write(importer.ImportFromCatalogue(found[0], args[1], !linkOnly, skipMissing));
                            importer.Save(args[1]);
                            Console.WriteLine($"Wrote {args[1]}");
                            return 0;
                        }

                    case "to-pages":
                        {
                            // the same change as the MCP tool convert_to_pages: one page with every part
                            string target = args.Length > 2 ? args[2] : args[1];
                            bool changed = CardPages.ToVersion3(netlist);
                            SheetEditor converter = new(netlist, null) { Files = SheetAttachments.Load(args[1]) };
                            converter.Save(target);
                            Console.WriteLine(changed ? $"Wrote {target}: format version 3, one page." : $"{args[1]} has pages already; wrote {target} unchanged.");
                            return 0;
                        }

                    case "pages":
                        {
                            int limit = PageSet.ChipLimitFor(netlist);
                            for (int a = 2; a < args.Length; a++)
                            {
                                // --limit needs a whole number above 0; anything else is a wrong command line
                                if (args[a] != "--limit" || a + 1 >= args.Length
                                    || !int.TryParse(args[a + 1], System.Globalization.NumberStyles.None, System.Globalization.CultureInfo.InvariantCulture, out limit)
                                    || limit < 1)
                                {
                                    Console.Error.WriteLine($"Unknown or wrong option \"{args[a]}\": use --limit <n>, n at least 1.");
                                    return 2;
                                }
                                a++;
                            }
                            // a file without pages is measured as if converted (nothing is written)
                            string? cat = ChipCatalog.FindForSheet(args[1]);
                            ChipCatalog? chips = cat == null ? null : new ChipCatalog(cat);
                            Console.Write(PageStats.ReportBoth(netlist, chips, limit));
                            return 0;
                        }

                    case "render":
                        if (args.Length < 3)
                        {
                            Console.Error.Write(Help);
                            return 2;
                        }
                        SymbolStyle style = SymbolStyle.NorskData;
                        SchematicTheme theme = SchematicTheme.Default;
                        bool buses = true;
                        SignalNameStyle names = SignalNames.Default;
                        string? pageId = null;
                        PageLayoutMode? mode = null;
                        for (int a = 3; a < args.Length; a++)
                        {
                            if (args[a] == "--page" && a + 1 < args.Length)
                                pageId = args[++a];
                            else if (args[a] == "--split")
                                mode = PageLayoutMode.Split;
                            else if (args[a] == "--as-original")
                                mode = PageLayoutMode.AsOriginal;
                            else if (args[a] == "--theme" && a + 1 < args.Length)
                            {
                                SchematicTheme? t = SchematicTheme.Find(args[++a]);
                                if (t == null)
                                {
                                    Console.Error.WriteLine($"Unknown theme \"{args[a]}\": use one of {ThemeNames()}.");
                                    return 2;
                                }
                                theme = t;
                            }
                            else if (args[a] == "--names" && a + 1 < args.Length)
                            {
                                if (!SignalNames.TryParseStyle(args[++a], out names))
                                {
                                    Console.Error.WriteLine($"Unknown name style \"{args[a]}\": use slash, tilde or subscript.");
                                    return 2;
                                }
                            }
                            else if (args[a] == "--no-buses")
                                buses = false;
                            else if (args[a] == "modern")
                                style = SymbolStyle.Modern;
                            else if (args[a] != "nd")
                            {
                                Console.Error.WriteLine($"Unknown option \"{args[a]}\": use nd, modern, --theme <name>, --no-buses, --names <style>, --page <id>|all, --split or --as-original.");
                                return 2;
                            }
                        }
                        // drawn with the chip catalogue found above the sheet, else beside this program, exactly as the
                        // window draws it (a chip without gates then shows every pin); SheetRender is shared with
                        // the MCP tool export_svg
                        string? catalog = ChipCatalog.FindForSheet(args[1]);
                        SvgRequest request = new() { Style = style, Theme = theme, ShowBuses = buses, NameStyle = names, Page = pageId, Mode = mode };
                        System.Collections.Generic.List<SvgPage> pages;
                        try
                        {
                            pages = SheetRender.Svg(netlist, catalog == null ? null : new ChipCatalog(catalog), request);
                        }
                        catch (ArgumentException e)
                        {
                            Console.Error.WriteLine(e.Message);
                            return 2;
                        }
                        for (int pg = 0; pg < pages.Count; pg++)
                        {
                            // "all": one file per drawn page, named after the page; a card without
                            // pages has one drawn page with no id, written to the name as given
                            string outPath = pageId == "all" && pages[pg].Id.Length > 0
                                ? Path.Combine(Path.GetDirectoryName(Path.GetFullPath(args[2]))!, Path.GetFileNameWithoutExtension(args[2]) + "-" + pages[pg].Id + ".svg")
                                : args[2];
                            File.WriteAllText(outPath, pages[pg].Svg);
                            Console.WriteLine($"Wrote {outPath}");
                            for (int i = 0; i < pages[pg].Rerouted.Count; i++)
                                Console.WriteLine("Wire routed afresh: " + pages[pg].Rerouted[i]);
                            for (int i = 0; i < pages[pg].BusProblems.Count; i++)
                                Console.WriteLine("Bus: " + pages[pg].BusProblems[i]);
                        }
                        return 0;

                    default:
                        Console.Error.Write(Help);
                        return 2;
                }
            }
            catch (NetlistException e)
            {
                Console.Error.WriteLine($"{args[1]}: {e.Message}");
                return 1;
            }
            catch (Exception e) when (e is IOException or UnauthorizedAccessException or SheetEditException)
            {
                // a file that cannot be read or written, or a save or import the editor refuses
                Console.Error.WriteLine(e.Message);
                return 1;
            }
        }

        /// <summary>
        /// The box review commands: review-progress, review-finish and review-status
        /// (docs/manual-verify.md).
        /// </summary>
        /// <param name="args">
        /// The command, the repository's src folder, and its options.
        /// </param>
        /// <returns>
        /// 0 when it worked, 1 when it failed, 2 for a wrong command line.
        /// </returns>
        private static int Review(string[] args)
        {
            ReviewTraining t = new(args[1]);
            if (!Directory.Exists(t.LibraryFolder))
            {
                Console.Error.WriteLine(args[1] + ": no sheets folder there; give the repository's src folder.");
                return 2;
            }
            List<string> problems = new();
            List<ReviewCardCount> cards = ReviewProgress.Scan(t.LibraryFolder, problems);
            for (int i = 0; i < problems.Count; i++)
                Console.Error.WriteLine("Not read: " + problems[i]);
            switch (args[0])
            {
                case "review-progress":
                    Console.Write(ReviewProgress.Report(cards, args.Length > 2 && args[2] == "--all"));
                    return 0;
                case "review-status":
                    Console.Write(t.Status(args.Length > 2 ? args[2] : null));
                    return 0;
                default:
                    {
                        int steps = ReviewTraining.DefaultIterations;
                        // --person-only may stand anywhere after the folder; what is left is the step count
                        bool personOnly = Array.IndexOf(args, "--person-only") >= 2;
                        string[] rest = Array.FindAll(args, a => a != "--person-only");
                        if (rest.Length > 2 && !int.TryParse(rest[2], System.Globalization.NumberStyles.Integer, System.Globalization.CultureInfo.InvariantCulture, out steps))
                        {
                            Console.Error.Write(Help);
                            return 2;
                        }
                        ReviewExportResult ex = t.Export(cards, personOnly);
                        if (personOnly)
                            Console.WriteLine("Only what a person checked: boxes marked as checked by someone else count as not checked.");
                        Console.WriteLine("Exported " + ex.Line() + " to " + Path.GetDirectoryName(t.TrainFolder) + ".");
                        for (int i = 0; i < ex.Skipped.Count; i++)
                            Console.WriteLine("  not exported: " + ex.Skipped[i]);
                        if (steps > 0 && ex.TrainPages > 0)
                        {
                            try
                            {
                                string round = t.Start(steps, out int pid);
                                Console.WriteLine("Training round " + round + " started in the background (Python process " + pid + "); see review-status.");
                            }
                            catch (InvalidOperationException e)
                            {
                                Console.Error.WriteLine("Training NOT started: " + e.Message);
                                return 1;
                            }
                        }
                        else
                        {
                            Console.WriteLine(steps <= 0 ? "No training (0 steps)." : "No training: no page has all its chip or all its gate boxes checked yet.");
                        }
                        ReviewCardCount? next = ReviewProgress.Next(cards);
                        Console.WriteLine("Next card: " + (next == null ? "none, every card is finished." : next.Line() + "\n  file: " + next.File));
                        return 0;
                    }
            }
        }

        /// <summary>
        /// readings check FOLDER, or readings sheet FOLDER SHEET: the reading files checked (and
        /// written into the sheet through the editor, so the save raises the file stamp).
        /// </summary>
        /// <param name="args">
        /// The command line.
        /// </param>
        /// <returns>
        /// 0 with no problems, 1 with problems or a file that cannot be read, 2 for a wrong command line.
        /// </returns>
        private static int Readings(string[] args)
        {
            bool write = args.Length >= 4 && args[1] == "sheet";
            if (args.Length < 3 || (args[1] != "check" && !write))
            {
                Console.Error.Write(Help);
                return 2;
            }
            try
            {
                // the catalogue above the sheet (or above the readings), else beside this program
                string? cat = ChipCatalog.FindForSheet(write ? args[3] : Path.Combine(args[2], "x"));
                ChipCatalog? chips = cat == null ? null : new ChipCatalog(cat);
                ReadingSet set = CardReadings.Load(args[2], chips);
                Console.Write(CardReadings.Report(set));
                if (write)
                {
                    // written even with problems (as the script does): they are printed above and
                    // stay in the exit code
                    SheetEditor editor = new(NetlistReader.ReadFile(args[3]), chips) { Files = SheetAttachments.Load(args[3]), ReadOnly = false };
                    System.Collections.Generic.List<string> blocks = editor.ApplyReadings(set);
                    editor.Save(args[3]);
                    Console.WriteLine($"wrote {blocks.Count} blocks into {args[3]}");
                }
                return set.Problems.Count == 0 ? 0 : 1;
            }
            catch (Exception e) when (e is ReadingException or IOException or UnauthorizedAccessException or NetlistException or SheetEditException)
            {
                Console.Error.WriteLine(e.Message);
                return 1;
            }
        }

        /// <summary>
        /// export SHEET --kicad OUT.net or --logisim OUT.circ: the same exports as File > Export
        /// in the window and the MCP tools export_kicad and export_logisim.
        /// </summary>
        /// <param name="args">
        /// The command line.
        /// </param>
        /// <param name="netlist">
        /// The sheet.
        /// </param>
        /// <returns>
        /// 0 when written, 1 when the export is refused (OPEN connections and other problems are
        /// listed), 2 for a wrong command line.
        /// </returns>
        // simulate <sheet> <script> <out.json> [--vcd <out.vcd>] [--mode delays|logic-only]
        private static int Simulate(string[] args, Netlist netlist)
        {
            if (args.Length < 4)
            {
                Console.Error.Write(Help);
                return 2;
            }
            string? vcd = null;
            SimMode mode = SimMode.Delays;
            for (int a = 4; a < args.Length; a++)
            {
                if (args[a] == "--vcd" && a + 1 < args.Length)
                {
                    vcd = args[++a];
                }
                else if (args[a] == "--mode" && a + 1 < args.Length && (args[a + 1] == "delays" || args[a + 1] == "logic-only"))
                {
                    mode = args[++a] == "logic-only" ? SimMode.LogicOnly : SimMode.Delays;
                }
                else
                {
                    Console.Error.WriteLine($"Unknown or wrong option \"{args[a]}\": use --vcd <out.vcd> or --mode delays|logic-only.");
                    return 2;
                }
            }
            string? cat = ChipCatalog.FindForSheet(args[1]);
            LogicSim sim = new(netlist, cat == null ? null : new ChipCatalog(cat), mode);
            SimScriptResult result;
            try
            {
                result = SimScript.Run(sim, File.ReadAllText(args[2]));
            }
            catch (ArgumentException e)
            {
                // a step that cannot be read or is refused: nothing half-written
                Console.Error.WriteLine($"{args[2]}: {e.Message}");
                return 1;
            }
            File.WriteAllText(args[3], SimScriptJson.Write(sim, result, args[1]));
            Console.WriteLine($"Wrote {args[3]}");
            if (vcd != null)
            {
                File.WriteAllText(vcd, result.Vcd);
                Console.WriteLine($"Wrote {vcd}" + (result.Vcd.Length == 0 ? " (empty: the script has no watch step)" : ""));
            }
            for (int i = 0; i < result.Failures.Count; i++)
                Console.Error.WriteLine(result.Failures[i]);
            return result.Failures.Count == 0 ? 0 : 1;
        }

        // runs the chip finder on every original page of a card that has no review boxes yet,
        // stores the chip boxes as not checked and saves the card (docs/CARD-LIBRARY.md,
        // "Checking the chip boxes"); 0 when it worked, 1 when a page could not be read
        // measure-photo: the two scales of each board photo with saved corners (B39)
        private static int MeasurePhoto(string[] args, Netlist netlist)
        {
            string path = args[1];
            bool save = false;
            int only = 0;
            for (int i = 2; i < args.Length; i++)
            {
                if (args[i] == "--save")
                    save = true;
                else if (!int.TryParse(args[i], System.Globalization.NumberStyles.None, System.Globalization.CultureInfo.InvariantCulture, out only) || only < 1)
                {
                    Console.Error.Write(Help);
                    return 2;
                }
            }
            string? cat = ChipCatalog.FindForSheet(path);
            BoardTemplate? template = BoardTemplate.Find(cat, BoardTemplate.IdFor(netlist));
            GridColumns? columns = template?.ColumnsFor(netlist.Pcb?.Generation);
            if (template == null || columns == null)
            {
                Console.Error.WriteLine($"{path}: no board type with a number grid; the along step is the grid's number pitch.");
                return 1;
            }
            if (path.EndsWith(".rsx", StringComparison.OrdinalIgnoreCase))
            {
                Console.Error.WriteLine($"{path}: a .rsx holds its photos inside; measure the .rsc the photos sit beside.");
                return 1;
            }
            string folder = Path.GetDirectoryName(Path.GetFullPath(path)) ?? ".";
            int done = 0;
            for (int i = 0; netlist.Photos != null && i < netlist.Photos.Count; i++)
            {
                BoardPhoto photo = netlist.Photos[i];
                if (only != 0 && only != i + 1)
                    continue;
                if (photo.Corners == null || photo.Corners.Count != 4)
                {
                    Console.WriteLine($"{path}: photo {i + 1} ({photo.File}) has no saved corners; not measured.");
                    continue;
                }
                GridPoint[] c = new GridPoint[4];
                for (int k = 0; k < 4; k++)
                    c[k] = new GridPoint(photo.Corners[k].X, photo.Corners[k].Y);
                GreyImage image = GreyImage.FromFile(Path.Combine(folder, photo.File));
                PhotoScale scale = PhotoPitch.MeasureScale(image, c, template.Size, columns.PitchMm, out PitchResult along, out PitchResult across);
                Console.WriteLine(string.Create(System.Globalization.CultureInfo.InvariantCulture,
                    $"{path}: photo {i + 1} ({photo.File}): along {along.Px:0.000} px per {columns.PitchMm} mm (worst peak {along.WorstPx:0.00} px) = {scale.AlongPxPerMm:0.0000} px/mm; across {across.Px:0.000} px per 2.54 mm (worst peak {across.WorstPx:0.00} px) = {scale.AcrossPxPerMm:0.0000} px/mm"));
                if (save)
                    photo.Scale = scale;
                done++;
            }
            if (save && done > 0)
            {
                SheetEditor e = new(netlist, null) { Files = SheetAttachments.Load(path), ReadOnly = false };
                e.Save(path);
                Console.WriteLine($"Wrote {path}");
            }
            return 0;
        }

        // the chips of a page, stored on its pin number boxes; texts and verdicts stay
        private static int ApplyPinOwners(string[] args, Netlist netlist)
        {
            if (args.Length != 4 || !int.TryParse(args[2], NumberStyles.Integer, CultureInfo.InvariantCulture, out int source))
            {
                Console.Error.Write(Help);
                return 2;
            }
            int count = PinOwners.Apply(netlist, source, args[3]);
            SheetEditor e = new(netlist, null) { Files = SheetAttachments.Load(args[1]), ReadOnly = false };
            e.Save(args[1]);
            Console.WriteLine($"Wrote {args[1]}: {count} pin number box(es) have their chip");
            return 0;
        }

        // the two page passes that give pin boxes a question (PinOwners.AskFromSamePlace, AskFromRoles)
        private static int PinChecks(string[] args, Netlist netlist)
        {
            string? cat = ChipCatalog.FindForSheet(args[1]);
            if (args.Length != 2 || cat == null)
            {
                Console.Error.Write(cat == null ? "No chip catalogue found for " + args[1] + "\n" : Help);
                return 2;
            }
            List<string> lines = PinOwners.AskFromSamePlace(netlist);
            lines.AddRange(PinOwners.AskFromRoles(netlist, new ChipCatalog(cat)));
            for (int i = 0; i < lines.Count; i++)
                Console.WriteLine(lines[i]);
            if (lines.Count > 0)
            {
                SheetEditor e = new(netlist, null) { Files = SheetAttachments.Load(args[1]), ReadOnly = false };
                e.Save(args[1]);
            }
            Console.WriteLine(lines.Count == 0 ? "No new questions." : $"Wrote {args[1]}: {lines.Count} question(s) on pin number boxes (one box can get one from each pass)");
            return 0;
        }

        // the file tools/recognition/scripts/textreview.py wrote, as review boxes of one page
        private static int ReadTextBoxes(string[] args, Netlist netlist)
        {
            if (args.Length != 4 || !int.TryParse(args[2], NumberStyles.Integer, CultureInfo.InvariantCulture, out int source))
            {
                Console.Error.Write(Help);
                return 2;
            }
            // the catalogue checks the chip types read (a type it lacks is refused and named)
            string? cat = ChipCatalog.FindForSheet(args[1]);
            SheetEditor e = new(netlist, cat == null ? null : new ChipCatalog(cat)) { Files = SheetAttachments.Load(args[1]), ReadOnly = false };
            int chips = 0;
            try
            {
                System.Collections.Generic.List<ReviewBox> texts = ReadTexts.Load(args[3], source, DateTimeOffset.Now);
                if (texts.Count > 0)
                    e.AddReviewBoxes(source, texts);
                System.Collections.Generic.List<ChipReading> readings = ReadTexts.LoadChips(args[3]);
                if (readings.Count > 0)
                    chips = e.SetChipReadings(source, readings, "two readers, " + DateTimeOffset.Now.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture));
            }
            catch (Exception ex) when (ex is SheetEditException or ArgumentException or System.Text.Json.JsonException or IOException)
            {
                Console.Error.WriteLine(ex.Message);
                return 1;
            }
            e.Save(args[1]);
            Console.WriteLine($"Wrote {args[1]}: {ReviewBoxes.Summary(e.Root, ReviewBoxes.KindPin)}; {ReviewBoxes.Summary(e.Root, ReviewBoxes.KindCode)}; {chips} chip and gate boxes got a code and type read");
            return 0;
        }

        // analyse-page <sheet> <source>: what the page analyser finds on one original page, as text with tabs between
        // the fields: a head line, then one line per find (symbol) and one per word read. Nothing is stored. For
        // looking at what the readers make of a page before their finds are used (the MCP tool analyse_page gives the
        // finds as sentences and keeps the analysis; this gives every number, and the words too).
        private static int AnalysePage(string[] args, Netlist netlist)
        {
            double smallScale = PageAnalyser.PartsListScale;
            bool scaleGiven = args.Length == 5 && args[3] == "--scale"
                && double.TryParse(args[4], NumberStyles.Float, CultureInfo.InvariantCulture, out smallScale) && smallScale >= 1 && smallScale <= 4;
            if ((args.Length != 3 && !scaleGiven) || !int.TryParse(args[2], NumberStyles.None, CultureInfo.InvariantCulture, out int source))
            {
                Console.Error.Write(Help);
                return 2;
            }
            string? cat = ChipCatalog.FindForSheet(args[1]);
            ChipCatalog? catalog = cat == null ? null : new ChipCatalog(cat);
            System.Collections.Generic.HashSet<string> ids = new(StringComparer.Ordinal);
            if (catalog != null)
                ids.UnionWith(catalog.Types());
            CodeRange range = BoardTemplate.CodeRangeOf(cat, netlist)
                ?? PageAnalyser.RangeOf(PageAnalyser.GridOf(netlist.Sheet.Bus));
            SheetEditor e = new(netlist, catalog) { Files = SheetAttachments.Load(args[1]) };
            byte[] picture;
            try
            {
                picture = e.SourcePicture(source, 300, out _);
            }
            catch (SheetEditException ex)
            {
                Console.Error.WriteLine($"{args[1]}: source {source}: {ex.Message}");
                return 1;
            }
            using PageAnalyser analyser = new(PageAnalyser.DefaultModelsDir);
            PageAnalysis a = analyser.Analyse(GreyImage.FromEncoded(picture), range, ids, null, catalog);
            Console.WriteLine(string.Create(CultureInfo.InvariantCulture,
                $"page\tstyle {(a.Style == PageStyle.Cad ? "cad" : "hand")}\tdetector {a.Detector}\tscale {a.Scale:0.###}\tletter size {a.LetterSize:0.#}\tturned {a.TurnCw}\tfinds {a.Finds.Count}\twords {a.Words.Count}"));
            Console.WriteLine("kind\tx\ty\twidth\theight\tscore\tcode\tcode score\ttype read\ttype\tgate");
            for (int i = 0; i < a.Finds.Count; i++)
            {
                PageFind f = a.Finds[i];
                Console.WriteLine(string.Create(CultureInfo.InvariantCulture,
                    $"{f.Kind}\t{f.X}\t{f.Y}\t{f.Width}\t{f.Height}\t{f.Score:0.###}\t{f.Code}{(f.CodeFromColumn ? " (column)" : "")}\t{f.CodeScore:0.###}\t{f.TypeText}\t{f.TypeId}\t{f.GateKind}"));
            }
            for (int i = 0; i < a.Words.Count; i++)
            {
                PageFind w = a.Words[i];
                Console.WriteLine(string.Create(CultureInfo.InvariantCulture, $"word\t{w.X}\t{w.Y}\t{w.Width}\t{w.Height}\t{w.Score:0.###}\t\t\t{w.TypeText}\t\t"));
            }
            // what was made of each chip type note (drawings that write the type under the chip): the note's
            // first line or the strip searched, the best reading with its score and lead, and the outcome
            for (int i = 0; i < a.TypeNotes.Count; i++)
            {
                PageFind n = a.TypeNotes[i];
                Console.WriteLine(string.Create(CultureInfo.InvariantCulture, $"type note\t{n.X}\t{n.Y}\t{n.Width}\t{n.Height}\t{n.Score:0.###}\t{n.Code}\t{n.CodeScore:0.###}\t{n.TypeText}\t\t"));
            }
            // the words read once more with the page made larger, as the parts list reading does for text
            // written in a smaller hand than the signal names (kind "small word")
            if (a.TurnCw == 0)
            {
                System.Collections.Generic.List<PageFind> small = analyser.WordsAtLargerScale(GreyImage.FromEncoded(picture), range, a.Scale, smallScale);
                for (int i = 0; i < small.Count; i++)
                {
                    PageFind w = small[i];
                    Console.WriteLine(string.Create(CultureInfo.InvariantCulture, $"small word\t{w.X}\t{w.Y}\t{w.Width}\t{w.Height}\t{w.Score:0.###}\t\t\t{w.TypeText}\t\t"));
                }
            }
            return 0;
        }

        private static int PremarkBoxes(string path, Netlist netlist)
        {
            string? cat = ChipCatalog.FindForSheet(path);
            ChipCatalog? catalog = cat == null ? null : new ChipCatalog(cat);
            System.Collections.Generic.HashSet<string> ids = new(StringComparer.Ordinal);
            if (catalog != null)
                ids.UnionWith(catalog.Types());
            CodeRange range = BoardTemplate.CodeRangeOf(cat, netlist)
                ?? PageAnalyser.RangeOf(PageAnalyser.GridOf(netlist.Sheet.Bus));
            SheetEditor e = new(netlist, catalog) { Files = SheetAttachments.Load(path), ReadOnly = false };
            int sources = netlist.Sources?.Count ?? 0;
            int added = 0;
            DateTimeOffset made = DateTimeOffset.Now;
            using PageAnalyser analyser = new(PageAnalyser.DefaultModelsDir);
            for (int s = 1; s <= sources; s++)
            {
                // only the kinds the page has no boxes of yet: boxes there and their verdicts stay
                System.Collections.Generic.List<string> kinds = e.MissingReviewKinds(s);
                if (kinds.Count == 0)
                {
                    Console.WriteLine($"{path}: source {s} already has chip and gate review boxes; kept.");
                    continue;
                }
                byte[] picture;
                try
                {
                    // review boxes hold picture pixels only; a PDF page has no fixed pixels
                    picture = e.SourcePicture(s, 300, out int? dpi);
                    if (dpi != null)
                    {
                        Console.Error.WriteLine($"{path}: source {s} is a PDF page; left out (review boxes hold picture pixels only).");
                        continue;
                    }
                }
                catch (SheetEditException ex)
                {
                    Console.Error.WriteLine($"{path}: source {s}: {ex.Message}");
                    return 1;
                }
                System.Collections.Generic.List<ReviewBox> boxes = BoxPremark.Run(analyser, picture, range, ids, s, made, kinds);
                if (boxes.Count > 0)
                    e.AddReviewBoxes(s, boxes);
                added += boxes.Count;
                Console.WriteLine($"{path}: source {s}: {boxes.Count} {string.Join("/", kinds)} box(es)");
            }
            if (added > 0)
                e.Save(path);
            Console.WriteLine($"{(added > 0 ? "Wrote" : "Unchanged")} {path}: {added} box(es) added; {ReviewBoxes.Summary(e.Root)}");
            return 0;
        }

        // read-wires <sheet> [source] [--ends <out.tsv>] [--crops <out.bin>] [--pin-net <net.onnx>] [--digits]: the wires of the original pages and the pin
        // at each wire end. Reads only; the sheet is not changed.
        private static int ReadWires(string[] args, Netlist netlist)
        {
            string path = args[1];
            int only = 0;
            string? endsFile = null;
            string? cropsFile = null;
            // the numbers are read by the pin-number network of the models folder, as the program
            // does; --pin-net names another network to measure, --digits reads digit by digit
            // with no network (what a new network is measured against)
            string? pinNetFile = null;
            bool digits = false;
            using MemoryStream crops = new();
            for (int i = 2; i < args.Length; i++)
            {
                if (args[i] == "--ends" && i + 1 < args.Length)
                    endsFile = args[++i];
                else if (args[i] == "--crops" && i + 1 < args.Length)
                    cropsFile = args[++i];
                else if (args[i] == "--pin-net" && i + 1 < args.Length)
                    pinNetFile = args[++i];
                else if (args[i] == "--digits")
                    digits = true;
                else if (!int.TryParse(args[i], NumberStyles.None, CultureInfo.InvariantCulture, out only) || only < 1)
                {
                    Console.Error.Write(Help);
                    return 2;
                }
            }
            string? cat = ChipCatalog.FindForSheet(path);
            if (cat == null)
            {
                Console.Error.WriteLine($"{path}: no chip catalogue found for the sheet.");
                return 1;
            }
            ChipCatalog catalog = new(cat);
            SheetEditor e = new(netlist, catalog) { Files = SheetAttachments.Load(path) };
            int sources = netlist.Sources?.Count ?? 0;
            if (only > sources)
            {
                Console.Error.WriteLine($"{path}: source {only} does not exist: the card has {sources} source page(s).");
                return 1;
            }
            System.Collections.Generic.Dictionary<string, string> typeOf = new(StringComparer.Ordinal);
            for (int i = 0; i < netlist.Parts.Count; i++)
                typeOf[netlist.Parts[i].Ref] = netlist.Parts[i].Type;
            System.Text.StringBuilder table = new("source\tx\ty\tside\tkind\tpart\ttype\tread\tpin\tsure\twire\tloop\tboxX\tboxY\tboxW\tboxH\tgates\twhy\n");
            using PageAnalyser analyser = new(PageAnalyser.DefaultModelsDir);
            using PinNumberNet? pinNet = digits ? null : pinNetFile != null ? new PinNumberNet(pinNetFile) : PinNumberNet.InModels(PageAnalyser.DefaultModelsDir);
            for (int s = only > 0 ? only : 1; s <= (only > 0 ? only : sources); s++)
            {
                byte[] picture;
                try
                {
                    picture = e.SourcePicture(s, 300, out int? dpi);
                    if (dpi != null)
                    {
                        Console.Error.WriteLine($"{path}: source {s} is a PDF page; left out (the boxes hold picture pixels only).");
                        continue;
                    }
                }
                catch (SheetEditException ex)
                {
                    Console.Error.WriteLine($"{path}: source {s}: {ex.Message}");
                    return 1;
                }
                System.Collections.Generic.List<WirePart> parts = WireReader.PartsOf(netlist, s, catalog);
                GreyImage page = GreyImage.FromEncoded(picture);
                WireReading r = WireReader.Read(page, parts, analyser, pinNet: pinNet);
                if (cropsFile != null)
                {
                    // one picture per line of the table, in the same order
                    System.Collections.Generic.List<byte[]> cut = PinNumberReader.Crops(page, r.Wires);
                    for (int i = 0; i < cut.Count; i++)
                        crops.Write(cut[i], 0, cut[i].Length);
                }
                for (int i = 0; i < r.Ends.Count; i++)
                {
                    WirePinEnd end = r.Ends[i];
                    WireEnd at = r.Wires.Wires[end.Wire].Ends[end.End];
                    WirePart part = parts[end.Box];
                    table.Append(s).Append('\t').Append(at.X).Append('\t').Append(at.Y).Append('\t').Append(at.Side).Append('\t')
                        .Append(part.Gate ? "gate" : "chip").Append('\t').Append(end.Part ?? "").Append('\t')
                        .Append(end.Part != null && typeOf.TryGetValue(end.Part, out string? t) ? t : "").Append('\t')
                        .Append(end.Text).Append('\t').Append(end.Pin).Append('\t')
                        .Append(end.Sure.ToString("0.000", CultureInfo.InvariantCulture)).Append('\t').Append(end.Wire).Append('\t')
                        .Append(r.Wires.Wires[end.Wire].HasLoop ? 1 : 0).Append('\t')
                        .Append(part.Box.X).Append('\t').Append(part.Box.Y).Append('\t').Append(part.Box.Width).Append('\t').Append(part.Box.Height).Append('\t');
                    // the gates of the chip as "1,2>3;4,5>6", and its other signal pins after "|"
                    if (part.Chip != null)
                    {
                        for (int g = 0; g < part.Chip.Gates.Count; g++)
                            table.Append(g > 0 ? ";" : "").Append(string.Join(",", part.Chip.Gates[g].Inputs)).Append('>').Append(part.Chip.Gates[g].Output);
                        table.Append('|');
                        bool any = false;
                        for (int k = 0; k < part.Chip.Pins.Count; k++)
                        {
                            if (part.Chip.Pins[k].Role == "power" || part.Chip.Pins[k].Role == "ground")
                                continue;
                            table.Append(any ? "," : "").Append(part.Chip.Pins[k].Number);
                            any = true;
                        }
                    }
                    table.Append('\t').Append(end.Why).Append('\n');
                }
                Console.WriteLine($"{path}: source {s}: {parts.Count} chip and gate boxes, {r.Summary()}");
                for (int i = 0; i < r.Joined.Count; i++)
                    Console.WriteLine("  " + string.Join(" - ", r.Joined[i]));
            }
            if (endsFile != null)
                File.WriteAllText(endsFile, table.ToString());
            if (cropsFile != null)
                File.WriteAllBytes(cropsFile, crops.ToArray());
            return 0;
        }

        // Makes the parts of the card from its checked chip and gate boxes; saves when anything changed.
        private static int PlaceChecked(string path, Netlist netlist)
        {
            string? cat = ChipCatalog.FindForSheet(path);
            if (cat == null)
            {
                Console.Error.WriteLine($"{path}: no chip catalogue found for the sheet, so no part can be made.");
                return 1;
            }
            SheetEditor e = new(netlist, new ChipCatalog(cat)) { Files = SheetAttachments.Load(path), ReadOnly = false };
            PlaceCheckedResult r;
            try
            {
                r = e.PlaceCheckedChips();
            }
            catch (SheetEditException ex)
            {
                Console.Error.WriteLine($"{path}: {ex.Message}");
                return 1;
            }
            bool changed = r.Placed.Count > 0 || r.BoxesTied > 0 || r.Retyped.Count > 0;
            if (changed)
                e.Save(path);
            for (int i = 0; i < r.Retyped.Count; i++)
                Console.WriteLine($"{path}: retyped {r.Retyped[i]}");
            for (int i = 0; i < r.Skipped.Count; i++)
                Console.WriteLine($"{path}: left {r.Skipped[i]}");
            for (int i = 0; i < r.TypedFromComment.Count; i++)
            {
                // the type the comment names and the chip file that serves it, to be read by a person
                Part? placed = netlist.Parts.Find(part => part.Ref == r.TypedFromComment[i]);
                Console.WriteLine($"{path}: {r.TypedFromComment[i]} placed as {placed?.Type}, the type its check comment names");
            }
            Console.WriteLine($"{(changed ? "Wrote" : "Unchanged")} {path}: {r.Summary()}");
            return 0;
        }

        private static int Export(string[] args, Netlist netlist)
        {
            if (args.Length >= 4 && args[2] == "--verilog")
                return ExportVerilog(args, netlist);
            if (args.Length != 4 || (args[2] != "--kicad" && args[2] != "--logisim"))
            {
                Console.Error.Write(Help);
                return 2;
            }
            string? cat = ChipCatalog.FindForSheet(args[1]);
            ExportDesign design = ExportDesign.Build(netlist, cat == null ? null : new ChipCatalog(cat));
            try
            {
                if (args[2] == "--kicad")
                {
                    string sch = Path.ChangeExtension(args[3], ".kicad_sch");
                    File.WriteAllText(args[3], KiCadExport.Netlist(design));
                    File.WriteAllText(sch, KiCadExport.Schematic(design, Path.GetFileNameWithoutExtension(sch)));
                    Console.WriteLine($"Wrote {args[3]} and {sch}: {design.Parts.Count} parts, {design.Nets.Count} signals");
                }
                else
                {
                    LogisimResult result = LogisimExport.Write(design);
                    File.WriteAllText(args[3], result.Text);
                    Console.WriteLine($"Wrote {args[3]}: {design.Parts.Count} parts ({result.Mapped.Count} from the TTL library, {result.Built.Count} subcircuits built from chip files), {design.Nets.Count} signals");
                    for (int i = 0; i < result.Notes.Count; i++)
                        Console.WriteLine(result.Notes[i]);
                }
            }
            catch (ExportException e)
            {
                Console.Error.WriteLine(e.Message);
                return 1;
            }
            for (int i = 0; i < design.Notes.Count; i++)
                Console.WriteLine(design.Notes[i]);
            return 0;
        }

        /// <summary>
        /// export SHEET --verilog OUT.v [SCRIPT] [--synthesis]: the Verilog of the sheet, and with a
        /// simulator script a test bench beside it (OUT_tb.v); --synthesis writes the form for an
        /// FPGA tool; the same as the MCP tool export_verilog.
        /// </summary>
        /// <param name="commandLine">
        /// The command line.
        /// </param>
        /// <param name="netlist">
        /// The sheet.
        /// </param>
        /// <returns>
        /// 0 when written, 1 when refused, 2 for a wrong command line.
        /// </returns>
        private static int ExportVerilog(string[] commandLine, Netlist netlist)
        {
            // --synthesis may stand anywhere after the output file
            VerilogForm form = VerilogForm.Simulation;
            int keep = 0;
            string[] args = new string[commandLine.Length];
            for (int i = 0; i < commandLine.Length; i++)
            {
                if (i >= 4 && commandLine[i] == "--synthesis")
                    form = VerilogForm.Synthesis;
                else
                    args[keep++] = commandLine[i];
            }
            Array.Resize(ref args, keep);
            if (args.Length > 5)
            {
                Console.Error.Write(Help);
                return 2;
            }
            string? cat = ChipCatalog.FindForSheet(args[1]);
            ChipCatalog? catalog = cat == null ? null : new ChipCatalog(cat);
            try
            {
                VerilogResult design;
                if (args.Length == 5)
                {
                    VerilogTestBenchResult bench = VerilogTestBench.Write(netlist, catalog, File.ReadAllText(args[4]), form);
                    design = bench.Design;
                    string tb = Path.Combine(Path.GetDirectoryName(Path.GetFullPath(args[3]))!, Path.GetFileNameWithoutExtension(args[3]) + "_tb.v");
                    File.WriteAllText(args[3], design.Text);
                    File.WriteAllText(tb, bench.Text);
                    Console.WriteLine($"Wrote {args[3]} and {tb}: {bench.Checks} checks");
                    for (int i = 0; i < bench.SimFailures.Count; i++)
                        Console.WriteLine("The simulator itself fails: " + bench.SimFailures[i]);
                }
                else
                {
                    design = VerilogExport.Write(netlist, catalog, form);
                    File.WriteAllText(args[3], design.Text);
                    Console.WriteLine($"Wrote {args[3]}: top module {design.TopModule}");
                }
                for (int i = 0; i < design.Stubs.Count; i++)
                    Console.WriteLine("Not modelled: " + design.Stubs[i]);
                for (int i = 0; i < design.XLines.Count; i++)
                    Console.WriteLine("Line held at x: " + design.XLines[i]);
                for (int i = 0; i < design.Warnings.Count; i++)
                    Console.WriteLine("Warning: " + design.Warnings[i]);
                for (int i = 0; i < design.Inputs.Count; i++)
                    Console.WriteLine("Input of the top module: " + design.Inputs[i]);
                return 0;
            }
            catch (ExportException e)
            {
                Console.Error.WriteLine(e.Message);
                return 1;
            }
            catch (Exception e) when (e is ArgumentException or IOException or UnauthorizedAccessException)
            {
                Console.Error.WriteLine(e.Message);
                return 1;
            }
        }

        /// <summary>
        /// The theme names, for the error message.
        /// </summary>
        /// <returns>
        /// The names, separated by commas.
        /// </returns>
        private static string ThemeNames()
        {
            string names = "";
            for (int i = 0; i < SchematicTheme.All.Count; i++)
                names += (i == 0 ? "" : ", ") + SchematicTheme.All[i].Id;
            return names;
        }
    }
}
