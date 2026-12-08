# Card 3207 SCSI/floppy controller - reading notes

Source: ND-350007-A1-EN "Schematic Circuit Diagrams", 24 sheets, print 3207 A1, drawn 90.07.09
(design and drawing "HS"), computer-drawn. The scan is kept outside this repository. The board
list (`pcb.json` in the ndfloppy repository) calls it "N-100 SCSI/Floppy Ctrl IV", part
350007, 367 x 280 mm, 8 layers, released 05 Nov 1990.

Every row says how sure it is: **read** (on the drawing), **inferred** (worked out, the reason
given), **open** (not known).

## How the drawing is organised

The sheets are a hierarchy: a box on one sheet is drawn in full on later sheets. The right margin of
every sheet prints the drawing's file path, which gives the tree directly (read at 300 dpi;
the common prefix `/NET/BM3/PCB/USER/ESTHER/3207A1/` is left out below).

| Sheet | Path in the margin | Title block | What it is |
|---|---|---|---|
| 1 | `1.DRAW` | EXTERNAL CONNECTIONS | plug A pins, and the whole card as one box `BLOCKLEV` |
| 2 | `2.DRAW` | ND100 BUS CONNECTORS, POWER & GND CONNECTORS | plug C pins, supplies, plug A row c |
| 3 | open: the scan cuts off the right edge of this sheet | (sheet 3 of 24) | plug B pins |
| 4 | `BLOCKLEV 1.DRAW` | BLOCKLEV | inside `BLOCKLEV`: boxes `SCSI` and `FLOPPY` |
| 5 | `BLOCKLEV/FLOPPY 1.DRAW` | FLOPPY | inside `FLOPPY`: boxes `Z80_COMP`, `LO_FLOPPY`, `F_ND_INT` |
| 6-9 | `BLOCKLEV/FLOPPY/F_ND_INT 1-4.DRAW` | | floppy side, ND-100 bus interface |
| 10-11 | `BLOCKLEV/FLOPPY/LO_FLOPPY 1-2.DRAW` | | floppy drive side |
| 12-14 | `BLOCKLEV/FLOPPY/Z80_COMP 1-3.DRAW` | | the floppy side's Z80 computer |
| 15 | `BLOCKLEV/SCSI 1.DRAW` | | inside `SCSI` |
| 16-17 | `BLOCKLEV/SCSI/DIFF_SCSI 1-2.DRAW` | | |
| 18 | `BLOCKLEV/SCSI/SING_DIFF_SW 1.DRAW` | SING_DIFF_SW | part 18A, switches the SCSI lines between single-ended and differential, drives bus `OSCSI` |
| 19 | `BLOCKLEV/SCSI/S_INTERF 1.DRAW` | | |
| 20-24 | `BLOCKLEV/SCSI/S_ND_INT 1-5.DRAW` | | SCSI side, ND-100 bus interface |

The margin also prints a date and time per sheet ("10 JUL 88 12:14" on sheet 1). Whether that
is when the file was plotted or something else is open; the title block says 90.07.09.

## The sheet file

`sheets/nd-100/3207-scsi-floppy.rsc` (format version 3), with the board facts and both board
photos imported from the ND PCB catalogue (part 350007). What it holds today:

- the top level (sheets 1-3): plugs A, B and C with every drawn pin, the supplies, and one
  instance of box `BLOCKLEV`;
- box `BLOCKLEV` (sheet 4) holding boxes `SCSI` and `FLOPPY` and the signals between them;
- `SCSI` and `FLOPPY` with their insides, as blocks (sheets 4-24).

Choices made in it:

- Every net keeps its label as printed (`printed`). A name with no tilde is taken as active
  high. That is inferred from the drawing's naming: plug B carries pairs like ODB0 / ODB~0,
  where the tilde marks the complement.
- `+5V` and `5VSTBY` are names given here. The drawing shows only the supply symbols, proved
  against ND-06.016.01 F-2 (see Supply symbols below).
