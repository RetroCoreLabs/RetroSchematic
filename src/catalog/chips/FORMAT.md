# Chip files - format version 1

One file per chip type, `catalog/chips/<id>.json`, where `<id>` is the same id as the symbol in
`catalog/symbols/nd1976/`. The symbol file says how ND **draws** the part; the chip file says what
the part **is and does**: every pin with its role, the logic formula of every output, stored state,
and the electrical figures. Every fact comes from a datasheet that was actually read, named in
`sources`. Nothing is filled in from memory.

```json
{
  "catalogFormat": "nd-chip",
  "catalogFormatVersion": 1,
  "id": "74153",
  "family": "74",
  "title": "Dual 4-line to 1-line data selector/multiplexer",
  "package": "DIP-16",
  "sources": [
    {"document": "TI SN54153/SN74153 datasheet SDLS055A", "url": "https://www.ti.com/lit/ds/symlink/sn74153.pdf",
     "pages": "1-3", "familyUsed": "SN74153"}
  ],
  "pins": [
    {"pin": 16, "name": "VCC", "role": "power", "voltage": "+5 V"},
    {"pin": 8,  "name": "GND", "role": "ground"},
    {"pin": 2,  "name": "A",   "role": "input"},
    {"pin": 1,  "name": "1G",  "role": "enable", "active": "low", "controls": ["7"],
     "whenInactive": "low"},
    {"pin": 7,  "name": "1Y",  "role": "output", "outputType": "totem-pole"}
  ],
  "functions": [
    {"output": "7", "formula": "1Y = 1G' AND ((B'A' AND 1C0) OR (B'A AND 1C1) OR (BA' AND 1C2) OR (BA AND 1C3))",
     "text": "When 1G is low, 1Y follows the 1C input picked by B,A; when 1G is high, 1Y is low."}
  ],
  "state": null,
  "electrical": {
    "outputLowMaxCurrentMa": 16, "outputHighMaxCurrentMa": -0.8, "outputMaxVoltageV": null,
    "inputSchmitt": false, "notes": ""
  },
  "unknown": [],
  "notes": ""
}
```

## Family

`family` names the logic family of the part the file is for, read from its `id`. For an id that
is 74, then letters or none, then a digit, `family` is 74 followed by those same letters: `7400`
-> `74`, `74LS95B` -> `74LS`, `74S51` -> `74S`, `74F161` -> `74F`, `74H11` -> `74H`. So a file
for a family part never says only `74`, and a plain file never names a family. Other ids keep
their own words (`8000`, `MOS LSI`). `ChipFileTests.EveryFile_WithA74Id_NamesTheFamilyOfItsId`
checks it.

## Pins

`role` is one of:

| role | meaning | extra fields |
|---|---|---|
| `power` | supply pin | `voltage` |
| `ground` | ground | |
| `input` | ordinary logic input | `schmitt: true` if it is a Schmitt trigger input |
| `clock` | input whose EDGE makes something happen | `edge`: `rising` or `falling` |
| `enable` | input that switches outputs on or off | `active`: `high`/`low`; `controls`: the output pin numbers; `whenInactive`: what those outputs do when it is not active: `float` (three-state, Z), `low`, `high`, or `hold` |
| `output` | logic output | `outputType`: `totem-pole`, `open-collector`, `open-collector-high-voltage`, `open-collector-pull-up` (an open collector with a pull-up resistor inside the chip: the line is high when nothing pulls it low, with no resistor on the card, and other parts may pull it low, so the pin is also read as an input; the 7447's BI/RBO), `three-state`, `open-emitter`, `passive` (a tap of a passive delay line: no supply, the input level later) |
| `analog` | not a logic pin (timing resistor/capacitor, reference) | `text` |
| `nc` | not connected | |

Any pin may carry `text`: what the pin does, in a few plain words, taken from a datasheet named
in `sources` (with the page when it helps: "strobe of section 1, active low; while it is high 1Y
is low (function table, page 7-165)"). It is never made up; a pin the datasheet says nothing
about has no `text`. The viewer shows it on hover over the pin and in the "What it does" column
of the Details pin table; a pin without it shows nothing there. `ChipBehaviourTests` checks that
every `text` is words and that a file with any pin text names its datasheet in `sources`.

A clear, preset, load or reset input that acts at once (not on a clock edge) is `input` with
`"async": true` and `active`. An output that is three-state names its enable pin in `enabledBy`.

**A name the datasheet draws with a bar** (Q-bar, CLR-bar, G0-bar) is stored as its base name
and `"inverted": true`: `{"pin": 6, "name": "1Q", "inverted": true, "role": "output"}`. The
name itself never holds a ' or a /. Everywhere else in the file - formulas, `behaviour` pin
fields, `timing` `from`/`to` - that pin is written `/NAME` (`/1Q = NOT FF1`), so the 7474's
1Q and Q-bar stay two different names. A ' after a name in a formula still means NOT. The
viewer shows an inverted pin in the chosen name style: `/1Q` (the default), `~1Q`, or `1Q` with
a small 0. **A bar over only the end of a name** (74165 SHIFT/LOAD with the bar over LOAD:
low loads, high shifts; TMS4030 R/W with the bar over W: low writes) is stored as the plain name
plus `"barOver": "LOAD"`, the barred end. Formulas and every other field keep the plain name
(`SHIFT/LOAD`); the viewer marks only the barred end: `SHIFT//LOAD`, `SHIFT/~LOAD`, or
`SHIFT/LOAD` with a small 0. A pin has `inverted` or `barOver`, never both. The change from the old `1Q'` names was made by script on 2026-11-23
(`docs/pin-rename-2026-11-23.md` lists every change); `ChipPinNameTests` checks that every
formula still gives the truth table it gave before.

## Functions

One entry per output pin (or per group of identical outputs). `formula` uses `AND`, `OR`, `XOR`,
`NOT`, and `X'` for NOT X, with the datasheet's pin names (`/NAME` for a pin drawn with a bar, see Pins). `text` says the same in plain words. A
part with stored state (flip-flop, counter, register, memory, one-shot) says in `formula` what the
output is FROM the state, and describes in `state` how the state changes:

```json
"state": {"bits": 4, "changesOn": "rising edge of CLK",
          "rules": ["CLR low: Q = 0 at once", "LOAD low: Q = D,C,B,A at the clock edge", "..."]}
```

Analog or mixed parts (one-shots, line receivers, opto-couplers, regulators, memories) describe
their behaviour in `text` and `state` as far as the datasheet states it.

## Electrical

From the datasheet's recommended operating conditions, for the 74 (commercial) part:
`outputLowMaxCurrentMa` (IOL), `outputHighMaxCurrentMa` (IOH, negative = out of the pin),
`outputMaxVoltageV` (only for open-collector outputs: the highest voltage the pull-up may go to),
`inputSchmitt`, for Schmitt inputs `vtPlusV` and `vtMinusV` (the input voltages where the
input switches going up and going down) and `hysteresisV` (the difference), and `notes` for anything else that matters (for example "buffer: IOL 48 mA, three
times a standard gate").

## Timing

Propagation delay: the time from an input change to the output's response, measured between the
50% points of the two edges. Datasheets give it per direction of the OUTPUT edge:
`tPLH` (output goes low to high) and `tPHL` (output goes high to low), each with min, typ and max
(any may be missing). For flip-flops, registers and counters the clock-to-output delay is the same
thing measured from the clock edge. One entry per path the datasheet lists:

```json
"timing": [
  {"from": "A", "to": "Y", "edge": "PLH", "minNs": null, "typNs": 11, "maxNs": 22,
   "conditions": "VCC 5 V, CL 15 pF, RL 400 ohm, TA 25 C"},
  {"from": "CLK", "to": "Q", "edge": "PHL", "minNs": null, "typNs": 25, "maxNs": 40, "conditions": "..."}
]
```

Three-state outputs also have enable and disable times, with `edge` `PZH` (from floating to
high), `PZL` (floating to low), `PHZ` (high to floating) and `PLZ` (low to floating); `from` is
the enable pin.

`edge` is one of a fixed list. Besides the six above:

| edge | meaning |
|---|---|
| `PZX` / `PXZ` | output enable / disable time where the datasheet does not split it by level |
| `access` | memory: from the address or chip-select pin (`from`) until the data output is valid |
| `recovery` | memory: time the output needs after a write before a read is valid (sense recovery) |
| `rise` / `fall` | how long the output edge itself takes (opto-couplers, line drivers) |
| `turnOn` / `turnOff` | opto-coupler: from the input current change until the output reaches the stated level |
| `response` | line receiver: from the line input changing until the output responds |

`symbol` (optional) keeps the datasheet's own name for the figure (`tRAC`, `tACC`, `ta(CE)`).

`from` and `to` name exact pins, by the rules below. Setup,
hold and minimum pulse width go in `"timingLimits": [{"what": "setup", "pin": "D", "ref": "CLK",
"minNs": 20}]`. The highest clock rate is `{"what": "clock frequency", "pin": "CLK", "minMHz": 15,
"typMHz": 25}` (the datasheet's "fmax": the guaranteed minimum of the maximum rate, and typical). A missing figure is `null`, never guessed; a missing minimum means the datasheet
gives none - the path-delay function then uses 0 ns for that minimum and says so.

### Timing limits the simulator checks

`LogicSim` (delay mode only) checks a `timingLimits` entry when all of these hold
(`ChipTimingLimits` in RetroSchematic.Model); every other entry is listed in the run's
`timingLimitsNotChecked` with the reason, never guessed:

- `what` is exactly `setup`, `hold`, `pulse width high` or `pulse width low`, and `minNs` is a number
  (for a clock frequency, `minMHz`, see below);
  `pulse width` (or `pulseWidth`) counts too when the pin word ends in ` high` or ` low`, perhaps
  followed by the datasheet's symbol in brackets (`CLK high`, `CE high (tCE)`); one with no level
  in the pin word (`CLOCK`, `CLOCK or CLEAR`) is not checked; `max clock frequency`,
  `maxClockFrequency` and `clock frequency` count when `minMHz` is a number (the lowest fmax the
  datasheet guarantees), and are checked as a clock period: two rising edges, or two falling edges,
  of the pin at least 1000 / minMHz ns apart; `clock period` with `minNs` is checked the same way.
  `cycleTime` is not checked: a chip can give more than one for the same pin (TMS4030: read or write
  470 ns, read-modify-write 710 ns), and the kind of cycle is not seen on the pin;
- `pin` is a pin name as the file writes it (`/NAME` for a barred pin), or a name that becomes one
  with a section number in front (`CK` covers `1CK` and `2CK`; `/Q` covers `/1Q`); a setup entry may
  end in ` (high-level data)` or ` (low-level data)`, and is then checked only when the data pin is
  at that level at the edge (the TI sheets' two setup figures);
- for setup and hold, `ref` is a pin name followed by ` rising` or ` falling` (`CK rising`); with a
  section number the reference pin of the same section is used. A pulse width has no `ref`.

What is measured: only a change from one known level to the other counts (a change to or from X
or Z leaves the time not known, and no fault is reported from it). Setup: the time from the data
pin's last change to the reference edge (0 when both change at one moment). Hold: the time from
the edge to the data pin's next change. Pulse width: the time the pin stayed at the level. Each
broken limit is a timing fault (time, chip, pin, limit, measured), shown in the run result, the
script JSON (`timingFaults`), the MCP tools and the window; the script step
`expect no timing faults` fails when there is one. `LogicSimTimingLimitTests` checks it.

### Naming the pins of a timing entry

The simulator (LogicSim) takes an output's delay only from entries whose `from` and `to` name its
pins exactly (`TimingPins` in RetroSchematic.Model reads them); an entry in loose words is not used,
and the simulator says so in its notes and uses a 1 ns unit delay. Each field is:

- `any`: every input (in `from`) or every output (in `to`), alone in the field.
- A list of terms split by commas: `"A, B, C"`. The entry covers each output in `to`, from any of
  the inputs in `from`.
- A term is a pin name exactly as the file writes it (`/NAME` for a pin drawn with a bar, see
  Pins), or `#N` for pin number N.
- A term may hold one `*` standing for a section number (one or more digits): `*A` is 1A, 2A, ...
  When `to` holds a `*`, the entry is one path per section number that the first `*` term of `to`
  matches, and every `*` in `from` takes the same number. `*` in `from` needs a `*` in `to`.

Examples:

| datasheet's words | from | to |
|---|---|---|
| 7400: from A or B to Y (each gate alike) | `*A, *B` | `*Y` |
| 74153: from Data to Y | `*C0, *C1, *C2, *C3` | `*Y` |
| 74153: from Select to Y | `A, B` | `1Y, 2Y` |
| 74174: from Clock to any Q | `CLOCK` | `1Q, 2Q, 3Q, 4Q, 5Q, 6Q` |
| 8097: from A to Y | `A*` | `Y*` |
| 74221: from Clear to Q-bar | `/*CLR` | `/*Q` |

A family part (74LS00, 74S04, 74F74) with no file of its own is read from the plain file (or the
74S file) for its pins and logic. Its delays are taken from that file only when one of its
sources has `familyUsed` naming that very part (`SN74LS11` names 74LS11). A revision letter is
never dropped by this rule (`SN74LS125A` does not name 74LS125): revisions have their own sets,
see Revisions below. Otherwise the simulator uses the 1 ns unit delay and says "family delays not known"
in its notes. A family file is made by copying the plain file and editing id, family, sources,
electrical, timing, timingLimits, unknown, notes and the page citations from the family's datasheet.

Where the datasheet's words cover pins that a single field cannot (74240: G1 enables only the 1Y
outputs), the entry is written once per group with the same figures. `ChipTimingTests` checks that
every entry of every chip used on a card sheet (sheets/**) resolves; entries still in loose words
are listed in docs/BUGS.md (B23).

## Revisions

One chip file per part. A revision of the same part (the A in 74LS74A, the B in 75176B) is
not a file of its own: it is a set in the part's `revisions` list, holding only what differs.
The file's own top-level `timing`, `timingLimits`, `electrical` and `sources` are the default
set, for the part with no letter. Pins, functions and behaviour are shared by every revision.
Families (74, 74LS, 74S, 74F) are different parts and keep their own files.

```json
"revisions": [
  {"revision": "A", "part": "74LS74A",
   "sources": [{"document": "TI The TTL Data Book, 2nd ed. 1976", "pages": "6-56, 6-57", "familyUsed": "SN74LS74A"}],
   "timing": [ ... ], "timingLimits": [ ... ], "electrical": { ... }}
]
```

| field | meaning |
|---|---|
| `revision` | the letter, one upper-case letter |
| `part` | the exact type the drawing writes: the file's `id` followed by the letter |
| `sources` | the datasheets the set's figures were read from (always at least one) |
| `timing`, `timingLimits`, `electrical` | optional; a field the set leaves out is the default set's |

A drawing's type picks the set exactly: a part typed `74LS74A` with no `74LS74A.json` is read from
`74LS74.json` when its `revisions` list has a set whose `part` is `74LS74A`, and the simulator then
takes that set's `timing` (`ChipInfo.Revision`, `ChipTimingReader.Read(path, revision)`). A letter
the list does not name is not found. A part typed `74LS74` gets the default set. Where the only
datasheet read is the revision's (the 1976 TI book lists the SN74LS74A, no plain 'LS74), the
default set is left empty (`timing: []`, electrical figures `null`, a line in `unknown`), so the
plain part runs with the 1 ns unit delay and says so. Files with a revisions set (2026-11-29):
74LS74, 74151, 74F161, 75107, 75108, 75361 (A, all figures), 75176 (B, all figures), 74LS125 and
74LS139 (A, sources only: their default figures equal the A sheet's, see their `notes`).
`ChipRevisionTests` checks every set.

Files whose source names a part with a letter that was not moved (TL061C, MC14536B, 2532B) are
left as they are: whether that letter is a revision of the same part was not checked.

## Cases

One chip file per chip, also when the maker sells it in several cases with different pin
numbers. The file's top-level `package` and the `pin` numbers of `pins` are the main case. Each
other case is a set in the `cases` list that gives, by pin name, the number every pin has in that
case. Roles, formulas, behaviour, timing and revisions are the chip's and are stored once
(owner's decision, 2026-12-26: a second file for the same chip would store all of that twice).

```json
"package": "DIP-14",
"cases": [
  {"case": "P", "package": "DIP-8",
   "sources": [{"document": "TI The Interface Circuits Data Book 2nd ed. 1974", "pages": "5-15", "familyUsed": "SN75361A"}],
   "pins": {"1A": 1, "E": 2, "2A": 3, "GND": 4, "VCC2": 5, "2Y": 6, "1Y": 7, "VCC1": 8}}
]
```

| field | meaning |
|---|---|
| `case` | the maker's letter for the case, the one written after the type; one of the package suffixes of Names below, so the written type finds it |
| `package` | the case in the words of the top-level `package` field |
| `sources` | the datasheet page the pin numbers were read from (always at least one) |
| `pins` | pin name to pin number in this case; a pin drawn with a bar is named `/NAME`; a name the chip has on several pins (two GND pins) has a list of numbers, in the order the file lists those pins |
| `nc` | optional: the pin numbers of this case with nothing inside |
| `text` | optional: a few plain words about the case |

Every pin of the file that is not `nc` must have a number in every case; the main case's `nc`
pins are its own and are left out of another case.

**A card picks the case by the type it writes**: the file's id (with a revision letter, if any)
followed by the case's letter. `75361P` is the 8-pin case of `75361.json`, `75361AP` its
revision A in that case; `75361`, `75361N` and `75361J` are the main case. No other field on the
part says the case. `ChipCases.Apply` gives the file as it reads for a case: the pins carry the
case's numbers, and so does every place the file names a pin by number (`functions[].output`, a
pin's `controls`, an `enabledBy` written as a number), so every reader of a chip file works on a
case without knowing of cases. `ChipInfo.Case` names the case, `ChipInfo.Cases` lists the file's
other cases, `ChipCatalog.Types()` and `list_chips` list each as a type, and `get_chip` says
which case the pin numbers are. `tools/card-readings.py` follows the same rule (`case_pins`).
Where the drawing prints the type without the letter and the drawn pin numbers show the case,
the part is written with the letter and marked as worked out (card 1060, position 16B-C).
Files with cases (2026-12-26): 75361 (P). `ChipCaseTests` checks every case of every file.

## Names

A drawing's type finds its file in this order (`ChipCatalog.Get`); the first that gives a file wins,
so an exact file always wins:

1. the exact name (`MC4007.json` for MC4007);
1a. a file that lists the name in its `alsoNamed` (below): `MSD047` -> `7447.json`;
2. a revision set of the part's file (74LS74A, see Revisions);
3. the plain or the Schottky file of a 74 family part (see Naming the pins of a timing entry);
4. the other forms of the name (`ChipCatalog.NameForms`), each tried by steps 1-3: the part before
   a slash (`VP12/12` -> `VP12`), then without a maker's prefix, without a package suffix, and
   without both (`SN74LS00N` -> `74LS00N`, `SN74LS00`, `74LS00`); when the file found lists a
   case named by the suffix that was dropped, the chip is read as that case (see Cases); a name with dashes is then
   tried the same way with the dashes taken out (`DC10-35T` -> `DC1035T`).

**Another name for the same chip.** A chip file may answer to other names than its `id`, each
with the source that ties the name to this chip: `"alsoNamed": [{"name": "MSD047", "source":
"NORD-10 card 1029: the parts list prints 2 - MSD 047 (7447)", "text": "..."}]`. The name is
written as a card writes the type (no blanks). A card keeps the name its drawing prints; the
lookup finds the file, and `ReadFrom` names it. A name that has a file of its own is that file.
A name is never added without a source that was read (owner's decision 2026-12-26, for card
1029). `ChipNameLookupTests` checks every entry.

Maker prefixes (dropped only when a digit follows): `SN`, `DM`, `MC`, `N` (owner's list,
2026-11-29). Package suffixes (dropped only after a digit, or after a revision letter that follows a
digit): `CP`, `N`, `J`, `W`, `D`, `P`, `L`. The file found is named in `ReadFrom`.
`ChipNameLookupTests` checks it.

## Unknown

Anything the datasheet that was read does not settle, in words. A field that is not known is
`null` and listed here; it is never guessed.

## Behaviour

`functions` and `state` say what the chip does in the datasheet's words. `behaviour` says the
same as data a simulator can run, and the test `ChipBehaviourTests` checks it for every chip
file: every formula is read by the formula reader (`RetroSchematic.Model/ChipFormula.cs`),
every pin it names exists, every output pin has an entry, every fact has a `source`.

```json
"behaviour": {
  "kind": "logic",
  "source": "6-46 - TI The TTL Data Book, 2nd ed. 1976",
  "stored": [
    {"name": "FF1", "kind": "flip-flop", "next": "FF1 = 1D",
     "clock": {"pin": "1CK", "edge": "rising"},
     "set": {"pin": "1PR", "active": "low"}, "clear": {"pin": "1CLR", "active": "low"},
     "whenSetAndClear": "neither wins: Q and Q' are both high while both act",
     "source": "6-46 function table"}
  ],
  "outputs": [
    {"pin": "1Q", "formula": "1Q = FF1", "type": "totem-pole", "source": "..."},
    {"pin": "Y1", "formula": "Y1 = A1", "type": "three-state",
     "outputEnable": {"pins": [{"pin": "G1", "active": "low"}], "disabled": "Z"}, "source": "..."}
  ]
}
```

| field | meaning |
|---|---|
| `kind` | `logic`, or `none` with a `reason` when there is no datasheet or no logic function (an optocoupler). A chip whose datasheet does describe a behaviour never gets `none`. |
| `outputs[]` | one per output pin: `formula` (its value while it drives), `type` (`totem-pole`, `open-collector`, `open-collector-high-voltage`, `three-state`, `open-emitter`, `passive`), `outputEnable`. A `passive` output (DC1035T delay line tap: `T50 = IN` with a 50 ns timing entry) gets every change of its formula after its delay, however short the pulse (transport delay); every other output drops a change that a newer one replaces before it arrives (inertial delay). It drives the line like a totem-pole output, it is not drawn as a gate, and in logic-only mode the chip gives X and says it needs delay mode |
| `outputEnable` | `pins`: every pin that must be at its `active` level (`high`/`low`) for the output to drive; `when` (optional): a formula expression that must also be 1, for an enable made from stored bits (a RAM drives only while `CE AND NOT LCS`, LCS being chip select latched at the rise of CE); at least one of the two; `disabled`: `Z` (floats), `0` or `1` while it does not |
| `stored[]` | one per stored bit. `kind`: `flip-flop`, `latch`, `counter`, `one-shot`. `next`: the value it takes, as a formula with the bit's name as target. `clock`: `pin` or `when` (an expression, for a clock made of several pins or a ripple stage) and `edge`: `rising` (L->H), `falling` (H->L), `level-high`, `level-low` (a latch follows while the level holds). `set`/`clear`: a pin that forces 1/0 at once, with `whenSetAndClear` saying which wins. `async`: a list of `{when, value}` rules for an at-once load that needs more than one pin; the first that acts wins. A one-shot has `pulseWidth` (datasheet words) and `retriggerable` instead of `next`. |
| `pulseFormula` | one-shot only, optional: the datasheet's width formula as data, width in seconds = `k` x Cext (F) x (Rext (ohm) + `addOhm`). Rext is the one resistor from `rPin` to a high supply on the sheet, Cext the one capacitor between the two `cPins`; `minCextPf`: the formula holds only above this capacitor value; `withoutDiode: true`: it is for the circuit with no diode on `rPin`; `source`. 74221: `k` 0.6931 (ln 2); 74123: `k` 0.28, `addOhm` 700, `minCextPf` 1000. `kGraph` (optional): `{readFrom: "graph", source, points: [{cextPf, k}]}`, K read from a datasheet graph at named capacitor values, used at or below `minCextPf`: the simulator takes K on a straight line between the two read points on each side (along the log of Cext, as the graph's axis is logarithmic), never outside the first and last point; outside them the pulse is X with a note naming the range. 74LS123: nine points from 100 pF to 1 uF read from TI SDLS043 page 9, Figure 7. Without it the simulator gives the pulse as X |
| `internal[]` | named steps (`formula` with the step's name as target), such as an adder's carries |
| `conditions[]` | logic values made from analog levels (`name`, `meaning` with the datasheet's thresholds), such as a line receiver's input threshold |
| `memory` | `name`, `words`, `width`, `address` (least significant first; pins, or stored bits when the chip latches its address: the 2107B takes A0..A11 into LA0..LA11 at the rise of CE, the MK4096 takes A0..A5 into ROW0..ROW5 at the fall of RAS and into COL0..COL5 at the fall of CAS, and `address` lists those bits), `writeAddress` when it differs, `dataIn`, `write` (`when` + `edge`); formulas read the addressed word's bit n as name + n (`M1`) |

Names of stored bits, internal steps, conditions and memory bits may be used in formulas like
pin names, so they must not be the same as a pin name.

### What the viewer makes from it

The Details panel's "How it works" card is generated from `behaviour` alone
(`RetroSchematic.Model/ChipHowItWorks.cs`): outputs whose formulas have the same shape form one
group; each group gets the truth table of its first output (`ChipTruthTable.cs`: every input
level is tried, with the enable pins active, then rows that differ in one input only are joined
with X, as the datasheets write them; the output-enable rows come first; an output with more
than 8 inputs, or one read from stored bits, gets no table and says why). Clock, set, clear and
`async` rules become lines. `ChipStepper.cs` runs the stored bits step by step with 0, 1 and X
(not known); `ChipHowItWorksTests` checks the generated tables against the datasheets'
function tables (7486, 74153, 74157, 74S157) and runs a 7474 through clock, preset and clear.
So an output formula must give the datasheet's level in every row of its function table,
including the rows where preset and clear act together (the 7474's Q is
`FF1 OR (1PR' AND 1CLR')`: both outputs are high then).

### What the simulator makes from it

`RetroSchematic.Model/Sim/LogicSim.cs` (PLAN.md section 9) runs `behaviour` on a whole sheet,
with 0, 1, X and Z, and the `timing` list for delays: an output changes after the largest
typical delay (the maximum when no typical is printed) of the entries whose `from` is the input
that changed (or `any`) and whose `to` is the output (or `any`, or `Y` for every output of
identical gates when the chip has no pin Y), for the output's edge (`PLH`, `PHL`, `PZH`, `PZL`,
`PHZ`, `PLZ`, `PZX`, `PXZ`). When no entry matches it uses 1 ns and names the output in its
notes (docs/BUGS.md B23). A one-shot's width comes from `pulseFormula`. A RAM (a `memory` with
`write`) holds the words written to it: every word is X at power-on, a write sets the addressed
word while (`level-high`) or as (`rising`) the condition holds, and a read gives the addressed word;
an address bit or write condition that is X spoils only the bits that differ among the words it
could mean. A ROM or PROM (no `write`) reads X, as its contents are not known. An analog
condition is X.

