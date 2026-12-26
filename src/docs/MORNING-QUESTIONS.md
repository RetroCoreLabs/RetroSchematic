# Questions for Ronny

Questions that came up during work and did not stop it. Each says what the thing is, what was
done meanwhile, and what the answer changes. An answered question is taken out of this page.

## 2. Card 1125 was left out of the chip placing

The file of card 1125 (transceiver data) had a change in the working folder that was not made by
the session that placed the chips, so it was not touched. Its boxes are all checked, so it can
have its chips placed like the other 120.

What the answer changes: say whose change that is, or that it can be committed as it stands; the
card is then run through `retroschematic place-checked`.

## 3. Two delays in chip files that no datasheet page settles

BUGS.md B23 keeps two timing entries open because the datasheet page does not name the pins:
the 7450's delay "from an input of a 7460 expander" and the 8553's "enable/read to output".
Until 2026-12-25 no card used these chips. Now the 7450 is on 15 positions and the 8553 on 4.
The simulator uses its 1 ns unit delay on those paths.

Done meanwhile: the timing test names these two entries and fails on any other.

What the answer changes: either the two stay as they are (a simulation of those cards is not
exact in time on those paths), or Ronny says which pins the datasheet means and the chip files
get them.

## 4. Positions where the checked boxes name two chip types

On 21 chip positions the boxes of one position carry two chip types (for example card 3006
position 1C: 74174 and 7474; card 3020 position 27G: 74LS112 and 74S112). No chip was placed
there. `retroschematic place-checked <card>` lists them for each card.

What the answer changes: nothing until a person looks at each of the 21 on the drawing and sets
the right type on the box; the chip is then placed by running the command again.

## 5. Chip types the catalogue lacks

About 950 chip positions on the checked cards have a type written in the check comment that the
catalogue has no file for (about 150 types; the most used: 8820A, 75110, 74LS253, DM6305, 2147,
2102, 8837, 25LS2569, 74S201). No chip is placed there. A chip file is made from the chip's
datasheet, one by one.

Done meanwhile: the catalogue already serves a 74 family part with no file of its own from the
plain part's file (74S153 from 74153). Where the check comment says the catalogue lacks the
type and that rule serves it, the chip is now placed: 179 more chips on 28 cards.

What the answer changes: the order. Either the most used types first (most chips placed per
file), or the types that finish whole cards first.

One more thing to settle there: a type with a letter after the number (74LS163A on 16
positions, 74LS257A on 8, 8820A on 69) is not served from the file without the letter
(74163, 8820). Whether the part with the letter has the same pins has to be read in its
datasheet, type by type; nothing was assumed.

## 6. The 63 cards whose boxes are not all checked were not touched

Those cards hold 6,389 chip and gate boxes that nobody has checked. Checking them means
looking at each box on the scan and setting its position code and chip type. That was not
done: question 1 asks whether a check made by an AI session counts at all, and the window
program was not running, so there was no way to do it through the program.

What the answer changes: if such checks count, an AI session checks those boxes through the
window program, card by card, and the chips are placed as on the other 120. If they do not,
Ronny checks them in the window.

