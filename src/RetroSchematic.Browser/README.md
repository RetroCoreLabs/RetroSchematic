# RetroSchematic in a web browser

The viewer as a web page: the same Avalonia drawing control and picture view as
[the desktop program](../RetroSchematic.Desktop/README.md), compiled to run inside a browser.
The page is only static files, so it can be served from GitHub Pages or from any folder on a web
server. A card opens read-only; in edit mode the changes stay in the page, and Download card
saves the changed card file to the reader's computer.

It runs at <https://retrocorelabs.github.io/RetroSchematic/app/>, with every card of this
repository.

The controls are not copied: the project links the desktop program's own source files (the
drawing control, the picture view, the Details panel, the list rows, the style and icon files),
so a change there is a change here. The frame round them (left panel, tab strip, right panel,
bottom row, theme button) is RetroFrame's, as in the desktop program.

## What it shows

| Do this | To get |
|---|---|
| Pick a card in the picker in the title row (card number and title, under a heading for each machine) | the card's drawing, laid out by the same code as the desktop program |
| Type in the search box beside the picker (a card number, or words of the title, the machine or the file name) | the picker keeps only the cards that hold every word; Enter opens the first |
| Pick an entry in the filter between the search box and the picker | the picker keeps only the cards that have come that far: drawn, chips placed and not wired (the card has its chips from the checked boxes and no wire yet), not drawn with the chips checked on the scan, not drawn with chips marked but not all checked, not drawn with a scan only, or nothing yet. Each entry shows its number of cards, and a drawn card has "(drawn)" at the end of its row, one with chips and no wires "(chips placed, not wired)". Such a card also says so in a line at the top left of its drawing |
| Open a card that is not redrawn yet (no parts, no blocks and no wires in its file) | a note on the empty drawing that says so, with a button that shows the card's scanned original page |
| Click a page tab | that drawn page of the card |
| Pick an entry in the picker at the right end of the tabs | the drawing, one of the card's original pages, or a photo of the board |
| Left click on the drawing | pick a part, gate, signal or pin; its facts show in **Details** on the right |
| Double click on a block's box | the inside of that block; **Up one level** goes back |
| The line at the top left of the drawing (a card drawn in blocks) | where the view is: the card, then each block entered, the level in view in bold; a click on an earlier part goes back up to it |
| Drag over a text (the status line, the Details panel, the notes and the texts of the panels), then Ctrl+C | copies the text |
| **Whole card** | every block of the card that holds chips, drawn on one plane |
| A tick under **Blocks on the plane** (right panel, whole-card view) | that block drawn in full, or folded into a small box; **Show all** and **Fold all** set every tick |
| Point at a chip on a board photo | its box, position, type and what it does (in the tip and the status line) |
| Left click on a chip on a board photo | pick that chip, as a click on the drawing does; the photo stays in view |
| **Chips** (with a board photo in view) | a box with its position code on every chip of the photo |
| **Corners** (with a board photo in view) | the board's outline on the photo; the status line says whether it is saved with the card or found in the picture |
| **Fingers** (with a board photo in view) | the gold fingers of the card edge with pin number and signal; point at one for what it does, click to pick and trace its signal |
| **Grid** (with a board photo in view) | the board's grid: column numbers and row letters. Rows the card has not saved are marked with a question mark, and the status line says what they come from |
| **Board info...** in **Details** (nothing picked) | under it: the board's description, and a row for every original page and photo with a **Show** button |
| **Edit** | the drawing takes changes, as in the desktop program's edit mode (the same pointer handling): drag a part to move it, drag from a pin to a pin to connect them; **Undo** and **Redo** step back and forward |
| **Edit** with a board photo in view | the photo takes changes by dragging, as in the desktop program: a corner of the outline (**Corners** on), a row line of the grid (**Grid** on, on a photo of the component side), the row of gold fingers sideways (**Fingers** on), a chip box (**Chips** on: inside it to move it, at a corner to size it, at a corner with Shift to turn it). Each is saved in the card when the drag ends; **Undo** takes it back |
| **Delete** (edit mode) | removes the part, wire or signal that is picked |
| The **Place chip** picker (edit mode) | pick a chip type, then click on empty paper: a chip of that type is placed there with the next free position code; **(none)** goes back to picking |
| **Turn chip** (edit mode, a chip picked) | a small menu: draw the chip turned round, never turn it, or let the layout decide |
| **Fix wire** / **Route again** (edit mode, a signal picked) | Fix wire keeps the signal's wire path as it is drawn now, so it is saved with the card; Route again lets the program route it by itself again |
| **Draw wire** (edit mode) | draw a wire path by hand on the drawing |
| **Passive part** (edit mode) | asks under the drawing for a resistor, capacitor, diode, strap, resistor pack or DIP switch: its type, its name or the part it serves, its value and tolerance |
| **New bus** (edit mode) | asks under the drawing for the bus name and its signals (tick them, or tick by pattern such as `BD*_0`); after OK, click out the bus's path on the drawing, and click the last point again to finish |
| **Make block** (edit mode) | makes a block from the picked parts (Ctrl-click them, or drag a box round them): asks under the drawing for the block's name and shows the ports it gets, each name editable |
| The signal fields under Details (edit mode, a signal picked) | the signal's name, its subscript (1 = active when high, 0 = active when low), what drives the line and how sure that is, and its pull-up; **Save signal** stores them, and a change the card file's rules refuse is said on the status line |
| The part fields under Details (edit mode, a part picked) | how sure the part's reading is and a note on it (**Save part**); for one of its pins, how sure that pin is and a note on it (**Save pin**) |
| The signal text fields under Details (edit mode, a signal picked) | what the signal does, where that is read (the drawing, a manual, a reading document, or inferred; the document and the place in it), how sure it is, function tags and notes; **Save signal text** stores them |
| The bus panel under Details (a bus picked) | the bus's signals in a list; **Add** puts the signal typed in the box on the bus, **Remove picked** takes the picked one off, **Redraw path** lets the path be clicked out again, **Delete bus** removes the bus and leaves its signals |
| The switch fields under Details (edit mode, a switch block picked in the Parts list or on a photo) | what the block sets, the bit a lever that is on gives, the usual setting, and for each lever its signal, its bit and how it is set; **Save switch** stores them |
| Right-click on the drawing | a menu: **Make block...** when parts are picked, **Open** and **Dissolve into this level** on a block, the edge and the place along it on a port pin of a block, **Up one level** inside a block |
| **Board facts** (edit mode) | under the drawing: the board's facts (machine, card and part number, title, print and ECO version, size, layers, note) with **Save board facts**; each connector with **Save connector** and **Remove**, and **Add a connector**; the original pages and the photos, each with **Remove** |
| **Export** | a small menu: the drawing as an SVG or a PNG picture, or the card for KiCad (a netlist and a schematic), Logisim, Verilog, or Verilog for an FPGA. The same exports as the desktop program's; each file goes to the browser's downloads |
| **New** | a small menu: a new, empty sheet for any machine, or a card for the NORD-10 or the ND-100 bus. Edit mode is on at once; **Download card** hands it over as `new-design.rsc` |
| **Pages** (edit mode) | a panel under the drawing: give the sheet a pages list, add a page, and put the picked part on another page |
| **Bus use** | the report of bus use over all cards, in a panel under the drawing: every backplane signal each card uses and, for the picked signal, the chip pins it reaches. A click on a chip pin opens its card and picks the chip; the list can be downloaded as a Markdown report. Every card is fetched first, which takes a while the first time |
| **Open file** | opens a card file from this computer, such as one saved earlier with **Download card**. A file named as one of the site's cards takes that card's place for the visit, with its original pages and photos from the site; any other file is opened without pictures |
| **Zoom in**, **Zoom out** | zoom about the middle of the drawing or picture, beside **Fit** |
| **Overview** | a panel under the drawing with the card's title, its board, and a button for each of its pages (its count of chips and parts, and the original page it was read from) that draws that page. The desktop program's overview also shows the board photos small; here they are in the Show list |
| **Layouts** | a panel under the drawing with the sheet's layouts: pick the one to show, add an empty one, and copy, rename or delete the one shown. A layout is one set of places for the parts and wires, so this needs no edit mode; **Download card** keeps the change |
| **Split pages** | draws a crowded page of a card with a pages list as several drawn pages; off draws one page for each original page |
| **Settings** | the desktop program's settings as a tab: **Appearance** (the theme, applied at once), **Display** (how every card is drawn, what the card in view draws its own way, the machine bus, and the fixed numbers; kept by **Save**) and **About**. A value changed for the card in view is a change to the card, kept by **Download card** |
| **Check boxes** (edit mode, on an original page) | the desktop program's check of the boxes stored on the card's original pages (chips, gates, pin numbers, position codes), in a panel under the page: the list with its filters by state and kind, **Hide accepted** and **Least certain first**, the picked box and what was read in it, the code and type or the text to type for it, a comment, and **Accept (A)**, **Reject (R)**, **Not checked (U)**, **Next (N)**, **Fix (F)** (then drag on the page; Esc ends) and **Add chip (C)**, **Add gate (G)**, **Add pin (P)**, **Add code (K)** (then drag a box). A click on a box on the page picks it; a box on another page shows that page |
| **Check chips** (edit mode, on a photo of the component side) | the desktop program's check of the chips stored on the photo, in a panel under it: the list of chips with a filter, the picked chip compared with the drawing, the code, type and comment to type for it, and **Accept (A)**, **Reject (R)**, **Not checked (U)**, **Next (N)**, **Fix box (F)** (then drag on the photo: inside the box moves it, at a corner sizes it, elsewhere draws the right box), **Add chip** (then drag a box round a chip that has none) and **Clear unchecked**. A click on a chip on the photo picks it |
| **Scan behind** | the original page drawn faded behind the drawing, to compare the two. The scan is fitted to the drawing's frame, so the lining up is approximate |
| **Accept rows** (edit mode, on a photo of the component side with **Grid** on) | stores the row lines shown as the board's rows, when the card has none stored |
| **Modern symbols**, **Pin numbers**, **Positions**, **Port arrows**, **Supply ports**, **Buses** | the desktop program's View switches: what the drawing shows. They hold for every card of the visit; a card with a value of its own keeps it, and a switch then changes the card |
| **Step** | starts the simulation of the card if none runs and moves time on by one step (10 ns); the wires take the colours of their values, and the bottom row says the time and how many signals are not known yet |
| **Run**, **Pause** | lets time go on by itself, one step every 100 ms, and stops it; the values stay on the drawing |
| A click on the drawing while simulating | on a connector pin or a signal: sets it to 1, the next click to 0; its signal is picked, and Details shows a **Simulation** card with the value and, for a signal that is not known, why |
| **Reset** | ends the simulation: the colours go, and the next Run or Step starts again at time 0 |
| **Logic only** | simulates the logic only: every gate answers at once, without delays. A running simulation starts again at time 0 in the new mode |
| **Plot** | shows the signal plot under the drawing: pick signals in its list and see each one's level over time; it has its own Run, Pause, Step, Zoom in, Zoom out and Fit |
| **Bus panel** | shows the bus panel under the drawing: drive the card's bus with an address and a value (Write, Read, Set address, Set data, Let data go, Read data, Strobe); the box under the buttons says what each did |
| **Download card** | the card as it is now, as a file in the browser's downloads, under the card's own file name |
| **Parts** / **Signals** lists | pick by name: the same as a click on the drawing (a signal is traced), and the view moves to show it |
| Search box | lists matching parts, signals and pins (write a pin as 11D.3) under **Found** |
| A pin row or a signal row in **Details** | centre the drawing on that pin, or pick that signal |
| The arrows at the top of **Details** | Back and Forward through the picks, traces and page changes |
| Mouse wheel | zoom round the pointer |
| Right or middle button drag | move the drawing or the picture |
| **Fit** | the whole drawing or picture in view |
| The theme button in the bottom row | another theme |

