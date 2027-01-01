# RetroSchematic viewer and editor

A window that shows a sheet file the way `retroschematic render` writes it, and lets you click
on it: a part, a gate, a signal or a pin shows what it is in the side panel. In edit mode it
also places chips, draws wires and moves chips, and saves the sheet back to its JSON file. The drawing on screen
and the SVG file come from the same layout code (`RetroSchematic.Render/SheetLayout.cs`), so they
always match.

## The Details panel

The right-hand panel shows what is picked as cards with a header bar; click a header to fold a
card, and the fold stays while you pick other things.

- **A signal:** its name and active level, what it does (with where that is written and how sure:
  read, inferred or open), the electrical facts (drive type, driver, loads, pull-up, the
  resistors that pull it up or down - "pulled up by R1 (1k) to +5V" - and any conflict in a red
  box; an open-collector line with no pull-up resistor on the sheet gets a warning box), where
  else it goes (bus, connector, block levels), and a table of its pins. Click a pin row to
  centre the drawing on that pin.
- **A part:** board position, type, function, catalogue title and where it was read, then every
  pin with the signal on it and, in the "What it does" column, the pin's text from the chip
  file's datasheet (a pin with no text shows nothing). A chip with behaviour data also gets a
  **How it works** card, made from that data and never written by hand per chip: one sentence,
  a truth table per group of alike outputs (an input that does not matter is X; the first rows
  are the output-enable rows), and lines for the clock (up L->H, down H->L), the at-once preset,
  clear and load rules, and outputs read from stored bits. When alike outputs share inputs (the
  select pins of a 74153 or 74157) a box shows them in a band, "select (both halves)", over one
  column per half or section, every pin with the sheet's own signal name. A passive part
  (resistor, capacitor, switch block, strap, diode) also shows its kind, its value and tolerance
  as written on the drawing, and, for a part the drawing gives no name, the part it serves.
- **A connector, a bus or a block:** its facts and the list of signals on it.

In the part, connector, bus and block lists, clicking a row traces that row's signal, as a click
on its wire does. The panel only lays out facts that the library works out (`SignalInfo`,
`PartInfo`, `SignalList` in RetroSchematic.Render), and every colour comes from the theme.

## Back and Forward

Every pick, every trace started from the drawing, a list or the Details panel, and every
change of block level is a step in a history, as in a web browser. Back returns to the step
before, with its view; Forward goes again. Use the arrow buttons at the left of the toolbar or
at the top of the Details panel, Alt+Left / Alt+Right, or the mouse's side buttons. A new pick
after going back drops the steps that were ahead. Tab jumps between the places of a traced
signal are not steps. The tooltips name where the buttons go ("Back to 11D 7402").

## Start it

```powershell
# from the src folder
dotnet run --project RetroSchematic.Desktop -- sheets\nord-10\1050-sync-modem-buffer.rsc
```

The program is `RetroSchematic.exe`. With no file named it opens the sheet that was open last time.
File > Open the demo sheet opens `sheets/demo/demo-gates.rsc`, a small made-up sheet (not a
reading of a real drawing) with every kind of connection in it.

## Using it