- The 12V flag on sheet 2 (plug C a28/b28/c28) and the 12V flag on sheet 1 (into `BLOCKLEV`)
  are joined by name, because both are on the top level: inferred.
- AVC and AVC~ enter `BLOCKLEV` from flags on sheet 1, but nothing on sheets 1-3 drives them:
  open.
- Port directions: a box pin on sheet 4 has no direction mark, so each port's direction is taken
  from the shape of the plug port its line runs to (arrow in, arrow out, six-sided = both ways),
  marked `inferred`. Some pins carry a small open circle. Across all eight pins where both can be
  seen, the circle appears exactly where the plug port is six-sided. What the circle means is
  not proved. LADR1, LADR2, SOTGRANT~ and SOTIDENT~ run between SCSI and FLOPPY with nothing to
  trace them to: direction `open`.
- All 24 sheets are stored as `sources` (300 dpi, grey,
  `sheets/nd-100/3207-scsi-floppy-files/sources/`), each with the PDF page it came from. The
  scan's line "Scanned by Jonny Oddene for Sintran Data © 2024" is on every page. The owner
  agreed to storing them here (2026-11-28). Card pages and block pages point at their source.

## Plugs

ND-100 cards have three DIN plugs, each with rows a, b, c of 32 pins. Plug C is the ND-100 bus
and is the same in every slot. Plugs A and B are the card's own, wired per slot. The drawing
prints a pin as `<plug> <row><pin>`, such as `C A17`. The sheet file writes it `P.C.a17`.

| Plug | Drawn on | Carries | Catalogue file | Status |
|---|---|---|---|---|
| A | sheet 1 (rows a, b), sheet 2 (row c) | floppy drive lines, row c all GND | `catalog/connectors/nd100-3207-a-plug.json` | read |
| B | sheet 3 | SCSI lines: plain signal on row c, tilde copy on rows a and b joined | `catalog/connectors/nd100-3207-b-plug.json` | read |
| C | sheet 2 | the ND-100 bus, +5 V, 5 V standby, +12 V, GND | `catalog/connectors/nd100-c-connector.json`, signals in `catalog/signals/nd-bus-nd100.json` | read; five pins cross-checked against ND-06.016.01 F-2 in the tests |

The A = floppy, B = SCSI split is printed in `pcb.json` and agrees with the signal names on
sheets 1 and 3 (read).

**Open:** ND-06.016.01 section I.2.3 (1980) gives plugs A and B 64 lines each. This card uses
all three rows of both (plug B: 75 positions). The drawing is taken as the truth for this card
(owner ruling 2026-11-27); the general rule waits for ND-06.017.01 "ND-100 Backplane/Bus
Description" (1979), which has not been found.

## Supply symbols

Proved by matching sheet 2 against the plug C table in ND-06.016.01 F-2 (read):

| Symbol on the drawing | Supply | Pins that prove it |
|---|---|---|
| open triangle pointing down | GND | C a1, b1, c1, a32, b32, c32 |
| filled square | 5 V standby | C a30, b30, c30 |
| T bar | +5 V | C a2, b2, c2, a31, b31, c31 |
| label `12V` | +12 V | C a28, b28, c28 |

## How labels were read

- Active low is a tilde inside or after the name (`BD~00`, `BINT11~`). The sheet file stores
  the name with `_0`, and keeps the label exactly as printed in `printed`.
- Look-alike characters, settled by their shape at 500-600 dpi, never by what would make
  sense: zero has a stroke inside, letter O has none (`FTROO~`, `OSHGND`); 5 has a flat top,
  S a curved one (`F5SSEL~`); 8 is closed (`8HLD5OPT~`).
- A pin label sits below its own port box (checked on sheet 1: read that way every a/b pair
  lands on the same pin number).
- Port shapes (arrow in, arrow out, six-sided) are recorded as drawn. A direction becomes a fact
  only when the logic sheet behind it shows what drives the line.

## IOX register map (SCSI side)

Written 2026-11-29 on the owner's instruction. Two sources, neither of them the drawing:

- **RetroCore emulator source** (file `NDBusDiscControllerSCSI.cs`, class
  `NDBusDiscControllerSCSI`, enum `Register`), not an ND document. An emulator is not the
  hardware authority.
- **SINTRAN's SCSI driver** (NPL source `IP-P2-SCSI-DRIV.NPL` in the NDInsight repository,
  the `SYMBOL` block at the top of the file, lines 25-69). Every access is written
  `T:=HDEV+<name>; *IOXT`, so these are offsets from the card's base IOX address.

What the drawing says (sheet 22, reading p22.txt, looked at again on the page image 2026-12-02):

- 13A latches SDIN00-05 as LADR0-5; 10C and 10E compare SDIN06-15 with the PROM outputs. So
  the card answers a block of 64 (octal 100) addresses.
- 14A (74LS138) gives the strobes for offsets 0-7, with the names RMARL~, LMARL~, SRDAT~, LDAT~,
  SRSTAT~, SLOCW~, RMARU~, LMARU~: the order of rows 0-7 below. LADR5 = 1 selects the NCR 5386
  (rows 40-75). Which NCR register a row is, is set inside that chip.
- LADR4 goes to neither 14A nor 26D, so as read 14A also decodes offsets 20-27 as 0-7
  (inferred from the wiring). Offsets 10 and 12 (LADR3 = 1) are not decoded by 14A; they can
  only come from the PALs (contents not read).
- The PROM contents are not read, so the drawing does not give the base address.

Offsets are octal, added to the base address. Status per row: **matches-SINTRAN** (the same
offset and direction in both sources), **emulator-only** (in the emulator, not in the
driver), **proven-by-drawing** (not set on any row; see the list above).

| Offset | Name | Direction | What it is (driver comment) | Status |
|---|---|---|---|---|
| 0 | RLMAR | read | memory address register, low part | matches-SINTRAN (bits settled, see below) |
| 1 | WLMAR | write | memory address register, low part | matches-SINTRAN (bits settled, see below) |
| 2 | REDAT | read | data | matches-SINTRAN |
| 3 | WRDAT | write | data | matches-SINTRAN |
| 4 | RSTAU | read | status; driver bits: 2 controller busy, 11 interrupt from NCR, 15 REQ from SCSI bus | matches-SINTRAN |
| 5 | WCONT | write | control; driver bit 5 enable DMA | matches-SINTRAN |
| 6 | RHMAR | read | memory address register, high part | matches-SINTRAN (bits settled, see below) |
| 7 | WHMAR | write | memory address register, high part | matches-SINTRAN (bits settled, see below) |
| 10 | RXWC_HI | read | external word count bits 16-23 (emulator: "only used with the ND-3204") | emulator-only |
| 12 | RXWC | read | external word count bits 0-15 (same note) | emulator-only |
| 40 | RNDAT | read | NCR 5386 data register | matches-SINTRAN |
| 41 | WNDAT | write | NCR data register | matches-SINTRAN |
| 42 | RNCOM | read | NCR command register | matches-SINTRAN |
| 43 | WNCOM | write | NCR command register | matches-SINTRAN |
| 44 | RNCNT | read | NCR control register | matches-SINTRAN |
| 45 | WNCNT | write | NCR control register | matches-SINTRAN |
| 46 | RDESI | read | destination ID | matches-SINTRAN |
| 47 | WDESI | write | destination ID | matches-SINTRAN |
| 50 | RAUXS | read | auxiliary status; driver bit 7 data register full | matches-SINTRAN |
| 51 | WAUXS | write | auxiliary status | matches-SINTRAN |
| 52 | ROIDN | read | own ID number | matches-SINTRAN |
| 53 | WOIDN | write | own ID number | emulator-only |
| 54 | RITRG | read | interrupt register | matches-SINTRAN |
| 56 | RSOUI | read | source ID | matches-SINTRAN |
| 62 | RDIST | read | diagnostic status; driver bit 7 self-test complete | matches-SINTRAN |
| 70 | RTCM | read | transfer counter, most significant | matches-SINTRAN |
| 71 | WTCM | write | transfer counter, most significant | matches-SINTRAN |
| 72 | RTC2 | read | transfer counter, second | matches-SINTRAN |
| 73 | WTC2 | write | transfer counter, second | matches-SINTRAN |
| 74 | RTCL | read | transfer counter, least | matches-SINTRAN |
| 75 | WTCL | write | transfer counter, least | matches-SINTRAN |