The buttons are in the tool row under the title row, in named groups as in the desktop program;
a button that does not apply to what is in view is greyed out.

A changed card is kept in the page only. Nothing is written to the web server, and a page cannot
write to a disk: **Download card** is the one way out. The file it gives is written by the same
code as the desktop program's Save, with the file's revision number raised by one. Put it over
the same file in `src/sheets` of a checkout to keep the changes (and commit it there). The file
names its pictures by their place beside it, so it belongs next to the card's own `-files` folder. Before the first download the page fetches the
card's pictures it has not shown yet, because a save checks that every linked picture is there.
Opening another card, or loading the page again, drops changes that were not downloaded.

The simulation is the desktop program's own (the same code). A card is read-only while it is
simulated: Edit is refused until Reset. Opening another card ends the simulation. The signal plot
and the bus panel are the desktop program's own too; there each is a window, here they share the
area under the drawing, one at a time.

When the tool row is wider than the window, the last groups are behind the **more** button at its
right end.

What the desktop program asks for in a dialog (a passive part, a new bus, a block), the page asks
for in a panel under the drawing; it is the same panel, with the same rules and the same refusals.

Not in the page, all of them in the desktop program:

- importing and replacing original pages and photos, and filling in the board's facts from the
  ND PCB catalogue, which brings photos with it (the page hands back the card file alone, so a
  new picture would have no way into the repository);
