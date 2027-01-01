# The netlist file format, version 1

(Versions 2 and 3 are further down: "Format version 2: blocks" and "Format version 3: pages".
Every version is still read.)

One JSON file describes one sheet of an ND card drawing: the chips on it, the gates inside
the chips, and the signal lines (nets) between their pins. Every converter (KiCad, Logisim,
EDIF), the renderer and the viewer read this file and nothing else.

The schema is `schema/nd-netlist-1.schema.json`. The first sheet written in it is
`sheets/nord-10/1050-sync-modem-buffer.rsc`.

## File endings

A sheet is stored in one of two endings; the content is the same JSON either way.

| Ending | What is in the file |
|---|---|
| `.rsc` | the JSON as plain UTF-8 text (no byte-order mark). Saving writes this unless `.rsx` is chosen. |
| `.rsx` | the same JSON zipped: a normal zip archive whose first entry is `sheet.json`, compressed with deflate, with the JSON as UTF-8 text inside. The sheet's source pages and board photos are stored beside it as `sources/NAME` and `photos/NAME` (see "Board, sources, photos, switches"), so one file carries everything. No other entries. |
| `.json` | the old ending, plain text like `.rsc`. Still read; renamed sheets in `sheets/` use `.rsc`. |

A reader goes by the content, not the name: a file starting with the zip header bytes `PK 03 04`
is opened as a zip and its `sheet.json` entry is read; anything else is read as text (a UTF-8
byte-order mark is skipped). The writer picks by the name: a path ending in `.rsx` is zipped,
every other path is written as text. The chip, signal and connector catalogues under `catalog/`
are not sheets and stay `.json`.

On Windows, File > "Open .rsc/.rsx files with RetroSchematic" makes both endings open in the
program on a double-click, for the current user only (keys under
`HKEY_CURRENT_USER\Software\Classes`: `.rsc` and `.rsx` name `RetroSchematic.Sheet`, whose
`shell\open\command` runs the program with the file). The menu item below it takes that away
again.

## The version rule

The file starts with:

```json
{ "format": "nd-netlist", "formatVersion": 1, ... }
```

- A change that an old reader can safely ignore (a new optional field) keeps the version.
- A change that an old reader would get wrong (a field renamed, removed, or with a new
  meaning) raises the version, gets a new schema file, and every converter is updated.
- A reader refuses a file whose `formatVersion` it does not know. It never guesses.

## How sure a reading is

Every part, gate and pin carries `confidence`:

| Value | Meaning |
|---|---|
| `read` | read off the drawing |
| `inferred` | worked out from the drawing plus something else (a pinout, a datasheet, the driver's values); `note` says what |
| `open` | not known. Kept in the file, never dropped |

The mark sits on each pin, not on the whole net, because one end of a wire can be clear on
the scan while the other is smudged.

## Fields

| Field | What it is |
|---|---|
| `sheet` | the drawing: id (`2A50`), title, machine (free text), `bus` (`nord-10`, `nd-100`, `nd-500` or `unknown`: which machine bus the card is for; it picks the bus-signal and connector catalogues, a NORD-10 sheet never uses the ND-100 ones and the other way round; `nd-500` is a card of the ND-500 CPU crate, whose backplane has no signal catalogue yet; missing reads as `unknown`, shown as a warning), `company` (from the title block), drawing dates (`drawn`, `updated`), and `source` (`document`: the document file in `docs/sources/`; `pdfPage`; `image`: the page drawn out as a picture, a path relative to `src/`) |
| `parts[]` | one chip: `ref` = its position on the board as printed on the drawing (`13D`, `7-8C-D`), `type` (`7442`), `function`, `confidence`, `note`, optional `position`, optional `turned` (true: drawn turned round, mirrored left to right, by hand; false: never turned; missing: the layout decides - it turns a chip whose line pins face away from their connector box; the hand choice wins; chips only, 2026-11-29) |
| `gates[]` | one gate inside a part: `id` (`11D/1`), `part`, `kind` (`nand`, `nor`, `not`, `and`, `or`, `buffer`, `and-or-invert`, `other`; `and-or-invert` is the 7450/7451 gate: the inputs are taken in pairs in the order listed, each pair is ANDed and the output is the NOR of the pairs), `inputs` and `output` as pin numbers, optional `position`, optional `place` |
| `nets[]` | one signal: `name` as on the drawing without subscript, `active` (`high` = subscript 1, `low` = subscript 0, `none`), `pins[]`, `note` |
| `nets[].drive` | what drives the line: `totem-pole` (normal TTL output), `open-collector` (outputs that can only pull low; several may share the line, which then needs a pull-up and is the AND of them), `open-collector-high-voltage` (open collector whose output may be pulled up above 5 V - 7406/7407 up to 30 V, 7416/7417 up to 15 V; the pull-up voltage goes in `pullUp`), `three-state` (bus driver that can switch off), or `none`. Absent means not read yet |
| `nets[].driveConfidence` | how sure the `drive` value is |
| `nets[].pullUp` | for an open-collector line: the pull-up as written on the drawing, or `open` |
| `nets[].pins[]` | `at` = `<part ref>.<pin>`; `P.<n>` = backplane pin and `F.<n>` = front connector pin, the connector not known yet; `P.<letter>.<n>` / `F.<letter>.<n>` (such as `P.A.32`) when the connector is known - a card can have several edge connectors, and the drawing shows the pin as `A.32`; pin 0 is allowed on a connector; plus `confidence` and `note` |
| `position` | on a gate: where the gate is drawn on the sheet, in millimetres from the top left of the scan. On a part: where the top left corner of the chip's frame is drawn, same units; the editor writes it when a chip is placed or moved. Optional on both: absent means not measured, and the renderer lays it out itself (a part with no position but measured gates gets a frame round its gates; otherwise it sits at its board position) |
| `gates[].place` | optional (2026-11-29): the gate is drawn on its own, moved by hand away from its chip's frame. `{x, y}` is the top left of the gate symbol in millimetres (6 drawing units to the mm) from the drawing's top left, the same as a part's `position`, and moves right with the board grid when a connector box stands on the left. The gate is drawn there with its chip's board position over it, its pin lines and pin numbers; the frame holds the other gates. Not the same as `position` (measured on the scan, only used to place a frame). Alt and drag a gate in edit mode writes it; dragging a gate already on its own moves it again. Moving the chip leaves the gate where it is. A chip keeps at least one gate in its frame. Drawing only |

A pin reference splits at its LAST dot, so a part ref such as `7-8C-D` is fine.

## Checks a reader makes

- `format` is `nd-netlist` and `formatVersion` is known.
- Every gate names an existing part, and every pin reference names an existing part or `P`/`F`.
- No pin is in two nets.
- A part keeps at least one gate with no `place` (in its frame).
- Part refs and gate ids are unique.

## Supply signals of a card

```json
{ "name": "AVC", "active": "none", "supply": true, "pins": [ ... ] }
```

`nets[].supply` (optional, added 2026-11-28) marks a signal that is a supply on this card but is
not one of the fixed supply names (+5V, 5V, GND, 12V, +12V, -12V, 5VSTBY): AVC on card 3207, a
5.6 V the card makes itself. Power and ground pins may sit on such a signal. In a card's reading
files the line `supply NAME [what it is]` says the same, card wide (docs/3207-readings/README.md),
and writing the sheet from the readings sets the field.

## File stamp

```json
"file": { "revision": 12, "modified": "2026-11-28T05:10:00Z" }
```

Right after `formatVersion`, in every version. `revision` goes up by one on EVERY save, by every
program that writes a sheet file (the app, the command line and the MCP server, all through
`SheetEditor.Save`, and `tools/card-readings.py`); `modified` is the time of that save, UTC. A
file written before 2026-11-28 has no stamp; its first save adds revision 1. The stamp counts
saves of this file. It is not ND's drawing revision (that is `sheet.updated` and the board's
version). A new program that writes sheet files must raise the stamp too.

## Optional fields added within version 1

- `nets[].drive`, `nets[].driveConfidence`, `nets[].pullUp` (2026-11-23). Older files without them
  are still valid: the drive of their lines is simply not read yet.
- `layout.wires` (2026-11-23): wire paths fixed by hand. Drawing only - it never changes what is
  connected. One entry per signal: `net` (its name), `active` (its level, needed when two signals
  share a name, as BD15 with subscript 0 and with 1 do on 2A50), and `branches`. Each branch is a
  list of points in whole mm from the top left, every piece level or upright. The first branch
  joins two of the signal's pins; each later one runs from one more pin to the wire before it.
  An optional `join` (2026-11-29, format versions 2 and 3) lists pins of the signal (such as
  `U1:DATA.0`, a block port end) that the branches do not reach: the program keeps the branches
  and routes only those pins onto them. Make block writes it when it keeps the outside part of a
  path that crossed the new block's edge. A pin missing from the branches and not in `join`
  makes the path unused, as before.

  ```json
  "layout": { "wires": [ { "net": "CLK", "active": "high",
    "branches": [ [ {"x": 60, "y": 40}, {"x": 80, "y": 40}, {"x": 80, "y": 70} ] ] } ] }
  ```

  A program reading the file keeps a stored path exactly when it still obeys every routing rule
  (see "How a sheet is drawn"). When it does not - most often because a chip was moved onto it -
  the path is not used, the signal is routed afresh, and the program says why; the stored path
  stays in the file until it is changed or cleared.

