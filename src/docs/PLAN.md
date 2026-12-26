# Plan

Outstanding work only. Finished items are deleted.

**Next:** chips and wires on every card, step 1 (the section just below). Open questions for Ronny are in [MORNING-QUESTIONS.md](MORNING-QUESTIONS.md).

## Night work list (started 2026-12-26)

The work list of the night session on the Linux machine. Each line is open, done (with the date
and what was measured) or waiting for Ronny (the question is in
[MORNING-QUESTIONS.md](MORNING-QUESTIONS.md)). Order: A, B, then E and F by agents while C and D
run, G last.

### A. Faults first

- A1 done 2026-12-26: both suites on the Linux machine. Model tests: 2157 passed, 23 skipped,
  0 failed (the skipped ones need KiCad, Logisim, Icarus, Verilator or Yosys, which are not
  installed there, or are measuring runs started by hand). Window tests: 180 passed, 1 failed:
  `ReviewWindowTests.ListPickAcceptRejectFix_AndSave` turned the wheel at the fixed point
  60, 60 of the chip picture, and on that machine the picture is 58 pixels high after the bar
  is dragged, so the point lay under it. The test now uses the middle of the picture and
  passes there. The GitHub runs of the pushes up to `5845b89` are all green.
- A1b done 2026-12-26, with a part left open: at a load average of 55 to 75 the window suite
  did not end (70 minutes). `BlockWindowTests.Tab_CentresTheViewOnEachPlaceOfTheTracedSignal`
  ended with its traced signal still pulsing, and the jobs run after the test never ran out
  (four stack reports; the test alone did not end in 150 seconds). The test switches the
  pulse off before it ends; the suite then passed, 181 of 181, at a load of 40 to 65. Other
  tests that end with a traced signal can stop the same way: `docs/BUGS.md`, B1.
- A2 done 2026-12-26: `nuget.config` names the package folder `../../localfeed` with forward
  slashes (Linux did not read the backslashes as a path). A plain Release build of the
  solution on Linux: 0 warnings, 0 errors. Not tried on Windows (MORNING-QUESTIONS.md 16).
- A3 done 2026-12-26 on Ronny's answer (what is right in the structure): one chip file holds
  every case. `catalog/chips/75361.json` has a `cases` list with the 8-pin P case, read from
  the same page; a card picks a case by writing the type with the maker's case letter
  (`75361P`), and `ChipCases.Apply` gives the file as that case, so no other code knows of
  cases (catalog/chips/FORMAT.md, Cases; `ChipCaseTests`, 7 tests). The reading of card 1060
  has 16B-C as 75361P and checks with 0 problems; the card was not written then, because its placed
  15A is 74132 and the page prints 74S132 (a placed type waits for a board photo). Later the
  same day the chip at 15A was read on three board photos as SN74132N, Ronny said yes, and
  card 1060 is written (66 parts, 12 gates, 155 nets, check 0 problems). Before the
  answer it read: waiting for Ronny: the maker's page (TI Interface Circuits Data Book 1974, printed 5-15)
  has two cases, 14 pins (J or N) and 8 pins (P), and card 1060 draws the 8-pin one pin for
  pin. The chip format holds one case per file. How a second case is stored is a format
  decision (MORNING-QUESTIONS.md 17); card 1060 waits for it.
- A4 done 2026-12-26: the chip file is right. TI TTL Data Book 1976 page 7-271 prints pin 1 B0,
  2 A0, 23 A1, 22 B1, 21 A2, 20 B2, 19 A3, 18 B3, as `catalog/chips/74181.json` has them. Card
  1001 puts its lines named B on the chip's A inputs; that is the card, written as drawn.
- A5 done 2026-12-26: `chip_pins` in `tools/card-readings.py` takes a revision (8820A) from the
  `revisions` list of the part's file, the same rule as `ChipCatalog.Resolve`. All readings
  that were at 0 problems are still at 0 (1012, 1019, 1041, 1042, 1074, 1103, 1105 use one).
  Seen on the way, not changed: the reading check does not look up a pin on an `nc` line in
  the chip file (card 1054 writes pin 15 of a 14-pin file there and no problem is listed).
- A6 done 2026-12-26: reading of card 1121: the plug is `NORD10-CARD-EDGE`, R8 is `R`, and the
  three resistor packs are no longer parts (31 pins taken out of the nets; a note lists each
  printed number and the net its line reaches). `SW-DIP-4` is a FORMAT.md name and stays.
  Reading check: 0 problems. The card still waits for its 14 gate chip types.
- A7 done 2026-12-26: the seven values of the box in `SymbolBoxTests.cs` stand one per line;
  `dotnet format --verify-no-changes` on that file ends with 0.
- A8 waiting for Ronny: `McpHttpServer.cs` in the top folder shows as deleted on the Linux
  machine. Not touched.

### B. Records

- B1 done 2026-12-26: `tools/card-readings.py open-points <folders>` lists what a reading left
  for a person; [card-readings/OPEN-POINTS.md](card-readings/OPEN-POINTS.md) is its output for
  all 75 read cards (769 lines). MORNING-QUESTIONS.md 19 points at it and names the kinds of
  point that come back on most cards.
- B2 done 2026-12-26: the "Chips and wires on every card" section has the counts of today
  (67 cards with chips and wires, 39 with chips and no wire, 60 with no chips). HANDOVER.md is
  brought up to date at the end of the night.

### C. Chip type network (`typenet.py`, a new network `types-B`)

- C1 done 2026-12-26 on the Linux machine: types-A 162 known, 103 right, sure 41, right 41 (as
  in HANDOVER.md). A new training run of 25 passes: 171 known, 166 right, sure 140, right 139
  (HANDOVER.md has sure 133, right 132 from the other machine).
