# Handover: chips and wires on the NORD-10 cards (2026-12-26)

Work in progress, handed from one machine to another. Everything needed is in this repository.

## Start here: six things that are easy to miss

1. The last nine cards (1025, 1027, 1028, 1029, 1030, 1031, 1032, 1035, 1067) were committed
   WITHOUT a run of the two test suites, and the GitHub runs of the last pushes were not read.
   Run both suites first and put right what fails.
2. The readings of every card are in `docs/card-readings/<card>/`. Read and NOT written into
   card files: 1001, 1060, 1097, 1121. Cut off half way, start again: 1054, 1055, 1058, 1062,
   1066.
3. Nothing guessed goes into a card file. Check every agent report yourself before writing a
   card; what to send back is listed below and at the end of
   `docs/card-readings/_agents/CARD-BRIEF.md`.
4. On the Linux machine: git-lfs was installed on 2026-12-26 (the page pictures and the
   networks are real files now); the Python packages for training are in
   `~/.venvs/nd-schematics`; dotnet 11 is at `~/dotnet11/dotnet`. No dotnet build or test of
   this repository has been run on that machine yet.
5. On the Linux machine `git status` shows `McpHttpServer.cs` in the top folder deleted in the
   working tree. That is not from this work; leave it alone and ask Ronny.
6. Two networks were trained on 2026-12-26 and measured, and are NOT in the program: the chip
   type network (`typenet.py`) and the pin-number network (`pinnum.py`). See "Training the
   networks".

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

Cards with chips and wires, written and passing the card check (61): 1050, 3207, 324409, demo;
1113, 1016, 1103, 1057, 1079, 1080, 1102, 1105; 1109, 1104, 1048, 1049, 1053, 1041, 1039, 1038,
1026, 1017, 1047, 1018, 1036, 1020, 1076, 1051, 1077, 1052, 1063, 1098, 1072, 1042, 1107, 1092,
1061; 1003 to 1009; 1010 to 1014, 1019, 1021, 1023; 1025, 1027 to 1032, 1035, 1067.

NOT TESTED: the last nine (1025, 1027, 1028, 1029, 1030, 1031, 1032, 1035, 1067) were committed
with the card check at 0 problems but WITHOUT a run of the two test suites. Run both suites
first (from `src`: `dotnet test tests/RetroSchematic.Tests -c Release -nodeReuse:false`, then
`tests/RetroSchematic.Desktop.Tests`) and put right what fails. The run before them passed:
2180 model tests and 181 window tests.

Read, reading check passes, NOT written into the card file:

- 1001: the 16 selector chips read 74151 or 74251 (third digit written over). Their pins wait
  in `docs/card-readings/1001/selectors-waiting.txt`.
- 1097: four inverter chips (3C, 9A, 13D, 15C) drawn alike; the list has three 7404 and one
  7414 and does not say which.
- 1121: 14 gate chips with no type printed and no parts list.
- 1060: reading check shows 1 problem: the card draws the 75361 as an 8-pin part (pins 1, 2, 3
  inputs, 5 on +13V, 6 and 7 outputs, 8 on +5V) and `catalog/chips/75361.json` describes a
  14-pin case. To do: read the SN75361A pages (TI Interface Circuits Data Book 1974, printed
  5-15 to 5-17), find out whether the chip format can hold a second case, fix at the root.

Readings cut off half way (start these again): 1054, 1055, 1058, 1062, 1066. What is in their
folders is unfinished.

One-page cards with chips placed and no wires yet: 1068, 1071, 1074, 1075, 1081, 1089, 1120 and
the five above. Then the two-page cards (1015, 1022, 1024, 1033, 1037, 1040, 1043, 1045, 1064,
1070, 1078, 1083, 1090, 1093 to 1096, 1111, 1112, 1114, 1115, 1118, 1119, 1122, 1123), the
three-page cards (1046, 1073, 1101, 1124) and 1108. The reading tool's one-page mode
("flat card") does not cover cards with more pages yet.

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
| Chips on board photos (`photo-chips-A.onnx`) | `tools/recognition/README.md`, "The photo chip finder": `scripts/photonet.py harvest`, `train`, `eval`, `export` |
| Chip type of a box (`types-A.onnx`) | `scripts/typenet.py` (see below). The script that made `types-A.onnx` on 2026-12-10 was never put in the repository; `typenet.py` is written new from what `TypeNet.cs` and `models/README.md` say |
| Pin numbers at wire ends (not in the program) | see below |