| Do this | To get |
|---|---|
| File > New sheet | an empty design, in edit mode, for a NORD-10 card, an ND-100 card, or a bus not known yet (a warning until it is set in Settings, This sheet) |
| File > Open sheet (Ctrl+O) | open another sheet file (`.rsc`, `.rsx` or an old `.json`), read-only |
| File > Save sheet / Save sheet as | write the sheet as nd-netlist JSON, with every position |
| File > Save as SVG | the drawing as shown, as an SVG file |
| File > Export PNG | the whole sheet as a picture, twice the drawing size |
| File > Export to Verilog | the whole design as Verilog that runs as the simulator runs it (0, 1, x, z and the delays; for Icarus Verilog) |
| File > Export to Verilog for an FPGA | the synthesisable form for an FPGA tool (Verilator, Yosys): two values, no delays, stored bits as clocked registers, each line a multiplexer of its enabled drivers. Parts that cannot be built this way (one-shots, analog parts, parts with no behaviour) are empty modules, and every level the sheet does not give is an input of the top module; the command line prints both lists (`export --verilog OUT.v --synthesis`) |
| Edit > Edit mode | switch between read-only (every change refused) and edit mode |
| Edit > Undo / Redo | step back and forward through changes |
| View > Show pin numbers / Show board positions / Show port arrows | hide or show them (the toolbar buttons too) |
| View > Show buses, or its toolbar button | off: buses hidden and every member drawn with its own wires and name tags. Display only - the sheet keeps its buses |
| View > Settings (Ctrl+,), or the gear button | every display option, as a default for all sheets and for this sheet (see below) |
| Search box | lists matching parts, signals and pins (write a pin as 11D.3) |
| View > ND 1976 symbols / Modern symbols | switch the symbol set; what is picked stays picked |
| View > Fit to window | the whole sheet in view |
| View > Layout | the sheet's named layouts: tick one to show it; every move goes to the one ticked. New empty layout (every place drawn automatically), Copy this layout, Rename this layout, Delete this layout. The connections are the same in every layout; each keeps its own chip, gate, box, port, wire, label and bus places (docs/FORMAT.md, "Several layouts"). Each change is one undo step and works read-only too |
| View > Theme | Light, Dark, Solarized Dark, Nord, Retro Green, Amber CRT, Synthwave '84, High Contrast |
| Mouse wheel | zoom round the pointer |
| Right or middle button drag | move the sheet |
| Left click | pick a part, gate, signal or pin; its details show on the right |
| Parts / Signals lists | pick by name: the same as a click on the drawing (a signal is traced), and the view moves to show it |
| Rest the pointer on a signal | after about 400 ms: its name, what it does, its drive and the pin that drives it |

Colours: what was READ off the drawing is in the theme's ink colour, anything INFERRED is in
its own colour, anything OPEN (not known) in another, and the picked item is in the theme's
selection colour. A wire is as sure as the less sure of the two pins it joins.

The title bar says which machine bus the sheet is for (NORD-10, ND-100 or unknown bus); that
choice picks the bus-signal and connector catalogues.

**Connectors.** The card's connectors are boxes beside the chips: the backplane (`P`) and a
front connector (`F`), one row per pin in pin order with the pin number, the signal's name and,
when the catalogue names that pin differently, its name too (`/IOXE = BIOXE`). A NORD-10 card
has one row of gold fingers, its single edge connector, so its pins are plain numbers and the
box says "Backplane (pins 0-99)". On an ND-100 card a pin whose plug letter is not known shows
`?.32` and the box says "connector not known"; `A.32` means plug A, pin 32. Click a pin to trace its signal like any chip pin. Each box
goes left or right of the chips, on the side and at the height where its wires are shortest,
with its pins facing the chips; bus lines such as BD0..BD15 join a short piece of the bus right
beside the box. In edit mode, drag a box by its body to put it somewhere else; the place is
saved in the sheet (MCP: `move_connector`, which can also set the pin side).

**Signal facts.** Picking a signal or one of its pins shows everything known about it on the
right: what it does and where that is written (the sheet's own text, else the bus catalogue's),
the drive type worked out from the chip catalogue (with a warning for mixed drivers and a
CONFLICT line when the file says something else), the driving pins, the loads, and every pin
like `13C.7  74153 1Y  output`. Over a chip pin the hover also gives what the pin does, from
the chip file (`13C.1 1G: strobe of section 1, active low; ...`). In edit mode the panel also has fields for the description, its
source and the notes, and a **Signal** editor: the name, the subscript (1 active high, 0 active
low, none), the drive (normal output, open-collector shared, open-collector high voltage,
three-state bus, no driver, or not known) with how sure it is, and the pull-up. A picked part gets
an **Edit part** box: how sure the part is (read, inferred, open), and a pin of it with how sure
that pin is. Each save is one undo step; the file's rules are checked first (a pull-up only on an
open-collector line) and a refusal shows its reason in the status bar.

