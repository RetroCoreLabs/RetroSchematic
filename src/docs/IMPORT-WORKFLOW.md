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
- Not built: the "Import card" panel, page picking/turning/rendering in the app (steps 1-2),
  the review-round records, the "made by / checked in" fields, the finished states, the
  saved corrections and the retrain step.
