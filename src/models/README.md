# Recognition models

Five kinds of small neural network (seven files) that help a person read a scanned ND schematic page. They were
trained offline (Python, PyTorch) and exported to ONNX; the app runs them with ONNX Runtime on
the CPU (`RetroSchematic.Recognition`). Git keeps them in LFS.

**Everything they produce is a guess.** A find is marked `inferred` until a person (or an agent
checking against the drawing) accepts it. They find chips and gates well, read about half the
position codes. The pin numbers at wire ends are read by the wire reader with `pins-A.onnx`
(below); wires are still connected by hand or from a card reading (the wire assist in the
Original view, the MCP tool `connect_pin_on_page`, `tools/card-readings.py`).

| File | What it finds | Used for |
|---|---|---|
| `det-L3.onnx` | symbols on a hand-drawn page | NORD-10 and ND-100 hand-drawn pages |
| `det-A.onnx` | symbols on a CAD-drawn page | ND-120, SCSI and other computer-drawn pages |
| `letters-A.onnx` | one handwritten or printed character | position codes, chip type text, turning the page upright |
| `letters-B.onnx` | the same, taught the hand of the ND-500 drawings | the same, on pages of a board type that names it (`letterNetwork`, the ND-500 card type) |
| `notes-A.onnx` | one character of a chip type note, on the note made 1.6 times larger | the chip type notes under chips and chip columns, on pages of a board type with `stackedChips` (the ND-500 card type) |
| `types-B.onnx` (class names in `types-B.txt`, types drawn alike in `types-B-alike.txt`) | the chip type a chip or gate box is drawn as | a type for boxes with no written type and none from the parts list |
| `pins-A.onnx` | the pin number written at a wire end on a chip or gate box | the wire reader (`read_wires`, `retroschematic read-wires`) |
| `det-L3-before-R001.onnx` | the hand-drawn page finder that was in use until 2026-12-26 | nothing; kept by `review_use_model` so the step can be taken back |
| `types-A.onnx`, `types-A.txt` | the chip type network of 2026-12-10 | nothing since 2026-12-26; still in the folder, the owner decides whether it goes |

## The chip type network (`types-B`, in use since 2026-12-26)

- **Trained** 2026-12-26 with `tools/recognition/scripts/typenet.py train` on the checked boxes
  of the NORD-10 cards (96 classes, in `types-B.txt`), leaving out the five hand-read cards
  (1026, 1041, 1042, 1056, 1057), card 1050 and card 3207. Same input and output as `types-A`
  below; the script shrinks a box with the same sums in the same order as the program
  (`typenet.py shrink`: 600 boxes, no picture differs).
- **Measured** on the five hand-read cards (172 checked boxes): `types-A` knows the type of
  162 and gets 105 right, and is at least 95 % sure at 43, all right. `types-B` knows 171, gets
  162 right, is sure at 131 and right at 130 of those. Right per card, A then B: 1026 39 / 54,
  1041 32 / 42, 1042 28 / 51, 1056 5 / 11, 1057 1 / 4.
- **Types drawn alike** (`types-B-alike.txt`, one group per line): the one sure and wrong
  answer was card 1041 position 2A, an 8123 seen as 74157 at 99.6 %. Both are four two-way
  selectors drawn as the same box; only the written type tells them apart. For a type in that
  list the page reader never takes the network's answer, and the guess window says "drawn the
  same as ...: read the written type". Add a group when one is measured.

## The pin-number network (`pins-A`, in use since 2026-12-26)

- **Input** `x`: float `[n, 5, 48, 64]`: the ink of the 64 by 48 picture the wire reader cuts
  at a wire end (0 paper, 1 black), then one plane per side of the box in the order left,
  right, top, bottom, all 1 for the side the wire end lies on.
- **Output** `logits`: `[n, 40]`, one score per pin number 1 to 40.
- **Trained** 2026-12-26 with `tools/recognition/scripts/pinnum.py` (25 passes) on the pictures
  `retroschematic read-wires --crops` writes, with the pin numbers of
  `docs/card-readings/<card>/pins.tsv` as labels. Those labels were read by AI sessions; 48
  were looked at against the pages and none was wrong; no person has checked them. The pages
  of `tools/recognition/data/review-heldout.json` were kept out, and cards 1050 and 3207.