## Views: drawing, original page, board photos

The view switch at the right end of the page tabs has the view buttons (also View menu, F5-F8):

| Key | View | Shows |
|---|---|---|
| F5 | Drawing | the drawing worked out from the netlist |
| F6 | Original | the original schematic page the sheet was read from; a page picker appears when there are several |
| F7 | PCB front | the photo of the component side |
| F8 | PCB back | the photo of the solder side |

A card with no photo of a side in its own files shows the photos it links in the ND PCB catalogue
instead. They are fetched from the catalogue's web site when the view is opened, each once while
the window is open; the picker lists them when there are several. The site's address is
`catalogue.webAddress` in Settings (default `https://ndlib.hackercorp.no/pcb/`). When a photo
cannot be fetched the view says why and shows nothing in its place. The photo tools (corners,
chip boxes, rows) work on photos in the card's files only.

| Shift+F5 | Whole card | every block on one plane, read-only; a block's corner switch folds it, the Blocks list ticks blocks on and off (remembered per card), the arrows step between the shown blocks. Input ports are listed on a frame's left edge, the others on its right; wires join the ports that carry the same signal, and a signal whose ends lie far apart (or that has no clean path) gets a name tag at each end instead. A click on a wire, tag or port name traces the signal in every block. The search box finds parts, signals and pins in every block. Opened in edit mode, the plane takes two moves and nothing else: drag a frame by its header to put the block there (saved in the sheet, `layout.blocks`; the MCP tool `set_block_offset` does the same), or drag a chip inside a frame (it moves on the block's own page too: one set of positions). Undo and redo work; every other change is refused until you leave the view |

View > Show the scan behind the drawing draws the sheet's original page, faded, under the
drawing to compare. The sheet keeps no corners or scale for its pages, so the page is fitted to
the drawing's frame (its shape kept, centred) and the status bar says the lining up is
approximate. A sheet with no original page says so and the switch stays off.

Every view zooms with the wheel, moves with a drag and fits with Ctrl+Enter or the Fit button,
and keeps its own zoom when you switch away and back. The pages and photos are the sheet's
`sources` and `photos` (see `docs/FORMAT.md`): inside the file for a `.rsx`, linked beside it
for a `.rsc`. A PDF page is shown at 150 dpi. When a side has several photos (2A50 has the
old and the new board), a **Photo** picker above the PCB views chooses which one is shown; each
side keeps its own choice.

**Chips** (toolbar, or View > Chip boxes on the photos, F9) draws a see-through box with its
position name on every chip and switch block of the PCB photos: dashed when it is the grid cell
of the position code, solid when the box was set by hand. Even with the boxes off, hovering a
chip shows its position, type and function (tooltip and status line) and outlines it; a click
picks it as a click on the drawing does (Details, trace, Back and Forward). On the solder side
the grid is mirrored. The grid is placed on a photo by the board's four corners: saved in the
sheet when set by hand, else found in the photo, else the whole picture. **Corners** shows that
outline. In edit mode, drag a corner handle to where the board's corner is (saved for that
photo), drag a chip box to move it, drag a box corner to size it, or Shift and a box corner to
turn it; a box changed by hand is saved in the sheet and wins over the cell. Each change is one
undo step. See `docs/FORMAT.md`, "pcb".