- `layout.buses` (2026-11-23): virtual buses. Drawing only - a bus never changes what is
  connected; the nets list reads the same with or without it. One entry per bus: `name`, `path`
  (points in whole mm, every piece level or upright; empty = not drawn yet) and `members`
  (`net` and, when two signals share a name, `active`). A signal is on one bus at most.

  ```json
  "layout": { "wires": [], "buses": [ { "name": "BD_0",
    "path": [ {"x": 122, "y": 55}, {"x": 122, "y": 220} ],
    "members": [ {"net": "BD0", "active": "low"}, {"net": "BD1", "active": "low"} ] } ] }
  ```

  A bus is drawn as a line thicker than a wire and thinner than a chip frame, with its name at
  its start. Every drawn pin of a member leaves with a wire that ends one grid step beside the
  bus and joins it with a 45-degree piece; the signal's name and its 0/1 subscript are written
  at that entry. A stored bus path that crosses a chip, a text or a label is not used: the bus
  is routed afresh between its two ends and the program says why. A pin that cannot reach its
  bus keeps its ordinary net label, and that is reported too.

- `layout.labels` (2026-11-29): name labels placed by hand. Drawing only - it never changes what
  is connected. A signal's name label is drawn at each of its pins that has no wire (a chip pin,
  a connector pin, a block box's port end), so a place belongs to one pin. One entry per pin:
  `net` (the signal's name), `active` (its level, as in `layout.wires`), `pin` (such as `11D.3` or
  `P.12`), and `x`, `y`: where the label starts, in whole mm from the top left. A line runs level
  from the pin end to `x`, then upright to `y`; the diamond and the name follow outwards. On every
  level (the top and each block's `layout`); on a card with pages the place is on the page its
  pin is drawn on, so it needs no page of its own.

  ```json
  "layout": { "wires": [], "labels": [ { "net": "CLK", "active": "low", "pin": "11D.3", "x": 96, "y": 42 } ] }
  ```

  A program reading the file uses a stored place when it is free: it lies outwards from the pin
  (not on the chip's side of the pin end), on the sheet, and the label and its line cross no chip,
  block box or connector box, no text, no other pin end and no other label's room. Otherwise the
  label is drawn at its pin as usual and the program says why. A place whose pin is no longer on
  that signal, or whose signal now has a wire there, is not used either (and the program says
  so); like a stored wire path, the entry stays in the file until it is changed or cleared. The
  reader checks that each entry names a signal and a pin, that a pin is placed once at most on a
  level, and that `x` and `y` are whole numbers.

- `nets[].description`, `nets[].descriptionSource`, `nets[].function` (2026-11-23): what the
  signal does, in plain words, and where that came from. A description is only ever what a
  source says; a signal no source explains has none. `descriptionSource` holds `kind`
  (`drawing`, `manual`, `reading` for a reading document such as `docs/2A50-reading.md`, or
  `inferred`), `document`, `place` (a section or page) and `confidence` (`read`, `inferred`,
  `open`). `function` is a list of short tags such as `interrupt` or `status`. Notes go in the
  existing `nets[].note`.

  ```json
  { "name": "IRFTIE", "active": "high", "description": "ICW bit 0: enable the level-12 interrupt on character received",
    "descriptionSource": { "kind": "reading", "document": "docs/2A50-reading.md",
                           "place": "ICW, offset 3: input control", "confidence": "read" }, "pins": [ ... ] }
  ```

  Facts that follow from the chips are NOT stored: the drive type (from each output pin's
  `outputType` in the chip catalogue), the driving pins, the number of loads, the bus a signal
  is on and the block levels it reaches are worked out when the sheet is read. When a stored
  `drive` disagrees with what the catalogue gives, both are shown and the difference is
  reported; the stored value is never overwritten.

- `connectors` (2026-11-23): which catalogue entry describes each of the card's connectors, as
  `{ "ref": "P", "catalog": "nord10-io-card-backplane", "note": ..., "position": { "x": 0, "y": 120 },
  "pinSide": "right" }`. `ref` is the connector
  as pin references name it (`P`, `F`, or `P.A` once the letter is known); `catalog` is a file id
  in `catalog/connectors`, and only an entry for the sheet's `bus` is used. Optional: every
  connector the signals use is drawn whether or not it has an entry. `position` (top-left corner
  in mm, like a chip's) is set when the box is moved by hand, and `pinSide` (`left` or `right`)
  says which side of the box the pins are on; both are optional. A box with a `position` may
  also have `pinSide` `top` or `bottom` (2026-11-29): its pins then stand in a row outside that
  edge, one column per pin in pin order (number, signal name and catalogue name written under
  the header), and their wires leave up or down. Without a `position`, `top` and `bottom` are
  read as no side (the side facing the chips). Both format versions accept it.

  **A box of its own for some pins** (`connectors[].boxes`, 2026-11-29, every format version):
  `"boxes": [ { "name": "modem", "pins": "81-95", "title": "P modem (V.24)", "side": "right" } ]`.
  The pins a box names (ranges and single pins, comma separated: `81-95`, `81-85, 90`, `a17-a20`)
  are drawn in that box; the rest stay in the connector's own box. They stay pins of the
  connector (`P.81`); only the drawing changes. `name` (letters, digits, `-`, `_`) is unique in
  the connector, and no pin is in two boxes. Optional: `title` (default: the connector's name
  and the box's name), `side` (`left` or `right`: which side of the chips the box stands on when
  placed automatically; default: the side its chips are nearer to), `position` and `pinSide`
  (as the connector's own, set when the box is moved by hand), `note`. The box is named
  `P#modem` (connector, `#`, name) where a place is stored for it: in a named layout's
  `connectors` list, and by the MCP tool `move_connector`. On 2A50 the modem pins 81-95 have
  such a box on the right, as on ND's drawing, so the line receivers turn round to face it.

  **Where a connector box goes.** Without a `position`, a box goes on the side of the chips
  that its signals' chip pins are nearer to (by the mean X of those pins; supply lines and
  signals with more than 6 chip pins keep their tags, so they do not count), level with the
  mean height of those pins, with its pins on the side facing the chips. Boxes on one side are
  pushed down so none covers another. When a box goes left of the chips, the whole sheet is
  drawn further right by the box's room: every stored position, wire path and bus path moves
  with it, and a position read off the drawing takes that room away again, so the stored
  numbers do not change. Moving a box by hand never changes that room (the side is still
  worked out from the chips), so it never moves the chips.

  **A bus at a connector.** When two or more pins of one box belong to the same drawn bus
  (BD0..BD15 on the backplane), they are not each wired to the long bus line. The box gets a
  short upright piece of the bus just outside its pins, from the first member row to the last,
  with a short wire and a 45-degree entry from each member pin and the bus name beside it. It
  is the same bus, joined by name like a net label joins a signal. The piece stands far enough
  out that the labels of other signals on rows between the members fit before it.

  **How a connector is drawn.** Each connector is a box, headed with its
  name ("Backplane (connector not known)" for `P`, "Backplane A" for `P.A`) and with the
  catalogue's title above it. It has one row per pin the sheet uses, in pin order: the pin
  number (`A.32` when the letter is known, else `32`), the signal's name in the chosen style,
  and, when the catalogue names the pin differently, that name too (`IOXE = BIOXE`: the card
  drawing's name, then the backplane name from the bus-signal catalogue). Each pin has a pin
  line and a net label like a chip pin, so it is picked and traced the same way.

- `board`, `sources`, `photos`, `switches`, and more fields on `connectors` (2026-11-23): see
  "Board, sources, photos, switches" below. Both format versions accept them. Later the same
  day the `board` fields were renamed to the ND PCB catalogue's names (`boardNumber` became
  `partNumber`, `size` and `layers` moved into `specifications`) and the catalogue's other
  fields were added; only 2A50 used the old names, and it was changed with them.

- `pcb` and `photos[].corners` (2026-11-23): the chip grid on the board photos, see "Board,
  sources, photos, switches" below. Both format versions accept them.

- `display` (2026-11-23): how this sheet likes to be shown. Display only - it never changes what
  is connected. Every value is optional; a missing one means "use the viewer's default", and a
  value here overrides that default for this sheet only. Both format versions accept it.

  | Field | Values | Meaning |
  |---|---|---|
  | `nameStyle` | `slash`, `tilde`, `subscript` | Active-low names as /NAME, ~NAME, or NAME with ND's subscript 0/1 |
  | `symbols` | `nd`, `modern` | ND 1976 symbols or modern ones |
  | `theme` | a theme name | Colours, such as `Light` or `Dark` |
  | `pinNumbers`, `boardPositions`, `portArrows` | true / false | Show them |
  | `buses` | true / false | Draw the buses; false draws every member on its own |
  | `tracePulse` | true / false | A traced signal pulses; false shows it still |
  | `lineWidth` | 0.5 to 3 | How thick every line is drawn, as a factor of the normal widths (1 = normal) |
  | `chipsPerPage` | a whole number, at least 1 | A block with more chips than this is split into pages on this sheet (2026-11-29); missing = the settings file's `pages.chipsPerPage` (default 16). Layout only |

  The program's other fixed numbers are not in the sheet: they are in one settings file,
  `settings.json` beside the window's `ui-settings.json` (the `Settings` folder of RetroSchematic's
  data folder; see the README), read by the window (Settings, "Fixed numbers"), the command-line tool (`retroschematic settings` lists them)
  and the MCP server alike. Each entry has its key, value, default, unit and reason; a missing file
  or entry is the default, which gives exactly the results the program gave before the file:
  `pages.chipsPerPage` 16, `layout.maxWiredPins` 6, `layout.wireReach` 420, `wholeCard.longHop`
  3000, `wholeCard.reach` 240 (drawing units), `router.bendCost` 6, `truthTable.maxInputs` 8,
  `sim.maxPassesAtOneMoment` 100000, `passives.maxCount` 32, `pack.dpi` 300, `edit.moveThreshold`
  3 and `edit.wireReach` 3 (`RetroSchematic.Model/ToolSettings.cs`). The same file holds one web
  address, `catalogue.webAddress`: where the ND PCB catalogue's board photos are on the web
  (default `https://ndlib.hackercorp.no/pcb/`). A photo a card names in the catalogue and does not
  carry is fetched from there; change it when the site moves.

  ```json
  "display": { "nameStyle": "subscript", "buses": false }
  ```

- Passive parts (2026-11-23): resistors, resistor networks, capacitors, diodes, straps and
  switch blocks are ordinary `parts[]` entries with pins in nets; see "Passive parts" below.
  Both format versions accept them. Older files have none and stay valid.

## Several layouts (added within every version, 2026-11-29)

One sheet can hold several named layouts of the same connections - the drawing as on the
original page, a tidied one, a sparse one. The connections (parts, gates, nets, blocks, ports,
instances) are stored once. Each layout has its own places:

| Place | Field in the sheet |
|-------|--------------------|
| chip places | `parts[].position` |
| chips turned round by hand | `parts[].turned` |
| gate places | `gates[].position` (moves with its chip when every gate of the chip has one) and `gates[].place` |
| instance boxes | `instances[].position` |
| connector boxes | `connectors[].position`, `connectors[].pinSide` |
| port places | `blocks[].ports[].side`, `.order` |
| wire paths, buses, labels, frame places | `layout` (top level), with `layout.blocks` |
| the same inside each block | `blocks[].parts[].position`, `.turned`, `.gates[]`, `.instances[]`, `.layout` |

Two optional top-level fields, right after `layout`, always together:

- `layoutName`: the name of the layout shown. **Its places are the sheet's own fields** listed
  above, so every reader, drawing and edit works on it as on a sheet with one layout.
- `layouts`: every layout in order, `{name, note?, parts?, turns?, gates?, instances?, connectors?,
  ports?, layout?, blocks?}`. The entry named `layoutName` holds only `name` and `note`. Every
  other entry holds its places: `parts [{ref, x, y}]`, `turns [{ref, turned}]` (chips turned round
  by hand, `parts[].turned`), `gates [{id, position?, place?}]`,
  `instances [{name, x, y}]`, `connectors [{ref, position?, pinSide?}]` (`ref` is `P#modem` for a
  box of its own), `ports [{block, port,
  side?, order?}]`, `layout` (as the top-level `layout`), `blocks [{block, parts?, turns?, gates?,
  instances?, layout?}]`. A place not listed is drawn automatically.

```json
"layout": { "wires": [] },
"layoutName": "main",
"layouts": [ { "name": "main" },
             { "name": "tidy", "parts": [ { "ref": "13D", "x": 120, "y": 40 } ] } ]
```

A file with one layout has neither field and is read and written exactly as before. Adding a
second layout names the sheet's own layout `main`. Choosing another layout in a program stores
the shown places under the shown name and puts the chosen layout's places into the sheet's own
fields; saved then, the file says the chosen layout in `layoutName` (so the sheet opens in the
layout it was saved in, and the diff of such a save moves places between the two). Instance,
port and block places need blocks, so a version 1 file has none.

Checks a reader makes: both fields or neither; at least one layout; every name not empty, with
no spaces at its ends, unique not counting upper and lower case; exactly one entry has the
shown name, and it holds no place; no list of a layout names the same thing twice; and each
stored layout, put into a copy of the sheet, passes every check the sheet's own fields pass
(such as "a chip keeps at least one gate in its frame"). A place that names a part, gate,
instance, block or port no longer in the sheet is kept and not used; the sheet check
(`check_sheet`) lists it as a problem, as it does a wire path, label place or bus member of a
stored layout that names a signal or pin no longer there. An edit of the connections (a rename,
a new block, a dissolve, a delete) is made in every layout, each from its own places.

## Passive parts

A pull-up resistor, a capacitor, a switch block or a strap is a normal part: it has a `ref`, a
`type`, `confidence` and pins that nets name (`R1.1`, `15E.8`), so it is traced, picked and
checked like a chip. The type says the kind and carries the count, so a reader needs no
catalogue to check the pins:

| Type | Kind | Pins |
|---|---|---|
| `R` | resistor | 1, 2 |
| `RN-SIP-n` | resistor network in one row of pins | 1 = common, resistor k to pin k+1 (n+1 pins) |
| `C` | capacitor | 1, 2 |
| `C-POL` | polarised capacitor | 1 = plus, 2 = minus |
| `D` | diode | 1 = anode, 2 = cathode |
| `STRAP` | strap (wire link) | 1, 2 |
| `SW-DIP-n` | switch block of n levers | lever k joins pin k and pin 2n+1-k |

The pin rules for `RN-SIP-n` and `SW-DIP-n` are the usual layouts, not read from a datasheet
(`catalog/passives/` says so in `pinNumberingConfidence`); a part laid out differently needs
its own kind.

### Passive part types in card readings

A card reading (`docs/<card>-readings/p*.txt`) writes a passive part with the type printed on
the drawing, not with the sheet types above. One rule maps such a type to its file in
`catalog/passives/` and its pin count: `PassiveParts.ReadingPart` in C#, and `passive_part` in
`tools/card-readings.py` (the same rule; change the two together). The reading check then
requires that file to exist and, when the pin count is known, every pin of the part to be in 1 to
that count (else "has no pin").

| Reading type | File | Pins |
|---|---|---|
| a value: `4.7KOHM`, `.2KOHM` (0.2 kohm), `100PF` | `resistor`, `capacitor` | 2 |
| `46nnX_101_vvv` (Bourns 4600X SIP) | `bourns-4600x-101`: pin 1 common, resistor k to pin k+1 | nn |
| `46nnX_102_vvv` | `bourns-4600x-102`: resistor k from pin 2k-1 to 2k | nn |
| `46nnX104_rrr/sss` or `46nnX_104_...` | `bourns-4600x-104`: pins 1 and nn common, each other pin a line | nn |
| `41nnR_001_vvv` (Bourns 4100R DIP, circuit 1) | `bourns-4100r-1`: resistor k from pin k to nn+1-k | nn |
| `1N4148` | `diode-1n4148`: 1 = anode, 2 = cathode | 2 |
| `2N3906` | `transistor-2n3906`: 1 = emitter, 2 = base, 3 = collector | 3 |
| `2N3904` | `transistor-2n3904`: 1 = emitter, 2 = base, 3 = collector | 3 |
| `2N2221` | `transistor-2n2221`: 1 = emitter, 2 = base, 3 = collector | 3 |
| `1N4151` | `diode-1n4151`: 1 = anode, 2 = cathode | 2 |
| `LAMP` | `lamp`: no polarity | 2 |
| `R`, `C` (no value printed on the drawing) | `resistor`, `capacitor` | 2 |
| `STRAP`, `STR2` | `strap` | 2 |
| `TESTPOINT` | `test-point` | 1 |
| `YELLOW`, `RED`, `GREEN` | `led`: 1 = anode, 2 = cathode | 2 |
| `5.6V_ZENER` (any voltage) | `zener`: 1 = anode, 2 = cathode | 2 |
| `10MHZ`, `32MHZ` (any frequency) | `oscillator`: pin numbering not known | not checked |

A file for a real part names its datasheet in `sources[]` (`document`, `url`, `pages`), and
`readingTypes` says how the reading writes the type. Any other type is a chip and is looked up in
`catalog/chips/`.

Extra part fields, for passive parts only (a reader refuses them on a chip):

| Field | What it is |
|---|---|
| `value` | the value as written on the drawing (`1k`, `470p`); absent when the drawing gives none. Never filled in from anything else |
| `tolerance` | the tolerance as written on the drawing (`5%`) |
| `valueConfidence` | how sure the value is, when that differs from the part's `confidence` |
| `serves` | for a part the drawing gives no name: the board position of the chip it serves (a part anywhere in the file, at any level) |

**Names.** A part keeps the name ND wrote on the drawing (`R1`, `C3`), with `confidence`
`read`. A part with no name gets an automatic one made from the chip it serves: the kind's
letter, the chip and a running number (`R-13D-1`; letters R, C, D, S for a switch block, W for
a strap), with `confidence` `inferred` and `serves` set. The dash tells it from ND's names.

**Supply lines.** A resistor's far end on `+5V`, `H`, `H1`, `VCC` (or any `+n` name) is a
pull-up; on `GND` or `0V` a pull-down. The signal's facts list it ("pulled up by R1 (1k) to
+5V"), and an open-collector line with no pull-up resistor on the sheet (and no `pullUp` text
naming one) is shown with a warning.

**Switch blocks and the `switches` section.** A `switches[]` entry and a `SW-DIP-n` part with
the same `ref` are one thing: the part carries the pins, the section what each lever means. A
reader refuses a sheet where they disagree: the part is not a switch block, `leverCount` is not
n, a lever number is outside 1..n, or a lever's `signal` is not on either of that lever's pins
(when those pins are wired). A `switches[]` entry with no part is still allowed (the pins are
not read yet).

**How they are drawn.** The ND symbol manual (ND-13.003.01) has no symbol for any of these, so
the ND style here is a choice, not read from an ND drawing: a resistor is an oblong and a switch
block has a frame round its levers. The modern style draws the zigzag resistor and the levers
without a frame. A capacitor is two plates (a polarised one marked +, its minus plate curved in
the modern style), a diode the triangle and bar, a strap two posts with an arch. The reference
is written muted above, the value bold. The reference is hidden with the board positions, like a chip's. A passive pin on a supply line ends in a supply symbol
(a bar with the name for a high supply, the three shortening bars for ground, turned to point away from the part so it fits one pin row) instead of a net label or a
wire. A part with no `position` is drawn just below the chip it serves (or the first chip it
shares a signal with).

```json
{ "ref": "R1", "type": "R", "value": "1k", "confidence": "read" },
{ "ref": "R-13D-1", "type": "R", "serves": "13D", "confidence": "inferred",
  "note": "No name on the drawing; the name is made from the chip it serves." },
{ "ref": "15E", "type": "SW-DIP-4", "function": "device address", "confidence": "read" }
```

## Board, sources, photos, switches

Facts about the printed circuit board itself, the pages the sheet was read from, and photos of
the board. None of them changes what is connected. All are optional and belong to the whole
sheet (the top level), whatever block is shown.

**`board`** - what the board is. Every value is optional; a missing one is not known. The field
names are the ones the ND PCB catalogue uses (`pcb.json`, scraped from norsk-data.com, kept
outside the repository), wherever a field means the same, so an import is a straight copy.

| Field | What it is |
|---|---|
| `number` | the card number ND gave the board, such as `1050` |
| `partNumber` | the part number printed on the board, such as `322049` |
| `title` | the board's name, such as `Synchronous Modem Buffer` |
| `ndSystem` | `NORD-10`, `ND-100` or `ND-500`: the machine the card plugs into (the catalogue writes `10`, `100` and `500`; an import turns them into these names and leaves other machines empty) |
| `group` | the catalogue's group code, such as `1C` (what the codes mean is not written there) |
| `description` | what the board is, in words |
| `printVersion`, `ecoVersion` | the print (PCB) version (`I`) and the engineering change version (`3`) |
| `printVersions` | every print version known: `[{ "print": "I", "eco": "3", "note": "" }]` |
| `specifications` | `{ "size": { "widthMm": 156, "heightMm": 149 }, "layers": 2 }` (the catalogue writes the size as `156 x 149 mm`) |
| `releaseDate` | as the catalogue writes it, such as `01. Jan. 1981` |
| `leds`, `straps`, `switches`, `connectors` | the catalogue's lists as they are: `{ id, color, text }` (colour for LEDs only). The sheet's own `switches` and `connectors` lists (below) hold the worked-out facts; these are the catalogue's words |
| `chipset` | the special chips the catalogue names: `{ name, description, url }` (the URL is the catalogue's, not checked) |
| `sourceUrl` | the web page the catalogue entry came from |
| `factSources` | for each field filled from somewhere: `{ "title": { kind, document, place, confidence } }`, the same source form as a signal description's. A fact changed by hand in the Board window loses its entry |
| `note` | where the values were read |

**Importing from the ND PCB catalogue.** File > "Import board info from the ND PCB catalogue..."
(edit mode), the MCP tool `import_board_from_catalogue`, or `retroschematic import-board <sheet>
<pcb.json> [number]`. The board is found by part number first (`322049` or `ND-322049`), then by
card number (several boards can share one; then the part number is needed). One undo step:

- the board section is replaced by the catalogue's values, each with a `factSources` entry
  (`kind` `catalogue`, `document` the catalogue, `place` the board's `sourceUrl`, `confidence`
  `read`); the old `note` is kept;
- every component- and solder-side photo of the board is copied into the sheet, named
  `PART-component-side-VERSION-VARIANT.jpg` (a .rsc: on disk in the folder its photos are in
  already, else `SHEETNAME-files/photos/`; a .rsx or an unsaved sheet: held inside). A photo
  the sheet has already (the same bytes) keeps its file. Each gets `version`, `variant`,
  `caption`, `source` and `catalogueFile` (its folder and file name in the catalogue). Two
  photos of one board with the same side, version and variant also carry the name of their
  picture on the catalogue's page in the file name;
- the catalogue's switch text goes on the switch block it names as one of its `moreSources`,
  word for word in `quote`. The catalogue writes a position row letter first (`E1`); our
  drawings write the column first (`1E`), so `E1` there is `1E` here, and the note says so.

Nothing of the catalogue other than the one board is copied into the repository.

**More fields on `connectors[]`** - each connector of the card, documented:

| Field | What it is |
|---|---|
| `use` | what it carries on this card, in words; `not used` is allowed |
| `used` | `false` when the card has the plug position but uses no pin of it |
| `standard` | such as `DIN 41612` |
| `pins` | the pin numbers in words: `0-99` for the one NORD-10 card-edge connector |
| `rows`, `pinsPerRow` | for a plug with rows: `["a", "b", "c"]` and `32` (DIN 41612) |

A NORD-10 card has one backplane connector (`P`, pins 0-99, its letter not known; catalogue
`nord10-io-card-backplane`). Its pins 6-55 are the bus; 56-99 are the cable side, the card's own
pins reached by a cable plugged onto the backplane (inferred), so the 2A50 modem lines are
`P.81` .. `P.95` too (owner's decision 2026-11-23). `F` is for a real front connector. An ND-100 card has the plugs A, B and C, each its own
entry (`P.A`, `P.B`, `P.C`): C is the ND-100 bus (`nd100-c-connector`), A and B are card
specific (the ND-120 CPU's are `nd120-cpu-a-plug` and `nd120-cpu-b-plug`), and either may be
`"used": false`.

`J.x` (2026-11-28) is a socket or header on the board itself, named by its board position `x`:
card 3207's `J.18A` is the pin field a small plug-in board sits in, pushed towards the print
"SING" for single-ended SCSI or towards "DIFF" for differential. Its pins are written with a row
letter as the drawing names them (`J.18A.e1`). A bare `J` is not a connector.

A pin on a plug with rows is written with the row letter (lower case) in front of the pin
number: `P.C.a17` = plug C, row a, pin 17. The drawing shows it as `C.a17`; ND's computer-drawn
sheets print the same pin as `C A17` (card 3207, sheet 2). Because the row sits inside the last
part, a pin reference still splits at its last dot into connector (`P.C`) and pin (`a17`). A row
letter is allowed only on a connector pin; a chip pin is always a plain number. Bus signals are
looked up by connector, row and pin in the bus catalogue (2026-11-27).

Plug C is the same in every ND-100 slot and is described once (`nd100-c-connector`, bus
signals in `nd-bus-nd100`). Plugs A and B are wired per slot and differ from card to card: each
card layout gets its own catalogue file for each (`nd120-cpu-a-plug`, `nd120-cpu-b-plug`, and
for card 3207 `nd100-3207-a-plug` and `nd100-3207-b-plug`). Cards that share a layout, such as
editions of one controller, point to the same file.

**`nets[].printed`** (optional, 2026-11-27): the label exactly as printed on the drawing when
it is written differently from `name` plus `active`. Card 3207 prints `BD~00` (tilde = active
low): stored as `"name": "BD00", "active": "low", "printed": "BD~00"`. How the name is shown
on screen is still chosen by `display.nameStyle`.

**`sources[]`** - the original schematic pages, one or many:

| Field | What it is |
|---|---|
| `file` | a picture (PNG, JPEG) or a PDF, relative to the sheet file, with `/` |
| `pdfPage` | for a PDF: the page, 1 = first |
| `title`, `note` | shown in the page picker and the Board window |
| `original` | `{ file, pdfPage, dpi }`: the PDF and page a stored picture was rendered from |

**`photos[]`** - photos of the board: `file` (relative to the sheet), `side` (`component` or
`solder`), `version` (print version), `variant` (which board when there are several, such as
`old` or `new`: the PCB views have a picker for it), `caption`, `source` (where the photo came
from) and `note`.
`catalogueFile` (optional): the same picture in the ND PCB catalogue, as the board's folder and
the catalogue's own file name with a forward slash between, such as
`324306/324306-Component Side - PCB Version E.jpg`. The import from the catalogue writes it. The
catalogue's web site keeps every photo under that name (`https://ndlib.hackercorp.no/pcb/`
unless the setting `catalogue.webAddress` in the settings file names another place, then
the folder and the file name), so a copy of the library that leaves the picture files out can
fetch a photo there: the page for the web browser is built without the photos of the ND-500
cards and does so. A text that is not one folder and one file name is refused when the card is
read.
`corners` (four `{ x, y }`, the photo's pixels): where the board's top left, top right, bottom
right and bottom left corners are, as the chip grid sees the board (finger edge at the top). It
is set by hand; without it the viewer looks for the board against the light background and,
when the shape it finds is not the board's, uses the whole picture.
`scale` (added 2026-11-30, every format version) - the photo's own scale, measured from its
holes: `{ alongPxPerMm, acrossPxPerMm, how }`. A photo can be scaled differently along and
across the board, and its outline need not be the board edge (B39), so stretching the board
between the four corners puts the grid off the chips. With `scale` the grid is placed from the
plug-C corner of the backplane edge (where the numbers start) at the two measured scales; the
corners give only that corner and the two directions (along = mean of the top and bottom edges,
across = mean of the two ends), and the far corners need not fall on the saved outline. It is
used only with saved corners. `retroschematic measure-photo <sheet> [photo] [--save]` measures
it: across from the 0.1 inch pin pitch of the DIP chips (60 steps), along from the step of the
chip rows, the grid's number pitch (30 steps; along the board there is no long row of 0.1 inch
holes, the chips stand across it), each by an autocorrelation of lines of the picture inside
the outline. `how` keeps the numbers measured.
`chips` (added 2026-12-07, every format version) - the chips on this photo, found by the chip finder
(the window's `find_photo_chips`: grey chip bodies told from the green board) or drawn by hand, each
`{ x, y, width, height, code, cells, type, print, printBy, state, comment }`: the box in the photo's pixels,
the position code the board grid gives its middle (12B), or the one a person set (ND's name for it on the
drawing), `cells` the board cells the box covers in ND's code form (1-2B-C for a big chip: the drawing
is matched against every one of them), `type` as a person confirmed it (74161),
`print` exactly as read off the photo (SN74161N UK 7827) and `printBy` who read it and how sure (an AI
session stores these through `set_photo_chip`), `state` as for review boxes (not-checked, accepted,
rejected, fixed, added) and a comment. Finding again keeps every chip a person decided on.

**`pcb`** - the chip grid on the board photos:

| Field | What it is |
|---|---|
| `template` | the board type: `catalog/boards/TEMPLATE.json` gives the board size and where the numbered columns lie (`nord10-card`: 156 x 149 mm, column n centred at 9.99 + (n-1) x 7.62 mm). Without it the board's `ndSystem` picks one. |
| `generation` | the board type's grid generation this board uses (`generations[].id`), such as `nd100-0.4in`; left out when the type has one grid |
| `rows` | this board's rows: `[{ name, fromMm, toMm }]`, mm from the finger edge. The rows differ between boards of one type, so each sheet has its own. |
| `rowsSource` | where the rows came from, as any source |
| `boxes` | chip boxes set by hand: `[{ ref, xMm, yMm, widthMm, heightMm, rotationDeg }]`, the centre in mm on the component side. A box wins over the grid cell. |
| `fingers` | this sheet's correction of where the gold fingers are on its photos: `{ firstCentreMm, pitchMm }` (either may be left out). Set by dragging a finger with the Fingers overlay on in edit mode. Without it the board type's `edgeFingers` numbers are used. |
| `note` | how it was worked out |

The board type file can also give **`edgeFingers`**: how many gold fingers each side has, their
pitch, finger 0's centre, and which pin each finger is per side (`componentFirstPin`,
`solderFirstPin`, `pinStep`), with the connector file whose `pinMap` says what each pin carries.
For `nord10-card`: 50 per side, 2.54 mm apart, finger k from the left of the component side is
pin 2k and the one behind it on the solder side pin 2k+1 (see
[NORD10-EDGE-FINGERS.md](NORD10-EDGE-FINGERS.md)).

A chip's area is the whole cell or cells its position code names: `13D` is column 13, row D;
`7-8C-D` spans columns 7 to 8 and rows C to D. The solder side is the same grid mirrored left to
right. The board type files say how they were measured, on which boards, and how sure that is;
`nd100-card` has three grids, one per generation of ND-100 cards (see below).

**Generations and counting from the right (2026-11-29).** A board type may hold
`generations`: `[{ id, title, columns, cards, measured }]`, each with its own `columns`, instead
of one `columns`; a sheet names its one in `pcb.generation` (such as `nd100-0.4in`). `columns`
may say `countFrom`: `left` (the default) or `right`; `firstCentreMm` is then measured from that
edge. ND-100 cards count from the plug-C corner, which is on the right with the plug edge at
the top, so `33F` is number 33 from the plug-C end and letter F down from the plug edge. A board
type may give shared `rows` (the ND-100 letter bands A-H and J); a sheet's own `rows` win. The
numbers and letters a position code may use (the page reader reads codes only in this range)
come from the board type: the generation's numbers (all generations together when none is
named) and the letters of the sheet's rows, else the type's rows, else its `codeLetters`.

A board type may say `"stackedChips": true`: its drawings draw chips that do the same job on
neighbouring bits as one tall column, cut by lines across it into one part per chip, each part
with its own position code written in it and the type once at the foot of the column (the ND-500
drawings: `33A`, `33B`, `33C`, `33D` as one column with `4 x F240` under it). The page reader then
gives one chip box per part of such a column, and takes a chip's type only from the note under
the chip or under its column (the words inside a box on these drawings are pin numbers), read with
the note network `notes-A.onnx` of the models folder. A reading kept with a card of such a board
type remembers that file among its `models` too. Left out, a chip is one box of its own.

A board type may name the letter network its drawings are read with: `"letterNetwork":
"letters-B"` is the file `letters-B.onnx` in the models folder (letters, digits and the minus
sign only). Left out, the program's first letter network reads the page. A reading kept with a
card remembers the named network's file among its `models`, so a new network makes the kept
reading old.

```json
"pcb": { "template": "nd100-card", "generation": "nd100-0.4in",
  "rows": [ { "name": "A", "fromMm": 0, "toMm": 44.2 }, { "name": "B", "fromMm": 44.2, "toMm": 74.42 } ] }
```

```json
"pcb": { "template": "nord10-card",
  "rows": [ { "name": "A", "fromMm": 12, "toMm": 41.5 }, { "name": "B", "fromMm": 41.5, "toMm": 65.5 } ],
  "boxes": [ { "ref": "13D", "xMm": 101.4, "yMm": 106, "widthMm": 7.6, "heightMm": 20 } ] }
```

**Where the files are.** In a `.rsc` the `file` fields are links, relative to the sheet file;
the files stay where they are. In a `.rsx` the files are inside the zip, as `sources/NAME` and
`photos/NAME`, and the `file` fields name those entries, so the one file carries everything.

- Saving as `.rsx` packs every linked file into the zip. A PDF source does not go in whole:
  only its one referenced page is stored, rendered as PNG at **300 dpi** (`sources/NAME-pN.png`),
  and the entry keeps the PDF's name and page in `original` (`pdfPage` is then removed, since
  the stored file is a picture). Pictures are stored without compressing them again.
