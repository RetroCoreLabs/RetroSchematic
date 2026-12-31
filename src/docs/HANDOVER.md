# Handover: chips and wires on the NORD-10 cards (2026-12-26)

Work in progress, handed from one machine to another. Everything needed is in this repository.

## Start here: eight things that are easy to miss

1. Both test suites were run on the Linux machine in the night of 2026-12-26 and pass:
   2158 model tests passed and 23 skipped (they need KiCad, Logisim, Icarus, Verilator or
   Yosys, which are not installed there, or are measuring runs started by hand), 181 window
   tests passed. The GitHub runs of every push were read; the one that failed (Docs site,
   point 8) is green again. On a heavily loaded machine a window test that ends with a traced
   signal can run without end (`docs/BUGS.md`, B1): one such test is put right, the others
   are not; run the window suite with a time limit and with test names shown
   (`--logger "console;verbosity=normal"`) to see where it stands.
2. The readings of every card are in `docs/card-readings/<card>/`. Read and NOT written into
   card files: 1001, 1097, 1121, 1074, 1054, 1066, 1068, 1034, and the cards with two
   pages 1096, 1090, 1045, 1122. Each waits for an answer from Ronny
   (`docs/MORNING-QUESTIONS.md`, questions 17, 18, 20 and 24). What every reading left open
   is in `docs/card-readings/OPEN-POINTS.md`.
3. Nothing guessed goes into a card file. Check every agent report yourself before writing a
   card; what to send back is listed below and at the end of
   `docs/card-readings/_agents/CARD-BRIEF.md`.
4. On the Linux machine: git-lfs is installed; the Python packages for training are in
   `~/.venvs/nd-schematics`; dotnet 11 is at `~/dotnet11/dotnet`. `nuget.config` names the
   RetroFrame package folder `../../localfeed` (seen from `src`: a folder beside the
   repository folder); on that machine it is a link to the folder RetroCore packs RetroFrame
   into. The forward slashes are not tried on Windows (question 16).
5. On the Linux machine `git status` shows `McpHttpServer.cs` in the top folder deleted in the
   working tree. That is not from this work; leave it alone and ask Ronny.
6. Three networks went into the program on 2026-12-26, on Ronny's word (questions 21, 25, 26):
   round R001 of the symbol finder (`models/det-L3.onnx`; the one before is kept as
   `det-L3-before-R001.onnx`), the chip type network `types-B` with a list of types drawn alike
   (`models/types-B-alike.txt`), and the pin-number network `pins-A` as the wire reader's
   normal way. The page reader's version is 10. `RecognitionTests` (the program against the
   Python prototype) runs on the networks of the prototype's day, so `det-L3-before-R001.onnx`
   and `types-A.onnx` are needed by those tests. `models/README.md` has every measurement.