**Assisted reading** (Original view, the bar above the page). **Analyse page** runs the page
analyser on the page shown: offline, on the CPU, a few seconds (models in `models/`, described in
`models/README.md`). It draws a box on every chip, gate, passive part, circled backplane pin,
net-label diamond and wire dot it finds, with the position code it read on a tag: solid (success
colour) when it is sure (detector at least 0.6 and a code read at the symbol), dashed (warning
colour) when not. Every find is a guess. Click one: the find bar shows what it is, the code read
and the chip type matched in the catalogue, both editable, and **or link to** an existing part.
**Accept** (edit mode) stores the box as the part's symbol box on the page (format version 3,
`symbolBoxes`, `docs/FORMAT.md`): the part at the code is used when there is one (a second gate of
a package goes on its next gate), else a new part of the type is made there, confidence inferred.
An accepted box is drawn in the accent colour with its part name and the find disappears.
**Wire assist**: click a wire end next to an accepted part's box; the pin bar lists the chip's pins
(number and name) from the catalogue; pick the pin the wire ends on and name the signal (or
another pin) it goes on; **Connect** puts the pin on it and keeps the signal's name in the bar, so
the next wire end joins the same signal. Each accept and each connection is one undo step.
In the find bar, **Pin or text** ties an accepted circle to the connector pin it names (`P.32`)
and **Signal** ties a diamond to the signal it names (a signal on the card).
**Boxes by hand** (edit mode): with **Draw box** on, drag a box round a symbol; the box bar asks
for its kind, part (the part picked in the drawing is offered), gate, pin or text, and signal;
**Store** keeps it as a symbol box drawn by hand. A drag inside a stored box moves it, a drag at
its corner sizes it (the far corner stays). Click a box to pick its part (as a click on the part
in the drawing) and to change its fields in the box bar; **Remove** deletes it. Each store, move
and size is one undo step.
**Kept analysis**: every run is kept with the sheet (`docs/FORMAT.md`, "Kept page analyses") and
shown again when the page is opened, without a new run; a kept run made from another picture,
model file, analyser version, grid or catalogue is refused, the status line says why, and
**Analyse page** runs it again. The
analyser reads about half the position codes and does not read pin numbers, so wires are always
connected this way, by a person (or by an agent through the MCP tools below).

## Cards with pages

A card with pages (format version 3, `docs/FORMAT.md`) keeps every schematic page of the card in
one file. Only the top level has pages; inside a block the drawing is one page.

- **Page tabs** above the drawing: a **Card** tab first (the card overview), then one tab per
  drawn page with its id and title. A click draws that page. The tabs are hidden on the
  Original view and the PCB photos.
- **Card overview** (View > Card overview, F4, or the Card tab): the card's title and board,
  each page with its title, sheet number, chips and parts and the original page it was read
  from (a click draws it; a split page lists its drawn pages under it), and the board photos.
- **Page Down / Page Up** (also View > Next page and Previous page) step to the next or
  previous drawn page, and stop at the first and last; from the overview they go to the
  drawing. A page change is a step for Back and Forward, and the view fits the new page.
- **Off-page markers**: a signal that goes on to another page has, after its name label, a
  small box naming those pages (`p. 2, 3`). A click on it goes to the next of them and picks and
  traces the signal there. A connector box is drawn on every page its pins' signals reach, each
  time with that page's pins only.
- **The Original view follows the page**: it shows the original page the drawn page was read
  from, unless **Pick by hand** is ticked above it.
- **View > Split crowded pages automatically**: off, one drawn page per original page; on, a
  page with more than 16 chips is drawn as several pages (`1.1`, `1.2`, ...), grouped by the
  signals they share, never more than 16 chips on one (a register group the split keeps whole
  can be more, and is named in the `pages` report). The setting is saved with the card (undo
  works); the signals never change.
