# Known bugs

Problems that are not fixed are written down here by name. Fixed ones say how, and stay until
the fix has been watched over several runs.

## B1 - window tests hang while saving pictures of a traced signal

**What happens.** A run of the window tests (`tests/RetroSchematic.Desktop.Tests`) stops
moving. No test fails; the test host just stops until `dotnet test` is killed, or until
`--blame-hang-timeout` takes a dump and ends it. This shows up in two ways:

- the run stops after some tests have passed, and the blame step reports it as "Test host
  process crashed";
- without a hang timeout, the run never ends at all.

**How often.** Only with `RETROSCHEMATIC_PANEL_PNG` set, which saves panel pictures. Without
it, 13 runs in a row were clean. With it, 8 of 9 runs hung.

**What the dumps show.** The test thread was inside `DetailsPanelTests.Save`, in
`CaptureRenderedFrame` (or the `RunJobs` call before it), while a signal was traced. It was
running render jobs one after another: once inside the compositor and once inside
`SchematicCanvas.Render`. It was not blocked on a lock.

**Cause.** The trace pulse was a `DispatcherTimer` at Render priority. It asked for a redraw
every 40 ms whenever a signal was traced. With real Skia drawing, one frame of the whole 2A50
sheet takes longer than that, so there was always a new render job waiting.
`Dispatcher.RunJobs()`, which `CaptureRenderedFrame` calls, runs jobs until none are left, so
it never returned. In the app itself the same timer ran ahead of input handling on a slow frame
(Render priority comes before Input).

**What was tried, measured with picture saving on.**

| Change | Runs | Hung |
|---|---|---|
| none | 1 | 1 |
| no `RunJobs` before the capture | 8 | 7 |
| the pulse asks for one frame at a time (`RequestAnimationFrame`) | 8 | 8 |
| the pulse switched off while the pictures are taken | 4 | 0 |

So the trigger is a capture made while the pulse is running. A still picture of something that
keeps moving never settles, so `CaptureRenderedFrame` never returns.

**Fix.**

- The picture helper (`DetailsPanelTests.Save`) switches the pulse off for its capture and back
  on after it. It no longer calls `RunJobs` itself.
- In the app, the pulse is now driven by frames (`SchematicCanvas.NextPulseFrame`, using
  `TopLevel.RequestAnimationFrame`) instead of a fixed 40 ms timer at Render priority. The
  timer could ask for frames faster than a big sheet draws them, and Render priority runs before
  input. The measurement above shows this change alone does not fix the test hang.

**Still open.** A window test that fails while its window is open leaves that window drawing.
Every later window test in the same run then fails in about 1 ms with "The given key
'fonts:SystemFonts' was not present in the dictionary", raised from `SchematicCanvas.DrawText`.
So one real failure shows up as 15 or more failures. Only the first failure in the list is
the real one.

**Seen again on 2026-12-26, without picture saving (open).** On the Linux machine, with the
machine's load average between 55 and 75 from other work, a plain run of the window tests
(`dotnet test tests/RetroSchematic.Desktop.Tests -c Release`, no `RETROSCHEMATIC_PANEL_PNG`)
did not end: 70 minutes, one thread with 63 minutes of processor time. The same test program
passed three times that night in 14 to 31 minutes at a load of 20 to 40. Four stack reports
(`dotnet-stack report`) all show the test thread in the `Dispatcher.RunJobs` call that
`Avalonia.Headless.NUnit` makes after a test method (`AvaloniaTestMethodCommand.ExecuteTestMethod`),
running `DefaultRenderLoop.TimerTick` and `MediaContext.Render` into
`SchematicCanvas.Render` / `DrawSheet` (`SheetSession.TraceOf`), over and over. So a signal
was traced, each drawn frame asked for the next one (`NextPulseFrame`), and on the loaded
machine a new frame was always waiting before `RunJobs` found the queue empty. A run with
the test names shown stopped after two tests, and the third,
`BlockWindowTests.Tab_CentresTheViewOnEachPlaceOfTheTracedSignal`, run alone at a load
average of 70 did not end in 150 seconds: it traces a signal and ended with the pulse
running. That test now switches the pulse off before it ends (`canvas.TracePulse = false`)
and passes alone in 19 seconds at a load of 58. Still open: every other window test that ends
with a traced signal can stop the same way on a loaded machine; a fix for all of them is to
switch the pulse off for the whole test program and keep one test of the pulse itself.

## B2 - tag diamonds on the front connector rows had pieces missing (fixed)

**What happened.** The diamonds (tags) beside the front connector rows (F.81 .. F.95) were drawn
with gaps in their outline, in the window and in the SVG export.

**Cause.** Those pins are `inferred`, and an inferred line is drawn dashed: 6.8 units of line,
4.2 units of gap. The style rule (`SchematicStyle.Of`) gave a tag the same dashed line as a
wire. A diamond with 8-unit sides is only about 23 units round, so two or three gaps of 4.2
units cut whole pieces out of it. It had nothing to do with the step that cuts lines at circles
(that one never touches a path) and nothing to do with clipping or pixel snapping.

**Fix.** A tag's diamond is always drawn with a solid line. How sure the reading is still shows
in the diamond's colour, the same colour as the name beside it. The test
`StyleTests.EveryTagDiamond_IsWhole_AndSolid` checks every diamond on 2A50, the blocks demo and
the gate demo, in both symbol styles: four equal 45-degree edges, closed, drawn solid. It fails
on the old rule.

## B3 - TMS6010 had no structured behaviour (closed 2026-11-23)

**What failed.** `ChipBehaviourTests.EveryChip_HasABehaviour_ThatTheReaderAccepts("TMS6010")`.

**Cause.** No TMS6010 datasheet has been found (searched 2026-11-23: the TI 1975 Semiconductor
Memory Data Book lists only the TMS 6011, and a web search found nothing), and the rule was
"behaviour only from the chip's own datasheet".

**The owner's ruling (2026-11-23).** The TMS6010 is described from the TMS 6011 datasheet. Every
fact in `catalog/chips/TMS6010.json` now carries the mark "from the TMS 6011 sheet; the ND manual
calls the 6010 equivalent", with the 6011 pages (TI 1975 Semiconductor Memory Data Book, printed
152-157, PDF 153-158) and the ND manual statement (ND-13.003.01 printed page 59, PDF page 65:
"TMS6010 Universal asynchronous receiver/transmitter (TMS 6011, AY-5-1012, AY-5-1013)"). The file
has an `equivalence` section that records the ruling. The page range is the whole 6011 sheet;
which page holds each single fact has not been checked.

**How it was closed.** The behaviour is `"kind": "none"` with a reason, the same as the COM 2601:
the format has no serial shift engine (receiver sampling at 16 times the bit rate, transmitter
shifting start, data, parity and stop bits), and the 6011 sheet does not say which edge of TC
and RC shifts the data. The words the sheet gives are in `pins[].text`, `functions` and `state`.
A runnable UART model needs a format addition and that clock edge; it is a plan item
(`docs/PLAN.md`, section 2).

## B3a - chip behaviours fixed the same day

