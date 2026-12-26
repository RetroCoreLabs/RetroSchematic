# Handover: chips and wires on the NORD-10 cards (2026-12-26)

Work in progress, handed from one machine to another. Everything needed is in this repository.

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
