{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 10,
    "modified": "2027-01-02T01:16:51Z"
  },
  "sheet": {
    "id": "2A27",
    "title": "I/O CONTROL",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 34
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list as printed on the page: 3 pk 7400, 7 7402, 1 74132, 2 7432, 1 7437, 1 7438, 1 7454, 2 pk 7474, 1 7476, 3 74123, 2 74161, 4 8820, 3 8831, 1 X-TAL, Totalt: 32 pk. The positions on the page add up to the same 32. The page also prints the change note \"7400 i 7E forandr. til 74132\" (7400 in 7E changed to 74132), 25.9.73.\nsheet 1: Types printed in the box: 8820 (13A, 13B, 13C, 13D), 8831 (13E, 16A, 16B), 74161 (1C, 1B), 7474 (16E), 7476 (both boxes of 4B), 123 in every box of 4E, 19E and 1E (written 74123, the list's line), X-TAL (1D). No type is printed at any other symbol; those types come from the parts list, where each symbol kind fits one line only, and the drawn pin numbers fit the catalogue pins: 4D two flip-flop boxes with pins 2, 3, 5, 6 and 12, 11, 9, 8 (7474, 2 in the list, 16E is the other); 4C one block of four two-input groups with pins 1, 13, 2, 3, 4, 5, 9, 10 and output 8 (7454); plain boxes with two inputs 10B, 16C, 1A and 7E (3 pk 7400 and 1 pk 74132; the change note names 7E as the 74132, so 10B, 16C, 1A are the 7400); boxes with a cross 7A, 7B, 7C, 7D, 10C, 10D, 19A, pins 2, 3 to 1, 5, 6 to 4, 8, 9 to 10, 11, 12 to 13 (7 7402); boxes with a cross half and a triangle half 16D, 10A (2 7432); 4A a box with a pointed right end (7437) and 10E the same with a second bar (7438). Which of 4A and 10E is the 7437 and which the 7438 is settled by the second bar of 10E (the open-collector mark of the reading rules) and by the two 10E outputs joined on one wire with a 470 ohm resistor; the list alone does not say it.\nsheet 1: 1D: a box with the texts 1D, X-TAL, 4915,2 KHz. One wire leaves it with the pin number 8; left of the box the texts Vcc 14 and GND 7 are printed with no wire. The type is written X-TAL as the box and the parts list print it. Pin 14 is written on a line named VCC as printed, pin 7 on GND.\nsheet 1: Circled pins: the names the drawing prints at circles 4 to 55 are the card's own (IR5 at 4, FQ2 at 5, EDRY at 7, IB13 at 8, BIDENT at 10, INPUT at 13, ERQ at 17, BIOXE at 18, INT10 at 27, BINT10 at 30 ...), not the I/O bus names of nord10-io-card-backplane, so the plug is written as NORD10-CARD-EDGE with no connector line. No supply pin of the plug is drawn.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nsheet 1: Resistor pins: pin 1 = the supply end (the bar or the ground symbol), pin 2 = the signal end. R-16E-1: pin 1 = the 16D pin 11 end, pin 2 = the 16E pin 10 end. Capacitors on the one-shots: pin 1 = the end on the lower pin number (14 or 6), pin 2 = the end on the pin with the resistor (15 or 7). C-16E-1: pin 1 = the signal end, pin 2 = the ground symbol.\nsheet 1: A diamond with no name on a wire that also has a circle (at 13A pin 6, circle 21, circle 43, 16E pin 8, 4B pin 10, 7E pin 11, 10E pin 3, 10E pins 8 and 6, 7A pin 13) is the mark that the circle's name is used elsewhere on the page.\nsheet 1: Page text top left: \"XX1 input lines to GND via 220 ohm, XX0 input lines to +5V via 220 ohm\". Every one of the 16 receiver input lines (circles 58 to 73) carries a small sign on a stub at a dot: a cup (open upward) above the upper line of each pair and an arch (open downward) under the lower line. No resistor symbol is drawn and no part is written for them. The upper line (cup) has level digit 0 and the lower (arch) level digit 1 at every pair but one: at 13B the upper line (circle 62, cup) is EREQ level 1 and the lower (circle 63, arch) is EREQ level 0. So the sign and the page text do not say the same thing for that pair. OPEN: which supply each of the 16 lines goes to through its 220 ohm.\nsheet 1: Page text top middle: \"P5: S1 - External dev.no. 0-3777 (Standard), S2 - External dev.no. 2000-3777 (Option), S3 - External IDENT no. 400-777 (Option)\" (octal marks at the numbers; the first letters of the S1 line are partly lost, and P5 may read PS).\nsheet 1: 13E, 16A, 16B: each half is drawn as part of one box with one wire in that forks to two input pins (4 and 6, 10 and 12) and two outputs (5 and 3, 13 and 11). The drawing does not show which input belongs to which output, so the two inputs of a half are joined as drawn and a gate is written for each output with the input drawn at the same height.\nsheet 1: 4C: one tall block, four two-input groups on the left: pins 1 and 13, 2 and 3, 4 and 5, 9 and 10, one output pin 8.\nsheet 1: 1: one 1K resistor from a bar with the text +5V to a diamond with the digit 1. The same 1 stands at the start of a short line at each of the pins written on the lines above.\nsheet 1: 13A pins 4 and 10 (two small boxes under the chip, joined) are on the output wire of 10B pin 3, which comes from the left and turns up into the joint. A short line from a digit 1 ends in the same joint, as at 13B, 13C and 13D where the 1 is the only thing on pins 4 and 10. As drawn the line named 1 (the 1K to +5V and 34 pins) would be tied to the gate output 10B pin 3. The two are kept apart here: 13A pins 4 and 10 are written on 10B_3 only, and not on 1. OPEN: whether the 1 at 13A is left over from before the gate 10B was added (it looks so), or is meant.\nsheet 1: 13A to 13D: each half has the upper line on pin 3 (or 11) and the lower line on pins 2 and 1 (or 12 and 13), joined by a dot with pin 1 (13) in a small box under the line. Outputs 6 and 8. Pins 4 and 10 are two small boxes under the chip, joined by a dot.\nsheet 1: 13A pin 6 goes to circle 13 (INPUT level 0) and from a dot to a diamond with no name. 13B pin 6 has no name: it goes only to 10B pin 9.\nsheet 1: 13E pins 2 and 1 (two small boxes on top, joined by a dot) are on a line with the text GND. Under the chip two small boxes: the left one reads 14 with the second digit blotted (it could be taken for 11; pin 11 is the output at circle 77, and 16A and 16B print 14 and 15 in the same place), the right one 15. The line with the text GND goes to the left box only. The right box (15) goes down and left to the strap point.\nsheet 1: S1, S2, S3 are the names printed at three strap places; each is drawn as two small rings with dashes between them (not a solid link), so the drawing does not show which are fitted; the page text calls S1 standard. S1: from a ground symbol (pin 1) to the ring on the wire of 13E pin 15 (pin 2). S2: from the end of the line named BA10 level 0 (pin 1) to the same ring (pin 2). S3: from circle 56 (pin 1) to the wire of 13E pins 4 and 6, which is the line EIDENT level 0 (pin 2). No name is printed at circle 56; it is written as the line P_56.\nsheet 1: R-13E-1 (680 ohm) goes from the wire of 13E pin 13 to a ground symbol; R-13E-2 (680 ohm) from the wire of 13E pin 11 to a bar with the text +5V.\nsheet 1: MCL level 1 is only a name at inputs (16A pins 10 and 12, 7B pin 3); nothing on this page drives it.\nsheet 1: 16B pin 11 is a short stub with nothing on it. 16B pins 14 and 15 (two small boxes under the chip, joined by a dot) are on the output of 10A pin 6.\nsheet 1: TR11: the name at circle 49 reads TR11 with level digit 0 (two strokes that could also be the letters II).\nsheet 1: The wire of 10E pin 11 carries a stub up to a cup sign (the same sign as on the receiver lines) with the text 470 ohm beside it, and a diamond with no name. No resistor symbol is drawn there and no part is written for it. OPEN: whether it is a 470 ohm resistor to +5V.\nsheet 1: Each of the five interrupt groups: the circle's line with a 1K resistor up to a bare bar goes to the first gate; its output goes to a diamond (BI10, BI11, BI12, BI13, BI15, level 1) and to the third gate; the second gate has EBLOCK level 1 and EINT level 0.\nsheet 1: 10D second gate: the upper input number is malformed (reads 9 with a short tail, or a); with 8 and 10 printed at the same gate it is pin 9.\nsheet 1: 1C: pin 1 on top and pins 3, 4, 5, 6, 9 on the left each start at a digit 1; pins 7 and 10 (two small boxes under the chip, joined by a dot) go to a digit 1. Pin 2 comes from 1D pin 8 through a ring on the wire; from the ring the wire goes down, right and up to pin 2 of 1B. Pin 11 goes to a diamond FQ2 level 0 and circle 5; pin 11 of 1B to a diamond FQ1 level 0 and circle 6.\nsheet 1: 1B: under the chip two lines leave the box with NO pin numbers printed, joined by a dot to the wire from 1C pin 15. They stand where 1C prints 7 and 10. No pin is written for them; 1C pin 15 is alone on its line 1C_15.\nsheet 1: The wire from 1C pin 15 to the two lines under 1B crosses the wire from 1D pin 8 to 1B pin 2 with no dot: not joined.\nsheet 1: Circle 9: a line with the name CON level 0 at its left end and the name ECONNECT level 0 right of the circle; nothing else on it. It is written on CON~ (the name the page uses elsewhere, the output of 7A pin 1).\nsheet 1: Circle 54 has the name EADR level 1; the same wire (16C pin 3) goes on to a diamond DMAGRANT level 1, the name used at 19E pin 2. Written DMAGRANT.\nsheet 1: Circle 50 has the name ECON level 1; the wire is the output of 7A pin 13, which also goes to 7A pin 2 and a diamond with no name.\nsheet 1: 4E: two boxes, both marked 4E, 123 printed in each. First box (200 ns printed under it): pins 14 and 15 on top with a capacitor between them (no value printed) and a 22K resistor from pin 15 to a bare bar; pin 2 and pin 1 on the left; pin 4 (upper right) goes to pin 10 of the second box and to a diamond RESET level 0; pin 13 to a diamond RESET level 1. Pin 3 is not on the drawing. Second box (100 ns): pins 6 and 7 on top with a capacitor printed 0 and a 10K resistor from pin 7 to a bare bar; pin 10, pin 9 to a ground symbol, pin 11 under the box to a digit 1, pin 12 to a diamond IOFIN level 0, pin 5 to a diamond IOFIN level 1.\nsheet 1: RESET level 0 and RESET level 1 are names at diamonds only; no other pin on this page carries them.\nsheet 1: 16E: one box (7474 printed in it) with pin 13 on top, 11 and 12 on the left (12 to a ground symbol), 10 under the box, 8 and 9 on the right. Pin 9 goes down and left round the 220 ohm and the 330 pF to pins 12 and 13 of 16D; 16D pin 11 goes through the 220 ohm to pin 10, where the 330 pF goes to a ground symbol. Pins 1 to 6 are not on the drawing.\nsheet 1: IBS: the name at circle 46 and at 4D pin 11 reads IBS level 1; its last letter is a curved S, drawn differently from the 5 of IB15 at circle 16.\nsheet 1: 19E: two boxes, both marked 19E, 123 printed in each. The box at the right of the page: pin 15 on top to a 10K resistor to a bare bar, pin 2 (DMAGRANT level 1), pin 1 to a ground symbol, pin 4 to 16C pin 4; a digit 1 is printed inside the box beside pin 4. The box in the middle: pin 7 on top to a 22K resistor to a bare bar, pin 10 (TRRIO level 0), pin 9 to a ground symbol, pin 12 to a diamond IOSTART level 0 and 7E pin 4, pin 5 a short stub. No capacitor is drawn at either box; pins 14, 6, 3, 11, 13 are not on the drawing.\nsheet 1: 1E: two boxes, both marked 1E, 123 printed in each. First box (6 us printed under it): pins 14 and 15 on top with a capacitor printed 680 (no unit) and a 15K resistor from pin 15 to a bare bar; pin 2 (STOUT level 1), pin 1 to a ground symbol, pin 3 under the box to the name CON level 0, pin 4 to pin 10 of the second box. Second box (100 ns): pins 6 and 7 with a capacitor printed 0 and a 10K resistor from pin 7 to a bare bar; pin 9 to a ground symbol, pin 11 under the box to a digit 1, pin 5 to a diamond TIMEOUT level 1 and to 7E pin 2.\nsheet 1: C-4E-1 has no value printed; C-4E-2 and C-1E-2 are printed with the digit 0 and C-1E-1 with 680 and no unit: all four are written with type C.\nsheet 1: The names CON level 0 at 1E pin 3 and at 7E pin 1, and BMCL level 0 at 4B pin 7, stand on rubbed-out patches (later changes); they read clearly.\nsheet 1: 4B: two boxes, both marked 4B, 7476 printed in each. First box: pin 2 on top (CLEAR level 0, also a diamond), pins 4 and 16 each to a digit 1, pin 1 from 7E pin 6, pin 3 under the box to a digit 1, pin 15 (a 0 printed in the box beside it) to a diamond IOE level 0, pin 14 (a 1 printed beside it) to a diamond IOE level 1. Second box: pin 7 on top (BMCL level 0), the upper left pin to a digit 1, pin 6 (IORE level 1), pin 12 to the text GND, pin 8 under the box (TRRIO level 0), pin 11 to a diamond IREN level 0, pin 10 to circle 20 (IREN level 1) and a diamond with no name.\nsheet 1: 4B second box, upper left pin: the number is blotted and reads 8 or 9. Pin 8 is printed clearly under the same box, so it is pin 9.\nsheet 1: 4D: two boxes, both marked 4D, no type in them. First: pin 2 from circle 8 (IB13 level 0), pin 3 from 1A pin 8, pin 5 a short stub, pin 6 to a diamond IR13 level 1. Second: pin 12 from 4C pin 8, pin 11 (IBS level 1), pin 9 to a diamond INT level 0, pin 8 to a diamond INT level 1. Pins 1, 4, 10, 13 are not on the drawing.\nsheet 1: CIKL: the name at circle 23 (level 1), at the diamond on 1A pin 11 (level 0) and at 7B pin 2 (level 0) reads C I K L; the second letter is a plain stroke.\nsheet 1: The outputs 10E pin 8 and 10E pin 6 are joined by a wire with a dot at each; the wire goes to circle 47 (MCL level 0) with a 470 ohm resistor up to a bare bar, and to a diamond with no name.\nsheet 1: W-7D-1 and W-7C-1: at each of the two gates that make BBLOCK and EBLOCK the two inputs are joined and go, past a 1K resistor up to a bare bar, to a small ring; facing it with a gap is a second ring on a wire to a ground symbol. No text is printed at them. They are written as straps drawn open: pin 1 = the ground ring, pin 2 = the ring on the gate inputs.\nsheet 1: 7D gate at BBLOCK: the upper input number is blotted (reads 8 or 6); with 9 and 10 printed at the same gate it is pin 8.\nsheet 1: The 1K resistors at circles 48, 30, 32, 34, 36, 40, 26, 24, 28 and at the two strap gates, the 470 ohm at circle 47 and the timing resistors of 4E, 19E and 1E each end on a bare bar with no text. Those ends are open. Only two bars on the page carry the text +5V: the 1K of the line named 1 and the 680 ohm at circle 77.\nPins drawn as unconnected stubs: 16B.11 19E.5 4D.5\nOPEN, pins not settled from the drawing (left out of every net): R-10C-1.1 R-10D-1.1 R-10E-1.1 R-16B-1.1 R-19E-1.1 R-19E-2.1 R-1E-1.1 R-1E-2.1 R-4E-1.1 R-4E-2.1 R-7A-1.1 R-7B-1.1 R-7C-1.1 R-7C-2.1 R-7D-1.1 R-7D-2.1 R-7E-1.1 R-7E-2.1"
  },
  "parts": [
    {
      "ref": "13A",
      "type": "8820",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13D",
      "type": "8820",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1C",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "8820",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16E",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13E",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "8820",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4D",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4E",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10E",
      "type": "7438",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "7437",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1A",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7E",
      "type": "74132",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16D",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7D",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7C",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10D",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19A",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19E",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1E",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "7476",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "7454",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1D",
      "type": "X-TAL",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-16E-1",
      "type": "C",
      "confidence": "read",
      "value": "330PF",
      "page": "1"
    },
    {
      "ref": "C-1E-1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-1E-2",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-4E-1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-4E-2",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-10C-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-10D-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-10E-1",
      "type": "R",
      "confidence": "read",
      "value": "470OHM",
      "page": "1"
    },
    {
      "ref": "R-13E-1",
      "type": "R",
      "confidence": "read",
      "value": "680OHM",
      "page": "1"
    },
    {
      "ref": "R-13E-2",
      "type": "R",
      "confidence": "read",
      "value": "680OHM",
      "page": "1"
    },
    {
      "ref": "R-16B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-16E-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-19E-1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-19E-2",
      "type": "R",
      "confidence": "read",
      "value": "22KOHM",
      "page": "1"
    },
    {
      "ref": "R-19E-3",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-1E-1",
      "type": "R",
      "confidence": "read",
      "value": "15KOHM",
      "page": "1"
    },
    {
      "ref": "R-1E-2",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-4E-1",
      "type": "R",
      "confidence": "read",
      "value": "22KOHM",
      "page": "1"
    },
    {
      "ref": "R-4E-2",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-7A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-7B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-7C-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-7C-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-7D-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-7D-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-7E-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-7E-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "S1",
      "type": "STRAP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "S2",
      "type": "STRAP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "S3",
      "type": "STRAP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "W-7C-1",
      "type": "STRAP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "W-7D-1",
      "type": "STRAP",
      "confidence": "read",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "10B/3",
      "part": "10B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "10B/8",
      "part": "10B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10B/11",
      "part": "10B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "16C/3",
      "part": "16C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "16C/6",
      "part": "16C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16C/11",
      "part": "16C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "16C/8",
      "part": "16C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "1A/6",
      "part": "1A",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "1A/3",
      "part": "1A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "1A/11",
      "part": "1A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "1A/8",
      "part": "1A",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "7E/6",
      "part": "7E",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "7E/3",
      "part": "7E",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "7E/11",
      "part": "7E",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "7E/8",
      "part": "7E",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "7A/1",
      "part": "7A",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "7A/13",
      "part": "7A",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "7A/4",
      "part": "7A",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "7B/1",
      "part": "7B",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "7B/4",
      "part": "7B",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "7B/10",
      "part": "7B",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "7B/13",
      "part": "7B",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "7C/13",
      "part": "7C",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "7C/4",
      "part": "7C",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "7C/1",
      "part": "7C",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "7C/10",
      "part": "7C",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "7D/13",
      "part": "7D",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "7D/4",
      "part": "7D",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "7D/1",
      "part": "7D",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "7D/10",
      "part": "7D",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "10C/4",
      "part": "10C",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "10C/10",
      "part": "10C",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "10C/13",
      "part": "10C",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "10C/1",
      "part": "10C",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "10D/4",
      "part": "10D",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "10D/10",
      "part": "10D",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "10D/13",
      "part": "10D",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "10D/1",
      "part": "10D",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "19A/4",
      "part": "19A",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "19A/1",
      "part": "19A",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "16D/8",
      "part": "16D",
      "kind": "or",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "16D/11",
      "part": "16D",
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "10A/6",
      "part": "10A",
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10A/11",
      "part": "10A",
      "kind": "or",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "10A/8",
      "part": "10A",
      "kind": "or",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4A/6",
      "part": "4A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4A/3",
      "part": "4A",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "4A/11",
      "part": "4A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "4A/8",
      "part": "4A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10E/11",
      "part": "10E",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "10E/8",
      "part": "10E",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10E/6",
      "part": "10E",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10E/3",
      "part": "10E",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "4C/8",
      "part": "4C",
      "kind": "and-or-invert",
      "inputs": [
        1,
        13,
        2,
        3,
        4,
        5,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13A/6",
      "part": "13A",
      "kind": "other",
      "inputs": [
        3,
        2,
        1,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "13A/8",
      "part": "13A",
      "kind": "other",
      "inputs": [
        11,
        12,
        13,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13B/6",
      "part": "13B",
      "kind": "other",
      "inputs": [
        3,
        2,
        1,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "13B/8",
      "part": "13B",
      "kind": "other",
      "inputs": [
        11,
        12,
        13,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13C/6",
      "part": "13C",
      "kind": "other",
      "inputs": [
        3,
        2,
        1,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "13C/8",
      "part": "13C",
      "kind": "other",
      "inputs": [
        11,
        12,
        13,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13D/6",
      "part": "13D",
      "kind": "other",
      "inputs": [
        3,
        2,
        1,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "13D/8",
      "part": "13D",
      "kind": "other",
      "inputs": [
        11,
        12,
        13,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13E/5",
      "part": "13E",
      "kind": "other",
      "inputs": [
        4
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "13E/3",
      "part": "13E",
      "kind": "other",
      "inputs": [
        6
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "13E/13",
      "part": "13E",
      "kind": "other",
      "inputs": [
        10
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "13E/11",
      "part": "13E",
      "kind": "other",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "16A/5",
      "part": "16A",
      "kind": "other",
      "inputs": [
        4
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "16A/3",
      "part": "16A",
      "kind": "other",
      "inputs": [
        6
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "16A/13",
      "part": "16A",
      "kind": "other",
      "inputs": [
        10
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "16A/11",
      "part": "16A",
      "kind": "other",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "16B/5",
      "part": "16B",
      "kind": "other",
      "inputs": [
        4
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "16B/3",
      "part": "16B",
      "kind": "other",
      "inputs": [
        6
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "16B/13",
      "part": "16B",
      "kind": "other",
      "inputs": [
        10
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "16B/11",
      "part": "16B",
      "kind": "other",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-19E-3.1",
          "confidence": "read"
        },
        {
          "at": "R-13E-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "R-19E-3.2",
          "confidence": "read"
        },
        {
          "at": "13B.4",
          "confidence": "read"
        },
        {
          "at": "13B.10",
          "confidence": "read"
        },
        {
          "at": "13C.4",
          "confidence": "read"
        },
        {
          "at": "13C.10",
          "confidence": "read"
        },
        {
          "at": "13D.4",
          "confidence": "read"
        },
        {
          "at": "13D.10",
          "confidence": "read"
        },
        {
          "at": "13E.7",
          "confidence": "read"
        },
        {
          "at": "13E.9",
          "confidence": "read"
        },
        {
          "at": "16A.7",
          "confidence": "read"
        },
        {
          "at": "16A.9",
          "confidence": "read"
        },
        {
          "at": "16B.7",
          "confidence": "read"
        },
        {
          "at": "16B.9",
          "confidence": "read"
        },
        {
          "at": "1C.1",
          "confidence": "read"
        },
        {
          "at": "1C.3",
          "confidence": "read"
        },
        {
          "at": "1C.4",
          "confidence": "read"
        },
        {
          "at": "1C.5",
          "confidence": "read"
        },
        {
          "at": "1C.6",
          "confidence": "read"
        },
        {
          "at": "1C.9",
          "confidence": "read"
        },
        {
          "at": "1C.7",
          "confidence": "read"
        },
        {
          "at": "1C.10",
          "confidence": "read"
        },
        {
          "at": "1B.1",
          "confidence": "read"
        },
        {
          "at": "1B.3",
          "confidence": "read"
        },
        {
          "at": "1B.4",
          "confidence": "read"
        },
        {
          "at": "1B.5",
          "confidence": "read"
        },
        {
          "at": "1B.6",
          "confidence": "read"
        },
        {
          "at": "1B.9",
          "confidence": "read"
        },
        {
          "at": "4E.11",
          "confidence": "read"
        },
        {
          "at": "1E.11",
          "confidence": "read"
        },
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "4B.16",
          "confidence": "read"
        },
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "4B.9",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "INPL",
      "active": "low",
      "printed": "INPL~",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "13A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INPL",
      "active": "high",
      "pins": [
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "13A.2",
          "confidence": "read"
        },
        {
          "at": "13A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INPUT",
      "active": "low",
      "printed": "INPUT~",
      "pins": [
        {
          "at": "13A.6",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "19A.6",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ECONL",
      "active": "low",
      "printed": "ECONL~",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "13A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ECONL",
      "active": "high",
      "pins": [
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "13A.12",
          "confidence": "read"
        },
        {
          "at": "13A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CONNECT",
      "active": "low",
      "printed": "CONNECT~",
      "pins": [
        {
          "at": "13A.8",
          "confidence": "read"
        },
        {
          "at": "7A.12",
          "confidence": "read"
        },
        {
          "at": "19A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DMAGRANT",
      "active": "low",
      "printed": "DMAGRANT~",
      "pins": [
        {
          "at": "10B.1",
          "confidence": "read"
        },
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "16A.4",
          "confidence": "read"
        },
        {
          "at": "16A.6",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "16C.2",
          "confidence": "read"
        },
        {
          "at": "16D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IREN",
      "active": "low",
      "printed": "IREN~",
      "pins": [
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "4B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_3",
      "active": "none",
      "pins": [
        {
          "at": "10B.3",
          "confidence": "read"
        },
        {
          "at": "13A.4",
          "confidence": "read"
        },
        {
          "at": "13A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EREQ",
      "active": "high",
      "pins": [
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "13B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EREQ",
      "active": "low",
      "printed": "EREQ~",
      "pins": [
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "13B.2",
          "confidence": "read"
        },
        {
          "at": "13B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_6",
      "active": "none",
      "pins": [
        {
          "at": "13B.6",
          "confidence": "read"
        },
        {
          "at": "10B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ERQ",
      "active": "low",
      "printed": "ERQ~",
      "pins": [
        {
          "at": "10B.8",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EINTL15",
      "active": "low",
      "printed": "EINTL15~",
      "pins": [
        {
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "13B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EINTL15",
      "active": "high",
      "pins": [
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "13B.12",
          "confidence": "read"
        },
        {
          "at": "13B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EINT15",
      "active": "low",
      "printed": "EINT15~",
      "pins": [
        {
          "at": "13B.8",
          "confidence": "read"
        },
        {
          "at": "7B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EINTL13",
      "active": "low",
      "printed": "EINTL13~",
      "pins": [
        {
          "at": "P.67",
          "confidence": "read"
        },
        {
          "at": "13C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EINTL13",
      "active": "high",
      "pins": [
        {
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "13C.2",
          "confidence": "read"
        },
        {
          "at": "13C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EINT13",
      "active": "low",
      "printed": "EINT13~",
      "pins": [
        {
          "at": "13C.6",
          "confidence": "read"
        },
        {
          "at": "7C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EINTL12",
      "active": "low",
      "printed": "EINTL12~",
      "pins": [
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "13C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EINTL12",
      "active": "high",
      "pins": [
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "13C.12",
          "confidence": "read"
        },
        {
          "at": "13C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EINT12",
      "active": "low",
      "printed": "EINT12~",
      "pins": [
        {
          "at": "13C.8",
          "confidence": "read"
        },
        {
          "at": "10C.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EINTL11",
      "active": "low",
      "printed": "EINTL11~",
      "pins": [
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "13D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EINTL11",
      "active": "high",
      "pins": [
        {
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "13D.2",
          "confidence": "read"
        },
        {
          "at": "13D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EINT11",
      "active": "low",
      "printed": "EINT11~",
      "pins": [
        {
          "at": "13D.6",
          "confidence": "read"
        },
        {
          "at": "7D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EINTL10",
      "active": "low",
      "printed": "EINTL10~",
      "pins": [
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "13D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EINTL10",
      "active": "high",
      "pins": [
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "13D.12",
          "confidence": "read"
        },
        {
          "at": "13D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EINT10",
      "active": "low",
      "printed": "EINT10~",
      "pins": [
        {
          "at": "13D.8",
          "confidence": "read"
        },
        {
          "at": "10D.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "13E.2",
          "confidence": "read"
        },
        {
          "at": "13E.1",
          "confidence": "read"
        },
        {
          "at": "13E.14",
          "confidence": "inferred"
        },
        {
          "at": "R-13E-1.1",
          "confidence": "read"
        },
        {
          "at": "S1.1",
          "confidence": "read"
        },
        {
          "at": "16A.2",
          "confidence": "read"
        },
        {
          "at": "16A.1",
          "confidence": "read"
        },
        {
          "at": "16A.14",
          "confidence": "read"
        },
        {
          "at": "16A.15",
          "confidence": "read"
        },
        {
          "at": "16B.2",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        },
        {
          "at": "1D.7",
          "confidence": "read"
        },
        {
          "at": "4E.9",
          "confidence": "read"
        },
        {
          "at": "16E.12",
          "confidence": "read"
        },
        {
          "at": "C-16E-1.2",
          "confidence": "read"
        },
        {
          "at": "19E.1",
          "confidence": "read"
        },
        {
          "at": "19E.9",
          "confidence": "read"
        },
        {
          "at": "1E.1",
          "confidence": "read"
        },
        {
          "at": "1E.9",
          "confidence": "read"
        },
        {
          "at": "4B.12",
          "confidence": "read"
        },
        {
          "at": "W-7D-1.1",
          "confidence": "read"
        },
        {
          "at": "W-7C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EIDENT",
      "active": "low",
      "printed": "EIDENT~",
      "pins": [
        {
          "at": "13E.4",
          "confidence": "read"
        },
        {
          "at": "13E.6",
          "confidence": "read"
        },
        {
          "at": "S3.2",
          "confidence": "read"
        },
        {
          "at": "1A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "P_56",
      "active": "none",
      "pins": [
        {
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "S3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EIDENTL",
      "active": "high",
      "pins": [
        {
          "at": "13E.5",
          "confidence": "read"
        },
        {
          "at": "P.74",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EIDENTL",
      "active": "low",
      "printed": "EIDENTL~",
      "pins": [
        {
          "at": "13E.3",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EIOX",
      "active": "high",
      "pins": [
        {
          "at": "13E.10",
          "confidence": "read"
        },
        {
          "at": "13E.12",
          "confidence": "read"
        },
        {
          "at": "10C.1",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EIOXE",
      "active": "high",
      "pins": [
        {
          "at": "13E.13",
          "confidence": "read"
        },
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "R-13E-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EIOXE",
      "active": "low",
      "printed": "EIOXE~",
      "pins": [
        {
          "at": "13E.11",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "R-13E-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13E_15",
      "active": "none",
      "pins": [
        {
          "at": "13E.15",
          "confidence": "read"
        },
        {
          "at": "S1.2",
          "confidence": "read"
        },
        {
          "at": "S2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA10",
      "active": "low",
      "printed": "BA10~",
      "pins": [
        {
          "at": "S2.1",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "4A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EGRANTL",
      "active": "high",
      "pins": [
        {
          "at": "16A.5",
          "confidence": "read"
        },
        {
          "at": "P.78",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EGRANTL",
      "active": "low",
      "printed": "EGRANTL~",
      "pins": [
        {
          "at": "16A.3",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCL",
      "active": "high",
      "pins": [
        {
          "at": "16A.10",
          "confidence": "read"
        },
        {
          "at": "16A.12",
          "confidence": "read"
        },
        {
          "at": "7B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EMCL",
      "active": "high",
      "pins": [
        {
          "at": "16A.13",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EMCL",
      "active": "low",
      "printed": "EMCL~",
      "pins": [
        {
          "at": "16A.11",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EDRY",
      "active": "low",
      "printed": "EDRY~",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "16B.4",
          "confidence": "read"
        },
        {
          "at": "16B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EDRYL",
      "active": "high",
      "pins": [
        {
          "at": "16B.5",
          "confidence": "read"
        },
        {
          "at": "P.82",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EDRYL",
      "active": "low",
      "printed": "EDRYL~",
      "pins": [
        {
          "at": "16B.3",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSKIP",
      "active": "low",
      "printed": "BSKIP~",
      "pins": [
        {
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "R-16B-1.2",
          "confidence": "read"
        },
        {
          "at": "16B.10",
          "confidence": "read"
        },
        {
          "at": "16B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB15",
      "active": "low",
      "printed": "IB15~",
      "pins": [
        {
          "at": "16B.13",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRA",
      "active": "low",
      "printed": "TRA~",
      "pins": [
        {
          "at": "10A.4",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "10A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR11",
      "active": "low",
      "printed": "TR11~",
      "pins": [
        {
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "10A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_6",
      "active": "none",
      "pins": [
        {
          "at": "10A.6",
          "confidence": "read"
        },
        {
          "at": "16B.14",
          "confidence": "read"
        },
        {
          "at": "16B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCL",
      "active": "low",
      "printed": "MCL~",
      "pins": [
        {
          "at": "10E.12",
          "confidence": "read"
        },
        {
          "at": "10E.13",
          "confidence": "read"
        },
        {
          "at": "10E.8",
          "confidence": "read"
        },
        {
          "at": "10E.6",
          "confidence": "read"
        },
        {
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "R-10E-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10E_11",
      "active": "none",
      "pins": [
        {
          "at": "10E.11",
          "confidence": "read"
        },
        {
          "at": "4A.4",
          "confidence": "read"
        },
        {
          "at": "4A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BMCL",
      "active": "low",
      "printed": "BMCL~",
      "pins": [
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "4B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT",
      "active": "high",
      "pins": [
        {
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "4D.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IOE",
      "active": "low",
      "printed": "IOE~",
      "pins": [
        {
          "at": "10D.3",
          "confidence": "read"
        },
        {
          "at": "4B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR13",
      "active": "high",
      "pins": [
        {
          "at": "10D.2",
          "confidence": "read"
        },
        {
          "at": "4D.6",
          "confidence": "read"
        },
        {
          "at": "10B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10D_1",
      "active": "none",
      "pins": [
        {
          "at": "10D.1",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        },
        {
          "at": "1A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BIDENT",
      "active": "low",
      "printed": "BIDENT~",
      "pins": [
        {
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT",
      "active": "low",
      "printed": "INT~",
      "pins": [
        {
          "at": "1A.2",
          "confidence": "read"
        },
        {
          "at": "4D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BINT10",
      "active": "low",
      "printed": "BINT10~",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "R-10D-1.2",
          "confidence": "read"
        },
        {
          "at": "10D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BBLOCK",
      "active": "high",
      "pins": [
        {
          "at": "10D.5",
          "confidence": "read"
        },
        {
          "at": "7D.11",
          "confidence": "read"
        },
        {
          "at": "10C.5",
          "confidence": "read"
        },
        {
          "at": "7C.11",
          "confidence": "read"
        },
        {
          "at": "7B.5",
          "confidence": "read"
        },
        {
          "at": "7A.6",
          "confidence": "read"
        },
        {
          "at": "7D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BI10",
      "active": "high",
      "pins": [
        {
          "at": "10D.4",
          "confidence": "read"
        },
        {
          "at": "10D.12",
          "confidence": "read"
        },
        {
          "at": "4C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EBLOCK",
      "active": "high",
      "pins": [
        {
          "at": "10D.9",
          "confidence": "inferred"
        },
        {
          "at": "7D.5",
          "confidence": "read"
        },
        {
          "at": "10C.9",
          "confidence": "read"
        },
        {
          "at": "7C.5",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "read"
        },
        {
          "at": "7A.11",
          "confidence": "read"
        },
        {
          "at": "7C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10D_10",
      "active": "none",
      "pins": [
        {
          "at": "10D.10",
          "confidence": "read"
        },
        {
          "at": "10D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT10",
      "active": "low",
      "printed": "INT10~",
      "pins": [
        {
          "at": "10D.13",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BINT11",
      "active": "low",
      "printed": "BINT11~",
      "pins": [
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "R-7D-1.2",
          "confidence": "read"
        },
        {
          "at": "7D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BI11",
      "active": "high",
      "pins": [
        {
          "at": "7D.13",
          "confidence": "read"
        },
        {
          "at": "7D.2",
          "confidence": "read"
        },
        {
          "at": "4C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7D_4",
      "active": "none",
      "pins": [
        {
          "at": "7D.4",
          "confidence": "read"
        },
        {
          "at": "7D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT11",
      "active": "low",
      "printed": "INT11~",
      "pins": [
        {
          "at": "7D.1",
          "confidence": "read"
        },
        {
          "at": "P.31",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BINT12",
      "active": "low",
      "printed": "BINT12~",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "R-10C-1.2",
          "confidence": "read"
        },
        {
          "at": "10C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BI12",
      "active": "high",
      "pins": [
        {
          "at": "10C.4",
          "confidence": "read"
        },
        {
          "at": "10C.12",
          "confidence": "read"
        },
        {
          "at": "4C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_10",
      "active": "none",
      "pins": [
        {
          "at": "10C.10",
          "confidence": "read"
        },
        {
          "at": "10C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT12",
      "active": "low",
      "printed": "INT12~",
      "pins": [
        {
          "at": "10C.13",
          "confidence": "read"
        },
        {
          "at": "P.25",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BINT13",
      "active": "low",
      "printed": "BINT13~",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "R-7C-1.2",
          "confidence": "read"
        },
        {
          "at": "7C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BI13",
      "active": "high",
      "pins": [
        {
          "at": "7C.13",
          "confidence": "read"
        },
        {
          "at": "7C.2",
          "confidence": "read"
        },
        {
          "at": "4C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_4",
      "active": "none",
      "pins": [
        {
          "at": "7C.4",
          "confidence": "read"
        },
        {
          "at": "7C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT13",
      "active": "low",
      "printed": "INT13~",
      "pins": [
        {
          "at": "7C.1",
          "confidence": "read"
        },
        {
          "at": "P.33",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BINT15",
      "active": "low",
      "printed": "BINT15~",
      "pins": [
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "R-7B-1.2",
          "confidence": "read"
        },
        {
          "at": "7B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BI15",
      "active": "high",
      "pins": [
        {
          "at": "7B.4",
          "confidence": "read"
        },
        {
          "at": "7B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7B_10",
      "active": "none",
      "pins": [
        {
          "at": "7B.10",
          "confidence": "read"
        },
        {
          "at": "7B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT15",
      "active": "low",
      "printed": "INT15~",
      "pins": [
        {
          "at": "7B.13",
          "confidence": "read"
        },
        {
          "at": "P.29",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1D_8",
      "active": "none",
      "pins": [
        {
          "at": "1D.8",
          "confidence": "read"
        },
        {
          "at": "1C.2",
          "confidence": "read"
        },
        {
          "at": "1B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VCC",
      "active": "high",
      "pins": [
        {
          "at": "1D.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FQ2",
      "active": "low",
      "printed": "FQ2~",
      "pins": [
        {
          "at": "1C.11",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_15",
      "active": "none",
      "pins": [
        {
          "at": "1C.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FQ1",
      "active": "low",
      "printed": "FQ1~",
      "pins": [
        {
          "at": "1B.11",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CON",
      "active": "low",
      "printed": "CON~",
      "pins": [
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "7A.1",
          "confidence": "read"
        },
        {
          "at": "4E.1",
          "confidence": "read"
        },
        {
          "at": "1E.3",
          "confidence": "read"
        },
        {
          "at": "7E.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IORE",
      "active": "low",
      "printed": "IORE~",
      "pins": [
        {
          "at": "1A.5",
          "confidence": "read"
        },
        {
          "at": "1A.4",
          "confidence": "read"
        },
        {
          "at": "10A.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IORE",
      "active": "high",
      "pins": [
        {
          "at": "1A.6",
          "confidence": "read"
        },
        {
          "at": "4E.2",
          "confidence": "read"
        },
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "19A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BCON",
      "active": "high",
      "pins": [
        {
          "at": "7A.3",
          "confidence": "read"
        },
        {
          "at": "7A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ECON",
      "active": "high",
      "pins": [
        {
          "at": "7A.13",
          "confidence": "read"
        },
        {
          "at": "7A.2",
          "confidence": "read"
        },
        {
          "at": "P.50",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DMAGRANT",
      "active": "high",
      "pins": [
        {
          "at": "16C.3",
          "confidence": "read"
        },
        {
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "19E.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4E_14",
      "active": "none",
      "pins": [
        {
          "at": "4E.14",
          "confidence": "read"
        },
        {
          "at": "C-4E-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4E_15",
      "active": "none",
      "pins": [
        {
          "at": "4E.15",
          "confidence": "read"
        },
        {
          "at": "C-4E-1.2",
          "confidence": "read"
        },
        {
          "at": "R-4E-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RESET",
      "active": "low",
      "printed": "RESET~",
      "pins": [
        {
          "at": "4E.4",
          "confidence": "read"
        },
        {
          "at": "4E.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RESET",
      "active": "high",
      "pins": [
        {
          "at": "4E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4E_6",
      "active": "none",
      "pins": [
        {
          "at": "4E.6",
          "confidence": "read"
        },
        {
          "at": "C-4E-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4E_7",
      "active": "none",
      "pins": [
        {
          "at": "4E.7",
          "confidence": "read"
        },
        {
          "at": "C-4E-2.2",
          "confidence": "read"
        },
        {
          "at": "R-4E-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IOFIN",
      "active": "low",
      "printed": "IOFIN~",
      "pins": [
        {
          "at": "4E.12",
          "confidence": "read"
        },
        {
          "at": "7E.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IOFIN",
      "active": "high",
      "pins": [
        {
          "at": "4E.5",
          "confidence": "read"
        },
        {
          "at": "10E.1",
          "confidence": "read"
        },
        {
          "at": "10E.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDRY",
      "active": "low",
      "printed": "MDRY~",
      "pins": [
        {
          "at": "16D.9",
          "confidence": "read"
        },
        {
          "at": "10E.3",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_8",
      "active": "none",
      "pins": [
        {
          "at": "16D.8",
          "confidence": "read"
        },
        {
          "at": "16C.12",
          "confidence": "read"
        },
        {
          "at": "16C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_11",
      "active": "none",
      "pins": [
        {
          "at": "16C.11",
          "confidence": "read"
        },
        {
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "16C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_8",
      "active": "none",
      "pins": [
        {
          "at": "16C.8",
          "confidence": "read"
        },
        {
          "at": "16E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRRIO",
      "active": "low",
      "printed": "TRRIO~",
      "pins": [
        {
          "at": "16E.11",
          "confidence": "read"
        },
        {
          "at": "19E.10",
          "confidence": "read"
        },
        {
          "at": "4B.8",
          "confidence": "read"
        },
        {
          "at": "10A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IBS",
      "active": "high",
      "pins": [
        {
          "at": "16E.8",
          "confidence": "read"
        },
        {
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "4D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16E_9",
      "active": "none",
      "pins": [
        {
          "at": "16E.9",
          "confidence": "read"
        },
        {
          "at": "16D.12",
          "confidence": "read"
        },
        {
          "at": "16D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_11",
      "active": "none",
      "pins": [
        {
          "at": "16D.11",
          "confidence": "read"
        },
        {
          "at": "R-16E-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16E_10",
      "active": "none",
      "pins": [
        {
          "at": "16E.10",
          "confidence": "read"
        },
        {
          "at": "R-16E-1.2",
          "confidence": "read"
        },
        {
          "at": "C-16E-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19E_15",
      "active": "none",
      "pins": [
        {
          "at": "19E.15",
          "confidence": "read"
        },
        {
          "at": "R-19E-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19E_4",
      "active": "none",
      "pins": [
        {
          "at": "19E.4",
          "confidence": "read"
        },
        {
          "at": "16C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IOSTART",
      "active": "low",
      "printed": "IOSTART~",
      "pins": [
        {
          "at": "16C.5",
          "confidence": "read"
        },
        {
          "at": "19E.12",
          "confidence": "read"
        },
        {
          "at": "7E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STOUT",
      "active": "high",
      "pins": [
        {
          "at": "16C.6",
          "confidence": "read"
        },
        {
          "at": "1E.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19E_7",
      "active": "none",
      "pins": [
        {
          "at": "19E.7",
          "confidence": "read"
        },
        {
          "at": "R-19E-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7E_6",
      "active": "none",
      "pins": [
        {
          "at": "7E.6",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1E_14",
      "active": "none",
      "pins": [
        {
          "at": "1E.14",
          "confidence": "read"
        },
        {
          "at": "C-1E-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1E_15",
      "active": "none",
      "pins": [
        {
          "at": "1E.15",
          "confidence": "read"
        },
        {
          "at": "C-1E-1.2",
          "confidence": "read"
        },
        {
          "at": "R-1E-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1E_4",
      "active": "none",
      "pins": [
        {
          "at": "1E.4",
          "confidence": "read"
        },
        {
          "at": "1E.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1E_6",
      "active": "none",
      "pins": [
        {
          "at": "1E.6",
          "confidence": "read"
        },
        {
          "at": "C-1E-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1E_7",
      "active": "none",
      "pins": [
        {
          "at": "1E.7",
          "confidence": "read"
        },
        {
          "at": "C-1E-2.2",
          "confidence": "read"
        },
        {
          "at": "R-1E-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TIMEOUT",
      "active": "high",
      "pins": [
        {
          "at": "1E.5",
          "confidence": "read"
        },
        {
          "at": "7E.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "NOCON",
      "active": "low",
      "printed": "NOCON~",
      "pins": [
        {
          "at": "7E.3",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "1A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CIKL",
      "active": "low",
      "printed": "CIKL~",
      "pins": [
        {
          "at": "7B.2",
          "confidence": "read"
        },
        {
          "at": "1A.11",
          "confidence": "read"
        },
        {
          "at": "1A.10",
          "confidence": "read"
        },
        {
          "at": "1A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLEAR",
      "active": "low",
      "printed": "CLEAR~",
      "pins": [
        {
          "at": "7B.1",
          "confidence": "read"
        },
        {
          "at": "4B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IOE",
      "active": "high",
      "pins": [
        {
          "at": "4B.14",
          "confidence": "read"
        },
        {
          "at": "10B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IREN",
      "active": "high",
      "pins": [
        {
          "at": "4B.10",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CIKL",
      "active": "high",
      "pins": [
        {
          "at": "P.23",
          "confidence": "read"
        },
        {
          "at": "1A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1A_8",
      "active": "none",
      "pins": [
        {
          "at": "1A.8",
          "confidence": "read"
        },
        {
          "at": "4D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB13",
      "active": "low",
      "printed": "IB13~",
      "pins": [
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "4D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR2",
      "active": "high",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "4C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR3",
      "active": "high",
      "pins": [
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "4C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR4",
      "active": "high",
      "pins": [
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "4C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR5",
      "active": "high",
      "pins": [
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "4C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_8",
      "active": "none",
      "pins": [
        {
          "at": "4C.8",
          "confidence": "read"
        },
        {
          "at": "4D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IOTE",
      "active": "low",
      "printed": "IOTE~",
      "pins": [
        {
          "at": "10B.11",
          "confidence": "read"
        },
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "10C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA11",
      "active": "low",
      "printed": "BA11~",
      "pins": [
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "10C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BIOXE",
      "active": "low",
      "printed": "BIOXE~",
      "pins": [
        {
          "at": "4A.11",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_4",
      "active": "none",
      "pins": [
        {
          "at": "19A.4",
          "confidence": "read"
        },
        {
          "at": "19A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DIE",
      "active": "low",
      "printed": "DIE~",
      "pins": [
        {
          "at": "19A.1",
          "confidence": "read"
        },
        {
          "at": "P.42",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRR",
      "active": "low",
      "printed": "TRR~",
      "pins": [
        {
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRIO",
      "active": "low",
      "printed": "TRIO~",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "10A.12",
          "confidence": "read"
        },
        {
          "at": "10A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EINPUT",
      "active": "high",
      "pins": [
        {
          "at": "4A.8",
          "confidence": "read"
        },
        {
          "at": "P.38",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RESTART",
      "active": "low",
      "printed": "RESTART~",
      "pins": [
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "R-7E-1.2",
          "confidence": "read"
        },
        {
          "at": "7E.9",
          "confidence": "read"
        },
        {
          "at": "7E.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7E_8",
      "active": "none",
      "pins": [
        {
          "at": "7E.8",
          "confidence": "read"
        },
        {
          "at": "10E.9",
          "confidence": "read"
        },
        {
          "at": "10E.10",
          "confidence": "read"
        },
        {
          "at": "10E.4",
          "confidence": "read"
        },
        {
          "at": "10E.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BINPUT",
      "active": "low",
      "printed": "BINPUT~",
      "pins": [
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "R-7E-2.2",
          "confidence": "read"
        },
        {
          "at": "7E.13",
          "confidence": "read"
        },
        {
          "at": "7E.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BINPUT",
      "active": "high",
      "pins": [
        {
          "at": "7E.11",
          "confidence": "read"
        },
        {
          "at": "P.35",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BCON",
      "active": "low",
      "printed": "BCON~",
      "pins": [
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "R-7A-1.2",
          "confidence": "read"
        },
        {
          "at": "7A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7D_8",
      "active": "none",
      "pins": [
        {
          "at": "7D.8",
          "confidence": "inferred"
        },
        {
          "at": "7D.9",
          "confidence": "read"
        },
        {
          "at": "R-7D-2.2",
          "confidence": "read"
        },
        {
          "at": "W-7D-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_9",
      "active": "none",
      "pins": [
        {
          "at": "7C.9",
          "confidence": "read"
        },
        {
          "at": "7C.8",
          "confidence": "read"
        },
        {
          "at": "R-7C-2.2",
          "confidence": "read"
        },
        {
          "at": "W-7C-1.2",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1027",
    "partNumber": "322026",
    "title": "I/O Control",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "I/O controller.",
    "printVersion": "VIII",
    "ecoVersion": "1",
    "printVersions": [
      {
        "print": "III",
        "eco": "6"
      },
      {
        "print": "IV",
        "eco": "7"
      },
      {
        "print": "VII",
        "eco": "3"
      },
      {
        "print": "VIII",
        "eco": "1"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 149
      },
      "layers": 2
    },
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322026.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322026.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322026.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322026.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322026.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322026.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322026.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322026.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322026.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322026.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322026.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322026.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1027-i-o-control-files/sources/2A27-p34.png",
      "title": "2A27 I/O CONTROL (book page 34)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 34,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "I/O CONTROL",
      "source": 1,
      "sheetNumber": "2A27"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 398,
      "y": 181,
      "width": 95,
      "height": 333,
      "kind": "chip",
      "ref": "13A",
      "by": "tool",
      "score": 0.869
    },
    {
      "source": 1,
      "x": 404,
      "y": 1422,
      "width": 94,
      "height": 332,
      "kind": "chip",
      "ref": "13D",
      "by": "tool",
      "score": 0.85
    },
    {
      "source": 1,
      "x": 1419,
      "y": 1298,
      "width": 94,
      "height": 361,
      "kind": "chip",
      "ref": "1C",
      "by": "tool",
      "score": 0.84
    },
    {
      "source": 1,
      "x": 1089,
      "y": 1006,
      "width": 94,
      "height": 331,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0.782
    },
    {
      "source": 1,
      "x": 400,
      "y": 597,
      "width": 95,
      "height": 330,
      "kind": "chip",
      "ref": "13B",
      "by": "tool",
      "score": 0.841
    },
    {
      "source": 1,
      "x": 1088,
      "y": 593,
      "width": 93,
      "height": 331,
      "kind": "chip",
      "ref": "16A",
      "by": "tool",
      "score": 0.766
    },
    {
      "source": 1,
      "x": 1683,
      "y": 767,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "ref": "16E",
      "by": "tool",
      "score": 0.409
    },
    {
      "source": 1,
      "x": 1086,
      "y": 178,
      "width": 95,
      "height": 333,
      "kind": "chip",
      "ref": "13E",
      "by": "tool",
      "score": 0.811
    },
    {
      "source": 1,
      "x": 1746,
      "y": 1297,
      "width": 94,
      "height": 361,
      "kind": "chip",
      "ref": "1B",
      "by": "tool",
      "score": 0.729
    },
    {
      "source": 1,
      "x": 402,
      "y": 1010,
      "width": 94,
      "height": 330,
      "kind": "chip",
      "ref": "13C",
      "by": "tool",
      "score": 0.856
    },
    {
      "source": 1,
      "x": 3119,
      "y": 1116,
      "width": 95,
      "height": 182,
      "kind": "chip",
      "ref": "4D",
      "by": "tool",
      "score": 0.532
    },
    {
      "source": 1,
      "x": 3119,
      "y": 880,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "ref": "4D",
      "by": "tool",
      "score": 0.599
    },
    {
      "source": 1,
      "x": 2220,
      "y": 172,
      "width": 92,
      "height": 186,
      "kind": "chip",
      "ref": "4E",
      "by": "tool",
      "score": 0.353
    },
    {
      "source": 1,
      "x": 1949,
      "y": 173,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "4E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2347,
      "y": 2276,
      "width": 52,
      "height": 75,
      "kind": "gate",
      "ref": "10E",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.588
    },
    {
      "source": 1,
      "x": 1807,
      "y": 2122,
      "width": 52,
      "height": 75,
      "kind": "gate",
      "ref": "10E",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.539
    },
    {
      "source": 1,
      "x": 1807,
      "y": 2205,
      "width": 52,
      "height": 79,
      "kind": "gate",
      "ref": "10E",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.681
    },
    {
      "source": 1,
      "x": 879,
      "y": 1472,
      "width": 55,
      "height": 71,
      "kind": "gate",
      "ref": "10E",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.694
    },
    {
      "source": 1,
      "x": 1061,
      "y": 1462,
      "width": 52,
      "height": 60,
      "kind": "gate",
      "ref": "4A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.339
    },
    {
      "source": 1,
      "x": 2345,
      "y": 2148,
      "width": 53,
      "height": 85,
      "kind": "gate",
      "ref": "4A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.59
    },
    {
      "source": 1,
      "x": 882,
      "y": 1644,
      "width": 52,
      "height": 61,
      "kind": "gate",
      "ref": "4A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.605
    },
    {
      "source": 1,
      "x": 3027,
      "y": 1602,
      "width": 48,
      "height": 67,
      "kind": "gate",
      "ref": "4A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.465
    },
    {
      "source": 1,
      "x": 2787,
      "y": 923,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "1A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.473
    },
    {
      "source": 1,
      "x": 2938,
      "y": 938,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "1A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.478
    },
    {
      "source": 1,
      "x": 1801,
      "y": 263,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "1A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.507
    },
    {
      "source": 1,
      "x": 882,
      "y": 1729,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "1A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.524
    },
    {
      "source": 1,
      "x": 2249,
      "y": 778,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "7E",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.391
    },
    {
      "source": 1,
      "x": 1662,
      "y": 2175,
      "width": 34,
      "height": 69,
      "kind": "gate",
      "ref": "7E",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.322
    },
    {
      "source": 1,
      "x": 2754,
      "y": 199,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "7E",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.335
    },
    {
      "source": 1,
      "x": 2461,
      "y": 1309,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "7E",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.417
    },
    {
      "source": 1,
      "x": 941,
      "y": 1331,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "ref": "10A",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.409
    },
    {
      "source": 1,
      "x": 2344,
      "y": 1917,
      "width": 65,
      "height": 67,
      "kind": "gate",
      "ref": "10A",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.303
    },
    {
      "source": 1,
      "x": 2345,
      "y": 2037,
      "width": 65,
      "height": 67,
      "kind": "gate",
      "ref": "10A",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.389
    },
    {
      "source": 1,
      "x": 1506,
      "y": 974,
      "width": 64,
      "height": 68,
      "kind": "gate",
      "ref": "16D",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.442
    },
    {
      "source": 1,
      "x": 1448,
      "y": 712,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "ref": "16D",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.367
    },
    {
      "source": 1,
      "x": 3203,
      "y": 197,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "7D",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.386
    },
    {
      "source": 1,
      "x": 350,
      "y": 2139,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "7D",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.403
    },
    {
      "source": 1,
      "x": 351,
      "y": 2231,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "7D",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.629
    },
    {
      "source": 1,
      "x": 500,
      "y": 2154,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "7D",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.698
    },
    {
      "source": 1,
      "x": 3203,
      "y": 345,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "7C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.341
    },
    {
      "source": 1,
      "x": 1154,
      "y": 2149,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "7C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.395
    },
    {
      "source": 1,
      "x": 1005,
      "y": 2135,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "7C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.53
    },
    {
      "source": 1,
      "x": 1005,
      "y": 2226,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "7C",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.622
    },
    {
      "source": 1,
      "x": 1660,
      "y": 1951,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "7B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.37
    },
    {
      "source": 1,
      "x": 1660,
      "y": 1861,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "7B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.337
    },
    {
      "source": 1,
      "x": 2338,
      "y": 610,
      "width": 33,
      "height": 73,
      "kind": "gate",
      "ref": "7B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.628
    },
    {
      "source": 1,
      "x": 1808,
      "y": 1876,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "7B",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.435
    },
    {
      "source": 1,
      "x": 3174,
      "y": 508,
      "width": 36,
      "height": 68,
      "kind": "gate",
      "ref": "16C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.317
    },
    {
      "source": 1,
      "x": 1654,
      "y": 681,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "ref": "16C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.332
    },
    {
      "source": 1,
      "x": 1566,
      "y": 693,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "16C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.458
    },
    {
      "source": 1,
      "x": 1652,
      "y": 501,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "16C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.358
    },
    {
      "source": 1,
      "x": 2878,
      "y": 1529,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "10C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.683
    },
    {
      "source": 1,
      "x": 1004,
      "y": 1949,
      "width": 35,
      "height": 71,
      "kind": "gate",
      "ref": "10C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.58
    },
    {
      "source": 1,
      "x": 1153,
      "y": 1879,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "10C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.636
    },
    {
      "source": 1,
      "x": 1003,
      "y": 1858,
      "width": 37,
      "height": 72,
      "kind": "gate",
      "ref": "10C",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.591
    },
    {
      "source": 1,
      "x": 496,
      "y": 1877,
      "width": 35,
      "height": 73,
      "kind": "gate",
      "ref": "10D",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.679
    },
    {
      "source": 1,
      "x": 347,
      "y": 1953,
      "width": 34,
      "height": 72,
      "kind": "gate",
      "ref": "10D",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.611
    },
    {
      "source": 1,
      "x": 346,
      "y": 1869,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "10D",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.448
    },
    {
      "source": 1,
      "x": 733,
      "y": 1716,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "10D",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.523
    },
    {
      "source": 1,
      "x": 610,
      "y": 639,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "10B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.338
    },
    {
      "source": 1,
      "x": 2729,
      "y": 1413,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "10B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.696
    },
    {
      "source": 1,
      "x": 204,
      "y": 529,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "10B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.711
    },
    {
      "source": 1,
      "x": 1800,
      "y": 353,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "7A",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.513
    },
    {
      "source": 1,
      "x": 1652,
      "y": 413,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "7A",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.596
    },
    {
      "source": 1,
      "x": 2754,
      "y": 346,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "7A",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.686
    },
    {
      "source": 1,
      "x": 2342,
      "y": 1769,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "19A",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.688
    },
    {
      "source": 1,
      "x": 2193,
      "y": 1752,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "19A",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.623
    },
    {
      "source": 1,
      "x": 2876,
      "y": 496,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "ref": "19E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2012,
      "y": 766,
      "width": 95,
      "height": 184,
      "kind": "chip",
      "ref": "19E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2013,
      "y": 1092,
      "width": 94,
      "height": 181,
      "kind": "chip",
      "ref": "1E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2280,
      "y": 1090,
      "width": 94,
      "height": 178,
      "kind": "chip",
      "ref": "1E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2398,
      "y": 719,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2283,
      "y": 1471,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2938,
      "y": 1029,
      "width": 66,
      "height": 241,
      "kind": "gate",
      "ref": "4C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.429
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 34,
        "sheetNumber": "2A27",
        "revision": "1027/VII",
        "title": "I/O CONTROL",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322026-1.jpg",
        "catalogueFile": "322026/322026-Component Side - PCB Version III.jpg",
        "side": "component",
        "version": "III",
        "caption": "Component side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322026-2.jpg",
        "catalogueFile": "322026/322026-Solder Side - PCB Version III.jpg",
        "side": "solder",
        "version": "III",
        "caption": "Solder side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322026-3.jpg",
        "catalogueFile": "322026/322026-Component Side - PCB Version IV.jpg",
        "side": "component",
        "version": "IV",
        "caption": "Component side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322026-4.jpg",
        "catalogueFile": "322026/322026-Solder Side - PCB Version IV.jpg",
        "side": "solder",
        "version": "IV",
        "caption": "Solder side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322026-5.jpg",
        "catalogueFile": "322026/322026-Component Side - PCB Version VII.jpg",
        "side": "component",
        "version": "VII",
        "caption": "Component side, PCB version VII"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322026-6.jpg",
        "catalogueFile": "322026/322026-Solder Side - PCB Version VII.jpg",
        "side": "solder",
        "version": "VII",
        "caption": "Solder side, PCB version VII"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322026-7.jpg",
        "catalogueFile": "322026/322026-Component Side - PCB Version VIII.jpg",
        "side": "component",
        "version": "VIII",
        "caption": "Component side, PCB version VIII"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322026-8.jpg",
        "catalogueFile": "322026/322026-Solder Side - PCB Version VIII.jpg",
        "side": "solder",
        "version": "VIII",
        "caption": "Solder side, PCB version VIII"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322026.html",
        "what": "ND PCB catalogue page (norsk-data.com)"
      },
      {
        "url": "http://norsk-data.com/",
        "what": "norsk-data.com, the ND hardware pages"
      }
    ],
    "note": "Card file made 2026-11-29 from the NORD-10 drawings book research; no drawing of ours yet."
  },
  "io": {
    "facts": [
      {
        "text": "Cards with stated device number / ident: Strap P5: \"S1 - External dev.no. 0-3777 (Standard); S2 - External dev.no. 2000-3777 (Option); S3 - External IDENT no. 400-777 (Option)\" (octal). 4915.2 kHz crystal. Outputs EINT10-15",
        "source": "book p34 (1027/VII)",
        "confidence": "proven",
        "status": "proven"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 398,
      "y": 181,
      "width": 95,
      "height": 333,
      "kind": "chip",
      "code": "13A",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.869,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8820",
      "found": {
        "x": 400,
        "y": 105,
        "width": 92,
        "height": 458
      }
    },
    {
      "source": 1,
      "x": 404,
      "y": 1422,
      "width": 94,
      "height": 332,
      "kind": "chip",
      "code": "13D",
      "type": "8820",
      "score": 0.85,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8820",
      "found": {
        "x": 409,
        "y": 1391,
        "width": 83,
        "height": 389
      }
    },
    {
      "source": 1,
      "x": 1419,
      "y": 1298,
      "width": 94,
      "height": 361,
      "kind": "chip",
      "code": "1C",
      "type": "74161",
      "score": 0.84,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74161",
      "found": {
        "x": 1426,
        "y": 1302,
        "width": 89,
        "height": 353
      }
    },
    {
      "source": 1,
      "x": 1089,
      "y": 1006,
      "width": 94,
      "height": 331,
      "kind": "chip",
      "code": "16B",
      "type": "8831",
      "score": 0.782,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8831",
      "found": {
        "x": 1092,
        "y": 992,
        "width": 85,
        "height": 356
      }
    },
    {
      "source": 1,
      "x": 400,
      "y": 597,
      "width": 95,
      "height": 330,
      "kind": "chip",
      "code": "13B",
      "type": "8820",
      "score": 0.841,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8820",
      "found": {
        "x": 404,
        "y": 588,
        "width": 84,
        "height": 340
      }
    },
    {
      "source": 1,
      "x": 1088,
      "y": 593,
      "width": 93,
      "height": 331,
      "kind": "chip",
      "code": "16A",
      "type": "8831",
      "score": 0.766,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8831",
      "found": {
        "x": 1093,
        "y": 588,
        "width": 83,
        "height": 339
      }
    },
    {
      "source": 1,
      "x": 1683,
      "y": 767,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "code": "16E",
      "type": "7474",
      "score": 0.409,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 16E, written 7474; the other half is not drawn",
      "found": {
        "x": 1689,
        "y": 695,
        "width": 81,
        "height": 333
      }
    },
    {
      "source": 1,
      "x": 1086,
      "y": 178,
      "width": 95,
      "height": 333,
      "kind": "chip",
      "code": "13E",
      "type": "8831",
      "score": 0.811,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8831",
      "found": {
        "x": 1092,
        "y": 190,
        "width": 84,
        "height": 305
      }
    },
    {
      "source": 1,
      "x": 1746,
      "y": 1297,
      "width": 94,
      "height": 361,
      "kind": "chip",
      "code": "1B",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.729,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74161",
      "found": {
        "x": 1754,
        "y": 1335,
        "width": 81,
        "height": 286
      }
    },
    {
      "source": 1,
      "x": 402,
      "y": 1010,
      "width": 94,
      "height": 330,
      "kind": "chip",
      "code": "13C",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.856,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8820",
      "found": {
        "x": 408,
        "y": 1026,
        "width": 76,
        "height": 287
      }
    },
    {
      "source": 1,
      "x": 3119,
      "y": 1116,
      "width": 95,
      "height": 182,
      "kind": "chip",
      "code": "4D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.532,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 4D; no type in the box; the parts list has 2 pk 7474: 16E, 4D",
      "found": {
        "x": 3120,
        "y": 1100,
        "width": 99,
        "height": 219
      }
    },
    {
      "source": 1,
      "x": 2220,
      "y": 172,
      "width": 92,
      "height": 186,
      "kind": "chip",
      "code": "4E",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.353,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the one-shot 4E, written 123; the parts list has 3 pk 74123: 4E, 19E, 1E",
      "found": {
        "x": 2220,
        "y": 163,
        "width": 93,
        "height": 223
      }
    },
    {
      "source": 1,
      "x": 2154,
      "y": 1100,
      "width": 112,
      "height": 155,
      "kind": "chip",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the wire between the two halves of 1E found as a chip"
    },
    {
      "source": 1,
      "x": 3119,
      "y": 880,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "code": "4D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.599,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 4D; no type in the box; the parts list has 2 pk 7474: 16E, 4D",
      "found": {
        "x": 3123,
        "y": 885,
        "width": 85,
        "height": 195
      }
    },
    {
      "source": 1,
      "x": 1802,
      "y": 2162,
      "width": 70,
      "height": 88,
      "kind": "chip",
      "code": "10E",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "parts of the two 10E buffers found as one chip; each buffer has its own gate box"
    },
    {
      "source": 1,
      "x": 2938,
      "y": 1029,
      "width": 66,
      "height": 241,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "4C",
      "readBy": "a person, 2026-12-24",
      "score": 0.429,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "and-or-invert block with four two-input AND groups; the parts list has 1 pk 7454; no catalogue file for 7454, type left empty",
      "found": {
        "x": 2938,
        "y": 1091,
        "width": 48,
        "height": 124
      }
    },
    {
      "source": 1,
      "x": 2347,
      "y": 2276,
      "width": 52,
      "height": 75,
      "kind": "gate",
      "gate": "nand",
      "code": "10E",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.588,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end; the parts list has 1 pk 7438",
      "found": {
        "x": 2342,
        "y": 2258,
        "width": 46,
        "height": 104
      }
    },
    {
      "source": 1,
      "x": 1061,
      "y": 1462,
      "width": 52,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a pointed right end; the parts list has 1 pk 7437",
      "found": {
        "x": 1059,
        "y": 1456,
        "width": 69,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2787,
      "y": 923,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.473,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 3 pk 7400: 10B, 16C, 1A",
      "found": {
        "x": 2787,
        "y": 905,
        "width": 45,
        "height": 99
      }
    },
    {
      "source": 1,
      "x": 2249,
      "y": 778,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "7E",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.391,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 1 pk 74132 and the change note says 7400 in 7E changed to 74132",
      "found": {
        "x": 2234,
        "y": 742,
        "width": 49,
        "height": 88
      }
    },
    {
      "source": 1,
      "x": 941,
      "y": 1331,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "10A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.409,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 2 pk 7432: 16D, 10A; three of the four gates of 10A are drawn",
      "found": {
        "x": 943,
        "y": 1328,
        "width": 61,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 2938,
      "y": 938,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.478,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 3 pk 7400: 10B, 16C, 1A",
      "found": {
        "x": 2937,
        "y": 923,
        "width": 41,
        "height": 94
      }
    },
    {
      "source": 1,
      "x": 1506,
      "y": 974,
      "width": 64,
      "height": 68,
      "kind": "gate",
      "gate": "or",
      "code": "16D",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.442,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 2 pk 7432: 16D, 10A; two of the four gates of 16D are drawn",
      "found": {
        "x": 1508,
        "y": 979,
        "width": 60,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1662,
      "y": 2175,
      "width": 34,
      "height": 69,
      "kind": "gate",
      "gate": "nand",
      "code": "7E",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.322,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 1 pk 74132 and the change note says 7400 in 7E changed to 74132",
      "found": {
        "x": 1641,
        "y": 2161,
        "width": 50,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 3203,
      "y": 197,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "7D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A",
      "found": {
        "x": 3183,
        "y": 189,
        "width": 55,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1807,
      "y": 2122,
      "width": 52,
      "height": 75,
      "kind": "gate",
      "gate": "nand",
      "code": "10E",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.539,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end; the parts list has 1 pk 7438",
      "found": {
        "x": 1808,
        "y": 2120,
        "width": 44,
        "height": 83
      }
    },
    {
      "source": 1,
      "x": 2344,
      "y": 1917,
      "width": 65,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "10A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 2 pk 7432: 16D, 10A; three of the four gates of 10A are drawn",
      "found": {
        "x": 2348,
        "y": 1920,
        "width": 60,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2345,
      "y": 2037,
      "width": 65,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "10A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.389,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 2 pk 7432: 16D, 10A; three of the four gates of 10A are drawn",
      "found": {
        "x": 2349,
        "y": 2040,
        "width": 59,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2345,
      "y": 2148,
      "width": 53,
      "height": 85,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.59,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a pointed right end; the parts list has 1 pk 7437",
      "found": {
        "x": 2345,
        "y": 2147,
        "width": 41,
        "height": 87
      }
    },
    {
      "source": 1,
      "x": 1807,
      "y": 2205,
      "width": 52,
      "height": 79,
      "kind": "gate",
      "gate": "nand",
      "code": "10E",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.681,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end; the parts list has 1 pk 7438",
      "found": {
        "x": 1808,
        "y": 2210,
        "width": 44,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 3203,
      "y": 345,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "7C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.341,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A",
      "found": {
        "x": 3185,
        "y": 337,
        "width": 51,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 1660,
      "y": 1951,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "7B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.37,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A",
      "found": {
        "x": 1641,
        "y": 1944,
        "width": 50,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 1801,
      "y": 263,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.507,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 3 pk 7400: 10B, 16C, 1A",
      "found": {
        "x": 1803,
        "y": 247,
        "width": 36,
        "height": 94
      }
    },
    {
      "source": 1,
      "x": 1448,
      "y": 712,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "16D",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.367,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 2 pk 7432: 16D, 10A; two of the four gates of 16D are drawn",
      "found": {
        "x": 1453,
        "y": 714,
        "width": 59,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1660,
      "y": 1861,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "7B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.337,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A",
      "found": {
        "x": 1643,
        "y": 1851,
        "width": 46,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 882,
      "y": 1644,
      "width": 52,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.605,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a pointed right end; the parts list has 1 pk 7437",
      "found": {
        "x": 881,
        "y": 1646,
        "width": 49,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 3027,
      "y": 1602,
      "width": 48,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.465,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a pointed right end; the parts list has 1 pk 7437",
      "found": {
        "x": 3028,
        "y": 1604,
        "width": 44,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 882,
      "y": 1729,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.524,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 3 pk 7400: 10B, 16C, 1A",
      "found": {
        "x": 883,
        "y": 1721,
        "width": 36,
        "height": 81
      }
    },
    {
      "source": 1,
      "x": 3174,
      "y": 508,
      "width": 36,
      "height": 68,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 3 pk 7400: 10B, 16C, 1A",
      "found": {
        "x": 3163,
        "y": 484,
        "width": 47,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2754,
      "y": 199,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "7E",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.335,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 1 pk 74132 and the change note says 7400 in 7E changed to 74132",
      "found": {
        "x": 2743,
        "y": 169,
        "width": 39,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 1154,
      "y": 2149,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "7C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.395,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A",
      "found": {
        "x": 1141,
        "y": 2142,
        "width": 43,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 879,
      "y": 1472,
      "width": 55,
      "height": 71,
      "kind": "gate",
      "gate": "nand",
      "code": "10E",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.694,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end; the parts list has 1 pk 7438",
      "found": {
        "x": 879,
        "y": 1472,
        "width": 38,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1654,
      "y": 681,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.332,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 3 pk 7400: 10B, 16C, 1A",
      "found": {
        "x": 1645,
        "y": 655,
        "width": 42,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2461,
      "y": 1309,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "7E",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.417,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 1 pk 74132 and the change note says 7400 in 7E changed to 74132",
      "found": {
        "x": 2451,
        "y": 1290,
        "width": 40,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2878,
      "y": 1529,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "10C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.683,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A",
      "found": {
        "x": 2881,
        "y": 1523,
        "width": 33,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 1566,
      "y": 693,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.458,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 3 pk 7400: 10B, 16C, 1A",
      "found": {
        "x": 1564,
        "y": 698,
        "width": 38,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 496,
      "y": 1877,
      "width": 35,
      "height": 73,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.679,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A",
      "found": {
        "x": 496,
        "y": 1881,
        "width": 34,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 347,
      "y": 1953,
      "width": 34,
      "height": 72,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.611,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A",
      "found": {
        "x": 348,
        "y": 1957,
        "width": 34,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 350,
      "y": 2139,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "7D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.403,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A",
      "found": {
        "x": 351,
        "y": 2143,
        "width": 36,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 346,
      "y": 1869,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.448,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A",
      "found": {
        "x": 347,
        "y": 1867,
        "width": 36,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1004,
      "y": 1949,
      "width": 35,
      "height": 71,
      "kind": "gate",
      "gate": "nor",
      "code": "10C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.58,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A",
      "found": {
        "x": 1006,
        "y": 1952,
        "width": 32,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 610,
      "y": 639,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.338,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 3 pk 7400: 10B, 16C, 1A; three of the four gates of 10B are drawn",
      "found": {
        "x": 605,
        "y": 619,
        "width": 35,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1652,
      "y": 501,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.358,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 3 pk 7400: 10B, 16C, 1A",
      "found": {
        "x": 1653,
        "y": 515,
        "width": 41,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1800,
      "y": 353,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "7A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.513,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A; three of the four gates of 7A are drawn",
      "found": {
        "x": 1802,
        "y": 350,
        "width": 32,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 351,
      "y": 2231,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "7D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.629,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A",
      "found": {
        "x": 354,
        "y": 2228,
        "width": 30,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 2342,
      "y": 1769,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "19A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.688,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A; two of the four gates of 19A are drawn",
      "found": {
        "x": 2345,
        "y": 1770,
        "width": 33,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2729,
      "y": 1413,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.696,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 3 pk 7400: 10B, 16C, 1A; three of the four gates of 10B are drawn",
      "found": {
        "x": 2731,
        "y": 1407,
        "width": 29,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 1153,
      "y": 1879,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "10C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.636,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A",
      "found": {
        "x": 1154,
        "y": 1877,
        "width": 31,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1652,
      "y": 413,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "7A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.596,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A; three of the four gates of 7A are drawn",
      "found": {
        "x": 1655,
        "y": 412,
        "width": 30,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 1772,
      "y": 367,
      "width": 44,
      "height": 46,
      "kind": "gate",
      "gate": "nand",
      "code": "7A",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the pin numbers 3 and 2 beside 7A found as a gate"
    },
    {
      "source": 1,
      "x": 2338,
      "y": 610,
      "width": 33,
      "height": 73,
      "kind": "gate",
      "gate": "nor",
      "code": "7B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.628,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A",
      "found": {
        "x": 2342,
        "y": 618,
        "width": 31,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1005,
      "y": 2135,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "7C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.53,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A",
      "found": {
        "x": 1006,
        "y": 2135,
        "width": 31,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 500,
      "y": 2154,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "7D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.698,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A",
      "found": {
        "x": 503,
        "y": 2154,
        "width": 30,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1808,
      "y": 1876,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "7B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.435,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A",
      "found": {
        "x": 1811,
        "y": 1875,
        "width": 30,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 733,
      "y": 1716,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.523,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A",
      "found": {
        "x": 736,
        "y": 1719,
        "width": 29,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2754,
      "y": 346,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "7A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.686,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A; three of the four gates of 7A are drawn",
      "found": {
        "x": 2758,
        "y": 349,
        "width": 31,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 204,
      "y": 529,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.711,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 3 pk 7400: 10B, 16C, 1A; three of the four gates of 10B are drawn",
      "found": {
        "x": 207,
        "y": 533,
        "width": 30,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1003,
      "y": 1858,
      "width": 37,
      "height": 72,
      "kind": "gate",
      "gate": "nor",
      "code": "10C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.591,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A",
      "found": {
        "x": 1007,
        "y": 1868,
        "width": 30,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2193,
      "y": 1752,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "19A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.623,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A; two of the four gates of 19A are drawn",
      "found": {
        "x": 2198,
        "y": 1758,
        "width": 32,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1005,
      "y": 2226,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "7C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.622,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 7 pk 7402: 7A, 7B, 7C, 7D, 10C, 10D, 19A",
      "found": {
        "x": 1011,
        "y": 2229,
        "width": 29,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1647,
      "y": 489,
      "width": 38,
      "height": 35,
      "kind": "gate",
      "gate": "nand",
      "code": "16A",
      "type": "8831",
      "readBy": "carried from chip box 6 at 16A, settled by a person",
      "score": 0.361,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the pin number and the top of gate 16C found as a gate; 16C has its own box"
    },
    {
      "source": 1,
      "x": 2319,
      "y": 1783,
      "width": 29,
      "height": 38,
      "kind": "gate",
      "gate": "nand",
      "code": "19A",
      "score": 0.465,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the pin number 2 beside 19A found as a gate"
    },
    {
      "source": 1,
      "x": 1949,
      "y": 173,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "4E",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 4E, written 123; the parts list has 3 pk 74123: 4E, 19E, 1E"
    },
    {
      "source": 1,
      "x": 2876,
      "y": 496,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "code": "19E",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 19E, written 123; the parts list has 3 pk 74123: 4E, 19E, 1E"
    },
    {
      "source": 1,
      "x": 2012,
      "y": 766,
      "width": 95,
      "height": 184,
      "kind": "chip",
      "code": "19E",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 19E, written 123; the parts list has 3 pk 74123: 4E, 19E, 1E"
    },
    {
      "source": 1,
      "x": 2013,
      "y": 1092,
      "width": 94,
      "height": 181,
      "kind": "chip",
      "code": "1E",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 1E, written 123; the parts list has 3 pk 74123: 4E, 19E, 1E"
    },
    {
      "source": 1,
      "x": 2280,
      "y": 1090,
      "width": 94,
      "height": 178,
      "kind": "chip",
      "code": "1E",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 1E, written 123; the parts list has 3 pk 74123: 4E, 19E, 1E"
    },
    {
      "source": 1,
      "x": 2398,
      "y": 719,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "code": "4B",
      "type": "7476",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 4B, written 7476"
    },
    {
      "source": 1,
      "x": 2283,
      "y": 1471,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "code": "4B",
      "type": "7476",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 4B, written 7476"
    },
    {
      "source": 1,
      "x": 1152,
      "y": 1606,
      "width": 153,
      "height": 159,
      "kind": "chip",
      "code": "1D",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "crystal oscillator, written X-TAL 4915,2 KHz; not a chip type, type left empty"
    }
  ]
}
