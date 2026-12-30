<p align="center">
  <img src="src/assets/RetroSchematic.png" width="160" alt="RetroSchematic logo.">
</p>

# RetroSchematic

[![build](https://github.com/RetroCoreLabs/RetroSchematic/actions/workflows/build.yml/badge.svg)](https://github.com/RetroCoreLabs/RetroSchematic/actions/workflows/build.yml)
[![release](https://img.shields.io/github/v/release/RetroCoreLabs/RetroSchematic)](https://github.com/RetroCoreLabs/RetroSchematic/releases)
[![licence](https://img.shields.io/github/license/RetroCoreLabs/RetroSchematic)](LICENSE)
[![downloads](https://img.shields.io/github/downloads/RetroCoreLabs/RetroSchematic/total)](https://github.com/RetroCoreLabs/RetroSchematic/releases)

**[Documentation site](https://retrocorelabs.github.io/RetroSchematic/)** - the guides and file formats, beside a page for every chip and bus signal in the catalogues, generated from the catalogue files; built from this repository by `.github/workflows/docs.yml`.

**[RetroSchematic in the web browser](https://retrocorelabs.github.io/RetroSchematic/app/)** - every card in this repository, its drawing, original pages and board photos, with nothing to install; [what the page can do](src/RetroSchematic.Browser/README.md).

**RetroSchematic turns hand-drawn Norsk Data circuit drawings from the 1970s into a machine-readable list of chips and wires, and draws them again in either ND's own gate symbols or modern ones.**

[What it does](#what-you-can-use-it-for) · [Getting started](#getting-started) · [Quick start](#quick-start) · [Format](src/docs/FORMAT.md) · [About the drawings](#about-norsk-data-circuit-drawings)

![RetroSchematic on the NORD-10 sync modem card 2A50: the scanned drawing, the board photos with the gold-finger pin labels on both sides, the redrawn circuit, and signals traced across it with their details.](src/docs/images/readme/demo.gif)

## Why it exists

The only record of how many Norsk Data cards worked is a scanned drawing. The scans are hard
to read, the symbols are ND's own rather than the usual ones, and the OCR text of the drawing
pages is nonsense. Emulating a card, rebuilding it in KiCad or Logisim, or moving it onto an
FPGA all need the same thing first: every chip and every wire, written down once, with how sure
each reading is.

This repository holds that written-down form (one JSON file per drawing sheet), the scans it
was read from, and the tools that check and draw it.

## What you can use it for

- **Look at a card in a window** - the viewer draws a sheet in ND's 1976 symbols or modern
  ones, in a choice of colour themes. Wires go round chips, never through them, and signal
  values are coloured the way Logisim does it (1, 0, Z, unknown).
- **Trace a signal** - click a wire, pin, tag or list entry and every place the signal reaches
  pulses. The Details panel lists its pins, the chip that drives it, its drive type
  (open-collector, three-state), its description and where it leaves the card. Back and
  Forward work like a web browser (Alt+Left / Alt+Right, mouse side buttons).
- **See how a chip works** - each chip's pins, functions and behaviour come from its
  datasheet, with the page: truth table, output enable, which clock edge it latches on, and
  set/clear pins.
- **Edit a card** - read-only by default; in edit mode place chips, connect wires, make
  virtual buses and blocks (sub-circuits, like Verilog modules or KiCad sheets), and type
  signal descriptions. Everything can also be done through the MCP server.
- **See the connectors** - backplane and front connectors are drawn as parts and wired to the
  chips, with ND's bus signal names from the bus catalogues.
- **See the real card** - switch between the drawing, the original scanned page and photos of
  the board's front and back (the view switch at the right end of the page tabs, or F5-F8), each with its own zoom. File > Board info
  holds the board's facts (part number, print and ECO version, size, layers), its connectors
  and its switches with what each lever does; a `.rsx` file carries all of it, photos included.
  Board facts and photos can be imported from the ND PCB catalogue (`pcb.json`).
- **Find a chip on the board photo** - the Chips button (F9) draws a named box on every chip,
  placed by the board's position grid (13D, 7-8C-D); hover names the chip, a click picks it.
  Boxes and the board corners can be adjusted by hand. Board types are in
  `src/catalog/boards/` (NORD-10 card columns measured from photos of 26 boards).
- **Edge fingers on the PCB photos** - every gold finger of the card edge is labelled with its
  pin and signal, on both sides; hover for details, click to trace the signal. NORD-10 rule
  (proven on 2A50): finger k from the left is pin 2k on the component side and 2k+1 behind it
  (`src/docs/NORD10-EDGE-FINGERS.md`). The NORD-10 backplane - slots, bus wiring, IDENT/GRANT
  chains - is in `src/docs/NORD10-BACKPLANE.md`.
- **Whole cards with many pages** - one file holds a whole card (format version 3): every
  schematic page, with signals shared across the card. Page tabs (Page Up / Page Down), a card
  overview (F4), and off-page markers that jump to the page a signal continues on. The Original
  view follows the drawn page. Crowded pages can be split automatically (View menu).
- **Assisted reading of a scanned page** - on the Original view (F6), Analyse page marks chips,
  gates and position codes, offline with small trained networks (`src/models/`). Accept a find
  as a part and connect wire ends to pins by hand, or let an LLM do it through the MCP tools.
  Everything the networks find is inferred until accepted.
- **Settle pin numbers and position codes** - two AI readers read every pin number and position
  code of a page; rules join the answers, and the window asks you only about the uncertain ones
  (Check chip boxes, "to settle"). Chip info shows the chip at the picked box: its type and what
  it is, its pins by group with what is settled, the chip drawn by function or as the case seen
  from above, and what the same place holds on other chips of the type. A shortlist offers the
  pins not settled, and a number twice on a chip is warned about
  (`src/docs/settle-pins-and-codes.md`).
- **Choose how names look** - an active-low signal as `/NAME` (default), `~NAME`, or ND's own
  0/1 subscript. Settings can follow the file.
- **Check a sheet file** - `retroschematic check` refuses a file with an unknown format
  version, an unknown field, a pin on two wires, or a chip type not in the catalogue.
- **Draw a sheet to SVG** - `retroschematic render`.
- **Look up a symbol, chip or bus signal** - the symbol catalogue (`src/docs/SYMBOL-CATALOG.md`),
  the chip catalogue (`src/catalog/chips/`), and the NORD-10 and ND-100 bus signal catalogues
  (`src/docs/BUS-SIGNALS.md`).

## Sheet files

A sheet is one drawing page of one card. It is stored as JSON (`src/docs/FORMAT.md`):

| Ending | What it is |
|---|---|
| `.rsc` | the JSON as text |
| `.rsx` | the same JSON zipped, together with its original drawing pages and PCB photos |

Old `.json` sheets still open. Sheets live in one folder per machine under `src/sheets/`
(`nord-10/` and `nd-100/`, plus `demo/`). The app can register itself to open `.rsc` and `.rsx` files on
double-click (File menu, current Windows user only).

## Programs

| Program | What it is |
|---|---|
| `RetroSchematic.Cli` (`retroschematic`) | command line: check a sheet, write it as SVG, wire statistics |
| [`RetroSchematic.Desktop`](src/RetroSchematic.Desktop/README.md) (`RetroSchematic`) | the viewer and editor window; while it runs it is also the MCP server on `http://127.0.0.1:5720/mcp` (many clients at once, all on the window's open sheet) |
| [`RetroSchematic.Browser`](src/RetroSchematic.Browser/README.md) | the viewer as a web page, read-only: the desktop program's drawing control and picture view compiled to run in a browser, served as static files |
| `RetroSchematic.Mcp` (a library, no program of its own) | the MCP tools and the HTTP server code the window program runs: read, trace and change sheets with the same rules as the window (see [the viewer](src/RetroSchematic.Desktop/README.md#mcp-server)) |

## Status

Version 0.1.0, the first release, built for Windows, Linux and macOS (Intel and Apple
silicon) from a tag by `.github/workflows/release.yml`. Downloads are on the
[Releases page](https://github.com/RetroCoreLabs/RetroSchematic/releases); they are unsigned
(see Getting started).

- **One card is read:** NORD-10 sheet 2A50, the synchronous modem buffer card 1050. Every
  chip, gate and wire is read pin by pin, then re-read by a second reader, which corrected
  the clock of the receive interrupt enables. How its interrupts work is explained in
  `src/docs/2A50-interrupts.md`. Its passive parts (resistors, capacitors, switches, straps)
  and all 57 connector pins are in the file, with board photos of both sides.
- **A second card is being read:** ND-100 card 3207, the SCSI/floppy controller
  (`src/sheets/nd-100/3207-scsi-floppy.rsc`). It is not finished; what is read so far is in
  `src/docs/3207-reading.md`.
- **NORD-10 card edge and backplane:** which gold finger is which pin (proven on 2A50), the
  supply pins, and the backplane slots and IDENT/GRANT chains, with the places where ND's
  documents disagree listed (`src/docs/NORD10-EDGE-FINGERS.md`, `src/docs/NORD10-BACKPLANE.md`).
- **Assisted reading:** the page analyser marks chips, gates and position codes on a scan
  offline. It is a helper, not an automatic reader: on 2A50 it finds about 6 % of the
  connections (`src/docs/RECOGNITION-LEARNINGS.md`).
- **Pin numbers and position codes:** page 1 of card 1002 is the first page read this way: 404
  pin-number boxes and 30 codes. Of the 77 boxes to settle, 45 are done and 32 are left; some
  drawn pins have no box yet.
- **Symbol catalogue:** all 128 parts of ND-13.003.01, drawn in ND and modern style.
- **Chip catalogue:** 168 chip files from datasheets, with behaviour as data. A few have no
  behaviour, and say why: no datasheet was found, or the datasheet gives no logic function.
- **Bus catalogues:** NORD-10 (56 signals, with supply pins and line types) and ND-100 (68 signals, with the ND-120 names),
  plus connector files for the NORD-10 I/O card backplane, the ND-100 C plug, the ND-120 CPU's A
  and B plugs, and card 3207's A and B plugs and SCSI socket (`src/catalog/connectors/`).
- **Tests:** 1896, all passing (run 2026-12-02): 1791 for the libraries, 105 for the window. Run
  them with the command in Quick start. Known test problems are in `src/docs/BUGS.md`.
- **Board types:** NORD-10, ND-100 and ND-500 card grids (`src/catalog/boards/`), used to place chip
  boxes and edge-finger labels on the photos.
- **Outstanding work** (Verilog export, more cards,
  smaller downloads, a macOS app bundle) is in
  `src/docs/PLAN.md`.

## Getting started

This is for using the programs from a download, with no source code and no .NET install. To
build from source instead, see [Quick start](#quick-start).

### 1. Download and unpack

Open the [Releases page](https://github.com/RetroCoreLabs/RetroSchematic/releases) and take the
file for your computer. Each one unpacks to a single folder, `RetroSchematic-<version>-<platform>`.
`SHA256SUMS.txt` on the same page holds the checksum of every file.

| Computer | File |
|---|---|
| Windows (64-bit) | `RetroSchematic-<version>-win-x64.zip` |
| Linux (64-bit Intel/AMD) | `RetroSchematic-<version>-linux-x64.tar.gz` |
| Mac with Apple silicon (M1 and later) | `RetroSchematic-<version>-osx-arm64.tar.gz` |
| Mac with an Intel processor | `RetroSchematic-<version>-osx-x64.tar.gz` |

**Windows** - right-click the zip, Extract All, or in PowerShell:

```powershell
Expand-Archive RetroSchematic-<version>-win-x64.zip -DestinationPath .
cd RetroSchematic-<version>-win-x64
.\cli\retroschematic.exe --version
```

The programs are not signed, so Windows SmartScreen may warn the first time; choose
More info, Run anyway.

**Linux:**

```sh
tar -xzf RetroSchematic-<version>-linux-x64.tar.gz
cd RetroSchematic-<version>-linux-x64
chmod +x RetroSchematic cli/retroschematic
./cli/retroschematic --version
```

The `chmod` is only needed if your unpacking tool lost the executable flags; `tar` keeps them.
The window program uses X11 through Avalonia. Not checked on a plain Linux desktop yet: if it
will not start, the X11 and font libraries are the first thing to look at (on Ubuntu
`libx11-6`, `libice6`, `libsm6`, `libfontconfig1`).

**macOS** - unpack with `tar -xzf` as on Linux. The programs are
signed ad hoc but not notarised by Apple, so macOS blocks a downloaded copy until the
quarantine flag is removed. Run this once in Terminal, in the folder that holds the unpacked
folder (use `osx-x64` on an Intel Mac):

```sh
xattr -dr com.apple.quarantine RetroSchematic-<version>-osx-arm64
```

The macOS builds are made and signed on GitHub's Mac machines; they have not been started on a
Mac by us yet.

### 2. What is in the folder

| Path | What it is |
|---|---|
| `RetroSchematic` (`.exe` on Windows) | the viewer and editor window; while it runs it is also the MCP server for an AI assistant (section 6) |
| `cli/retroschematic` (`.exe`) | the command-line tool (in its own folder because on Windows and macOS its name would clash with the window program's) |
| `catalog/` | the chip, bus signal, connector, board and passive-part files the programs read |
| `models/` | the three small trained networks for reading a scanned page |
| `sheets/` | the sample sheets: `demo/demo-gates.rsc` and the NORD-10 card 2A50 in `nord-10/` (a build made after 0.1.0 also has the unfinished card 3207 in `nd-100/`) |

Each program is one self-contained file: nothing else to install. Keep the folder together -
the programs find `catalog/` and `models/` beside themselves.

### 3. Open the 2A50 sample

Start `RetroSchematic` (double-click `RetroSchematic.exe` on Windows), then File > Open sheet...
and pick `sheets/nord-10/1050-sync-modem-buffer.rsc`. The scanned drawing page and the board
photos are in the folder `1050-sync-modem-buffer-files` beside it (F5-F8 switch between them). File > Open the demo sheet opens
the small demo. A sheet can also be given on the command line:
`RetroSchematic.exe sheets\nord-10\1050-sync-modem-buffer.rsc`. (The window program from a
download has not been started by us yet on any system; the command-line tool and the MCP
server have, on Windows and Linux.)

### 4. Open your own sheets

File > Open sheet... opens any `.rsc` or `.rsx`, wherever it is kept. On Windows, File > Open
.rsc/.rsx files with RetroSchematic makes a double-click on such a file open it (for the
current Windows user only; it records where `RetroSchematic.exe` is, so run it again if you
move the folder). There is no file association on Linux or macOS yet.

**Which catalogue a sheet uses.** Every program looks for a `catalog` folder (one holding
`catalog/chips`) in this order:

1. the sheet's own folder, then each folder above it;
2. the program's own folder, then each folder above it.

So a sheet kept next to its own `catalog` folder (in a checkout of this repository, for
example) uses that one, and a sheet kept anywhere else uses the one in the download. The page
reader always uses `models/` beside the program.

**Newer catalogues.** The catalogue grows as cards are read. To update a download without a
new release, copy the folders `chips`, `signals`, `connectors`, `boards` and `passives` from
[`src/catalog/`](src/catalog/) in this repository over the ones in the download's `catalog/`.
Newer sample sheets are in [`src/sheets/`](src/sheets/) (the page scans and photos are stored with
Git LFS; download them from GitHub's file page, not as raw text).

### 5. The command-line tool

From the unpacked folder (Windows shown; on Linux and macOS use `./cli/retroschematic`):

```powershell
.\cli\retroschematic.exe --version
.\cli\retroschematic.exe check sheets\nord-10\1050-sync-modem-buffer.rsc
.\cli\retroschematic.exe render sheets\nord-10\1050-sync-modem-buffer.rsc 2A50.svg nd
```

`retroschematic` with no arguments lists every command.

### 6. The MCP server

The MCP server is part of the window program. **Start `RetroSchematic` and the server is on;
there is nothing else to start.** It listens on 127.0.0.1 only (nothing from the network can
reach it), at `http://127.0.0.1:5720/mcp`, with the MCP streamable HTTP transport, and it stops
when the window closes.

The port is `mcp.port` in the settings file `settings.json` in the `Settings` folder of
RetroSchematic's data folder (the same file the window's Settings tab edits; default 5720). The
data folder is `RetroSchematic` in your user folder, unless the pointer file `data-root.json` there
names another place; older versions kept the file in the roaming application folder, and the
window copies it over once. If the port is already taken - a second
RetroSchematic window, or another program - that window says so in its status bar and does not
serve; it never picks another port on its own. The first window keeps serving.

The tools work on the window's own state: the sheet open in the window IS the MCP open sheet.
`open_sheet` and `new_sheet` open the sheet in the window, an edit from a client shows in the
window at once and goes through the window's Undo, and the `window_*` tools answer from what the
window shows. `open_sheet` and `new_sheet` are refused while the window's sheet has unsaved
changes. Many clients can connect at once and they all share this one state (also one page
analysis and one simulation); tool calls run one at a time, in the order they arrive.

Register it with Claude Code (once, for every project):

```
claude mcp add -s user --transport http retroschematic http://127.0.0.1:5720/mcp
```

Other clients take the same URL as an HTTP (streamable HTTP) MCP server. Tested with a headless
window serving on a free port: two clients, one opens a sheet and the other and the window both
see it; an MCP edit shows in the window and is undone there; a second window on a taken port
says so and does not serve. The registration line above has not been tried with each client.
Give `open_sheet` a full path to the sheet. The tools are listed in
[the viewer's README](src/RetroSchematic.Desktop/README.md#mcp-server).

### Building from source instead

Clone the repository with Git LFS and follow [Quick start](#quick-start); the programs then
use `src/catalog`, `src/models` and `src/sheets` directly. A release is made by pushing a
`v*` tag: `.github/workflows/release.yml` runs every test, then builds the downloads above.

## Prerequisites

| # | Requirement | Needed for | How to check |
|---|---|---|---|
| P1 | .NET SDK as pinned in `src/global.json` | building | `dotnet --info` |
| P2 | Git LFS | the scans under `src/docs/sources/` | `git lfs version` |

## Quick start

```powershell
# from the src folder
dotnet test RetroSchematic.slnx -nodeReuse:false
dotnet run --project RetroSchematic.Cli -- check sheets\nord-10\1050-sync-modem-buffer.rsc
dotnet run --project RetroSchematic.Cli -- render sheets\nord-10\1050-sync-modem-buffer.rsc 2A50.svg nd
dotnet run --project RetroSchematic.Cli -- export sheets
ord-10A50-sync-modem-buffer-1050.rsc --kicad 2A50.net
dotnet run --project RetroSchematic.Cli -- export sheets
ord-10A50-sync-modem-buffer-1050.rsc --logisim 2A50.circ
dotnet run --project RetroSchematic.Cli -- export sheets\nord-10\1050-sync-modem-buffer.rsc --verilog 2A50.v
dotnet run --project RetroSchematic.Desktop -- sheets\nord-10\1050-sync-modem-buffer.rsc
```

Use `modern` instead of `nd` for modern gate symbols. `export --kicad` writes `2A50.net` and
`2A50.kicad_sch` (KiCad 9); `export --logisim` writes a Logisim-evolution 3.8 file;
`export --verilog` writes Verilog, and with a simulator script after the file name also a test
bench (`2A50_tb.v`) that drives the same pins at the same times and checks the same values.
All three refuse a sheet with an OPEN connection and list every one. The window has the same
exports in the File menu.

The Verilog is made from the chip files' behaviour, the same data the simulator runs: one
module per chip type, one top module per sheet. It runs as the simulator does, with four values
(0, 1, x = not known, z = not driven), so run it with Icarus Verilog (`iverilog -g2012`);
Verilator runs only 0 and 1 and is used to check the code (lint). Open-collector lines are a
wired AND with the pull-up giving the 1; three-state outputs give z while disabled; a chip with
no model is a module with the right pins and x on every output, and is listed. It is not yet a
form for an FPGA (src/docs/BUGS.md B30).

## Current limitations

- **Only one card is read so far.** A library of NORD-1, NORD-10 and ND-100 cards is planned.
- **KiCad export is connection-only.** The KiCad netlist has no footprints and the schematic
  has labels, not wires.
- **Logisim:** parts outside its TTL library are built from the chip files with gates and
  flip-flops; one-shots, memories, analog parts and chips whose logic reads their own output
  pins stay empty subcircuits, named with the reason (src/docs/BUGS.md B31).
- **Verilog** is for simulation, not yet for an FPGA (src/docs/BUGS.md B30).
- **Busy sheets still have long wires** - a large card like 2A50 draws correctly but is
  crowded; connector boxes and chips can be moved by hand.

## About Norsk Data circuit drawings

Norsk Data (Oslo, 1967-1992) built the NORD-10, ND-100 and ND-500 minicomputers. Their circuit
drawings use a house symbol set built from NAND and NOR boxes with straight lines only, a 0/1
subscript on every signal name for its active level, and a board position (column number, row
letter, such as 13D) for every chip. The symbols are defined in ND-13.003.01 "Circuit Diagram
Symbols" (July 1976), which is in `src/docs/sources/manuals/`.

## Documentation

- [The file format](src/docs/FORMAT.md) - fields, the version rule, how sure a reading is
- [Sheet 2A50 reading](src/docs/2A50-reading.md) - register-level reading of the sync modem card
- [Sheet 2A50 interrupts](src/docs/2A50-interrupts.md) - how LEV10 and LEV12 are raised and cleared
- [Sheet 2A50 against the catalogue](src/docs/2A50-catalogue-map.md) - every drawn element matched to its symbol and chip
- [Symbol catalogue](src/docs/SYMBOL-CATALOG.md) - every ND symbol, both styles, with chip data
- [Chip file format](src/catalog/chips/FORMAT.md) - pins and behaviour from datasheets
- [Bus signals](src/docs/BUS-SIGNALS.md) - NORD-10 and ND-100 bus, sources and where they disagree
- [The viewer](src/RetroSchematic.Desktop/README.md)
- [Importing a new card](src/docs/IMPORT-WORKFLOW.md) - the workflow from PDF pages to a
  checked card, in AI mode or by hand with AI on demand, and how read cards improve the models
- [Reading a card: the checklist](src/docs/READING-A-CARD.md) and
  [adding an unknown symbol](src/docs/ADDING-A-SYMBOL.md)
- [Settling pin numbers and position codes](src/docs/settle-pins-and-codes.md) and
  [checking a card by hand](src/docs/manual-verify.md)
- [The offline reader: what was learned](src/docs/RECOGNITION-LEARNINGS.md) and
  [how to run an improvement round](src/tools/recognition/README.md#running-an-improvement-round)
- [Plan](src/docs/PLAN.md) - outstanding work
- [Known bugs](src/docs/BUGS.md)

## Contributing

See [CONTRIBUTING.md](.github/CONTRIBUTING.md). Security problems go through
[SECURITY.md](.github/SECURITY.md), never a public issue.

## Licence

The code is MIT licensed - see [LICENSE](LICENSE). The scanned drawings and manuals under
`src/docs/sources/` and the scanned pages stored with each sheet (`src/sheets/*/*-files/sources/`)
are Norsk Data documents (card 3207's pages were scanned by Jonny Oddene for Sintran Data, 2024),
the chip datasheets the chip files quote belong
to their makers (Texas Instruments, National Semiconductor, SMC and others), and the PCB photos
under `src/sheets/` belong to their owner. None of them are covered by that licence.