7a. A chip sold in several cases is ONE chip file with a `cases` list; a card writes the type
   with the maker's case letter (`75361P`) to get that case's pin numbers
   (catalog/chips/FORMAT.md, Cases). An output with a pull-up resistor inside the chip is
   `open-collector-pull-up` (the 7447's BI/RBO). Both on Ronny's word, 2026-12-26.
7. A card the book has twice (an older and a newer print, each the whole card) is the NEWEST
   print (Ronny, question 24). Each reading file of such a card has a `print NAME` line, the
   older ones `print NAME older`; `tools/card-readings.py` writes the card from the newest and
   compares the older with it. Written so: 1090. Waiting: 1096 (print D prints 74LS75 where the
   placed chips say 7475, and a placed type changes only after a board photo is read: question
   20) and 1045 (the VP5 chip file lacks pins 13, 14, 15, 24 that the card draws, and MC75113L
   has no file).
8. A new `.md` file must be added to git (`git add`) BEFORE `python -I docs-site/gen_site.py`
   is run: the script lists tracked files only, so a page made before that is missing from
   `docs-site/mkdocs.yml` and the Docs site run fails.

## The standing order

Get as many controller cards as possible to a complete drawing: chips AND wires. Questions for
Ronny go into `docs/MORNING-QUESTIONS.md`; the work does not stop for them. The outstanding
work list is `docs/PLAN.md`.

Rules that hold: nothing guessed into a card file; fix at the root or log it in `BUGS.md`; read
the full test results before every commit; check the GitHub runs (build, Docs site) after every
push; no git worktrees and no copies of the repository; kill only your own processes, by PID;
no AI mention in commit messages; `src/CLAUDE.md` for code.

## How a card gets its wires

1. An agent reads ONE card's page pin by pin into a reading folder, following
   `docs/card-readings/_agents/CARD-BRIEF.md` (read all of it, including both "Added rules"
   sections). The format of a reading is in `docs/3207-readings/README.md`.
2. The folder is `docs/card-readings/<card>/`: `p01.txt` (the reading) and `pins.tsv` (where
   each pin sits on the page picture; the right answers for measuring the program's own wire
   reader). The briefs were written for a scratch folder on another machine; an agent now
   writes into `docs/card-readings/<card>/` and nowhere else.
3. From `src`: `python -I tools/card-readings.py check docs/card-readings/<card>` must end at
   0 problems. Then `python -I tools/card-readings.py sheet docs/card-readings/<card>
   sheets/nord-10/<card file>.rsc` writes the card, and `retroschematic check <card file>`
   must end at 0 problems.
4. The main session reads every agent report before writing a card and sends back anything
   worked out by reasoning: a pin on an unnamed supply bar, a pin number for an unnumbered
   line, one wire picked where a name is printed at two, a part taken from a parts-list count
   or from a U-shaped mark.
5. Both test suites, then commit, push, read the GitHub runs. Up to 8 agents at once, one card
   each; only the main session builds, tests, commits and pushes.

Missing chip files are written the same way with `docs/card-readings/_agents/CHIP-BRIEF.md`;
the main session looks at the maker's page itself before a chip file goes into
`catalog/chips/`. A new chip file moves pinned counts in `ChipFormulaTests` and needs
`python -I docs-site/gen_site.py` (see `src/CLAUDE.md`).

## State

Cards with chips and wires, written and passing the card check (70): 1050, 3207, 324409, demo;
1113, 1016, 1103, 1057, 1079, 1080, 1102, 1105; 1109, 1104, 1048, 1049, 1053, 1041, 1039, 1038,
1026, 1017, 1047, 1018, 1036, 1020, 1076, 1051, 1077, 1052, 1063, 1098, 1072, 1042, 1107, 1092,
1061; 1003 to 1009; 1010 to 1014, 1019, 1021, 1023; 1025, 1027 to 1032, 1035, 1067; and from
the night of 2026-12-26: 1002, 1055, 1058, 1062, 1071, 1075, 1081, 1089, 1120. Counted in
`sheets/nord-10` (166 cards): 67 with chips and wires, 39 with chips and no wire, 60 with no
chips.

Read, reading check passes, NOT written into the card file:

- 1001: the 16 selector chips read 74151 or 74251 (third digit written over). Their pins wait
  in `docs/card-readings/1001/selectors-waiting.txt`.
- 1097: four inverter chips (3C, 9A, 13D, 15C) drawn alike; the list has three 7404 and one
  7414 and does not say which. Its reading check shows 56 problems, all for those positions.
- 1121: 14 gate chips with no type printed and no parts list.
- 1060: WRITTEN on 2026-12-26 (66 parts, 12 gates, 155 nets, `retroschematic check` 0 problems), after Ronny said yes to the plain 74132 at 15A read on three board photos. Before that the reading check showed 1 problem: the card draws the 75361 as an 8-pin part. The maker's
  page (TI Interface Circuits Data Book 1974, printed 5-15) has two cases, 14 pins (J or N)
  and 8 pins (P: 1A 1, E 2, 2A 3, GND 4, VCC2 5, 2Y 6, 1Y 7, VCC1 8), and the card draws the
  8-pin one. The chip format holds one case per file: question 17.
- 1074: 0 problems; the card file has 2A and 2B as 74151 and the drawn pins fit 74161
  (question 20).
- 1054 (14A; 16B printed 74114, pins fit 74118), 1066 (13A, 5B; 19A reads 74S00, and 74S03,
  74S37 and 74S38 have the same pins), 1068 (14B: 8097 or 8098), 1034 (12B, 14B): chip types
  that are not printed; the reading check shows problems for those positions only
  (questions 18 and 20).
- 1096, 1090, 1045: one reading file per page; the two pages are two prints of the card
  (question 24). 1122: page 1 draws a part of print B, page 2 the whole card as print D; ten
  positions print no type.

Cards with chips placed and no wires yet: the two-page cards (1015, 1022, 1024, 1033, 1037,
1040, 1043, 1064, 1070, 1078, 1083, 1093 to 1095, 1111, 1112, 1114, 1115, 1118, 1119, 1123),
the three-page cards (1046, 1073, 1101, 1124) and 1108. The reading tool merges the pages of
one card by net name (as for card 3207); that is right for a card drawn over several pages
and wrong for two prints of one card, so look at the title blocks of the pages first.

## Training the networks

The trained networks are in `models/` (git LFS: run `git lfs pull` after a clone, or the files
are small text pointers). `models/README.md` says what each one reads, what it was trained on
and how it measured. The program runs them itself (`RetroSchematic.Recognition`); Python is
only for training.

Where each training is written down:

| Network | How to train it |
|---|---|
| Symbol finder for hand-drawn and for computer-drawn pages (`det-L3.onnx`, `det-A.onnx`) | `tools/recognition/README.md`, "Running an improvement round": scripts `detnet.py`, `gendet.py`, the round scripts in `tools/recognition/loop/`, every earlier round with its command in `loop/rounds.json` |
| The same, retrained from boxes a person or an agent checked in the window | `docs/manual-verify.md` (the whole procedure) and `tools/recognition/README.md`, "Training from the checked review boxes": `retroschematic review-finish <src>` exports the boxes and starts `scripts/reviewround.py`; the pages kept out for measuring are in `tools/recognition/data/review-heldout.json` |
| Letters and digits (`letters-A.onnx`) | `scripts/train3.py`, labels in `tools/recognition/data/labels-nearby/` and `data/labels/` |
| Letters and digits of the ND-500 drawings (`letters-B.onnx`) | `scripts/lettertune.py` (goes on from `letters-A`), labels in `tools/recognition/data/labels-nd500/` |
| Chip type notes of the ND-500 drawings (`notes-A.onnx`) | `scripts/notecrops.py` cuts the notes, `scripts/lettertune.py --texts` trains, `scripts/notescore.py` measures; labels in `tools/recognition/data/labels-nd500/type-note-boxes.json` |
| Chips on board photos (`photo-chips-A.onnx`) | `tools/recognition/README.md`, "The photo chip finder": `scripts/photonet.py harvest`, `train`, `eval`, `export` |
| Chip type of a box (`types-B.onnx`, in use; `types-A.onnx` is the one before) | `scripts/typenet.py` (see below). The script that made `types-A.onnx` on 2026-12-10 was never put in the repository; `typenet.py` is written new from what `TypeNet.cs` and `models/README.md` say |
| Pin numbers at wire ends (`pins-A.onnx`, in use) | see below |

The pin-number network, trained on 2026-12-26 and in the program since the same day. Every
script that writes a network saves it as ONE file (`scripts/onefile.py` says why):

1. For every card, from `src`: `retroschematic read-wires <card file> --digits --ends
   <work>/<card>.tsv --crops <work>/<card>.bin` (`--digits`: the old digit by digit reading,
   which a new network is measured against) writes one line and one 64 by 48 grey picture per wire end.
2. `python -I tools/recognition/scripts/pinnum.py <work> <work>/pinnum.onnx 25 --readings
   docs/card-readings --heldout tools/recognition/data/review-heldout.json` trains with the
   pin numbers of the `pins.tsv` files as labels (each matched to the wire end of the same
   part within 12 pixels) and keeps out the pages every training keeps out; cards 1050 and
   3207 are never trained on.
3. `retroschematic read-wires <card file> --ends <out.tsv> --pin-net <work>/pinnum.onnx` reads
   the wires with that network; the settled pins are then held against `pins.tsv`.
4. Measured that way on the 1,702 read pins of the kept-out pages (ten cards): digit by digit,
   as the program reads today, 936 right, 70 wrong, 696 open; with the network 1,424 right,
   9 wrong, 269 open. Card 1036 has 8 wrong pins where it had 5; Ronny put the network in
   `models/` with that known (question 25), and that kind of box is open work. A second training with 40 passes was not better. The numbers per
   card are in `docs/PLAN.md`, night work list, D6.
5. Only 13,415 of the 22,820 read pins have a wire end within 12 pixels: at the others the
   wire finder finds no end. That loses more pins now than the reading of the numbers.

The chip type network, trained again on 2026-12-26 and NOT put in the program:

1. From `src`: `python -I tools/recognition/scripts/typenet.py eval models/types-A.onnx`
   measures the network the program uses on the cards kept out of training (1026, 1041, 1042,
   1056, 1057, 1050, 3207): 172 checked boxes, 162 of a type it knows, 105 right; at least
   95 % sure at 43, all 43 right.
2. `python -I tools/recognition/scripts/typenet.py train <work>/types-B.onnx 25` trains on
   every checked chip and gate box with a type on all other cards (8,164 boxes, 96 types with
   5 boxes or more; about two minutes with a graphics card) and prints the same measurement:
   171 of a type it knows, 162 right; at least 95 % sure at 131, 130 right. The network is
   saved as one file.
3. `python -I tools/recognition/scripts/typenet.py shrink 600` proves that the script shrinks
   a box to the same pixels as the program (`ImageOps.ResizeArea`): 0 of 600 pictures differ.
4. Not done: putting it in the program (question 21). It has more classes than
   `types-A.txt`, and the program's tests pin what `types-A` reads (`TypeGuesserTests`,
   `ReaderQualityTests`). The one sure answer that is wrong is card 1041, 2A: an 8123 read as
   74157; the two are drawn as the same box, so the shape cannot tell them apart.

