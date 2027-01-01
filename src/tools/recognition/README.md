# Recognition prototype: scripts and answer keys

The Python prototype that trained the page analyser's networks (`src/models/`), kept so the
networks can be retrained when more cards are read. What was learned is in
`src/docs/RECOGNITION-LEARNINGS.md`; how read cards feed back is in
`src/docs/IMPORT-WORKFLOW.md`. The app itself uses the C# port in `RetroSchematic.Recognition`,
not these scripts.

## What is here

| Folder | What |
|---|---|
| `scripts/` | page rendering and turning (`pageio.py`, `rotate*.py`), generated training pages (`gen*.py`), the detector (`detnet.py`, `detio.py`), the letter network (`train*.py`), the whole-page draft (`draft.py`, fixes switched on by flags), scoring (`score.py`, `connscore.py`, `stageloss.py`), answer-key rule checks (`keyrules.py`) |
| `loop/` | the shell scripts that run one round (`draftall.sh`, then `scoreall.sh` / `conn.sh`), the work-page set (`set.json`) and the record of every round with its scores and run command (`rounds.json`) |
| `data/keys/` | answer keys for the 10 work pages (NORD-10 book pages 61-63, 65, 66; ND-100 Binder 8 and 96, Input Output System 228 and 237, ND-120 page 41). 9 of 10 pass the rule checks; n10-65 cannot be checked (no 74118 pin table) |
| `data/testkeys/` | answer keys for the SCSI test pages 6, 13, 21 (chips, gates, codes; no nets). Never train on these, or on 2A50 page 64 |
| `data/labels-nearby/`, `data/labels/` | checked letter and box labels, the names given to the letter piles, and the page-64 letter test set |

## Running

- Python 3.11 or newer with torch, opencv-python-headless, onnx, onnxruntime, onnxscript, PyMuPDF; run with `-I`.
- The scripts read the repository's own files relative to their own place. The work folder
  (rendered pages, generated pages, runs, models in training) is NOT in the repository: set
  `RECOG_WORK` to a folder of your own (a temporary folder, never a drive root) for the shell
  scripts.
- The ND-100 books are outside the repository: set `ND100_BINDER`, `ND120_CPU`, `ND_SCSI` and
  `ND100_IOSYS` to the PDFs (see `scripts/books.py`).
- These scripts were written to explore, not as a finished tool: some take their settings as
  constants at the top of the file. `rounds.json` gives the exact command of each round.

## Training from the checked review boxes

`scripts/reviewround.py` is one training round from the chip and gate boxes a person checked in
the window. The MCP tool `review_finish` (or `retroschematic review-finish <src>`) exports the
boxes and starts it; the held-out pages are fixed in `data/review-heldout.json`. The whole
procedure is in `src/docs/manual-verify.md`.

## Teaching the letter network a new hand

The pages and letter piles that `train3.py` made `letters-A` from were work files and are not
kept, so a new letter network goes on from the old one's weights (`scripts/lettertune.py`):

1. `python -I scripts/harvestpages.py <work>/h10 1.0 <page pictures>` cuts letter-size pieces
   from the stored pages of the cards in the new hand (and `... <work>/h16 1.6 ...` for the small
   writing, cut from the page made larger).
2. `python -I scripts/cluster.py <work>/h10 ../../models/letters-A.onnx 400` sorts them into
   look-alike piles and draws a picture sheet per 20 piles; each pile gets a name in a names file
   (`<pile> <name>`, `x` = not a character, `-` = left out).
3. The same cut from pages the network already reads (no names needed) holds it to its old
   answers there.
4. Codes whose characters are joined: a list of pictures, the box of the writing and the code
   read by eye (`--codes`).
5. `python -I scripts/lettertune.py <old.onnx> <new.onnx> <result.json> --old <dir> ... --new
   <dir> <names> ... --codes <codes.json> <read.txt> 1-34 ABCDEFGH` trains and prints what it
   measures on what was kept out.

`--texts <texts.json>` adds other joined writing of any length (a list of picture, box of the
writing and text; an entry with `keptOut` is not learned). `EVERYPASS=1` in the environment also
writes each pass's network, to pick one by a measure of your own.

The network for the chip type notes of the ND-500 drawings (`notes-A`) was trained this way:

```
python -I scripts/notecrops.py data/labels-nd500/type-note-boxes.json <notes>
PASSES=6 EVERYPASS=1 python -I scripts/lettertune.py ../../models/letters-A.onnx <out.onnx> <result.json> \
    <the --old, --new and --codes arguments of letters-B> --texts <notes>/texts.json
python -I scripts/notescore.py <out>.pass<N>.onnx <notes>/texts.json
```

`notecrops.py` cuts each labelled note out of its page the way the page reader does (some paper
around it, 1.6 times larger); `notescore.py` reads the notes kept out the way the page reader does
and prints how many chip numbers are right and how many readings pass the reader's limits. Both run
from `src/`. A first try at the notes' own size, with one window per character, gave 17 of 34
kept-out notes right; the enlarging and the rule that a character must show over the middle half of
its stretch are what made the difference (numbers in `src/models/README.md`).

`data/labels-nd500/` holds what made `letters-B` (the ND-500 drawings): the pile names of both
cuts, the codes read by eye, the run's result, and the chip type notes read by eye
(`type-notes.json`: 258 notes with the strip they stand in; `type-note-boxes.json`: 1,073 notes with
the box of the writing, of which 992 can be learned; `notes-A` was trained on the first 992 notes of the file). The new network goes into `src/models/` with its numbers in `src/models/README.md`,
and a board type names it (`letterNetwork`, `src/docs/FORMAT.md`). Measure the pages of the
other machines before and after with `retroschematic analyse-page` against their checked boxes.

## The chip type network

`scripts/typenet.py` trains and measures the network that gives a chip or gate box its type from
its drawn shape (`models/types-A.onnx`, run by `TypeNet.cs`). Labels are the checked boxes with a
type in the card files; cards 1026, 1041, 1042, 1056, 1057, 1050 and 3207 are kept out for
measuring. `typenet.py eval <model.onnx>` measures a network, `typenet.py train <out.onnx>
[passes]` trains one. The script that made `types-A` was never kept; this one is written new
(2026-12-26). Measured that day on the cards kept out: `types-A` 103 right of 162, a network
trained by this script 166 right of 171. The new network is not in the program.

## The photo chip finder (trained)

`scripts/photonet.py` trains the network that finds chip bodies on colour board photos
(`models/photo-chips-A.onnx`; the window uses it when the file is there, else the older colour rule,
and Find chips says which one ran). The colour rule was measured on the 28 NORD-10 component-side
photos on 2026-12-12 and fails on most: boards run from dark green to grey, chips are black, blue,
grey or white, and on a grey board the board itself passes the rule (card 1056: 15 chips found).

It learns from the photo check in the window: Accept, Fix, Reject and Add chip on PCB front. A
photo is used only when no box on it is left not checked, so the chips missed are added first.

1. `python -I photonet.py harvest <work>/photos`: every photo a person went through, scaled to
   6.07 px per mm, with its chip boxes.
2. `python -I photonet.py train <work>/photos <work>/p.pt 3000 <held-out name part>`: about 25 minutes
   on the CPU; keep one photo out to measure on.
3. `python -I photonet.py eval <work>/p.pt <work>/photos <held-out name part>`: found, missed, extra.
4. `python -I photonet.py export <work>/p.pt src/models/photo-chips-A.onnx`, then Find chips again.

Plumbing checked 2026-12-12: 600 rounds on one photo find its 29 boxes again (the targets are right);
no model is kept until photos checked by a person exist.

## Pin numbers and position codes read by two AI readers

`scripts/textreview.py` joins the blind answers of two readers with rules (board codes, one pin
number once per column, the same column elsewhere on the page) and says which boxes a person must
look at. First run 2026-12-02 on card 1002 (one page): 66 of 481 pin boxes and 5 of 36 code boxes
to ask. The owner looked at 60 boxes both
readers were sure of and saw no mismatch, but could not tell three of them (a 13, 10D, 8D) from the
crop. The board codes and the number series settle those three. One of the 60 is wrong all the same
(a 6 read as 5; the once-per-column rule finds it). The crops can not tell a pin number from a
number in the parts list ("4 pk"). With a list of the page's chips (`chips.json`: position, type, box;
on card 1002 read by eye, 27 chips, which with 2 H899 and 2 7404 is the 31 the parts list prints) every
number must be a pin of its chip, once, or sit at a gate or in a connector circle. Run with it: 73
pin boxes to ask, 10 of them with no owner (four parts-list numbers among them) and 6 from the pin
lists: on 12B the 5 at the right is a 15 whose 1 the box cut off; on 18-19BC a 6 read as 5; on 1D
the drawing seems to print 15 twice (open). Agreed boxes are not checked by a
person.

