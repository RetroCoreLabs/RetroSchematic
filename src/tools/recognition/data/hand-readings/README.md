# Hand readings - a reference for improving the app's own reading

Position code and chip type at every chip and gate box of five NORD-10 cards, read on
2026-12-10 by one reader (Claude, by eye from the drawing book rendered at 900 dpi).
Nobody has checked them yet: every entry has state `ask`.

They are NOT stored in the cards. Cards are imported by the app itself; these files are kept
to score the app's results against and to find where its reading goes wrong.

| File | Card | Drawing book page |
|---|---|---|
| `nord-10/1057.json` | 1057 process output | |
| `nord-10/1056.json` | 1056 process input | |
| `nord-10/1041.json` | 1041 16 bit digital input | 52 |
| `nord-10/1042.json` | 1042 16 bit digital output register with line drivers | 53 |
| `nord-10/1026.json` | 1026 punch interface | 33 |

Format: the reading file the CLI `read-texts` takes - `chips`, each with `box` (x, y, width,
height in the stored 300 dpi page picture, the chip or gate box the app found), `code`,
`type` (empty when the drawing does not say and the parts list cannot settle it), `state`
and `why` (where the type came from, and what the app read when it differed). Boxes the app
drew twice, or round the wrong thing, have no entry.