- the tools that read pictures: reading a drawing page and finding the chips in a board photo.
  They are the page reader's work, and the reader has no browser build. What is already stored
  in a card is shown and can be checked: the boxes on its original pages, and on a photo of the
  component side (with **Chips** on) the stored chips, each with its position and confirmed
  type, beside the boxes of the chips read from the drawing;
- in the box check of an original page, what the desktop program shows about the chip a box
  stands at (its pins, its picture, the piece of the board photo) and the reader's guesses at
  the chip type;
- in the chip check, the picture of the chip's case with its pins and the chip's print taken
  apart.

The settings, and the blocks folded in each card's whole-card view, are kept in the browser's own
storage for this site, so they are there at the next visit in the same browser. A browser with
storage turned off keeps nothing, and the status line says so.

The status line at the bottom gives the size of what was fetched and the time each step took.

A card can be named in the page's address, so every card has a link of its own:

```text
index.html?card=nd-100/3022-n-100-n-500-interface.rsc          the card's drawing
index.html?card=nd-100/3022-n-100-n-500-interface.rsc&show=2   entry 2 of its Show picker
```

## Build it

The build needs the .NET WebAssembly workloads, the SDK's own and the one for .NET 10, which the
page is built for (`dotnet workload install wasm-tools wasm-tools-net10`). The rest of the
repository is built for .NET 11; the page cannot be yet ([BUGS.md](../docs/BUGS.md), B58). The project
is not in `RetroSchematic.slnx`, because the build workflow does not install that workload.

