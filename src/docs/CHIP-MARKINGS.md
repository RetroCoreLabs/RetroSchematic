# Reading the print on a chip

The chips on a board photo carry printed text: who made the chip, what it is, when and where.
RetroSchematic reads that text off the photo (stored per chip as `print` in `photos[].chips`, see
[FORMAT.md](FORMAT.md)) and takes it apart. The code is `RetroSchematic.Model/ChipMarking.cs`;
the tests with real prints from card 1002 are in `tests/RetroSchematic.Tests/ChipMarkingTests.cs`.

In the window, pick a chip in the PCB front check: the chip section under Details has a foldable
part **"The print decoded"** with one line per piece of the print: what is printed, what it means,
and the source of the rule in square brackets. Over MCP, `photo_check_report` gives the maker,
the other numbers and the date for each chip.

Every rule below carries its status, as everywhere in this repository:

- **CHECKED**: a source says so; the link is given.
- **NOT CHECKED**: fits what we see, but no source confirms it. The window writes "not checked".
- **OPEN**: not known. The window writes "not understood" and does not guess.

## What a print holds

A 1970s TTL chip usually has two or three lines. Which line holds what differs per maker, so the
decoder does not go by line; it reads every word and decides what each one is.

| Piece | Example | Meaning |
|---|---|---|
| Maker letters before the number | `SN`74161N, `DM`74189N, `DS`8831N | who made it |
| Temperature range | SN`74`161N | 74 = commercial, 54 = military |
| Family letters | 74`LS`00 | none = standard TTL; LS, S, H, L ... |
| Function number | SN74`161`N | the chip itself |
| Package letters after the number | SN74161`N`, 74157`PC` | the case |
| Date code | `7827`, `/730` | year and week made |
| Country | `INDONESIA`, `PHILIPPINES` | where it was assembled |
| Other letters | `UK`, `G`, `M` | plant, lot or mask codes: mostly OPEN |

## The rules

### Texas Instruments (SN)

- `SN` before the number = Texas Instruments. `N` after it = plastic DIP. A 4-digit line is
  year and week, YYWW: `7645` = week 45 of 1976. **CHECKED**:
  [Wikipedia, 7400-series integrated circuits](https://en.wikipedia.org/wiki/7400-series_integrated_circuits)
  (the SN7400N example in the introduction).
- 74 = commercial range 0 to 70 C, 54 = military -55 to 125 C. **CHECKED**: same article.
- TI also used a 3-digit YWW code on some parts. **NOT CHECKED** for TI:
  [telcontar.net, IC date codes](https://telcontar.net/KBK/tech/IC_dates) says so from comparison
  with other makers' chips only.
- A single letter glued to the date (`G7827`) or standing beside it (`UK`, `M7806`): **OPEN**. It
  is split off and shown as "not understood"; the date after it is still read.

### National Semiconductor (DM, DS)

- National's application report **SNOA039C, "Device Marking Conventions"**: the first line holds
  the maker's information (logo, plant codes, date code, die run code), the second line the part
  number; a 3-digit date code is YWW, the last digit of the year followed by the week (week 48 of
  1999 = `948`). **CHECKED**:
  [SNOA039C (pdf4pro copy)](https://pdf4pro.com/cdn/device-marking-conventions-rev-c-1b99f2.pdf).
  The report is from 2004-2005; that the 1970s parts follow the same YWW form is **NOT CHECKED**,
  but every National date on card 1002 fits it.
- The slash before the date (`/730`) is read as a mark before the date. **NOT CHECKED**: a forum
  answer says the top line often has "a symbol like a colon, plus, slash" before the code:
  [allaboutcircuits forum](https://forum.allaboutcircuits.com/threads/help-identifying-national-semiconductor-i-c.170923/).
- National printed **its own number beside the 74 number it equals**: `DM8599N DM74189N` is one
  chip, a 74189 64-bit RAM. **CHECKED**: a National price list line reads "74189 16 64-bit RAM
  tri-state (DM8599N)":
  [Williams College 74LS databook](https://www.cs.williams.edu/~tom/courses/237/labs/Lab6-74LSDataBook.pdf).
  The decoder gives the **74 number as the type** (the drawings name 74 types) and lists the
  other as "also numbered". The chip catalogue may hold the chip under either number (this one
  is `catalog/chips/8599.json`); the catalogue entry is found under any number printed.
- `DS` numbers (DS8831N) are National's interface chips, with no 74 number: the type is the
  National number itself (8831).

### Fairchild (F)

- 4-digit dates read as YYWW. **NOT CHECKED** as a rule, but museum pieces fit it: a Fairchild
  part dated 1972 carries `7206`, one from 1973 carries `7342`
  ([Computer History Museum](https://www.computerhistory.org/collections/catalog/102696875)).
- The lone `F` taken as Fairchild's mark, and `PC` as plastic DIP (`DC` ceramic): **NOT CHECKED**.
- Assembly in Indonesia, printed in words, is consistent with other Fairchild parts of the
  period ([Computer History Museum, made in Indonesia](https://www.computerhistory.org/collections/catalog/102731636)).

### A one-digit year

A 3-digit date gives only the last digit of the year, so the decade is open. The decoder takes it
from the 4-digit dates of the other chips on the same photo (the most common decade). On card 1002
the TI and Fairchild chips say 1977-78, so National's `/730` becomes week 30 of **1977**, and the
window says where the decade came from. With no 4-digit date on the board it says "a year ending
in 7" and leaves the year open.

## Worked example: card 1002, position 10C

Printed: `DM8599N` / `DM74189N` / `/730`

| Printed | Read as | Status |
|---|---|---|
| DM | maker: National Semiconductor | CHECKED (price list pairing) |
| 8599 | National's own number for the chip | CHECKED |
| 74189 | the type: 64-bit tri-state RAM | CHECKED |
| 74 | commercial temperature range | CHECKED |
| N | plastic DIP | NOT CHECKED for National |
| /730 | week 30 of 1977 (decade from the board) | CHECKED form, decade inferred |

The drawing has 10C as a 7485; the photo says 74189, so the check marks 10C **DIFFERS**.

## What is still open

- The extra letters on TI chips (`UK`, `G`, `M` before a date). Likely plant or mask codes; no
  source found yet.
- Signetics (`N` prefix), Motorola (`MC`) and Philips markings: no chip of theirs has been read
  yet, so no rules are written for them.
- Family letters other than none (standard TTL) are shown but their meaning is not checked
  against a source.

Add a rule here and in `ChipMarking.cs` together, with its source, and a test with the real print.