- C2 done 2026-12-26: with the exact shrink (C3) and a new run of 25 passes, types-B knows
  171 of the 172 kept-out boxes, gets 162 right, is sure at 131 and right at 130. The one sure
  and wrong answer is card 1041, 2A: checked as 8123 ("written 8123"), the network says 74157
  at 99.6 %. Both are four two-way selectors drawn as the same box; only the written type
  tells them apart (MORNING-QUESTIONS.md 21).
- C3 done 2026-12-26: `typenet.py` shrinks with its own `resize_area`, the same sums in the
  same order as `ImageOps.ResizeArea`; `typenet.py shrink 600` holds it against a line-for-line
  copy of the C# loops on 600 boxes: 0 pictures differ. (torch's area shrink, used before,
  gives other pixels.) With the exact shrink types-A scores 105 right of 162, sure 43, all 43
  right. The network file is now saved as one file (the exporter made a second `.data` file).
- C4 done 2026-12-26 on Ronny's answer: `types-B` is in the program with the list of types drawn alike (`models/types-B-alike.txt`); page reader version 10. Before the answer it read: waiting for Ronny: not in the program. Card by card on the kept-out cards no card is
  worse (right, types-A then types-B: 1026 39 and 54, 1041 32 and 42, 1042 28 and 51, 1056 5
  and 11, 1057 1 and 4), but one sure answer is wrong where types-A has none, and the tests
  `TypeGuesserTests` and `ReaderQualityTests` pin types-A's numbers
  (MORNING-QUESTIONS.md 21).
- C5 done 2026-12-26, hints only, nothing written into a card. A shape tells the kind of gate,
  not the family or the output kind (7400, 7403, 7437 and 7438 can be drawn alike), so none of
  this settles a type. What types-B says of the boxes with no printed type:
  1097: 13D 7414 (five boxes, all 1.00); 3C, 9A, 15C 7404 (0.94 to 1.00). That fits the parts
  list (3 pk 7404, 1 pk 7414).
  1121: 6A, 12A 7404; 14C 7414; 8A, 6B, 10C, 18B 7400; 16C 74132; 10A 7402; 8B, 10B 7432;
  18A 7410; 18C 7420; 14B 7450 (0.7) or 7451 (0.3).
  1054: 14A 74132 (0.96, 0.98, 0.69), the bar shape; 16B 74174 (0.92), neither printed 74114
  nor 74118. 1066: 13A 7402, 5B 7400, 19A 7400. 1068: 14B 8097 (0.95). 1034: 12B 7400,
  14B 7438. 1001: the 16 selectors 74151 at 0.5 to 0.9 (8D: 7485 at 0.55); 74251 is not a
  type the network knows, so this says nothing on 74151 against 74251.

### D. Pin-number network (`pinnum.py`)

- D1 done 2026-12-26, by the night session and not by a person: 48 lines drawn at random from
  the 22,820 `pins.tsv` lines of all read cards, each point drawn over its page and looked at.
  No number is wrong. 5 of the 48 are blotted prints that fit the number written (1061 12C.4,
  1009 10C.6, 1092 8D.2, 1011 4D.15, 1001 13E.14). 46 points lie on the wire end at the
  outline; 2 lie on the outline a few pixels beside the wire (1081 9B.15, 1080 4B.13). With 0
  wrong in 48 the share of wrong numbers can still be up to about 6 in 100.
- D2 done 2026-12-26: `pinnum.py --readings docs/card-readings --heldout
  tools/recognition/data/review-heldout.json` does all four.
- D3 done 2026-12-26: 166 NORD-10 cards, 25,027 wire ends.
- D4 done 2026-12-26 (the readings of 64 cards, 21,646 pin lines): 13,089 have a wire end of
  the same part within 12 pixels. Of the rest, 5,517 have no wire end within 30 pixels though
  the part has other ends, 2,830 are on a part the wire reader found no end for at all, 744
  have an end 12 to 30 pixels away. So the wire reader finds no end at about 4 of 10 read
  pins: that loss is bigger than the misread numbers. Worst cards: 1074 (1 of 182), 1008,
  1002, 1020, 1018.
- D5 done 2026-12-26: on the 1,702 read wire ends of the kept-out pages the wire reader
  settles 936 right, 70 wrong and leaves 696 open. The network trained on the other pages
  (13,089 read labels less the kept-out ones, plus the wire reader's sure labels on cards
  with no reading; 25 passes) gives the right pin at 1,638 of the 1,702 (96 %), from the
  picture alone, with no chip pin list to help. The labels are agent readings no person has
  checked (D1).
- D6 done 2026-12-26 on Ronny's answer: `models/pins-A.onnx` is the wire reader's normal way; the wire reader tests on card 1050 went from 201 pins settled and 17 of 22 pin pairs right to 284 and 39 of 40. Before the answer it read: waiting for Ronny. Done 2026-12-26: the program can read pin numbers with the network
  when asked to (`PinNumberNet`, `WireReader.Read(..., pinNet)`,
  `retroschematic read-wires --pin-net <net.onnx>`); without it nothing changes. Measured in
  the wire reader on the 1,702 read pins of the kept-out pages (ten cards): digit by digit
  936 right, 70 wrong, 696 open; with the network 1,424 right, 9 wrong, 269 open. Right
  and wrong per card, digit by digit then network: 1001 27/2 and 50/0, 1009 111/12 and 217/1,
  1012 120/9 and 171/0, 1013 99/9 and 186/0, 1018 24/4 and 28/0, 1032 138/13 and 223/0,
  1036 33/5 and 54/8, 1049 140/6 and 184/0, 1055 212/9 and 270/0, 1057 32/1 and 41/0. Card
  1036 has more wrong pins, so the network is not in `models/` and not the program's way of
  reading (MORNING-QUESTIONS.md 25). Tried and not better: leaving ends with no digit-sized
  ink without a number (1,328 right, 8 wrong, 366 open), and a second training of 40 passes
  with the readings of the night as labels too (1,438 right, 15 wrong, 249 open). Settled
  pins at ends where the readers wrote no number within 30 pixels: 6 digit by digit, 19 with
  the network; most are pins the readers left out (enable pins tied at the bottom of a
  chip), three repeat a pin that is read elsewhere on the part.
  Seen on the way: only 13,415 of the 22,820 read pins have a wire end within 12 pixels; the
  wire finder finds no end at the others, and that now loses more pins than the reading of
  the numbers does.