What a training needs on the machine:

- Python with torch, opencv-python-headless, onnx, onnxruntime, onnxscript, PyMuPDF and numpy; run the
  scripts with `python -I`.
  On the Linux machine this work was handed to, these are installed in the environment
  `~/.venvs/nd-schematics` (use `~/.venvs/nd-schematics/bin/python -I`); torch there sees the
  graphics card. Both trainings above were run there on 2026-12-26 with
  `RECOG_WORK=~/recog-work`; the trained networks are in that folder.
- `RECOG_WORK` set to a work folder outside the repository (never a drive root): rendered
  pages, generated pages and models in training go there.
- For the ND-100 work pages only: the four source books as PDF files, named by the variables
  `ND100_BINDER`, `ND120_CPU`, `ND_SCSI` and `ND100_IOSYS` (`scripts/books.py` says which book
  each is). They are not in this repository. The NORD-10 card pages are in `sheets/`, and so
  are all 24 pages of the SCSI book (card 3207) as pictures. On the Linux machine, files that
  look like three of the books are in the sibling repositories `nd-120` (`DesignDocuments`:
  the 3202 rev D drawings, `Other/Binder-1.pdf`) and `NDInsight` (the NORD-100 Input Output
  System manual); nobody has opened them to confirm they are the right books and page numbers.
