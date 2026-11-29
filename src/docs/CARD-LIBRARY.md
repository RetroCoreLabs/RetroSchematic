# The card library: how to fill in a card

One file per card. The sheet file (`.rsc` text or `.rsx` zip, [FORMAT.md](FORMAT.md)) **is** the
card file; there is no second file. A card we have not drawn yet is the same file with no parts,
only facts. This document says where each detail comes from, how to put it in the file, and how
to mark how sure it is.

The files live in `sheets/nord-10/` and `sheets/nd-100/`, named by sheet number and card number:
`2A18-tape-reader-interface-1018.rsc` (NORD-10: sheet number first, card number last),
`3094-n-100-ethernet-if-ii.rsc` (ND-100: card number first). A NORD-10 card without a sheet
number in its title block is named by card number only.

## What a card file holds

| Part of the file | What | Where it comes from |
|---|---|---|
| `sheet` | id (sheet number, else card number), title as printed, machine, bus, company | the title block of the drawing; for a card with no drawing, the catalogue title |
| `board` | card number, part number, print and ECO versions, size, layers, LEDs, straps, switches, connectors, special chips, catalogue page | the ND PCB catalogue (`pcb.json`, kept outside the repository) |
| `sources` | the original schematic pages as pictures, beside the `.rsc` in `NAME-files/sources/` (no card is stored zipped: owner rule 2026-11-28; `retroschematic pack` makes a `.rsx` that holds them inside when one file is wanted) | the drawings PDF (NORD-10: `docs/sources/nord-10/NORD-10-drawings.pdf`) |
| `photos` | board photos in `NAME-files/photos/` - **only for a card we have drawn** | the catalogue's photo folders |
| `card` | every original page known (also those in documents outside the repository), photo links, web pages | the research notes, the catalogue |
| `io` | IOX addresses, registers, bits, levels, ident, DMA, conflicts, emulator classes, documents | ND manuals, the card drawing, SINTRAN source, emulator code |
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

Something no source gives is written `unknown`. Never a guessed value.

## Step by step

### 1. Make the file

- Pick the card: its card number, and the sheet number from the title block of its drawing.
- NORD-10 card in the drawings book: one source page per drawing page, rendered at **300 dpi**
  (the book's own scan resolution, so nothing is lost), black and white PNG. A page is about
  150-400 KB; the whole book is about 37 MB in 166 files.
- Write `sheet` from the title block as printed. `sheet.source.document` names the PDF and page.

### 2. Board facts from the ND PCB catalogue

```
retroschematic import-board <sheet> <pcb.json> <part number> --links
```

`--links` keeps the photos on the web (`card.photoLinks`); leave it out only for a card we
draw, so its photos are packed for the photo views. The board is found by part number. When two
boards share a part number (an NEC CCIS edition such as `322610NCCI`), the board whose photo
folder is named the part number is taken, and the card note says the other exists. A card the
catalogue lacks gets `board.number`, `board.title` and `board.ndSystem` by hand, and a note.

The catalogue writes a switch position row letter first (`E1`); our drawings write it column
first (`1E`).

### 3. Original pages

`card.originalPages`: one entry per page. A page held in the file names its place in `sources`
(`"source": 1`). A copy of the same drawing in another document (the I/O system manual, the
operator's panel manual, Tab 03 Logic Diagrams) is listed too, with document and page, and
"kept outside the repository". Read the title block on a rendered picture of the page; never
use the OCR text of a drawing page.

### 4. The I/O description

For every register the card answers:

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