### E. Cards started and not finished

- E1 done 2026-12-26: 1055, 1058 and 1062 are read (0 problems) and written; `retroschematic
  check` gives 0 problems on each. 1054 and 1066 are read in full but wait for chip types that
  are not printed (MORNING-QUESTIONS.md 18 and 20): reading check 15 and 25 problems, for
  those positions only; not written.
- E2 waiting for Ronny: the types are not printed, so they are not settled from the drawing
  (MORNING-QUESTIONS.md, the questions on cards 1001, 1097 and 1121). What the new chip type
  network says of them is under C5, as a hint only.
- E3 open. Done 2026-12-26: 7447 is made from TI TTL Data Book 1976 pages 7-22 to 7-28 and
  is in the catalogue since the same day (`catalog/chips/7447.json`, BI/RBO as
  `open-collector-pull-up`; MORNING-QUESTIONS.md 23 and 27). 7455: no
  maker's book lists a plain 7455, only 74H55, 74L55 and 74LS55; `74H55.json` exists
  (MORNING-QUESTIONS.md 22). Still missing: a crystal, 2N4921, the MRRQ1BR relay, switch
  blocks, and MORNING-QUESTIONS.md section 5.

### F. New cards

- F1 done 2026-12-26: 1002, 1071, 1075, 1081, 1089 and 1120 are read (0 problems) and
  written; `retroschematic check` gives 0 problems on each. 1074 is read (0 problems) and not
  written: the card file has 2A as 74151 and the drawn pins fit 74161
  (MORNING-QUESTIONS.md 20). 1068 (14 problems) and 1034 (16 problems) wait for chip types
  that are not printed (MORNING-QUESTIONS.md 18). Both suites after the nine cards were
  written: 2157 model tests passed and 23 skipped, 181 window tests passed.
- F2 done 2026-12-26 on Ronny's answer: the card is the newest print; `tools/card-readings.py` has `print NAME [older]` and compares the older print with the card. Before the answer it read: waiting for Ronny: the reading tool already merges the pages of one card by net name
  (it does so for card 3207). What blocks is another thing: on the three two-page cards read
  so far the two pages are two prints of the whole card (MORNING-QUESTIONS.md 24), so a card
  is written from one page, and which one is Ronny's call.
- F3 partly done 2026-12-26 on Ronny's answer: card 1090 is written from its newest print (0 problems); 1096 and 1045 wait (MORNING-QUESTIONS.md, 27). Before the answer it read: waiting for Ronny (the same question). Read on 2026-12-26, a file per page, not written:
  1096 (prints C and D; 4 latch types differ), 1090 (prints V and F,G,H; each page alone 0
  problems), 1045 (two prints with other chip positions; problems of its own on each page).
  1122 (page 1 draws the transmitter part of print B, page 2 the whole card as print D; ten
  positions with no printed type, 131 problems for those).

### G. Later

- G1 waiting for Ronny: the boxes of the cards not checked yet. Ronny's answers: a check by an
  AI session counts but is marked; three cards first. Cards 1304, 1162 and 1156 are done
  2026-12-26; the other 62 wait for Ronny's look at them (MORNING-QUESTIONS.md, question 6).
- G2 done 2026-12-26 on Ronny's answer: round R001 is `models/det-L3.onnx`; on the 2A50 page the finds went from 432 to 376 (chips 19 to 25, gates 74 to 71). Before the answer it read: waiting for Ronny. Done 2026-12-26: one round (`retroschematic review-finish`, R001,
  2,000 steps, 23 minutes with the graphics card; 193 training pages, 23 kept out). On the
  kept-out pages, the finder in the program then the round's: chips 306 and 380 of 417 found,
  370 and 126 extra; gates 624 and 768 of 825 found, 581 and 146 extra. Not in use
  (MORNING-QUESTIONS.md 26).
- G3 not needed: no ND-100 page was trained on this night, so the source books were not
  opened.
- G4 done 2026-12-26: the Web page workflow was started by hand on commit `0f28ced` and
  ended with success.

## Chips and wires on every card (Ronny, 2026-12-25)

The goal: as many controller cards as possible with a complete drawing, chips and wires, read
by the program from the scanned pages. Where it stands, counted in `sheets/nord-10` on 2026-12-26 (166 cards): 67 cards
have chips and wires (3,127 chips), read pin by pin from the page and written with
`tools/card-readings.py` (HANDOVER.md says how); 39 cards have their chips placed from the
checked boxes (1,013 chips) and no wire; 60 cards have no chips, and 61 cards have boxes that
are not all checked (5,766 boxes). (On 2026-12-25 it was 4 cards drawn, 120 with chips and no
wire, 63 not all checked.) The wire reader is measured in
[CARD-LIBRARY.md](CARD-LIBRARY.md), "Reading the wires": on the one scanned page whose
connections are known it gets 17 of 22 pin pairs right and settles a pin at 201 of 408 wire
ends; a signal name is read right at 43 of 114 open ends (71 when look-alike letters count as
one). Nothing of it is written into a card. In this order:

1. A page to measure on that can be trusted. Card 1050 is the only scanned page with known
   connections, and its chip and gate boxes are the finder's own, with wrong position codes
   and outlines; that holds every number down and hides the reader's own faults (the test
   carries the right codes of 35 boxes for the measurement; the outlines are still wrong).
   Check the 93 boxes of card 1050 in the window (the tests that need them unchecked read them from a kept
   copy), then measure again. A second measuring page: draw one more small card by hand.
2. Pin numbers at wire ends. 95 of 408 ends have no number found, and 73 read a pin number
   that another wire end of the same part reads too. The letter network was trained on position codes and chip types, not on pin
   numbers; the checked pin numbers are 404 on one card (1002). More checked pin numbers are
   needed before a network for them can be trained and tested on a card it has not seen:
   check the 769 of card 3094 and the pin boxes of two more cards in the window. A first
   network was trained without checked data (tools/recognition/scripts/pinnum.py, on the
   pins the wire reader settles itself on 119 cards): on cards kept out it agrees with the
   wire reader at 88 % of the ends, and nothing independent measures it where the letter
   network fails, so it is not in the program. `retroschematic read-wires --crops` writes
   the pictures it trains on.
3. Signal names at open wire ends. Read the names on wires that run up and down too; read the
   number in the circle of a backplane pin (the circle is joined to the wire, the digits in
   it are loose); train the letter network on names (M read as H, D as O are the common
   misses) once checked names exist; decide with Ronny how a name that can be read two ways
   (CLE0 or CLEO) is stored.
4. From readings to a card: a step in the editor that writes the read wires and names into
   the card as connections marked inferred, with the command, the MCP tool, the window
   command and tests, and a stage for a card whose wires are read in part, so that it is not
   shown as drawn. Only when steps 1 to 3 give a measured accuracy Ronny accepts.
5. Parts with no box: resistors, capacitors, switches, the connector. The wire finder leaves
   a closed loop of lines alone; nothing reads what it is.
6. Chips still not placed on the 120 cards, 1,866 positions: 1,080 have no chip type
   anywhere, 434 name one type in the check comment that the catalogue has no file for
   (8820A 69, 75110 23, 74LS253 23, DM6305 17, 74LS163A 16, 2147 and 2147-3 32, 74S201 15),
   241 name more than one type in their comments, 21 have boxes with two types, and the rest
   have a code that is no board position. Chip files are made from the datasheets, most used
   first.
7. The 63 cards whose boxes are not all checked, and card 1125 (left out, see the questions).

**After that:** checked cards in rounds of five, step 1 (below). Chips with behaviour in the catalogue all have a test against their datasheet table; the 8820 has no table (its strobe level is read from the transistor drawing, see its unknown list), and AD558, AM9517, HP5082-7433, ICL7660, the three PALs, TL061, VP5 and Z80A CTC have no behaviour yet.

## Board photos on the round-of-five cards: finder, rows, corners (2026-12-12)

Board facts and photos are on 1018, 1020, 1025, 1026, 1042, 1047, 1056, 1057, 1109 (1041 has no
photo in the catalogue). Open, in order:
- **Photo chip finder (trained).** The colour rule fails on most of the 28 NORD-10 photos (measured
  2026-12-12). `tools/recognition/scripts/photonet.py` and the window side are built; no model yet.
  Ronny checks every chip on three photos (1056 `322055-component-side-A`, 1002
  `322001-component-side-I-new`, 1020 `322019-component-side-III`; 1056 cleared to start empty),
  then Claude trains, measures on a photo left out, and runs it on all nine cards.
