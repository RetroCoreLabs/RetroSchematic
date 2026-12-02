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

**A 1 at the chip's edge is easily lost** in the line of the chip body: a "5" can be a 15. Look at
the numbers above and below; they often run in a series.

Save with **Ctrl+S**, also half way. You can go on another day: what you settled stays settled.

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

## When you are done

Press Ctrl+S and tell the AI "1002 is settled". It then counts how often you agreed with the
readers. Nothing is trained from the texts yet; that step is not built.
