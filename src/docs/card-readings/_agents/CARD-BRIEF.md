# Brief: read one Norsk Data card drawing into reading files

You read ONE card's hand-drawn logic drawing, pin by pin, into text reading files. The
repository is at the repository root (Bash paths the repository root). You may READ
anything there and run read-only Python tools from it. You may WRITE only inside your own folder:

    src/docs/card-readings/<card>\

(<card> = the card number you were given; make the folder). Tile pictures you cut for looking
go in a sub-folder `tiles` there. Do not write, build, test, commit, stash or delete anything in
the repository. No git worktrees, no copies of the repository, no files anywhere else, nothing in
a drive root. Do not start the RetroSchematic window program, do not kill any process. Stay out
of every RetroCore folder.

## Read first

- src/docs/READING-A-CARD.md (the checklist) and src/docs/3207-readings/README.md (the file
  format: lines `block`, `page`, `part`, `gate`, `net`, `open`, `inferred`, `nc`, `note` ...),
  and one finished example, src/docs/3207-readings/p05.txt.
- The skill text on reading ND drawings if you can open it:
  %USERPROFILE%\.claude\skills\nd-schematics\SKILL.md (gate symbols, the 0/1 level digit after
  a signal name, circled backplane pin numbers, position codes such as 13E).
- The card file (JSON) you were given: its `sources` list names the page pictures (under the
  card's `-files/sources` folder), its `parts` are the chips already placed (position and type),
  and its `reviewBoxes` hold the checked chip and gate boxes with their page positions.
- The chip catalogue src/catalog/chips/<type>.json for every chip type on the card: the pins a
  chip really has. A 74LS/74S part is served by the plain file 74<number>.json.

## How

1. Cut the page into tiles big enough to read (Python PIL; about 900 x 700 pixels of the page
   per tile, enlarged 2x, with overlap) and look at every tile with the Read tool. Never trust
   OCR text.
2. For every chip and every gate symbol: read the pin numbers written at its wires. Prove what
   each symbol is by matching the drawn pin numbers to the catalogue pinout. Write `part` and
   `gate` lines.
3. Follow every wire from pin to pin. A wire that ends with a name joins every other end with
   the same name and level. Circled numbers at the page edge are backplane pins: read
   src/docs/READING-A-CARD.md for how they are written. Write `net` lines with the name as
   printed (a tilde for active low as the README says).
4. RULE: nothing is guessed. A pin you cannot settle from the drawing goes on an `open` line
   with a `note` saying why. A pin placed by reasoning and not by a printed number goes on
   `inferred`. Model knowledge is not a reading.
5. Run the check until it reports 0 problems:
       cd the repository root/src && python -I tools/card-readings.py check "<your folder>"
   (If the tool refuses a folder outside the repository, say so in the report and do not
   work around it.)
6. Also write `pins.tsv` in your folder: one line per pin number you read on the page, with
   tab-separated columns: source index (0 for the first page), x, y (pixel position of the
   wire end at the chip or gate outline, in the full page picture), part position, pin number.
   These are the right answers the program's own wire reader is measured against, so only pins
   whose number you read on the drawing, with an honest pixel position (within about 10 px).

## Report back (final message)

- the files you wrote (full paths) and the check's result line
- counts: parts, gates, nets, pins in nets, pins open, pins inferred
- every chip type with no catalogue file
- anything in the card file's placed chips that the drawing shows to be wrong (do not change it)

## Added rules (learned from the first card read this way, 1113)

- One page, no blocks: use `block <CARD TITLE IN CAPITALS, ONE WORD OR WITH UNDERSCORES>`,
  `page 1`, file `p01.txt` (a card with more pages: one file per page, `p01.txt`, `p02.txt`,
  and read 3207-readings to see how blocks and pages go together).
- The README's lines `nc`, `supply`, `connector`, `open`, `inferred` are all yours to use. A
  supply the card has besides +5V and GND (+24V, -12V, COMMON ...) needs a `supply` line.
- Circled backplane pins: write the plug as a part and a connector the way the finished
  reading of 1113 does (src/docs/card-readings/1113\p01.txt:
  `part P NORD10_IO_CARD` and `connector P nord10-io-card-backplane`); look in
  src/catalog/connectors for the connector that fits your card's machine and say which you used.
- The SAME NAME is not always the same wire. If joining two ends with the same name and level
  would tie two outputs together, or the drawing shows them as different wires, keep them
  apart, name the second after one of its pins (`6B_11`) and write a `note`.
- Level digit: 0 after a name = active low = tilde as the README says; 1 = no mark.
- Resistors, capacitors, transistors, lamps, switch blocks: follow src/docs/FORMAT.md for their
  refs (`R-6A-1` style when the drawing prints no name). A switch block of which only lever
  numbers are printed: its pins go on `inferred` with a note.
- Things with no line type (switch positions as drawn, a dot with a stub and no part) go in
  `note` lines.
- pins.tsv: source index 0 = the first page. The point is where that pin's own line meets the
  chip or gate outline. To place a point within 10 px, zoom 3x with a page-coordinate grid
  drawn on the tile. Draw your points back over the page and look before you report.

## Added rules (from the second card, 1016)

- The circled pins: use the `connector P nord10-io-card-backplane ...` line ONLY when the
  supply pins drawn on your card fit that catalogue file (src/catalog/connectors/
  nord10-io-card-backplane.json: +5V on 0, 1, 98, 99; GND on 2, 3, 96, 97; bus on 6-55). If
  they do not fit (the card sits in another kind of position), write `part P NORD10-CARD-EDGE`
  with NO connector line: the pins are then stored as P.<n> of a connector not known yet.
- Parts with no printed reference are named as src/docs/FORMAT.md says (`R-<position>-<n>`,
  `C-<position>-<n>` after the chip position they stand at), never R1, C1.
- Pin positions for pins.tsv: the checked box edges in the card file (reviewBoxes, in page
  pixels) plus a scan of the picture's columns or rows for the wire give positions good to a
  pixel or two; that is better than reading them off tiles.
- Two names on one wire: the net takes the name at the driver; the other goes in a `note`.
- A transistor's pins are written 1, 2, 3 (1 emitter, 2 base, 3 collector), with a note; pin
  names such as E, B, C are refused by the card format.

## Added rules (from cards 1057, 1079, 1103)

- A resistor or capacitor with NO value printed is written with the type `R` or `C` (nothing
  else: no made-up names such as RC_1/2W or C-POL); what the drawing prints beside it (a power
  rating, a + sign) goes in a `note`. A lamp is `LAMP`.
- The connector line once more: use `connector P nord10-io-card-backplane` only if the NAMES
  the drawing prints at circles 10-55 are the bus names that file gives those pin numbers
  (read its pinMap). If the drawing's names there are the card's own, the position is not an
  I/O bus position: write `part P NORD10-CARD-EDGE` and no connector line.
- A type taken from the page's parts list because none is printed at the symbol: write it as
  the list prints it, with the revision letter if the list has one (DM8820A is written 8820A),
  and a `note` that it comes from the list.

## Added rules (from cards 1041, 1104, 1109, 1121)

- A part whose TYPE is not printed at its symbol (taken from the parts list, from the pin
  numbers, or from the photo chip prints in the card file): add its ref alone to an
  `inferred` line (`inferred 4C 17B 19C`) and say in a `note` where the type comes from. The
  card file then marks that part's type as worked out.
- If a type cannot be told apart from others with the same pins (a gate symbol with no type
  printed, no parts list, no photo print: 7400 or 7403 or 7438), do NOT pick one. Say so in
  the report and list those positions; the card then waits for the board photo.
- Never make up a type name (RESISTOR_PACK_2.2K, NORD10_CARD_PLUG, 220OHM/330OHM). The plug is
  `NORD10-CARD-EDGE`; a resistor pack with no type printed is left out of the parts and
  described in a `note`, with its lines named after the pins they reach.
- Delete your helper scripts from the tiles folder before you report.

## Added rules (from cards 1001 to 1009, 1036, 1052, 1061, 1097)

- Nothing that is not drawn goes into the reading: no part taken from a parts-list count, no
  pin put on a net by reasoning about what must drive it.
- A line with no pin number printed gets no pin: write a note that names the line.
- A resistor or other end on a bare supply bar with no text is `open`, with a note. Never put
  it on +5V because other bars on the page say +5V.
- A signal name printed at two different wires: an input that only carries the name goes on
  `open`, with a note. Do not pick one wire.
- A blotted pin number that you settle from the other pins of the same gate goes on an
  `inferred` line with a note (what is seen, why that number). If nothing printed settles it,
  leave the pin out and write a note.
- Positions drawn alike with no type, where the parts list does not say which is which (for
  example three 7404 and one 7414): leave those part lines out, keep their gates and nets, and
  say so. Same when a type digit is written over and reads two ways.
- A type worked out from the parts list, where each symbol kind fits exactly one list line and
  the drawn pin numbers fit the chip, is written, with the part's ref on an `inferred` line.
- Do not build or run dotnet. The read-only Python check tool is allowed.