**The label at a pin (2026-12-08).** Each reader may also give `labels`: for every pin box, in the
same order, the text written on the line at that pin (`GND`, `+5V`, `H`, a signal name such as
`IDENT2`, or `""` when there is none). A label both readers read the same is kept on the pin box
(`label`). The app's role pass then asks about a pin whose label does not fit its role in the chip
file: ground or +5V at an output, the wrong supply at a supply pin, a signal name at a supply pin.
GND or H at an input is a tied input and fits. A label either reader marked unsure (`?`) is not kept.

First run, card 1002 page 1 (2026-12-08): two blind readers, 404 pin boxes, each crop the box and
the line leaving the chip. Both readers gave a label at 281 boxes; 231 are kept (the same text, neither
unsure); 22 differ, 12 of them only by the letter O against the digit 0 (AAO0 / AA00). Kept: 23 GND,
the rest signal names; no +5V or H alone. The role pass asks nothing, and that is right: every GND
stands at an input or an enable (the 74150 E0 and strobe, 74151 D0 and strobe, 74157 strobe, 74181
S1 and S2), checked against the chip files by hand. Twelve kept labels checked against the page by
eye were right. Open: the readers write a subscript as a plain digit, so RB1 with subscript 1 is
"RB11", the same as a signal RB11; a written form for the subscript is needed before labels are
matched to signal names. Box 210 holds a connector circle (63), not a pin number.

## Running an improvement round

For a person or an LLM agent. One round = make drafts, score them, find the biggest loss, fix
it, retrain if needed, score again, keep or throw. The app cannot start this yet (planned:
an "Improve the models" button, `src/docs/IMPORT-WORKFLOW.md`).

1. **Set up the work folder.** `RECOG_WORK` = a temporary folder of your own. Render the work
   pages and page 64 into it (`scripts/pageio.py`, pages turned by `scripts/rotate2.py`), and
   copy the current models from `src/models/` to `$RECOG_WORK/model/`.
2. **Add new training material.** New answer keys go in `data/keys/` (one JSON per page, same
   form as the others). A key must pass the rule checks first: `python -I scripts/keyrules.py
   <key>` reports zero failures. Cards read in the app give keys from their accepted symbol
   boxes and connected pins. Never add 2A50 page 64 or SCSI card 3207 sheets 6, 13 or 21: those are
   the test pages. The other 3207 sheets may be trained on (owner's ruling, 2026-11-28).
3. **Make the drafts** with the latest kept settings - the `run` line of the last entry in
   `loop/rounds.json`, for example
   `GRIDFIX=1 FIX4=1 ... DETH=model/det-L3.onnx sh loop/draftall.sh r6`.
4. **Score by connections** (pairs of pins that should be joined), never by pins alone:
   `sh loop/conn.sh r6` prints found (recall) and right (precision) for page 64 and the work
   pages. `scripts/stageloss.py` and `scripts/pinfail.py` show where pins are lost.
5. **Fix the biggest loss** at its cause: a rule in `draft.py` (behind a new flag), more
   realistic generated pages (`gendet.py`, `gen2.py`), or retraining on the keys
   (`detnet.py` for the symbol finder, `train3.py` for the letters).
6. **Keep or throw.** Keep a change only if page 64 and the SCSI test pages are not worse on
   anything. Write the round into `loop/rounds.json`: what changed, both scores, kept or
   thrown, and the run command.
7. **Ship a kept model** by copying the `.onnx` into `src/models/`, updating
   `src/models/README.md` (date, cards it learned from, test scores), and running the tests
   (`dotnet test RetroSchematic.slnx -nodeReuse:false` from `src`). Commit with a plain message.

Where the model stands and what was learned: `src/docs/RECOGNITION-LEARNINGS.md`.
