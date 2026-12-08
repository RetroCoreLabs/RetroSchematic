# Candidate symbols

A symbol seen on an ND drawing that is **not** in ND's symbol manual (ND-13.003.01) waits here
until the owner approves it. Only then does it move into `catalog/symbols/nd1976/`.

Each candidate is one `<id>.json` file with a `<id>.png` cut-out beside it:

| Field | What it holds |
|---|---|
| `chipType` | the chip type the reader thinks it is (required; the sheet check reads it) |
| `source` | the drawing and page where the shape was seen |
| `description` | the shape in plain words |
| `positionCode` | the board position written next to it on the drawing |
| `pins` | the pin numbers drawn on it |
| `guess` | what is guessed and why, marked as a guess |
| `proof` | the pin numbers against the datasheet pinout, and the chip count against the parts list |

**The rule the sheet check enforces:** while a type is named only by a candidate, a part of that
type and its pins on the signals may be `inferred` or `open`, never `read`
(`retroschematic check` reports each one that is read). The steps are in
`docs/ADDING-A-SYMBOL.md`.
