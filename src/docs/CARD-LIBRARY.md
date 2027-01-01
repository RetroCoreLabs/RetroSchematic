# The card library: how to fill in a card

One file per card. The sheet file (`.rsc` text or `.rsx` zip, [FORMAT.md](FORMAT.md)) **is** the
card file; there is no second file. A card we have not drawn yet is the same file with no parts,
only facts. This document says where each detail comes from, how to put it in the file, and how
to mark how sure it is.

The files live in `sheets/nord-10/` and `sheets/nd-100/`, named after the card's PCB number
(`board.number`) and then its title: `1018-tape-reader-interface.rsc`,
`3094-n-100-ethernet-if-ii.rsc`. The folder beside it has the same name with `-files`
(`1018-tape-reader-interface-files/`). Owner rule 2026-11-29: the file is named after the card
number; the sheet number is only inside the file.

Two cards may have the same sheet number: 1111 and 1211 are both drawn on sheet 3A11. That is
fine, as only one card is open at a time. Sheet numbers, chip codes and other names must be
unique **inside one file** only; nothing across the library treats two files with one sheet
number as one card stored twice (the bus use report knows a card by its card number).

## What a card file holds

| Part of the file | What | Where it comes from |
|---|---|---|
| `sheet` | id (sheet number, else card number), title as printed, machine, bus, company | the title block of the drawing; for a card with no drawing, the catalogue title |
| `board` | card number, part number, print and ECO versions, size, layers, LEDs, straps, switches, connectors, special chips, catalogue page | the ND PCB catalogue (`pcb.json`, kept outside the repository) |
| `sources` | the original schematic pages as pictures, beside the `.rsc` in `NAME-files/sources/` (no card is stored zipped: owner rule 2026-11-28; `retroschematic pack` makes a `.rsx` that holds them inside when one file is wanted) | the drawings PDF (NORD-10: `docs/sources/nord-10/NORD-10-drawings.pdf`) |
| `photos` | board photos in `NAME-files/photos/` - **only for a card we have drawn** | the catalogue's photo folders |
| `card` | every original page known (also those in documents outside the repository), photo links, web pages | the research notes, the catalogue |
| `io` | the card's role (`cpu` or `device`); for a device: IOX addresses, registers, bits, levels, ident, DMA; for a CPU: the bus signals it drives, the cycles it starts and the devices built onto it; conflicts, emulator classes, documents | ND manuals, the card drawing, the bus signal catalogue, SINTRAN source, emulator code |
| `parts`, `gates`, `nets` | our drawing | [READING-A-CARD.md](READING-A-CARD.md) |

What a card has is worked out from the file every time, never stored: component photo, solder
photo, original pages, our drawing, I/O described. The window's card list (File > Card library)
shows them in the columns Front, Back, Original, Ours and I/O: `file` = in the file or in its `NAME-files` folder, `link` = a
web link or a page named in a document, `-` = none.

## Trust order

When sources disagree, they are written down as a **conflict** (`io.conflicts`), every side with
its source. The file never settles it. The order of trust, for the confidence mark:

1. **ND manuals and the card's own drawing** - `proven`.
2. **The SINTRAN driver source** - `inferred`, with the source line ("SINTRAN uses bit 2 this
   way; no manual found").
3. **Emulator code** (RetroCore, nd100x) - `emulator-only`. An emulator agreeing with another
   emulator proves nothing: both may copy the same guess.

4. **A list with no sources** - `unsourced`. The owner's device list
   `nd100-definitions specs/io-devices.json` (11 device types with registers and bits, 37 device
   instances with IOX range, level and ident) names no source for any fact. Its facts are put in
   only where our file lacks the fact or marks it `unknown`, with source
   "nd100-definitions specs/io-devices.json (no source given)"; where it disagrees with our file
   it is a conflict, never an overwrite. A manual that covers the same fact wins: the fact is
   then written `proven` from the manual. The comparison, card by card, is in
   [IO-DEVICES-COMPARE.md](IO-DEVICES-COMPARE.md), with a list of the entries in it that look
   wrong.

Something no source gives is written `unknown`. Never a guessed value.

## Step by step

### 1. Make the file

- Pick the card: its card number, and the sheet number from the title block of its drawing.
- NORD-10 card in the drawings book: one source page per drawing page, rendered at **300 dpi**
  (the book's own scan resolution, so nothing is lost), black and white PNG. A page is about
  150-400 KB; the whole book is about 37 MB in 166 files.
- Write `sheet` from the title block as printed. `sheet.source.document` names the PDF and page.
- A card whose drawing is a PDF of its own (the ND-500 cards): `retroschematic new-card
  <out.rsc> <id> <nord-10|nd-100|nd-500|unknown> <title> --source <text> --note <text>` makes
  the file, and `retroschematic add-pages <card> <drawing.pdf> [first-last]` draws the pages into
  `<card>-files/sources/` at 300 dpi and lists them, each with the PDF's name and page.
- ND gave some ND-500 boards the same card number (5110 is both 324310 Cache Control and 324164
  Memory Channel Control), so an ND-500 card file is named part number first:
  `sheets/nd-500/324306-5106-sequencer.rsc`. Two files count as one card only when the card
  number and the part number are both the same.

### 2. Board facts from the ND PCB catalogue

```
retroschematic import-board <sheet> <pcb.json> <part number> --links
```

`--links` keeps the photos on the web (`card.photoLinks`); leave it out only for a card we
draw, so its photos are packed for the photo views. A linked photo that is in the catalogue's
copy gets its place there (`catalogueFile`), and the program shows it in the PCB views by
fetching it from the catalogue's web site. The board is found by part number. When two
boards share a part number (an NEC CCIS edition such as `322610NCCI`), the board whose photo
folder is named the part number is taken, and the card note says the other exists. A card the
catalogue lacks gets `board.number`, `board.title` and `board.ndSystem` by hand, and a note.
`retroschematic new-card ... --part <part number> <document>` writes them when the card is made:
card number, part number and title with the document's title block as their source, and the
machine marked as inferred from the machine the card was made for.

The catalogue writes a switch position row letter first (`E1`); our drawings write it column
first (`1E`).

### 3. Original pages

`card.originalPages`: one entry per page. A page held in the file names its place in `sources`
(`"source": 1`). A copy of the same drawing in another document (the I/O system manual, the
operator's panel manual, Tab 03 Logic Diagrams) is listed too, with document and page, and
"kept outside the repository". Read the title block on a rendered picture of the page; never
use the OCR text of a drawing page.

### 4a. First: is it the CPU or a device?

Set `io.role` before anything else. **The CPU card is the originator of IOX.** It drives the
bus: it puts the address and data on BD, gives BAPR and BIOXE, waits for BDRY or BINPUT, gives
BINACK. It is the bus master and has **no IOX address of its own**. A CPU card is never "a
device whose address is not proven yet"; writing it that way is wrong (owner, 2026-11-30, after
the 3202 file called its console address "unproven, manual missing").

- `role: "cpu"` (3002, 3033, 3095, 3202): fill `io.drives` with every signal the bus signal
  catalogue (`catalog/signals/nd-bus-nd100.json`) gives with C (the CPU) as a source, and
  `io.cycles` with the catalogue's cycles (`iox write`, `iox read`). On an ND-100 CPU these are
  `proven` (the NORD-100 manual's own table); on ND-110 and ND-120 CPUs `inferred`, because
  only NDInsight says they use the same plug C.
- Devices that a source puts **physically on the CPU board** (the console terminal at 300-307,
  the real-time clock at 10-13) go in `io.builtIn`, each with the source that puts it on the
  board; their confidence is how sure that is. Their address comes with them. They are devices
  built onto the card, not addresses of the card.
- A register on a CPU card belongs to one of those devices: its `note` starts with the device's
  name. IOX that the CPU *issues* to other cards (TRR ECCR becomes IOXT 100115, answered by the
  memory cards) is a fact about what the CPU drives, never a register of the CPU card.
- `retroschematic check` refuses a CPU card with `io.addresses`, a CPU register that names no
  built-in device, and a device card with `drives` or `cycles`.
- `role: "device"`: every other card. It answers IOX; fill in step 4.
- `role: "backplane"` (added 2026-11-30, first used by the 4-slot backwiring
  `sheets/nd-100/324409-nd-100-backwiring-4-slot.rsc`): the board that carries the bus between
  the card slots. It issues and answers no IOX, so it has no addresses, registers, drives or
  cycles; what is known about it goes in `io.facts`.

### 4. The I/O description

For every register a device card answers:

- `io.addresses`: the IOX range at each setting, the ident code, the interrupt levels, DMA.
  NORD-10 standard device numbers are in ND-06.012.01 Appendix B; ND-100 ones in the ND-100 I/O
  system manual Appendix A. These name device types, not cards: tie a card to a device only
  when a source says so (a strap note on the drawing, a manual's card list).
- `io.registers`: offset from the base, the IOX address at the default setting, read or write,
  name, meaning.
- `io.bits`: every bit with its register, name, meaning, read or write.
- `io.dma`, `io.facts`: anything else (a strap's meaning, a watch time, "no interrupt").

Each entry gets `source` (document and place: manual section, drawing page, file and line) and
`confidence`. Copy the research's own status words into `status`.

Where to look:

- the card drawing: interrupt pins (NORD-10: pin 27 = level 10, 31 = 11, 35 = 12, 39 = 13 - a
  level read only from such a signal name is `inferred`), strap and switch notes, the ident and
  grant chains (pins 7-6 and 9-8: wired straight through means the card takes no part);
- ND manuals: programming specifications (register tables, bit layouts);
- SINTRAN III NPL source in the NDInsight repository: how the driver uses the registers;
- RetroCore and nd100x device classes: what the emulators do (`io.emulators` names the class,
  file and lines, and whether the machine creates it).

Write the facts as a JSON object with `card` and `io` and put it in with:

```
retroschematic card <sheet> <facts.json>
```

### 5. Check

```
retroschematic check <sheet>
```

The tests read every file in `sheets/` against its schema and run the same check
(`CardLibraryFilesTests`, `SheetSchemaTests`).

## Checking the chip boxes

The chip finder (the page analyser, `models/README.md`) has marked every chip it found on the
stored NORD-10 pages (2026-11-29, `retroschematic premark-boxes`): 3371 boxes on the 245 pages
of the 166 cards; on 13 pages it found no chip. On 2026-11-30 the same finder added its single
gate symbols beside them: 10513 gate boxes, at least one on every one of the 245 pages (3699 not,
2668 nand, 1111 buffer, 818 nor, 799 and, 583 or, 545 other, 290 and-or-invert). The 3371 chip
boxes were left exactly as they were. Each mark is a **review box**
in the card file (`reviewBoxes`, [FORMAT.md](FORMAT.md)), state `not-checked`. A review box names
no part and changes nothing on the card. Nothing is learned from them yet: the finder is trained
again only after the boxes have been checked.

In the window:

1. Open a card (File > Card library) and press F6 for the Original view.
2. Tick **Check chip boxes**. The list on the right shows every box of the card, page by page:
   number, page, the kind (`chip` for a whole chip, `gate` and the gate symbol for one gate
   symbol), the code and chip type the finder read, its score, the state, and `*` when there
   is a comment. **Show** limits the list to one state, and the box beside it to one kind.
   Click a column header to sort; **Hide accepted** leaves out what is accepted. Drag the panel's left
   edge to make it wider. While the boxes are checked the Details column shows **Chip info** for the
   chip at the picked box ([settle-pins-and-codes.md](settle-pins-and-codes.md)).
3. Click a box in the list (or on the page). The page zooms to it and draws it in the pick
   colour; the other boxes are dashed while not checked and solid once checked.
4. Write what is wrong in **Comment** if anything, then press:
   - **Accept** - the box holds one chip, edge to edge;
   - **Reject** - there is no chip in the box, or it is not one chip (two chips, a gate, a
     resistor, a label);
   - **Fix** - there is a chip but the box is wrong. Then drag on the page: inside the box moves
     it, at a corner sizes it, elsewhere draws the right box. The finder's own box is kept
     (`found`) so the two can be compared;
   - **Not checked** - takes the verdict back (a box you drew yourself is taken away).
   The list then moves on to the next box not checked. Each verdict is one undo step.
5. Save (Ctrl+S). The verdicts and comments are written into the card file.

A verdict is allowed when the card is open read-only: it changes no part, pin or signal.

**Who checked a box.** A check made through the MCP tools (`set_review_box`, `add_review_box`) is
marked on the box as `an AI session` with the day (`checkedBy`, [FORMAT.md](FORMAT.md)); the
list shows the mark in square brackets after the state, `list_review_boxes` says `checked by`,
and the count line ends with how many of the checked boxes are not a person's. Such a check
counts like a person's (owner's decision 2026-12-26). A person who presses Accept, Reject or Fix
on the box in the app takes the mark away: a person has looked. A training round can leave the
marked boxes out: `retroschematic review-finish <src> [steps] --person-only`, or `review_finish`
with `personOnly`; a marked box then counts as not checked, so its kind on its page is not
exported. A caller that only passes on a person's own check gives `checkedBy` as `a person`,
and no mark is written. Checks made before 2026-12-26 carry no mark, whoever made them.
A chip or gate the finder missed: press **Add chip** or **Add gate** and drag a box round it (state
`added`). **Least certain first** lists the boxes by the finder's score, lowest first.

The whole card-by-card procedure, with the prompts to give an LLM and the training after each
card, is in [manual-verify.md](manual-verify.md).

From an agent: the MCP tools `list_review_boxes` (all, one page, one state, or one kind) and
`set_review_box` (state, comment, and for a fix the box in page pixels) and `add_review_box` (a chip or gate the finder missed), then `save_sheet`.
`premark_review_boxes` (and `retroschematic premark-boxes <sheet>`) marks, on each page, the
kinds (chip, gate) the page has no review boxes of yet; boxes already there are never marked
again or changed, so no verdict is replaced.

### Columns of chips (ND-500 drawings)

The ND-500 drawings draw chips on neighbouring bits as one tall column cut by lines across it:
one part per chip, its position code written in it, the type once at the foot with the count
(`4 x F240`). For a board type marked `stackedChips` (docs/FORMAT.md) the page reader takes each
chip box of the finder that lies on such a column, reads the column's outline and the lines
across it off the page, and gives one box per chip; a dashed line across (a chip drawn in two
halves) cuts too. The code written in each part is read with the letter network.

`retroschematic analyse-page <sheet> <source>` prints what the reader finds on one page (symbols
with box, code and type, and the words), and stores nothing; it is the tool to measure a change
to the reader with. For each chip type note it looked for it prints a `type note` line: the box of
the note, the best reading, its score, its lead over the next chip number, and what became of it
(`given`, `no writing` found, `no reading`, or dropped for its `score` or its `margin`). Measured on sheet 1 of the sequencer card 324306 against a count by eye of
its 32 chips: 32 boxes, each on one chip (before: 22 boxes that cut across the chips); 27 of the
32 codes read right (1 before the columns were split, 17 with the first letter network); 11 of the
13 type notes at the foot of the chips and columns read right, covering 24 of the 32 chips, none
read wrong, and 2 notes (8 chips) given no type.

On an ND-500 page a chip's type comes only from the note written under the chip or under its
column ("F244", "4 x F240", "74S153"). The reader finds the note right of the control pin's line, or beside the box's lower right corner
when the box has no control pin at its foot,
makes it larger, and lays every 74-series chip number of the catalogue over the whole writing, with
and without the 74, the family letters and the column's count; a reading that is not clearly ahead
of the next chip number is dropped, so a chip then has no type. A note of two lines, the upper
ending in a slash ("74S182/" over "74F182": one type or the other may be fitted), is read as a
pair that must name one chip number; the chip's type text is then both types with the slash
between them, and its catalogue chip is the type written first when the catalogue has it, else
the second. A part that is not a 74-series chip (a memory, a PROM, a PAL) is read when the
catalogue has a chip file whose name the note writes whole ("2918", "(63S081)", "HM6147H-35"): the
chip's type text and catalogue chip are then that name. A 74 type in brackets under another type
("(F241)" under "S241") is not read. A type the catalogue has no chip file for is still shown as the note's text.

The ND-500 pages are read with a letter network of their own, `letters-B` (the board type names
it, docs/FORMAT.md; how it was taught is in `models/README.md`). The NORD-10 and ND-100 pages keep
the first letter network: the new one gave more right codes on them in total, but made 36 of
2483 checked boxes wrong that were right, so it is not used there.

### From checked boxes to chips

`place_checked_chips` (and `retroschematic place-checked <sheet>`) turns the checked boxes into
the card's parts in one step. A chip or gate box counts when it was accepted, fixed or added and
has a position code. Every position whose boxes agree on one chip type the catalogue has becomes
a part (marked inferred), and its boxes are tied to it. No wire is made: the card then holds its
chips with every pin unconnected, until the wires are read.

Nothing is guessed. A position is left without a part, and listed with the reason, when no box
of it has a chip type, when its boxes name two types, when the catalogue has no such chip, when
the code is not a board position, or when the card already has another chip type there. Running
it again places only what is new.

One more source for the type: when no box of a position has a type, the check comments of its
boxes are read. The type is taken from them only when they name exactly one chip type and a
comment says outright that the catalogue has no file for it ("the catalogue has no 74S86 file",
"74LS164 (no catalogue file)"), and the catalogue serves that type from the plain part's file
(74S86 from 7486). The part's note then says the type came from the check comment. A comment
that names a type for another reason ("not 8160", "the pins are those of a 7451", "either type
fits") gives nothing.

### Reading the wires (first version)

`read_wires` (and `retroschematic read-wires <sheet> [source] [--ends <out.tsv>] [--crops <out.bin>]
[--pin-net <net.onnx>] [--digits]`) reads the
wires of an original page once the chips are placed. It changes nothing in the card: it reports.
The command can also write one line per wire end (`--ends`) and the picture of the place
where the pin number stands at each of those ends (`--crops`), for looking at the readings
and for training a network (tools/recognition/scripts/pinnum.py).

The number at each wire end is read by the pin-number network of the models folder
(`models/pins-A.onnx`, `PinNumberNet`, trained by `tools/recognition/scripts/pinnum.py` on
those pictures), in the command and in `read_wires` alike, since 2026-12-26. `--pin-net
<net.onnx>` reads with another such network, for measuring it; `--digits` reads digit by digit
with the letter network and no pin-number network, the way before. Measured on 2026-12-26 on the pages kept out of
training (`tools/recognition/data/review-heldout.json`), against the pin numbers read into
`docs/card-readings/<card>/pins.tsv`, 1,702 read pins on ten cards: digit by digit the wire
reader settles 936 right and 70 wrong and leaves 696 open; with the network 1,424 right, 9
wrong, 269 open. Nine of the ten cards have fewer wrong pins or none; card 1036 (large boxes
with a drawing inside) has 8 wrong where it had 5, and 54 right where it had 33; the owner
put the network in use with that known (docs/MORNING-QUESTIONS.md, question 25).

- The wire finder takes the straight horizontal and vertical lines outside the chip and gate
  boxes and joins them at corners, at T joints, and at crossings that carry a dot. Two lines
  that cross without a dot are not joined. A line along a side of a box, just outside it, is
  the drawn outline of that chip and not a wire; a wire that ends on it ends at that chip. A
  group of lines that closes a loop is the outline of a part with no box (a resistor, a
  table) and is not taken as a wire.
- The pin-number reader reads the digits written beside each wire end on a box, with the
  letter network.
- The numbers read at all the ends of one part are then matched to the pins that chip has,
  each pin once. An end gets a pin only when the reading is sure. A gate symbol is matched as
  a whole to one gate of its chip (each gate is drawn once), so the other pins of the symbol
  settle a number that is misread or missing. A pin that two wire ends on different wires
  both read is given to neither.
- A straight stroke of a letter or digit is not a wire: a piece of line whose whole blob of
  ink is no bigger than a letter is left out.

Measured 2026-12-25 on the page of card 1050, the one scanned page whose connections are
known: 338 wires reach a box; 75 chip pairs lie on one wire and 67 of them are joined in the
saved card (each of the other 8 has a box whose position code is wrong; the boxes of that card
are not checked). With pin numbers, and with the position codes of that page's boxes read
off the drawing for the measurement: 201 of 408 wire ends get a pin, 22 pin pairs, 17 right.
On card 1002, against the pin numbers a person checked there: 6 ends got a pin, 5 right.
That is not good enough to write into a card, so no command does.

Most connections on a Norsk Data drawing are made by name, not by a drawn line: a wire leaves
a pin and ends in the open with the name of its signal beside it. `SignalNameReader` reads
the name at each open end of a wire that runs across the page, and the small level digit
after it, with the letter network. Measured the same day on the same page: 373 names read;
of the 114 on a wire whose pin has a named signal in the saved card, the name is right on 43
and name and level on 40. When letters and digits that look alike in handwriting count as one
(O, Q and 0; I and 1; S and 5; G and 6), 71 and 61. The reader is in the code and measured by
a test; no command uses it yet.

The boxes are in the pixels of the stored page picture. Whole chips (finder kind `chip`) and
single gate symbols (finder kind `gate`: NAND, NOR, inverter, AND, OR, and-or-invert, buffer,
other) are marked; passive parts, circled pins and dots are not in the review. For a gate box,
**Accept** means the box holds one gate symbol, edge to edge.

## Sizes

GitHub refuses a file over 100 MB and warns over 50 MB. The biggest NORD-10 page picture is about
0.6 MB and the biggest card (two pages) about 1 MB; all 166 NORD-10 card files with their
pages are about 38 MB. Photos are about
1-2 MB each, so they are packed only for drawn cards.

## Where the 2026-11-29 library came from

Two research passes: the ND-100 cards emulated in RetroCore and nd100x (31 card files, each with
the research tables as `io`), and the 166 NORD-10 cards drawn in the NORD-10 drawings book (each
with its pages packed and the few I/O facts the book and ND-06.012.01 give). Where a research
section covers several cards (3105/3107/3111, the SCSI family, the SMD sets), each card's file
has a copy and the `io.note` says so.