- **Measured** in the wire reader on the 1,702 read pins of the kept-out pages (ten cards):
  digit by digit, the way before, 936 right, 70 wrong, 696 open; with the network 1,424 right,
  9 wrong, 269 open. Card 1036 (line drivers drawn as large boxes with a drawing inside) has
  8 wrong where it had 5, and 54 right where it had 33: that kind of box is open work.
- `retroschematic read-wires --digits` reads the old way, for measuring a new network against.

## The chip type network of 2026-12-10 (`types-A`, not in use)

- **Input** `x`: float `[n, 1, 48, 48]`, grey, 1.0 = white paper. Each crop is the box plus
  15 % of its longer side round it (cut at the page's top and left edge), padded square with
  paper to the right and below, shrunk by area averaging.
- **Output** `y`: `[n, 48]` scores, one per class in `types-A.txt`. A class is a drawn shape:
  family letters are taken out (`74S04` and `74LS04` are both `7404`).
- **Trained** 2026-12-10 on 3666 boxes the app had typed itself (from written type text and the
  parts list) on the NORD-10 drawing pages, leaving out the five hand-read cards (1026, 1041,
  1042, 1056, 1057), card 1050 (sheet 2A50) and the SCSI test sheets. Three convolution layers,
  25 passes, crops moved up to 3 pixels at random.
- **Used** only when at least 95 % sure, and on a page with a parts list only for a type on that
  list. Measured on the five hand-read cards: types right 97 -> 100 of 198, wrong stays 8.

Which detector a page gets is decided by the page-style rule (below), not by the user.

## The photo chip finder (`photo-chips-A`)

Finds chips on a colour photo of a card's component side (`PhotoChipNet`, used by the photo
check window and the MCP tool `find_photo_chips`).

- **Input** `image`: float `[1, 3, H, W]`, colour, H and W multiples of 32.
- **Outputs** at a quarter of the input size: `hm` (how sure a chip centre is in this cell) and
  `reg` (box size and centre offset), read the same way as the drawing detectors, threshold 0.3.
