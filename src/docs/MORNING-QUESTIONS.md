# Questions for Ronny

Questions that came up during work and did not stop it. Each says what the thing is, what was
done meanwhile, and what the answer changes. An answered question is taken out of this page.

## 1. Do the box checks made by an AI session count as checked by a person?

On 120 cards every chip and gate box is marked as checked. Many of those checks were made by an
AI session on 2026-12-23 and 2026-12-24 (the box comments say so), not by a person at the screen.
The chips placed on 2026-12-25 come from those boxes, and the training of the finders uses
checked boxes as its right answers.

Done meanwhile: the boxes are used as they are. Every chip placed from them is marked
"inferred" in the card, with a note that says where it came from.

What the answer changes: if they do not count, the 120 cards go back to "not all checked" for
training, and a person checks them in the window before they are used as right answers.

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