- **Board rows per card.** The window has the drag tool, Use rows, and rows suggested from the
  drawing's codes (refused when a found chip falls outside them). They need the trained finder's
  chips. On 1056 (checked against the drawing's codes and types): row A is the top row at the
  fingers, columns count from the left, the bottom chip row is D, and the right half's rows sit at
  other heights than the left half's.
- **1056 box 2 against box 16:** the chip at 1A is printed SN7432N on the photo (box 16 says 7432,
  box 2 says DM8160); Ronny settles it in the chip box check.
- A3: board corners on every component photo (today the outline the app finds, "may be off").
- C8 (photo chips held against the drawing) on all nine, before the next training run.
- Find out which NORD-10 cards in the version 9 type training had photos and a C8 check.

## Better chip codes and types: checked cards in rounds of five (Ronny, 2026-12-10)

Why: the type network was trained on all 239 NORD-10 pages, but on answers the app made itself,
so it learned the app's mistakes too (+3 right types only). Only person-checked answers break
that. Plan, in rounds:

1. **Ronny checks the five cards already imported** (1026, 1041, 1042, 1056, 1057) in the app's
   review panel: accept or correct the position code and the chip type at each chip and gate
   box. Their hand readings (one reader by eye) are only a starting point; Ronny's checks replace
   them as the truth. Before he starts, Claude makes sure a correction of a type in the panel is
   stored and goes into the training export (today the export takes chip and gate boxes, pin
   numbers and position codes; that it takes the chip type is not yet proved).
2. **Claude imports five more NORD-10 cards** through the app (the IMPORT-WORKFLOW recipe: board,
   page analysis, kept analysis), one-page I/O cards like the first five, none of them 1050.
   No reading by eye into the files.
3. **Train from the checked boxes**, all of them: the detectors, the letter network and the type
   network. Pictures the app labelled itself are added only where a check from the drawing
   agrees (the type's count on the parts list; later the pin numbers against the catalogue).
4. **Measure on the five new cards before anyone checks them** (they are pages the models never
   saw), and on 2A50 and the SCSI test pages. The measure is: position code right, chip type
   right, chip type wrong, per card. A model is kept only if no card is worse.
5. Ronny checks the five new cards; they join the training; five more are imported; repeat.
   Each round's figures are written into BUGS.md B40.

Also planned, so the checks can be automatic later: a pin-number reader (the "full reading"
section below, step 2) - pin numbers tell an 8831 from a 7404 where they are drawn alike.

## Full reading of a new scan without an LLM (Ronny, 2026-12-09 - the goal of the recognition work)

A new original ND schematic must be read by the app's own trained models - chips, pins, pin
numbers, text, position codes and wires - with no LLM looking at the page. Every check a person
makes feeds the training, and the models can be trained again later as the app grows. Measured
2026-12-09: the detectors find chips and gates, read about half the position codes, read no pin
numbers; the app finds no wires (the prototype joined 5.9 % of the pin pairs on page 64); a
training round takes only the checked chip and gate boxes. In this order:

1. The training export takes every checked kind. Done for pin numbers and position codes
   (2026-12-09: class pinnum and poscode, with the text and who settled it; card 1002 page 1 gives
   404 pin and 30 code boxes). Left: labels at pins, connector circles and junction dots have no
   review box kind yet, so nothing checks them and nothing exports them.
2. A pin-number reader trained from the checked pin boxes, measured on a page it never saw.
   Start measured 2026-12-09 (PinNumberReadingTests): the letter network reads 85 of the 404
   checked pin numbers of card 1002 page 1 right; in 207 boxes the piece finder keeps no ink at
   all (digits touching a wire go with the wire), in 75 the pieces do not match the digit count.
   Found 2026-12-09: pin digits are smaller (mostly 12 to 22 pixels against 21 for the text) and
   the finder kept only 18 to 38; with 10 to 26 and thin pieces allowed, 219 of 404 are read right,
   44 boxes keep no ink, 75 have too many or too few pieces, and a 0 is often read as 9. Next: a
   digit network trained on the checked pin boxes, at their own size, in Python like the other
   networks (owner, 2026-12-09). First score: trained on the left half of 1002's pin numbers,
   measured on the right half (same page, so the score is too kind); replaced by a score on an
   unseen card once another card's pin numbers are checked (owner: both).
   More pictures (owner, 2026-12-09): harvest from the 11 documented pages that know each chip's
   box and its pin numbers but not where they are written (card 1050 and the 10 answer keys):
   digit pieces at each chip's edge, a reading kept only when it is a real pin of that chip not
   used yet; a sample of the kept ones is checked against the drawing and the error count
   reported before anything is trained on them. First run 2026-12-09 (`tools/recognition/scripts/pinharvest.py`,
   NORD-10 key pages 61-63, 65, 66): kept 207, 82, 55, 7 and 14 numbers. The sample of page 62
   (82 kept) checked by eye: about half are wrong - letters of chip names (11A, 10C), parts of
   symbols and misread digits that happen to be pins of the chip get through. On pages 65 and 66
   every number lies near two parts, so those keys' boxes need checking against the picture. Not
   trained on. Next: train first on the checked 1002 pin numbers (the split), then harvest again
   with that better reader and check the sample again. First training 2026-12-09
   (`tools/recognition/scripts/pindigits.py`): a small new network trained from nothing on the left
   half of 1002 (127 boxes whose pieces match the digit count, 185 digits), scored on the right half
   (207 boxes: 17 with no piece, 32 with a wrong piece count, 158 readable): the new network reads
   79 right, the old letter network 120. Too few examples to start from nothing. Next: start from
   the letter network's own weights (rebuilt from its .onnx file, as reviewround.py does for the
   detector) and train it further on the digits. Done 2026-12-09 (`START=letters`): the rebuilt weights give
   the .onnx scores to 6e-6; trained further on the same 185 digits it reads 144 of the 158
   readable right-half pin numbers (the old network 120), 144 of all 207 right-half boxes (70 %).
   Same page, so too kind. Left: the 49 right-half boxes with no piece or a wrong piece count
   (the piece finder), harvesting again with this reader, and an unseen card. Harvest again with this reader
   (2026-12-09, pages 61-63: kept 207, 89, 57): the page-62 sample by eye is better but still often
   wrong - two digits joined in one piece read as one digit ("12" as 3), letters and symbol parts
   read as digits ("10C" as 9, an F). A certainty limit (MINP=0.95) changes almost nothing: a network
   that only ever saw digits is sure about anything. Next: a "not a digit" class trained on the
   pieces of 1002 that lie in no pin box, and joined pieces split before reading. Tried 2026-12-09: an 11th "not a
   digit" class from 1002 pieces in no pin or code box (NEGRATIO junk pieces per digit). With 1 per
   digit it calls 955 of the 1073 right-half junk pieces "not a digit" (89 %), but pin numbers drop
   to 133 of 158 (144 without the class; 3 per digit: 123, 0.5: 135). The page-62 harvest sample is
   about as wrong as before: most errors are pieces holding two digits or a digit joined to a line,
   which no class can fix. So the piece finder is the next step, not the network: cut a digit off
   the line it touches and split two-digit pieces by width. Split tried 2026-12-09 (SPLITW: a piece at
   least that many times as wide as high is cut at its thinnest column in the middle half; no
   not-a-digit class): right-half pin numbers 0 = 143, 0.8 = 149, 1.0 = 152, 1.2 = 148 of 207
   (old network with the same pieces 120-125). 1.0 is best but small: wrong piece counts only fall
   32 -> 28. Digits joined to short lines are left; that is next. Looked at all 47 right-half failures
   (2026-12-09): 16 boxes have no piece because the digit is either broken into bits of 2-7 px
   (faint pen) or joined to a wire's piece; 20 two-digit numbers are still one piece (narrower
   than high, so the split does not fire); 7 boxes also catch bits of a pull-up symbol; circled
   connector numbers (47, 84, 35, 42, 64) have the circle in their piece. Joining gaps
   (CLOSE=2 / 3) makes it worse: 152 -> 132 -> 85 right, as digits glue to neighbours. Next:
   read a box as a whole (slide the reader along it) instead of trusting pieces. First whole-box reader
   (2026-12-09, `tools/recognition/scripts/pinbox.py`: the box picture plus 6 px, one network
   with a tens answer and a units answer, trained from nothing on the 187 left-half boxes):
   140 of 198 right-half boxes right, with no piece cutting at all (pieces + digit reader: 152
   of 207). Next: use the whole-box answer where the pieces are wrong in number, and score both
   together. Done 2026-12-09 (`PIECES=` in pinbox.py): pieces read where their count matches the
   digit count the whole-box reader saw (154 boxes), the whole-box answer elsewhere: **170 of
   198 right (86 %)**, against 152 and 140 alone. Still one page, one pen. Next: harvest the
   documented pages with this pair, check a sample, then train both on more than one card. Harvested 2026-12-09
   (BOXREADER=: keep a number only when both readers agree): pages 61-63 kept 93, 68, 23. The
   page-62 sample by eye: about 60 of 68 right (the first harvest was about half wrong). Wrong ones
   seen: an F read 5, a "13" read 3, a "7:" read 1, a "14" read 4. Next: train both readers on
   1002 plus these harvested pages and score on 1002's right half again. Whole-box reader trained on
   1002 left (187) plus the 184 harvested numbers (EXTRA= in pinbox.py, 2026-12-09): alone 140 ->
   145 of 198, together with the piece reader 170 -> 171. A small gain: other pages help a
   little. The real test is still an unseen card with pin numbers checked by a person. Ronny chose
   card 3094 Ethernet II as the unseen test card (2026-12-09). Steps: check its 192 found chip
   and gate boxes and give each its position code; then put the readers' pin-number guesses on
   its pages as boxes; Ronny accepts or fixes them; then score. First try 2026-12-09
   (`tools/recognition/scripts/pinguess.py`, numbers near a found chip or gate box): 1910 pin
   boxes on the five pages, 1228 where the two readers differ; page 1 looked at by eye: most
   are wrong (labels inside chips and position codes caught, many real pins missed or misread).
   The page scale is the same as 1002 (gate boxes 37 px wide on both), so the readers have
   learned 1002's pen, not ND digits. Not written to the card: too many boxes to fix by hand. Ronny's choice
   (2026-12-09): I read the pin numbers of 3094 page 1 at high zoom (like 1002's first key) and
   write them as pin boxes through `read-texts`; he accepts or fixes them in the window; the
   readers then train on page 1 and are scored on pages 2-5. Done 2026-12-09: 315 pin boxes
   on page 1 (of 709 number-like pieces near chips; codes, letters, labels inside chips and
   unclear ones left out), all "not checked" with the question "read by one reader". Pins with
   no piece of their own have no box yet: Ronny adds them with Add pin number. Waiting for his
   check. Pages 2-5 read the same way the same day (Ronny: "go on with 3094"): 102, 143, 136 and
   73 pin boxes; 769 in all on the card. Page 5 (the LANCE and its serial chip) has many
   numbers inside the chips that are signal labels, not pins, so it got the fewest.
3. Wire finding in the app (lines, joining dots, connector circles), then a tracer that proposes
   connections, scored against the connections in the saved sheets (pin A joined to pin B).
4. Each model retrainable from the app, a new one measured on unseen pages before it replaces
   the old.

## Help the person catch misread and misdrawn pins (Ronny, 2026-12-07; in this order)

1. **The label at a pin**: built and run once on card 1002 page 1 (2026-12-08, results in
   tools/recognition/README.md: 231 of 404 pin boxes get a label, the role pass rightly asks
   nothing). Left: match a read label to a signal name with its subscript left off, the subscript checked
   against the pin's known polarity instead (owner, 2026-12-09: pin names already say what is
   inverted; no `_1` form); the letter O against the digit 0; box 210 on that page
   is a connector circle stored as a pin box.
