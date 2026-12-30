# MCP coverage

What the window, the command-line tool and `tools/card-readings.py` can do, and the MCP tool that
does the same through the server (`RetroSchematic.Mcp`). Written 2026-11-28.

## How it is built

- The server is part of the window program (`RetroSchematic`): starting the window starts it,
  closing the window stops it; there is no separate server program. It is a TCP server: the MCP
  streamable HTTP transport on 127.0.0.1 only, at `http://127.0.0.1:5720/mcp` (`mcp.port` in the
  settings file; `RetroSchematic.Mcp/McpHttpServer.cs`, started in
  `Desktop/MainWindow.Mcp.cs`). A port already taken is said in the window's status bar and that
  window does not serve; no other port is tried.
- Every client shares the one `SheetTools` object, and its open sheet IS the window's open sheet
  (the same `SheetEditor`): `open_sheet` and `new_sheet` open in the window (refused while the
  window's sheet has unsaved changes), `save_sheet` saves through the window, an edit shows in the
  window at once and is one step of the window's Undo. Every tool call runs on the window's UI
  thread, one at a time (one lock for all clients); before each call the tools pick up the sheet
  the window shows, so a sheet the person opened by hand is the one the next call works on.
- The MCP tool classes (`RetroSchematic.Mcp/SheetTools*.cs`) only read their arguments, call one
  shared helper, and turn the answer into text. A refused change comes back as a tool error that
  says why; nothing is swallowed.
- Every change to a sheet goes through `SheetEditor` (the window's editor): one undo step each,
  refused in read-only mode. The file is only ever written by `SheetEditor.Save`, which raises the
  file stamp (`file.revision` + 1, `file.modified` in UTC). No tool writes sheet JSON any other way.
- The lookups that the window's side panel, search box and trace tool give (`describe`, `search`,
  `trace_signal`, `get_part_info`) run the window's own `SheetSession` over a copy of the open
  sheet, on the level shown, so the answer is the same text the window shows and the session's
  page and trace state never touch the sheet being edited.

### Shared helpers, and who calls them

| Helper | What it does | Called by |
|---|---|---|
| `Model/CardReadings.cs` | reads, merges per block, checks and writes a card's reading files (the C# port of `card-readings.py`) | MCP `check_readings`, `import_readings`; CLI `readings check`, `readings sheet` |
| `Render/SheetEditor.Readings.cs` (`ApplyReadings`) | a checked reading set written into the sheet as one undo step | MCP `import_readings`; CLI `readings sheet` |
| `Model/ImportSteps.cs` | the new-card recipe worked out from the card's own data: each step done, open or not built in the app yet, with its counts and its window command | the window's Import card section, MCP `import_steps` |
| `Mcp/SheetTools.Reading.cs` `ReadChipBoxes` | the page reader's position code and chip type put on every chip and gate review box nobody checked or read, marked as the page reader's and to be checked by a person | MCP `read_chip_boxes` only; no window button yet |
| `Recognition/SideBySide.cs` | chips drawn side by side in one body (a row of memory chips): from a chip box's right edge along the body's top and bottom lines, one chip per full-height line; run by the pre-marking too | the window's Chips side by side button (`ui.page.side-by-side`), MCP `find_side_by_side`, MCP `premark_review_boxes` |
| `Model/SheetCheck.cs` | checks a whole sheet: the reader, chip pins against the catalogue, supply pins, missing chip files, gate pins on no signal | MCP `check_sheet`, `missing_chips`; CLI `check` |
| `Render/SheetRender.cs` | draws a level as SVG in the card's page layout | MCP `export_svg`; CLI `render` |
| `Model/Export/ExportDesign.cs`, `KiCadExport.cs`, `LogisimExport.cs`, `LogisimGates.cs` | the whole design flattened, with every part's pins from the chip catalogue; refused on an OPEN connection; written as a KiCad 9 netlist and schematic, or a Logisim-evolution .circ (parts outside the TTL library built from the chip files' behaviour) | File > Export to KiCad / Logisim, MCP `export_kicad`, `export_logisim`; CLI `export --kicad`, `export --logisim` |
| `Model/Export/VerilogExport.cs`, `VerilogExport.Synth.cs`, `VerilogTestBench.cs` | Verilog of the whole design from the simulator's own lines and the chip files' behaviour (a module per chip type, run as the simulator runs it with 0, 1, x, z); or the synthesisable form (two values, no delays, clocked registers, lines as multiplexers); a test bench from a simulator script for either | File > Export to Verilog and File > Export to Verilog for an FPGA, MCP `export_verilog` (`script` for the test bench, `synthesis` for the FPGA form); CLI `export --verilog OUT.v [script] [--synthesis]` |
| `Render/PageStats.cs` (`ReportBoth`) | measures both page layouts, a card without pages on a copy | MCP `page_stats`; CLI `pages` |
| `Model/CardLibrary.cs` (`FolderBeside`) | the library folder beside the chip catalogue | Card library window, Bus use window, MCP `list_cards`, `list_families`, `bus_use` |
| `Model/BusUse.cs` (`OfLibrary`) | the backplane signals of every card, the open sheet standing in for its file | Bus use window, MCP `bus_use`, `bus_use_report` |
| `Model/ChipCatalog.cs` (`Get`, `PlainType`, `SchottkyType`) | the 74 family rule: own file, else the plain 74 file, else the 74S file of the same number | the window, the reading check, every MCP tool that reads a chip |
| `Render/SheetEditor.Edits.cs` | rename a part, set a part's facts, add and remove a gate, add a signal, rename a signal, set the title block | MCP edit tools |
| `Render/SheetEditor.Structure.cs` | a new empty block, its ports, instances, port connections | MCP structure tools |
| `Render/SheetSession.Trace.cs` (`TracedOwners`) | what a trace lights up, as a list | MCP `trace_signal` |