The pin-number network, trained once on 2026-12-26 and not put in the program:

1. For every card, from `src`: `retroschematic read-wires <card file> --ends <work>/<card>.tsv
   --crops <work>/<card>.bin` writes one line and one 64 by 48 grey picture per wire end.
2. `python -I tools/recognition/scripts/pinnum.py <work> <work>/pinnum.onnx [passes]` trains on
   the pins the wire reader settles itself and keeps every eighth card out for measuring.
3. Result of that run: 119 cards, on the cards kept out it agrees with the wire reader at
   1,461 of 1,662 wire ends. Nothing independent measures it where the letter network fails.
   The `pins.tsv` files in `docs/card-readings/` are that independent measure now: each line is
   a pin number read by an agent with its place on the page. Using them as labels and as the
   test is the next step; nobody has done it.

The chip type network, trained again on 2026-12-26 and NOT put in the program:

1. From `src`: `python -I tools/recognition/scripts/typenet.py eval models/types-A.onnx`
   measures the network the program uses on the cards kept out of training (1026, 1041, 1042,
   1056, 1057, 1050, 3207): 172 checked boxes, 162 of a type it knows, 103 right; at least
   95 % sure at 41, all 41 right.
2. `python -I tools/recognition/scripts/typenet.py train <work>/types-B.onnx 25` trains on
   every checked chip and gate box with a type on all other cards (8,164 boxes, 96 types with
   5 boxes or more; about two minutes with a graphics card) and prints the same measurement:
   171 of a type it knows, 166 right; at least 95 % sure at 133, 132 right.
3. Not done: putting it in the program. It has more classes than `types-A.txt`, the export
   writes a second file beside the network (`.onnx.data`), the shrink of the crop in the
   script is not proven to match the program's own, and the program's tests pin what
   `types-A` reads (`TypeGuesserTests`, `ReaderQualityTests`). One of its 133 sure answers is
   wrong, so look at that box before trusting the 95 % limit.

What a training needs on the machine:

- Python with torch, opencv-python-headless, onnx, onnxruntime, onnxscript, PyMuPDF and numpy; run the
  scripts with `python -I`.
  On the Linux machine this work was handed to, these are installed in the environment
  `~/.venvs/nd-schematics` (use `~/.venvs/nd-schematics/bin/python -I`); torch there sees the
  graphics card (checked 2026-12-26). No training has been run on that machine yet.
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

## Open work, not started

- Add the open points of cards 1001 to 1067 to `docs/MORNING-QUESTIONS.md`: every agent report
  listed them, and each reading holds them as `note` lines.
- Chip and part files still missing: 7447 (card 1029 prints MSD 047), a crystal (cards 1021,
  1027, 1097), 2N4921 (1060), 7455 (1092), MRRQ1BR relay (1107), switch blocks, and the list in
  `docs/MORNING-QUESTIONS.md` section 5.
- A finding not checked: the drawing of card 1001 names the A and B inputs of the 74181 the
  other way round from `catalog/chips/74181.json`. Look at the maker's page.
- The Python reading check does not look up revision letters (8820A shows as "pins not
  checked"); the C# card check does.
- `tests/RetroSchematic.Tests/SymbolBoxTests.cs` fails `dotnet format --verify-no-changes`
  (line 31); not caused by this work, not looked into.
- The boxes on the 63 partly checked cards; the 5-box spot-check list per card; measuring the
  program's own wire reader against the `pins.tsv` files (last measured on card 1050: 67 of 75
  chip pairs, 201 of 408 wire ends settled, 17 of 22 pin pairs right); rebuilding
  `docs/PLAN.md`; starting the Web page workflow by hand so the web viewer shows the new cards
  (`gh workflow run web-page.yml --ref master`).
- Not this work's files, leave alone: `RetroSchematic.Recognition/PageAnalyser.cs`,
  `sheets/nord-10/1125-transceiver-data.rsc` and the `analysis/` folders under cards 3010, 3043
  and 3044 have changes from another session on the first machine; they are not in git.