- **Trained** 2026-12-23 with `tools/recognition/scripts/photonet.py` (1500 steps) on the chip
  boxes checked on the component photos finished by 2026-12-23 14:27 (the photo checks
  stored in each card's `.rsc`). Card 1056 photo 322055 was kept out as the test.
- **Measured** on that test photo (31 chips): 23 found, 8 missed, 1 extra box. Training on more
  photos (up to 23) did not do better on it (22 / 9 / 3), so this is the best of six rounds.

## The two detectors (`det-L3`, `det-A`)

Same network, different training. A small "centre point" detector (CenterNet type, about 1.2
million weights).

- **Input** `page`: float `[1, 1, H, W]`, grey, 1.0 = white paper, 0.0 = black ink, H and W
  multiples of 32 (pad with 1.0). The page must be at the scale the network learned: letters
  about 20 pixels high (a NORD-10 drawing at 300 dpi).
- **Outputs**, each at a quarter of the input size (`H/4 x W/4`):
  - `hm` `[1, 14, H/4, W/4]`: how sure (0..1) that the centre of a thing of each class is in
    this cell. Classes in order: chip, gate, resistor, capacitor, switch, strap, ground, supply,
    circle (circled backplane pin), offpage (the diamond of a net label), dot (a wire joint),
    poscode (a position code such as `13D`), pinnum, label.
  - `reg` `[1, 4, H/4, W/4]`: at a centre cell, log(box width / 4), log(box height / 4), and
    the centre's x and y offset inside the cell.
  - `kind` `[1, 8, H/4, W/4]`: at a gate centre, scores for the gate kind: nand, nor, not,
    and, or, aoi (and-or-invert), buffer, other.
- **Reading the output:** a cell is a find when its `hm` value is at least 0.3 and no cell in
  the 3 x 3 around it is higher. The box is centre `((x + offx) * 4, (y + offy) * 4)`, size
  `(exp(w) * 4, exp(h) * 4)`.

How they were trained: on generated pages (140 drawn by a program in both styles, 20 kept for
checking) plus pages read by hand and checked (the work keys: NORD-10 pages 61-66, Binder pages
8 and 96, I/O-system pages 228 and 237, ND-120 page 41). `det-A` was trained first on all of it;
`det-L3` is `det-A` trained further on the hand-drawn keys (three rounds, the keys repeated 6
and then 12 times, the last round with the position-code boxes taken from the keys). SCSI pages
6, 13 and 21 and NORD-10 page 64 (sheet 2A50) were never trained on.

Measured (prototype, `rounds.json` of the offline loop):

| | det-A | det-L3 |
|---|---|---|
| generated check pages, mean F1 over the classes | 0.888 | 0.895 |
| gates found on the check pages | 93 of 96 | 59 of 59 |
| chips found on the check pages | 51 of 61 (57 extra) | 36 of 39 (37 extra) |
| page 64 (never trained): pins in the right net / wrong net, whole draft | 191 / 65 (round 0) | 252 / 74 |
| page 64: wire connections (pairs of pins joined) found | | 5.9 % (28.8 % of the drawn ones right) |
| work pages: position codes read right | | 319 of 586 |

`det-L3` was tried on the CAD pages and made them worse (SCSI gates 15 -> 12 on page 13), so
CAD pages keep `det-A`.

## The letter network (`letters-A`)

- **Input** `x`: float `[N, 1, 32, 32]`, ink = 1.0, paper = 0.0: a 48 x 48 pixel window centred
  on the character, shrunk to 32 x 32 (area average), on a page at the detector's scale.
- **Output** `logits` `[N, 39]`: one score per class: `0`-`9`, `A`-`Z`, `sub0`, `sub1` (the small
  0 and 1 written after a signal name), `x` (not a character).

How it was trained: generated letter pages plus named piles of real characters from the NORD-10,
Binder, I/O-system and ND-120 books (one model for both styles). Measured: 95.9 % right on the
held-out characters; 118 of 148 (80 %) on the checked characters of page 64, which it never saw.

The position code reader does not take the network's first answer: it scores every code the
board allows (NORD-10: numbers 1-19, letters A-E; ND-100: numbers 1-29, letters A-H and J) from
the network's probabilities and keeps the best one, so a `4` the network half thinks is a `1`
can still be read as `1` when only that fits the board.

## The letter network for the ND-500 drawings (`letters-B`)

Same input, output and classes as `letters-A`; the page reader uses it for a board type that names
it (`"letterNetwork": "letters-B"` in `catalog/boards/nd500-card.json`).

How it was trained (2026-12-30, `tools/recognition/scripts/lettertune.py`): it goes on from the
weights of `letters-A`, because the pages and piles `letters-A` learned from were work files that
are not kept. It learned three things together:

- 117,805 separate letters and digits cut from 149 ND-500 pages (every card but 324306), sorted
  into look-alike piles, each pile named by an AI session from a picture sheet and spot-checked;
- 455 position codes written across the inside of chip boxes, their characters often joined
  ("26A"), each read by an AI session from a cut-out: the window at each character, as the
  sliding code reader takes it;
- 611,923 pieces cut from the NORD-10 and ND-100 pages of the library, with no names: on these
  it was held to the answers of `letters-A`.

The names and readings are in `tools/recognition/data/labels-nd500/`, with the run's own result
file.

Measured on what it never trained on:

| | `letters-A` | `letters-B` |
|---|---|---|
| ND-500 letters kept out (20,455) | 85.1 % right | 91.2 % right |
| ND-500 codes kept out (90), read with the sliding reader's rule | 69 right | 84 right |
| Sequencer card 324306, sheet 1, in the program (32 chips, counted by eye) | 17 codes right | 27 codes right |
| NORD-10 and ND-100 pages: 2,483 checked boxes on 54 pages of 32 cards | 1,183 codes right | 1,224 codes right, but 36 that were right are wrong |

Because of the 36, `letters-B` is not used on NORD-10 and ND-100 pages. On pieces of those pages
kept out of training its first answer is that of `letters-A` on 92.3 %.

## The network for the chip type notes of the ND-500 drawings (`notes-A`)

Same input, output and classes as `letters-A`. The page reader uses it only for the type note
under a chip or a chip column ("F244", "4 x F240"), on pages of a board type with `stackedChips`.
The notes are written smaller than the codes (14 to 18 px tall at 300 dpi), so the reader cuts a
note out and makes it 1.6 times larger before this network sees it; the network was trained on
notes cut and enlarged the same way.

How it was trained (2026-12-31, `tools/recognition/scripts/lettertune.py` with `--texts`): as
`letters-B` was, from the weights of `letters-A`, on the same ND-500 letters, the same position
codes and the same NORD-10 and ND-100 pieces, and with them 760 chip type notes laid over the
sliding windows like the codes (151 more were kept out). The notes were read by AI sessions from
numbered cut-outs of 126 ND-500 pages of 28 cards (card 324306 is not among them), told to give no reading where a
character was unsure. They are in `tools/recognition/data/labels-nd500/type-note-boxes.json`;
`scripts/notecrops.py` cuts the training pictures from them and `scripts/notescore.py` measures a
network on the notes kept out. Six passes were run and each pass's network kept (`EVERYPASS=1`);
`notes-A` is the second pass, picked by `notescore.py`.

Measured on what it never trained on, with the page reader's rule and limits:

| | `letters-B` | `notes-A` |
|---|---|---|
| Notes kept out that name a chip number of the catalogue (145): chip number right when every note is given an answer | not measured with this rule | 142 |
| The same 145 with the reader's limits: answers given, wrong among them | not measured with this rule | 123 given, 0 wrong |
| Sequencer card 324306, sheet 1, in the program (13 notes under 32 chips, read by eye) | 6 notes right, 1 wrong, 6 not read | 11 notes right, 0 wrong, 2 not read |
| Position codes of that sheet when it reads the codes too | 27 of 32 right | 25 of 32 right |

Because of the last row the position codes keep `letters-B` and only the notes are read with
`notes-A`.

Six of the 151 notes kept out stand on a page scan that a second card holds as the same file, byte
for byte, and the copy of the note on that second card was among the training notes. The label
file now keeps such a twin out as well (`twinOfKeptOut`), and holds 81 more notes: notes the page
reader had found and dropped for a poor score or a small lead, read by AI sessions from cut-outs,
every sixth kept out. Measured again on the notes kept out that name a chip number of the
catalogue, none of which `notes-A` or a twin of it trained on (162): chip number right on 156 when
every note is given an answer; with the reader's limits 129 given, 0 wrong.

A network trained the same way with the 81 notes added (2027-01-01) was measured and not taken.
On the 162 notes kept out it gave 157 right with no limits and 135 given with none wrong. Over all
173 ND-500 page pictures in the program the hand-drawn chips with a type went from 1,527 to 1,571
of 2,487, but of the saved notes it read 7 as a wrong type where `notes-A` reads 5 ("S283" as
74S28, "74S158/74F158" as 74S181). With the score limit moved from -0.6 to -0.5 the wrong
readings of plain notes went back to 4 and the chips with a type fell to 1,516. On notes it never
saw the two networks read alike, so more notes of this kind are not what the reader lacks.

Notes of two lines ("74S182/" over "74F182") need no network of their own: both lines are read
with `notes-A` and must name one chip number. Measured in the program on the 30 labelled pages that
hold such notes (most single lines of those pages were among the training notes, so this shows
the pair reading at work, not the network on pages it never saw):

| Notes on those pages | Right | Wrong | No type |
|---|---|---|---|
| Plain (79) | 71 | 1 | 7 |
| Two lines with a slash (67 that name a 74-series chip) | 59 | 1 | 7 |
| In brackets (24 that name a 74-series chip) | 1 | 0 | 23 |

Read as one line each, before the pair reading and before the catalogue had the chips these notes
name, the two-line notes gave 35 right and 16 wrong.

## The page-style rule

Not a network: two measures of the page and a fitted straight-line rule (logistic). The spread
of the letter heights (standard deviation / mean) and the median thickness of the long
horizontal lines. Weights: `z = -5.835 - 6.460 * (spread - 0.1346) / 0.0401 + 3.301 * (thickness
- 2.878) / 1.092`; a page is CAD when `z > 0`. Trained on the Binder, I/O-system (hand) and
ND-120 (CAD) pages; it called every NORD-10 page hand-drawn and every SCSI page CAD, which it
was not trained on.

## Rounds trained from the checked boxes

Written by `scripts/reviewround.py` (src/docs/manual-verify.md). Numbers are on the held-out pages
(`tools/recognition/data/review-heldout.json`), counted only against the boxes the finder made and a
person checked: a missed chip nobody added is in no count. A round's model is not used by the app
until the owner says so (MCP `review_use_model`).

| Round | Date | Training pages | Held-out pages | Old chip F1 | New chip F1 | Old gate F1 | New gate F1 | Old pin number F1 | New pin number F1 | Old code F1 | New code F1 | Model |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| R001 | 2026-12-26 | 193 | 23 | 0.560 (306/417, 370 extra) | 0.823 (380/417, 126 extra) | 0.615 (624/825, 581 extra) | 0.883 (768/825, 146 extra) | - | - | - | - | in use as det-L3.onnx since 2026-12-26 (the one before kept as det-L3-before-R001.onnx) |