**Fixed on 2026-11-23** (were in this entry): 74181 (gate equations from the block diagram,
7-280, checked against Table 2 by `Alu74181_GateEquations_GiveTable2`), 74120 (Figures 2-5,
7-121/7-122: Y rests low and Y' high while stopped, setup times are to the rising clock edge),
8820 (STROBE low forces the output high, read from the transistor schematic on 3-22),
2107B, TMS4030 (address and CS latched at the rise of CE) and MK4096P (row at RAS, column and
CS at CAS, output latch), using two format additions: a memory address may name stored bits,
and an output enable may be an expression (`outputEnable.when`).

## B4 - card 3207: open points in the reading (opened 2026-11-28)

All 24 sheets of card 3207 (SCSI/floppy, ID 350007) are read into `docs/3207-readings/` and
written into `sheets/nd-100/3207-scsi-floppy.rsc` by `tools/card-readings.py sheet`. These
points are not settled; each one also has a note in its reading file.

- **R4 printed twice (settled 2026-11-28).** Ronny confirmed sheet 22's R4 (1 kohm, H6 pull-up)
  is right. The 220 ohm LED resistor printed "R4" on sheet 13 (grid F2) is stored as R47, the one
  free number among that sheet's R45-R50, with confidence inferred and the printed label in the note.
- **Socket 18A (settled 2026-11-28).** The photo shows the 350217 SCSI single/differential adapter
  (PCB 1887, print A2) plugged into it, moved towards SING or DIFF. It is stored as board
  connector `J.18A` (new connector kind J, FORMAT.md) with catalogue
  `nd100-3207-sing-diff-socket`. Still open: which pins the adapter joins in each position.
- **28C on sheet 21** is printed with input pin 3; read as 13 because sheet 23 uses every other
  gate of the 74F04 (proved by elimination, not by the drawing).
- **The 74F04 on sheet 24** is labelled "1662"; read as 16G2 (G and 6 look alike in the font).
- **The 74S08 on sheet 23** has no position code printed; stored as U74S08.
- **PROM and PAL contents are not read** (the drawings give only the part number): 009_00,
  058_00, 345_00, 357_00, 458_00, 459_00, 78200, 42500, 78300, 42801, 42200, 78100, 78400.
  A behaviour for these needs a dump of the real chips.
- **Port directions** of the sub-blocks are inferred from the catalogue roles of the chip pins
  inside each block; drivers outside a block are not counted, so a bus such as BD~00-23 shows
  as `output`. `directionConfidence` is `inferred` or `open` on every one.

## B5 - PageWindowTests leaves its working copies behind (fixed 2026-11-28)

`tests/RetroSchematic.Desktop.Tests/PageWindowTests.cs` saves a two-page copy of 2A50 in
`SetUp` and deletes it in `TearDown`. After a full test run both copies
(`pagetest-PageTabs_PageKeys_AndTheOriginalViewFollowing.rsc` and
`pagetest-TheOverview_ListsThePages_AndThePhotos_AndAPageButtonDrawsIt.rsc`) are still on disk,
so the delete does not happen or does not work. The cause is not found yet.

Until 2026-11-28 the copies were written into the test's `sheets` folder, where the card library
and the Bus use window read them as extra 2A50 cards. They are now written to the test's own work
folder (`pagetest/`), so they no longer reach the library. The left-behind files are still a
fault, and this entry stays open until the cause is found and fixed.

**Cause and fix, 2026-11-28.** The `[TearDown]` never ran: under `[AvaloniaTest]` (Avalonia.Headless.NUnit
11.3.6) a `[TearDown]` is not called, as `TestAppBuilder.cs` already notes. Measured: with the
old folder emptied, a run of the two tests left both copies behind. Each test now deletes its
copy in its own `finally` block; the same run then leaves the `pagetest/` folder empty.

## B7 - card 3207: chips with no datasheet found, and reading points the catalogue raised (opened 2026-11-28)

No catalogue file, because no datasheet was found for the exact part (a similar chip's facts are
never used). NCR5386 now has a file (2026-11-28): pins from NCR's own 5386 pinout, pin roles from
the pin-compatible 5385E data sheet.
- **HY5010_100** (delay line, 10 taps, 100 ns): probably the Hytek HY5010 family (10-tap TTL delay line, 14-pin DIP); a scanned HY5010 data sheet is listed at datasheetarchive.com (search "hy50"), but no copy with the pin table was reached, and no -100 variant is listed.
- **1N3246** (diode): no datasheet; the reading says "as read at 330 dpi", so the number may be misread.
- **2170576F** (hex switch, from the drawing notes): no datasheet, pin numbering unknown.

Checked on the drawings at full size, 2026-11-28; the readings were right in all of these:
- **Zener D1 (sheet 10):** the bar (cathode) is pin 1 on AVC, the triangle (anode) pin 2 on
  ground, so it holds AVC at 5.6 V.
- **Diodes D4 (sheet 19) and D10 (sheet 16):** both pass +5 V into their terminator rails (TERMS,
  DIFFPWR). The drawing numbers them from opposite ends: D4 pin 1 is the bar (cathode), D10 pin 1
  is the triangle (anode). Still open: a 1N3246 catalogue file cannot give one fixed pin rule
  for both, so its pins must be read per diode from the drawing.
- **RN1 / RN3 (4608X104_221/331, sheet 19):** the Bourns figure joins R2 to pin 1 and R1 to
  pin 8, so 330 ohm goes to ground (pin 1) and 220 ohm to TERMS (pin 8), as read.

## B8 - bus use stops quietly at 32 block levels (opened 2026-11-28)

**What happens.** The bus use report (`BusUse.Of`, used by the Bus use window and the MCP
server's bus use tool) follows each backplane signal down through the block instances. At a
depth of more than 32 levels it stops and returns what it has found so far, with no message.
A design that deep only happens when a block contains itself, directly or through others.

**Cause.** A sheet read from a file cannot have such a loop: `NetlistReader` refuses it
("Block X contains itself"). But the open sheet is passed in as it is in memory, and an edit
that makes a loop is not checked there before the report runs. The depth limit keeps the report
from running forever, but a report cut short looks like a complete one.

**What a fix needs.** The report must say that a card was cut short (in the note the window and
the MCP tool already show), or refuse the card with the loop named. `BusUse.Of` has no way to
pass a note back today, so its signature has to change; that is left to the owner.

**Partly closed, 2026-11-28.** `SheetEditor.AddInstance` now refuses an instance that makes a
loop through other blocks, not only a block put inside itself. The other edits that move
things into blocks (`MakeBlock`, moving parts into an instance) were not checked for this in
that review, so B8 stays open.

**Checked, 2026-11-28 (second Render review).** `MakeBlock` makes a new block that only the
new instance uses, `DissolveInstance` brings a block's inner instances up one level, and
`MoveIntoInstance` is the two of them in turn: none of these can make a loop that was not there
before. So no edit makes a loop now. B8 stays open all the same: a design more than 32 levels
deep with no loop at all is still cut short with no message.
## B9 - the whole-card view leaves out the top level's own chips (opened 2026-11-28)

**What happens.** The whole-card view (`CardPlane`) draws one frame per block that holds chips.
It never draws the top level itself, so chips placed directly at the top level are missing from
the plane. Card 2A50 has 62 chips at its top level and one block, so its whole-card view shows
only that one block. Card 3207 has no chips at its top level and is not affected.

**Cause.** `CardPlane.Areas` walks the block instances below the top level and returns
`BlockDefinition`s; the top level is a `Netlist`, not a block, so it has no place in that list,
in the block tick list of the window, or in the saved hidden-block names.

**What a fix needs.** A frame for the top level (its name, whether it can be folded, where it
sits in the tick list). That is a choice about how the view looks and is left to the owner.

## B10 - picking a chip on the whole-card plane describes it from the current block (fixed 2026-11-29)

**What happens.** On the whole-card plane, a click on a chip in another block picks
`part:REF`, but the Details text (`SheetSession.Describe`), search and tracing all look in the
block the session was on before the view was turned on (`SheetSession.Netlist`). A chip from
another block gets an empty or wrong description, and two blocks with a chip of the same
reference (14D on card 3207) cannot be told apart by the pick, since the drawing steps keep the
plain owner `part:14D` (only the pin and frame keys get the `BLOCK/` prefix).

**Cause.** The plane is built by copying each block's drawing; the owner names on its steps are
not given the block they came from, and the session's look-ups have no block to search in.

**What a fix needs.** Owner names on the plane that carry the block (for example
`part:BLOCK/REF`), and look-ups in `SheetSession` that read the block from the owner. It
changes the owner names the window and its tests use, so it is left to the owner.

**Fix, 2026-11-29.** Every name a block brings onto the plane now carries the block:
`CardPlane.AddShifted` gives each step's owner the block after its kind (`part:LO_SCSI/14D`,
`gate:LO_SCSI/14D/1`, `pin:LO_SCSI/14D.3`, `net:LO_SCSI/KEY` and so on, `CardPlane.Qualify`),
and every pin, chip frame and connector frame key is `BLOCK/key` (before, only a key already
taken got the block). In the session, `LevelOf` and `LevelOfName` (SheetSession.WholeCard.cs)
take the block off a name and give a read-only editor walked down to that block
(`CardPlane.PathTo`); `Describe`, `IsLit`, `PartInfoOf`, `SignalAt`, `SignalInfoOf`,
`BusMembers`, `Trace`, `TracedPins`, `TracedLevels`, `AreaOf` and the Details lists
(`SignalList.Of`) look the name up there. Off the plane nothing changes: the owners are as
before and the session's own editor is used. `SheetSession.WholeOf` now cuts a gate id at the
last slash, so `gate:LO_SCSI/14D/1` belongs to `part:LO_SCSI/14D`. The test
`CardPlaneTests.APickOnThePlane_CarriesItsBlock_AndIsDescribedFromThatBlock` picks both 14D
chips of card 3207 on the plane and checks each is described as on its own block's page, that
only its own gates light, and that a pin's signal and its trace carry the block. Not changed:
`Search` on the plane still looks in the block that was open (the search box is for one level).

## B11 - a gate's chip is read from its id, which the reader does not check (opened 2026-11-28)

**What happens.** A click on a gate picks `gate:ID`. `SheetSession.WholeOf` (Ctrl-click
groups, the edit tool, the window) and `SheetSession.PageOfOwner` (which page a gate is on)
take the chip from the id, the text before the last slash: `11D/1` is chip `11D`. A gate whose id
does not start with its chip and a slash (FORMAT.md only gives `11D/1` as an example) is
taken for a chip of that whole id, or of the wrong one, so the group pick and the page are
wrong. (Until 2026-11-29 the two also cut differently: `WholeOf` at the first slash,
`PageOfOwner` at the last. Both cut at the last now, since a gate on the whole-card plane is
`gate:BLOCK/PART/n`, B10.)

**Cause.** The gate's own `part` field is the truth, but the owner name carries only the id,
and `WholeOf` is static with no sheet to look the gate up in. `NetlistReader` accepts any id.
Every sheet in `sheets/` was checked on 2026-11-28: all gate ids are `PART/n`, so no card
shows the fault today.

**What a fix needs.** Either the reader refuses a gate id that is not `PART/n` (a format rule,
so FORMAT.md and the reader change, in the Model project), or the gate owner name carries the
part, or `WholeOf` looks the gate up in the sheet (its signature and its callers change). Left
to the owner.

## B12 - edits do not keep the switches section in step (opened 2026-11-28)

**What happens.** The sheet's `switches` section says which signal each lever of a switch block
sets, and the reader checks that a lever's two pins carry that signal. Three edits change pins
or names without looking at that section:
 - `SheetEditor.Disconnect` can take the signal off a lever's pins: on 2A50, taking every pin
   off SMN0 gives "Switch block 15E: lever 4 is said to set SMN0, but its pins 4 and 5 carry
   nothing and GND".
 - `SheetEditor.SetNet` renames a signal (wire paths, bus members and ports follow), but a lever
   that names it keeps the old name, so the same check fails.
 - `SheetEditor.RenamePart` of a switch block leaves the section on the old name; the reader then
   finds no such part and skips the entry, so the settings are quietly lost from the check.

The sheet is not saved in the first two cases (`Save` reads the text back and refuses it with
the reader's reason), so nothing wrong reaches a file, but the edit itself was allowed.

**Cause.** None of these edits read `Netlist.Switches`. The section is kept on the card and
names a part by its reference alone, while the same reference can be used in two blocks (14D on
card 3207), so an edit inside one block cannot tell which entry is its own.

**What a fix needs.** Either the edits refuse a change that breaks a lever's setting, or they
carry the setting along (rename the lever's signal, follow a renamed switch block). Which part
an entry means, when two blocks share the reference, is a format question for the owner.

## B13 - bus use leaves out the cards kept as .rsx (fixed 2026-11-29)

**What happens.** The bus use report (`BusUse.OfLibrary`, used by the Bus use window and the MCP
tools `bus_use` and `bus_use_report`) reads only the `.rsc` files of the sheets folder. A card
kept only as a zipped `.rsx` file is not in the report, and nothing says it was left out. The card
library (`CardLibrary.Scan`, the MCP tool `list_cards`) reads both kinds, so the two lists of
cards can differ.

**Cause.** `OfLibrary` asks the folder for `"*" + SheetFile.TextEnding` only.

**What a fix needs.** Read `.rsx` files too, and decide which file wins when a card is there as
both (the report keeps one file per sheet number today). The code is in the Model project, which
was not part of this review, so it is left to the owner.

**Fix, 2026-11-29.** `OfLibrary` reads every `.rsc` and `.rsx` file, picked the same way as
`CardLibrary.Scan` (a zip that cannot be read is named in the note, as any other file). A card is
still kept once, by its sheet number: the file with the shorter name wins, and on a tie the first
in name order, so `X.rsc` is used before `X.rsx`; the note says which. The test
`SharedHelperTests.BusUse_ReadsCardsKeptAsRsx_AndCountsACardInBothKindsOnce` builds a folder with
2A50 only as `.rsx` and 3207 as both, and checks both cards are reported, 3207 once, from its
`.rsc`.

## B14 - the Board window does not follow changes made in the main window (opened 2026-11-28)

**What happens.** The Board window (File > Board info...) builds its rows once, and again only
after a change made in the window itself. Turning edit mode on or off in the main window (Ctrl+E),
an Undo or Redo there, or an import of board info from the PCB catalogue leaves the Board window
as it was: its buttons stay off (or on) and its fields show the old values until the window is
closed and opened again. A Save board facts pressed then writes the old field values back.

**Cause.** `BoardWindow` listens to nothing: `SheetSession.DrawingChanged` is not hooked, and
switching edit mode raises no event at all (`SheetEditor.ReadOnly` is a plain property).

**What a fix needs.** The window hooks `DrawingChanged` (and unhooks it when closed) and builds
its rows again, and edit mode gets an event of its own. Building the rows again throws away what
was typed and not saved yet, so when to do it is left to the owner. Since this review the window is
at least closed when another sheet is opened, so it can no longer change a sheet not shown.

## B15 - formula texts name active-low pins without the slash (fixed 2026-11-29)

**What happens.** In the `functions` list of two chip files, a formula names an active-low pin by
its bare name, so the formula reader refuses it ("not a pin name of the chip"):

- `catalog/chips/74181.json`: `A=B = F0 AND F1 AND F2 AND F3` (F0..F3 are stored with
  `"inverted": true`, so a formula must write them `/F0`..`/F3`);
- `catalog/chips/74182.json`: `Cn+x = G0 OR (P0 AND Cn)`, and the same for `Cn+y` and `Cn+z`,
  and also `/G = NOT (G3 OR ...)` and `/P = NOT (P3 AND ...)` (G0..G3 and P0..P3 are all stored
  as active low).

**How it was found.** `ChipFormulaTests.TheCatalogue_PlainGatesAreAllRead_AndTheRestIsReadOrRefused`
read the pin names without the slash for active-low pins, so it refused every formula that used
one (25LS2521's `/EOUT` formula among them): the four on A=B and Cn+x/y/z were hidden, and
the /G and /P ones were refused for the wrong reason. With the names read the way the
product reads them (`ChipPin.KeyOf`) 252 formulas are read and 279 refused; the test checks both
numbers exactly.

**What a fix needs.** Each of the four texts rewritten with the slash names, and the logic checked
against the 74181 and 74182 data sheets at the same time: with active-low inputs the plain AND/OR
in the text may be the wrong polarity, so only adding the slash is not enough. Then the test's
two numbers are measured again and set.

**Fix, 2026-11-29.** Checked against the TI pages the chip files already cite (The TTL Data Book,
2nd ed. 1976, bitsavers `07.pdf`). A formula names pin levels (`/X` is the pin as it is on the
wire, as in the 25LS2521 `/EOUT` formula), so:
- **74181 A=B** (block diagram, 7-280, PDF page 279): pin 14 is a 4-input AND of the four F
  output pins (9, 10, 11, 13). The text is now `A=B = /F0 AND /F1 AND /F2 AND /F3`: the same
  gate, only the pin names change.
- **74182** (7-282, PDF page 281): the inputs G0'..G3' and P0'..P3' are active low, Cn and
  Cn+x/y/z active high, G' and P' active low. The data sheet's equations use the true-sense G and
  P (G0 = NOT G0'), so each G and P in the text is now `NOT /Gn` or `NOT /Pn`, for example
  `Cn+x = NOT /G0 OR (NOT /P0 AND Cn)`, and
  `/P = NOT (NOT /P3 AND NOT /P2 AND NOT /P1 AND NOT /P0)`. Checked against the function tables
  on the same page: G' is low when G3' is low, or P3' and G2' are low, and so on; P' is low only
  when P0'..P3' are all low.
`ChipFormulaTests` now counts 258 formulas read and 273 refused (was 252 and 279): the six
texts above are read now, and nothing else changed.

## B16 - a kept wire's side branch is not taken along when its chip moves (opened 2026-11-29, fixed 2026-11-29)

**What happens.** A wire path kept by hand (`layout.wires`) follows a moved chip, connector box
or block box: each branch end on a moved pin goes to the pin's new place and the end pieces
stretch (`WireStretch.Follow`). A later branch of the same signal that joins the wire on one of
those changed end pieces is not moved with it. When the piece it joined has gone, the layout
does not keep the path ("branch N does not end on the wire before it") and the signal is routed
afresh, as before this change. The stored path stays in the file.

**What a fix needs.** After stretching a branch, find each later branch whose joining end lay on
the old pieces and is not on the new ones, and take that end along the way
`WireStretch.MovePiece` already does for a slid piece. Which point of the new piece it should
join (same distance from the pin, or same place on the sheet) is not decided.

**Fixed (owner's choice 2026-11-29).** The joining point slides with the piece it sat on: by the end piece's move across itself (a level piece up or down, an upright one left or right), or by the whole step for a branch moved whole. The side branch keeps its own bends (only its end piece stretches), and a branch joining that side branch is taken along in turn (`WireStretch.Follow`, test `HandMoveTests.Follow_TakesASideBranchAlong_WhenItJoinedTheStretchedEndPiece`).

## B17 - a block's place on the plane was read as drawing units, not mm; a layout section was dropped with block places in it (fixed 2026-11-29)

**What happened.** `layout.blocks` is written in mm (FORMAT.md, the MCP tool `set_block_offset`
says "mm"), but `CardPlane.Place` put the frame at that number in drawing units: a block placed
at 600 mm stood at 100 mm. The test `AStoredPlace_PutsTheFrameThere...` checked the frame at
600 drawing units, so it passed on the wrong rule. Separately, deleting the last fixed wire path
(`RemoveWirePath`) or the last bus (`DeleteBus`) on the top level removed the whole layout
section when it had no wires and no buses left, so the block places in it were lost.

**Fix.** The plane multiplies the stored place by `SheetLayout.UnitsPerMm` (6), and the test now
expects 600 mm at 3600 drawing units. Both deletes now drop the section only when nothing at all
is left in it (wires, buses, block places, label places: `SheetEditor.TidyLayout`).

## B18 - a split page draws a bus on the card page's stored path, which may not fit (opened 2026-11-29, fixed 2026-11-29)

**What happens.** A bus in `layout.buses` has one stored path for its card page. In split mode
each drawn page holds only part of the card page, laid out afresh, so the stored path can run
through a chip or a label there. The layout then routes the bus afresh between the path's two
ends, and when that also fails the bus is not drawn on that page and its member pins keep their
labels (the drawing's `BusProblems` says so). Measured on 2A50 split at 16: BD_1 is not drawn
on page 1.1 (the path runs through something at (1680, 408)) nor on page 1.3 (the path is off the
grid there); on page 1.2 it is routed afresh. The test
`PageOpenItemsTests.ABus_IsDrawnOnlyOnAPageWithAMemberOnIt` accepts a bus that is not drawn
only when `BusProblems` names it.

**What a fix needs.** A bus path for each drawn page, or a fresh route of a split page's buses
from where its members' pins are on that page (not from the card page's two path ends). Which of
the two is wanted is the owner's call.

**Fixed (owner's choice 2026-11-29: route again).** On a part of a split card page the stored path is never used. The bus is routed afresh between free points beside two of its member pins of chips drawn on that page (the pair farthest apart that gives a free path), and the members join it there. With fewer than two such pins no long line is drawn; connector pins still gather beside their box, and `BusProblems` says so. Measured on 2A50 split at 16: BD_1 is now drawn on page 1.1; on page 1.3 it has one chip pin only, so it has no line there (test `PageOpenItemsTests.OnASplitPage_ABus_IsRoutedAgainToFitThatPage`).

## B19 - the 7474's Q output was not high while preset and clear both act (fixed 2026-11-29)

**What happened.** In `catalog/chips/7474.json` the behaviour said `1Q = FF1` and
`/1Q = NOT FF1 OR (1PR' AND 1CLR')`. The function table (TI The TTL Data Book, 2nd ed. 1976,
page 5-22, PDF page 22 of `05.pdf`) gives Q = H and Q-bar = H while PRESET and CLEAR are both
low. With both acting the stored bit is not known (the file says neither wins), so the old Q
formula gave "not known" where the datasheet says high. Found by the new step model
(`ChipStepper`) checked against that table.

**Fix.** `1Q = FF1 OR (1PR' AND 1CLR')`, the same for 2Q. The truth-table record
`tests/RetroSchematic.Tests/Data/pin-rename-truth.json` (kept from the pin rename) has these
two entries changed to the new formulas' tables, `7474|out0|1Q` and `7474|out2|2Q`, and nothing
else.

## B20 - a part serving a switch block was drawn far from it; four 2A50 layout counts re-measured (fixed 2026-11-29)

**What happened.** A passive part with no place of its own is drawn under the part it serves
(`SheetLayout.PlaceNearChips`), but only a chip could be that part. The pull-ups R-15E-1..4 on
2A50 serve the switch block 15E, which is itself a passive part, so they went to the bottom of
the sheet, far from it.

**Fix.** Passive parts are placed in two rounds; a part serving a passive part is placed in the
second, under that part. `PassivePartTests.APullUpServingASwitchBlock_IsDrawnUnderTheBlock`
fails without the change. On 2A50 the freed room changes the routing, and four measured numbers
were set again, each with this entry named at the assert: wire pieces 850 -> 876 and name labels 351 -> 342
(`LayoutCleanTests`), off-page markers in split mode 162 -> 159 (`PageTests`), junction dots
25 -> 28 (`StyleTests`), signals drawn with wires 66 -> 69 (`SavedLayoutTests`: SMN3, IDENT2 and
IDENT3 now get wires; the lists before and after were compared).

## B21 - the step model does not run one-shots or memory arrays (fixed 2026-11-29)

**What happens.** `ChipStepper` (Model) runs flip-flops, latches and counters from the chip
files' behaviour data. A chip with a one-shot (74121, 74123, 74221) or a memory array (RAMs,
PROMs) is refused with `NotSupportedException` naming this entry
(`ChipHowItWorksTests.TheStepper_RefusesAOneShot`).

**What a fix needs.** A one-shot needs time (its pulse width comes from a resistor and a
capacitor, in the datasheet's words in `pulseWidth`), so it belongs in the timed logic
simulator of PLAN.md section 9. A memory needs the array's words held and the address and write
rules of `memory` run.

**Fix.** The timed simulator `Model/Sim/LogicSim.cs` (PLAN.md section 9) runs both. A one-shot
takes its width from the new `pulseFormula` of its chip file (FORMAT.md, Behaviour) and the
sheet's own resistor and capacitor on the timing pins: 74221 `tw = 0.6931 Cext Rext`, 74123
`tw = 0.28 Cext (Rext + 700 ohm)` above 1000 pF and without the protection diode. With R or C
missing, a value with no unit, or a capacitor outside the formula's range, the pulse is X and
the reason is named (`LogicSimTests.A74221_WithNoCapacitor_GivesAnUnknownPulse_AndSaysWhy`). A
memory runs its address, enable and output rules, and its data outputs are X while they drive,
because no contents are known (`AMemoryChip_DrivesXWhileEnabled_AndZWhileNot`). `ChipStepper`
still refuses both on purpose: it is the level-only model of the "How it works" card, and its
message now points at `LogicSim`.

## B22 - pins the datasheet draws with a bar were stored without `inverted` (fixed 2026-11-29)

**What happened.** While pin text was filled from the cited datasheets, eleven chip files were
found with a pin the datasheet draws with a bar (active low) stored as a plain name, so the
viewer showed it as active high. The pin numbers and roles were right; only the bar was missing.
The 2026-11-23 rename (FORMAT.md, Pins) changed only names that had a ' in them, so a pin that
never had one was not touched.

| File | Pins | Datasheet page that draws the bar |
|------|------|-----------------------------------|
| 74138 | G2A, G2B | SN74LS138 (SDLS014), pin diagram and function table, pages 1-2 |
| 74139 | 1G, 2G | SN74LS139A (SDLS013A), page 1 |
| 74373, 74374 | OC | SN74LS373 (SDLS165B), pin diagram page 1, function tables page 3 |
| 74273 | CLR | SN74LS273 (SDLS090), page 1 |
| 74240, 74244 | 1G, 2G | SN74S240 (SDLS144D), logic diagram page 1, pin table page 3 |
| 74123 | 1CLR, 2CLR | SN74123 (SDLS043), page 1 |
| 74125 | 1G, 2G, 3G, 4G | SN74LS125A (SDLS044A), page 1 |
| 74245 | OE | SN74LS245 (SDLS146B), page 1 |
| 74LS642_1 | G | SN74LS642 (SDLS189), page 1 |

**Fix.** Each pin now has `"inverted": true`, and the files write it `/NAME` in formulas,
`behaviour` and `timing` (FORMAT.md). `ChipPinNameTests.EveryFormula_KeepsItsTruthTable` still
passes. Its record (`tests/RetroSchematic.Tests/Data/pin-rename-truth.json`) hashes the names
with the truth table, so the two 74123 trigger expressions (`74123|clock0`, `74123|clock1`, whose
only change is 1CLR -> /1CLR and 2CLR -> /2CLR) got their new hashes written in; the expressions
are otherwise the same text. No test count changed.

**Second pass (2026-11-29).** Eleven more pins in five files, each now `inverted` and written
`/NAME` in formulas, `behaviour`, `timing` and `rules`:

| File | Pins | Datasheet page that draws the bar |
|------|------|-----------------------------------|
| 74461 | OE, CI, CO | MMI LSI Databook 1985, SN74LS461 logic symbol and function table, page 6-4 |
| 74469 | OE, LD, UD, CBI, CBO | same book, SN74LS469 logic symbol and function table, page 6-8 |
| 8097, 8098 | G1, G2 | National TTL Databook 1976, DM8097/8098 connection diagrams and truth tables, page 3-7 |
| 8160 | STROBE | same book, DM8160 connection diagram and truth table, page 3-17 |

The 8097/8098 `enabledBy` names were changed to `/G1`, `/G2` too. Only the 8160 has an entry in
`pin-rename-truth.json`; `8160|out0|Y` got its new hash (the expression changed only STROBE ->
/STROBE). 25LS2521, 75150, 75154 and 7413 were checked against their pin diagrams and are right.

**Still open.** Only the files whose datasheet was read for pin text were checked. The other
chip files may have the same fault; check each when its datasheet is read. On the 74123 page 1
scan there is a line over 1B (pin 2) but not over 2B or 2A; it is not clear enough to act on,
so 1A and 1B were left as they were.

**Third pass, fixed (2026-11-29).** Reading the datasheets of the chip files no card uses for pin
text, these pins were seen drawn with a bar but stored without `inverted`. Each page was read again
(as an image) before the change, and each pin is now `inverted` and written `/NAME` in `enabledBy`,
`functions` formulas, `behaviour` (formulas, clock and enable pins), `timing` and `timingLimits`;
prose was left as it was. A name written with the old prime (`E1'`) became `/E1'`, as on the 74461.
The truth table of every formula is unchanged; `pin-rename-truth.json` holds the new hashes (the
names are part of the hash), 31 entries, six of them under a new key because the output itself was
renamed (`2107B|out0|/DOUT`, `TMS4030|out0|/DOUT`, `3101|out0..3|/O1../O4`). TMS4030 keeps the
file's name DOUT for the pin the page calls DO. In MK4096P the limit reference "RAS/CAS falling"
became "/RAS or /CAS falling".

| File | Pins | Datasheet page that draws the bar |
|------|------|-----------------------------------|
| 2107B | CS, DOUT, WE | Intel 1976 Data Catalog, pin configuration and pin names, page 2-58 |
| TMS4030 | CS, DO (file: DOUT) | TI bulletin DL-S 7512240, pin diagram, page 41 |
| 3101 | CS, WE, O1-O4 | Intel 1976 Data Catalog, pin configuration and pin names, page 2-87 |
| MK4096P | WRITE, RAS, CAS, CS | Mostek 1978 Memory Data Book, pin connections, page 91 |
| TMS6010 | DRR, TBRL | TI 1975 Memory Data Book, TMS 6011 pin diagram, page 152 |
| 8553 | READ, WRITE, ENABLE | National 1976 TTL Databook, DM8553 connection diagram, page 3-70 |
| MC4007 | E1, E2 (ENABLE) | Motorola 1971 TTL Data Book, MC4007 logic diagram, page 229 |

**Fourth pass, fixed (2026-11-29).** The DM8214 connection diagram (National 1976 TTL Databook
page 3-28, read as an image) draws ENABLE G1 (pin 1) and G2 (pin 15) with a bar. Both are now
`inverted` and written `/G1`, `/G2` in `enabledBy`, the `functions` formulas, `behaviour` and
`timing`. No `pin-rename-truth.json` entry changed: the 8214 output formulas do not name G1 or G2
(the enable is a separate field). TMS4030 pin 7 was renamed DOUT -> DO, as the pin diagram on
page 41 names it (drawn with a bar), so it is written `/DO` everywhere; the record key
`TMS4030|out0|/DOUT` became `TMS4030|out0|/DO` with the same hash.

**Still open (seen 2026-11-29).** The same TMS4030 pin diagram names pin 6 DI; the file says DIN.
Not renamed, because it was not asked for; it is the same kind of rename (no bar).

**Fourth pass, open (2026-12-07).** The owner found the 74157 STROBE shown without its bar while
settling card 1002. TI draws many active-low pins with a **bubble** and a plain name (no bar over
the letters); those were never given `inverted`. The owner decided (2026-12-07) that a bubble
counts as a bar, for inputs AND outputs. Fixed so far, each page read as an image:

| File | Pins | Datasheet page that draws the bubble |
|------|------|--------------------------------------|
| 74157, 74LS157, 74S157 | STROBE (pin 15) | TI 1976 TTL Data Book, page 7-181 |
| 74153, 74LS153 | 1G, 2G (timing `*G` became `/*G`) | same book, page 7-165 |
| 74150, 74151 | STROBE (pins 9, 7) | same book, page 7-157 |
| 74148 | 0-7, EI, A0-A2, GS, EO (every pin but the supplies) | same book, page 7-151 |
| 74154 | G1, G2, outputs 0-15 | same book, page 7-171 |
| 74155 | 1G, 2G, 2C, outputs 1Y0-1Y3 and 2Y0-2Y3 | same book, page 7-175 |
| 74161, 74163 | CLEAR, LOAD | same book, page 7-190 |
| 74164 | CLEAR | same book, page 7-206 |
| 74166 | CLEAR | same book, page 7-217 |
| 74170 | GW, GR | same book, page 7-237 |
| 74173 | G1, G2, M, N (CLEAR has no bubble: it clears on high) | same book, page 7-249 |
| 74174, 74175, 74LS175, 74S175 | CLEAR (function table: low clears) | same book, page 7-253 |

`pin-rename-truth.json` holds 17 new hashes (the names are part of the hash; the five 74148
outputs are under new keys `/A2`, `/A1`, `/A0`, `/GS`, `/EO`). The truth tables are unchanged:
the TI function-table tests for 74153 and 74157 pass with the new names. Three card 1050 drawing
counts moved because "/STROBE" is one letter longer than "STROBE", which widens the 74S157 box;
a 6-letter name brought the old counts back (measured), so the new counts are written in with
that reason.

A slip in the first commit of this pass: the rename also turned the 74148 `functions` outputs "6"
and "7" (pin NUMBERS) into "/6" and "/7", because that chip has pins NAMED 0 to 7. Put right, and
`ChipPinNameTests.EveryFunctionOutput_IsPinNumbersOfOutputPins` now checks that every function
output is pin numbers of output (or analog) pins; it failed on the slip and passes now.

Fifth pass (2026-12-07): the 28 files left with a pin marked `active: low` and no bar, each
checked against its datasheet picture.

| Files | Barred now | Datasheet picture |
|---|---|---|
| 7470, 7472 | CLR, PR | TI 1976 TTL Data Book pages 5-21, 5-22 (bubbles) |
| 7473 | 1CLR, 2CLR | page 5-22 |
| 7474, 74LS74, 74S74 | 1PR, 1CLR, 2PR, 2CLR | page 5-22 |
| 7476 | 1PR, 1CLR, 2PR, 2CLR | page 5-23 |
| 74LS112, 74S112 | 1PR, 1CLR, 2PR, 2CLR | page 5-34 |
| 74S114 | CLR, 1PR, 2PR | page 5-34 |
| 74F74, 74F112 | the PRE and CLR pins | TI sn74f74, sn74f112 page 1 (names drawn with a bar) |
| 74F161 | CLEAR, LOAD | TI sn74f161a page 1 |
| 74107 | 1CLR, 2CLR | TI sn54107 page 1 |
| 74629 | 1EN, 2EN | TI sn74ls629 page 6 ("EN" written with a bar) |
| 7497 | ENABLE INPUT, STROBE | TI 1976 TTL Data Book page 7-102 |
| 7489 | ME, WE | National 1976 TTL Databook page 2-28 |
| 8599 | ME, WE | same book, page 3-127 |
| 8093 | C1-C4 | same book, page 3-5 |
| 8123 | G | same book, page 3-13 |
| 8551 | M, N | same book, page 3-62 |

Checked and left without a bar, because the datasheet draws none: 7496 CLEAR (page 7-95);
8831, 8833 and 8835, whose pins are named DISABLE (high turns the outputs off; National
Interface book pages 3-37 and 3-42); TMS6010 ROD and SFD (TI memory book page 152, where DRR
and TBRL are barred and already were in the file). A catalogue check that fails on every
active-low pin without a bar would have to name these as datasheet exceptions.

74165 SHIFT/LOAD (pin 1, page 7-212: low loads, high shifts) and TMS4030 R/W (pin 12, TI sheet
page 42: high reads, low writes) have a bar over only the end of the name. The owner chose
(2026-12-07) to bar only that end: the new pin field `barOver` (catalog/chips/FORMAT.md) holds
it, formulas keep the plain name, and the viewer shows SHIFT//LOAD, SHIFT/~LOAD or SHIFT/LOAD
with a small 0. `ChipPinNameTests` checks both.

The rename wrote `/NAME` wherever a pin is referenced (formulas, next-state formulas, async
conditions, timing from/to, timing limits, output enables); `pin-rename-truth.json` holds 38
new hashes, names only. The card 2A50 split-page marker count went from 162 to 161 because the
wider 7474 names change the split.

Bubbled pins not marked active (2026-12-07), barred from the pictures above: 7489 and 8599
sense outputs S1-S4 (National pages 2-28, 3-127), 7497 UNITY/CASCADE, Z and ENABLE OUTPUT (TI
page 7-102), 8551 G1 and G2 (National page 3-62). Ten record keys moved to the new output names
(/S1 ... /Z, /ENABLE OUTPUT) with their hashes unchanged; five hashes renewed (7497 Y, 8551
FF1-FF4), names only.

Second bubble pass (2026-12-08): 74138 and 74LS138 outputs Y0-Y7 (TI SDLS014 page 2, each a
NAND with a bubble), 74139 and 74LS139 outputs 1Y0-2Y3 (TI SDLS013 page 2), 74123 and 74LS123
inputs 1A, 2A (TI SDLS043 page 3, an inverter with a bubble at A). The 74154 outputs were already
barred. Two 74123 hashes renewed, names only. Third pass (2026-12-08): MC4007 outputs Q0-Q3 of
both decoders (Motorola 1971 TTL book PDF page 229), 7442 outputs 0-9 (TI 1976 book 7-16), 7445
outputs 0-9 (7-20), 74150 and 74151 output W (7-158, a NOR with a bubble); record keys moved to
the new names, hashes unchanged. Checked and left without a bar: 8820 STROBE (National 3-22 draws
no bubble and no bar), AM9517 DACK (level set by a register), and the active-high pins the name
search found (CLEAR on 74173, 74193, 74393, 7494, 7497, 8551, 8553; 74100 G; 7425 G; resets).

Still open: the rest of the catalogue's bubbled pins that are not marked active. A search of the
pin texts for "active low" or "goes low" still lists 74155 1C, 74161/74163/74F161 ENABLE T,
74181 M, 74245/74LS245/74LS642 DIR, 7495/74L95/74LS95B MODE, 75109, 8820 STROBE1-2, AM9517 DACK2,
FD1797 LATE, MC4007 Q outputs and TMS6010 WLS1-2. Most of these are text matches only (74155 1C
is not inverted, ENABLE T and M are active high); each needs its datasheet picture. Files whose
text says nothing are not looked at yet.

**Owner's decision, 2026-12-08.** A circle that is only part of the gate symbol is not a bar: the
outputs of plain gates (7400, 7402, 7404 and the rest), of the line drivers and receivers (75107,
75150, 75361, MC8T26A, AM29864, 75176) and the 74170 data outputs keep their plain names. A bar marks
only a pin that does its job when low.

## B23 - most chip timing entries name pins in loose words, so the simulator uses a unit delay (opened 2026-11-29, card chips fixed and checked against the datasheets 2026-11-29, rest open)

**What happened.** The simulator takes an output's delay from the chip file's `timing` entries.
On 2026-11-29, 555 of the 904 entries (110 files) named pins in words that are not pins (`any Q`,
`Data`, `Q'`, `QA..QD`, `0 thru 7`, ...), and 80 more (32 files) used `any -> Y`, which the old code matched
to every output of a chip with no pin Y. For those the simulator used a 1 ns unit delay.

**Fix so far (2026-11-29).** FORMAT.md ("Naming the pins of a timing entry") now defines an exact
form: pin names, `#N` pin numbers, comma lists, and `*` for a section number (`*A, *B` -> `*Y`).
`TimingPins` reads it and LogicSim uses only entries that resolve. Every entry of every chip file
used on a card sheet (2A50, 3207, demo: 71 files) is rewritten in it, and
`ChipTimingTests.EveryTimingEntry_OfEveryChipOnACardSheet_NamesExactPins` checks it. Across the
whole catalogue 783 of 948 entries are exact (the count grew where one entry had to become one per
pin group, as on the 74240: G1 enables only the 1Y outputs). On 2A50 the old rule left 78 of the
154 chip outputs with no usable entry; after the change one output still takes the unit delay in
the ICW write test: the end of the 74221 pulse (17D 1Q), which no datasheet figure times (the
width is the delay).

How each word became pins: the datasheet's FROM/TO heading read against the file's own pin list
(which came from the same datasheet). The switching tables were read again on the page for the
74153 (TI 1976 page 7-167) and the 7497 (pages 7-102 to 7-105: "Rate" and "Any Rate Input" are
inputs A..F). The others were mapped from the file's own words where the pin list allows only one
reading (`CLOCK -> any Q` on a 74174 is CLOCK -> 1Q..6Q); `any -> Y` on identical gates became
`*A, *B, ... -> *Y`, the meaning FORMAT.md gave `any`/`Y` before. Memories and processors whose
entry named one output as an example (2764 `/CE -> O0`, Z80 `PHI -> A0`, FD1797 `/RE -> DAL0`)
now name every output of that bus, as the figure's own name says (tCE, tD(AD), tDACC).

**The 165 loose entries of the files no card uses (2026-11-29).** Each switching table was read
again as a page image (the page in the file's `sources`) and 158 entries were written in exact
pins; no figure changed. Where the words cover pin groups one field cannot, the entry was split
with the same figures: 74155 "A, B, 2C, 1G or 2G -> Y" is A, B -> all eight Y, 1G -> 1Y0..1Y3,
2C, 2G -> 2Y0..2Y3; 8831 data paths per channel (IN_A* -> OUT_A*, IN_B* -> OUT_B*) and MODE1,
MODE2 -> OUT_A1, OUT_B1 (the mode text: inversion is on the A1 and B1 outputs), disables A_DIS* ->
OUT_A*, B_DIS* -> OUT_B*; 8833 and 8835 driver and receiver paths one per letter (INA -> BUSA ...).
The others: 74148 "0 thru 7" -> 0..7; 74181 "any A or B" -> all eight /A, /B inputs, "Ai or Bi ->
Fi" -> `/A*, /B*` -> `/F*`, Cn -> /F0../F3; 7483 `A*, B*` -> `S*` and all A, B -> C4; 7485 "any A
or B data input" -> A0..A3, B0..B3; 7450 gate inputs `*A, *B, *C, *D` -> `*Y`; 74S200 address ->
A..H, ME' -> /ME1, /ME2, /ME3; 75107, 75108 `*A, *B` and `*G, S` -> `*Y`; 75109 `*A, *B` and
`*C, D` -> `*Y, *Z`; 75322, 75361 `*A, E` -> `*Y`; 75450 `*A, G` -> `*Y` and `*C`; 8123 `A*, B*`
-> `Y*`, S and G -> Y1..Y4; 8214 `*C0..*C3` -> `Y*`, A, B -> Y1, Y2, `G*` -> `Y*`; 8553 CLEAR ->
IO1..IO8; 8820 `IN-*, IN+*` -> `OUT*`; MC4007 `X*`, `Y*`, `/E*` -> `Q0_*`..`Q3_*`; MCT2 and TIL113
IF (the input diode current) -> from ANODE, CATHODE; TMS6010 ROD -> RO1..RO8; 2107B tCF from CE
(the edge is in `edge`).

**Still loose: 7 entries.** Their page does not name the pins, and nothing was guessed. Until
2026-12-25 no card used these chips. On that day the chips of 120 cards were placed from their
checked boxes, which put the 7450 on 15 positions (cards 1005, 1019, 1020, 1022, 1028, 1030, 1033,
1046, 1054, 1058 and more) and the 8553 on 4 (card 1081 at 1C, 5C, 9C; card 1118 at 19A). The
simulator gives these paths its 1 ns unit delay, so a simulation of those cards is not exact in
time there. `ChipTimingTests.EveryTimingEntry_OfEveryChipOnACardSheet_NamesExactPins` names the
two entries (`OpenInB23`) and fails on any other loose entry. The same run showed two files whose
entries had lost their active-low bar when the bars were added to the pin names (74155: /2C, /2G,
/1Y0../2Y3; 74154: /G1, /G2); those are put right, no figure changed.
- 7450 "7460 expander input -> 1Y" (2): the input is on another chip, not a pin of this one.
- 7494 "preset (PEn with Pn) -> QD" (1): page 7-88 says only "output from preset"; which preset
  pins (PE1, PE2, P1D, P2D) is not on the page.
- 8553 "/ENABLE/READ -> IO" (4): the enable and disable rows on page 3-71 have no FROM column.

**Was not checked, now checked: 74LS95B, 74LS461, 74LS469 (and the plain 74461, 74469).** The
books were fetched from a bitsavers mirror on 2026-11-29 and read as page images: TI 1981 TTL book
pages 7-89 and 7-93 (74LS95B: pins, function table, recommended conditions, electrical and switching
figures) and MMI LSI Databook 1985 pages 6-4 to 6-6 and 6-8 to 6-10 (pins, function tables, logic
diagram, operating, electrical and switching figures, military figures in the notes). Every value in
the files matches the pages; nothing was changed.

**Checked against the datasheets (2026-11-29).** The switching table of every one of the 71 chip
files used on a card was read again as page images, except three (below): 68 checked, 57 right as
they stood, 11 with entries that were wrong or missing (19 entries changed, 29 added). No printed
figure (min, typ, max) was wrong; the errors were pins, edges and missing paths:

- FD1797_02 (FD179X-02 data sheet May 1980, pages 19-20): TDRR and TIRR from /RE and from /WE
  (4 entries) were PLH; the waveforms show DRQ and INTRQ going low on reset, now PHL.
- Z80A_CPU (product spec Mar 1978, page 9): tF(AD) was from /BUSRQ, the table gives it from the
  clock: now PHI. tD(AD) 110 and tD(D) 150 had only PHL; the figure is for the output delay, PLH added.
- Z80A_CTC (product spec Feb 1980, page 10, Z-80A column): TdC(DO) 200 and TdIO(DOI) 160 had only
  PHL; PLH added.
- AM29864 (AMD 1985 data book page 8-62): only R -> T and /OET1 had entries. Added T* -> R* (PLH
  4.0/5.2, PHL 4.9/5.9) and the enable and disable times of /OET2, /OER1, /OER2 ("/OET to T or /OER
  to R": 6.5/12, 9.5/12, 3.5/8.0, 3.5/8.0).
- 75176 (SLLS101I page 6): B is a driver output and a receiver input too: the 7 driver entries'
  `to` "A" -> "A, B", the 2 receiver entries' `from` "A" -> "A, B"; tt(OD) fall 20/30 added
  (one transition time for both edges).
- AM9517_4PC (Am9517A data sheet pages 10-11, -4 column): TAFAB, TFAAB to A0..A7 (was A0);
  TAFDB, TFADB to DB0..DB7 (was DB0); TAK to DACK0..DACK3 with PHL 220 added (DACK polarity is
  set by software); TASM PLH and PHL 190 to A0..A7 (was PHL to A0); TDQ1 HREQ PHL 120 added; TAD
  from A0..A3, /CS to DB0..DB7 (was A0 -> DB0).
- TBP18S030 (TI 1981 bipolar book page 2-11): ta(A) from A0..A4 to Q0..Q7 (was A0 -> Q0).
- TBP24S41 (same book page 2-24): ta(A) from A0..A9 to Q0..Q3 (was A0 -> Q0); /G2 -> Q0..Q3
  access ta(S) 20/30 and tPXZ 20/30 added.
- 2764_2 (Intel 1983 memory handbook pages 4-20, 4-21): tACC from A0..A12 to O0..O7 (was A0 -> O0);
  /CE -> O0..O7 PXZ tDF 0/60 added (note 4: from OE or CE, whichever is first).
- TMM2063P_10 (Toshiba 1987 page B-37): tACC from A0..A12 to IO1..IO8, tCO2 to IO1..IO8 (was one
  pin); CS2 tCLZ (PZX min 10) and tCHZ (PXZ max 40) added ("CS1 or CS2").
- COM2601 (SMC 1982 data book printed page 95): had no timing; RDE -> RD1..RD8 PZX 180/250 and PXZ
  100/250 added.

`ChipTimingTests.DatasheetFix_IsInTheChipFile` checks five of these (each case fails on the old file).


Found while checking, not changed:
- 74125.json, 7411.json, 74138.json, 74139.json were plain "74" files that held LS (or LS...A)
  figures. Fixed 2026-11-29: 74125.json now holds the SN74125 figures (SDLS044A page 5: tPLH
  8/13, tPHL 12/18, tPZH 11/17, tPZL 16/25 at CL 50 pF, tPHZ 5/8, tPLZ 7/12 at CL 5 pF, RL 400 ohm;
  IOL 16 mA, IOH -5.2 mA). TI makes no plain SN7411, SN74138 or SN74139 (1976 book page 5-9 lists
  only H11, LS11, S11; page 7-134 only LS138/S138 and LS139/S139), so those three files hold no
  timing and no output currents, and the simulator names the unit delay. The LS figures went to
  74LS11.json (SDLS131 page 3) and 74LS138.json (SDLS014 page 4), both read again on the page;
  74LS125.json and 74LS139.json already had them. Tests in `ChipFamilyFileTests`. Other plain
  files with the same fault are B27 (fixed).
- 74260.json holds the SN74F260's 25 C column; the full-range column (tPLH 1.2/6.5, tPHL 1/4.5) is
  not in the file.
- MC14536BCP has a switching table (page 4, clock to Q1, Q16, reset to Qn at VDD 5/10/15 V); it
  names pins the file does not have and the card's VDD is not known, so no entry was added.
- 74S files give a second row at CL 50 pF with typical only; the simulator takes the larger
  typical of the two (the 50 pF row).

## B26 - 74LS51 is read with the 7451's pins, and the 74LS51 has other pins (fixed 2026-11-29)

**Fixed (2026-11-29).** `catalog/chips/74LS51.json` made from the TI 1976 TTL Data Book: pins
from page 5-16 ('L51/'LS51, J and N package): 1A 1, 2A 2, 2B 3, 2C 4, 2D 5, 2Y 6, GND 7, 1Y 8, 1D 9,
1E 10, 1F 11, 1B 12, 1C 13, VCC 14; 1Y = NOT(1A 1B 1C + 1D 1E 1F), 2Y = NOT(2A 2B + 2C 2D). Timing
page 6-31 ('LS51): tPLH 12/20, tPHL 12.5/20 ns typ/max at CL 15 pF, RL 2 kohm; IOL 8 mA, IOH
-400 uA page 6-30. Gate 2 sits on pins 2-6 on both parts; gate 1 does not.

**The one card that uses it: 3207, 23H** (page 10, block with 16H/21D/27D). The sheet used pins
2, 3, 4, 5, 6 only - gate 2, the same on the 7451 and the 74LS51, so the chip type stands. The
drawing (ND-350007-A1 PDF page 10, 23H left of the FD1797, about x 285-360 pt, y 338-396 pt from
the top left, read at 1200 dpi) shows: 2MHZ~ on pin 2, 16H pin 2 (EN5CLK inverted) on pin 3,
**1MHZ~ on pin 4, EN5CLK on pin 5** (the EN5CLK line runs straight to pin 5; the 1MHZ~ line
turns up and crosses it without a dot into pin 4), FCLK on pin 6. The sheet had 4 and 5 the
other way round; fixed in `sheets/nd-100/3207-scsi-floppy.rsc` and in `docs/3207-readings/p10.txt` (the reading the sheet is written from; the sheet must match it, so the pins carry no note). The logic
is the same (the two inputs of one AND), only the pin numbers changed.

Tests: `ChipFamilyFileTests.A74LS51_HasItsOwnPins`, `A74LS51_Gate1_NeedsAllThreeInputs_AndTakesTheLSDelay`,
`Card3207_23H_HasTheDrawingsPinNumbers`.

## B24 - 2A50: the reading says ICW bit 7 enables the timeout, the netlist gives the opposite level (opened 2026-11-29, fixed 2026-12-06)

**What happens.** `docs/2A50-reading.md` ("ICW, offset 3") says bit 7 is TIMEOUTEN, "enable the
timeout counter (7497 19C)". In the sheet, bit 7 comes in on BD7 (active low), through inverter
7B to BD7_1, into 74174 11B pin 11 (4D); 4Q (pin 10) is the signal TIMEOUTEN_0, active low, into
7497 19C pin 10 (STROBE). The simulator writes 2215 octal (bit 7 set) and gets TIMEOUTEN_0 = 1,
which is the NOT active level, and a high STROBE on the 7497 holds its Z output high (rate gates
inhibited, 7497.json state rules). So either the reading's "1 = enable" or the drawn subscript
or polarity on that path is wrong. The sheet's other ICW bits come out as the reading says
(`LogicSim2A50Tests.IoxWrite2215ToIcw_LatchesWhat2A50ReadingSays`).

**What a fix needs.** The scan of sheet 2A50 (PDF page 64) read again at 11B pin 10, the
TIMEOUTEN label and 19C pin 10, and the driver's use of bit 7 compared. No test asserts bit 7
until that is settled.

**Fixed.** The scan was read again at 600 dpi: 11B (74174) pin 11 is BD7₁, pin 10 is labelled
TIMEOUTEN₀, and 19C (7497) pin 10 is TIMEOUTEN₀. The 74174 has no inverting output, so the
netlist and the drawing agree: bit 7 = 1 stops the timeout counter. The reading's "1 = enable"
came from the signal's name, not from the drawing; `docs/2A50-reading.md` now says 0 = run,
1 = stop, and `LogicSim2A50Tests` asserts TIMEOUTEN_0 high after ICW 2215.

## B25 - a 74LS, 74S or 74F part with no file of its own takes the plain 74 part's delays (fixed 2026-11-29)

**Fixed (2026-11-29).** Cause: ChipCatalog read a family part with no file from the plain (or
74S) file, and LogicSim took that file's timing as if it were the part's own. Now:

- ChipCatalog sets `DelaysNotOwn` when a family part is read from another file whose sources do
  not name that very part in `familyUsed` (maker letters before the 74 and words after it are
  dropped; a revision letter is not: SN74LS125A does not name 74LS125). LogicSim then takes no
  delays for it: every output uses the 1 ns unit delay, named in the notes as "family delays not
  known".
- 42 family files were made from their datasheets (each a copy of the plain file with id, family,
  sources, electrical, timing, timingLimits, unknown, notes and page citations edited): 74LS00,
  74LS02, 74LS04, 74LS08, 74LS10, 74LS13, 74LS14, 74LS20, 74LS32, 74LS112, 74LS125, 74LS139,
  74LS153, 74LS157, 74LS175, 74LS221, 74LS240, 74LS244, 74LS273, 74LS393, 74LS74, 74S00, 74S02,
  74S04, 74S08, 74S10, 74S32, 74S51, 74S74, 74S132, 74S175, 74S374, 74F00, 74F02, 74F04, 74F08,
  74F10, 74F32, 74F74, 74F112, 74F161, 74F191. Sources: TI symlink data sheets (SDLS025D,
  SDLS027, SDLS029C, SDLS033, SDLS035A, SDLS049C, SDLS079, SDLS090, SDLS100, SDLS144D, SDLS165B,
  SDFS035A..SDFS056B), the TI 1976 TTL Data Book sections 5-7, and the Fairchild 1985 FAST Data
  Book pages 4-117 to 4-121 (74F191, TI has none).
- Family parts that keep their real delays from a file that names them: 74LS11, 74LS138,
  74LS245, 74LS373, 74LS374, 74LS461, 74LS469, 74LS629, 74S240, 74F260.
- Left with "family delays not known": 74LS51 (other pins, B26). 74LS123 has its own file since
  2026-11-29 (74LS123.json, SDLS043 pages 1, 6, 8): the LS switching, electrical and operating
  figures, and the width law as printed: tw = 0.33 RT Cext only for Cext of 1 uF or more (`k` 0.33,
  `minCextPf` 1000000); below that K is a graph (Figure 7), so the file gives no width there.

Tests: `ChipTimingTests.AFamilyPart_WithNoFileOfItsOwn_DoesNotTakeThePlainPartsDelays` (74ALS00),
`AFamilyPart_ReadFromAFileThatNamesIt_KeepsThoseDelays` (74LS11), `A74LS00_HasItsOwnFile_WithTheLSFigures`.

Open points found on the way:
- 74F00: the F data sheet puts 3A on pin 9, 3B on 10, 4A on 12, 4B on 13; 7400.json has them the
  other way. The file follows the F sheet (same logic, A and B are alike in a NAND).
- 74F161.json is read from the SN74F161A (TI has no SN74F161), and 74LS74.json from the SN74LS74A
  (the 1976 book has only the A part). Whether the boards carry the A parts is not known.
- 74F191.json: output current and the AC test load resistor are in section 3 of the Fairchild
  book, not read; both are null and listed in `unknown`.
- 74S374: the clock input has hysteresis (page 1); `inputSchmitt` is one flag for the chip and
  stays false.

The text from when it was opened:

**What happens.** ChipCatalog reads a 74LS00 (no file of its own) from 7400.json, for its pins and
logic, which are the same (ChipInfo.ReadFrom). LogicSim then takes the timing from that same file,
so a 74LS00 on sheet 3207 runs with the SN7400's 11/7 ns, not the SN74LS00's figures. The pins are
right; the delays are another family's.

**What a fix needs.** Each family's figures in the file (a `family` field on each timing entry, or
a file per family), read from the datasheet each file already cites (most TI sheets list 74, 74LS
and 74S side by side), and LogicSim choosing by the part's type. No test is red for this.

## B27 - more plain chip files held another family's figures (fixed 2026-11-29)

**Fixed (2026-11-29).** Nine plain files were read from another family's datasheet (their
`familyUsed`), so a plain part on a card would have run with LS, S or F delays. No plain part
exists in the books read, so each plain file now keeps its pins and logic and holds no timing,
no timing limits and no output currents; `unknown` says why, with the page:

| plain file | why no plain figures | family figures moved to |
|---|---|---|
| 74240 | TI 1976 TTL Data Book page 5-54: only SN74LS240 and SN74S240 | 74S240.json (SDLS144D page 6, section 6.8; 74LS240.json was there already) |
| 74244 | page 5-55: only SN74LS244 (the S244 is in SDLS144D) | 74S244.json (SDLS144D page 6, section 6.8) |
| 74245 | page 5-56: only SN74LS245 | 74LS245.json (SDLS146B page 5, section 7.6) |
| 74373 | page 5-70: only SN74LS373 and SN74S373 | 74LS373.json (SDLS165B pages 6, 7) |
| 74374 | page 5-70: only SN74LS374 and SN74S374 | 74LS374.json (SDLS165B pages 6, 7; 74S374.json was there already) |
| 74461, 74469 | MMI LSI Databook 1985 section 6 gives only SN54/74LS461 and LS469 | 74LS461.json, 74LS469.json (book pages 6-6, 6-10) |
| 74260 | page 5-58: only SN74S260 | 74F260.json (SDFS012A page 2) |
| 74200 | no plain 74200 datasheet; page 5-52 lists only SN74LS200A and SN74S200A | 74S200.json (National 1977 Memory Databook pages 2-11 to 2-13) |

The TI figures were checked again against SDLS144D, SDLS146B, SDLS165B and SDFS012A in this
session; they were right. The MMI figures were moved as they were (not read again). What the
cards use (sheets/**): 74S240 (10), 74LS240 (3), 74LS244 (16), 74LS245 (1), 74LS373 (12),
74LS374 (2), 74S374 (5), 74LS461 (6), 74LS469 (3), 74F260 (1); no card uses a 74200 or 74S200.
Every card part of these types now has a file of its own. Not made: 74S373.json (no card uses
it; the figures are on SDLS165B pages 9, 10).

Tests: `ChipFamilyFileTests.B27_APlainFile_WithNoPlainFigures_HoldsNoTiming`,
`B27_TheFamilyFigures_HaveTheirOwnFile`, `A74S240_RunsWithTheS240Delay`;
`BusUseTests` (5A, a 74S240, is read from its own file).

## Family field: one rule (2026-11-29)

`family` was written "74" in 74LS95B.json and 74LS642_1.json, and "74S" in 74200.json, while other
files wrote the family of their id. FORMAT.md ("Family") now states the rule: 74 plus the letters
between 74 and the first digit of the id. The three files were changed; 74200.json says "74" now
(its figures moved to 74S200.json: B27). `ChipFileTests.EveryFile_WithA74Id_NamesTheFamilyOfItsId` checks
every file.

## B28 - Logisim export: parts outside the TTL library are empty subcircuits (opened 2026-11-29, fixed 2026-11-29 for the parts that can be built; the rest is B31)

**What happened.** Every part Logisim's TTL library does not have became an empty subcircuit
with the right pins and nothing inside, so the circuit did not run past it.

**Fix.** `LogisimGates` builds the inside from the chip file's `behaviour`: every formula step a
2-input AND, OR or XOR gate or a NOT gate, every stored bit a Logisim D flip-flop (clock pin or
clock expression, trigger rising, falling, high or low; preset and reset from the set and clear
pins and the at-once rules, in the simulator's order), three-state, open-collector and
open-emitter outputs as controlled buffers. Parts are joined by tunnels. The port places were
measured with Logisim 3.8.0 (`-tty table` on small circuits) and read from its class files.
Built on 2A50 (7): DM8160, 74153, 8097, 8098, 74174, 7438, 75150; on 3207 (17): 7438,
25LS2521, 74LS461, 74LS373, 74LS469, 74F260, 74F112, 74LS374, 74S374, 74LS51, 74LS153, 74S112,
74LS112, 74F191, 74LS393, 74S132, 74LS95B. `LogisimBuildTests.EveryBuiltGateSubcircuit_GivesTheFormulasTruthTable_InLogisim` runs
Logisim headless on every built subcircuit with no stored bits and at most 14 inputs (5 on 2A50,
6 on 3207) and checks every row against the formulas; it fails when a gate's port place is
wrong (checked by moving the AND input by 10).

Still: the supply pins of TTL library parts have no port in Logisim (VccGndPorts is left off).

## B30 - Verilog export: written for simulation, not for an FPGA (opened 2026-11-29, synthesisable form written 2026-11-29; parts stay open)

**What it is.** `VerilogExport` writes each chip as the simulator runs it: values 0, 1, x and z,
each chip worked out 1 fs after its lines change, stored bits moved by the simulator's own
edge rules (an edge to or from x gives x unless the value stays), each output delayed by the
simulator's delay rule and keeping only the newest value. Lines are resolved by a function with
`===`. That is what makes the Icarus run give the simulator's values on every line, but it is
not code an FPGA tool can build: delays, x, z and `===` do not synthesise, and Verilator (two
values) can only lint it.

**What a fix needs.** A second form written from the same behaviour data: each stored bit an
`always @(posedge ...)` register with its at-once set and clear, each three-state line a
multiplexer of its enabled drivers, each open-collector line an AND, no delays; the gate clocks
and at-once set/clear (already listed in `VerilogResult.Warnings`) reviewed by the owner;
checked with Verilator (two values) against the simulator on scripts whose lines never hold x,
then Yosys.

**Fixed (2026-11-29).** `VerilogForm.Synthesis` (`Model/Export/VerilogExport.Synth.cs`; CLI
`export --verilog OUT.v [script] --synthesis`, MCP `export_verilog` with `synthesis` true, File >
Export to Verilog for an FPGA) writes it from the same built simulation: two values, no delays, no
x, z or `===`. Each driver is a value and an enable; a line is a multiplexer of its enabled
drivers, an open-collector line an AND with the pull-up. A clocked bit is an
`always @(posedge ...)` register; a bit with at-once inputs also has a latch that holds the forced
value and a register that says which of the two is the bit, so it follows the at-once inputs as
long as they act, as the simulator does (a plain `posedge set` register would not, when one
at-once input lets go while another still acts). Gate clocks and at-once set, clear and rules are
in the export notes. Checked (tests marked `VerilogTools`): Verilator lint passes on 2A50 and
3207; Yosys 0.9 `synth` builds both; the two 2A50 IOX-write scripts of LogicSim2A50Tests (modem 1
address 103 with data 2215, modem 2 address 113) run in Icarus and in Verilator give the
simulator's value on every line it knows and pass every expect.

**Still open:**

- not every line is compared: in those two scripts 73 and 93 of the 194 lines of 2A50 are x or z
  in the simulator (parts with no model, lines nothing drives), so two values cannot be checked
  there. No script runs with every line known; 3207 has no scripts yet;
- parts with no synthesisable model are empty modules, and what their outputs drive comes in as
  inputs of the top module (named with the reason): one-shots (74221 on 2A50), analog conditions
  (75154), memories, parts with no behaviour (COM2601), parts with no chip file (VP12/12). Every
  level the sheet does not give (a line nothing drives and nothing pulls, a supply that is not a
  logic level, an open pin) is such an input too: 255 on 2A50;
- where set and clear act together and the chip file says neither wins (7474, 74x112), both
  outputs are high while both act in the simulator and in both Verilog forms, as the TI 1976 TTL
  Data Book function tables print (page 5-22 for the 74, page 5-34 for the 112: Q H, Q-bar H,
  "nonstable"; read from the page images 2026-11-29). Checked in Icarus on a 7474 and a 74LS112
  (`VerilogExportTests.PresetAndClearTogether_*`). Only the stored bit when both return high
  differs: set wins on it here (as the Logisim export, owner decision in B31), the simulator
  gives x, and the datasheet says the state "will not persist";
- two enabled drivers on one line: the first one wins; output `rs_clash` is 1 while two drive 0
  and 1 (the simulator gives x). Checked in Icarus on two buffers of a 74125
  (`VerilogExportTests.TwoDriversAtOnce_*`): 0 against 1 raises it, 1 and 1 do not. Which value
  the line takes while they disagree is the first driver's, which no chip prints;
- Verilator lint warns of latches (LATCH) and of loops through gates (UNOPTFLAT, for instance
  TINT_1 on 2A50): these are the card's own loops and level latches, not checked on hardware;
- the stored bits start at whatever the tool gives (the simulator starts them at x);
- not tried on a real FPGA board.

## B31 - Logisim export: parts that still stay empty, and what a built part does differently (opened 2026-11-29)

**Empty, named with the reason in the export notes:**

- one-shots (74221, 74LS123, 74LS221): Logisim has no part with a time constant;
- memories (2764, ...): the contents are not known;
- analog conditions (75154, 75176, 74LS629): no level;
- logic that reads its own output pin (7497, 74LS642-1, AM29864, MC14536, MC8T26A): a Logisim
  subcircuit's output pin does not give the line's value back inside;
- no behaviour (COM2601, FD1797, NCR5386, AM9517, ...) and parts with no chip file.

**Different from the simulator:** where preset and clear both act and the chip file says neither
wins (7474, 74F112, 74LS112, 74S112), preset wins on the stored bit (owner, 2026-11-29, as in the
owner's ND-120 Verilog), so the bit is 1 after both return high where the simulator has X; the
outputs follow the chip file's formulas, both high while both act, as the TI function tables print
(1976 TTL Data Book pages 5-22 and 5-34; named in the export's list of built parts). The Logisim
run itself does not check that row (see Not checked below). Logisim has no x for a stored bit: a flip-flop
starts at 0, the simulator's at X.

**Checked over clock edges (2026-12-08):**
`LogisimBuildTests.EveryBuiltSubcircuitWithStoredBits_FollowsTheStepper_OverClockEdges_InLogisim`
runs each built subcircuit with stored bits in Logisim 3.8.0 by itself. Every input Pin becomes a
Logisim Clock on the same place. The clock pins toggle on odd ticks, the at-once pins (set, clear,
load) count in binary on ticks 4 past a multiple of 8, and the other inputs count in binary on
multiples of 8, so no two kinds change in the same tick. Each input is copied to an extra output
so every printed row carries its own inputs, and a slow Clock on a pin labelled `halt` ends the run
(`-tty halt -tty table`, given as two options: `-tty halt,table` prints no rows). Each row goes
into the stepper, which steps once per stored bit with those inputs, and every output it knows
(not X) must match. It passes on 74174 (2A50) and 74F112, 74S112, 74LS112, 74F191, 74LS393,
74LS95B, 74LS373, 74LS374, 74S374, 74LS461, 74LS469 (3207), 41 to 40961 rows each, every
built part with stored bits on both cards (the 3207 run takes about 40 s); it failed with a planted wrong
expectation.

What the run showed about the method, measured with Logisim 3.8.0:
- rows are printed only when an output changes, not once per tick;
- the printed columns are not in the order the pins stand in the file; the test puts every
  printed pin in one column, top to bottom, so the order is plain;
- a Pin placed on a Clock's own location reads U; joined through two Tunnels it connects;
- with the load pin of the 74F191 released in the same tick as its data changed, Logisim loaded
  the new data and the stepper kept the old: a race a real chip would also lose (hold time),
  so the test keeps at-once pins apart from data;
- the stepper moves a stage clocked by another stored bit (each stage of the 74LS393) one step
  later, Logisim within the tick; stepping once per stored bit settles it.

**Not checked:** a part with more than 14 inputs besides the clocks would not be run (16 x 2^n
ticks); none of the built parts has that many. The row where preset and clear act together
is compared only where the stepper knows the bit (it has X after both act). Clock and data
changing in the same tick are never tried, so setup and hold are not checked.

## B29 - KiCad export: references with a block path fail KiCad's annotation check (fixed 2026-11-29)

**What happens.** `kicad-cli sch export netlist` (9.0.7) on the exported schematic warns
"schematic has annotation errors" for 2A50 and 3207. The references are the sheet's own
(18-19E, 7-8C-D, P.A, J.18A, and BLOCKLEV/SCSI/3C after flattening), not KiCad's letter plus
number. The netlist KiCad makes from the schematic still has exactly the same parts, nets and
pins as the exported .net (checked on both cards). KiCad also writes a / in a net name as
{slash} in its own netlist.

**Fix (owner's choice, 2026-11-29).** The parts are numbered for KiCad: chips U1, U2 ...,
connectors J1 ..., passive parts by kind (R, RN, C, D, JP, SW), in part order
(`KiCadExport.References`). The sheet's own reference is kept in the field `ND reference`,
shown on the drawing under KiCad's reference and written in the .net file too. Tests:
`ExportTests.KiCad_ReadsTheSchematic_WithNoAnnotationWarning_AndGivesTheSameNetlist` (category
`KiCadTools`, runs kicad-cli 9.0: no annotation warning on 2A50 and 3207, and KiCad's netlist
has exactly the parts, signals and pins of the exported one; KiCad's own one-pin nets for
unconnected pins are left out), `ExportTests.KiCadReferences_ArePrefixAndNumber_ByKind`.

## B32 - Buffers that are not open-collector have no ND symbol (opened 2026-11-29)

**What happens.** In ND style the OR gate (7432) and the open-collector buffer (7407, 7417) are
now drawn as ND-13.003.01 draws them (page 10 and page 6). The three-state buffer 74125 /
74LS125 (on card 3207) is not in the manual: the manual's only one-input buffers are the
open-collector 7407 and 7417, and the diagonal in the 7407 box is the open-collector mark (the
7409 AND has the same one). Drawing a three-state buffer with it would say open-collector, which
is wrong. So that gate still shows a box with BUFFER written in it.

**What a fix needs.** An ND drawing of a three-state buffer (an ND card drawing that uses one,
or a later issue of the symbol manual), cut out and added the way ADDING-A-SYMBOL.md says. Not
found yet.

**Done so far (2026-11-29).** In ND style a three-state buffer is now drawn as the ND buffer box
with no open-collector diagonal, and a small outline triangle at the enable input (the pin with
role "enable" in the chip file). This is OUR OWN mark, not taken from ND-13.003.01, so the entry
stays open until an ND drawing of one is found.

## B33 - Make block: the outside part of a split wire path was dropped (fixed 2026-11-29)

**What happened.** When Make block split the fixed wire path of a signal that crosses the new
edge, the part outside the block was always dropped and routed again, because the level above
gets one more pin on that signal (the new instance's port end) and a fixed path was kept only
when it reached every pin of its signal.

**The fix.** The branches that join only pins left outside now stay on the level above. The
pins they no longer reach (the port end, and any outside pin that hung on a dropped branch)
are written in the path's `join` list (FORMAT.md, `layout.wires`). When the level is drawn the
layout keeps the stored branches as they are and routes only the listed pins onto them
(`WireRouter.KeepAndJoin`); when one cannot be joined the whole path is routed again and the
drawing says why. Tests: `BlockTests.MakeBlock_KeepsTheOutsidePart_AndJoinsThePortToIt`,
`BlockTests.TheRouter_JoinsOnlyNamedMissingPins`.

**Left.** The joined branch is routed afresh on every draw; it is not written back into the
stored path. When no branch joins only outside pins (the first branch crossed the edge) the
outside part is still routed again, and the note says so. An inside part whose branches meet
only through the outside part is dropped, with its own note.

## B34 - A gate on its own was not counted when chips and connector boxes were placed (fixed 2026-11-29)

**What happened.** A gate moved away from its chip (`gates[].place`) was drawn at its stored
place after the chips and connector boxes were placed, and the placing step did not know it
was there: a chip laid out by the board grid could land on top of it, a chip placed by hand
was not pushed past it, and a connector box was lined up only with the pins inside chip
frames.

**Fix.** `SheetLayout.Place` starts from one box per gate on its own (the symbol, its pin lines
and its chip's label room). A chip of the board grid that covers one is taken off the grid and
pushed down past everything placed; a chip placed by hand and a passive part are pushed past
them as past any chip. `SheetLayout.Connectors` counts the gate's pins where it stands, both for
the side a box goes on and for its height. Tests: `GateApartPlacingTests` (each fails with the
change switched off: chip 3A drawn over gate 1A/2, and box P at 396 instead of 636).

**Instance boxes (fixed 2026-11-29).** An instance box at a stored place (`SheetLayout.PlaceInstances`)
is now pushed down past a gate on its own as past a chip; a box with no place goes in the row
below everything, which already counted those gates. Test:
`GateApartPlacingTests.AnInstanceBox_DoesNotLandOnAGateOnItsOwn`.

## B35 - Named layouts: edits of the connections were not carried into the other layouts (fixed 2026-11-29)

**What happened.** A sheet can hold several named layouts (docs/FORMAT.md, "Several layouts");
edits go to the layout shown. Only renaming a part was carried into the other layouts, and only
its chip and gate places (not its label places). Renaming a signal, making a block, moving parts
into a block, dissolving an instance and deleting a part, gate, instance or block left the other
layouts' places under old names or on the old level. The sheet check did not list wire paths,
labels or buses of another layout that named a signal or pin no longer there.

**Fix.** These edits now run through `SheetEditor.Carried` (`SheetEditor.Carry.cs`): the edit is
made on the layout shown, then made again, by the same code, on a copy of the sheet as it was
before with each other layout shown, and the places that copy is left with are stored under that
layout's name. Every change to places that the edit makes in the shown layout (wire paths split
at a block edge, labels, buses, gate places moved into a block) so happens in each layout from
that layout's own places. The connections the copy ends with must be the same as the sheet's,
and the edit must not be refused there; otherwise nothing is changed and the edit is refused
with the layout's name. A place that already named nothing before the edit is kept
(`SheetLayouts.KeepUnused`). Carried: rename part, set or rename a signal, remove a gate, delete
a part, delete a signal, disconnect a pin, make a block, dissolve an instance, move parts into an
instance, remove an instance, remove a block port, remove a connector entry. `SheetLayouts.Stale`
now also lists, per layout and per block, wire paths, label places and bus members whose signal
is not on that level, a wire path's join pin or a label's pin that is on no signal, and a block
frame place for a block not in the sheet. Tests: `LayoutCarryTests` (six of seven fail with the
carrying switched off; the seventh, the check, fails on the old `Stale`, which listed none).

**Still open.**
- There is no edit that renames an instance, a block, a port or a connector (a port is named
  only when its block is made), so there is nothing of these to carry. A rename edit added later
  must go through `Carried` like the others.
- (Fixed 2026-11-29) The sheet check now also lists the shown layout's own wire paths, labels
  and buses that name a signal or pin no longer there, on the top level and in every block
  (test `LayoutCarryTests.TheCheck_ListsWirePathsLabelsAndBusesOfTheShownLayout_ThatNameNothing`).

A part's page (`parts[].page`) is the same in every layout on purpose: it says which original
page the part was read from.

## B36 - IOX write and read as bus cycles: built from ND-06.004.01 and ND-06.016.01; what stays open (opened 2026-11-29)

**What was wrong.** The script steps iox write ADDRESS VALUE and iox read ADDRESS (and the
bus panel's Write and Read) were refused on both buses: neither catalogue had a cycles entry,
and the NORD-10 manual ND-06.004 was thought to be missing.

**Found.** ND-06.004.01 NORD-10 Input/Output System (April 1974), printed pages 6-1 to 6-3
(Fig. 3 input, Fig. 4 output) gives the NORD-10 IOX cycle; ND-06.016.01 printed pages III-2-7 to
III-2-10 (Fig. III.2.4, III.2.5) gives the ND-100 one. Both are read into the catalogues
(docs/BUS-SIGNALS.md, "cycles").

**Built (2026-11-29).**
- The script step `await SIGNAL active|inactive max T`: runs simulated time until the bus signal
  is at that level, or fails the step at T with what the line is doing. Logic-only mode checks
  the settled level at once.
- cycles for iox write and iox read in nd-bus-nord10.json and nd-bus-nd100.json, each step
  that no document gives named in the entry's note (inferred, from the ND-120 Verilog/PAL, or
  0 ns "not in any document", as the owner decided 2026-11-29).
- iox write and iox read [wda=VALUE] play the cycle; a card that does not answer fails the
  step at the timeout (NORD-10 5 us, ND-100 8 us) and the rest of the cycle is not played.
- Tests (LogicSimIoxCycleTests): 2A50 IOX write 2215 to ICW latches what the logic-only card
  tests show, the ISR read after it gives the same bits, and an IOX to 700 octal (no card)
  fails at 5 us.

**Built from the NORD-10 drawings (2026-11-29, read from the page images).**
- Bus pull-ups (catalog/signals/nd-bus-nord10.json, `idle`): 1K to +5 V on BINPUT, BCON,
  BINT10/11/12/13/15, BSKIP and RESTART (sheet 2A27 I/O CONTROL 1027/VII, PDF page 34) and on
  BD0-BD15 (sheet 2A11 I/O DATA 1011/II, PDF page 14; BD0 and BD12 drawn in full, the rest
  inferred from the fork mark and "16 motstander a 1K inntegnet"). +5 V = logical 0. The simulator
  puts them on the card's bus pins when the sheet names nord-10.
- The CPU's drivers (`cpuDrivers`): BA0-BA11 always driven (sheet 2A10 I/O ADDRESS 1010/VI, PDF
  page 13, DM8831 disables to GND); BD driven except while BINPUT is active (sheet 2A11, DM8831
  disables on LINPUT1 = (BINPUT)1). The NORD-10 cycles no longer let BA or BD go; an iox read
  without wda keeps the CPU's BD value.
- The two tests that were red on purpose pass now: BA1_0 (11C pin 1A) and BD0_0 (5C pin A5)
  floated after the write and reached the 3C register latch as X; they are now held by the CPU's
  drivers. New tests: an idle BD line reads 0 from the pull-up on an OSR read; the CPU lets BD go
  while the card holds BINPUT and drives it again after. The card test that said OSR bits 8 and 9
  read Z now says they read 0 (the pull-up).
- Backplane data fixed (catalog/boards/nord10-backplane.json): BD0 0 is A24:W04, not W40; BCON is
  at A32:W23 (signal code list PDF page 38, printed 36); the A22 pull-up question is closed.

**Still open.**
- When the card drops BCON/BINPUT (NORD-10) or BDRY/BINPUT (ND-100) after the strobe: no time
  given, so the cycles do not wait for it.
- NORD-10 CPU BD driver delay: **built 2026-11-29.** The inverter is gate 7E on sheet 2A27 (PDF
  page 34), a 74132 NAND with both inputs on BINPUT0 (card pin 24), output BINPUT1 on card pin 35
  (7E changed from 7400 to 74132 on 25.9.73, title block). Sheet 2A11 takes LINPUT1 "(BINPUT)1"
  on pin 37 to the DM8831 disables. The pin 35 -> pin 37 wire is inferred from the names. The
  cpuDrivers entry now names the path and the simulator adds the chip files' typical times:
  off 21-29 ns, on 29-33 ns after BINPUT changes. Re-run of the 2A50 OSR read
  (LogicSimIoxCycleTests): the fight at the END of the read is gone (the card's BD drivers are
  off before the CPU's come back). A new, short fight shows at the START: the card turns its BD
  drivers on 18 ns after its own BINPUT (INPUT_0 low at 2539.82 ns, BD on at 2557.82 ns) while
  the CPU's take 21-29 ns to let go, so BD0, BD1, BD6 and BD7 (CPU 1, card 0) fight from
  2557.82 to 2568.82 ns. That is what the datasheet typical times give; it may be the real
  hardware. Not hidden; wire and backplane delays are not counted.
- NORD-10 what BD holds between cycles (sheet 2A11): the DM8831 inputs come from 74175 latches
  2D, 4D, 6D, 8D clocked by IBS1, so the CPU drives the last value latched on BD. Where IBS1
  comes from and when it pulses was not traced, so "the value of the last IOX write" is inferred.
  The model already keeps the CPU's BD value (wdaNotGiven keep); not changed.
- NORD-10 BA12-BA17: the pins (48, 49, 50, 52, 53, 54) are in
  catalog/connectors/nord10-io-card-backplane.json (from Backwiring_Til_NORD-10.md). Proven:
  ND-11.010.01 (Hawk disk controller), section 7.1.6, printed page 7-11, says a DMA card drives
  BA16/17 as memory bank bits, set by CW5/CW6, through 3-state drivers. Inferred, not proven:
  IOX uses only BA0-BA11. Not known: the level when nothing drives them (no pull-up found), so
  they stay Z when not set.
- **ND-100 bus termination: values read, modelled as a pull-up (2026-11-30).** The termination is on the backplane at both
  ends (ND-80.001.2 printed page 40: crate positions 0 and 23 are bus terminations). Photos of
  backwiring 322650 show dual terminator packs marked "BI 899-5 R220/330" and
  "14-3- 181/391G" (180/390 ohm), one set of each at each end of the board, with a hand-soldered
  red wire between the two yellow 181/391G packs at both ends (purpose not known). Photos and
  description: norsk-data.com hardware/nd-other/nd-322650.html, also in the ND PCB catalogue
  (folder 322650): "PCB 6027 - ND-100 backwiring 20 Pos", 21 card positions (the title says 20),
  position 1 only for the CPU card, 4 layers, 105 x 435 mm, print A, ECO B; power -15, +15, +12,
  +5, +5 standby, ground, plus power-fail sense, memory inhibit and an.ret. The back holds no
  parts.
  **Settled 2026-11-30 by ND's own document** "ND-100 / General Product Information,
  ND-100-BUS termination", dated 880630, 2 pages (owner's scans; stored per signal as
  `termination` in catalog/signals/nd-bus-nd100.json, source NDT): BD0-23 220/330 ohm to
  +5V/GND (3.0 V), the control lines 180/390 ohm to +5V/GND (3.4 V), BREF, BDRY, BINACK, BMCL,
  BMEM and BMINH 180/390 ohm to +5V standby/GND, both ends alike ("2X"); PA0-3 and the IDENT,
  GRANT and CONTR chains not terminated. The 180 or 220 ohm resistor goes to +5V, the 390 or 330
  ohm to ground. So polarity, values and which lines are READ now. Still open: which pack
  and pack pin carries which line on a real board, and the meaning of the red wires. Its
  disagreements with the 1980 table (a17 SEMRQ vs PANREQ - settled by the owner 2026-11-30: SEMRQ, active low, PANREQ kept as the older name; b18 BPARERR vs BPERR, source/used
  codes) are listed in that file's `disagreementsTermination`, not settled.
  **Modelled 2026-11-30 (owner's decision):** an undriven terminated ND-100 line sits HIGH (H);
  the lines are active low, so high is not active (BD: data bit 0). Each of the 50 terminated
  signals holds `idle` (pull up, source NDT 880630): the pull-up and pull-down resistor, `ends: 2`
  and the effective pair (BD 110 ohm up / 165 ohm down, rest 3.0 V; control lines 90 / 195 ohm,
  rest 3.42 V; six lines to +5V standby). The simulator puts a pull-up on the line; it does not
  model resistance, so a weak driver against 66 ohm (or a driver fighting the divider) is not
  shown. The ten unterminated lines (PA0-PA3, INCONTR/OUTCONTR, INIDENT/OUTIDENT,
  INGRANT/OUTGRANT) have no `idle` and stay Z. Test:
  LogicSimBusTests.TheNd100Bus_AnUndrivenTerminatedLineIsHigh_AnUnterminatedOneStaysZ. ND-06.016.01 Figure II.4.2 "Bus Termination Circuitry" is about
  ending a bus cycle (the timeout), not the resistors.
  The ND-100 Compact backwiring 324409 (PCB 6036, 12 slots; photos in the ND PCB catalogue,
  folder 324409) has the same layout at both ends: six standing packs between the first two
  slots and one flat pack at the end, red on one board and yellow on the other. Read on the red
  board: the flat pack "M08B 8502 / R180/390" (8 pins), the standing packs "M10-5" with a blurred
  "...180/390..." (10 pins), Bourns logo on both; so 180/390 ohm there, not 220/330 (inferred,
  the print is blurred). The yellow packs show no readable value. CONFLICT, left open: the
  880630 document asks for 220/330 on BD, and DIL packs (not SIL) on the +5V lines; the Compact
  photos show only SIL packs and read only 180/390. Whether the Compact differs or the blurred
  print was misread is not known. The 4-slot design sheet
  `sheets/nd-100/324409-nd-100-backwiring-4-slot.rsc` is wired from the 880630 document (three
  220/330 packs on BD, three 180/390 on the control lines, the 8-pin 180/390 pack on the six
  +5V standby lines, which it holds exactly); the pack pin order is a layout choice
  (docs/324409-4-slot-reading.md).
- ND-100 gaps no manual gives (data 40 ns before BIOXE and BINACK 75 ns after BINPUT come from
  the ND-120 Verilog/PAL; the others are 0 ns).
- No ND-100 card is tested with a cycle. 3207's SCSI register map is now in
  docs/3207-reading.md ("IOX register map", from the RetroCore emulator source and SINTRAN's
  driver IP-P2-SCSI-DRIV.NPL). The sheet holds the logic, the address decode (S_ND_INT, sheet 22)
  included, but the device number it compares with comes from PROMs 11F and 10F, whose contents
  are not read (B4), so no IOX test can check the card without giving their outputs.
  The memory address register split is settled (2026-11-30): a 24-bit word address, low
  register bits 0-15, high register bits 16-23, from the driver's code and the drawing
  (docs/3207-reading.md; the driver's SYMBOL comments say 14-0/23-15 and are wrong). Open in
  the map: offsets 10, 12 and 53 (emulator only), the base address (emulator only), the floppy side.

## B37 - register read and write steps need a card's register list (opened 2026-11-29)

**What happens.** `register ...` steps are refused. A register step would name a register
(ICW, ISR) instead of an address, which needs each card's register names, offsets and read or
write direction in a file the simulator reads. They are written in words today
(docs/2A50-reading.md "Register decode"); no catalogue or sheet field holds them. Where it would
come from: a `registers` section per card, filled from its reading document.

## B38 - 2A50 whole-card values the reading does not settle (opened 2026-11-29)

Values not tested because no document gives them; none was taken from the simulator.
- **IDR bits 8-15.** docs/2A50-reading.md "Status words" writes them as 0. The card does not
  drive those BD lines on an IDR read; since 2026-11-29 the NORD-10 bus pull-up (1K to +5 V on
  the A24 I/O DATA card, sheet 2A11, B36) makes them read 0 in the simulator. No IDR test is
  written yet.
- **ISR and OSR bits 10-14** (RQTS, CARR, CDSTL, DSR, RFS): their polarity is unsettled in the
  reading (bit 11 only is set by the test program's message). Bits 3-8 of ISR and 2-5 of OSR come
  from the COM 2601, which has no model (its outputs are X).
- **ICW bit 7** (TIMEOUTEN): B24. **ICW bit 4** (CL, clear the card) and the timeout counter's
  period: not traced in the reading.
- **The RR one-shot (74221 17D).** The reading says ICW bit 10 pulses it; it does not say whether
  the pulse starts with the strobe or at its end, nor its width. The width 1524.82 ns comes from
  the 74221 datasheet formula and the drawing's R and C, and the test checks the line is high
  1 us after the strobe and low once stable; the exact edge times are not tested, as the end of
  the pulse uses the 1 ns unit delay (B23). Master clear also starts the pulse on this netlist;
  no document says so.
- **3207 register reads and writes**: the ND-100 cycle is built (B36), but 3207's register map is not in any repository document, so nothing is tested.

## B39 - ND-100 board grid: what the 3207 photo check does not settle (opened 2026-11-29)

**Built.** catalog/boards/nd100-card.json holds the three number generations (28 x 12.70 mm,
31 x 11.43 mm, 35 x 10.16 mm, counted from the plug-C corner, number 1 from 5.1 mm) and the
shared letter bands; a sheet names its generation in pcb.generation and may give its own
letters (3207 does, from the chip centres). The page reader takes its code range from the
board type. Test Nd100GridTests: 160 chip bodies measured on the 3207 component photo without
the grid (tests/RetroSchematic.Tests/Data/3207-chip-bodies.json says how) each land in the
cell of a chip code of the 3207 sheet, none two in one cell. The same check with the numbers
moved half a step (5.08 mm) fails: worked out while building, 20 of the 160 bodies then land on a cell with no chip code and 5 cells get two.

**Open.**
- 64 of the 224 chip codes of the sheet have no measured body (the strip measurement joined them with a
  neighbour or missed them: mostly 40-pin chips, 75176s in the C/D bands, PALs, 74LS461s), so
  for them the grid is not checked. The code 38G (sheet 10) was a misreading of 30G, corrected
  2026-11-30: the middle digit is a slashed zero, the same glyph as the 0 of "74LS04" and of pin
  "10" beside it; 30G is a 74LS04 on sheet 13 too with pins 11 -> 10 free; the component photo
  shows an SN74LS04N at 30G (docs/3207-readings/p10.txt).
  **Photo check of the codes with no measured body, 2026-11-30.** Each result is a `note` line
  (READ, INFERRED or OPEN) on the part's page in docs/3207-readings/, written by
  `retroschematic readings sheet` into the block notes of sheets/nd-100/3207-scsi-floppy.rsc. Read on the photo, the marked type matches the
  drawing: 11A, 13A, 29A, 5B, 8B, 9B, 14B, 21A, 21B, 29B, 30B, 2C, 10C, 11C, 12C, 13C, 23C, 34C,
  8D, 14D, 15D, 26D, 33D, 5E, 6E, 8E, 9E, 10E, 12E, 16E, 26E, 28E, 32E, 20F, 21F, 26F, 27F, 28F,
  12G, 21G, 30G, 5H, 12H, 25H, 27H, 28H; and 16C-20C, 15CD-20CD (every 8-pin chip there is an
  SN75176BP; the C/CD column split is inferred). Read, but another part than the drawing names
  is fitted (same function): 30C and 8H (VALOR DL2182 100ns for HY5010-100), 23E (TMS27C64 for
  2764), 24E (TC5563APL-10 for TMM2063P-10), 10J (CD4536BE for MC14536BCP). Inferred (type read
  next to the cell, not on it, or shape only): 31E, 34E, 16F, 19J.
  Still open, with the reason:
  - print too faint on the photo to read: 3A, 5A, 6A, 7A, 9A, 10A, 12A, 14A, 25A, 26A, 10B,
    11B, 12B, 13B (a sharper photo is needed);
  - a paper label covers the part number: 11F, 3H, 35F;
  - 29G: the cell is empty on the photo; the nearest chip (an SN74LS32N) is one cell away.
- Codes 15CD-20CD and 16G2 are not in the number-then-letter form and get no cell.
- **Photo scale: corrected 2026-11-30 (owner: "correct it").** Each photo now stores its own two
  scales, measured from the photo (`photos[].scale`, FORMAT.md; `retroschematic measure-photo`),
  and the grid is placed with them from the plug-C corner instead of being stretched between the
  four corners. On the 3207 component photo: across 18.121 px per 0.1 inch (the DIP pin pitch,
  60 steps, each peak within 1.6 px of the line) = 7.1342 px/mm; along 72.666 px per 10.16 mm
  (the chip-row step, 30 steps, peaks within 11.2 px) = 7.1521 px/mm. The two differ by 0.25 %.
  The earlier along value (18.3 px per 0.1 inch, 1.4 %) was wrong: along the board there is no
  long row of 0.1 inch holes (the chips stand across it), and a 0.1 inch search there finds side
  peaks of the 0.4 inch chip-row pattern (18.0, 18.16, 18.34 px, the strongest changing from
  strip to strip). Result (Nd100GridTests.WithTheScale_TheCellsNoLongerDriftFromTheChipRows):
  the mean offset of the measured chip centres from their cell centres, per five numbers, stays
  between -8.1 and -1.2 px from number 1 to 35 (no drift; a constant offset of about 0.7 mm,
  see row 1's edge below); with the corner stretch it ran from -3.2 to +11.6 px. All 160
  measured bodies still land each on its own chip code. Largest single offset 30.4 px (one body),
  inside its 72.7 px cell.
  **Still open:** the saved outline is not 367 x 280 mm at the photo's own scale. The board
  mapped at the measured scales ends 11 to 19 px (1.5 to 2.7 mm) past the saved plug-A corners along,
  and the outline is 23 px (3.2 mm) wider across than 280 mm. Across, the plug housings
  stand out past the board edge at the plug side; along, the cause is not known. The outline is
  now used only for the plug-C corner and the two directions, so this no longer moves the grid.
  The solder-side photo has no saved corners and is not measured.
  The slant check of 2026-11-29 stands (test ThePhotoCorners_ShowNoSlantThatMovesTheGrid).
- Row 1's edge: on the 3207 photo the chip of number 1 is about 3.5 mm (at hole scale) from
  the plug-C end edge, not 5.1 mm. Kept at 5.1 mm as measured over 14 boards; open.
- The delay line VALOR DL2182 coded 17F lies in the cell of 18F on the photo, and the one coded
  8H at about 8.8: delay lines may be coded by another rule. Not checked.
- The solder-side photo has no saved corners.

## B40 - The page reader's chip codes and types, measured on card 3094 (opened 2026-12-09)

**Measured** (test `ReaderQualityTests`, explicit, about two minutes; the key is the code and type
stored at each chip and gate box of card 3094 pages 1-5, an eye reading NOT yet checked by a
person, so every figure is against a rough key):

- Boxes: 181 of 181 found, all as the right kind (chip or gate).
- Position code: given for 121 of 181, right for 63 (35 %). Most wrong ones lose the second
  digit of a two-digit number (21F read 2F, 15C read 1C, 10E read 1E, 25D read 2D, 31D read 3D);
  others take a neighbour's code. Same result with the card's own code range (31 columns) as
  with the fixed 1-29 grid, so the range is not the cause.
- Chip type: given for 5 of 172, right for 0. The five are position codes taken as types
  ("13" of 13C read as 7413, "25" of 25E as 7425).

**Why the type is never read.** ND-100 pages write the type without the 74, smaller than the
signal names, under the box's lower right corner ("LS175" under 8G); gates carry only the family
("F", "S", "LS", "07"). The reader looks inside and above the box only (the NORD-10 habit), and
the letter pieces of the smaller hand (about 15 pixels tall against about 22 for signal names on
page 1) fall in the small-piece class kept for subscripts, so they never become words; a joined
piece wider than 16 pixels ("S175", 23 x 17) is dropped altogether.

**Tried and taken out again (2026-12-09), with the measured result:**
- Reading the words again on the page made larger (`PageAnalyser.WordsAtLargerScale`, kept for
  measuring): at 1.45 times the type text starts to appear ("S24D", "LS24D", "F245", "LS74"),
  but a word holding the type is found under 1 to 3 of 50 chip boxes.
- Snapping those words to the catalogue, with the family letters as a 74 prefix and digit-like
  letters read as digits: 5 right, 3 wrong of 50 (with a plain 74 prefix on number words: 5 right,
  20 wrong, pin numbers became 7414 and 7411).
- Scoring every catalogue name against the letter network's answers for the pieces under the
  box: at best 4 right, 30 wrong of 50.

**Open - what fixing it needs.** The letter network has not learned this hand at this size; no
rule after it fixes that. It needs training on type text from ND-100 pages, which needs checked
examples: a person checks 3094's boxes (the stored readings come up as suggestions), then the
letter network is trained on the type words under the checked boxes, then `ReaderQualityTests`
is run again.

**The wrong position codes, measured 2026-12-10** (test `ReaderQualityTests.Card3094_ThePiecesRoundWronglyReadCodes_OfPage1`,
explicit: the ink pieces round five wrongly read codes of page 1, at the analyser's own scale,
letter size 22, scale 1.00). It is not one "lost second digit" defect; three things are seen:

- Two digits written touching become ONE ink piece: "27" of all three `*27F` codes is one piece
  29-30 pixels wide and 21-22 high. The reader only tries to cut a piece wider than 30 pixels
  (`b.W > 30`, the same in `tools/recognition/scripts/draft.py`), and the cut itself needs a
  column with at most 2 ink pixels, which the touching pair does not have.
- A code that touches a line joins it: `*8C` above its gate is one piece 35 x 51 (code and box
  edge), too tall for a letter, dropped.
- Page 1 writes a star before many codes (`*27F`, `*8C`, `*26G`); the star is a piece of its own
  (15-17 pixels, usually in the small class) and is sometimes read as a digit.

Tried: cutting every piece wider than 0.8 x its height (the rule the cut already uses) instead
of over 30 pixels: 65 right instead of 63 of 121 (both on page 2), page 1 unchanged at 12;
taken out again, the gain too small for a change to every card's pieces.

**What each code box reads as (same test, later 2026-12-10).** The detector finds a code box at
every one of these codes; the box reader (`PageWork.Read`, run and stack over the pieces plus
the sliding window) then gives:
- `*8C` -> 18C: the star read as a 1.
- `12A` -> 2A: its 1 is a stroke 3 x 19 with 34 ink pixels, under the piece limits (4 wide, 40
  ink). Keeping such strokes (2 wide, 25 ink) was tried: no change at all (63 of 121), taken out;
  the sliding window still reads 2A.
- `27F` -> 27E and 17E: F against E, and 2 against 1, in the letter network itself.
- One `27F` box reads right (27F, score -0.07), but a code box 80 pixels below the gate reads
  `2B` with a score of -0.00 and wins: `SetCode` takes the best score among every box within 60
  pixels above or below, whatever its distance, and short codes score near 0.
- `21F` (inside a chip, between pin numbers) -> 2F: the detector's box is 52 x 102, the whole
  column of pin numbers.

Tried 2026-12-10: a box above or below the symbol loses 0.001 (then 0.005) of its score per
pixel of gap: 64 (then 65) of 121 right instead of 63. Taken out: two codes are within what a
rough, unchecked key can say, and the change would alter every card's stored analysis. Most of
what is left (the star as 1, F/E, 2/1) is the letter network, which needs training on checked
ND-100 code text - the same need as the chip types above.

Open: a cut that
separates touching digits (the slanted emptiest column with a higher ink limit, or the letter
network scored over cut positions as the sliding window `Slide` does for code boxes), and
lifting a code off a line it touches.

**Measured on five NORD-10 cards, 2026-12-10** (1057, 1056, 1041, 1042, 1026, each read by the
app with `analyse_page`; the key is `tools/recognition/data/hand-readings/nord-10/`, one reader by
eye, NOT checked by a person, so every figure is against a rough key):

- Position code right at 151 of 220 boxes (69 %): 1057 23/23, 1056 20/29, 1041 32/47,
  1042 48/69, 1026 28/52.
- Two kinds of wrong code, seen on every card but 1057:
  - the leading 1 of a two-digit column is lost or changed (15D read 5D, 14B read 4B, 16B read
    6B, 10A read 1A, 10D read 1D, 12D or 18D);
  - no code at all in a small gate box whose code is written INSIDE the box on two lines
    (19 over D, 12 over A, 16 over C, 4 over D): every such box was left empty.
- Chip type right at 14 of 198 boxes; 176 got no type. Most of those are gates, where the
  drawing writes no type and only the page's parts list can settle it; chips with the type
  written in the box: 6B read 7445 for 74S157, 4A read 7411 for 74155, 14B read 7411 for 74175,
  6B read 7417 for 74175, 9A read 7474 for 74174, 6B read 7410 for 74174 (a code or pin number
  taken as the type).

**First fix, 2026-12-10 (analyser version 3)**, measured with the explicit tests
`Nord10FiveCards_TheReadersCodesAndTypes_AgainstTheHandReadings` and
`Nord10Card1042_ThePiecesInGatesWithTheCodeInside`:

- Cause 1: in "number above letter" reading the number could be any single piece, and scores are
  averaged per piece, so "6" + "C" beat "16" + "C" whenever the thin 1 read less sure. Now the
  number is the whole run of digits on its line from its leftmost piece, stopping at a piece
  wider than it is tall (a part of the gate symbol). Alone: NORD-10 151 -> 151, 3094 63 -> 64,
  2A50 unchanged.
- Cause 2: the detector marks no code box at all inside many small gates (none at four 19D
  gates of 1042). Now a gate that is not a buffer, with no code from any code box, reads the
  inside of its own box. With it: NORD-10 151 -> 158 of 220 (no card worse), 3094 -> 65.
  Tried and taken out: reading the inside of every gate (164 on NORD-10, but on 2A50 it beat
  the code above the gate: 11B, 17A, 13A read 1B, 7C, 3B), and reading it for buffers too (the
  line drivers' pin numbers inside: 1042 48 -> 45).
- 2A50 (held out): every code the prototype gave is kept; 8 code-less gates get one: 1A, 1C, 1D,
  3B, 7B, 13E are chips of card 1050, 2D and 7C are not (wrong).

Still open: the lost leading 1 when the code is above or beside the symbol (14B read 4B,
15D read 5D), and the chip types.

**Second fix, 2026-12-10 (analyser version 4):** on NORD-10 cards the code of a chip is often
written inside its box (card 1026: 14B, 16B, 10B), where the detector marks no code box; a chip
now reads the inside of its own box too, competing on score. And because scores are averages
per piece, "4B" still beat "14B" by a hair: a code that is another with an extra leading digit
now wins when within 0.5 of its score. NORD-10 five cards 158 -> 166 of 220 codes right (no card
worse), card 3094 65 -> 74, 2A50: 1D -> 11D (right, checked on the drawing), 3D -> 13D (both
wrong: the box is the 13A line receiver with its code inside).
Tried after version 4 and taken out: reading each code box also widened left by 0.7 of its
height, for a leading 1 outside the detector's box - NORD-10 166 -> 154 (1057 23 -> 17), 3094
74 -> 57: the widened box takes in a neighbour's digit.

**Chip types from the parts list, 2026-12-10 (analyser version 5):** a gate has no type on an
ND drawing; the parts list in the page corner is read as a column of words that read as
catalogue types, and a gate without a type gets the one listed type whose gates are all of the
detector's kind (none when two fit, e.g. 7400 and 7438). Used by the app and the MCP tool when
the card has a chip catalogue. NORD-10 five cards: chip types right 14 -> 36 of 198. Still open:
on cards 1041 and 1057 no parts list is found; on 1056 the list is read without 7438, so 6A gets
74132; the other wrong types are type text read at the chip itself ("11" taken as 7411).
Version 6, same day: card 1041's list is read one word per line, count and "PK" and type run
together ("2PK7408"); the type after the PK is now used. Chip types right 36 -> 52 of 198 (1041
0 -> 16 of 17; 18D is a 7408 the detector calls an inverter, so it gets 7404). Card 1057 shows no
list words at all: its list ("3 pk 7406 (7416)", "1 - 74123", "3 - 74174", ...) is written
smaller than the signal names and the letter reader makes no words there; the larger-scale word
reading (PageAnalyser.WordsAtLargerScale) may reach it - not tried yet (open).
Version 7, same day: the list is also looked for among words read with the page 1.6 times larger
(PageAnalyser.WordsAtLargerScale); card 1026 finds 12 types so. Chip types right 52 -> 66 of 198.
Card 1056 right 7 -> 4 and wrong 7 -> 3: its list now holds both 74132 and 7438 (both NAND), so
its NAND gates stay empty - the earlier three right were lucky guesses on an incomplete list.
Telling 74132 from 7438 at a gate needs the symbol (a Schmitt-trigger mark) - open. Card 1057:
the larger reading finds only 74174 there - open. Card 1042: 8831 line drivers the detector
calls inverters get 7404 (14A, 16A, 18A) - open.
Also in version 7: a chip type made from two digits (a pin number "11" -> 7411, B6) counts only
when that type is on the page's parts list, and a lone "74" (a type whose rest was not read) never
becomes the 7474. Chip types wrong 13 -> 7, right stays 66 of 198.

**Tried 2026-12-10, not shipped: a network that reads the chip type from the box's picture.**
A small 3-layer network on 48x48 crops, trained on the five hand-read NORD-10 cards plus the
answer keys of book pages 61-63, 65, 66 (474 boxes, 45 types), each card held out in turn:
72 of 194 right with no limit; 109 of 194 when allowed only the card's true types; limited to
the parts lists the app really finds, its sure answers are still wrong more often than right
(90 % sure: 61 right, 75 wrong). Far below the parts-list rule (66 right, 7 wrong). Some pairs
cannot be told from the picture at all (7404 and 74S04 are drawn the same). Needs many more
checked boxes before it is worth trying again. Where untyped boxes are now (five cards): 31
8831 line drivers (no simple gate in the catalogue, so the list rule cannot match them), 15
7406 and 11 74S04 inverters (several inverter types on one list), 10 7438 NANDs, 9 8160 and
8 8097 chips.

**Version 8, 2026-12-10:** a gate the detector calls a buffer takes a listed type whose gates are
all buffers, or whose catalogue title says "line driver": an 8831 has no simple gate in the
catalogue (its outputs depend on enable inputs), but ND draws each channel as a buffer gate - on
the five cards the detector calls 31 of 32 drawn 8831 channels a buffer. Chip types right 66 ->
97 of 198, wrong 7 -> 8 (new: 1041 4A, an 8097 drawn as a buffer, gets 8831).

**Training material made by the app itself (2026-12-10).** The explicit test
`Nord10_HarvestTypedBoxes` reads all 239 NORD-10 card pages except the five hand-read cards and
1050, and writes every box the reader types (3563: 2495 gates, 1068 chips) to the folder named by
RECOG_HARVEST. A first network trained only on those (50 types, 48x48 crops), tested on the five
hand-read cards: sure at 90 % or more, 37 right and 22 wrong; of the 22, ten are 74S04 read 7404
(drawn the same, so only the parts list can tell), seven are 8831 (none in the training then) and
three 7438 read 7410. Not shipped. Next: harvest again with version 8 (it labels the 8831s), and
train on drawn shapes rather than types, the type then coming from shape + parts list.

**Version 9 (2026-12-10): a chip type network.** The harvest was run again with version 8 (3789
typed boxes, now with 178 8831s) and a network trained on drawn shapes (family letters taken out,
48 classes): `models/types-A.onnx`, described in `models/README.md`. Alone, at 90 % sure, it gets
63-67 of the five cards' boxes right and 5-8 wrong. In the reader it only types a chip or gate
that has no type yet, at 95 % sure or more, and on a page with a parts list only to a type on the
list (without that rule it gave 74S04 boxes 7404 and a 74132 7413, types the list does not have:
right 104, wrong 14). Five cards: chip types right 97 -> 100 of 198, wrong stays 8, the same 8;
2A50 holds; card 3094 does not change (its measure passes no catalogue). The explicit
`Nord10FiveCards` test writes each box's app type to the file named by RECOG_DUMP, so the
network can be measured together with the app's own types. Still open: the 8831s on 1042 the
detector calls "not" (they get 7404 from the list), 1041 18D, 1041 4A, 1057's small parts list.

## B41 - card 3004: chip types written on the drawing that the chip catalogue does not have (opened 2026-12-23)

The review tool refuses a type that has no `catalog/chips/<type>.json`, so these boxes on card
3004 (10 MB disk controller) are accepted with their position code and NO type; the comment on
each box names the type written on the drawing. Each needs its catalogue file, made from its
datasheet, and then the type set on the box.

 - 9403 (FIFO, 16 x 4): 10C, 8C, 10E, 8E on sheet 5A12.
 - 74LS299 (8-bit shift/storage register): 13G, 14H on sheet 5A12.
 - 74LS257 (quad 2-to-1 multiplexer, three-state): 12B, 11B on sheet 5A12.
 - 74LS158 (quad 2-to-1 multiplexer, inverting): 2G, 10G on sheet 5A11.
 - 74LS365 (hex bus driver): 15A on sheet 5A09, 17H on sheet 5A10.

Also open on 5A12: the gate with inputs CF, RSTAT and RFT (pins 9, 10, 11 to 8) has its position
written as "H" only, the digit is not legible on the scan, so the box has no code.

Card 3006 (Pertec magtape control, print 322606) has the same gap. Boxes accepted with code and
no type, the written type in the box comment:

 - 8837 (bus receiver): 22A, 24A, 25B, 24B on sheet 5A16.
 - 74LS367 (hex bus driver): 17E on 5A16, 2C on 5A44.
 - 74LS365 (hex bus driver): 16C on 5A16.
 - 74LS158: 10G, 2G on 5A44.
 - DS8838 (bus transceiver): 4A, 3B on 5A44.
 - 74S288 (32 x 8 PROM, the device ident): 5E on 5A44.
 - 9403: 10C, 8C, 10E, 8E on 5A45.
 - AMD 74LS299: 13G, 14H on 5A45.
 - 74LS257: 12B, 11B on 5A45.

Sheet 5A45 of card 3006 has the same chips at the same positions as sheet 5A12 of card 3004
(FIFO, address counters, status register). On the 3006 scan the CF/RSTAT/RFT gate is written
"10 H". NOT VALIDATED that the 3004 gate is also 10H: the two are different scans.

## B42 - page analyser runs out of memory on card 3010 sheet 5A35 (opened 2026-12-23)

Card 3010 (floppy + 4 terminal interface), source page 4 = sheet 5A35 print P, ND-100 binder
page 43, rendered at 300 dpi (3496 x 2448). Every analyser entry point fails on this page:

 - CLI `retroschematic premark-boxes sheets/nd-100/3010-n-100-floppy-4-terminal.rsc` prints
   `Out of memory.` after keeping sources 1-3 and writes nothing;
 - MCP `analyse_page` source 4 and `premark_review_boxes` return only "An error occurred".

Measured when it failed: 30.9 GB of 127.7 GB physical memory free, so it is not the machine.
The page has a large area of scan speckle on its left half; NOT VALIDATED that this is the
cause. Sources 1, 2, 3 and 5 analyse normally (source 5: 350 finds in 17 s).

Effect: premark stops at page 4, so pages 4 AND 5 of card 3010 have no review boxes, and the
card cannot be reviewed to the end. Two defects to fix: the analyser on this page, and
premark giving up on every later page when one page fails. The MCP error also hides the
message the CLI shows.

## B43 - review: accepting a gate box keeps the reader's wrong chip type, and it cannot be cleared (opened 2026-12-23)

When the page reader guesses a chip type for a gate box (for example 75154, 74157, 7417 or
8835 - the type of a chip it read nearby), `set_review_box` with state `accepted` and a new
position code keeps that guessed type. Passing `type` as an empty string is ignored: the box
still reports the old type. So an accepted box can carry a type that the drawing does not show.

Seen on card 3013 (sheet 5A48, source 5): boxes 205 (20A), 208 (20A), 238 (27G) and 243 (27G)
are accepted LS gates but report type 75154. Earlier pages of the same card have more of the
same kind (for example 114, 176, 186, 193, 211, 214, 228); not yet counted one by one.

Effect: the review feeds training with a wrong type on these boxes, and anything built from
the accepted boxes would get a wrong part. Fix: a way to clear the type in `set_review_box`
(and in the review panel), and decide whether a new position code should drop a type the
reader took from a different chip.

## B44 - RetroSchematic window grows to 27 GB during a long review session (opened 2026-12-23)

Measured: one RetroSchematic window (Debug build, started 16:04) open on card 3022 for about
three and a half hours of review through the MCP (open_sheet, set_review_box, add_review_box,
save_sheet; roughly 300 verdicts) held 25.7 GB private memory at 19:40. Windows low-memory
events logged it at 15.9 GB (17:07), 22.7 GB (18:35), 26.7 GB (19:18) and 27.7 GB (19:39);
each of the last four was followed by the WSL machine on the same PC being killed. It was closed
and restarted to free the memory.

Cause: not measured yet. Open - find what the window keeps per verdict or per page (rendered
page images, undo steps, photo checks) with a memory profile on a repeat of the same work.
Until then the review session restarts the window when it passes a few GB.

Second measurement, same day: the window started at 19:40 after that restart held 4.6 GB private
memory at 21:57, after about 2 hours 15 minutes on card 3043 (pages 4 to 6: roughly 170 verdicts,
about 50 added boxes, 4 saves) and opening card 3044 with 10 photos and 5 pages. Running the page
analyser once more on one page (21 seconds) did not raise it (4.62 GB before, 4.52 GB after), so
one page analysis is not what grows it. Still not measured: verdicts, added boxes, saves, photos.

Third measurement, same day, and the first with a named trigger: the same window stood at 3.8 GB
after card 3044 (five pages, about 370 verdicts). Then card 3101 was opened, its board imported
(4 photos) and five drawing pages of 5822 x 4143 pixels added (600 dpi renders), and
`premark_review_boxes` was called. The call did not answer within 120 seconds; at that point the
window held 24.6 GB private memory and the PC stood at 141.4 GB of its 143.7 GB commit limit.
Cancelling the call did not stop the work in the window: 20 seconds later it held 25.3 GB and was
still using processor time. The window was closed by its process number; commit fell to 116.9 GB.
So marking the chips on five large pages takes more than 20 GB. Not measured: how much one such
page takes, and whether the earlier 27 GB case was the same thing (card 3022's pages).

Same card again in a fresh window, pages rendered at 400 dpi instead (3881 x 2763 pixels): the
window held 1.0 GB before `premark_review_boxes` and 3.7 GB after; the call answered well inside
its 120 seconds with 218 boxes. So the memory use depends strongly on the page size: about 2.25
times the pixels took more than nine times the memory and did not finish. Cause in the code: not
looked at yet.

Fourth measurement, same day: the page count is a trigger too. Card 3202 has 50 drawing pages of
4678 x 3312 pixels (400 dpi, the usual size). A fresh window held 4.0 GB after cards 3101, 3106
and 3112 (17 pages marked). `premark_review_boxes` on the 50 pages did not answer in 120 seconds.
Samples every 10 seconds from about 2 minutes 20 seconds into the call: 7.4, 8.7, 9.3, 10.5,
20.2, 20.0 GB, with the PC at 136.1 GB of 143.7 GB commit at the last one. The window was closed
by its process number (commit fell to 115.6 GB). Card 3202 is saved with its 50 pages and has no
review boxes: the app cannot mark the chips on a 50-page card on this PC until this is fixed.

## B45 - board import refuses a whole board when the catalogue names one photo that is not on disk (opened 2026-12-23)

Measured on card 3027 (board 322627): `import_board_from_catalogue` with the catalogue's `pcb.json`
and key 3027 answers "Refused: The catalogue photo (catalogue folder) 322627-Component Side - PCB
Version C.jpg is not there." The folder holds only the Version F component and solder photos
(and MetaData.json). The catalogue entry names a Version C photo that was never downloaded.

Effect: the board facts and the two photos that do exist cannot be imported at all, so step A
of the import recipe (docs/IMPORT-WORKFLOW.md) stays open for the card.

Open: the import needs a way to bring in the board facts and every photo that is there, and to
report each missing photo by name, instead of refusing the whole board.

## B46 - card 3033 (ND-100 CPU, CX version): no drawing pages in the local scans (opened 2026-12-23)

Searched for the 3033 logic diagrams before importing the card:
- The ND-100 diagrams binder (Gandalf scan, 337 pages): the inventory in
  `docs/LIBRARY-INVENTORY.md` lists no 3033 pages. The title blocks of pages 1-39 and 154-160
  were read; none names 3033 (pages 6-16 are the 3002 CPU, 17-34 are 3003-3009).
- The owner's document folder holds `cx.pdf` (a one-page cover, "CX-Option") and
  `mc-cx-600.pdf` (76 pages of CX microprogram listing). Neither has logic diagrams.
- The local sintran.com mirror names 3033 only in system generation records, not as a drawing.

Effect: step 1 of the import (drawing pages, then review boxes) cannot start for 3033. The card
keeps its board facts, parts and I/O description and stays without pages until a scan of the
3033 diagrams is found.

B45, second case (2026-12-23): card 3041 (board 322671) is refused the same way - the catalogue
names `322671-Component Side - PCB Version J.jpg`, which is not in the catalogue folder for 322671.

## B47 - wiring a card needs one MCP call per pin: no way to wire a whole page (opened 2026-12-23)

Card 3041 (ST-506 disk controller): all 388 review boxes on its six pages are checked, but
check_sheet reports 0 parts, 0 signals, 0 pins. To wire it with the app's own tools, every
checked box must first become a part (accept_find, one call per find, after a fresh
analyse_page), and then every pin needs its own connect_pin_on_page call. Card 3041 has
about 130 chips and 260 gates, so roughly 2,500-3,000 calls - for one card, with 199 cards to go.

What is missing: a tool that turns a page's checked review boxes into parts in one step, and a
wire tracer that connects the pins it follows on the drawing (with each connection marked
inferred so the review can check it), or a review panel for wires the way there is one for chips.
Until one of those exists, the cards are left with checked boxes and no wiring; their
check_sheet passes only because they are empty.

B45, third case (2026-12-23): card 3043 (board 322673) is refused the same way - the catalogue
names `322673-Component Side - PCB Version B.jpg`; the catalogue folder for 322673 has versions C, G and L only.

## B48 - no command names a card's board grid, so the photo steps of the import recipe cannot run (opened 2026-12-23)

Import recipe step A2 ("Name the board grid", `pcb.generation` in the card file) has no MCP tool:
`set_board_info` writes the board section only, and no tool or named window command writes
`pcb.generation` (searched the source: only the CLI and the window READ it). `import_steps` shows
A2 as Open with `ui.file.board-info`, which is a dialog a person fills in.

Without the grid a photo chip gets no position code, so steps A3 (corners), A4 (find the chips on
the photos), C7 and C8 (hold the photos against the drawing) give nothing. Cards imported in the
December 2026 reading round that have photos but no grid named: 3010, 3013, 3015, 3018, 3019,
3020, 3022, 3023, 3027, 3044.

Also open for each of those cards: WHICH of the three ND-100 number generations in
`catalog/boards/nd100-card.json` the board has. That is a measurement on the photo (B39), not a
guess from the card number.

Wanted: an MCP tool (and the same named window command) that sets `pcb.template` and
`pcb.generation`, and a measured way to pick the generation from a photo with corners set.

## B49 - card 3095 (ND-110 CPU with memory management): no drawing pages in the local scans (opened 2026-12-23)

Looked for the logic diagram of print 3095 and did not find it:

- no file with 3095 in its name in the local document scans, the OCR output folder or the
  network archive (file name search, 2026-12-23);
- "ND-06.026.1 EN ND-110 Functional Description" (274 pages) names print 3095 only for its switch
  settings (appendix C.2, figure 71) and its jumper area at position E 35. It has no logic diagram
  of the card;
- the archive's ND-110 folder holds the instruction set, the microprogrammer's guide, the
  microprogram listing and operator guides, no drawings;
- "Tab 03 Logic Diagrams.pdf" (153 pages, no text layer) is the ND-100 logic diagram binder. 14 of
  its pages were looked at (1, 2, 3, 40, 80, 100, 110, 120, 130, 140, 148, 150, 152, 153): all are
  ND-100 cards and cables (3009, 3018, megalink, memory, panel control, cable drawings). The other
  139 pages were not looked at.

The card file `sheets/nd-100/3095-n-110-cpu-mm.rsc` stays without pages. Needed: a scan of the
3095 logic diagram.

## B50 - cards 3096 (Octobus MPM line driver) and 3109 (MPM line driver): no drawing pages found in the local scans (opened 2026-12-23)

Looked for the logic diagrams of prints 3096 and 3109 and did not find them:

- no file with 3096 or 3109 in its name in the local document scans or the OCR output folder; the
  network archive has only the two board photos of 3109 (component and solder side, version A);
- "ND-10.004.01 MPM 5 Technical Description" (102 pages) describes a line driver module, but that
  is print 5154 (part 324354), another card;
- "ND-05.017.01 ND-5000 Hardware Maintenance" (292 pages) and "ND-05.020.01 ND-5000 Hardware
  Description" (367 pages): a search of the text layer of every page for 3096, 3109 and "logic
  diagram" gave no hit. The pages themselves were NOT looked at, and the text layer of a drawing
  page cannot be trusted, so this does not prove the drawings are absent from those two manuals.

The card files `sheets/nd-100/3096-n-100-octobus-mpm-line-driver.rsc` and
`sheets/nd-100/3109-n-100-mpm-line-driver.rsc` stay without pages. Needed: a scan of each logic
diagram, or a look through the drawing pages of the two ND-5000 manuals.

B45, fourth case (2026-12-23): card 3106 (board 324006) is refused the same way - the catalogue
names `324006-Component Side - PCB Version C.jpg`, which is not in the catalogue folder for 324006.
Card 3106 has its six drawing pages and its review boxes, but no board facts and no photos.

## B51 - cards 3105 (8-terminal telex interface), 3107 (8 terminal) and 3111 (8-terminal interface with FIFO): no drawing pages found in the local scans (opened 2026-12-23)

Looked for the logic diagrams of prints 3105, 3107 and 3111 and did not find them:

- no file with one of the three numbers in its name in the local document scans, the OCR output
  folder or the network archive (file name search, five folder levels deep);
- the file names of the device manuals in the ND-11 and ND-12 folders of the local scans name no
  terminal interface manual. Four files with number-only names were opened: ND-110017-A1,
  ND-110230-A1 and ND-110326-A1 (4 pages each; looked at: product sheets for a magnetic tape drive, an optical disk drive and a SCSI fixed disk drive, no drawings) and ND-12.023
  (General Purpose Interface Bus, text search: none of the three numbers);
- "ND-06.026.1 ND-110 Functional Description" has a figure "The 8-Terminal Interface (3107)" in
  its switch-setting appendix (list of figures, page 220). That is a switch drawing, not the
  logic diagram.

The three card files stay without pages. Needed: a scan of each logic diagram.

## B52 - card 3108 (PIOC 256): no drawing pages found in the local scans (opened 2026-12-23)

Looked for the logic diagram of print 3108 and did not find it:

- no file with 3108 in its name in the local document scans, the OCR output folder or the network
  archive;
- the PIOC manual ND-02.003.01 exists in four files. The hardware reference manual (108 pages) and
  its 9-page drawings extract hold the logic diagrams of print 3101 (board 324001, card F, print
  E) - those are now card 3101's pages. The pre-release manual of April 1982 (98 pages) also holds
  print 3101 (board 324001, an earlier card letter; title block read on PDF page 25); that scan is
  sharper than the one stored for 3101. The 11-page pre-release file has hand sketches only;
- "ND-12.023.02 General Purpose Interface Bus" mentions the number 3108 once in its text; the
  place was not read.

The card file `sheets/nd-100/3108-n-100-pioc-256.rsc` stays without pages. Needed: a scan of the
3108 logic diagram.

## B53 - cards 3201, 3204, 3205 and 3206 (SCSI and floppy controllers, boards 350001, 350004, 350005, 350006): no drawing pages found in the local scans (opened 2026-12-23)

Looked for the logic diagrams of prints 3201, 3204, 3205 and 3206 and did not find them:

- no file with one of the four print numbers or board numbers in its name in the local document
  scans, the OCR output folder or the network archive;
- the only SCSI controller drawing set found is "ND-350007-A1-EN Schematic Circuit Diagrams"
  (24 pages), which by its number is board 350007, card 3207 - already a card of its own. Its
  pages were not looked at again for this entry;
- "ND-12048-1 ND-100 SCSI Reference Guide" (100 pages, all pages looked at as a contact sheet):
  text and tables only, no drawings. Its text names 3201 and 3204;
- "ND-40385-1" (34 pages, all looked at as a contact sheet) is a system description manual with
  block figures, no logic diagrams;
- "ND-14001-1 Domino Standard Hardware Description" (160 pages): a search of the text layer for
  the print numbers, the board numbers, "logic diagram" and "circuit diagram" gave no hit. The
  pages were not looked at.

The four card files stay without pages. Needed: a scan of each logic diagram, or word that one of
them is drawn on the 3207 sheets.

B45, fifth case (2026-12-23): card 3202 (board 350002) is refused the same way - the catalogue
names `350002-Component Side - PCB Version C.jpg`, which is not in the catalogue folder for 350002.
Card 3202 has its 50 drawing pages, but no board facts from the catalogue and no photos.

## B54 - a gate box a person adds keeps its symbol only in the comment, and a new comment wipes it; an exclusive-OR has no symbol name (opened 2026-12-24)

Found on cards 1003 and 1005, the first cards where gate boxes were added through `add_review_box`.

- `add_review_box` stores the symbol of an added gate box in the comment (`kind: nor`); the box has
  no `gate` field. `set_review_box` with a new comment then replaces the whole comment, and the
  symbol is gone with no warning. Four boxes on 1003 and one on 1005 lost it that way; the build for
  9dc2c99 went red on `EveryNord10Card_HasItsChipBoxesPremarked`. The comments were written again
  with the symbol first, and that test now asks an added gate box for the symbol in its comment.
- The symbol names are nand, nor, not, and, or, and-or-invert, buffer and other. An exclusive-OR
  (74S86, the box with a plus) can only be stored as `other`, the same as the finder stores it, so
  nothing learned from the review can tell an exclusive-OR from any other odd symbol.

Needed: the symbol of an added gate box in its own field, set by a parameter of `add_review_box`
and `set_review_box` and kept when the comment changes; and a symbol name for exclusive-OR, in the
review, the finder's classes and the training export together.

## B55 - the review refuses the position code 17I (row letter I) that card 1108 has (opened 2026-12-24)

Found on card 1108 (remote byte, sheet 4A08, drawing 1108 C and D part B). The drawing has a row of
dashed optocoupler frames with the position codes 17A, 17B, 17C, 17D, 17E, 17F, 17G, 17H, 17I and,
on revision C, 17J. So this card uses the row letter I.

- `set_review_box` with the code `17I` answers "'17I' is not a position code (such as 5E or
  4-5CD)". The same call with 17H and with 17J is accepted.
- The two boxes round the frame 17I (one on page 2, one on page 4) are therefore stored with no
  position code; their comment says which frame they are.

Not looked at yet: where the rule sits and whether it is the row letter I as such (the ND-100 grid
has no row I) or something else in the code text.

Needed: a position code with the row letter I is accepted on a card whose drawing uses it; then the
two boxes on card 1108 get their code.

## B56 - the web page (RetroSchematic.Browser): stripping unused code still warns about Avalonia's data grid (opened 2026-12-24)

A browser build has the code nothing uses stripped out of its libraries ("trimming"). It makes the
download smaller, and .NET refuses to compile the program ahead of time without it ("AOT is not
supported without IL trimming (PublishTrimmed=true required)"). Ahead-of-time code is what makes the
page fast. The stripping step cannot follow code that reaches things through reflection, and warns.

When the page was first published, on 2026-12-24, it warned about two libraries:

- `RetroFrame.Avalonia`, `ThemeManager.LoadAppColourFiles` and four more calls: the theme and colour
  files were read and written with `JsonSerializer` through reflection (IL2026). **Fixed the same day
  in the RetroFrame repository** (its commit `28af4eb`, on its branch `avalonia-12`): the compiler now
  writes that JSON code (`ThemeJsonContext`), and RetroFrame's own build has the check on
  (`IsTrimmable`), where it failed on exactly those five calls before the fix and is clean after it.
- `Avalonia.Controls.DataGrid` 12.1.2 (the newest version on 2026-12-24),
  `TypeHelper.GetPropertyOrIndexer`: finds a row's properties by their names (IL2070). **Still open.**
  The cause is in the Avalonia package and cannot be fixed here.

What is done about it in this repository (2026-12-24):

- `PublishTrimmed` and `RunAOTCompilation` are on in `RetroSchematic.Browser.csproj`.
- `RetroSchematic.Model` and `RetroSchematic.Render` have `IsTrimmable` on, so the compiler checks
  our own code for the same kind of fault at every build, as an error. Both are clean.
- Every library's findings are reported one by one and are errors, except this one library: the
  target `OneWarningForTheDataGrid` in the project file makes the data grid's findings one line,
  IL2104, which is let through as a warning (the reason is written beside it). Tried both ways on
  2026-12-24: with the exception the publish passes and prints that one warning; with the exception
  pointed at a name that does not exist, the same four IL2070 findings stop the publish. So a
  finding in any other library, RetroFrame included, cannot pass unseen.
  The page has no data grid in it: no file of the project and none of the desktop files it links
  names one, and RetroFrame only loads its style rules for one (checked by search, 2026-12-24). So
  the warned method is not run by the page as it is today.

Still open: **the data grid warning.** It goes when a version of `Avalonia.Controls.DataGrid` has
that method marked for the stripping step, or when RetroFrame stops bringing the package into a page
that has no grid. Until then: a data grid put into the page later must be tried in the stripped
page before it is trusted.

Good to know when a publish fails: the ahead-of-time publish ends with the tool `wasm-opt`, which
needs several GB of free memory. On 2026-12-24 that step died four times in a row (exit code
3221226505) while the development machine had about 5 GB of commit memory free; the free memory was
logged falling from 5.7 GB to 147 MB in the seconds before one of them died. Limiting the tool to
one processor core (`BINARYEN_CORES=1`) did not help. With 33 GB free the same publish went through
(8.6 minutes). In the same hour a full test run failed in seven tests for the same reason (Java,
the picture decoder and .NET each said they could not get memory) and passed with memory free.

Measured on 2026-12-24 in a headless Chrome on the development machine. "Read and laid out" is from
the page's own status line; the sizes are of exactly the program files the page loaded.

| Build | Program files | As they are | gzip | Card 1050 read and laid out (184 KB, 5233 drawing steps) |
|---|---|---|---|---|
| Every library whole, run step by step (the first page) | 209 | 42.2 MB | 15.9 MB | 9.8 s |
| Stripped, run step by step (`-p:RunAOTCompilation=false`) | 52 | 19.1 MB | 7.0 MB | 6.9 s |
| **Stripped, compiled ahead of time (the project's settings now)** | 52 | 44.2 MB | 13.6 MB | **1.4 s** |
| The command-line program on the same machine, whole run | - | - | - | 1.4 to 1.6 s |

Card 3207 (1.1 MB, page 1): 3.1 s with every library whole, 0.8 s in a first ahead-of-time build
made the same day, 1.0 s for the whole command-line run.

In the stripped, ahead-of-time page these were seen to work: the card picker, the drawing, the three
lists, the Details panel, the frame and the theme, a board photo with its chip boxes, a pick on the
photo. An ahead-of-time publish takes 9 to 10 minutes (the step-by-step one about 2).

## B57 - the web page (RetroSchematic.Browser) has no PDF reader: PDFium's browser package cannot be linked with Avalonia's drawing engine (opened 2026-12-24)

`RetroSchematic.Render` shows a PDF page through the PDFtoImage package. Its browser build brings
`Sungaila.PDFium.BlazorWebAssembly` 134.0.6982: PDFium as a native library (`pdfium.a`) and a build
setting, `WasmEnableExceptionHandling=false`, that puts the whole page on the older way of
handling errors in native code. Avalonia 12.1.3 draws with SkiaSharp 3.119.4, whose browser library
is built for the newer way. The link then fails:

    error : undefined symbol: __wasm_longjmp

Measured with `llvm-nm` on the three native libraries in the link: `pdfium.a` asks for
`emscripten_longjmp` (the older way), `libSkiaSharp.a` asks for `__wasm_longjmp` (the newer way),
`libHarfBuzzSharp.a` for neither.

So the browser project names the PDFium package with its assets left out: no PDF library and not
that setting. A sheet page that is a PDF gets a message in the page ("... is a PDF page; this page
shows pictures only so far"). Every page of every card in `sheets/` is a PNG or JPG picture today
(checked 2026-12-24: the folder holds no `.pdf` file), so no card loses a page by this.

Needed, before a card with a PDF page is put on the web page: a PDFium browser library built for
the newer way, or the build makes a picture of every PDF page for the web copy of the data.

## B58 - the web page (RetroSchematic.Browser) cannot be built for .NET 11: SkiaSharp's browser library has no build for its tool chain (opened 2026-12-25)

The repository's programs were moved to .NET 11 on 2026-12-25 (`Directory.Build.props`). The web
page was moved with them and its publish then failed in the link step:

    error : undefined symbol: saveSetjmp
    error : undefined symbol: testSetjmp

What was measured:

- .NET 11 links a web page with Emscripten 6.0.2 (the folder name of its tool pack, and the paths
  in the publish log). .NET 10 used 3.1.56.
- Avalonia 12.1.3 draws with SkiaSharp 3.119.4. Its browser package holds `libSkiaSharp.a` built
  for Emscripten 2.0.23, 3.1.7, 3.1.12, 3.1.34 and 3.1.56, and the link took the 3.1.56 one.
- `llvm-nm` on that file: it asks for `saveSetjmp` (9 places) and `testSetjmp` (9 places).
  `libHarfBuzzSharp.a` 8.3.1.3 asks for neither.
- On nuget.org the same day: SkiaSharp.NativeAssets.WebAssembly 4.159.0 holds a build for
  Emscripten 6.0.2, but Avalonia.Skia asks for SkiaSharp 3.119.4 up to its newest version, 12.2.2.

So the page stays on .NET 10 (`net10.0-browser`), built with the .NET 11 SDK and the tool set
`wasm-tools-net10`, as it was before the move. `RetroSchematic.Model` and `RetroSchematic.Render`
are built for both .NET 11 and .NET 10, because the page uses them. Putting SkiaSharp 4 under an
Avalonia that was built for SkiaSharp 3 was not tried: Avalonia does not offer that pairing.

Needed: an Avalonia whose drawing package asks for a SkiaSharp with a browser build for .NET 11's
tool chain. Then: `net11.0-browser` in the page's project, `wasm-tools` alone in the Web page
workflow, and the second target taken out of the two libraries again.