- **File menu, in edit mode**: **Convert to a card with pages** (a sheet without pages becomes
  page 1 with every part; nothing connected changes), **Add a page...** (an empty page at the
  end; chips placed while it is shown go on it), **Put the picked part on page...** (asks the
  page's id). Each is one undo step; save to keep it.

The MCP tools for pages: `convert_to_pages`, `list_pages`, `add_page`, `set_page_info`,
`set_part_page`, `set_page` (the page the other tools work on), `get_page` (a drawn page's
parts, connector boxes and the signals that cross to other pages), `set_page_layout`
(`as-original` or `split`) and `page_stats`. On the command line, `retroschematic to-pages
<sheet> [out]` turns a version 1 or 2 file into version 3 with one page, and `retroschematic
pages <sheet> [--limit n]` lists the drawn pages and measures both layouts (chips, parts, wire
length, crossings, labels and off-page markers per page) with the split at n chips (16 when
not given).

## The board

With nothing picked, Details shows the **Board** card: title, machine, card and part numbers, print and ECO
versions, size, layers, connectors, pages, photos and switches. **File > Board info...** (or the
card's button) opens the Board window, where in edit mode you change those facts, document each
connector (for an ND-100 card the plugs A, B and C each on their own, "not used" allowed), and
import, replace or remove original pages and photos (with thumbnails; for a PDF it asks which
pages). A `.rsc` links an imported file where it is; a `.rsx` keeps it inside, and **Save as
.rsx** packs every linked file into the one file (a PDF page as PNG at 300 dpi).

**File > Import board info from the ND PCB catalogue...** (edit mode) asks for `pcb.json` and
the board's part or card number (filled in from the sheet) and fills the board facts, copies
the board's component- and solder-side photos into the sheet, and puts the catalogue's switch
text on the switch blocks it names, each with the catalogue and the board's web page as the
source. It is one undo step. The catalogue itself is only read.

The switch blocks (2A50: 15E device address, 1E ident code) are listed at the end of the
Parts list. Picking one shows what each lever sets and what "on" means, each fact marked
read, inferred or open; in edit mode an editor under Details changes them.

## Settings

Settings opens as a tab beside the drawing; its Display section has two columns. **Defaults for all sheets** are kept by the app.
**This sheet** values are saved in the sheet file (its optional `display` section, see
`docs/FORMAT.md`); each can be "Use default". When a sheet is opened its own values win.
Changing a value for this sheet marks it as changed, so it needs saving; it never changes what
is connected. The View switches change the defaults.

| Option | Choices |
|---|---|
| Active-low signal names | /NAME (default), ~NAME, or NAME with ND's subscript 0/1. Active-high is plain NAME; a signal with no level is plain in every style. Search finds a signal typed in any style |
| Symbol style | ND (1976 manual) or modern |
| Theme | any of the themes |
| Machine bus | this sheet only: NORD-10, ND-100 or unknown (a warning) |
| Show pin numbers, board positions, port arrows, buses | on / off |
| Trace pulse | on: a traced signal pulses; off: it is shown still |
| Line width | how thick every line is drawn: 0.5 x to 3 x the normal widths (chip and gate outlines are 1.7 x a wire) |

`retroschematic render` takes the same choices on its command line: `--theme <name>`,
`--no-buses`, `--names slash|tilde|subscript`. The window itself takes only a sheet file.

## Tracing a signal

Click anything that belongs to a signal - a wire, a name tag, a pin, a bus entry or bus member
name, or a port of a block - and every place the signal goes lights up and pulses in the trace
colour, once a second, while everything else is dimmed. This works with the Select tool and in
read-only mode; the Trace tool does the same. A click on a chip body or the paper clears it.

- The bus a signal runs along is shown with it.
- Where the signal goes into a block, a pulsing ring sits on the block's edge; double-click
  that port to follow the signal inside (the same signal is then traced there).
- Tab centres the view on each place in turn (pins first, then the block entries); Shift-Tab
  goes back.

## Simulating the sheet

The tool row's Simulate group runs the logic simulator (`LogicSim`, the same engine as the MCP
`sim_*` tools) on the sheet shown:

| Button | What it does |
|---|---|
| Run | starts the simulation if none runs, then moves time on by itself: 10 ns every 100 ms |
| Pause | stops time; the values stay on the drawing |
| Step | moves time on by 10 ns (starts the simulation first if none runs) |
| Reset | ends the simulation: the colours go, editing comes back as it was; the next Run or Step starts again at time 0 |
| Plot | opens the signal plot window (below) |

While it simulates the sheet is read-only (Edit mode is refused until Reset). A click on a
connector pin or on a signal (wire, name or tag) sets it to 1, a second click to 0; the status bar
says what was set. A signal is a test input then: what drives it is overruled. Chip pins cannot
be set. The status bar shows the time and how many signals are X.

Each signal's wires, tags and name take its value colour. The colours are the theme's
(`SchematicTheme` in RetroSchematic.Render, so screen and file use one table):

| Value | Light | Dark | Solarized Dark | Nord | Retro Green | Amber CRT | Synthwave '84 | High Contrast |
|---|---|---|---|---|---|---|---|---|
| 0 | #006400 dark green | #2E9B2E | #2E9B2E | #3FA34D | #2E9B2E | #2E9B2E | #2E9B2E | #00A000 |
| 1 | #00A000 bright green | #66FF66 | #66FF66 | #8FE38F | #66FF66 | #66FF66 | #66FF66 | #00FF00 |
| X (not known) | #757575 grey | #9A9A9A | #93A1A1 | #A3ABB9 | #9A9A9A | #B0B0B0 | #B893CE | #C0C0C0 |
| Z (nothing drives it) | #2828FF blue | #7A9BFF | #6C9BE8 | #88C0D0 | #7A9BFF | #7A9BFF | #36F9F6 | #00A0FF |
| conflict (two drivers fight) | #E00000 red | #FF5050 | #FF5A4F | #FF6B6B | #FF4040 | #FF4040 | #FE4450 | #FF3030 |

0 is always the darker green and 1 the brighter one (Logisim's idea); every colour is at least 3
to 1 against its theme's paper (`MainWindowTests.SignalValues_AreReadable_OnEveryThemesPaper`).

Pick a signal while simulating and Details gets a **Simulation** card: its value and the time,
and for an X the first causes the simulator finds walking back from it ("Why unknown": a part
with no model, an open connection, a line nothing drives, a conflict).

**Signal plot** (Plot button): a logic analyser view. Tick signals in the list on the left; each
gets a row with its level over time, read from the simulator's change record (the record the VCD
file is written from): 1 high, 0 low, Z on the middle line, X a filled band. Run, Pause and Step
are on its own bar too. Zoom in, Zoom out and Fit change the time scale; the bar under the plot
scrolls through time, and the plot follows the latest time while it is scrolled to the end.

**Simulate > Logic only**: off, each chip output changes after its datasheet delay; on, every gate
switches at once, in order, with no times (one-shots and delay lines then show X and say they
need delays; races are not shown). Changing it starts a running simulation again at 0.

**Simulate > Bus panel**: drives the card's bus. The bus box starts as the sheet's bus (NORD-10 or
ND-100) and picks the bus catalogue; a bus that is not the sheet's is refused. Address and Value
take 0x hex, 0o octal, 0b binary or decimal. Set address drives the address lines (BA on
NORD-10, BD on ND-100, where address and data share the lines), Set data drives BD, Let data go
stops driving BD so the card's own answer can be read, Read data reads BD as a number with its X
and Z bits named, Strobe pulses one bus signal (IOXE) for the time in ns. Write and Read play the
IOX cycle the bus catalogue writes down (NORD-10 from ND-06.004.01, ND-100 from ND-06.016.01;
docs/BUS-SIGNALS.md): address, data and strobe in order, waiting for the card's answer. A card
that does not answer shows the failure at the bus timeout (NORD-10 5 us, ND-100 8 us).
Every button runs simulator script steps (docs/MCP-COVERAGE.md), so the drawing colours and the
signal plot follow.

## Editing

Switch on Edit > Edit mode first; a sheet always opens read-only.

Blocks can be looked at in read-only mode too: double-click an instance box (or right-click >
Open) to see its inside; the bar above the drawing shows where you are (Top > U2
(read-multiplexers)) and goes back up, as does Up one level. View > Show port arrows (and its
toolbar button) draws an arrow on every port pin: into the box for an input, out for an output,
both ways for an inout; the choice is remembered.

| In edit mode | Does |
|---|---|
| Pick a chip in "Chip to place", click on the sheet | places it there, at the first free board position (1A, 2A, ...); Esc stops placing |
| Drag from one pin dot to another | connects the two pins: a new signal, or the free pin joins the other's signal |
| Drag a chip | moves it; only the drawing changes, not the signals. A dashed outline shows where it goes; it moves when you let go. A wire whose path is kept by hand stretches to follow: its bends stay and only the end pieces change (a step is added where needed, never a slanted line) |
| Drag a straight piece of wire across | slides that piece sideways; the pieces on each side stretch, and a dashed outline shows the result while you drag. On release the signal's path is kept as drawn (a routed wire becomes kept this way); one undo step. A path that would run through a chip, a label or along another wire is refused and nothing changes |
| Alt and drag a gate of a chip with several gates | moves that gate alone to a place of its own (saved in the sheet, `gates[].place`); it is drawn there with its chip's board position over it, and a wire kept by hand on its pins follows. Drag it again (no Alt) to move it on. A chip keeps at least one gate in its frame; moving the chip leaves such a gate where it is |
| Delete | deletes the picked chip or signal, or takes the picked pin off its signal |
| Edit > Add passive part | a small dialog: type (R, C, C-POL, D, STRAP, RN-SIP-n, SW-DIP-n), the name on the drawing, or the part it serves when the drawing gives none, value and tolerance. The same call as the MCP tool `add_passive`; a refusal is shown in the dialog. A part with no place of its own is drawn under the part it serves, also when that is a switch block |
| Edit > New bus, or the Bus button | name a bus, tick its signals (a filter box, and a pattern box such as BD*_0 or IDATA0-7), OK, then click out its path on the sheet; click the last point again or press Enter to finish. Drawing only: connections never change |
| Pick a bus | the Bus members panel: add or remove a signal, redraw the path, delete the bus |
| Ctrl-click chips, or drag a box round them on empty paper | picks several chips and instances at once |
| Edit > Make block, the Make block button, or right-click > Make block | asks a name and shows the ports it will get (every signal that crosses the edge; numbered ones become one bus port), each name editable; the picked parts become one instance box. Connections never change |
| Drag a picked chip onto an instance box | moves it (and the rest of the group picked) inside that block; one undo step |
| Drag an instance box, or a connector box by its body | moves it (dashed outline while dragging); kept wires on its pins stretch to follow |
| Drag a port pin of an instance box | drop it on any edge of the box: the port goes to the edge nearest the drop point, between the ports drawn before and after that point (a small dashed square shows where while you drag). Every port on that edge then keeps its place; kept wires and placed labels on the moved pins follow. A click without a drag only shows a hint in the status bar; open the instance to connect inside it |
| Drag a signal's name label (the diamond and name at a pin) | puts that label somewhere else, saved in the sheet (`layout.labels`): a line runs level from the pin, then upright to the label. A dashed outline shows where it goes. A place on a chip, a box, a text, another pin or another label is not used: the label stays at its pin and the status bar says why. A placed label moves with its chip |
| Right-click a port pin of an instance | put the port on another edge of the box, or one place earlier or later along its edge (drawing only) |
| Right-click an instance > Dissolve into this level | puts its inside back on this level |

A pin is on one signal only: joining two pins that are already on different signals is refused,
and the reason shows in the status bar. A chip's gates come from the plain-gate formulas in its
catalogue file; a chip without them (7474, counters) is drawn as a list of its pins.

All of this is done by `RetroSchematic.Render/SheetEditor.cs` (the changes) and `EditTool.cs`
(what a mouse press or drag means); the window only passes the mouse and keys on.

## MCP server

The MCP server is part of this program: **start the window and the server is on**, at
`http://127.0.0.1:5720/mcp` (127.0.0.1 only; `mcp.port` in the settings file picks another; see
the main README, section 6). It stops when the window closes. If the port is taken (a second
window, or another program), the window says so in its status bar and does not serve. The tools
work on the window's own open sheet: `open_sheet` opens it in the window, an edit shows at once
and undoes with the window's Undo, and every client sees the same sheet (tool calls one at a
time, on the window's UI thread; `MainWindow.Mcp.cs`, the tools in `RetroSchematic.Mcp`). Tools: `new_sheet` (with the machine bus: nord-10, nd-100 or unknown), `open_sheet` (read-only unless `edit` is true),
`set_edit_mode`, `list_parts`, `list_nets`, `place_part`, `move_part`, `connect_pins`,
`disconnect_pin`, `delete`, `create_bus`, `set_bus_path`, `add_bus_member`, `remove_bus_member`, `delete_bus`, `list_buses`, `make_block`, `dissolve_block`, `enter_block`, `leave_block`,
`list_blocks`, `list_instances`, `set_port_position`, `place_port`, `set_label_place`, `get_signal_info`, `set_signal_description`, `undo`, `redo`, `save_sheet`, and for assisted reading `analyse_page`,
`accept_find`, `set_symbol_box` and `connect_pin_on_page`. These are the main ones; the server has many more
(board facts, pages, photos, passives, lookups, checks), listed in
[MCP coverage](../docs/MCP-COVERAGE.md). It uses the same `SheetEditor`, so the
rules are the same as in the window.

The `window_*` tools ask this window what it shows: the window keeps a record of the view, the
pick, the Details and status text and the problems on screen, and answers them directly in the
same program (nothing is written to a file). `window_picture` gets a PNG of the drawing area drawn by the window
itself, never a screen capture. See [MCP coverage](../docs/MCP-COVERAGE.md), the window tools.

## Themes

The window is built on RetroFrame, the shared frame of every Retro program, so its themes are
RetroFrame's and every Retro program looks the same under one theme name. The theme is picked in
Settings > Appearance or with the theme button in the bottom row; it applies at once and is saved
in `ui-settings.json`. The drawing has colours of its own (paper, ink, chip frame, inferred, note,
picked item, the five simulated values and the four pin groups), added to every theme by
`Themes/DrawingColours.cs` from three fixed sets: Light, Dark and High contrast, taken from
`SchematicTheme` (see Simulating the sheet). The user can make one set of their own for each of the
three in RetroFrame's theme editor; it is saved in the data folder's `Themes` folder.

## Where the files are

Everything the window keeps is in RetroSchematic's data folder: `RetroSchematic` in your user
folder, unless the pointer file `data-root.json` there names another place (UI style guide section
17). `Settings\ui-settings.json` holds the choices made in the window (theme, display defaults,
recent sheets, the size and place of each tool window), `Settings\settings.json` the fixed numbers
the command-line tool and the MCP server read too, and `Themes\` the user's own themes and drawing
colours. Older versions kept the two settings files in the roaming application folder: at the first
start they are copied over once, when there is room, and the old files are left where they are.

## Tests

`tests/RetroSchematic.Desktop.Tests` opens the real window without a screen, draws it, and
counts pixels: the drawing area must show the theme's paper and ink colours, and must change
when the theme changes. The window's logic (picking, details text) is tested without a window
in `tests/RetroSchematic.Tests` (`SheetSessionTests`, `SheetEditorTests`, `EditToolTests`,
`DemoSheetLayoutTests`, `McpToolTests`).
