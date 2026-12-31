# Importing a new controller card: the workflow

How a new card goes from a scanned PDF to a finished, checked sheet file. Decided by the owner
on 2026-11-24. Parts of it are not built yet - see "Built or not" at the end. The reading
method behind each step is in `READING-A-CARD.md` and the `nd-schematics` skill.

## Two ways to start, one workflow

- **AI mode:** an LLM agent runs every step through the MCP tools, all the way to "finished".
- **Manual mode:** a person works in the app and asks the LLM for help on any step or item
  when needed (for example "read this unsure pin" or "run review round 2").

Both use the same steps and the same tools, and can be mixed on one card: a person can take
over an AI card at any point, and an agent can take over a manual one.

## The steps

The plan is an "Import card" panel in the app that shows these steps in order and which are
done, with each step also an MCP tool. That panel is not built yet (see "Built or not").

1. **Pick the pages.** Choose the PDF and the pages of the card (title block, all sheets,
   every revision noted).
2. **Turn and render.** Each page is turned the right way up (found automatically, can be set
   by hand) and rendered to PNG at 300 dpi into `<card>-files/sources/`.
3. **Make the card.** A new card file (format version 3) with one page per source page;
   machine and bus set (NORD-10 / ND-100).
4. **Board and photos - always, before reading any page.** Import board facts and photos from
   the ND PCB catalogue (`pcb.json`; `import-board --skip-missing` leaves out and names a photo
   that is not on disk); if the board is not there, say so to the owner. Then analyse the
   photos: name the board grid in the card (`pcb.generation`, from `catalog/boards`), set each
   photo's board corners, run the photo chip finder. The photos give every chip's position,
   size and print: facts the page readers use (card 3094, 2026-12-09: the pages were read
   first and the owner stopped the work).
5. **Pre-analyse.** The offline networks mark chips, gates, passives, circles, diamonds, dots
   and position codes on each page, each with how sure it is.
6. **Read.** At every chip and gate box, read the position code AND the chip type written at it
   (`read-texts` with a `chips` list, FORMAT.md). A type the chip catalogue lacks is a
   catalogue file to write from its datasheet first - never left out or stored as loose text.
   Accept or correct the finds as parts, then connect wire ends to pins (the chip's pinout is
   offered). Done by a person, an LLM agent, or both.
7. **Both ways between pages and photos.** Hold the photo chips against the drawing's chips by
   position code (`photo_check_report`): a chip on one side only is a reason to look again at
   the other (a missed box, or a box the finder should not have made); two photo boxes on one
   drawing chip are one chip cut in two (the 64-pin MC68000 on 3094 was cut into three before
   2026-12-09); a type that differs is a misreading on one side.
8. **Review rounds** (below).
9. **Finish.** Pack the `.rsx`, run the checks, and mark the card finished.

## The recipe - every new card, every time

Worked out on card 3094 (ND-100 Ethernet II), 2026-12-09. Each line is a step that was missed or
done wrong at least once that day. Do them in this order; do not skip one because the card "looks
simple".

**A. The board first**
1. Import the board from the PCB catalogue: `retroschematic import-board <card> <pcb.json> <card number> --skip-missing`
   (names any photo not on disk). No board in the catalogue: tell the owner, then go on.
2. Name the board grid in the card (`pcb.generation` from `catalog/boards`; ND-100 =
   columns 1-29, rows A-H and J, no I).
3. Set the four board corners on every component-side photo (MCP `set_photo_corners`), then
   `retroschematic measure-photo <card> --save`. A photo without corners has no position codes:
   its chips cannot be matched to the drawing.
4. Run the chip finder on every photo (MCP `find_photo_chips`). It works at the tuned board scale
   (6.07 px per mm, `ChipFinder.TunedPxPerMm`). **Run it again after any change to the finder**:
   chips stored by an older finder stay as they were (3094 photo 5: 58 chips from the old run,
   144 from the new one, the 68000 cut in three by the old one).

