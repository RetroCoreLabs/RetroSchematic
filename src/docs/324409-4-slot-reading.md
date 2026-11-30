# ND-100 backwiring cut down to 4 slots (after 324409)

Sheet: `sheets/nd-100/324409-nd-100-backwiring-4-slot.rsc`, photos in
`sheets/nd-100/324409-nd-100-backwiring-4-slot-files/photos/` (imported from the ND PCB
catalogue with `retroschematic import-board`).

This is a design sheet, not a reading of an ND drawing. No ND drawing of the ND-100 Compact
backwiring is known. The sheet takes the real 12-slot board (part 324409, PCB 6036, print B,
ECO B, 98 x 267 mm, 4 layers, released 31 Aug 1983) and cuts it down to 4 slots, so it can later
become a KiCad board. Every pin carries read / inferred / open as the format asks.

## What the sources give

- **Catalogue page** (norsk-data.com hardware/nd-other/nd-324409.html, also the ND PCB
  catalogue): 12 card positions, the C connector of the ND-100 cards x 12, a +5V rail,
  +5V standby, +12V and "other bus signals". No chips, LEDs, straps or switches. READ.
- **Photos** (two boards, four photos): twelve 96-pin DIN 41612 sockets; termination resistor
  packs at both ends; a 6-pin power terminal block; the solder side is marked PL1 at one end
  and PL12 at the other, and "6036 B". The PL12 mark is at the end with the power terminals,
  so slot 1 is the end away from them. READ.
- **ND-100 C plug pin table** (ND-06.016.01 Appendix F.2, `catalog/signals/nd-bus-nd100.json`):
  which signal is on which pin. READ in the manual; that the backwiring joins the same pin in
  every slot is INFERRED (the photos show long straight tracks between the sockets, not traced
  pin by pin).

## Bused lines - INFERRED

Every C plug signal except the chains and the position codes is one net across all 4 slots:
BD0-BD23, BDRY, BDAP, BREF, BINT10-13 and BINT15, BINPUT, BAPR, LOAD, RESTART, RUN, CONTINUE,
STOP, BLANK, BPERR, BINACK, BMCL, BERROR, BCRQ, BMINH, BREQ, BIOXE, BMEM.
BINT14 has no pin in the C plug table, so it is not on the sheet.

## Chains - INFERRED, ends OPEN

INIDENT/OUTIDENT (a22/c22), INGRANT/OUTGRANT (a23/c23) and INCONTR/OUTCONTR (a21/c21) are not
bused. OUT of slot n goes to IN of slot n+1. Sources: the manual's definitions ("passed on to
INGRANT of the next lower-priority position", the same for IDENT and CONTR) and the NORD-10
backwiring list, which chains IDENT and GRANT position to position (`docs/NORD10-BACKPLANE.md`).
Not traced on the 324409 photos. Slot 1 is taken as the CPU slot (the 322650 board says
"position 1 only for the CPU card"; INFERRED for 324409). OPEN: what the backwiring puts on
slot 1's IN pins, and whether slot 4's OUT pins end on anything. An empty slot breaks a chain
unless the board or a dummy card joins the pins (INFERRED, as on the NORD-10).

## Position codes - OPEN

PA0-PA3 and PANREQ (c13, a13, c14, a14, a17) give each slot its own code, so they cannot be
bused. How 324409 sets them (to ground, to +5V, or not at all) is not known; each slot's pin is
a signal of its own on the sheet.

## Power - INFERRED / OPEN

+5V, GND, 5V standby and +12V are joined across all slots (INFERRED: the catalogue page names
them). +15V, -15V, analogue return and POW. SENSE are on the C plug, but the Compact page does
not name them: OPEN whether this board carries them. The 6-pin power terminal block is not on
the sheet yet: which terminal is which supply is OPEN (not printed anywhere seen).

## Termination - fitted, values INFERRED, lines OPEN

Owner's decision (2026-11-30): fit the packs as the photos show, mark everything not proven.
Each end has six standing packs between its first two slots and one flat pack at the end;
the sheet has the same, RN-L1..RN-L7 at slot 1 and RN-R1..RN-R7 at slot 4.

| Pack | Marking read on the red board, full resolution | Status |
|---|---|---|
| flat pack by the power terminals | Bourns logo, "M08B 8502", "R180/390"; 8 pins counted | value readable but blurred: INFERRED 180/390 ohm |
| standing packs | Bourns logo, "M10-5", second line "...180/390... 8104" | blurred: INFERRED 180/390 ohm, 10 pins |
| yellow packs (other board) | only a code like "8351" readable; no value | OPEN |

The packs are written as Bourns dual terminators (`4610X104_181/391`, `4608X104_181/391`) for
their pin rule: pins 1 and n common, every other pin one line. That rule is INFERRED from the
two values, not from a datasheet of the M-marked part. 6 x 8 + 6 = 54 line pins per end, for
49 bused signal lines: the lines are given to the pack pins in catalogue order, which is NOT
known - every such pin is OPEN, and the last 5 pack pins are left unconnected. Which common pin
goes to +5V and which to ground is OPEN (written as pin 1 to GND, pin n to +5V, both open).

## Still to find

- Trace the real board (a measurement, or a drawing of 6036/324409): which lines each pack
  ends, the chain ends, the position codes, the power terminal pins, and the ±15V lines.
- BUGS.md "ND-100 bus termination" holds the same open points for the ND-100 in general.
