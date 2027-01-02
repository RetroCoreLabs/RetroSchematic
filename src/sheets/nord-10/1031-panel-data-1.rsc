{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 10,
    "modified": "2027-01-02T01:16:54Z"
  },
  "sheet": {
    "id": "2A31",
    "title": "PANEL DATA 1",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 38
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: 2A, 4B, 4C, 6C: eight one-shot halves drawn as eight boxes with only the position in them. The parts list has 4 pk 74123 and no other one-shot; the drawn pins (first half 1, 2, 14, 15, 4; second half 9, 10, 6, 7, 12) fit the 74123 catalogue file. Type from the parts list.\nsheet 1: 12B: four boxes with an X (NOR) marked 12B, no type. The parts list has 1 pk 7402 and no other gate type; the drawn pins (2,3>1 5,6>4 8,9>10 11,12>13) fit the 7402 catalogue file. Type from the parts list.\nsheet 1: 16B and 18B are each drawn in two places: four buffers at the left (pins 2-3, 4-5, 6-7, 10-9, enable pin 1) and two buffers in the middle of the page (pins 14-13, 12-11, enable pin 15), the two middle parts drawn as one box split in two. The type 8097 is printed in the left boxes and at the foot of the split box.\nsheet 1: 8B carries the text PANC in its box, above the type 74175.\nsheet 1: Parts list on the page: 8 stk. 1N4151, 8 15uF, 8 27K ohm, 8 1K ohm, 16 2,2K ohm, 3 4700pF; 1 pk. 7402, 2 7417, 1 7442, 1 7445, 1 7475, 1 7483, 4 74123, 2 74157, 1 74174, 4 74175, 1 74191, 2 8097, 1 8123, 1 9318; 23 pk. The 23 chips drawn match it.\nsheet 1: Plug: the circles run from 5 to 95 and the names at circles 6-55 are the card's own (T9, LS, EXAM, PLE, TP13, CSB, CARRY, LC0-LC3, CPUR, RO/7, ION, PON, UP, STEP, PL0-PL3, DDW0-DDW4, MCL, DW0-DW7, W0, W1), not the I/O bus names of nord10-io-card-backplane. So the plug is NORD10-CARD-EDGE with no connector line. No +5V circle is drawn; ground is drawn on the circles 80, 82, 84, 86, 88, 90, 92 and 94.\nsheet 1: THE U SIGN: a small U standing on a dot of a line, in a column under a drawn resistor box, with no value and no resistor box of its own. No part is written for a U sign. The lines that carry one: W1, W2, W3 (16B pins 4, 6, 10), W5, W6, W7 (18B pins 4, 6, 10), the seven RW lines under RW7 (14A pins 11, 12, 13, 1, 2, 3, 4), and the PB lines at 18C pins 5, 12, 13 and 8C pins 5, 12, 13. OPEN: whether each U sign stands for a resistor like the box above it.\nsheet 1: 2,2K: the value is printed at the box on the W0 line (R-16B-1) and at the box on the RW7 line (R-14A-1). The box on the W4 line (R-18B-1) has no value printed: type R. The parts list has 16 x 2,2K, which equals these 3 boxes plus the 13 U signs on the W and RW lines.\nsheet 1: 1K: the value is printed at the box on the PB0 line (R-18C-1, at 18C pin 4) and at the resistor from +5V to the signal 1 (R-4A-1). The box on the PB4 line (R-8C-1, at 8C pin 4) has no value printed: type R. With the six U signs on the other PB lines that makes nine places against 8 x 1K in the parts list. OPEN.\nsheet 1: Pull-up resistors: pin 1 = the upper end, pin 2 = the end on the signal line. The upper ends of the boxes R-16B-1, R-18B-1, R-14A-1, R-18C-1 and R-8C-1 are bare bars with no text: these pin 1 ends are on the open line.\nsheet 1: R-4A-1: printed 1K, standing alone in the middle of the page, from the text +5V (pin 1) down to a diamond printed 1 with level digit 1 (pin 2). It is named after the nearest chip.\nsheet 1: 4700pF: printed once, above the capacitor on the line 14A pin 9 - 12A pin 7 (C-14A-1). The same symbol hangs on the line 14A pin 7 - 12A pin 6 (C-14A-2) and on 14A pin 6 - 12A pin 3 (C-14A-3), each to a ground symbol, with no value; the parts list has 3 x 4700pF and no other part for them, so they are written 4700PF with their refs on the inferred line. Pin 1 = the line, pin 2 = ground.\nsheet 1: One-shot timing parts, drawn alike at all eight halves: a capacitor from the first drawn top pin (14 or 6) to a dot; from the dot a diode down to the second top pin (15 or 7), triangle pointing down to the bar at the pin (anode at the dot, cathode at the pin); from the dot a resistor to the right, ending in a bare bar with no text. 15uF and 27K are printed at the first half of 2A only; no diode type is printed. The parts list has 8 x 15uF, 8 x 27K ohm and 8 stk. 1N4151 and nothing else for these places, so all are written with those types; every ref except C-2A-1 and R-2A-1 is on the inferred line.\nsheet 1: Capacitor C-x-n: pin 1 = the end at the chip pin 14 or 6, pin 2 = the dot. No polarity mark is read. Resistor R-x-n (27K): pin 1 = the bare bar (open), pin 2 = the dot. Diode D-x-n: pin 1 anode = the dot, pin 2 cathode = chip pin 15 or 7.\nsheet 1: T9~: circle 6 with level digit 0 goes to 16B pin 1 and on to a diamond; 18B pin 1 carries the text T9 with level digit 0. Under both is printed (T5) with level digit 0 in brackets; the page says \"( ) follows ECO for 1033/III\".\nsheet 1: PB lines: PB0 with level digit 0 is printed above circle 81 and PB4 above circle 89. The circles 83, 85, 87 carry only 1, 2, 3 with level digit 0 and the circles 91, 93, 95 only 5, 6, 7: read as PB1-PB3 and PB5-PB7. Each of the eight lines has a diamond on a dot behind its circle.\nsheet 1: 18B at the left: the numbers at the first and the last output are blotted and read 3 or 9 both. Inputs 2, 4, 6, 10 and the outputs 5 and 7 are clear; in the 8097 catalogue file input 2 drives 3 and input 10 drives 9 (as printed clearly at 16B, drawn the same way). Pins 18B.3 and 18B.9 are on the inferred line.\nsheet 1: LS (level digit 1): circle 7 to 18C pin 9 and a diamond; 8C pin 9 carries the text LS.\nsheet 1: LE (level digit 1): circle 5 to 16C pin 1 and a diamond; 10C pin 1 carries the text LE. Pin 15 of each 74157 is drawn in a small box with a line to the text GND.\nsheet 1: 10C pin 15: the number in the small box at the GND line is blotted and reads 13 or 15. 13 is printed clearly at the D input of the fourth selector of the same chip, and 16C, drawn the same way, prints 15 there. Pin 10C.15 is on the inferred line.\nsheet 1: 16C and 10C inputs: the two numbers of a pair stand one above the other, each above its own wire (2 at the D line, 3 at the line from the register, and so on).\nsheet 1: 12C and 14C: under the four numbered buffers each box has two more stubs on each side with no number and nothing on them (the two buffers not used). No pin is written for them.\nsheet 1: RW lines: the circles stand in two columns (77, 76, 75, 72 and 70, 74, 71, 73) and the names beside them in one; each name is at the height of its circle. Top to bottom the lines reach 14A pins 10, 11, 12, 13, 1, 2, 3, 4 as written. The lines of the left column pass between the circles of the right column without ending there.\nsheet 1: RO/7 with level digit 0 is printed at circle 20 (letter R, a round letter O or digit 0, a slash, 7).\nsheet 1: 12A: pins 4 and 13 are drawn under the box, 13 in a small box, joined by a dot to the line from 14A pin 15.\nsheet 1: T13 with level digit 0 is printed clearly at 16B pin 15 and at 18B pin 15. At circle 11 (to 6B pin 15 and a diamond) the name reads T1 plus a blotted third digit, then level digit 0. It is not joined to T13: the net is named 6B_15 after its pin. OPEN: which signal circle 11 carries.\nsheet 1: The four buffer outputs in the middle each have a dot with a diamond printed PB0, PB1, PB2, PB7 (level digit 0).\nsheet 1: TP1 (level digit 1) at circle 78; (PACS) with level digit 1 is printed under it in brackets.\nsheet 1: 10A outputs: the circles stand in two columns (53, 52, 49, 48 and 46, 50, 47, 51); the lines to the right column pass between the circles of the left one.\nsheet 1: CARRY (level digit 1): 10B pin 12 to circle 14 and a diamond; 12B pin 11 carries the text CARRY. PLE (level digit 1): circle 9 to 6B pin 1 and a diamond; 12B pin 12 carries the text PLE.\nsheet 1: 10B: only pins 11, 14, 4, 5, 12 and the outputs 3, 2, 6, 7 are drawn; the four data inputs are not on the drawing.\nsheet 1: Each of the four 6B outputs has a dot with a diamond printed PB3, PB4, PB5, PB6 (level digit 0).\nsheet 1: 8A: the text GND goes to pin 10 through a dot; from the dot a line runs down to pin 1. It crosses the lines of pins 11, 7 and 4 with no dot: not joined. Pin 13 has its own line to a text GND.\nsheet 1: The line up from 12B pin 10 has a dot on the line of 8A pin 3 and ends at pin 8; it crosses the lines of pins 16, 1, 4 and 7 with no dot: not joined. The lines down from the dots on 8B pin 6 and 8B pin 14 to 12B pins 6 and 5 cross the lines of 8B pins 14, 11 and 10 with no dot: not joined.\nsheet 1: LC0, LC1, LC2 carry level digit 0; LC3 at circle 18 carries level digit 1.\nsheet 1: 4A: each of the eight numbered outputs ends in a diamond with its name; under them are two more stubs with no number and nothing on them. No pin is written for those two.\nsheet 1: CSB (level digit 1): circle 13 to one rail under each row of one-shots, with a branch up to pin 2 or 10 of every half. The C lines to pins 1 and 9 cross those branches with no dot: not joined.\nsheet 1: 6A: outputs 2, 5, 7, 10 go to circles 26-29 (PL0-PL3, level digit 0), each with a dot and a diamond; outputs 12 and 15 go to circles 21 (ION) and 22 (PON), level digit 1.\nsheet 1: The signal 1 (level digit 1) is printed at pin 1 of 18C, 8C, 14B, 8B and 6A, and at the diamond under the 1K resistor from +5V.\nsheet 1: Circles 80, 82, 84, 86, 88, 90, 92, 94 stand in a column at the right, each joined to one line down to a ground symbol; no name is printed.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nOPEN, pins not settled from the drawing (left out of every net): R-14A-1.1 R-16B-1.1 R-18B-1.1 R-18C-1.1 R-2A-1.1 R-2A-2.1 R-4B-1.1 R-4B-2.1 R-4C-1.1 R-4C-2.1 R-6C-1.1 R-6C-2.1 R-8C-1.1"
  },
  "parts": [
    {
      "ref": "10B",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "7475",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "7442",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "7445",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "7483",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "8123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "7417",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "7417",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "9318",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "C-14A-1",
      "type": "C",
      "confidence": "read",
      "value": "4700PF",
      "page": "1"
    },
    {
      "ref": "C-14A-2",
      "type": "C",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "4700PF",
      "page": "1"
    },
    {
      "ref": "C-14A-3",
      "type": "C",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "4700PF",
      "page": "1"
    },
    {
      "ref": "C-2A-1",
      "type": "C",
      "confidence": "read",
      "value": "15UF",
      "page": "1"
    },
    {
      "ref": "C-2A-2",
      "type": "C",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "15UF",
      "page": "1"
    },
    {
      "ref": "C-4B-1",
      "type": "C",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "15UF",
      "page": "1"
    },
    {
      "ref": "C-4B-2",
      "type": "C",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "15UF",
      "page": "1"
    },
    {
      "ref": "C-4C-1",
      "type": "C",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "15UF",
      "page": "1"
    },
    {
      "ref": "C-4C-2",
      "type": "C",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "15UF",
      "page": "1"
    },
    {
      "ref": "C-6C-1",
      "type": "C",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "15UF",
      "page": "1"
    },
    {
      "ref": "C-6C-2",
      "type": "C",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "15UF",
      "page": "1"
    },
    {
      "ref": "D-2A-1",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "D-2A-2",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "D-4B-1",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "D-4B-2",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "D-4C-1",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "D-4C-2",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "D-6C-1",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "D-6C-2",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "R-14A-1",
      "type": "R",
      "confidence": "read",
      "value": "2.2KOHM",
      "page": "1"
    },
    {
      "ref": "R-16B-1",
      "type": "R",
      "confidence": "read",
      "value": "2.2KOHM",
      "page": "1"
    },
    {
      "ref": "R-18B-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18C-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-2A-1",
      "type": "R",
      "confidence": "read",
      "value": "27KOHM",
      "page": "1"
    },
    {
      "ref": "R-2A-2",
      "type": "R",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "27KOHM",
      "page": "1"
    },
    {
      "ref": "R-4A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-4B-1",
      "type": "R",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "27KOHM",
      "page": "1"
    },
    {
      "ref": "R-4B-2",
      "type": "R",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "27KOHM",
      "page": "1"
    },
    {
      "ref": "R-4C-1",
      "type": "R",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "27KOHM",
      "page": "1"
    },
    {
      "ref": "R-4C-2",
      "type": "R",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "27KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-1",
      "type": "R",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "27KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-2",
      "type": "R",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "value": "27KOHM",
      "page": "1"
    },
    {
      "ref": "R-8C-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "16B/3",
      "part": "16B",
      "kind": "buffer",
      "inputs": [
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "16B/5",
      "part": "16B",
      "kind": "buffer",
      "inputs": [
        4
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "16B/7",
      "part": "16B",
      "kind": "buffer",
      "inputs": [
        6
      ],
      "output": 7,
      "confidence": "read"
    },
    {
      "id": "16B/9",
      "part": "16B",
      "kind": "buffer",
      "inputs": [
        10
      ],
      "output": 9,
      "confidence": "read"
    },
    {
      "id": "16B/13",
      "part": "16B",
      "kind": "buffer",
      "inputs": [
        14
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "16B/11",
      "part": "16B",
      "kind": "buffer",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "18B/3",
      "part": "18B",
      "kind": "buffer",
      "inputs": [
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "18B/5",
      "part": "18B",
      "kind": "buffer",
      "inputs": [
        4
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "18B/7",
      "part": "18B",
      "kind": "buffer",
      "inputs": [
        6
      ],
      "output": 7,
      "confidence": "read"
    },
    {
      "id": "18B/9",
      "part": "18B",
      "kind": "buffer",
      "inputs": [
        10
      ],
      "output": 9,
      "confidence": "read"
    },
    {
      "id": "18B/11",
      "part": "18B",
      "kind": "buffer",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "18B/13",
      "part": "18B",
      "kind": "buffer",
      "inputs": [
        14
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "12C/12",
      "part": "12C",
      "kind": "buffer",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "12C/6",
      "part": "12C",
      "kind": "buffer",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12C/8",
      "part": "12C",
      "kind": "buffer",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12C/10",
      "part": "12C",
      "kind": "buffer",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "14C/2",
      "part": "14C",
      "kind": "buffer",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "14C/4",
      "part": "14C",
      "kind": "buffer",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "14C/8",
      "part": "14C",
      "kind": "buffer",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14C/10",
      "part": "14C",
      "kind": "buffer",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "12B/13",
      "part": "12B",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "12B/1",
      "part": "12B",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "12B/4",
      "part": "12B",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "12B/10",
      "part": "12B",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "W0",
      "active": "low",
      "printed": "W0~",
      "pins": [
        {
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "16B.2",
          "confidence": "read"
        },
        {
          "at": "R-16B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "W1",
      "active": "low",
      "printed": "W1~",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "16B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "W2",
      "active": "low",
      "printed": "W2~",
      "pins": [
        {
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "16B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "W3",
      "active": "low",
      "printed": "W3~",
      "pins": [
        {
          "at": "P.57",
          "confidence": "read"
        },
        {
          "at": "16B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "W4",
      "active": "low",
      "printed": "W4~",
      "pins": [
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "18B.2",
          "confidence": "read"
        },
        {
          "at": "R-18B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "W5",
      "active": "low",
      "printed": "W5~",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "18B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "W6",
      "active": "low",
      "printed": "W6~",
      "pins": [
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "18B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "W7",
      "active": "low",
      "printed": "W7~",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "18B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T9",
      "active": "low",
      "printed": "T9~",
      "pins": [
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        },
        {
          "at": "18B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PB0",
      "active": "low",
      "printed": "PB0~",
      "pins": [
        {
          "at": "16B.3",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "R-18C-1.2",
          "confidence": "read"
        },
        {
          "at": "18C.4",
          "confidence": "read"
        },
        {
          "at": "16B.13",
          "confidence": "read"
        },
        {
          "at": "14B.4",
          "confidence": "read"
        },
        {
          "at": "6A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PB1",
      "active": "low",
      "printed": "PB1~",
      "pins": [
        {
          "at": "16B.5",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "18C.5",
          "confidence": "read"
        },
        {
          "at": "16B.11",
          "confidence": "read"
        },
        {
          "at": "14B.5",
          "confidence": "read"
        },
        {
          "at": "6A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PB2",
      "active": "low",
      "printed": "PB2~",
      "pins": [
        {
          "at": "16B.7",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "18C.12",
          "confidence": "read"
        },
        {
          "at": "18B.11",
          "confidence": "read"
        },
        {
          "at": "14B.12",
          "confidence": "read"
        },
        {
          "at": "6A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PB3",
      "active": "low",
      "printed": "PB3~",
      "pins": [
        {
          "at": "16B.9",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "18C.13",
          "confidence": "read"
        },
        {
          "at": "6B.4",
          "confidence": "read"
        },
        {
          "at": "8B.4",
          "confidence": "read"
        },
        {
          "at": "6A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PB4",
      "active": "low",
      "printed": "PB4~",
      "pins": [
        {
          "at": "18B.3",
          "confidence": "inferred"
        },
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "R-8C-1.2",
          "confidence": "read"
        },
        {
          "at": "8C.4",
          "confidence": "read"
        },
        {
          "at": "6B.7",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        },
        {
          "at": "6A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PB5",
      "active": "low",
      "printed": "PB5~",
      "pins": [
        {
          "at": "18B.5",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "8C.5",
          "confidence": "read"
        },
        {
          "at": "6B.12",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        },
        {
          "at": "6A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PB6",
      "active": "low",
      "printed": "PB6~",
      "pins": [
        {
          "at": "18B.7",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "8C.12",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "8B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PB7",
      "active": "low",
      "printed": "PB7~",
      "pins": [
        {
          "at": "18B.9",
          "confidence": "inferred"
        },
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "18B.13",
          "confidence": "read"
        },
        {
          "at": "14B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "R-4A-1.2",
          "confidence": "read"
        },
        {
          "at": "18C.1",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        },
        {
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "6A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-4A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LS",
      "active": "high",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "18C.9",
          "confidence": "read"
        },
        {
          "at": "8C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_2",
      "active": "none",
      "pins": [
        {
          "at": "18C.2",
          "confidence": "read"
        },
        {
          "at": "16C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_7",
      "active": "none",
      "pins": [
        {
          "at": "18C.7",
          "confidence": "read"
        },
        {
          "at": "16C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_10",
      "active": "none",
      "pins": [
        {
          "at": "18C.10",
          "confidence": "read"
        },
        {
          "at": "16C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_15",
      "active": "none",
      "pins": [
        {
          "at": "18C.15",
          "confidence": "read"
        },
        {
          "at": "16C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_2",
      "active": "none",
      "pins": [
        {
          "at": "8C.2",
          "confidence": "read"
        },
        {
          "at": "10C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_7",
      "active": "none",
      "pins": [
        {
          "at": "8C.7",
          "confidence": "read"
        },
        {
          "at": "10C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_10",
      "active": "none",
      "pins": [
        {
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "10C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_15",
      "active": "none",
      "pins": [
        {
          "at": "8C.15",
          "confidence": "read"
        },
        {
          "at": "10C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D0",
      "active": "low",
      "printed": "D0~",
      "pins": [
        {
          "at": "16C.2",
          "confidence": "read"
        },
        {
          "at": "2A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D1",
      "active": "low",
      "printed": "D1~",
      "pins": [
        {
          "at": "16C.5",
          "confidence": "read"
        },
        {
          "at": "2A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D2",
      "active": "low",
      "printed": "D2~",
      "pins": [
        {
          "at": "16C.11",
          "confidence": "read"
        },
        {
          "at": "4B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D3",
      "active": "low",
      "printed": "D3~",
      "pins": [
        {
          "at": "16C.14",
          "confidence": "read"
        },
        {
          "at": "4B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D4",
      "active": "low",
      "printed": "D4~",
      "pins": [
        {
          "at": "10C.2",
          "confidence": "read"
        },
        {
          "at": "4C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D5",
      "active": "low",
      "printed": "D5~",
      "pins": [
        {
          "at": "10C.5",
          "confidence": "read"
        },
        {
          "at": "4C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D6",
      "active": "low",
      "printed": "D6~",
      "pins": [
        {
          "at": "10C.11",
          "confidence": "read"
        },
        {
          "at": "6C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D7",
      "active": "low",
      "printed": "D7~",
      "pins": [
        {
          "at": "10C.14",
          "confidence": "read"
        },
        {
          "at": "6C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "16C.15",
          "confidence": "read"
        },
        {
          "at": "10C.15",
          "confidence": "inferred"
        },
        {
          "at": "14A.5",
          "confidence": "read"
        },
        {
          "at": "C-14A-1.2",
          "confidence": "read"
        },
        {
          "at": "C-14A-2.2",
          "confidence": "read"
        },
        {
          "at": "C-14A-3.2",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "read"
        },
        {
          "at": "8A.10",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LE",
      "active": "high",
      "pins": [
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "10C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_4",
      "active": "none",
      "pins": [
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "12C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_7",
      "active": "none",
      "pins": [
        {
          "at": "16C.7",
          "confidence": "read"
        },
        {
          "at": "12C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_9",
      "active": "none",
      "pins": [
        {
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "12C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_12",
      "active": "none",
      "pins": [
        {
          "at": "16C.12",
          "confidence": "read"
        },
        {
          "at": "12C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_4",
      "active": "none",
      "pins": [
        {
          "at": "10C.4",
          "confidence": "read"
        },
        {
          "at": "14C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_7",
      "active": "none",
      "pins": [
        {
          "at": "10C.7",
          "confidence": "read"
        },
        {
          "at": "14C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_9",
      "active": "none",
      "pins": [
        {
          "at": "10C.9",
          "confidence": "read"
        },
        {
          "at": "14C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_12",
      "active": "none",
      "pins": [
        {
          "at": "10C.12",
          "confidence": "read"
        },
        {
          "at": "14C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL0",
      "active": "low",
      "printed": "WL0~",
      "pins": [
        {
          "at": "12C.12",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL1",
      "active": "low",
      "printed": "WL1~",
      "pins": [
        {
          "at": "12C.6",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL2",
      "active": "low",
      "printed": "WL2~",
      "pins": [
        {
          "at": "12C.8",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL3",
      "active": "low",
      "printed": "WL3~",
      "pins": [
        {
          "at": "12C.10",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL4",
      "active": "low",
      "printed": "WL4~",
      "pins": [
        {
          "at": "14C.2",
          "confidence": "read"
        },
        {
          "at": "P.66",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL5",
      "active": "low",
      "printed": "WL5~",
      "pins": [
        {
          "at": "14C.4",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL6",
      "active": "low",
      "printed": "WL6~",
      "pins": [
        {
          "at": "14C.8",
          "confidence": "read"
        },
        {
          "at": "P.68",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL7",
      "active": "low",
      "printed": "WL7~",
      "pins": [
        {
          "at": "14C.10",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RW7",
      "active": "low",
      "printed": "RW7~",
      "pins": [
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "14A.10",
          "confidence": "read"
        },
        {
          "at": "R-14A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RW0",
      "active": "low",
      "printed": "RW0~",
      "pins": [
        {
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "14A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RW6",
      "active": "low",
      "printed": "RW6~",
      "pins": [
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "14A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RW4",
      "active": "low",
      "printed": "RW4~",
      "pins": [
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "14A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RW5",
      "active": "low",
      "printed": "RW5~",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "14A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RW1",
      "active": "low",
      "printed": "RW1~",
      "pins": [
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "14A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RW2",
      "active": "low",
      "printed": "RW2~",
      "pins": [
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "14A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RW3",
      "active": "low",
      "printed": "RW3~",
      "pins": [
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "14A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_9",
      "active": "none",
      "pins": [
        {
          "at": "14A.9",
          "confidence": "read"
        },
        {
          "at": "C-14A-1.1",
          "confidence": "read"
        },
        {
          "at": "12A.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_7",
      "active": "none",
      "pins": [
        {
          "at": "14A.7",
          "confidence": "read"
        },
        {
          "at": "C-14A-2.1",
          "confidence": "read"
        },
        {
          "at": "12A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_6",
      "active": "none",
      "pins": [
        {
          "at": "14A.6",
          "confidence": "read"
        },
        {
          "at": "C-14A-3.1",
          "confidence": "read"
        },
        {
          "at": "12A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RO/7",
      "active": "low",
      "printed": "RO/7~",
      "pins": [
        {
          "at": "14A.14",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_15",
      "active": "none",
      "pins": [
        {
          "at": "14A.15",
          "confidence": "read"
        },
        {
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_9",
      "active": "none",
      "pins": [
        {
          "at": "12A.9",
          "confidence": "read"
        },
        {
          "at": "16B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_10",
      "active": "none",
      "pins": [
        {
          "at": "12A.10",
          "confidence": "read"
        },
        {
          "at": "16B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_15",
      "active": "none",
      "pins": [
        {
          "at": "12A.15",
          "confidence": "read"
        },
        {
          "at": "18B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EXAM",
      "active": "low",
      "printed": "EXAM~",
      "pins": [
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "18B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T13",
      "active": "low",
      "printed": "T13~",
      "pins": [
        {
          "at": "16B.15",
          "confidence": "read"
        },
        {
          "at": "18B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_15",
      "active": "none",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "6B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TP1",
      "active": "high",
      "pins": [
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "14B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14B_3",
      "active": "none",
      "pins": [
        {
          "at": "14B.3",
          "confidence": "read"
        },
        {
          "at": "10A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14B_6",
      "active": "none",
      "pins": [
        {
          "at": "14B.6",
          "confidence": "read"
        },
        {
          "at": "10A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14B_11",
      "active": "none",
      "pins": [
        {
          "at": "14B.11",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPUR",
      "active": "low",
      "printed": "CPUR~",
      "pins": [
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "10A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW7",
      "active": "low",
      "printed": "DW7~",
      "pins": [
        {
          "at": "10A.1",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW0",
      "active": "low",
      "printed": "DW0~",
      "pins": [
        {
          "at": "10A.2",
          "confidence": "read"
        },
        {
          "at": "P.46",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW6",
      "active": "low",
      "printed": "DW6~",
      "pins": [
        {
          "at": "10A.3",
          "confidence": "read"
        },
        {
          "at": "P.52",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW4",
      "active": "low",
      "printed": "DW4~",
      "pins": [
        {
          "at": "10A.4",
          "confidence": "read"
        },
        {
          "at": "P.50",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW5",
      "active": "low",
      "printed": "DW5~",
      "pins": [
        {
          "at": "10A.5",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW1",
      "active": "low",
      "printed": "DW1~",
      "pins": [
        {
          "at": "10A.6",
          "confidence": "read"
        },
        {
          "at": "P.47",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW2",
      "active": "low",
      "printed": "DW2~",
      "pins": [
        {
          "at": "10A.7",
          "confidence": "read"
        },
        {
          "at": "P.48",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW3",
      "active": "low",
      "printed": "DW3~",
      "pins": [
        {
          "at": "10A.9",
          "confidence": "read"
        },
        {
          "at": "P.51",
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
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "10B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STEP",
      "active": "high",
      "pins": [
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "10B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UP",
      "active": "high",
      "pins": [
        {
          "at": "P.23",
          "confidence": "read"
        },
        {
          "at": "10B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CARRY",
      "active": "high",
      "pins": [
        {
          "at": "10B.12",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "12B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PLE",
      "active": "high",
      "pins": [
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_13",
      "active": "none",
      "pins": [
        {
          "at": "12B.13",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        },
        {
          "at": "12B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_1",
      "active": "none",
      "pins": [
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "10B.4",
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
          "at": "6B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_2",
      "active": "none",
      "pins": [
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "6B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_6",
      "active": "none",
      "pins": [
        {
          "at": "10B.6",
          "confidence": "read"
        },
        {
          "at": "6B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_7",
      "active": "none",
      "pins": [
        {
          "at": "10B.7",
          "confidence": "read"
        },
        {
          "at": "6B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PL0",
      "active": "low",
      "printed": "PL0~",
      "pins": [
        {
          "at": "6B.3",
          "confidence": "read"
        },
        {
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PL1",
      "active": "low",
      "printed": "PL1~",
      "pins": [
        {
          "at": "6B.6",
          "confidence": "read"
        },
        {
          "at": "6A.5",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PL2",
      "active": "low",
      "printed": "PL2~",
      "pins": [
        {
          "at": "6B.13",
          "confidence": "read"
        },
        {
          "at": "6A.7",
          "confidence": "read"
        },
        {
          "at": "P.28",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PL3",
      "active": "low",
      "printed": "PL3~",
      "pins": [
        {
          "at": "6B.10",
          "confidence": "read"
        },
        {
          "at": "6A.10",
          "confidence": "read"
        },
        {
          "at": "P.29",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TP13",
      "active": "high",
      "pins": [
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_3",
      "active": "none",
      "pins": [
        {
          "at": "8B.3",
          "confidence": "read"
        },
        {
          "at": "8A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_6",
      "active": "none",
      "pins": [
        {
          "at": "8B.6",
          "confidence": "read"
        },
        {
          "at": "8A.7",
          "confidence": "read"
        },
        {
          "at": "12B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_14",
      "active": "none",
      "pins": [
        {
          "at": "8B.14",
          "confidence": "read"
        },
        {
          "at": "8A.4",
          "confidence": "read"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_11",
      "active": "none",
      "pins": [
        {
          "at": "8B.11",
          "confidence": "read"
        },
        {
          "at": "8A.16",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_10",
      "active": "none",
      "pins": [
        {
          "at": "8B.10",
          "confidence": "read"
        },
        {
          "at": "12B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_4",
      "active": "none",
      "pins": [
        {
          "at": "12B.4",
          "confidence": "read"
        },
        {
          "at": "12B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_10",
      "active": "none",
      "pins": [
        {
          "at": "12B.10",
          "confidence": "read"
        },
        {
          "at": "8A.8",
          "confidence": "read"
        },
        {
          "at": "8A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DDW0",
      "active": "high",
      "pins": [
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "P.33",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DDW1",
      "active": "high",
      "pins": [
        {
          "at": "8A.6",
          "confidence": "read"
        },
        {
          "at": "P.34",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DDW2",
      "active": "high",
      "pins": [
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "P.35",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DDW3",
      "active": "high",
      "pins": [
        {
          "at": "8A.15",
          "confidence": "read"
        },
        {
          "at": "P.36",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DDW4",
      "active": "high",
      "pins": [
        {
          "at": "8A.14",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LC0",
      "active": "low",
      "printed": "LC0~",
      "pins": [
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "4A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LC1",
      "active": "low",
      "printed": "LC1~",
      "pins": [
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "4A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LC2",
      "active": "low",
      "printed": "LC2~",
      "pins": [
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "4A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LC3",
      "active": "high",
      "pins": [
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C7",
      "active": "low",
      "printed": "C7~",
      "pins": [
        {
          "at": "4A.1",
          "confidence": "read"
        },
        {
          "at": "6C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C6",
      "active": "low",
      "printed": "C6~",
      "pins": [
        {
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C5",
      "active": "low",
      "printed": "C5~",
      "pins": [
        {
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "4C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C4",
      "active": "low",
      "printed": "C4~",
      "pins": [
        {
          "at": "4A.4",
          "confidence": "read"
        },
        {
          "at": "4C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C3",
      "active": "low",
      "printed": "C3~",
      "pins": [
        {
          "at": "4A.5",
          "confidence": "read"
        },
        {
          "at": "4B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C2",
      "active": "low",
      "printed": "C2~",
      "pins": [
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C1",
      "active": "low",
      "printed": "C1~",
      "pins": [
        {
          "at": "4A.7",
          "confidence": "read"
        },
        {
          "at": "2A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C0",
      "active": "low",
      "printed": "C0~",
      "pins": [
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CSB",
      "active": "high",
      "pins": [
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "2A.2",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "read"
        },
        {
          "at": "4B.2",
          "confidence": "read"
        },
        {
          "at": "4B.10",
          "confidence": "read"
        },
        {
          "at": "4C.2",
          "confidence": "read"
        },
        {
          "at": "4C.10",
          "confidence": "read"
        },
        {
          "at": "6C.2",
          "confidence": "read"
        },
        {
          "at": "6C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_14",
      "active": "none",
      "pins": [
        {
          "at": "2A.14",
          "confidence": "read"
        },
        {
          "at": "C-2A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-2A-1_2",
      "active": "none",
      "pins": [
        {
          "at": "C-2A-1.2",
          "confidence": "read"
        },
        {
          "at": "D-2A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-2A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_15",
      "active": "none",
      "pins": [
        {
          "at": "2A.15",
          "confidence": "read"
        },
        {
          "at": "D-2A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_6",
      "active": "none",
      "pins": [
        {
          "at": "2A.6",
          "confidence": "read"
        },
        {
          "at": "C-2A-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-2A-2_2",
      "active": "none",
      "pins": [
        {
          "at": "C-2A-2.2",
          "confidence": "read"
        },
        {
          "at": "D-2A-2.1",
          "confidence": "read"
        },
        {
          "at": "R-2A-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_7",
      "active": "none",
      "pins": [
        {
          "at": "2A.7",
          "confidence": "read"
        },
        {
          "at": "D-2A-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_14",
      "active": "none",
      "pins": [
        {
          "at": "4B.14",
          "confidence": "read"
        },
        {
          "at": "C-4B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-4B-1_2",
      "active": "none",
      "pins": [
        {
          "at": "C-4B-1.2",
          "confidence": "read"
        },
        {
          "at": "D-4B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-4B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_15",
      "active": "none",
      "pins": [
        {
          "at": "4B.15",
          "confidence": "read"
        },
        {
          "at": "D-4B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_6",
      "active": "none",
      "pins": [
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "C-4B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-4B-2_2",
      "active": "none",
      "pins": [
        {
          "at": "C-4B-2.2",
          "confidence": "read"
        },
        {
          "at": "D-4B-2.1",
          "confidence": "read"
        },
        {
          "at": "R-4B-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_7",
      "active": "none",
      "pins": [
        {
          "at": "4B.7",
          "confidence": "read"
        },
        {
          "at": "D-4B-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_14",
      "active": "none",
      "pins": [
        {
          "at": "4C.14",
          "confidence": "read"
        },
        {
          "at": "C-4C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-4C-1_2",
      "active": "none",
      "pins": [
        {
          "at": "C-4C-1.2",
          "confidence": "read"
        },
        {
          "at": "D-4C-1.1",
          "confidence": "read"
        },
        {
          "at": "R-4C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_15",
      "active": "none",
      "pins": [
        {
          "at": "4C.15",
          "confidence": "read"
        },
        {
          "at": "D-4C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_6",
      "active": "none",
      "pins": [
        {
          "at": "4C.6",
          "confidence": "read"
        },
        {
          "at": "C-4C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-4C-2_2",
      "active": "none",
      "pins": [
        {
          "at": "C-4C-2.2",
          "confidence": "read"
        },
        {
          "at": "D-4C-2.1",
          "confidence": "read"
        },
        {
          "at": "R-4C-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_7",
      "active": "none",
      "pins": [
        {
          "at": "4C.7",
          "confidence": "read"
        },
        {
          "at": "D-4C-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_14",
      "active": "none",
      "pins": [
        {
          "at": "6C.14",
          "confidence": "read"
        },
        {
          "at": "C-6C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-6C-1_2",
      "active": "none",
      "pins": [
        {
          "at": "C-6C-1.2",
          "confidence": "read"
        },
        {
          "at": "D-6C-1.1",
          "confidence": "read"
        },
        {
          "at": "R-6C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_15",
      "active": "none",
      "pins": [
        {
          "at": "6C.15",
          "confidence": "read"
        },
        {
          "at": "D-6C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_6",
      "active": "none",
      "pins": [
        {
          "at": "6C.6",
          "confidence": "read"
        },
        {
          "at": "C-6C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-6C-2_2",
      "active": "none",
      "pins": [
        {
          "at": "C-6C-2.2",
          "confidence": "read"
        },
        {
          "at": "D-6C-2.1",
          "confidence": "read"
        },
        {
          "at": "R-6C-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_7",
      "active": "none",
      "pins": [
        {
          "at": "6C.7",
          "confidence": "read"
        },
        {
          "at": "D-6C-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PLS",
      "active": "high",
      "pins": [
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "6A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ION",
      "active": "high",
      "pins": [
        {
          "at": "6A.12",
          "confidence": "read"
        },
        {
          "at": "P.21",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PON",
      "active": "high",
      "pins": [
        {
          "at": "6A.15",
          "confidence": "read"
        },
        {
          "at": "P.22",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1031",
    "partNumber": "322030",
    "title": "Panel Data 1",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Front panel data 1.",
    "printVersion": "IV",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "III",
        "eco": "1"
      },
      {
        "print": "IV",
        "eco": "0"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 117
      },
      "layers": 2
    },
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322030.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322030.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322030.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322030.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322030.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322030.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322030.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322030.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322030.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322030.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322030.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322030.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1031-panel-data-1-files/sources/2A31-p38.png",
      "title": "2A31 PANEL DATA 1 (book page 38)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 38,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "PANEL DATA 1",
      "source": 1,
      "sheetNumber": "2A31"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 467,
      "y": 1936,
      "width": 95,
      "height": 362,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0.796
    },
    {
      "source": 1,
      "x": 795,
      "y": 1370,
      "width": 95,
      "height": 362,
      "kind": "chip",
      "ref": "12A",
      "by": "tool",
      "score": 0.744
    },
    {
      "source": 1,
      "x": 1069,
      "y": 1917,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0.685
    },
    {
      "source": 1,
      "x": 2286,
      "y": 1095,
      "width": 94,
      "height": 331,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.898
    },
    {
      "source": 1,
      "x": 790,
      "y": 274,
      "width": 95,
      "height": 364,
      "kind": "chip",
      "ref": "18C",
      "by": "tool",
      "score": 0.773
    },
    {
      "source": 1,
      "x": 1304,
      "y": 1367,
      "width": 95,
      "height": 362,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0.486
    },
    {
      "source": 1,
      "x": 2288,
      "y": 1626,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "ref": "6A",
      "by": "tool",
      "score": 0.942
    },
    {
      "source": 1,
      "x": 1061,
      "y": 272,
      "width": 94,
      "height": 364,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.618
    },
    {
      "source": 1,
      "x": 793,
      "y": 809,
      "width": 94,
      "height": 362,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0.639
    },
    {
      "source": 1,
      "x": 1063,
      "y": 807,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "ref": "10C",
      "by": "tool",
      "score": 0.89
    },
    {
      "source": 1,
      "x": 1573,
      "y": 1365,
      "width": 94,
      "height": 333,
      "kind": "chip",
      "ref": "10A",
      "by": "tool",
      "score": 0.898
    },
    {
      "source": 1,
      "x": 460,
      "y": 841,
      "width": 64,
      "height": 244,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0.822
    },
    {
      "source": 1,
      "x": 1066,
      "y": 1399,
      "width": 65,
      "height": 241,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0.525
    },
    {
      "source": 1,
      "x": 1576,
      "y": 1882,
      "width": 94,
      "height": 276,
      "kind": "chip",
      "ref": "8A",
      "by": "tool",
      "score": 0.833
    },
    {
      "source": 1,
      "x": 799,
      "y": 1933,
      "width": 95,
      "height": 364,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.854
    },
    {
      "source": 1,
      "x": 1300,
      "y": 287,
      "width": 64,
      "height": 365,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0.675
    },
    {
      "source": 1,
      "x": 1985,
      "y": 327,
      "width": 94,
      "height": 186,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.315
    },
    {
      "source": 1,
      "x": 2282,
      "y": 325,
      "width": 92,
      "height": 182,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1301,
      "y": 821,
      "width": 65,
      "height": 362,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0.656
    },
    {
      "source": 1,
      "x": 457,
      "y": 307,
      "width": 65,
      "height": 245,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0.911
    },
    {
      "source": 1,
      "x": 379,
      "y": 2325,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "ref": "12B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.363
    },
    {
      "source": 1,
      "x": 259,
      "y": 2311,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "12B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.523
    },
    {
      "source": 1,
      "x": 1429,
      "y": 2301,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "12B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.626
    },
    {
      "source": 1,
      "x": 1309,
      "y": 2317,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "12B",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.631
    },
    {
      "source": 1,
      "x": 2579,
      "y": 323,
      "width": 95,
      "height": 186,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2878,
      "y": 322,
      "width": 96,
      "height": 186,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1986,
      "y": 683,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2283,
      "y": 680,
      "width": 92,
      "height": 181,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2580,
      "y": 679,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2883,
      "y": 677,
      "width": 92,
      "height": 185,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 462,
      "y": 1402,
      "width": 96,
      "height": 273,
      "kind": "chip",
      "ref": "14A",
      "by": "tool",
      "score": 0.83
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 38,
        "sheetNumber": "2A31",
        "revision": "1031/IV",
        "title": "PANEL DATA 1",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "NORD-10 Operator's Panel Hardware Description (PDF kept outside the repository)",
        "pdfPage": 26,
        "sheetNumber": "2A31",
        "revision": "PANEL DATA 1 1031/IV",
        "confidence": "proven",
        "note": "a copy of the drawing in another document"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322030-1.jpg",
        "catalogueFile": "322030/322030-Component Side - PCB Version III.jpg",
        "side": "component",
        "version": "III",
        "caption": "Component side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322030-2.jpg",
        "catalogueFile": "322030/322030-Solder Side - PCB Version III.jpg",
        "side": "solder",
        "version": "III",
        "caption": "Solder side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322030-3.jpg",
        "catalogueFile": "322030/322030-Component Side - PCB Version IV.jpg",
        "side": "component",
        "version": "IV",
        "caption": "Component side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322030-4.jpg",
        "catalogueFile": "322030/322030-Solder Side - PCB Version IV.jpg",
        "side": "solder",
        "version": "IV",
        "caption": "Solder side, PCB version IV"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322030.html",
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
        "text": "Device address, IOX registers, interrupt level, ident and DMA: unknown from the sources read.",
        "source": "NORD-10 drawings book research, section 8 'Everything else'",
        "confidence": "unknown"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 467,
      "y": 1936,
      "width": 95,
      "height": 362,
      "kind": "chip",
      "code": "10B",
      "type": "74191",
      "readBy": "a person, 2026-12-24",
      "score": 0.796,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74191",
      "found": {
        "x": 470,
        "y": 1892,
        "width": 89,
        "height": 453
      }
    },
    {
      "source": 1,
      "x": 795,
      "y": 1370,
      "width": 95,
      "height": 362,
      "kind": "chip",
      "code": "12A",
      "type": "7475",
      "readBy": "a person, 2026-12-24",
      "score": 0.744,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7475",
      "found": {
        "x": 791,
        "y": 1380,
        "width": 108,
        "height": 332
      }
    },
    {
      "source": 1,
      "x": 1069,
      "y": 1917,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "code": "8B",
      "type": "74175",
      "score": 0.685,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74175; the parts list has 4 pk 74175: 18C, 8C, 14B, 8B; also marked PANC",
      "found": {
        "x": 1077,
        "y": 1900,
        "width": 90,
        "height": 380
      }
    },
    {
      "source": 1,
      "x": 2286,
      "y": 1095,
      "width": 94,
      "height": 331,
      "kind": "chip",
      "code": "4A",
      "type": "7442",
      "score": 0.898,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7442",
      "found": {
        "x": 2294,
        "y": 1045,
        "width": 80,
        "height": 426
      }
    },
    {
      "source": 1,
      "x": 790,
      "y": 274,
      "width": 95,
      "height": 364,
      "kind": "chip",
      "code": "18C",
      "type": "74175",
      "score": 0.773,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74175; the parts list has 4 pk 74175: 18C, 8C, 14B, 8B",
      "found": {
        "x": 794,
        "y": 277,
        "width": 88,
        "height": 385
      }
    },
    {
      "source": 1,
      "x": 1304,
      "y": 1367,
      "width": 95,
      "height": 362,
      "kind": "chip",
      "code": "14B",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.486,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74175; the parts list has 4 pk 74175: 18C, 8C, 14B, 8B",
      "found": {
        "x": 1298,
        "y": 1381,
        "width": 111,
        "height": 290
      }
    },
    {
      "source": 1,
      "x": 462,
      "y": 1402,
      "width": 96,
      "height": 273,
      "kind": "chip",
      "code": "14A",
      "score": 0.83,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 9318; no catalogue file for 9318, type left empty",
      "found": {
        "x": 468,
        "y": 1349,
        "width": 84,
        "height": 377
      }
    },
    {
      "source": 1,
      "x": 2288,
      "y": 1626,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "code": "6A",
      "type": "74174",
      "score": 0.942,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74174",
      "found": {
        "x": 2293,
        "y": 1626,
        "width": 81,
        "height": 384
      }
    },
    {
      "source": 1,
      "x": 1061,
      "y": 272,
      "width": 94,
      "height": 364,
      "kind": "chip",
      "code": "16C",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.618,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74157",
      "found": {
        "x": 1061,
        "y": 279,
        "width": 98,
        "height": 309
      }
    },
    {
      "source": 1,
      "x": 793,
      "y": 809,
      "width": 94,
      "height": 362,
      "kind": "chip",
      "code": "8C",
      "type": "74175",
      "score": 0.639,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74175; the parts list has 4 pk 74175: 18C, 8C, 14B, 8B",
      "found": {
        "x": 797,
        "y": 844,
        "width": 90,
        "height": 317
      }
    },
    {
      "source": 1,
      "x": 1063,
      "y": 807,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "code": "10C",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.89,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74157",
      "found": {
        "x": 1068,
        "y": 818,
        "width": 77,
        "height": 368
      }
    },
    {
      "source": 1,
      "x": 1573,
      "y": 1365,
      "width": 94,
      "height": 333,
      "kind": "chip",
      "code": "10A",
      "type": "7445",
      "score": 0.898,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7445",
      "found": {
        "x": 1584,
        "y": 1341,
        "width": 76,
        "height": 370
      }
    },
    {
      "source": 1,
      "x": 2122,
      "y": 307,
      "width": 129,
      "height": 206,
      "kind": "chip",
      "score": 0.412,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the wires and signal names between two one-shot halves found as a chip"
    },
    {
      "source": 1,
      "x": 460,
      "y": 841,
      "width": 64,
      "height": 244,
      "kind": "chip",
      "code": "18B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.822,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of the buffer package 18B, written 8097; the parts list has 2 pk 8097: 16B, 18B",
      "found": {
        "x": 458,
        "y": 782,
        "width": 72,
        "height": 368
      }
    },
    {
      "source": 1,
      "x": 1576,
      "y": 1882,
      "width": 94,
      "height": 276,
      "kind": "chip",
      "code": "8A",
      "type": "7483",
      "readBy": "a person, 2026-12-24",
      "score": 0.833,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7483",
      "found": {
        "x": 1580,
        "y": 1864,
        "width": 77,
        "height": 340
      }
    },
    {
      "source": 1,
      "x": 2116,
      "y": 671,
      "width": 140,
      "height": 181,
      "kind": "chip",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the wires and signal names between two one-shot halves found as a chip"
    },
    {
      "source": 1,
      "x": 2420,
      "y": 670,
      "width": 132,
      "height": 185,
      "kind": "chip",
      "score": 0.434,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the wires and signal names between two one-shot halves found as a chip"
    },
    {
      "source": 1,
      "x": 799,
      "y": 1933,
      "width": 95,
      "height": 364,
      "kind": "chip",
      "code": "6B",
      "type": "8123",
      "readBy": "a person, 2026-12-24",
      "score": 0.854,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8123",
      "found": {
        "x": 804,
        "y": 1982,
        "width": 83,
        "height": 290
      }
    },
    {
      "source": 1,
      "x": 1300,
      "y": 287,
      "width": 64,
      "height": 365,
      "kind": "chip",
      "code": "12C",
      "type": "7417",
      "readBy": "a person, 2026-12-24",
      "score": 0.675,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four open-collector buffers drawn as one box, written 7417; the parts list has 2 pk 7417: 12C, 14C; four of the six buffers are used",
      "found": {
        "x": 1301,
        "y": 284,
        "width": 66,
        "height": 339
      }
    },
    {
      "source": 1,
      "x": 2722,
      "y": 677,
      "width": 120,
      "height": 170,
      "kind": "chip",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the wires and signal names between two one-shot halves found as a chip"
    },
    {
      "source": 1,
      "x": 1985,
      "y": 327,
      "width": 94,
      "height": 186,
      "kind": "chip",
      "code": "2A",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.315,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the one-shot 2A; no type in the box; the parts list has 4 pk 74123: 2A, 4B, 4C, 6C",
      "found": {
        "x": 1994,
        "y": 291,
        "width": 78,
        "height": 255
      }
    },
    {
      "source": 1,
      "x": 1301,
      "y": 821,
      "width": 65,
      "height": 362,
      "kind": "chip",
      "code": "14C",
      "type": "7417",
      "readBy": "a person, 2026-12-24",
      "score": 0.656,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four open-collector buffers drawn as one box, written 7417; the parts list has 2 pk 7417: 12C, 14C; four of the six buffers are used",
      "found": {
        "x": 1303,
        "y": 838,
        "width": 61,
        "height": 320
      }
    },
    {
      "source": 1,
      "x": 457,
      "y": 307,
      "width": 65,
      "height": 245,
      "kind": "chip",
      "code": "16B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.911,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of the buffer package 16B, written 8097 on the large part; the parts list has 2 pk 8097: 16B, 18B",
      "found": {
        "x": 458,
        "y": 291,
        "width": 64,
        "height": 295
      }
    },
    {
      "source": 1,
      "x": 1066,
      "y": 1399,
      "width": 65,
      "height": 241,
      "kind": "chip",
      "code": "18B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.525,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of the buffer package 18B, written 8097; the parts list has 2 pk 8097: 16B, 18B",
      "found": {
        "x": 1069,
        "y": 1410,
        "width": 59,
        "height": 145
      }
    },
    {
      "source": 1,
      "x": 1932,
      "y": 649,
      "width": 58,
      "height": 73,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the pin number 14 and a wire corner beside 4C found as a gate"
    },
    {
      "source": 1,
      "x": 379,
      "y": 2325,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "12B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.363,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 1 pk 7402",
      "found": {
        "x": 362,
        "y": 2323,
        "width": 48,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 259,
      "y": 2311,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "12B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.523,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 1 pk 7402",
      "found": {
        "x": 262,
        "y": 2312,
        "width": 31,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1429,
      "y": 2301,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "12B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.626,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 1 pk 7402",
      "found": {
        "x": 1432,
        "y": 2303,
        "width": 29,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1309,
      "y": 2317,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "12B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.631,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 1 pk 7402",
      "found": {
        "x": 1313,
        "y": 2319,
        "width": 28,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1066,
      "y": 1399,
      "width": 65,
      "height": 241,
      "kind": "chip",
      "code": "16B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one part of the buffer package 16B, written 8097 on the large part; the parts list has 2 pk 8097: 16B, 18B"
    },
    {
      "source": 1,
      "x": 2282,
      "y": 325,
      "width": 92,
      "height": 182,
      "kind": "chip",
      "code": "2A",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 2A; no type in the box; the parts list has 4 pk 74123: 2A, 4B, 4C, 6C"
    },
    {
      "source": 1,
      "x": 2579,
      "y": 323,
      "width": 95,
      "height": 186,
      "kind": "chip",
      "code": "4B",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 4B; no type in the box; the parts list has 4 pk 74123: 2A, 4B, 4C, 6C"
    },
    {
      "source": 1,
      "x": 2878,
      "y": 322,
      "width": 96,
      "height": 186,
      "kind": "chip",
      "code": "4B",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 4B; no type in the box; the parts list has 4 pk 74123: 2A, 4B, 4C, 6C"
    },
    {
      "source": 1,
      "x": 1986,
      "y": 683,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "4C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 4C; no type in the box; the parts list has 4 pk 74123: 2A, 4B, 4C, 6C"
    },
    {
      "source": 1,
      "x": 2283,
      "y": 680,
      "width": 92,
      "height": 181,
      "kind": "chip",
      "code": "4C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 4C; no type in the box; the parts list has 4 pk 74123: 2A, 4B, 4C, 6C"
    },
    {
      "source": 1,
      "x": 2580,
      "y": 679,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "code": "6C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 6C; no type in the box; the parts list has 4 pk 74123: 2A, 4B, 4C, 6C"
    },
    {
      "source": 1,
      "x": 2883,
      "y": 677,
      "width": 92,
      "height": 185,
      "kind": "chip",
      "code": "6C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 6C; no type in the box; the parts list has 4 pk 74123: 2A, 4B, 4C, 6C"
    }
  ]
}