**Ronny, 2026-12-26: "Counts, but marked".** An AI session may check the remaining boxes; each
such box is marked, so it can be told apart, left out of a training round, or looked over
later. Done the same day: the mark itself (`checkedBy` on a review box, written by the MCP
tools, shown in the app's list, `review-finish --person-only`; `docs/CARD-LIBRARY.md`, "Who
checked a box").

**Ronny, 2026-12-26: "Three cards first".** An AI session checks three cards, Ronny looks at
them in the app, and only then are the others started. The three are done and saved, every
box marked `an AI session, 2026-12-26`, and every box was looked at as its own cut-out:

| Card | Boxes | The finder's boxes | Added |
|---|---|---|---|
| `sheets/nord-10/1304-nordcom-74-sgb.rsc` | 80 | 14: 2 moved into place, 12 rejected | 31 chips, 35 gates |
| `sheets/nord-10/1162-channel-data-driver.rsc` | 51 | 30: 26 moved into place, 4 rejected | 2 chips, 19 gates |
| `sheets/nord-10/1156-smd-unit-control.rsc` | 51 | 43: 38 moved into place, 5 rejected | 6 chips, 2 gates |

Time, by the stamps of the work files: about 5 minutes for card 1304 (the tools for the work
were made in that time too) and about 2 and a half minutes for the other two together. Left
after these three: 62 cards with 1,743 chip boxes and 4,763 gate boxes (cards 1050 and 1125
are among them; card 1050 stays unchecked, it is the measuring page).

What Ronny should look at on the three cards:

- 1304: the drawing's gates need three 7400 packs (4A, 2E, 18A), but the 7400 and 7402 counts
  in the parts list are cut off by the page edge, and the total of 39 leaves 4 packs for the
  5 that 7400 and 7402 need together. The code of the two spare gates is smudged; 18A is
  worked out from the pin numbers. The place of the 75361 is read as 4DE.
- 1304: 7492A, 7493A and 2102-1 have no chip file by that name, so those boxes have a place
  and a note but no type.
- 1162: 26LS31 and 26LS32 have no chip file, so the 38 driver and receiver boxes have a place
  and a note but no type.
- 1156: the types of the gates, the 74123 and the line drivers and receivers come from the
  parts list. 16B is taken as the 75108 because its symbol has the double line and the other
  three receiver packs do not.

**Ronny, 2026-12-26, on training: "Both, measured apart".** Later one round on the boxes a
person checked and one on all checked boxes, both measured on the same kept-out pages; the
better one is offered to Ronny with its numbers. NOT done yet.

## 7. A name that can be read two ways

A hand-written zero and a capital O are the same shape, so no reader can tell CLE0 from CLEO,
or BD0 from BDO, from the ink alone. The name reader can match two such names as the same
signal, but it cannot know which spelling to store.

What the answer changes: either a rule (letters first, digits last: BD0, and a signal list for
the names that end in a letter O), or the name is stored as read and marked for a person to
confirm.

## 8. Positions drawn as two-position codes

Eight boxes carry a code such as `15-16BC` or `1AB` (cards 1002 and 1045): one symbol on the
drawing that stands for a part across two board positions. The card format takes one position
per part, so nothing was placed.

What the answer changes: how such a part is named in a card (one part with a two-position
reference, or two parts).

## 9. Cards read whole by AI sessions: what to spot-check

The cards with chips and wires added on 2026-12-26 were read from the drawing by AI sessions
into reading files and written by `tools/card-readings.py`. Each passes the card check. Nobody
compared them wire by wire against the drawing afterwards. The card check lists advisory lines
on several (a signal nothing drives, an open-collector output with no pull-up); these were not
gone through one by one.

Which cards, and what each reading left open, is in each card's note (the Notes panel).

Question: is the card check enough for these to count as drawn, or does Ronny want to look at
some wires on each first?

## 10. Gate chips whose type is printed nowhere

Cards 1121 (panel control) and 1017 (drum timing) have no parts list and print no type at the
gate symbols. A two-input NAND symbol fits 7400, 7403, 7437 and 7438; an inverter fits 7404,
7405, 7406 and 7416.

- 1121: 14 gate chips have no type in the card file. The card is not written; it waits.
- 1017: the checked boxes carry types for its 10 gate chips (7400, 7404, 7451). The card is
  written with those types marked as worked out.

- 1097 (process console control): four inverter chips (3C, 9A, 13D, 15C) are drawn alike with
  no type. The parts list has three 7404 and one 7414 and does not say which position holds
  the 7414. The card is read but not written; it waits.

Question: where do the types in 1017's checked boxes come from, and can the board photos of
1121 and 1097 settle theirs?

## 11. Two kinds of written chip name the catalogue does not look up

- `AM2942` (6 positions): the catalogue has `2942`, but AM is not in the list of maker's
  letters dropped from the front of a name (SN, DM, MC, N - the owner's list).
- `2147-3` (16 positions): the catalogue has `2147`; the -3 is a speed grade.

Question: add AM to the list, and let a dash with a number at the end fall back to the plain
part (pins the same, the part keeps its written name)?

## 12. MCA2-55 optocoupler (cards 1113 and 1057)

No maker's datasheet prints the name MCA2-55. The Monsanto 1977 catalogue has an MCA255
(photo-Darlington, 6 pins) whose pins fit drawing 1113. That the two are one part is not
proved, so no file is written and both cards list the part as having no file.

Question: take MCA2-55 to be the MCA255?

## 13. Findings in existing catalogue files, not changed

- `74148.json` says input 0 is the double load; Fairchild's sheet for the same-pin 9318 says
  input 0 is one load and inputs 1-7 and EI are two. The TI page has not been read.
- A 74L54 on a drawing would be served from `7454.json`, whose pins differ from the L part.
  No card names a 74L54 today.
- `VP5.json` has pins 1, 12, 11, 10 only; card 1080 also draws 24, 13, 14, 15.
- `8833.json` and `8835.json` carry working notes in their text.
- 74S299 pins 8 and 17 are printed QA' and QH' on the datasheet; the file names them
  `QA PRIME` and `QH PRIME` because a prime mark is not allowed in a pin name.
- Card 3044: a check comment gives a 74LS266 gate as inputs 9, 10 and output 8; the datasheet
  has 8, 9 and 10. The box has not been looked at.
- Card 3013, box 202 (18B, half of a 74LS490) is stored as a gate box, not a chip box.

## 14. Points on cards written on 2026-12-26

- Card 1020 (teletype buffer): the parts list says 2 packs of 7400, and three positions are
  typed 7400 on the drawing.
- Card 1049 (magtape control B): the resistor packs are typed `220OHM/330OHM`, a name made from
  the parts-list line; no part file has that name.
- Card 1042 (digital output register): position 16C is typed 7400 from the print on the board
  photo, marked as worked out.
- Card 1098 (device switch): 41 resistor ends go to supply bars with no text and are left open.
- Card 1107 (disc sequence): the relay under 19A is written as `K-19A-1`, type `MRRQ1BR` (the
  sixth letter could be B or 8). The card format has no letter for a relay and there is no part
  file for it.
- Card 1061 (HP parity): eight lines enter chip 12C with no pin number printed; they are named
  in a note and not connected.
- Card 1092 (buffered DMA register): the supply end of ten pull-up resistors is a bar with no
  text and is left open; the 7455 at 2D and 4D has no chip file.
- Card 1097: the parts list prints "2 7417" where the two 74175 belong, and 2 diodes where
  three are drawn.

Question: which of these should be settled from the board, and what should a relay be called?

## 15. Chip types corrected on placed chips: the count reported earlier was too high

The message of the change `647907a` says 168 placed chips got the type the drawing writes.
63 of those, on 17 cards, were not saved by that run; they are saved now.

## 16. The package folder in `nuget.config` is written with forward slashes now

`src/nuget.config` named the RetroFrame package folder `..\..\localfeed`. On Linux that is not
read as a path, so no build ran there. It is `../../localfeed` now, and on the Linux machine
that folder is a link to the packages RetroCore's build already made. A Release build and both
test suites ran on Linux with it.

Done meanwhile: the GitHub builds set their own folder, so they do not show whether Windows
takes the forward slashes.

What the answer changes: if the first build on the Windows machine fails on that line, say so;
the line then needs a form both systems read.

## 17. A chip with two cases: the 75361 on card 1060

The maker's page of the SN75361A (TI Interface Circuits Data Book 1974, printed 5-15) draws two
cases: 14 pins (J or N: 1A on 3, E on 4, 2A on 5, GND 7, VCC2 8, 2Y 10, 1Y 12, VCC1 14) and 8
pins (P: 1A on 1, E on 2, 2A on 3, GND 4, VCC2 5, 2Y 6, 1Y 7, VCC1 8). Card 1060 draws position
16B-C with pins 1, 2, 3 as inputs, 5 on +13V, 6 and 7 as outputs and 8 on +5V: the 8-pin case.
`catalog/chips/75361.json` has the 14-pin case, and a chip file holds one case.

Done meanwhile: nothing written. Card 1060 is read (one problem in the reading check, this one)
and not written into its card file.

Options: (a) the chip file gets a list of cases, each with its own pin numbers, and a part in
a card says which case it is: a change to the chip format and the card format, with the check,
FORMAT.md, the schemas, the command, the MCP tool and tests; (b) a second chip file for the
8-pin case, and the card writes the type with the case letter (75361P), marked as worked out
because the drawing prints 75361 only.

What the answer changes: which of the two is built; card 1060 is written right after.

**Answer (Ronny, 2026-12-26):** one chip file holds every case, each with its own pin numbers, and a part on a card says which case it is (Ronny asked for what is right in the structure even when it is more work; a second file would store the same chip twice).

## 18. Cards read on 2026-12-26 (night) that wait for a chip type

- Card 1068 (ACM I/O): position 14B prints no type. Its pins fit 8097 and 8098 alike; the
  parts list has 8 pk 8097 and eight other boxes print 8097, and its total (29 pk) is one less
  than the 30 positions drawn. The card file has 14B as 8097 with the comment "8097 written in
  the box"; nothing is written in that box.
- Card 1066 (4K MOS RAM module): 13A (fits 7402, 7428, 7433) and 5B (fits 7400, 7403, 7437,
  7438) print no type, and the page has no parts list. 19A prints only the letter S under a
  plain two-input box (74S00, 74S03, 74S37 and 74S38 have the same pins); the card file has it
  as 74S00.

- Card 1054 (panel control 2): 14A prints no type and the parts list (25 pk) has no line left
  for it; its three gates are drawn with a thick bar at top and bottom, unlike the six 7400
  positions. The card file has 14A as 7400.
- Card 1034 (paging surrogat): 12B (two plain two-input boxes with a letter S outside the
  corner) and 14B (two boxes with a bar and a pointed end, the shape ND-13.003.01 draws for
  the 7438) print no type, and the page has no parts list.

Done meanwhile: all four are read in full; the part lines of those positions are left out, so
the reading check shows problems for them only, and none of the four is written.

Question: can the board photos settle these types?

## 19. What every read card left open, in one page

[card-readings/OPEN-POINTS.md](card-readings/OPEN-POINTS.md) lists, for each of the 75 read
cards, the pins left open, how many pins and types were worked out and not read as printed,
and the readers' notes that say something is open, not readable or reads two ways. It is made
by `tools/card-readings.py open-points` from the reading files. The same kinds of point come
back on most cards: a resistor end on a supply bar with no text; a signal name printed at two
wires; a plug circle or pin number that is blotted; a resistor pack with no type; small marks
on input lines with no part drawn; a logic 1 line with no source on the page.

Question: which kinds should be settled from the boards or the backwiring lists first?

## 20. Card file and drawing disagree on a placed chip

- Card 1074 (control receiver), 2A and 2B: the card file has 74151. The printed digit reads
  74151 or 74161; the drawn pins (1, 9, 2, 7, 10 in; 11 and 15 out; 2A pin 15 into 2B pins 7
  and 10) fit `74161.json` and not `74151.json`. The reading has 74161, marked as worked out.
  `tools/card-readings.py sheet` stops on a placed part that disagrees, so the card is read
  (0 problems) and NOT written.
- Card 1054, 16B: printed 74114 in the box and in the parts list. The drawn pin numbers (15,
  4, 6, 12, 10, 1 at the left; 14, 3, 5, 13, 11, 2 at the right; 9 below) do not fit the
  14-pin file the 74114 is served from; they fit `74118.json` pin for pin. The page prints
  "Nr. på pk. bein i 16B endret 26.2.75". Written as printed (74114).
- Card 1068, 14B: the card file has 8097 with the comment "8097 written in the box"; nothing
  is written in that box (question 18).

Question: may the type of a placed chip be changed from a reading when the drawn pins prove
it (1074), and what is 16B on card 1054?

**Answer (Ronny, 2026-12-26):** a placed type may be changed from a reading, but ONLY after a photo of the board is looked at and the chip's own print is read. Card 1074 waits for its photo. 16B of card 1054 is settled the same way.

## 21. The chip type network trained again: one sure answer is wrong, for a reason

`tools/recognition/scripts/typenet.py` now shrinks a box exactly as the program does (held
against a line-for-line copy of the program's loops on 600 boxes: no picture differs). On the
five cards kept out (172 checked boxes): the network in the program (`types-A`) knows the type
of 162 and gets 105 right; it is at least 95 % sure at 43, all right. The new one (`types-B`,
96 types) knows 171, gets 162 right, is sure at 131 and right at 130 of those.

The one sure and wrong answer: card 1041, position 2A, checked as 8123 ("written 8123"); the
network says 74157 at 99.6 %. Both are four two-way selectors drawn as the same box; only the
written type tells them apart. A network that looks at the shape cannot do better there.

Done meanwhile: `types-B` is in the work folder of the Linux machine, not in the program.

Question: put it in the program with a list of types that draw alike (8123 and 74157), where
the network's answer is never taken as sure? Or leave it out until that is measured?

**Answer (Ronny, 2026-12-26):** the new network goes into the program, with a list of types that are drawn alike (8123 and 74157 to start); for those the network's answer is never taken as sure.

## 22. Card 1092 prints 7455, and no maker's book lists a plain 7455

The parts list of card 1092 (buffered DMA register) prints "2pk 7455" for 2D and 4D, drawn as
AND-OR-INVERT gates with pins 13, 12, 11, 10 and 1, 2, 3, 4 to 8. Four data books were read
for the type (TI TTL Data Book 1976, National 1976, Signetics 1978, Fairchild 1978): each
lists the 74H55, and TI, National and Signetics also the 74L55 or 74LS55; none lists a plain
7455. TI page 5-19 gives the 74H55 pins A to D on 1 to 4, E to H on 10 to 13, Y on 8, the
pins the card draws; the catalogue has `74H55.json`. The page of card 1077 prints "7455 endr.
t. 74H55 2.10.78".

Done meanwhile: nothing changed; 2D and 4D of card 1092 keep the printed type and have no
chip file, as before.

Question: write 2D and 4D of card 1092 as 74H55 (marked as worked out), or give the lookup a
rule that a plain 7455 means the 74H55 file?

**Answer (Ronny, 2026-12-26):** 2D and 4D of card 1092 are written as 74H55, marked as worked out. No lookup rule.

## 23. A 7447 chip file is ready, with points about how it is written

Made from TI TTL Data Book 1976 pages 7-22 to 7-28 (the book lists only the SN7447A; the
figures are a revision set "A", the plain part has pins and function only). It waited in
`docs/card-readings/_agents/chips/` and is `catalog/chips/7447.json` since the answer below. Points to
decide before it goes in: the pin BI/RBO is an output with its own pull-up that is also an
input (the format has no word for it; written open-collector), and the segment formulas read
the level of that pin of the same chip. Card 1029 (12A and 10A, printed "MSD 047", the parts
list says 7447) is the card that needs it.

Question: is open-collector the right way to write BI/RBO, or does the format get a word for
an output with a pull-up that can be pulled low from outside?

**Answer (Ronny, 2026-12-26):** open-collector only if the pin really is open-collector inside the 7447. The maker's page shows an output with its own pull-up, so the format gets a word of its own for that kind of pin; it may be handled as open-collector electrically.

## 24. The "two-page" cards read so far are two prints of the same card, not two halves

Three cards with two pages were read on 2026-12-26, and on all three each page draws the
whole card; no wire passes from one page to the other.

- Card 1096 (DMA address): book page 110 is "1096.C", book page 111 is "1096.D" (with the
  line "OPPDAT. TOM ECO 10-523-524 Endr.! D 31.7.78"). They differ in two places: the four
  latches 7D, 7C, 7A and 17B print 7475 on C and 74LS75 on D (the parts list on D still says
  "4 7475"), and D draws 9D pin 14 to plug circle 5, named AC16 level 0, where C draws
  nothing. The card file's board facts name print D.
- Card 1090 (MPM control): page 1 is "1090/V", last change 13/5-77; page 2 is "1090, F,G,H",
  last change 28.7.78. The wiring differs at 11D, 14B, 9D, 9B, 3C and 19B (12 pins); page 2
  has three more gates.
- Card 1045 (CDC 3000 channel): page 1 is 2A45/I, last change 15.3.74; page 2 has one more
  change line, "Pk.pos. og term.nr. endrett 15.11.74": the same circuit with other chip
  positions (page 1: 1A to 6D; page 2: 5A to 5E, 9A to 9E, 12A to 12E, 16A to 16E). The card
  file's placed chips mix the positions of both pages; no single card has all of them.

A fourth card is another kind: card 1122 (4 AS current loop). Page 1 is "1122B TRANSMITTER
PART" and draws the transmitter part only; page 2 is "1122.D" and draws the whole card. Where
both draw the same wire, every pin that could be read agrees. Ten positions print no type and
neither page has a parts list (3C, 1E, 3B, 1B, 6A, 7A, 10F, 19D, 19B; 13F reads 34702 or
94702), so the reading check shows 131 problems for those positions; 643-1, 9334 and IM-6402
have no chip file. It waits for the board photo like the cards of question 18.

Done meanwhile: every page is read into a file of its own (`docs/card-readings/<card>/p01.txt`
and `p02.txt`). Read alone, each page of 1090 checks with 0 problems; 1096 differs only in
the four latch types; 1045 has problems of its own on each page (position 1A printed at two
chips on page 1, VP5 pins the chip file does not have, MC75113L has no chip file). The check
of a whole folder merges the pages and so lists the differences as problems. No card is
written. No more cards with two pages are started until this is answered.

Question: is the card the newest print, with the older print kept as a second source only?
If yes, the reading tool gets a way to write a card from one chosen page, and the older
page's reading stays beside it for comparing.

**Answer (Ronny, 2026-12-26):** the card is the newest print; the older print's reading is kept beside it for comparing.

## 25. The pin-number network reads far more pins right; one card has more wrong pins

The wire reader can now read the number at a wire end with a network trained on the pin
numbers of the card readings (`retroschematic read-wires --pin-net`; off unless asked for).
On the 1,702 read pins of the pages kept out of training: today's digit by digit reading
settles 936 right, 70 wrong and leaves 696 open; with the network 1,424 right, 9 wrong, 269
open. Nine of the ten cards have fewer wrong pins or none. Card 1036 (line drivers drawn as
large boxes with a drawing inside) has 8 wrong where it had 5, and 54 right where it had 33.
The labels are pin numbers read by agents; a sample of 48 was looked at against the pages and
none was wrong.

Done meanwhile: the code path and its measuring option are in the program; the network file
is in the work folder of the Linux machine (`pinnum-read.onnx`, 1.9 MB), not in `models/`,
because the rule of the night was that no card may be worse.

Question: put the network in `models/` and make it the wire reader's way of reading, with
card 1036's kind of box looked at after? The tests that pin what the wire reader reads today
get new numbers then.

**Answer (Ronny, 2026-12-26):** yes: the network goes into `models/` and is the wire reader's normal way.

## 26. A training round of the symbol finder from the checked boxes: much better on the kept-out pages

`retroschematic review-finish` was run once on the Linux machine (round R001, 2,000 steps,
23 minutes with the graphics card): 193 training pages, 23 pages kept out, with 4,429 chip
and 9,043 gate boxes as things to find and 1,469 rejected boxes. On the kept-out pages the
finder in the program finds 306 of 417 chips with 370 extra boxes and 624 of 825 gates with
581 extra; the round's finder finds 380 of 417 chips with 126 extra and 768 of 825 gates with
146 extra (gate kind right at 678 where it was 612). The line is in `models/README.md`.

Most of the checked boxes were checked by AI sessions, not by a person (question 6 asks
whether such a check counts), and the count is only against boxes that were checked: a
symbol nobody boxed is in no count.

Done meanwhile: the round's finder is in the work folder of the Linux machine
(`review/rounds/R001/det-R001.onnx` under `~/recog-work`), marked "candidate, not in use". The
round added the pages it had not seen before to `tools/recognition/data/review-heldout.json`
(98 lines, by the list's fixed rule; no earlier decision changed).

Question: put round R001 in use (`review_use_model`)? The tests that pin what the finder in
the program finds get new numbers then.

**Answer (Ronny, 2026-12-26):** yes: round R001 is put in use.

## 27. Done on Ronny's answers of 2026-12-26, and what came up on the way

Done: round R001 of the symbol finder, the chip type network `types-B` with its list of types
drawn alike, and the pin-number network are in the program (`models/README.md`); 2D and 4D of
card 1092 are 74H55; the reading tool knows two prints of one card (`print NAME [older]`), and
card 1090 is written from its newest print (0 problems).

Came up:

- Card 1096: the newest print (D) prints 74LS75 in the boxes of 7D, 7C, 7A and 17B, and its
  own parts list still says "4 7475". The card file has them placed as 7475. By the answer to
  question 20 a placed type changes only after a board photo is read, so 1096 waits.
- Card 1045: the newest print draws pins 13, 14, 15 and 24 on the two VP5 packs, and
  `catalog/chips/VP5.json` has no such pins; MC75113L (older print only) has no chip file. Its
  placed chips also carry positions of the older print (1B, 1C, 2A ...), which the newest
  print does not have. It waits for the VP5 pins to be read from a source.
- `models/types-A.onnx` and `types-A.txt` are no longer used by the program; the prototype
  tests still run on them (and on `det-L3-before-R001.onnx`). They stay unless Ronny says go.
  **Ronny, 2026-12-26: "Keep them".**
- Round R001's file was written as two files (a small `.onnx` and its weights beside it); the
  step that puts a round in use copies one. Put right in the scripts
  (`tools/recognition/scripts/onefile.py`); the networks' output was proved unchanged.
- Chip cases (question 17) are built: one file, a `cases` list, the case picked by the case
  letter in the written type (75361P). Card 1060's reading has it and checks clean; the card
  itself is not written because placed 15A is 74132 and the page prints 74S132, which waits
  for a board photo like card 1074.
- The 7447 (question 23): the data book page shows a resistor from BI/RBO to VCC inside the
  chip, so the pin has a kind of its own, `open-collector-pull-up`, handled as an open
  collector whose line is high with no resistor on the card. `catalog/chips/7447.json` is in
  the catalogue; four simulator tests hold it against the function table.
- Card 1029 has 12A and 10A typed MSD047, as the boxes print. The parts list prints "2 pk MSD
  047 (7447)". Nothing changed on the card. Question: does the card write 7447 (worked out
  from the parts list), or does the catalogue learn that MSD047 is the 7447 file?

  **Ronny, 2026-12-26: "Catalogue: MSD047 is 7447".** Done: `catalog/chips/7447.json` has an
  `alsoNamed` list with MSD047 and the parts list of card 1029 as its source; the catalogue
  and `tools/card-readings.py` find the file by that name; the card keeps the type as printed
  (`catalog/chips/FORMAT.md`, Names).

## 28. The print on the real chips, read from the board photos (cards 1096, 1060, 1054, 1074)

Ronny's rule (question 20): the type of a placed chip changes only after a board photo is read.
On 2026-12-26 the component-side photos the four card files link to (norsk-data.com, the
`photoLinks` of each card) were fetched and the print on the chips in question was read by an AI
session. The cut-outs below are cut from those photos, turned so the print reads left to
right, at double size. **No card file was changed.** Ronny looks at the cut-outs and says yes or
no for each card.

Positions were found from the board itself: the column numbers printed along the lower edge
(2, 4, ... 18) and the rows of chips counted from the edge connector (A first).

### Card 1096: 7A, 17B, 7C, 7D are 7475 on board C and 74LS75 on board D

The card file has 7475 at the four places; print D of the drawing prints 74LS75 (question 24).
The photos show both: the board marked `1096 C` carries plain 7475, the board marked `1096 D`
carries SN74LS75N at all four places.

| Place | Board `1096 D` (photo nd-322177-5) | Board `1096 C` (photo nd-322177-1) |
|---|---|---|
| 7A | ![7A on board D](card-readings/1096/board-photo/1096-7A-photo5-D.jpg)<br>read: SN74LS75N, F 7910 | ![7A on board C](card-readings/1096/board-photo/1096-7A-photo1-C.jpg)<br>read: SN7475N, 7436 |
| 17B | ![17B on board D](card-readings/1096/board-photo/1096-17B-photo5-D.jpg)<br>read: SN74LS75N, F 7910 | ![17B on board C](card-readings/1096/board-photo/1096-17B-photo1-C.jpg)<br>read: DM7475N |
| 7C | ![7C on board D](card-readings/1096/board-photo/1096-7C-photo5-D.jpg)<br>read: SN74LS75N, F 7910 | ![7C on board C](card-readings/1096/board-photo/1096-7C-photo1-C.jpg)<br>read: N7475B, 7510 |
| 7D | ![7D on board D](card-readings/1096/board-photo/1096-7D-photo5-D.jpg)<br>read: SN74LS75N, F 7910 | ![7D on board C](card-readings/1096/board-photo/1096-7D-photo1-C.jpg)<br>read: SN7475N, 7413 |

**Ronny, 2026-12-26: "Ronny looks first".** Nothing changes until Ronny has looked at the
cut-outs.

What a yes changes: the four placed chips become 74LS75 (the card is its newest print, D), and
card 1096 can be written from its reading. `catalog/chips` has `7475.json` and no file for
74LS75 yet: one is needed first, from a data book page.

### Card 1060: 15A is a plain 74132 on all three photographed boards

The card file has 74132; the page prints `S132` under the first gate and `1 - 74132` in the
parts list (the reading has 74S132, as printed at the gate).

| Board | 15A |
|---|---|
| `4K RAM 1060 VII` (photo nd-322141-5) | ![15A, photo 5](card-readings/1060/board-photo/1060-15A-photo5-VII.jpg)<br>read: SN74132N, F 7614 |
| version VII by the photo list (photo nd-322141-3) | ![15A, photo 3](card-readings/1060/board-photo/1060-15A-photo3-VII.jpg)<br>read: SN74132N, 7731 |
| version V by the photo list (photo nd-322141-1) | ![15A, photo 1](card-readings/1060/board-photo/1060-15A-photo1-V.jpg)<br>read: SN74132, the last letter and the date line are not clear |

What a yes changes: 15A stays 74132 in the card file, the reading's 15A goes from 74S132 to
74132 with the three boards as the reason and the printed `S132` kept in a note, and card 1060
can be written.

**Ronny, 2026-12-26: "Yes, plain 74132".** Done: the reading has 15A as 74132 with the note;
card 1060 is written from it (66 parts, 12 gates, 155 nets; `retroschematic check`: 0
problems). No placed chip changed its type.

### Card 1054: 16B is a 74118, not the printed 74114

The page and its parts list print 74114. The pin numbers drawn at the box do not fit the 74114
and fit `74118.json` pin for pin (question 20 and the note of the reading). The board marked
`PANEL CONTROL 2 1054/VII` carries:

| Place | Photo nd-322053-1 |
|---|---|
| 16B | ![16B](card-readings/1054/board-photo/1054-16B-photo1-VII.jpg)<br>read: SN74118N, UK 7823 |

**Ronny, 2026-12-26: "Ronny looks first".** Nothing changes until Ronny has looked at the
cut-out.

What a yes changes: 16B becomes 74118 in the reading and in the card file (marked as read from
the photo, with the printed 74114 kept in a note), and card 1054 can be written.

Seen on the same photo and not acted on, each a difference between this board and the card
file: 14A carries `F 74132PC` where the card file has 7400; there is a chip at 12A and one at
14C, where the card file has none; the print of the chips at 12A, 14C and 16C cannot be read
(paint worn off).

| 14A | 12A | 14C | 16C |
|---|---|---|---|
| ![14A](card-readings/1054/board-photo/1054-14A-photo1-VII.jpg) | ![12A](card-readings/1054/board-photo/1054-12A-photo1-VII.jpg) | ![14C](card-readings/1054/board-photo/1054-14C-photo1-VII.jpg) | ![16C](card-readings/1054/board-photo/1054-16C-photo1-VII.jpg) |

**Ronny, 2026-12-26: "Compare with the drawing".** Done, nothing changed in any file:

| Place | The drawing (2A54, book page 68) | The card file | The photo (board `1054/VII`) |
|---|---|---|---|
| 14A | No type printed. Three two-input gates carry 14A, each drawn with a thick bar along the top and one along the bottom, which the six plain 7400 places do not have. The parts list has no line left for it: its `6 pk 7400` are used up by the six plain places. One of the three has a 150 ohm resistor and a 10 uF capacitor between its output and the inputs of the next. The reading leaves the type open. | 7400 (placed from a checked box; the reading does not back it) | A 14-pin chip printed `F 74132PC`, `7835`, `INDONESIA` |
| 12A | One resistor printed `12A 2,2K`. The parts list prints `2 pk 2,2K BECKMAN` with no places. | no part at 12A (the reading has the single resistor R-12A-1) | A blue 14-pin part; print worn: a date mark `7946` is readable, the type line is not |
| 14C | One resistor printed `2,2K 14C`. | no part at 14C (the reading has R-14C-1) | A blue 14-pin part of the same look as 12A; no print readable |

What this says, as far as it goes:

- 12A and 14C: the drawing, its parts list and the photo agree that a part sits at each
  place: the two packs of 2.2 kohm resistors. The card file has no part there because only one
  resistor of each pack is drawn. That the two blue parts ARE the Beckman packs is worked out
  from the place and the count, not read: their type print is gone.
- 14A: on this board the chip is a 74132 (four two-input gates with hysteresis, pins as the
  7400). The drawing's parts list has no 74132, so the photographed board (version VII, date
  mark 1978) and the drawing may not be the same version: the card file names no version for
  the drawing. The 7400 in the card file comes from a checked box and is backed by neither the
  drawing nor the photo.

Question for Ronny (with the 16B one above): is 14A the 74132 the board carries?

### Card 1074: the photo does not settle 2A and 2B

The card file has 74151 at 2A and 2B; the drawn pins fit 74161. The only component-side photo
(nd-322155-1, version III by the photo list) shows a wire-wrapped board marked `M-195` with
about 29 chips. Read on it: SN74S157N (four), SN74157N (two), SN7438N (four), DM8820AN (four),
DM8831N (four), SN7400N, SN7408N (two), N7432A (two), SN74153N, SN7404N, SN7410N, SN74123N,
and two chips partly under wires. **No 74151 and no 74161 was read on it**, and no 7414, 8097
or 8098, which the drawing has. The board in the photo is not built as the drawing is drawn, so
it says nothing about 2A and 2B. They stay open.

![The board in photo nd-322155-1, made smaller](card-readings/1074/board-photo/1074-board-photo1-III.jpg)