The 74 family rule gained one step on 2026-11-28: when neither the type nor its plain 74 type has
a file, the Schottky 74S file of the same number is used (74LS112 and 74F112 read `74S112.json`).
That is the rule `card-readings.py` already checked the readings with; the window now finds the
same pins, and `ReadFrom` still says which file they come from.

## The window

| Window function | MCP tool |
|---|---|
| File > New sheet (NORD-10 card, ND-100 card, ND-500 card, bus not known) | `new_sheet` |
| File > Open sheet | `open_sheet` (read-only unless `edit`) |
| Import card section of the right panel (the recipe's steps, done / open / not built, a button per step) | `import_steps` reads it; each step's button is a `ui.*` command run with `ui_run` |
| File > Recent sheets | not a tool: it is the window user's own list of files. `list_cards` gives every card file |
| File > Card library (families, cards, open one) | `list_families`, `list_cards`, then `open_sheet` |
| File > Open the demo sheet | `open_sheet` with `sheets/demo/demo-gates.rsc` |
| File > Save sheet, Save sheet as (.rsc or .rsx) | `save_sheet` |
| File > Convert to a card with pages | `convert_to_pages` |
| File > Add a page | `add_page` |
| File > Put the picked part on page | `set_part_page` |
| File > Bus use, all cards (list, chips, Markdown report) | `bus_use`, `bus_use_report` |
| File > Board info (board facts, connectors, sources, photos) | `get_board_info`, `set_board_info`, `set_connector`, `remove_connector`, `list_sources`, `add_source`, `remove_source`, `add_photo`, `remove_photo` |
| Board info: switch blocks | `get_switches`, `set_switch`, `remove_switch` |
| File > Import board info from the ND PCB catalogue | `import_board_from_catalogue` (`links` = true writes the photos as web links) |
| Card library facts (card and io sections, docs/CARD-LIBRARY.md) | `get_card_facts`, `set_card_facts` |
| File > Save as SVG | `export_svg` |
| File > Export to KiCad | `export_kicad` |
| File > Export to Logisim | `export_logisim` |
| File > Export to Verilog | `export_verilog` (the window writes no test bench; the tool does with `script`) |
| File > Export to Verilog for an FPGA | `export_verilog` with `synthesis` true |
| File > Export PNG | MISSING: the PNG is drawn by the window's own drawing engine, which the server does not have. `export_svg` gives the same drawing |
| File > Open .rsc/.rsx files with RetroSchematic (and stop) | not a tool: a Windows setting for the desktop program |
| Edit > Edit mode | `set_edit_mode` |
| Edit > Undo, Redo | `undo`, `redo` |
| Edit > Delete picked item | `delete` (part or signal) |
| Edit > Fix the picked signal's wire path | `fix_wire`, `set_wire_path` |
| Edit > Route the picked signal automatically again | `clear_wire_path` |
| Edit > New bus (name, members, path) | `create_bus`, `set_bus_path`, `add_bus_member`, `remove_bus_member`, `delete_bus`, `list_buses` |
| Edit > Make block from the picked parts (and port names) | `make_block` |
| Edit > Up one level; double-click an instance | `leave_block`; `enter_block` |
| Block menu: dissolve an instance | `dissolve_block` |
| Block menu: put a port on an edge, move a port earlier or later | `set_port_position` |
| Drag a port pin of an instance box along its edge or to another edge | `place_port` |
| Drag a signal's name label at a pin to a place of its own (`layout.labels`) | `set_label_place` (`clear` draws it at its pin again) |
| Drag an instance; drag parts onto an instance | `move_instance`; `move_into_block` |
| Drag a chip; drag a connector box | `move_part`; `move_connector` |
| Edit > Turn chip round (picked chip: turned round, never turned, or the layout decides) | `turn_part` |
| View > Whole card: drag a frame by its header (its place on the plane, `layout.blocks`) | `set_block_offset` |
| View > Whole card: drag a chip inside a frame (the same position as on the block's own page) | `enter_block` down to the block, then `move_part` |
| View > Back, Forward | not a tool: the window's own history of where the user looked. `enter_block`, `leave_block` and `set_page` say where the tools work |
| View > ND 1976 symbols, Modern symbols | `export_svg` (`symbols`), `set_display` (`symbols`, saved with the sheet) |
| View > Show pin numbers, board positions, port arrows, buses | `set_display` (saved with the sheet); `export_svg` (`buses`) |
| View > Settings (the sheet's own display values) | `set_display`; machine bus: `set_bus` |
| View > Fit to window, zoom | not a tool: screen only |
| View > Card overview | `list_pages`, `list_sources` |
| View > Next page, Previous page | `set_page`, `get_page` |
| View > Split crowded pages automatically | `set_page_layout` |
| View > Layout: pick a named layout; new, copy, rename, delete one | `list_layouts`, `choose_layout`; `add_layout`, `copy_layout`, `rename_layout`, `delete_layout` |
| View > Drawing, Original page, PCB front, PCB back | `get_page`, `list_sources`, `get_pcb_grid` (the pictures themselves are files the sheet names) |
| View > Chip boxes on the photos | `get_pcb_grid`, `set_chip_box` |
| View > Board corners on the photos | `get_pcb_grid`, `set_photo_corners` |
| View > Edge fingers on the photos | `get_edge_fingers` |
| View > Theme | `export_svg` (`theme`), `set_display` (`theme`) |
| Help > About | the server's name and build at the MCP handshake (server name `retroschematic-mcp`, version and commit) |
| Toolbar: Select (pick an item, side panel text) | `describe`, `get_part_info`, `get_signal_info` |
| Toolbar: Place chip (and the chip type box) | `place_part`, `add_passive`; `list_chips`, `get_chip` |
| Toolbar: Wire (pin to pin) | `connect_pins`, `disconnect_pin` |
| Toolbar: Trace | `trace_signal` |
| Toolbar: Run, Pause, Step, Reset | not built in the window yet |
| Side panel: search box, Found list | `search` |
| Side panel: Parts and Signals lists | `list_parts`, `list_nets` |
| Side panel: signal description, its source and how sure | `get_signal_info`, `set_signal_description` |
| Side panel: bus members (add, remove, redraw, delete) | `add_bus_member`, `remove_bus_member`, `set_bus_path`, `delete_bus` |
| Original page panel: Analyse page (a kept run is shown when the page is opened), accept a find (with the pin a circle names, the signal a diamond names); the finds of one page as text, nothing stored: `retroschematic analyse-page` | `analyse_page`, `accept_find` |
| Original page panel: Draw box, move or size a box, the box bar (kind, part, gate, pin, signal) | `set_symbol_box` |
| Original page panel: wire assist (connect a wire end to a pin) | `connect_pin_on_page` |
| Original page panel: keep the page picked by hand | not a tool: screen only |
| Chip-box review panel: the list of boxes (filter by state and by kind, chip or gate), Accept, Reject, Fix (drag the box), Not checked, comment, Add chip, Add gate, Add pin number and Add code (draw a box the finder missed) | `list_review_boxes`, `set_review_box`, `add_review_box` |
| Chip-box review panel: pin numbers and position codes (kind "to settle", pin, code; the Text field) | `import_read_texts` (also `retroschematic read-texts`), `list_review_boxes`, `set_review_box` (text) |
| Chip-box review panel: the code and chip type read at a chip or gate box (the Code and Type fields) | `import_read_texts` (its `chips` list; also `retroschematic read-texts`), `set_review_box` (code, type) |
| Chip-box review panel: Chip info (fields, pin grid, chip picture, own window), the shortlist, the warning for a pin number twice on a chip, sorting, Hide accepted | not a tool: screen only (`set_review_box` gives no such warning) |
| Chip-box review panel: Least certain first | not a tool: screen order only (`list_review_boxes` gives every score) |
| Chip-box review: pre-mark the chip and gate boxes of each kind a page has none of (also `retroschematic premark-boxes`) | `premark_review_boxes` |
| From checked boxes to chips: a part for every position whose checked boxes agree on one chip type, no wires (also `retroschematic place-checked`) | `place_checked_chips` |
| Reading the wires of an original page and the pin at each wire end; reports only, changes nothing (also `retroschematic read-wires`) | `read_wires` |

## The command-line tool

| Command | MCP tool |
|---|---|
| `--version` | the server's name and build at the MCP handshake |
| `check <sheet>` | `check_sheet` (same `SheetCheck`; the command now also fails on a problem) |
| `stats <sheet>` | `page_stats` (wire length, pieces and crossings per drawn page) |
| `pack <sheet.rsc> <sheet.rsx>` | `open_sheet`, then `save_sheet` with a `.rsx` path |
| `new-card <out.rsc> <id> <machine> <title>` | `new_sheet`, then `save_sheet` with the path |
| `add-pages <sheet> <drawing.pdf> [first-last]` | no MCP tool draws a whole PDF into a card; `add_source` adds one page, linked or held |
| `import-board <sheet> <pcb.json> [number] [--links]` | `import_board_from_catalogue` (`links`), then `save_sheet` |
| `card <sheet> <facts.json>` | `set_card_facts`, then `save_sheet` |
| `render <sheet> <out.svg> ...` | `export_svg` (same `SheetRender`) |
| `export <sheet> --kicad <out.net>` (new) | `export_kicad` (same `ExportDesign`, `KiCadExport`) |
| `export <sheet> --logisim <out.circ>` (new) | `export_logisim` (same `LogisimExport`) |
| `export <sheet> --verilog <out.v> [script] [--synthesis]` (new) | `export_verilog` (same `VerilogExport`, `VerilogTestBench`) |
| `to-pages <sheet> [out]` | `convert_to_pages`, then `save_sheet` |
| `pages <sheet> [--limit n]` | `page_stats` (same `PageStats.ReportBoth`) |
| `readings check <folder>` (new) | `check_readings` |
| `readings sheet <folder> <sheet>` (new) | `import_readings`, then `save_sheet` |

## tools/card-readings.py

The script is kept and still works. Its rules now also live in `Model/CardReadings.cs`.

| Script | MCP tool |
|---|---|
| `check FOLDER` (read, merge per block, check, report) | `check_readings`; CLI `readings check` |
| `sheet FOLDER SHEET` (write every read block into the sheet) | `import_readings` then `save_sheet`; CLI `readings sheet` |
| `json FOLDER OUT` (dump the merged blocks, with the part boxes, as JSON) | MISSING: an in-between dump, used to make training keys from the part boxes. Nothing else reads it, so it was not ported |
| `part`, `gate`, `net`, `port`, `connector`, `open`, `nc`, `note`, `inferred` lines | read by `CardReadings.Parse`; written by `CardReadings.WriteInto` |

Measured on card 3207 (2026-11-28): `readings check` and the script print the same block lines and
the same 0 problems. One difference in the list of chips with no file: the script lists `STRAP`,
the C# check does not, because the catalogue knows a strap as a passive part with pins 1 and 2.
Written into the sheet in memory, the parts, gates, signals, pages, instances, port names and port
signals are the same as the ones in `sheets/nd-100/3207-scsi-floppy.rsc`; the port directions
follow the chip catalogue as it is now (more chip files than when the file was last written).

## Tools that only the MCP server has

The window shows these by pointing; the server needs them as words or as single steps:

| Tool | What it does |
|---|---|
| `get_sheet_info` | title block, file stamp, edit mode, level and counts in short |
| `rename_part`, `set_part` | a part's name and facts (type, function, how sure, note, value) |
| `add_gate`, `remove_gate` | a gate of a part, named after its output pin |
| `add_net`, `set_net` | a signal with no pins yet; rename a signal or set its facts |
| `set_sheet_info` | the sheet's title block |
| `set_page_info` | a page's title, source page and sheet number |
| `create_block`, `set_block_port`, `remove_block_port` | a block built by hand, as a reading gives it |
| `add_instance`, `remove_instance`, `connect_port` | instances and what their ports are connected to |
| `missing_chips` | the part types with no chip file, with the parts that use them |
| `sim_reset`, `sim_bus`, `sim_set_pin`, `sim_set_switch`, `sim_read`, `sim_run_script`, `sim_expect` | the logic simulator (PLAN.md section 9); the window has Run, Pause, Step, Reset, Simulate > Logic only and the bus panel |

### The logic simulator tools (added 2026-11-29)

All seven call one shared helper, `Model/Sim/LogicSim.cs` (the engine) and `Model/Sim/SimScript.cs`
(the script steps); the tools only read their arguments and turn the answer into text. The
simulation is built from the open sheet when a sim tool is first used, or again by `sim_reset`;
opening or starting another sheet throws it away. A change made to the sheet after that is not
seen until `sim_reset`.

| Tool | What it does |
|---|---|
| `sim_reset` | build the simulation again at time 0, `mode` `delays` (datasheet delays) or `logic-only` (every gate at once, no times; one-shots and delay lines give X and say they need delays); keeps the bus named; returns the model rules and every part it cannot run |
| `sim_bus` | name the bus, `nd-100` or `nord-10`: it picks the bus catalogue (pins and names differ); a bus that is not the sheet's `bus` field is refused; returns the line groups and the named bus actions the catalogue holds |
| `sim_set_pin` | a connector pin (`P.11`) to 0, 1, X or Z, as the bus would drive it, or a signal (`IOXE_0`) forced as a test input; then runs until stable |
| `sim_set_switch` | one switch lever on or off; starts again at 0 |
| `sim_read` | one signal, connector pin or chip pin with value, drivers and, for X, the first causes; empty for every signal and every stored bit |
| `sim_run_script` | steps `mode`, `bus`, `set`, `wait`, `stable`, `pulse`, `expect`, `read`, `switch`, `condition`, `watch`, `await`, `iox` (below); a table per step, a timing record and a VCD file; a failed `expect` fails the tool |
| `sim_expect` | one check; a wrong value fails the tool, with the value found and why |

### Simulator script steps (also the `simulate` command of the CLI)

One step per line, `#` starts a comment, a name with spaces goes in double quotes.

| Step | What it does |
|---|---|
| `mode delays` / `mode logic-only` | the run's mode; starts again at 0. Logic only: every gate switches at once, in order; races are not shown; one-shots and delay lines give X and say they need delays; a loop that never settles (an oscillator) stops the run with a message |
| `bus nd-100` / `bus nord-10` | names the bus and so the bus catalogue (`catalog/signals`). Every bus step below needs it; a bus that is not the sheet's `bus` field is refused |
| `set TARGET 0\|1\|X\|Z` | a connector pin (`P.11`, `P.C.c19`), a connector pin by its signal (`"P.RECEIVED DATA"`), or a signal forced. Once a bus is named, a bus signal name (`IOXE`, `BIOXE`, `BA3`) is the card's backplane pin. Values are line levels |
| `set GROUP = NUMBER` | every line of a group at once (`BD`, `BA`; a group is every catalogue signal named GROUP plus a bit number). 0x hex, 0o octal, 0b binary or decimal; a 1 bit is the line's active level (low on both ND buses). `Z` lets every line go, `X` drives X. A 1 bit on a line the card does not have is refused |
| `read GROUP`, `expect GROUP = NUMBER` | a group read as a number, with the X bits, Z bits and lines the card does not have named |
| `pulse SIGNAL N ns` | a strobe: the bus signal at its active level for N, then not active |
| `pulse TARGET LEVEL N ns` | set, wait, set back what it was |
| `await SIGNAL active\|inactive max N us` | a handshake: with delays, time runs on until the bus signal is at its active (or not active) level, and the step goes on at that moment; if it is not there after N the step FAILS, saying what the line is doing and why. In logic-only mode there is no time: the card is settled and the level checked at once. Needs a bus; not written into a Verilog test bench |
| `iox write ADDRESS VALUE`, `iox read ADDRESS [wda=VALUE]` | plays the IOX cycle the bus catalogue writes down (`cycles` in the catalogue file, docs/BUS-SIGNALS.md): NORD-10 from ND-06.004.01, ND-100 from ND-06.016.01. A card that does not answer fails the step at the bus timeout (NORD-10 5 us, ND-100 8 us) and the rest of the cycle is not played. `wda=VALUE` on a read is what the CPU drives on BD at its start (ND-100: until BINPUT; NORD-10: until CONNECT); without it BD floats. A catalogue file with no cycle is refused |
| `condition CHIP.NAME on\|off\|x` | holds a chip's analog condition (a 75154 line receiver's input level, 1HI..4HI) on or off for the run, or back to unknown with x; starts the simulation again, as `switch` does. Not written into a Verilog test bench |
| `register ...` | refused: no catalogue has a card's register list (docs/BUGS.md B37) |
| `wait`, `stable`, `expect`, `read`, `switch`, `watch` | as before |

The CLI: `retroschematic simulate <sheet> <script> <out.json> [--vcd <out.vcd>] [--mode delays|logic-only]`
writes every step with its time, what it said and any value read as JSON, and the watched
signals as a VCD file; exit 1 when an expect fails. `tools/sim-bus-example.py` drives the same
steps one call at a time through this MCP server with the official MCP Python package.

### The window tools (added 2026-11-29)

The MCP server runs inside the window program, so it asks the window what it shows directly, in
the same process, and "what is on screen, what is wrong here" needs no description. The window
keeps an in-memory record of what it shows (`Model/Window/ShownState.cs`, filled by
`Desktop/MainWindow.Shown.cs` after every click, key, wheel turn, list pick and status bar change,
once a second while a simulation runs, and again for every question). Nothing is written to a
file. Each question is one small answer; these tools only read.

| Tool | What it does |
|---|---|
| `window_list` | the window this server runs in, with its process number and card file |
| `window_topics` | the list of things the window can tell |
| `window_view` | card file, view (our drawing, original page N, PCB component or solder side, whole card, overview), level and drawn page, layout, symbol style, zoom, edit mode, unsaved changes yes/no, tool, simulation on/off and time, every View toggle, the active settings |
| `window_selection` | the pick (chip, pin, signal) and its signal, the trace, the chip picked on a photo, hover text, status bar text, warnings shown, the whole Details panel text |
| `window_problems` | the sheet check of the window's sheet as it is in its memory, and the drawing warnings of what is shown (buses not drawn, rerouted wires, label notes, bus and photo warnings) |
| `window_picture` | a PNG of the drawing area, drawn by the window into a bitmap (never a screen capture); `maxWidth` scales it down |

Two more tools reach every menu item and button of the window by name (UI style guide section 13):

| Tool | What it does |
|---|---|
| `ui_commands` | every named command of the window, `ui.thing.verb` (for example `ui.edit.undo`, `ui.view.drawing`, `ui.tool.trace`), with "(off now)" when it cannot be used at the moment, and what it does |
| `ui_run` | runs one command exactly as a click on its menu item or button does; the same code runs, and a command that asks a question opens it in the window. A command listed with `<...>` takes a value (`value`: which block, which pin number); a command of a tool window or dialog runs only while that window is open, otherwise the answer names the command that opens it |

The menu item, the button and `ui_run` share one command: the table is
`Desktop/MainWindow.Commands.cs`, one line per command naming the controls that carry it.

There is one window per server, so `window=` may be left empty; a number that is not this
window's is refused. The tools used without a window (the tool tests) say so.
