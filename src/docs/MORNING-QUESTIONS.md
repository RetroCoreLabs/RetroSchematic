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