- Opening a `.rsx` reads the files from the zip; nothing is unpacked to disk.
- Saving as `.rsc` writes links relative to the new sheet's folder. A file the sheet only holds
  inside (it came from a `.rsx`, or it was imported into a sheet not saved yet) is written beside
  the sheet in `SHEETNAME-files/sources/` or `SHEETNAME-files/photos/`.
- A linked file that cannot be found stops the save with its name; nothing is written half.

**`switches[]`** - the switch blocks on the card:

| Field | What it is |
|---|---|
| `ref` | the board position, as for a chip (`15E`) |
| `function` | what the block sets, in words |
| `leverCount` | the number of levers |
| `onMeans`, `onMeansConfidence` | the bit a lever that is on (closed) gives: `0`, `1` or `open`, and how sure that is |
| `typical` | the usual setting, in words, with where it comes from |
| `levers[]` | per lever: `number` (1 first), `signal` (as on the drawing), `bit` (what it sets: `BA9`, `ident bit 2`), `confidence`, `setting` (`on`, `off` or `open` = cannot be read) and `note` |
| `source` | `{ kind, document, place, confidence }`, as a signal description's source |
| `moreSources` | further sources in the same form, such as the ND PCB catalogue's switch text; `quote` holds the source's own words and `note` how they map to the sheet |
| `note` | how it was worked out |