2. **Board photo checks the chip at a position**: the comparison of the print on the photo with the
   drawing is built (PhotoCheck). A board photographed turned a quarter (card 3207, handles
   sticking out) keeps corners set by hand (owner, 2026-12-09: no new rule).

## Release downloads: open items

- Trimming: the JSON code is now made by the compiler, and the command-line tool is published
  trimmed (106 MB -> 46 MB on win-x64, same output, measured 2026-12-08). The window program is not
  trimmed: RetroFrame.Avalonia and Avalonia's DataGrid give trimmer warnings of their own (IL2104),
  and no test runs a trimmed window. The trimmed tool on Linux and macOS is proved only by the next
  tag's release run.
- The new layout (the window program, which is also the MCP server on 127.0.0.1:5720 while it
  runs, in one folder with `cli/` beside it; RetroSchematic.app on macOS) has not run on GitHub
  yet (the last release run was v0.1.0, 2026-11-24): the .icns step, codesign of the .app and the viewer starting on macOS are
  proved only by the next tag.

## Assisted reading: open items

Phase 1 is built: the models (`models/`), the page analyser (`RetroSchematic.Recognition`, a port
of the offline prototype that gives the same 19 chips, 74 gates and 81 codes on the 2A50 page),
symbol boxes in the format (version 3), the Original view's Analyse page / accept / wire assist,
boxes drawn, moved and sized by hand, circles tied to their connector pin and diamonds to their
signal, the analysis kept in the sheet's files (FORMAT.md, "Kept page analyses"), and the MCP
tools. Left:

- The prototype's rule-based finds (`classic.py`: wire lines, junction dots, circles) and its wire
  tracing are not ported; wanted now, see "Full reading of a new scan" at the top.
- A page needing a turn or a scale change is read the prototype's way, but no such page is in
  the repository, so those paths have no test against the prototype. A grown page uses bilinear
  filtering where the prototype used cubic.
- Training: once 10-20 cards have accepted boxes, retrain the detector on them and measure it on
  a card it has never seen before trusting it.

## Pin numbers and position codes: open items

- Card 1002 page 1: drawn pins with no box (on 12C: 1, 4, 13, 14, 15), and 79 pin boxes with no chip
  stored (not looked through: some can be rightly without one).

## Queue from the 2026-11-23 session (in this order)

- PCB photo grid, open items (the grid itself is done: `catalog/boards/`, the sheet's `pcb`
  section, the Chips and Corners views): (a) owner's decision - the rows are NOT the same on
  every NORD-10 board (measured on 26 boards), so each sheet carries its own `pcb.rows` and the
  board type file gives the columns only; (b) the 2A50 old solder-side photo: the board is not
  found automatically (the shape found is wrong), so the grid uses the whole picture until its
  corners are set by hand; (c) the 156 x 179 mm NORD-10 cards are not measured; (d) ND-100:
  the steps are measured but how ND's position codes name them is open until an ND-100 sheet
  is read.
- Later, after the grid: find each chip's exact outline on the photo by analysis and fill in
  the boxes (still editable by hand).
