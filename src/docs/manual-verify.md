# Checking the chip and gate boxes, card by card

This is the step-by-step way to check the boxes the chip finder drew on the NORD-10 pages, and to
teach the finder from what you decide. You work in the RetroSchematic window. An LLM with the
RetroSchematic MCP server opens the right card for you, and later saves and trains. Each card
goes like this:

1. **Prompt 1** to the LLM: it opens the next card in your window, on the scanned page, with
   the box review switched on.
2. **You** check the boxes in the window: accept, reject, fix, or comment.
3. **Prompt 2** to the LLM: it saves the card, exports everything checked so far as training
   data, starts a training run in the background, and tells you the next card.
4. Back to 1.

Where things stand on 2026-11-30: 166 cards, 245 pages, 3371 chip boxes and 10513 gate boxes,
all not checked.

## Before the first card

1. **Build** from `src`: `dotnet build RetroSchematic.slnx -nodeReuse:false`.
2. **Start the window** (RetroSchematic). **Starting the window starts the MCP server**; there
   is nothing else to start. It listens at `http://127.0.0.1:5720/mcp` (another port with
   `mcp.port` in the settings file) and stops when the window closes. Keep exactly one window
   open: a second window finds the port taken, says so in its status bar and does not serve.
3. **Register the server once** with Claude Code (README, "The MCP server"):
   `claude mcp add -s user --transport http retroschematic http://127.0.0.1:5720/mcp`.
   Several LLM sessions may use it at once; they all work on the sheet open in your window.
   Check it with this prompt:
   `Call the retroschematic tool window_list.`
   It must answer with one line, `window=<number>: ...`.
4. **Python, for training.** Training runs the program named in the environment variable
   `RETROSCHEMATIC_PYTHON`, else the Python in `%LOCALAPPDATA%\RetroSchematic\training-env` when it
   is there (here with torch 2.6.0+cu118 for the graphics card, installed 2026-12-02), else `python`
   from the PATH. The script uses the graphics card when that torch can (DEVICE=cpu stops it).
   Measured 2026-12-02, 100 steps on 4 pages, only the training loop: 13 s on a GTX 1080, 147 s on
   the processor. It needs Python 3.11 with torch,
   opencv-python-headless, onnx and onnxruntime. Checked on this machine (2026-11-30): Python
   3.11.2 on Windows with torch 2.6.0+cpu, opencv 5.1.0, onnx 1.23.2 and onnxruntime 1.32.0,
   so no WSL is needed. If Python is missing, prompt 2 still saves and exports, and says
   "Training NOT started" with the reason.

## Prompt 1: open the next card

Paste this to the LLM:

```text
Use the retroschematic MCP tools. Call review_open_next with kind=chip.
Show me its answer exactly as it came, and nothing else.
```

What happens: `review_open_next` reads every card file on disk, takes the first card in
file-name order (the name starts with the card number) that still has boxes not checked, opens
it in your window, switches to the Original view (the scanned page, F6), ticks **Check chip
boxes**, shows only chip boxes, and picks the first box not checked, zoomed in. The answer names
the card, its counts, and the box picked.

Doing chips first and gates second is a choice, not a rule. To check the gates of the same card
afterwards, without opening another card:

```text
Use the retroschematic MCP tools. Call window_review_start with kind=gate.
Show me its answer exactly as it came.
```

`kind=all` shows both kinds at once.

If the answer says the window has unsaved changes, save first (Ctrl+S in the window, or ask the
LLM to call `save_sheet`).

## In the window: box by box

The list on the right shows the boxes. The picked box is drawn in the pick colour. Boxes not
checked are dashed, checked ones are solid. Clicking a box in the list or on the page picks it.

| Key (while no text field has the cursor) | Button | What it means |
|---|---|---|
| **A** | Accept | The box is right (see below). The next box not checked is picked. |
| **R** | Reject | The box is wrong: there is nothing of that kind in it. |
| **F**, then drag on the page | Fix | There IS a chip or gate there, but the box is wrong. Drag inside the box to move it, at a corner to size it, or elsewhere to draw a new one. Letting go stores the fixed box. The finder's own box is kept beside it. |
| **U** | Not checked | Takes your verdict back. |
| **C** or **G**, then drag on the page | Add chip, Add gate | The finder missed a chip (C) or a gate (G): drag a box round it, edge to edge. For a gate, write `kind: nor` (or nand, not ...) in the comment and press A. U takes the box away again. |
| **N** | - | Jumps to the next box not checked in the list, without a verdict. |
| Ctrl+Z / Ctrl+Y | Undo / Redo | Each verdict is one undo step. |
| Ctrl+S | Save | Writes the verdicts into the card file. Prompt 2 also saves. |