A source (`source`, `moreSources`, `factSources`, a signal's `descriptionSource`) has `kind`
`drawing`, `manual`, `reading`, `inferred` or `catalogue` (the ND PCB catalogue), and may carry
`quote` (the words as they are) and `note`.

```json
"switches": [ { "ref": "15E", "function": "device address", "leverCount": 4,
  "onMeans": "1", "onMeansConfidence": "inferred",
  "levers": [ { "number": 1, "signal": "SMN3", "bit": "BA9", "confidence": "read", "setting": "open" } ] } ]
```

## Card library facts: `card` and `io` (2026-11-29)

The sheet file is the card file: one file per card. A card with no drawing of ours is the same
file with no parts, only facts. Both sections are optional, allowed in every format version, and
never change what is connected. How to fill them in: [CARD-LIBRARY.md](CARD-LIBRARY.md).

**`card`** - what is known about the card beyond its board facts:

| Field | What it is |
|---|---|
| `originalPages[]` | every original schematic page known: `document` (a path under `src/` when in the repository, else its name and "kept outside the repository"), `pdfPage`, `sheetNumber`, `revision` and `title` as written in the title block, `source` (its place in `sources`, 1 = first, when the file holds the picture), `confidence`, `note` |
| `photoLinks[]` | board photos kept on the web, not in the file: `url`, `catalogueFile` (the picture's folder and file name in the ND PCB catalogue, as in `photos[].catalogueFile`), `side` (`component` or `solder`), `version`, `variant`, `caption`, `note` |
| `links[]` | web pages about the card: `url`, `what` |
| `note` | free text |

A url starts with `http://` or `https://`. Photos are packed in the file (`photos`) only for a
card with our drawing; every other card carries `photoLinks`. `retroschematic import-board
<sheet> <pcb.json> [number] --links` fills `board` from the ND PCB catalogue and writes the
catalogue's photos as links (the picture name taken relative to the board's catalogue page).
A link whose picture is in the catalogue's copy also gets `catalogueFile`. The program shows a
linked photo by fetching it from the catalogue's web site under that name; the site's address is
the setting `catalogue.webAddress` in the settings file. A link without `catalogueFile` is listed
and not shown.

**`io`** - the card's I/O description. All numbers are octal, written as text. Every entry has
`confidence`: `proven` (an ND manual or the card drawing says it), `inferred` (worked out; for
example a level read from a BINT12 signal name, or a value only the SINTRAN source uses),
`unknown`, `emulator-only` (only RetroCore or nd100x code says it), or `unsourced` (added
2026-11-30: a value written down with no source at all, such as the owner's
`nd100-definitions specs/io-devices.json`; trusted below every other source, above only
`unknown`); missing means `unknown`. Trust order, highest first: proven, inferred,
emulator-only, unsourced, unknown (`IoTrust.Rank`).
`status` keeps the research's own words.

| Field | What it is |
|---|---|
| `summary` | what the card does on the bus, in words |
| `role` | `cpu` (the card issues every IOX cycle and is the bus master: no IOX address of its own) or `device` (it answers IOX at its own addresses); added 2026-11-30 |
| `drives[]` | for a CPU card: `signal` (as the bus signal catalogue names it), `what`, `source`, `confidence` - the bus signals it drives |
| `cycles[]` | for a CPU card: `name` (a cycle of the catalogue, such as `iox read`), `what`, `source`, `confidence` |
| `builtIn[]` | devices a source puts physically on the card (console terminal and clock on a CPU card): `name`, `range`, `setting`, `ident`, `levels`, `source`, `confidence` (how sure it is on the card), `status`, `note` |
| `addresses[]` | `range` (IOX addresses, or `unknown`), `setting` (thumbwheel, strap), `ident`, `levels`, `dma`, `source`, `confidence`, `status`, `note` |
| `registers[]` | `offset` (from the base), `iox` (at the default setting), `access` (`read`, `write`, `read-write`, `unknown`), `name`, `meaning`, `source`, `confidence`, `status`, `note` |
| `bits[]` | `register` (its IOX address, offset or name), `bit` (`3`, `11-12`), `name`, `meaning`, `access`, `source`, `confidence`, `status` |
| `dma` | one fact: `{ text, source, confidence, status }` |
| `facts[]` | any other fact in the same form |
| `conflicts[]` | `what` and `sides[]` (facts): sources that disagree. Every side is kept; the file never picks one |
| `emulators[]` | `emulator`, `code` (class, file, lines), `wired` (whether the machine creates it) |
| `documents[]` | the documents that describe the card, in words |
| `note` | free text |

The reader checks that a page names a document and, when it gives one, a `source` place the
file has; that every url is a web address; that each address, register, bit, fact and conflict
has its key field; that a conflict keeps at least one side; that a card with role `cpu` has no
`addresses` and each of its `registers` has a `note` starting with the name of a `builtIn` device;
and that a card with role `device` has no `drives` or `cycles`.

What a card has is not stored but found from the file (`CardFacts`): a component and a
solder photo (in the file, or linked), the original pages (in the file, or only named), our
drawing (at least one part) and an I/O description. The card list in the window shows these.
`retroschematic card <sheet> <facts.json>` writes a JSON object with `card` and `io` sections
into a sheet and saves it.

## How a sheet is drawn

The file holds connections only; the drawing is worked out from them every time. The rules, so
a reader knows what the picture means:

- **Wire or label.** A signal is drawn as a wire only when every one of its pins is drawn on this
  sheet, it has at most 6 chip pins, and the chip pins lie within 420 drawing units (70 mm) of
  each other. A signal that also goes to a backplane (P.n) or front (F.n) connector pin needs
  only the first two: its connector pin is joined by a real wire however far the box is, since
  the boxes stand right of all the chips. A member of a shown bus joins the bus with a named entry
  instead, from its connector pin too. Every other signal - long ones, busy ones, those that go to
  another sheet, and any whose wire cannot be routed - gets the ND net-label diamond at each of
  its pins, with the signal's name and its 0/1 subscript, the way ND's own drawings end a line in
  a named diamond. A wired pin never also has a diamond.
- **Routing.** Wires run on a 6-unit grid (one unit is 1/6 mm), round every chip frame, gate
  symbol and text, and round the room kept for every label. Two wires may cross at a right angle
  but never run along the same line. A branch point is marked with a dot.
- **Reading colours.** A wire branch is drawn as sure as its own pin's reading: `read` in the
  ink colour, `inferred` in the inferred colour, `open` red and dashed.
- **Line widths.** Chip frames, gate symbols and block outlines are 1.7 times as thick as a wire.

These are drawing rules, not part of the format: a later program may draw the same file another
way and the file stays valid.

# Format version 2: blocks

Version 2 adds hierarchy: a design can be split into **blocks**, the way Verilog splits a design
into modules, KiCad into hierarchical sheets and Logisim into subcircuits. A block is defined
once and used (instantiated) any number of times, and blocks can contain instances of other
blocks to any depth. The schema is `schema/nd-netlist-2.schema.json`.

A version 1 file is still read: it is a design with one level only, the top block. A file is
written as version 2 only when it has blocks or instances; otherwise it stays version 1.

## The parts of a version 2 file

The top level of the file is the **top block**: its `parts`, `gates`, `nets` and `layout` are
exactly as in version 1. Two lists are added:

| Field | What it is |
|---|---|
| `blocks[]` | the block definitions, each used by name |
| `blocks[].name` | the block's name, unique in the file (`ADDRESS_DECODE`) |
| `blocks[].ports[]` | the block's connections to the level above it, in order |
| `blocks[].ports[].name` | the port name, unique in the block (`BA0`, `BD_0`) |
| `blocks[].ports[].direction` | `input`, `output` or `inout`, seen from inside the block |
| `blocks[].ports[].signals[]` | the signals inside the block this port carries, as `{net, active}`. One entry is a single port; more than one is a bus port, its width the number of entries, entry 0 the lowest bit |
| `blocks[].ports[].directionConfidence`, `.note` | optional (2026-11-27): how sure the direction is (`read`, `inferred`, `open`) and why. A block read from a drawing whose boxes do not state each pin's direction gets `inferred` with the reason (card 3207: the shape of the plug port the line runs to) or `open` |
| `blocks[].note` | optional (2026-11-27): free text about the block |
| `blocks[].ports[].side`, `.order` | where the port pin is drawn on an instance box: `left`, `right`, `top` or `bottom`, and its place along that side from the top or left (0 first). Drawing only. Absent: inputs left, outputs right, bus ports top (inputs) or bottom (outputs and inout), in port order. Dragging a port pin of an instance box sets both, and numbers every port on the edge it is dropped on |
| `blocks[].parts`, `.gates`, `.nets`, `.layout` | the inside of the block, exactly as at the top level |
| `blocks[].instances[]` | instances of other blocks inside this block |
| `instances[]` | instances of blocks at the top level |
| `instances[].name` | the instance name, unique on its level (`U1`) |
| `instances[].block` | the block it is an instance of |
| `instances[].position` | where the top left of the instance box is drawn, mm. Drawing only |
| `instances[].connections[]` | one per port: `port` (its name) and `nets[]`, the signals on this level it joins, as `{net, active}`, as many as the port is wide, in the same bit order |
| `layout.blocks[]` | optional (2026-11-29), top level only: where a block's frame stands on the whole-card plane, `{block, x, y}`, its top left corner in mm (6 drawing units to the mm, as everywhere) from the plane's top left, 0 or more. Only blocks with chips are frames on the plane; a block without an entry is packed in rows round the placed ones. Dragging a frame by its header in the whole-card view writes it. Drawing only |

A signal on a level may have no pins of its own, only instance connections.

## How it maps to Verilog

Field names were chosen so the Verilog export (PLAN section 5) is a straight walk over the file:

| This format | Verilog |
|---|---|
| the top level of the file | the top `module`, named after `sheet.id` |
| `blocks[]` | one `module` each |
| `blocks[].name` | the module name |
| a port with one signal | `input wire BA0` / `output wire IRQ` / `inout wire DQ` |
| a port with n signals (bus port) | a vector port, `input wire [15:0] BD_0`, bit i = `signals[i]` |
| `direction` | `input` / `output` / `inout` |
| `nets[]` on a level | `wire` declarations in that module |
| `parts[]` | instances of the chip modules (one module per chip type) |
| `instances[]` | module instantiations: `ADDRESS_DECODE U1 ( .BA0(BA0), .BD_0({BD15_0, ..., BD0_0}) );` |
| `connections[].nets[]` | the named port connection; several nets are joined into one vector with `{ }`, highest bit first |
| blocks inside blocks | modules instantiating modules |
| `side`, `order`, `position`, `layout` | nothing (drawing only) |

A signal name with a 0/1 subscript becomes a Verilog name with `_0` / `_1` after it (`BD15_0`),
the same key the drawing uses.

## Checks a version 2 reader makes

Everything version 1 checks, on every level, plus:

- block names are unique, and every instance names a block that exists;
- no block contains itself, directly or through other blocks;
- port names are unique in a block, every port signal is a signal inside the block, and no
  signal is on two ports;
- every instance connection names a port of its block, and has exactly as many signals as the
  port is wide, each of them a signal on the instance's level;
- every port of an instance is connected once at most (an unconnected port is allowed and is
  reported by the export as a warning);
- `layout.blocks` is on the top level only (never in a block's `layout`), names blocks of the
  file, each once, at 0 or more on both axes; a version 1 file has none.

## The flattened netlist

Expanding every instance gives the design as one level, with hierarchical names: part `3C`
inside instance `U1` is `U1/3C`, its pin 9 is `U1/3C.9`, and a signal inside `U1` that does not
leave it through a port is `U1/NAME`. A signal that leaves through a port is the same signal as
the one it is connected to on the level above, and takes that name. The flattened netlist is
what the connections mean; making a block from a selection, or dissolving an instance back
into its level, never changes it (only the instance path in front of the names).

# Format version 3: pages

Version 3 makes one file hold a whole card with all its schematic pages (the SCSI card has 24,
the ND-120 CPU 50). The schema is `schema/nd-netlist-3.schema.json`. A file is written as version
3 exactly when it has a `pages` list; otherwise it stays version 1 or 2 as before, and versions 1
and 2 are still read. Blocks (version 2) are allowed in a version 3 file too.

## What belongs to a page and what to the card

| Belongs to | What |
|---|---|
| a page | every top-level part (chips and passive parts) names its page in `page`; a connector box (`connectors[].page`), an instance box (`instances[].page`), a stored wire path (`layout.wires[].page`) and a bus (`layout.buses[].page`) may name one, absent meaning the first page |
| the card | the signals (`nets`), the board, the PCB grid, the photos, the switches, the source pages, the display settings and the block definitions |

A signal is card-wide: one `nets` entry with every pin it joins, on whatever pages those pins
are. The reader's checks (every pin in one net at most, unique part references, the switch
blocks) are made over the whole card, not per page.

## Fields

| Field | What it is |
|---|---|
| `pages[]` | the card's pages, in order; at least one |
| `pages[].id` | unique in the file, such as `1`; parts name their page by it |
| `pages[].title` | the page's title |
| `pages[].source` | the original page it was read from: its place in `sources`, 1 = first |
| `pages[].sheetNumber` | the sheet number in the page's title block, as written |
| `pages[].note` | free text |
| `parts[].page` | the page the part is on; required on every top-level part. A part inside a block may name one of that block's own `pages` (the sheet it is drawn on, 2026-11-28), never a card page |
| `blocks[].pages[]` | optional (2026-11-27): the original pages that draw a block's inside, with the same fields as `pages[]`; ids are unique within the block. A computer-drawn ND card draws each box in full on its own sheets (card 3207: FLOPPY on sheet 5, its F_ND_INT on sheets 6-9). Each part inside the block may name the one it is on in its `page` |
| `pageLayout` | how the redrawn drawing is cut into pages: `as-original` (the default, also when absent) or `split`; drawing only |

```json
{ "format": "nd-netlist", "formatVersion": 3,
  "pages": [ { "id": "1", "title": "SYNCHRONOUS MODEM BUFFER 1050", "source": 1, "sheetNumber": "2A50" } ],
  "parts": [ { "ref": "13D", "type": "7442", "confidence": "read", "page": "1" } ] }
```

## Checks a version 3 reader makes

Everything versions 1 and 2 check, plus:

- the `pages` list has at least one page, ids are not empty and are unique;
- every top-level part names a page, and that page is in the list;
- a connector, instance, wire path or bus that names a page names one in the list;
- a page's `source` is a place in the `sources` list;
- a part inside a block names no page, or one of that block's own `pages` (never a card page:
  the block's instance has that);
- a block's own `pages` have unique ids within the block, and each `source` is a place in the
  `sources` list; a version 1 or 2 file has no block pages;
- a version 1 or 2 file has no `pages`, no `pageLayout` and no `page` on a part or connector;
- the symbol boxes pass their checks (see Symbol boxes below).

## Symbol boxes

`symbolBoxes[]` (version 3 only, card-wide) says where a read symbol is drawn on an original
page: a chip, one gate of a chip, a passive part, a circled backplane pin, a net-label diamond,
a wire dot or a label. A box never changes what is connected. The boxes tie the reading to the
drawing (the Original view draws them, and clicking one selects its part), and they are the
training data for the symbol finder (`models/README.md`).

| Field | What it is |
|---|---|
| `source` | the original page: its place in `sources`, 1 = first |
| `x`, `y`, `width`, `height` | the box in pixels of the source picture; for a PDF source, of the page rendered at `dpi` |
| `dpi` | for a PDF source only: the dots per inch the pixels are counted at |
| `kind` | `chip`, `gate`, `resistor`, `capacitor`, `switch`, `strap`, `ground`, `supply`, `circle`, `offpage`, `dot` or `label` |
| `ref` | the part it is (`13D`, `R5`); not for a circle, diamond, dot or label |
| `gate` | for a gate: which gate of the part, 1 = the part's first |
| `gateKind` | the gate kind the box shows (`nand`, `nor`, ...), for training |
| `text` | a label's text, or the connector pin a circle names (`P.81`, `P.C.a17`, `F.81`) |
| `net` | for a net-label diamond (`offpage`) only: the signal it names, a signal on the card |
| `by` | `hand` (a person drew it) or `tool` (the page analyser found it and a person or an agent accepted it) |
| `score` | for a box by the tool: how sure the finder was, 0..1 |
| `note` | free text |

```json
"symbolBoxes": [ { "source": 1, "x": 2219, "y": 1081, "width": 92, "height": 418,
  "kind": "chip", "ref": "15B", "by": "tool", "score": 0.909 } ]
```

A reader checks that each box names a source page the card has, has a width and height above
0, holds a kind from the list, names a part that is on the card (when it names one), names a
gate only together with a part, and was drawn by `hand` or `tool`; that a circle's `text`, when
given, is a connector pin (a connector, a dot and the pin), and that `net` is given only on an
`offpage` box and names a signal on the card. A box moved or sized by hand in the window becomes
`by: hand` and loses its `score`. A version 1 or 2 file has no
`symbolBoxes`; adding the first box to such a card converts it to version 3 (one page) in the
same step.

## Review boxes

`reviewBoxes[]` (any format version, card-wide) holds the boxes the chip finder marked on the
original pages, each with what a person said about it ([CARD-LIBRARY.md](CARD-LIBRARY.md),
"Checking the chip boxes"). They are kept apart from the symbol boxes: a review box names no
part and never changes what is connected. Once checked they are training data for the finder.

| Field | What it is |
|---|---|
| `source` | the original page: its place in `sources`, 1 = first |
| `x`, `y`, `width`, `height` | the box now, in pixels of the source picture (the fixed box when `state` is `fixed`) |
| `kind` | what the finder says is in it: `chip` (a whole chip drawn as one box) or `gate` (one gate symbol). One drawn shape is either a chip or a gate, never both: a chip drawn as one block (an 8098, a 74174) gets one chip box and no gate boxes inside it, so a gate box inside an accepted chip box is rejected (Ronny, card 1057, 2026-12-11) |
| `text` | for a `pin` (pin number) or `code` (position code) box only: the text in it |
| `ask` | why a person must look at the box's reading: the text of a `pin` or `code` box, or the code and type of a `chip` or `gate` box (no `ask`: two readers agreed, which is not a person's check) |
| `label` | for a `pin` box only: the text both readers read on the line at the pin (`GND`, `+5V`, `H`, a signal name); left out when none was read or the readers differed. The role pass compares it with the pin's role in the chip file |
| `gate` | for a `gate` box only: the gate symbol the finder says it is (`nand`, `nor`, `not`, `and`, `or`, `and-or-invert`, `buffer`, `other`) |
| `code`, `type` | on a `chip` or `gate` box: the position code and the catalogue chip type read at it, by the finder or a reader (`readBy`); a type must be in the chip catalogue. On a `pin` box: the chip the pin number stands at (`pin-owners`) |
| `readBy` | on a `chip` or `gate` box only: who read its `code` and `type` and when (`two readers, 2026-12-09`, `a person, 2026-12-09`); left out when the finder that drew the box read them |
| `score` | how sure the finder was, 0..1 |
| `finder` | which finder made it and when (`det-L3, 2026-11-29`) |
| `state` | `added` (a person drew the box: a chip or gate the finder missed; score 0, no finder), `not-checked`, `accepted` (one chip, edge to edge), `rejected` (no chip, or not one chip), `fixed` (a chip, the box moved or sized by hand) |
| `comment` | what the person said is wrong |
| `checkedBy` | who gave the box its state when it was not a person in the app, and the day (`an AI session, 2026-12-26`); left out for a person's check and on a box that is not checked. The MCP tools `set_review_box` and `add_review_box` write it unless the caller says a person made the check. Such a check counts like a person's (owner's decision 2026-12-26); the mark lets it be told apart, left out of a training round (`review-finish --person-only`) or looked over. A person who sets the state in the app takes the mark away. Checks made before 2026-12-26 carry no mark, whoever made them |
| `found` | for `fixed` only: the finder's own box (`x`, `y`, `width`, `height`) |

```json
"reviewBoxes": [ { "source": 1, "x": 1936, "y": 952, "width": 128, "height": 641, "kind": "chip",
  "code": "10B", "type": "74181", "score": 0.642, "finder": "det-L3, 2026-11-29", "state": "not-checked" } ]
```

The texts file `retroschematic read-texts <sheet> <source> <texts.json>` reads (also MCP
`import_read_texts`) holds three lists, each entry with a `box` (`[x, y, width, height]` in page
pixels), a `state` (`agreed` or `ask`) and, for `ask`, a `why`:
 - `pins` and `codes`: new `pin` and `code` boxes, with their `text` (and, on a pin, `label`);
 - `chips`: the `code` and `type` written at a chip or gate, stored on the page's `chip` or `gate`
   box its box overlaps most (at least half of the smaller box), with `readBy`. A reading on no
   box, two readings on one box, a code that is not a position code, or a type not in the chip
   catalogue is refused by name and nothing of the file is stored.

```json
{ "chips": [ { "box": [2546, 1251, 81, 406], "code": "21C", "type": "74LS240", "state": "agreed" },
             { "box": [2247, 1863, 79, 350], "code": "19F", "type": "74LS148", "state": "ask", "why": "19F or 19E" } ] }
```

A reader checks that each box names a source page the card has, has a width and height above 0,
a kind of `chip`, `gate`, `pin` or `code` (and `gate` only on a gate box), a score from 0 to 1 and one of the five states, that `found` is there exactly when
the state is `fixed`, and that `checkedBy` is not on a box that is not checked. Accepting, rejecting or un-checking a fixed box puts the finder's box back.

## Kept page analyses

The page analyser's result (its finds, `models/README.md`) is kept with the sheet, so reopening
the sheet does not need a new run. It is not part of the sheet JSON and never changes what is
connected; it is a held file beside the source pages:

- in a `.rsx`: the zip entry `analysis/HASH.json`;
- beside a `.rsc`: `SHEETNAME-files/analysis/HASH.json` (written on every save; a `.json` there
  that is no longer kept is deleted on save).

`HASH` is the SHA-256 of the page picture the analyser read: a picture source's own bytes, or a
PDF page as rendered for reading (300 dpi). A new run of the same source page (same file and PDF
page) replaces the older run. A run is kept as soon as it is made and the sheet then counts as
changed (also in read-only mode), so it is written on the next save.

```json
{ "format": "retroschematic-page-analysis", "version": 1, "made": "2026-11-29T12:00:00+01:00",
  "source": { "file": "sources/2A50-p64.png" },
  "key": { "image": "SHA-256 of the picture", "models": ["det-L3.onnx:SHA-256", "det-A.onnx:...", "letters-A.onnx:..."],
           "analyser": 1, "board": "nord-10", "threshold": 0.3, "findTurn": true, "catalogue": "SHA-256" },
  "result": { "style": "hand", "detector": "det-L3", "turnCw": 0, "scale": 1, "letterSize": 19.5,
              "pieces": 1234, "milliseconds": 4321, "finds": [ { "id": 1, "kind": "chip", "x": 2219, ... } ] } }
```

`key` is everything the finds depend on: the picture's hash (and `dpi` for a PDF page), the
SHA-256 of each model file, the analyser's version (`StoredAnalysis.AnalyserVersion`, raised by
hand when the analyser's steps change; a test keeps a hash of its source files and fails when they
change without that decision), the board grid, the drawing style when one was asked for, the
detector threshold, whether the page turn was looked for, and the SHA-256 of the catalogue's chip
names (sorted, one per line; they decide the chip type matched). A kept run is used only when
every value is the same as now. Otherwise it is refused, the window or the MCP tool says why
(another model file, another analyser version, another grid, the catalogue changed), and the
analyser runs again. On every save a kept run follows its source page when the save gives the page
a new link (packed into a `.rsx`, or a `.rsc` written in another folder), so a later run of the
page still replaces it; a kept run whose source (file and PDF page) is no longer on the card is
dropped, as it can be made again.