- Never train on the test pages: 2A50 page 64 (card 1050) and SCSI card 3207 sheets 6, 13
  and 21.
- A kept model goes into `models/` with its entry in `models/README.md`, then the full tests.

What was learned so far is in `docs/RECOGNITION-LEARNINGS.md`; the outstanding recognition work
is in `docs/PLAN.md`.

## Open work

The list with what is done, measured and waiting is the "Night work list" in `docs/PLAN.md`.
In short:

- Answered by Ronny on 2026-12-26 and done (questions 17, 21 to 26; each answer is written
  under its question in `docs/MORNING-QUESTIONS.md`, and section 27 says what was done).
- Board photos read on 2026-12-26 (Ronny's rule: a placed chip's type changes only after a
  board photo is read; Ronny chose "an AI session reads, Ronny confirms"): the print on the
  chips of cards 1096 (7A, 17B, 7C, 7D), 1060 (15A) and 1054 (16B) is read, with a cut-out
  picture of each chip, in `docs/MORNING-QUESTIONS.md` section 28. Ronny's answers the same
  day: 1060 yes (15A is the plain 74132; the card is written); 1096 and 1054: "Ronny looks
  first", so **those two wait until Ronny has looked at the cut-outs**. Card 1074's photo shows a board that
  is not built as the drawing is drawn, so 2A and 2B stay open. The chip types that are not
  printed (18, 20) still wait.
- MSD047 (card 1029, 12A and 10A): by Ronny's answer `catalog/chips/7447.json` answers to the
  name (its `alsoNamed` list, `catalog/chips/FORMAT.md`, Names); the card keeps the printed
  type.
- A check by an AI session counts, but is marked (Ronny, 2026-12-26). The mark is built:
  `checkedBy` on a review box, written by `set_review_box` and `add_review_box` unless the
  caller says a person made the check, shown in the app's list and by `list_review_boxes`;
  a person's own verdict in the app takes it away; `review-finish --person-only` (and
  `review_finish` with `personOnly`) leaves marked boxes out of a training round
  (`docs/CARD-LIBRARY.md`, "Who checked a box"). Ronny's next answer: "Three cards first". Cards
  1304, 1162 and 1156 are checked by an AI session (182 boxes, all marked); **the other 62
  cards wait until Ronny has looked at those three** (`docs/MORNING-QUESTIONS.md` 6).
- Training after that: "Both, measured apart" (Ronny, 2026-12-26): one round on a person's
  checks only, one on all checks, same kept-out pages, the better one offered with its numbers.
- `models/types-A.onnx` and `types-A.txt` stay (Ronny, 2026-12-26).
- Chip and part files still missing: a crystal (cards 1021, 1027, 1097), 2N4921 (1060),
  MRRQ1BR relay (1107), switch blocks, MC75113L (1045), 643-1, 9334 and IM-6402 (1122), and
  the list in `docs/MORNING-QUESTIONS.md` section 5. `VP5.json` lacks pins 13, 14, 15 and 24,
  which cards 1045 and 1080 print.
- The Python reading check does not look up a pin on an `nc` line in the chip file.
- The wire finder finds no wire end at about 4 of 10 read pins (see the pin-number network
  above); the worst cards are 1074, 1008, 1002, 1020 and 1018.
- The tile pictures the agents cut (`docs/card-readings/<card>/tiles/`) are on the Linux
  machine only and are not in git.
- Not this work's files, leave alone: `RetroSchematic.Recognition/PageAnalyser.cs`,
  `sheets/nord-10/1125-transceiver-data.rsc` and the `analysis/` folders under cards 3010, 3043
  and 3044 have changes from another session on the first machine; they are not in git.