```powershell
# from the src folder
dotnet publish RetroSchematic.Browser -c Release -nodeReuse:false
```

The publish strips unused code out of the libraries and compiles the program ahead of time, which
is what makes the page fast. It takes about 10 minutes and its last step needs several GB of free
memory. For a quick look, `-p:RunAOTCompilation=false` gives the same page in about 2 minutes; it
then opens a card several times slower ([BUGS.md](../docs/BUGS.md), B56, has the numbers). The
publish prints one known warning, IL2104 for `Avalonia.Controls.DataGrid` (same entry).

The page on the site is built by GitHub: the workflow **Web page**
(`.github/workflows/web-page.yml`) is started by hand, publishes the page as above, packs it with
the cards and the catalogue and stores the result on the pre-release `web-page`. The
documentation workflow unpacks that file into the site's `app/` folder each time it runs. So a
push changes the documentation only; the page changes when the Web page workflow is run again.

The publish also builds the command-line program and runs its `card-index` command to write the
card list.

The page is then in `RetroSchematic.Browser/bin/Release/net10.0-browser/publish/wwwroot`. Serve
that folder with any static web server and open `index.html`; opening the file straight from
the disk does not work, because a browser does not load program files that way.

## Tests

The page project is built for a browser, so no test can load it. Its view (`MainView`) is
therefore also built into the window tests (`tests/RetroSchematic.Desktop.Tests`, the same source
file, linked in), and `BrowserPageTests` runs it there in a window without a display: the start
and the card named in the address, a pick, the simulation with logic only, the signal plot and
the bus panel, edit mode with Delete, Undo and Download card, turning a chip, fixing a wire path,
adding a passive part, making a bus and clicking out its path, making a block, renaming a signal
and setting its drive and pull-up, a signal's description and tags, a part's and a pin's confidence
and note, a bus's signals added and removed, a switch block set, the right-click menu on a block and
its port, the board's facts and a connector, a corner, a row line and a chip box dragged on a
board photo, the exports, the View switches, a photo, and the block ticks. The tests give the view the cards and the catalogue
from the repository through the same door a browser uses for the web server (`IPageData`).

What only a browser has is not covered by those tests: the fetch over the network, the browser's
download, the in-memory files, and the stripped, ahead-of-time compiled build. Those are checked
by opening the published page.

## Where the data comes from

The model and layout code read files with the ordinary file calls. In a browser those calls work
on files held in memory, so the page fetches what it needs from the web server first and keeps
the same folder layout as `src/`. The publish step puts the data beside the page:

| File | What it is | When it is fetched |
|---|---|---|
| `data/cards.txt` | every card with its machine, number, title, pages, parts, scanned pages, chip boxes, boxes not checked and wired signals, one per line (written by `retroschematic card-index`); a web server gives no folder listing, so this is how the page knows which cards there are and what to call them | at the start |
| `data/catalog.zip` | every catalogue JSON file (chips, signals, connectors, boards, passives, candidates) in one file | at the start |
| `data/sheets/...` | the cards and their pictures, as they are in `src/sheets` | a card's file when it is opened, a picture when it is first shown |

## What is left out

- **The page reader.** ONNX Runtime has no browser build in its .NET package.
- **The MCP server.** A web page cannot listen on a port.
- **PDF pages.** The PDF library cannot be linked together with Avalonia's drawing engine
  ([BUGS.md](../docs/BUGS.md), B57). Every page of every card in `src/sheets` is a PNG or JPG
  picture.
- **Smaller copies of the board photos.** A photo is sent as it is in the card library (1.8 MB on
  average). A smaller copy would not show the print on the chips.