## Converting an older file

`retroschematic to-pages <sheet> [out]` (the window: File > "Convert to a card with pages"; MCP:
`add_page` on a card without pages converts it first) turns a version 1 or 2 file into version 3
with one page: the page takes the sheet's title and number, is read from the first source page,
and holds every part and connector box. Nothing that is connected changes, and the file reads
back exactly as written. Sheet 2A50 is stored this way (`.rsc` and `.rsx`).

## Drawn pages

The file holds the card's own pages; what the window draws is worked out from them, by the
card's `pageLayout`:

- **as the original** (`as-original`, default): one drawn page per card page, with the parts
  read from it. Drawn page ids are the card page ids.
- **split automatically** (`split`): a card page with more than 16 chips (passive parts not
  counted; the number is a choice) is drawn as several pages, `1.1`, `1.2`, ... The steps: every
  chip is a unit; a passive part joins the chip it serves, else the first chip it shares a
  signal with; chips of one type that share two or more signals (a register group: common
  clock and clear, common selects) are one unit; the number of pages is the chip count divided
  by 16, rounded up, and a page may take a quarter more than an even share but never more than
  16; the two units that share the most signals are joined over and over while the result fits;
  then the smallest groups are joined, again never past 16, until there are no more groups than
  pages (when no two fit together any more, the card gets more pages); last, a page with one
  chip joins another page that still has room for it. A unit that is over 16 by itself (a
  register group the split keeps whole) stays on one page and is named in a note. Supply lines
  do not count as shared signals.
  The file never changes.
- **connector boxes on pages** (both layouts): a connector box is drawn on every drawn page
  that one of its pins' signals reaches through a part or an instance there, and each box shows
  only the pins whose signals reach that page. A pin whose signal reaches no part or instance is
  drawn on the box's home page: the drawn page of its card page (the `connectors` entry's
  `page`, else the first) that shares the most signals with it.
- **buses on pages**: a bus in `layout.buses` belongs to its card page, and is drawn on a drawn
  page of that card page only when one of its member signals has a pin drawn there.

**Off-page markers.** On a drawn page only that page's parts, connector boxes and instances are
drawn. A signal with a pin on another page is never wired on this page; each of its pins here
gets the usual net-label diamond and name, followed by a small box naming the other drawn pages
it is on (`p. 2, 3`), the way a hand-drawn schematic names the sheet a line goes on to. Supply
lines get no marker. Clicking the box goes to the next of those pages and picks and traces the
signal there.
