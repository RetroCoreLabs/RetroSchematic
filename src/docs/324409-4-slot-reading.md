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

Every C plug signal except the chains and the position codes PA0-PA3 is one net across all 4
slots: BD0-BD23, BDRY, BDAP, BREF, BINT10-13 and BINT15, BINPUT, BAPR, LOAD, RESTART, RUN,
CONTINUE, STOP, BLANK, BPERR, BINACK, BMCL, BERROR, BCRQ, BMINH, BREQ, BIOXE, BMEM, and SEMRQ
(a17; older name PANREQ in the 1980 table). BINT14 has no pin in
either table, so it is not on the sheet.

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

PA0-PA3 (c13, a13, c14, a14) give each slot its own code, so they cannot be bused. How 324409
sets them (to ground, to +5V, or not at all) is not known; each slot's pin is a signal of its own
on the sheet. They are not terminated (880630 document, below).

a17 was a position code on the first version of this sheet (the catalogue then filed it as
PANREQ in that group). It is SEMRQ~, semaphore request, active low: source CPU, used by memory,
terminated at both ends like a control line (880630 document), and drawn SEMRQ~ at C A17 on the
ND-120 3202 CPU board, sheet 4 of 50, into 74F244 at 5C. Settled by the owner on 2026-11-30;
PANREQ stays in `catalog/signals/nd-bus-nd100.json` as the 1980 table's older name.

## Power - INFERRED / OPEN

+5V, GND, +5V standby and +12V are joined across all slots (INFERRED: the catalogue page names
them; the 880630 document lists +12V used by CPU, DMA and I/O cards, and uses +5V standby as
the pull-up rail of six lines). POW. SENSE: the 880630 document lists it used by the CPU and
the panel, so it is now joined across the slots (INFERRED); how it reaches the panel is OPEN.
+15V, -15V and analogue return: the 880630 document marks all three "Not Used"; they stay on
the sheet as open nets so the pins are named, and whether the Compact carries them is OPEN. The
6-pin power terminal block is not on the sheet yet: which terminal is which supply is OPEN.

## Termination - READ from ND's document; pack pin order a layout choice

Source: "ND-100 / General Product Information, ND-100-BUS termination", dated 880630, 2 pages
(owner's page scans; a handwritten "BL;" mark on page 1, meaning not known). Stored per signal
as `termination` in `catalog/signals/nd-bus-nd100.json` (source NDT).

What it says (READ): every line has the same resistors at EACH end ("2X"):

| Lines | Pull-up | Pull-down | Rests at | Pack kind in the document |
|---|---|---|---|---|
| BD0-BD23 | 220 ohm to +5V | 330 ohm to GND | 3.0 V | DIL |
| LOAD BREQ RESTART RUN BINT10 CONTINUE BINT11 BINT12 STOP BINT13 SEMRQ(a17) BLANK BINT15 BINPUT BPARERR(BPERR) BDAP BIOXE BAPR BERROR BCRQ | 180 ohm to +5V | 390 ohm to GND | 3.4 V | DIL |
| BREF BDRY BINACK BMCL BMEM BMINH | 180 ohm to +5V standby | 390 ohm to GND | 3.4 V | SIL |
| PA0-3, IN/OUT CONTR, IN/OUT IDENT, IN/OUT GRANT | none | none | - | - |

BCRQ is marked "Not Used" in the table but still terminated. BD22 carries the comment
ECO-100-653.

How the sheet does it, at each end (RN-L* at slot 1, RN-R* at slot 4):

| Pack | Type | Lines on pins 2-9 (2-7 on the 8-pin) | Pin 1 | Last pin |
|---|---|---|---|---|
| RN-x1 | 4610X104_221/331 | BD0-BD7 | GND | +5V |
| RN-x2 | 4610X104_221/331 | BD8-BD15 | GND | +5V |
| RN-x3 | 4610X104_221/331 | BD16-BD23 | GND | +5V |
| RN-x4 | 4610X104_181/391 | LOAD BREQ RESTART RUN BINT10 CONTINUE BINT11 BINT12 | GND | +5V |
| RN-x5 | 4610X104_181/391 | STOP BINT13 SEMRQ BLANK BINT15 BINPUT BPERR BDAP | GND | +5V |
| RN-x6 | 4610X104_181/391 | BIOXE BAPR BERROR BCRQ (pins 6-9 free) | GND | +5V |
| RN-x7 | 4608X104_181/391 | BREF BDRY BINACK BMCL BMEM BMINH | GND | +5V standby |

The Bourns 4600X dual terminator rule (`catalog/passives/bourns-4600x-104.json`, from the
datasheet) puts R2 from each line to pin 1 and R1 to the last pin, so with pin 1 on GND a
181/391 pack gives 390 ohm down and 180 ohm up, and a 221/331 pack 330 down and 220 up: what the
document asks. The common pins are READ. 6 x 8 + 6 = 54 line pins per end for 50 terminated
lines. An 8-pin dual terminator holds exactly 6 lines, the number the document puts on +5V
standby, and the real Compact has one flat 8-pin 180/390 pack at each end: it fits that role,
but that the real one is wired to +5V standby is INFERRED, not seen.

Which pack and pack pin carries which line is a layout choice of this design (lines in pin-table
order); on the real 324409 board it is OPEN (the document does not say, the photos do not trace
it). Every pack line pin is marked inferred with that note.

Differences from the real board, left OPEN:
- The document asks for DIL packs on the +5V lines; the Compact photos show standing SIL packs.
  This design uses SIL packs throughout, as the photos show.
- CONFLICT: the document asks for 220/330 on BD, but the earlier photo reading of the red
  Compact saw only 180/390 (standing packs "M10-5 ...180/390... 8104", flat pack "M08B 8502
  R180/390", Bourns; print blurred; the yellow packs show no value). Whether the Compact really
  fits 180/390 on BD or the print was misread is not settled here.
- Whether the Compact fits 4 of its 6 standing packs as 220/330 (it needs 3 per end for 24 BD
  lines at 8 per pack) is OPEN.

## Still to find

- Trace the real board (a measurement, or a drawing of 6036/324409): which line each pack pin
  ends, the pack values on BD, the chain ends, the position codes, the power terminal pins, and
  the ±15V lines.
- BUGS.md "ND-100 bus termination" holds the same open points for the ND-100 in general.