Where the two sources disagree, or only one speaks:

- **Memory address register split: settled 2026-11-30.** The register is a 24-bit WORD
  address. The low register (offset 0 read, 1 write) holds bits 0-15; the high register (6 read,
  7 write) holds bits 16-23. Proof:
  - SINTRAN driver `IP-P2-SCSI-DRIV.NPL` (NDInsight, SINTRAN/NPL-SOURCE/NPL): line 713
    (`SCCDP SHZ -1` turns the byte address into a word address), lines 730-731 (A, the upper
    bits, is written to WHMAR; D, the lower 16 bits, to WLMAR), and lines 675 and 685-688 (the
    read-back check does the same).
  - The drawing reading agrees: docs/3207-readings/p21.txt lines 31-71, 99-100 and 126 (the
    three 74LS461 counters 8B and 9B for bits 0-15, 11A for bits 16-23) and p22.txt line 203
    (the 74LS138 at 14A gives the strobes for offsets 0, 1, 6 and 7).
  - The driver's own SYMBOL comments (lines 25-26 and 35-36) say "BITS 14-0" and "BITS 23-15".
    That does not match the driver's code; the code and the drawing win. The emulator's split
    (15-0 / 23-16) matches.
  - A write to the high register (DLMARU~ low): on 8B and 9B DLMARU~ is pin 11 (I1) and
    DLMARL~ pin 2 (I0); on 11A DLMARU~ is pin 2 (I0) and pin 11 (I1) is tied to +5 V
    (p21.txt lines 72, 99, 100). The 74LS461 instruction from the chip file's formulas
    (catalog/chips/74LS461.json, MMI LSI Databook 1985 pages 6-4 to 6-6): I1 I0 = 00 clear,
    01 hold, 10 load, 11 count. So the high write gives 8B/9B I1=0, I0=1 (hold) and 11A
    I1=1, I0=0 (load): only bits 16-23 are loaded. A low write gives 8B/9B 1,0 (load) while
    11A sees I0=1, I1=1 (count, which moves only when its carry in is active). Taken from the
    chip file's formulas; the databook page was not read again for this.
- **Unused offsets.** The emulator's comment says an unused IOX gives no IOX error but a
  connect error and undefined data. No ND document seen says so: emulator-only.
- **Base address.** The emulator header gives four thumbwheel (TH2) settings: 144300-144377
  (ident 140440), 144400-144477 (140441), 144500-144577 (140442), 144600-144677 (140443)
  octal. The driver takes the base from its data field (`HDEV`) and does not name it:
  emulator-only.
- **Floppy side.** The emulator's floppy classes model the 3112 card, not the 3207 floppy
  side; no 3207 floppy register map was found.

**No 3207 IOX test is run.** The sheet now holds the logic, but the device number comes from
PROMs 11F and 10F, whose contents are not read (docs/BUGS.md B4, B36).

## Corrections after a second check (2026-11-30)

A read-only look over the S_ND_INT and F_ND_INT readings found four points. Each was checked on
the page image at high zoom before anything was changed.

- **Sheet 22, 28D pin 8.** The output of 28D (74LS10) pin 8 goes to 26C pin 13 on a wire with
  no name. `SDMAINP~` is a separate wire that enters 26C pin 12. The old reading put 28D pin 8
  on `SDMAINP~`, which gave that signal two drivers (28D pin 8 and 27B pin 11 on sheet 23).
  Now: net `28D_8` = 28D.8, 26C.13; `SDMAINP~` = 26C.12 and 27B.11 only.
