# Settling the pin numbers and position codes of a page

Two AI readers have read every pin number and position code (such as 5E, the chip's place on the
board). Where both gave the same text and no rule spoke against it, nobody asks you. You look at the
rest. First page: card 1002 (registers), page 1: 77 boxes to settle, 72 pin numbers and 5 codes.

## Start

1. Close any RetroSchematic window that is open, then build and start from `src`:

   ```powershell
   dotnet build RetroSchematic.slnx -nodeReuse:false
   dotnet run --no-build --project RetroSchematic.Desktop -- sheets\nord-10\1002-registers.rsc
   ```

2. Press **F6** (the scanned page).
3. Tick **Check chip boxes** over the page. A panel opens at the right.
4. In its second drop-down, pick **to settle**. The list now holds the 77 boxes.
5. Leave **Least certain first** unticked.
6. Click the first box in the list. The page jumps to it. Under the list you see why you are asked,
   and the **Text** field with the best reading.

## Each box

Look at the page, not at the Text field. Then:

| What you see on the page | What you do |
|---|---|
| The text in the field is right | Click in **Text**, press **Enter** |
| Another number or code | Type it in **Text**, press **Enter** |
| No pin number or code (parts list, a symbol) | Press **Reject** |
| You can not read it | Leave it. Click the next box in the list. Do not guess |
| A number that has no box at all | **Add pin number** or **Add code**, drag a box round it, type it, Enter |
| You pressed the wrong thing | Click the box in the list, press **Not checked** |

After Enter the next box is picked. A pin number is 1 to 99. A code is a number and one or two
letters (5E, 4-5CD); other text is refused and the status line says so.

**Not every pin has a box.** The finder missed some: on 12C the pins 1, 4, 13, 14 and 15 are drawn but
have no box. They show as "no box yet" in Chip info; add them with **Add pin number**. Settling the
list does not cover them.

**A 1 at the chip's edge is easily lost** in the line of the chip body: a "5" can be a 15. Look at
the numbers above and below; they often run in a series.

Save with **Ctrl+S**, also half way. You can go on another day: what you settled stays settled.

**The list** is a grid: click a header to sort by it, and tick **Hide accepted** to leave out what you
have accepted. The next box is the next one down the grid as sorted.

**Chip info, in the Details column at the right** while the boxes are checked (drag the blue bar to
share the height between the pin list and the picture; the board details come back when you untick
**Check chip boxes**): which chip the number stands at, what that pin is, and the whole
pin list in columns: INPUT (clock and enable pins too), OUTPUT, POWER, and OTHER when the chip has any.
It works for chip, gate and code boxes too: the field "How known" says how the chip was worked out.
A click on a pin puts its number in the Text field; Enter accepts it.

The **Shortlist**, right under the Text field (click a pin to take its number), holds the pins of the
chip not settled yet, in two rows: pins no box has yet (they may still be drawn: use **Add pin number**),
and pins read but not certain, with the box that holds each. Pins both readers agreed on are not in it; power pins come last, they are seldom drawn.
A number that another box of the chip already has gives a red **warning**; Enter or Accept once more
keeps it all the same (a pin can be drawn twice).

A picture shows the chip, with the pins in the same colours. **Logical** has the inputs at the left,
the outputs at the right, and power and ground under the chip, sorted by name. **Physical** is the
case seen from above, pin 1 at the top left. **Gates** (plain gate chips only) shows the gates inside.
The mouse wheel zooms, dragging moves, a double-click or **Fit** shows it all; **Own window** moves
it to a big window that follows the box you pick (close it to put it back). The chip's formulas are
in the field "Inside". In the pin grid a tick marks a settled pin, "unsure" one read but not
certain, and * one no box has yet; the picture marks the last two the same way, and resting the mouse
on a pin says what its mark means.

The field "Same place: other 74157: 13 on 19A" compares with the other chips of the type on the card, laid
over this one. Those numbers may be unchecked readings ("you settled it" marks the checked ones), and
a chip can be drawn another way: look at the page before you follow it. A 2 at 17A, with a tick at 1, fits: on a 7404, 1 is the
input and 2 the output of one inverter. No chip shown means no chip is known there. The type is not
always printed on the drawing; then it says "worked out".

## The boxes on card 1002 a rule stopped

The other boxes say "a reader was unsure": just read them. The notes below are the AI's reading,
not facts; your eyes decide.

| Box | Reading | Why | Note |
|---|---|---|---|
| 317, 318 | 5, 5 | pin 5 twice on 18-19BC | 318 looks like a 6 |
| 287, 334 | 5, 5 | pin 5 twice on 12B | 334 looks like a 15, its 1 at the chip edge |
| 283, 321 | 15, 15 | pin 15 twice on 1D | 283 sits beside 14, where a 74157 has pin 13; what is printed is open |
| 241 | 1? or 11? | the readers differ | the field is empty |
| 309 | 9? or 8? | the readers differ | the field is empty |
| 329 | 9? or 2? | the readers differ | the field is empty |
| 380 | nothing or 71? | the readers differ | the field is empty |
| 347, 349, 357, 379 | 9, 4, 4, 31 | no owner: no chip, gate or connector circle beside it | the parts list, as far as the AI can see: Reject |
| 134, 137, 166, 306, 411 | 16, 16, 84, 42, 72 | no owner | look: is it a pin number? If yes Enter, if no Reject |

## Help from the page itself: pin-checks

After the readers, one command asks about pin numbers the page itself makes doubtful:

```powershell
retroschematic pin-checks sheets\nord-10\1002-registers.rsc
```

It never changes a number or a verdict. It only gives a box a question, so the box shows under
**to settle** with the reason under "Why asked". Two checks:

- **The same place on the other chips of the type.** A chip type is nearly always drawn the same way
  each time, so when at least two other 74157s on the page have 13 at the place where this one says
  15, the box asks "the other 74157 have 13 here (8B, 19A), not 15: misread, or drawn wrong?". A box no
  reader could read gets "not read; the other ... have 13 here". The drawing itself can be wrong (card
  1002, chip 1D, has an input PRINTED 15 where the chip has 13), so you decide what goes in the box.
- **The pin's role.** From the numbers already read on a chip, the check learns which side its outputs
  are drawn on (only when three quarters of them agree). An output number on the input side, or the
  other way round, gets a question. So does a supply pin (VCC, GND), because the drawings seldom show
  one: a box read as one is often a misread digit.

Run it again after you settled boxes: it compares with what is settled now, and a box it already
asked about is not asked twice. Close the card in the window first, or open it again afterwards.

## When you are done

Press Ctrl+S and tell the AI "1002 is settled". It then counts how often you agreed with the
readers. Nothing is trained from the texts yet; that step is not built.