**Comment.** Click in the Comment field, type, then press a button (the keys do not work while
the cursor is in the text field: click on the page first). The comment is stored with the
verdict. Use it for anything odd: "two chips in one box".

**Does this page count for training yet?** Under the counts over the list, one line per page says
it, for example `page 1: chip 3 of 20 left (counts when all are checked), gate counts for
training`. A kind counts only when every box of it on that page is checked (see "Things the review
cannot do"); `window_review_state` gives the same line after `training:`.

**Least certain first** (tick box over the list) shows the boxes the finder was least sure of
first, so a short session goes where the finder is weakest.

### What counts as a good chip box

- **Accept** when the box holds **one whole chip**, edge to edge: the rectangle of the chip
  body. A little white space around it is fine. Cutting off a few pins is also fine, as long as
  the body is inside.
- **Fix** when it is one chip but the box is clearly off: half the chip is outside, or the box
  takes in a neighbour's label or wires as wide as the chip itself.
- **Reject** when there is no chip in it (a connector box, a label, a title block, a resistor
  row), or when it covers **two or more** chips. Do not try to fix two chips into one box.
- Example (2A01 page 1, MAIN ARITHMETIC): the tall boxes round the 74181 chips 3/4B, 6/7B,
  9/10B and 12/13B are good: accept. A gate box drawn round the small "12 C" pin note next to
  18/19B holds no gate: reject.

### What counts as a good gate box

- **Accept** when the box holds **one gate symbol** (NAND, NOR, inverter, AND, OR,
  and-or-invert, buffer), edge to edge with the symbol, input and output stubs may stick out.
  The list shows the kind the finder read (nand, not ...). **Accept only if that kind is right
  too.** If the box is right but the kind is wrong, write `kind: nor` (or nand, not, and, or,
  aoi, buffer, other) in the comment and then accept. The training takes the kind from the
  comment.
- **Fix** when it is one gate but the box is off.
- **Reject** when there is no gate in it (a circled pin number, a dot, a letter), or when it
  covers two gates.

### Things the review cannot do

- Beware: on a page where you finish checking all boxes of a kind, the training takes every place
  without a box as "nothing here". So before the last verdict, look for chips (or gates) without a
  box and add them, or the missed ones are taught as nothing.
- Only the boxes of the stored page pictures are in the review (the NORD-10 pages).

## Pin numbers and position codes

Step by step, with card 1002 as the first page: [settle-pins-and-codes.md](settle-pins-and-codes.md).

Two AI readers read them, and rules join the answers (`tools/recognition/README.md`). The result is
put on a page with `import_read_texts` (or `retroschematic read-texts`). Then, in the window: tick
**Check chip boxes** and pick **to settle** in the kind box. The list holds only the boxes that wait
for you, and the line under it says why each is asked about.

- The **Text** field holds the best reading. Right: press **Enter** in it (or Accept). Wrong: type
  the right text, then Enter. A pin number is 1-99, a code is like 5E or 4-5CD; anything else is
  refused.
- Under it, the **Shortlist**: the pins of the chip no box has yet, and those read but not certain. A
  number the chip already has elsewhere gives a red warning; a second Enter keeps it.
- In the Details column, **Chip info**: the chip, what the pin is on it, and its pins in columns (INPUT,
  OUTPUT, POWER) with a tick (settled), "unsure" (read, not certain) or * (no box yet) at each, and a
  picture of the chip (Logical, Physical, Gates) to zoom with the wheel or open in its **Own window**.
  `retroschematic pin-owners` stores the chips of a page on its pin boxes.
- **Reject** when there is no pin number or code there (a parts-list number, a symbol).
- A pin number or code with no box: **Add pin number** (P) or **Add code** (K), drag a box round it,
  type its text, Enter.
- Kind **pin** or **code** lists every one, also those the readers settled. Those are not checked
  by a person; correct one the same way if you see an error.

Nothing is trained from these texts yet.

## Prompt 2: when the card is done

Paste this to the LLM:

```text
Use the retroschematic MCP tools. Call review_finish with no arguments.
Show me its answer exactly as it came, and nothing else.
```

What `review_finish` does, in order:

1. **Saves** the card open in your window, through the window itself (the window owns the card
   while it has it open). If the window has no unsaved changes, nothing is written.
2. **Exports all cards checked so far** (not only this one) as training pages. Each page is
   the page picture plus a JSON file in the form `tools/recognition/scripts/detnet.py` reads.
   Accepted, fixed and added boxes become things to find. A kind (chip, gate) counts on a page only
   when **every** box of that kind on that page is checked. On such a page, rejected boxes are
   taught as "nothing here". A page with a kind half done is left out for that kind.
3. **Keeps the held-out pages apart.** 28 of the 245 pages are never trained on (34 of 343
   since 2026-12-26, when a round first ran with the cards imported after the list was made;
   their pages were added by the same rule). They are
   only measured on, and they are the same every round. The list is in
   `src/tools/recognition/data/review-heldout.json`. It was decided once (2026-11-30) by a fixed
   rule: always sheet 2A50, plus about one page in ten picked by a hash of the page's name, not
   by looking at it. A decision there is never changed. Note: page 1 of the very first card
   (2A01) is a held-out page. Its checks are measured on, not trained on.
4. **Starts a training run in the background** (`tools/recognition/scripts/reviewround.py`,
   one "round", named R001, R002 ...). It:
   - rebuilds the training form of the detector in use (`src/models/det-L3.onnx`) from the
     `.onnx` file and proves it gives the same output (largest difference measured: 1e-5);
   - trains it further on the training pages (2000 steps by default; on this machine one step
     took about 1.05 s, so a round takes about 35 minutes);
   - saves the new detector as `det-R00n.onnx` in the round's folder;
   - measures the **old** and the **new** detector on the same held-out pages, and writes both
     numbers into `result.json` and as one line into `src/models/README.md`.
5. **Names the next card.**

The new detector is **not** put in use. Only you decide that (see below).

Prompt 2 variants:

- No training this time, only save and export:
  `Use the retroschematic MCP tools. Call review_finish with iterations=0.`
- A shorter round: `... Call review_finish with iterations=500.`

Only one round runs at a time. If one is still running, prompt 2 still saves and exports, and
says "Training NOT started: Round R00n is still running". The next prompt 2 after that round
ends trains on everything.

## Watching the training and reading the numbers

```text
Use the retroschematic MCP tools. Call review_training_status.
Show me its answer exactly as it came.
```

It shows the stage (checking python, rebuilding, training, exporting, measuring, done, failed),
whether the Python process still runs, the last lines of its log, and, when it is done, for
the old and the new detector:

- `found X of Y`: of the Y checked boxes (accepted, fixed and added) on the held-out pages, how many
  the detector found (the box overlaps by at least half);
- `extra`: things it found that are not among those boxes;
- precision, recall and F1 (the balance of the two; higher is better), and for gates how many
  kinds were right.

What the numbers can and cannot say: the "truth" is the boxes the old finder drew and you
kept, and the ones you added. A missed chip nobody added is in no count. That makes the old
detector look better than it is on recall, and a new detector that finds it is counted as "extra". Until enough
held-out pages are checked, the numbers are measured on few pages. The answer gives the page
count, so read it.

The log is a file you can open: `log.txt` in the round's folder, named in the answer. The work
folder is `%LOCALAPPDATA%\RetroSchematic\review-training` (or the folder named in the environment
variable `RETROSCHEMATIC_REVIEW_WORK`), with `data\train`, `data\heldout` and `rounds\R00n`.
It is not in the repository.

An older round: `Call review_training_status with round=R002.`

## Putting a new detector in use (only when you say so)

When a round's new numbers are better and you want the window to use it:

```text
Use the retroschematic MCP tools. Call review_use_model with round=R00n.
```

It keeps the detector in use now as `src/models/det-L3-before-R00n.onnx`, copies the round's
detector over `src/models/det-L3.onnx`, and marks the round's line in `src/models/README.md`
as in use. Rebuild and restart the window and the MCP server so they load it. Nothing calls this
by itself.

## Next, and next, and next

After prompt 2, paste prompt 1 again. It opens the card prompt 2 named. Finished cards are
skipped. When every card is finished, prompt 1 says "Every card is finished".

To see the whole picture at any time:

```text
Use the retroschematic MCP tools. Call review_progress. Show me its answer exactly as it came.
```

This gives the totals per state for chip and gate boxes, the next card, and the cards started
but not finished (`all=true` lists every card). It also says if the window holds unsaved
verdicts.

## Stopping and going on later

- **To stop:** press Ctrl+S in the window (or prompt 2 with `iterations=0`), then close the
  window. Everything you decided is in the card files. A training round that is running goes on
  by itself and writes its result when done, even with the window closed.
- **To go on:** start the window, then prompt 1. It finds the first card that is not finished,
  so a half-done card opens again. In the window, Show "not-checked" in the list's state box to
  see only what is left.
- Verdicts not saved are lost when the window closes without saving. The window asks nothing,
  so save first.

## How the window and the LLM keep out of each other's way

- While the window has a card open, the window owns it. A verdict the LLM makes with
  `set_review_box` on that card goes into the window (you see it at once), and `save_sheet`
  saves the window's own sheet (the same as Ctrl+S).
- Every save checks the file's revision on disk. If another program saved the file since this
  one read it, the save is refused and nothing is written, so neither side writes over the
  other's verdicts. Open the file again to go on.
- `window_open_card` and prompt 1 are refused while the window has unsaved changes.

## Every tool used here

All are tools of the MCP server inside the RetroSchematic window, tested against a real window
(`tests/RetroSchematic.Desktop.Tests/ReviewControlWindowTests.cs`) or on files
(`tests/RetroSchematic.Tests/ReviewRoundTests.cs`):

| Tool | What it does |
|---|---|
| `window_list` | the window the server runs in, with its card |
| `review_open_next` | prompt 1: next card opened in the window, review on, first box picked |
| `window_review_start` | review on in the window for a kind (chip, gate, all), first box not checked picked |
| `window_open_card` | open a given card file in the window |
| `window_show_original` | the Original view at a source page |
| `window_review_kind` | show only chip, gate or all boxes in the list |
| `window_review_pick` | pick a box by number, or `next` |
| `window_review_state` | card, unsaved changes, review on, kind, box picked, counts |
| `add_review_box` | add a chip or gate the finder missed |
| `save_sheet` | the window saves its card (as Ctrl+S; with a path, save as) |
| `review_progress` | how far the review has come, and the next card |
| `review_finish` | prompt 2: save, export, train in the background, next card |
| `review_training_status` | how a round goes, and old against new on the held-out pages |
| `review_use_model` | put a round's detector in use, only on your word |

The same without an LLM, from the command line (`src` is the repository's `src` folder):
`retroschematic review-progress <src>`, `retroschematic review-finish <src> [steps] [--person-only]`
(`--person-only`: leave out the boxes marked as checked by an AI session, CARD-LIBRARY.md, "Who
checked a box") and
`retroschematic review-status <src> [round]`. The command-line `review-finish` does not save
the window: save there first.

## Tested so far (2026-11-30)

- The window steps (open the next card, review on, keys A and R, a verdict from the LLM landing
  in the window, the LLM's save refused, save through the window, finish, next card) run in
  `ReviewControlWindowTests` against a real window without a screen.
- One whole training round ran on a copy of two cards, with made-up verdicts (every box
  accepted, some gates rejected), 1 training page and 1 held-out page, 100 steps. It worked
  from export through rebuild, training, export of the new `.onnx` and measuring both. Those
  numbers came from made-up verdicts on one page and say nothing about the detector. No round
  has run on real verdicts yet: none exist.
- A first try of that run (50 steps) gave a new detector that found almost nothing. The cause
  was that the batch-norm layers used each batch's own statistics in training, so the rebuilt
  network changed at the first step. Fine-tuning now keeps them fixed and uses a learning rate
  of 0.0002. With that, the 100-step run found 22 of 30 chips (old: 26 of 30) with fewer extras.