- **Sheet 23, 28C pin 5.** The input of the 74F04 at 28C pin 5 is wired to the dot on the
  `TOMEM` line, so its output, 28C pin 6, is `TOMEM~` (not printed; named after what it is).
  It feeds 27C pin 5.
- **74S64 at 27C (sheet 23) and 11H (sheet 9).** The drawing draws the four AND groups as
  9,10,11 / 12,13,1 / 2,3 / 4,5,6. The chip is built as ABCD = 1,11,12,13, EF = 2,3,
  GHI = 4,5,6, JK = 9,10 (catalog/chips/74S64.json, TI 1976 page 5-20). The pin numbers are
  read as printed; the datasheet grouping is the one used, and it gives sensible logic:
  `STRANS~` = NOT(SRIOXE.SINACK.SINPUT + SLIDENT + SLGRANT.TOMEM~.SDOEN~ + TOMEM.SLGRANT), and
  the same shape on the floppy side for `TRANS~`. The readings record this as a note on each
  chip; the gate line keeps the plain list of input pins.
- **Sheet 23, 29B pin 12 (inferred, joined 2026-12-02)** is printed `ADDRESS`, not `SADDRESS`. Inferred
  to be `SADDRESS` (30B pin 8), because the floppy copy of this circuit uses `ADDRESS` = 9D
  pin 8, the same flip-flop output. The
  owner decided to join it to `SADDRESS`, marked inferred.
  More evidence (page image, 2026-12-02): both lines end in a diamond, the mark that joins lines of
  one name on a sheet. `ADDRESS` at 29B is the only line of that name on sheet 23, and `SADDRESS`
  (30B pin 8) also has a diamond with no other `SADDRESS` line to join on that sheet. They fit
  each other. The print itself says `ADDRESS`, so it is not read.

## Chips named by the board list

Found in the sheet file (checked 2026-12-08): AM9517 at 26F, two Z80 CTC at 26E and 28E, the
Z80 CPU at 20F and the 8K x 8 SRAM (TMM2063) at 24E, all in Z80_COMP (sheets 12-14); the FD1797
in LO_FLOPPY (sheets 10-11); the NCR 5386 at 23C in S_INTERF (sheet 19). Of the ND part numbers,
42201 and 42200 are printed above the PROMs 11F and 10F on sheet 22 (read on the page image).
The rest of the ND numbers are not matched to a position yet. The text below is the board list
as it was given.

`pcb.json` and the sintran.com mirror page list AM9517 (DMA), FD1797 (floppy controller),
NCR5386 (SCSI controller), Z80 CPU, two Z80 CTC, an 8K x 8 SRAM (TC5563 or TMM2063), and ND
part numbers 00900B, 05800B, 34500B, 35700A, 42200A, 42201A, 42500A, 45800A, 45900E, 78100A,
78200A, 78300B, 78400B. Each one is checked against the logic sheets when they are read.

The same board list (given again by the owner, 2026-11-27) also names these. All are still to
be found on the drawing:

| Kind | Board list text | Where on the drawing |
|---|---|---|
| LED | Z80 DMA (yellow) | open |
| LED | BUSY (yellow) | open |
| LED | REQ (yellow; the list spells it "yelloq") | open |
| Display | floppy error code display | open |
| Strap | 1887A2 | open (the file has one strap, STR2 in S_INTERF; whether it is this one is not known) |
| Switch | TH1 - SCSI device number | TH1 on sheet 22 (S_ND_INT), into PROM 11F |
| Switch | TH2 - SCSI ident | TH2 in S_INTERF (sheet 19) |
| Switch | TH3 - floppy device number | TH3 in F_ND_INT (sheets 6-9) |

"SCSI (DL or SE)": SE is single-ended. DL is not explained in the list. The drawing's part 18A
`SING_DIFF_SW` (sheet 18) and the `DIFF_SCSI` sheets switch between single-ended and
differential, so DL may mean differential. That is not proved: open.