- Datasheets (owner's decision 2026-11-23): no whole data books and no bulk PDF commit.
  A datasheet is added only for a chip that a read card actually uses, as the cards are read.
  Each one is stored as OCR'd text (Markdown) of the pages that chip needs, plus its figures
  (pinout, function table, timing) made again as SVG from the original PDF, so it stays small
  but useful. The web link to the original PDF is kept in the chip file. Not started.
- ND-100 plug rows in pin references (`P.C.a.17`): see section 8.
- Chip catalogue: more function tables can go into `ChipHowItWorksTests` (with the datasheet
  page), as was done for the chips the cards use.

## 0. Sheet 2A50 - what the wire reading left open

- ICW with bit 4 and bits 0/1 in the same write: the clear (CL1) and the enable clock (ICW0
  rising) end together; which wins is not on the drawing (`docs/2A50-interrupts.md`).
- Front connector pins (circled 81-95 with V.24 names) are written `F.` as `inferred`; the
  supply pins circled 62/63 and 66/67 are taken as backplane pins, also `inferred`.
- The lever positions of 15E and 1E on the component-side photo cannot be read (rocker
  switches, the pressed side is not clear); they are `open`. Which block is 15E and which 1E
  on the photo is inferred from the chips beside them. The meaning of "on" is inferred for
  both (switch to ground against a pull-up), not read.

## 1. Symbol catalogue - what is still missing

Done: all 128 parts of ND-13.003.01 have a cut-out and a file in `catalog/symbols/nd1976/`; the 31
gate symbols have a description, the marks that tell them apart, and the manual's formula; NAND,
NOR, NOT, AND, OR and XOR are drawn in both styles from one pin table, checked by `GateShapeTests`.
`docs/SYMBOL-CATALOG.md` shows it all. Still missing:

- a datasheet for DC1035T (its file holds the pins and tap times from the ND pages; maker,
  tolerances and loads are not known), and a real 74H datasheet for 74H11 and 74H21 (they carry LS
  figures);
- COM 2601 (sheet 2A50) has a chip file but no runnable behaviour (its datasheet leaves gaps);

## 1b. Signal names and layout

- Automatic net names: unnamed nets on the sheets carry names like `N_11D_1` that the reader
  wrote by hand; nothing makes them, and no field says a name is automatic rather than printed.
- Keeping the layout as on the scan. The scan can be shown behind the drawing (View menu), but
  the sheet stores no corners or scale for its pages, so it is only fitted to the drawing's frame
  and does not line up with the chips.

## 2. Logic description of each part

- The COM2601 needs its own model; one exists in C# in RetroCore
  (`Emulated.HW/SMC/COM/COM2601/COM2601.cs`).
- A serial engine for the UARTs (TMS6010 described from the TMS 6011 sheet, COM 2601): the format
  has no way to say "shift at 16 times the bit rate"; it needs a format addition, and the TMS 6011
  sheet does not say which clock edge shifts (`docs/BUGS.md` B3).

## 3. Avalonia viewer

The window has no logic of its own: every action calls the shared libraries, and the
command-line tool and an MCP tool can do the same.

- Wires start at the pin ends, which are the same in both symbol styles except the ND AND
  gate's output (10 units further right), so switching style still moves those wires a little.
- A picked bus signal: the Details panel lists the other cards in the library that use the same
  bus pin, and a click opens that card with the signal lit (owner, 2026-12-09: list, not light).
- Editing: a chip whose formulas are not plain
  gates (7474, counters) is placed without gate symbols and shown as a pin list.

## 4. Converters

- KiCad: footprints (left empty: the chip files give DIP-n but not the row spacing) and wires
  instead of labels in the schematic.
- Logisim (docs/BUGS.md B31): one-shots, memories, analog conditions, parts that read their own output and parts with no
  behaviour stay empty.
- EDIF if a tool needs it.

## 5. Verilog export

Written: `Model/Export/VerilogExport.cs` and `VerilogTestBench.cs` (CLI `export --verilog`, MCP
`export_verilog`, File > Export to Verilog); the 2A50 IOX write runs in Icarus with the
simulator's values on every line, and both cards pass Verilator lint. The synthesisable form
(`VerilogExport.Synth.cs`, `--synthesis`, MCP `synthesis`, File > Export to Verilog for an FPGA)
passes Verilator lint and Yosys 0.9 `synth` on both cards, and the two 2A50 IOX writes run in
Icarus and Verilator with the simulator's value on every line it knows. Still open:

- the synthesisable form (BUGS.md B30): lines the simulator leaves at x are not compared (73 and
  93 of 194 on 2A50), the stored bit left after set and clear acted together on a 7474 (set
  wins; both outputs are high while both act, as the datasheet prints), the value of a line two
  drivers fight over (the first wins; `rs_clash` is raised, tested); then a real FPGA board;
- test benches for 3207 once it has scripts (every LogicSim2A50Tests script has one).

The checks marked `VerilogTools` (VerilogExportTests) need Icarus Verilog and Verilator in WSL
(Ubuntu: `sudo apt install iverilog verilator`); they are skipped only when the tool is not
there. Installed here (checked 2026-11-29): Verilator 5.025, Icarus Verilog 11.0, Yosys 0.9.
The `LogisimTools` check (LogisimBuildTests) needs Logisim-evolution 3.8.0 at its installer's
place and Java on the PATH.

## 6. Renderer

- A wire not fixed by hand is routed again after every change, and can still take a long way round a busy corner of a sheet.

## 7. Virtual buses and blocks - what is still open

Blocks follow FORMAT.md, "Format version 2". Buses follow FORMAT.md, `layout.buses`.

- An instance with no position is put in a row below the chips, not among them; a block with
  many ports (read multiplexers: 45) makes a tall box.
- The trace lights the ports a signal goes through and the Details panel lists every level it
  reaches; the drawing of the other levels is lit only when that level is opened.
- Verilog export of blocks (one module per block) belongs with section 5.

## 8. Connectors and signal facts - what is still open

- Card 3207 (SCSI/floppy): its plug A and B files hold the pins and printed labels only. What
  the floppy signals mean, and which SCSI pins carry what in single-ended vs differential mode
  (sheet 18, part 18A), is read with the logic sheets. Other cards with the same plug A or B
  wiring are added to the file's `usedBy` list when their drawings prove it.
- ND-100 plugs A and B: ND-06.016.01 I.2.3 says 64 lines each, but card 3207 uses all three
  rows of both (plug B: 75 positions). The drawing wins for the card; the general rule stays
  open until a copy of ND-06.017.01 "ND-100 Backplane/Bus Description" (1979) is found. It is
  listed as not available in the sintran.com library mirror (checked 2026-11-27).
- The board edge view (finger positions) knows only the one-row NORD-10 card edge. ND-100 row
  pins (`P.C.a17`) are read by the format and counted (the view says how many it does not show),
  but they cannot be drawn yet. The edge, the order A, B, C, the row nearest the edge and pin 1
  are now in catalog/boards/nd100-card.json (`plugEdge`) and the plug file (`edgeLayout`), from
  ND-06.016.01; what is still missing to draw them is where each plug starts in mm along the edge
  and the pin pitch measured on a photo. The row count of plugs A and B waits for ND-06.017.01.
- Inside a block, a signal that reaches a connector only on the top level shows the connector
  box there; the block's own port is the way in.
- 2A50 signals the reading document does not explain (DEQL, OSC, the SMN switch lines, the
  numbered N_ nets and others) have no description; a backplane signal among them shows the bus
  catalogue's text.

## 9. Logic simulator and its MCP tools

The engine and its MCP tools are in `Model/Sim/` and docs/MCP-COVERAGE.md. Still open:

- IOX cycles: when the card drops its answer is in no document; the ND-100 bus termination
  is read (880630 document) but not modelled as `idle` (owner decision); the NORD-10 CPU's BD driver enable delay is not on sheet 2A11 (BUGS.md B36); register read and write need a card's register list (B37); whole-card
  values the reading does not give (B38);
- 3207 (SCSI/floppy) register reads and writes: the ND-100 cycle is built and the register map
  is in docs/3207-reading.md (memory address register settled 2026-11-30); the address decode
  is read (sheet 22), but the device number comes from PROMs 11F and 10F, whose contents are not
  known, so no IOX can be answered in the simulator yet (B36);

- `timingLimits` entries the simulator does not check (catalog/chips/FORMAT.md, Timing limits the
  simulator checks): other kinds (cycle times, which can differ by the kind of cycle on one pin; recovery and release
  times, output frequencies), a `pulse
  width` whose pin word gives no level (85 entries, such as `CLOCK` or `CLOCK or CLEAR`) and pin
  words that name no exact pin; each run lists them in `timingLimitsNotChecked`;
- the 7 timing entries still in loose words (7450, 7494, 8553; BUGS.md B23): their pages do not
  name the pins, so each needs another page (logic diagram, waveform) that does;
- memory contents: a PROM's or PAL's fuse map, when one is found, given to the simulator (a RAM
  holds its written words);

## 10. Web version - what is still open

The viewer runs in a browser from GitHub Pages (the Avalonia browser target, read-only, the
same libraries as the desktop program); the Web page workflow is started by hand. Open:

- The tool row is longer than the window at 1600 pixels wide.
- "Bus use" fetches every card before it shows anything.
- The Display page of Settings shows words that are true for the desktop program only.
- The pre-release named "web-page" shows on the Releases page.
- Whether the page stays under the size limit of GitHub Pages as cards get photos is not
  measured.
- The status line was made selectable in RetroFrame; that it is so on the live page is not
  checked.