**B. The drawing**
5. Mark the chips on every page (Original view, Analyse page / MCP `analyse_page`).
6. At every chip AND gate box read the position code and the chip type written at it, and store
   them with `retroschematic read-texts <card> <page> <file>` (a `chips` list, FORMAT.md). How to
   read ND's gate symbols and labels: the `nd-schematics` skill, section 4. Anything not settled
   gets `state: ask` and a `why`, never a guess. A box on something that is not a chip (a pulse
   transformer, a bus edge arrow, the scan's watermark) gets no reading.
7. A type the catalogue lacks: write its `catalog/chips/<type>.json` from a datasheet first
   (bitsavers data books worked for TI, Fairchild FAST, AMD, MMI, Hitachi), every value with its
   page, unknowns marked unknown. Then `git add` the file, run `python -I docs-site/gen_site.py`
   (it only sees files git tracks), move the pinned test counts with a dated cause, read the test
   result, then commit (see `src/CLAUDE.md`, "Before a commit").

**C. Both ways - photo against drawing** (MCP `photo_check_report` per photo)
8. Every photo chip gets one of: agrees, DIFFERS, drawing has no type, no type on the photo, not
   on the drawing. The check counts chip AND gate boxes (a chip drawn only as gates is still on
   the drawing).
9. "Not on the drawing": look at the drawing again at that code before believing it. Found on
   3094:
   - chips drawn side by side in one row (`17H 18H 19H ...` memory columns) get ONE box from the
     finder - add a box per chip;
   - a big chip (the 68000) may be on no page that was read: say so, do not invent it.
10. A drawing chip with no photo chip at its cells: look at the photo again (a missed chip, or two
    chips merged into one box).
11. Two photo boxes on one drawing chip: one chip cut in two - merge them. One photo box over
    several drawing chips (cells `5-6A-B` holding 5A, 6A, 5B, 6B): chips merged - split it.
12. Read the print on every photo chip and compare the type with the drawing's. A difference is a
    misreading on one side: find which.

**D. Only then the drawing tab**
13. Accept each chip box as a part, check the pin numbers, connect the pins (step 6 above), run
    `check`. Until a part exists the Drawing tab is empty and says what is left to do.

## Review rounds - a fixed ladder, each stricter

| Round | What it checks |
|---|---|
| 1. Rules | every pin number exists in the chip's pinout; one pin, one signal; gate pins form one gate; chip count matches the printed parts list; open-collector lines have a pull-up; every `H` input names what pulls it high |
| 2. Second reader | a fresh reader (person, or an LLM that has not seen the first reading) re-reads everything still unsure, at 1200 dpi |
| 3. Outside proof | the board photo (chip types at each position), the bus and connector catalogues, and the driver software's values must decode |
| 4 and on | re-read only what failed in the round before, until a round passes |

Each round's result is stored with the card: what was checked, what failed, what was fixed.

## Who made it and how sure

Every part, pin and wire records:

- **made by:** network, LLM or person;
- **how sure:** the confidence, plus read / inferred / open;
- **checked in:** which review round(s) checked it.

The app colours by this and can list "everything not yet checked by a person". Every accepted
box, pin and correction is saved as training data, with its source, for the offline networks.

## Feeding results back into the models

Every read card makes the offline networks better. How:

1. **What is saved while reading:** every accepted or corrected symbol box (kind, gate kind,
   position code, chip type) on its source page; every pin-number spot and wire end that was
   connected; the "made by" and "checked in" of each item; and every correction - what the
   network said and what the right answer was.
2. **What may be used:** only items checked in at least review round 1 with zero rule
   failures. Human-checked items count more than AI-checked ones. Test cards are never used
   for training (today: 2A50 page 64 and SCSI card 3207 sheets 6, 13 and 21); they are only
   measured. The other 3207 sheets may be trained on (owner's ruling, 2026-11-28).
3. **How a retrain runs:** collect the saved boxes and corrections from all finished cards,
   add the generated training pages, retrain, and pick the new model on held-out cards.
4. **When a new model is accepted:** only if, on the test cards, it is not worse at anything,
   measured as connections found and connections right (pairs of pins), not pins. The scores
   are written into `src/models/README.md` with the date and the cards it learned from.
5. **Corrections also say why.** A correction may carry a cause (for example "code inside a
   gate box", "pin number misread"). Counting causes over all cards shows what to fix next -
   sometimes a rule or the generated training pages, not more data.

How this was measured and what was learned so far: `RECOGNITION-LEARNINGS.md`.

## Finished

- **AI-checked:** an LLM may mark a card finished when every round passes.
- **Human-checked:** a person reviews and signs it off.
- A person can reopen any item or card at any time.

## Built or not (checked 2026-11-28)

- Built: new card (format v3 pages), sources and photos, PCB catalogue import, rule checks in
  `retroschematic check` (part of round 1), and pre-analyse and assisted reading (steps 5-6):
  Analyse page, Accept and the wire assist on the Original view, boxes drawn, moved and sized
  by hand there (a circle tied to its connector pin, a diamond to its signal), the analysis kept
  with the sheet so reopening needs no new run, and the MCP tools `analyse_page`, `accept_find`,
  `set_symbol_box` and `connect_pin_on_page`.
- Built 2026-12-09, first version: the "Import card" section of the right panel (and MCP
  `import_steps`): the recipe's steps worked out from the card's own data, each Done / Open / Not
  built, with a button that runs the step's window command. Not built inside it yet: an offline
  reader for the code and type at each box in the window (B6; since 2026-12-10 MCP
  `read_chip_boxes` puts the page reader's code and type on every box nobody checked, marked to be
  checked, but the panel has no button for it yet), an offline reader for the print on photo chips
  (C7), and the worklist for "not on the drawing". Chips drawn side by side (a row of memory
  chips in one body) are found offline since 2026-12-09: the pre-marking does it, and the "Chips
  side by side" button next to Analyse page (MCP `find_side_by_side`) does it on a card already
  marked; on card 3094 it found the 14 chips beside 17H and 24H. A chip drawn on its own that the
  finder missed (16G on 3094) still needs the finder or a person.
- Built 2026-12-30, in the command-line tool: steps 1 to 3. `retroschematic new-card <out.rsc>
  <id> <nord-10|nd-100|nd-500|unknown> <title>` makes the card, and `retroschematic add-pages
  <card> <drawing.pdf> [first-last]` draws the PDF's pages at 300 dpi into the card's
  `-files/sources/` folder and lists them as original pages with the PDF's name and page. A page
  with no colour is stored as a grey picture. The pages are stored as they lie in the PDF: a page
  that lies on its side is not turned yet.
- Not built: page picking and rendering in the window, and turning a page (steps 1-2),
  the review-round records, the "made by / checked in" fields, the finished states, the
  saved corrections and the retrain step.
