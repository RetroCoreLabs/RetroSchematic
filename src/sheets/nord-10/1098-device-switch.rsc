{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 7,
    "modified": "2026-12-26T01:09:43Z"
  },
  "sheet": {
    "id": "2A98",
    "title": "DEVICE SWITCH",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 113
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list printed on the page: 1 pk. 7437, 14 - 74125 (DM 8093), 7 - MC4007, 2 - SWITCH, 24 pk. Dated 14.4.75 in the title block.\nsheet 1: MC4007 is printed under the box of 18C, 14C, 10C and 6C (top row). 16C, 12C and 8C carry only the position code; their type is from the parts list (7 MC4007) and the same pin numbers, so they are on the inferred line.\nsheet 1: No type is printed at any driver symbol. 18A, 18B, 16A, 16B, 14A, 14B, 12A, 12B, 10A, 10B, 8A, 8B, 6A, 6B are written 74125 from the parts list (14 - 74125, with DM 8093 in brackets after it); the pin numbers at every symbol (2,3,1 / 5,6,4 / 9,8,10 / 12,11,13) fit the 74125 file. 3A is written 7437 from the parts list (1 pk. 7437); pins 1,2,3 / 4,5,6 / 9,10,8 / 12,13,11 fit. All 15 are on the inferred line.\nsheet 1: Driver symbol: a square with a triangle in it and a small box under it that holds the number of the enable pin; the wire leaves that small box at its lower left. Gate lines give the data input and the output only; the enable pin (13, 10, 1 or 4) is in a net of its own with one decoder output.\nsheet 1: Each bit n is drawn the same way: D line (circle on the left) to the input of one A driver and one B driver and to the output of the two drivers that point back; A line and B line (circles on the right) each to one driver output, one driver input and a 1k resistor. Decoder output 0 enables D to A, output 1 A to D, output 2 D to B, output 3 B to D (pin numbers as printed). The page prints a table MC 4007 DECODING: B A = L L A-INPUT, L H A-OUTPUT, H L B-INPUT, H H B-OUTPUT.\nsheet 1: The D line of every bit runs down past the three enable wires of its own cell (to pins 13/1 of the A driver, 10/4 of the A driver, 13/1 of the B driver). Compared in close-up in all 13 cells: the joints of the D line (at pin 12/2, at pin 8/6, at pin 12/2 of the B driver) have a large round dot, the three places where it passes an enable wire have none. Read as not joined.\nsheet 1: SELB: the name SELB with digit 1 is printed three times: at a diamond on the wire from 3A pin 3, at the left end of a long wire along the bottom of the page, and at a wire into 6C pin 9. They are one signal by name. The bottom wire goes up in three vertical lines: to pin 9 and pin 7 of 18C and 16C, of 14C and 12C, of 10C and 8C. Each pin 9 and pin 7 joint has a large dot (the top one of each line is a corner).\nsheet 1: Each SELB vertical line passes the D wires of the lower three bits of its column, the wire into decoder pin 10 or 6 and the ground wire of pin 11 or 5 of each cell below the first. Compared in close-up: none of these has a dot. Read as not joined. The same at 6C: the SELB wire up to pin 9 passes the ground wire of pin 11 with no dot.\nsheet 1: Decoder pin 11 (upper half, letter E in the box) and pin 5 (lower half) of every used half go left to a ground symbol.\nsheet 1: IN0 to IN12 (digit 0): the name stands under a switch lever. The lever is drawn open, its left contact goes to a ground symbol, its right end to the wire of the decoder A input (pin 10 or 6) with a 10k resistor up to a bar. The net of the decoder pin is written with that name.\nsheet 1: SWITCHES: 13 levers IN0-IN12 and one lever SELB (digit 0, between ground and the wire of circle 59) are drawn, 14 in all. The parts list has 2 - SWITCH. The page prints no position code, no type, no lever number and no pin number for them, so no switch part is written and the ground side of each lever is not in any net. OPEN: which lever is on which of the two switch blocks and on which pins.\nsheet 1: SUPPLY BARS: every 1k and 10k resistor and the lamp end in a short bar (T). No bar on this page carries a text, and no +5V is printed anywhere on the page. The bar end of each of the 40 resistors and of the lamp is therefore on the open lines, not on +5V.\nsheet 1: Resistors: 26 of 1k (one on each A and B line), 13 of 10k (one on each IN line), 1 of 1k on the SELB~ line, 1 of 180 ohm (printed 180 with the ohm sign) between 3A pin 6 and the lamp. None has a printed name; they are not in the parts list. Whether they are single resistors or packs is not on the page.\nsheet 1: Names: R-18A-1 is on A0 and R-18A-2 on A1, R-18B-1 on B0 and R-18B-2 on B1, R-18C-1 on IN0 and R-18C-2 on IN1; the same for the other positions (16: bits 2, 3; 14: bits 4, 5; 12: bits 6, 7; 10: bits 8, 9; 8: bits 10, 11; 6: bit 12 only).\nsheet 1: SELB~ : circle 59 with the name SELB and digit 0 under it; the same wire has the 1k resistor, the SELB switch lever and 3A pins 1 and 2 (joined by a bracket with a dot). 3A pin 3 goes to the SELB diamond and to pins 4 and 5 (joined by a bracket). 3A pin 6 goes through the 180 ohm resistor to a lamp (circle with a cross) with the text \"SELECT B\"; the other lamp end is a bar. L-3A-1 pin 1 = the bar end, pin 2 = the resistor end.\nsheet 1: Circles: no connector is named on the page. The names at the circles are the card's own (D0-D18, A0-A12, B0-B12, SELB), so the plug is written NORD10-CARD-EDGE with no connector line. D, A and B names carry no level digit.\nsheet 1: Ground circles: every signal circle has an even-numbered circle under it that goes to a ground symbol: 94 down to 60 and 58, 56 on the D side; 54 down to 4 on the A and B side.\nsheet 1: D13 (69), D14 (67), D15 (65), D16 (63), D17 (61), D18 (57): a circle with a name and no wire drawn; each is a net of that one pin. Their ground circles 68, 66, 64, 62, 60, 56 are drawn to ground.\nsheet 1: SPARE: the page draws under the word SPARE two drivers 6A (pins 2,3,1 and 5,6,4), two drivers 6B (2,3,1 and 5,6,4), two gates 3A (9,10,8 and 12,13,11) and one decoder half with pins 6, 7, 5 and 4, 3, 2, 1 and no position code. All their wires are short stubs. The stub of 6A pin 1 carries the name ENABLE with digit 0; it is written as a net of that one pin.\nsheet 1: The spare decoder half has no position code and no type printed. It is written as the lower half of 6C because 6C is the only decoder of which the page uses one half only (pins 10, 9, 11, 12-15); that is worked out, not printed.\nsheet 1: 16B pin 8 (bit 2, the B driver that points back to D2): the number at the output is smudged and reads as 6 or 8. The same symbol prints 9 at its input and 10 at its enable, which is the third gate of a 74125 (output 8). On the inferred line.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nPins drawn as unconnected stubs: 3A.10 3A.11 3A.12 3A.13 3A.8 3A.9 6A.2 6A.3 6A.4 6A.5 6A.6 6B.1 6B.2 6B.3 6B.4 6B.5 6B.6 6C.1 6C.2 6C.3 6C.4 6C.5 6C.6 6C.7\nOPEN, pins not settled from the drawing (left out of every net): L-3A-1.1 R-10A-1.1 R-10A-2.1 R-10B-1.1 R-10B-2.1 R-10C-1.1 R-10C-2.1 R-12A-1.1 R-12A-2.1 R-12B-1.1 R-12B-2.1 R-12C-1.1 R-12C-2.1 R-14A-1.1 R-14A-2.1 R-14B-1.1 R-14B-2.1 R-14C-1.1 R-14C-2.1 R-16A-1.1 R-16A-2.1 R-16B-1.1 R-16B-2.1 R-16C-1.1 R-16C-2.1 R-18A-1.1 R-18A-2.1 R-18B-1.1 R-18B-2.1 R-18C-1.1 R-18C-2.1 R-3A-1.1 R-6A-1.1 R-6B-1.1 R-6C-1.1 R-8A-1.1 R-8A-2.1 R-8B-1.1 R-8B-2.1 R-8C-1.1 R-8C-2.1"
  },
  "parts": [
    {
      "ref": "12C",
      "type": "MC4007",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "MC4007",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "MC4007",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "MC4007",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "MC4007",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "74125",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "74125",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "7437",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "74125",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "74125",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "74125",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "74125",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "74125",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "74125",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "74125",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "74125",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "74125",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "74125",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "74125",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "74125",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "MC4007",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "MC4007",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "L-3A-1",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-10A-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-10A-2",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-10B-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-10B-2",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-10C-1",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-10C-2",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12A-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12A-2",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12B-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12B-2",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12C-1",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12C-2",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-14A-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-14A-2",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-14B-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-14B-2",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-14C-1",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-14C-2",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16A-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16A-2",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16B-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16B-2",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16C-1",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16C-2",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18A-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18A-2",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18B-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18B-2",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18C-1",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18C-2",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-3A-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-3A-2",
      "type": "R",
      "value": "180OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-6A-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-6B-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-6C-1",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-8A-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-8A-2",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-8B-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-8B-2",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-8C-1",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-8C-2",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "18A/11",
      "part": "18A",
      "kind": "buffer",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "18A/8",
      "part": "18A",
      "kind": "buffer",
      "inputs": [
        9
      ],
      "output": 8,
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
      "id": "18B/8",
      "part": "18B",
      "kind": "buffer",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "18A/3",
      "part": "18A",
      "kind": "buffer",
      "inputs": [
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "18A/6",
      "part": "18A",
      "kind": "buffer",
      "inputs": [
        5
      ],
      "output": 6,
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
      "id": "18B/6",
      "part": "18B",
      "kind": "buffer",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16A/11",
      "part": "16A",
      "kind": "buffer",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "16A/8",
      "part": "16A",
      "kind": "buffer",
      "inputs": [
        9
      ],
      "output": 8,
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
      "id": "16B/8",
      "part": "16B",
      "kind": "buffer",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "16A/3",
      "part": "16A",
      "kind": "buffer",
      "inputs": [
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "16A/6",
      "part": "16A",
      "kind": "buffer",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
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
      "id": "16B/6",
      "part": "16B",
      "kind": "buffer",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "14A/11",
      "part": "14A",
      "kind": "buffer",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "14A/8",
      "part": "14A",
      "kind": "buffer",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14B/11",
      "part": "14B",
      "kind": "buffer",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "14B/8",
      "part": "14B",
      "kind": "buffer",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14A/3",
      "part": "14A",
      "kind": "buffer",
      "inputs": [
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "14A/6",
      "part": "14A",
      "kind": "buffer",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "14B/3",
      "part": "14B",
      "kind": "buffer",
      "inputs": [
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "14B/6",
      "part": "14B",
      "kind": "buffer",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12A/11",
      "part": "12A",
      "kind": "buffer",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "12A/8",
      "part": "12A",
      "kind": "buffer",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12B/11",
      "part": "12B",
      "kind": "buffer",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "12B/8",
      "part": "12B",
      "kind": "buffer",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12A/3",
      "part": "12A",
      "kind": "buffer",
      "inputs": [
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "12A/6",
      "part": "12A",
      "kind": "buffer",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12B/3",
      "part": "12B",
      "kind": "buffer",
      "inputs": [
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "12B/6",
      "part": "12B",
      "kind": "buffer",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10A/11",
      "part": "10A",
      "kind": "buffer",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "10A/8",
      "part": "10A",
      "kind": "buffer",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10B/11",
      "part": "10B",
      "kind": "buffer",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "10B/8",
      "part": "10B",
      "kind": "buffer",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10A/3",
      "part": "10A",
      "kind": "buffer",
      "inputs": [
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "10A/6",
      "part": "10A",
      "kind": "buffer",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10B/3",
      "part": "10B",
      "kind": "buffer",
      "inputs": [
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "10B/6",
      "part": "10B",
      "kind": "buffer",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8A/11",
      "part": "8A",
      "kind": "buffer",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "8A/8",
      "part": "8A",
      "kind": "buffer",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8B/11",
      "part": "8B",
      "kind": "buffer",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "8B/8",
      "part": "8B",
      "kind": "buffer",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8A/3",
      "part": "8A",
      "kind": "buffer",
      "inputs": [
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "8A/6",
      "part": "8A",
      "kind": "buffer",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8B/3",
      "part": "8B",
      "kind": "buffer",
      "inputs": [
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "8B/6",
      "part": "8B",
      "kind": "buffer",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "6A/11",
      "part": "6A",
      "kind": "buffer",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "6A/8",
      "part": "6A",
      "kind": "buffer",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6B/11",
      "part": "6B",
      "kind": "buffer",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "6B/8",
      "part": "6B",
      "kind": "buffer",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6A/3",
      "part": "6A",
      "kind": "buffer",
      "inputs": [
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "6A/6",
      "part": "6A",
      "kind": "buffer",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "6B/3",
      "part": "6B",
      "kind": "buffer",
      "inputs": [
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "6B/6",
      "part": "6B",
      "kind": "buffer",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "3A/3",
      "part": "3A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "3A/6",
      "part": "3A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "3A/8",
      "part": "3A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3A/11",
      "part": "3A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "D0",
      "active": "high",
      "pins": [
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "18A.12",
          "confidence": "read"
        },
        {
          "at": "18A.8",
          "confidence": "read"
        },
        {
          "at": "18B.12",
          "confidence": "read"
        },
        {
          "at": "18B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A0",
      "active": "high",
      "pins": [
        {
          "at": "18A.11",
          "confidence": "read"
        },
        {
          "at": "18A.9",
          "confidence": "read"
        },
        {
          "at": "R-18A-1.2",
          "confidence": "read"
        },
        {
          "at": "P.55",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B0",
      "active": "high",
      "pins": [
        {
          "at": "18B.11",
          "confidence": "read"
        },
        {
          "at": "18B.9",
          "confidence": "read"
        },
        {
          "at": "R-18B-1.2",
          "confidence": "read"
        },
        {
          "at": "P.29",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_12",
      "active": "none",
      "pins": [
        {
          "at": "18C.12",
          "confidence": "read"
        },
        {
          "at": "18A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_13",
      "active": "none",
      "pins": [
        {
          "at": "18C.13",
          "confidence": "read"
        },
        {
          "at": "18A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_14",
      "active": "none",
      "pins": [
        {
          "at": "18C.14",
          "confidence": "read"
        },
        {
          "at": "18B.13",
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
          "at": "18B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN0",
      "active": "low",
      "printed": "IN0~",
      "pins": [
        {
          "at": "18C.10",
          "confidence": "read"
        },
        {
          "at": "R-18C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D1",
      "active": "high",
      "pins": [
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "18A.2",
          "confidence": "read"
        },
        {
          "at": "18A.6",
          "confidence": "read"
        },
        {
          "at": "18B.2",
          "confidence": "read"
        },
        {
          "at": "18B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A1",
      "active": "high",
      "pins": [
        {
          "at": "18A.3",
          "confidence": "read"
        },
        {
          "at": "18A.5",
          "confidence": "read"
        },
        {
          "at": "R-18A-2.2",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B1",
      "active": "high",
      "pins": [
        {
          "at": "18B.3",
          "confidence": "read"
        },
        {
          "at": "18B.5",
          "confidence": "read"
        },
        {
          "at": "R-18B-2.2",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_4",
      "active": "none",
      "pins": [
        {
          "at": "18C.4",
          "confidence": "read"
        },
        {
          "at": "18A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_3",
      "active": "none",
      "pins": [
        {
          "at": "18C.3",
          "confidence": "read"
        },
        {
          "at": "18A.4",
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
          "at": "18B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_1",
      "active": "none",
      "pins": [
        {
          "at": "18C.1",
          "confidence": "read"
        },
        {
          "at": "18B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN1",
      "active": "low",
      "printed": "IN1~",
      "pins": [
        {
          "at": "18C.6",
          "confidence": "read"
        },
        {
          "at": "R-18C-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D2",
      "active": "high",
      "pins": [
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "16A.12",
          "confidence": "read"
        },
        {
          "at": "16A.8",
          "confidence": "read"
        },
        {
          "at": "16B.12",
          "confidence": "read"
        },
        {
          "at": "16B.8",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "A2",
      "active": "high",
      "pins": [
        {
          "at": "16A.11",
          "confidence": "read"
        },
        {
          "at": "16A.9",
          "confidence": "read"
        },
        {
          "at": "R-16A-1.2",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B2",
      "active": "high",
      "pins": [
        {
          "at": "16B.11",
          "confidence": "read"
        },
        {
          "at": "16B.9",
          "confidence": "read"
        },
        {
          "at": "R-16B-1.2",
          "confidence": "read"
        },
        {
          "at": "P.25",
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
          "at": "16A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_13",
      "active": "none",
      "pins": [
        {
          "at": "16C.13",
          "confidence": "read"
        },
        {
          "at": "16A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_14",
      "active": "none",
      "pins": [
        {
          "at": "16C.14",
          "confidence": "read"
        },
        {
          "at": "16B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_15",
      "active": "none",
      "pins": [
        {
          "at": "16C.15",
          "confidence": "read"
        },
        {
          "at": "16B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN2",
      "active": "low",
      "printed": "IN2~",
      "pins": [
        {
          "at": "16C.10",
          "confidence": "read"
        },
        {
          "at": "R-16C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D3",
      "active": "high",
      "pins": [
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "16A.2",
          "confidence": "read"
        },
        {
          "at": "16A.6",
          "confidence": "read"
        },
        {
          "at": "16B.2",
          "confidence": "read"
        },
        {
          "at": "16B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A3",
      "active": "high",
      "pins": [
        {
          "at": "16A.3",
          "confidence": "read"
        },
        {
          "at": "16A.5",
          "confidence": "read"
        },
        {
          "at": "R-16A-2.2",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B3",
      "active": "high",
      "pins": [
        {
          "at": "16B.3",
          "confidence": "read"
        },
        {
          "at": "16B.5",
          "confidence": "read"
        },
        {
          "at": "R-16B-2.2",
          "confidence": "read"
        },
        {
          "at": "P.23",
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
          "at": "16A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_3",
      "active": "none",
      "pins": [
        {
          "at": "16C.3",
          "confidence": "read"
        },
        {
          "at": "16A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_2",
      "active": "none",
      "pins": [
        {
          "at": "16C.2",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_1",
      "active": "none",
      "pins": [
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "16B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN3",
      "active": "low",
      "printed": "IN3~",
      "pins": [
        {
          "at": "16C.6",
          "confidence": "read"
        },
        {
          "at": "R-16C-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D4",
      "active": "high",
      "pins": [
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "14A.12",
          "confidence": "read"
        },
        {
          "at": "14A.8",
          "confidence": "read"
        },
        {
          "at": "14B.12",
          "confidence": "read"
        },
        {
          "at": "14B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A4",
      "active": "high",
      "pins": [
        {
          "at": "14A.11",
          "confidence": "read"
        },
        {
          "at": "14A.9",
          "confidence": "read"
        },
        {
          "at": "R-14A-1.2",
          "confidence": "read"
        },
        {
          "at": "P.47",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B4",
      "active": "high",
      "pins": [
        {
          "at": "14B.11",
          "confidence": "read"
        },
        {
          "at": "14B.9",
          "confidence": "read"
        },
        {
          "at": "R-14B-1.2",
          "confidence": "read"
        },
        {
          "at": "P.21",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14C_12",
      "active": "none",
      "pins": [
        {
          "at": "14C.12",
          "confidence": "read"
        },
        {
          "at": "14A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14C_13",
      "active": "none",
      "pins": [
        {
          "at": "14C.13",
          "confidence": "read"
        },
        {
          "at": "14A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14C_14",
      "active": "none",
      "pins": [
        {
          "at": "14C.14",
          "confidence": "read"
        },
        {
          "at": "14B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14C_15",
      "active": "none",
      "pins": [
        {
          "at": "14C.15",
          "confidence": "read"
        },
        {
          "at": "14B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN4",
      "active": "low",
      "printed": "IN4~",
      "pins": [
        {
          "at": "14C.10",
          "confidence": "read"
        },
        {
          "at": "R-14C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D5",
      "active": "high",
      "pins": [
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "14A.2",
          "confidence": "read"
        },
        {
          "at": "14A.6",
          "confidence": "read"
        },
        {
          "at": "14B.2",
          "confidence": "read"
        },
        {
          "at": "14B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A5",
      "active": "high",
      "pins": [
        {
          "at": "14A.3",
          "confidence": "read"
        },
        {
          "at": "14A.5",
          "confidence": "read"
        },
        {
          "at": "R-14A-2.2",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B5",
      "active": "high",
      "pins": [
        {
          "at": "14B.3",
          "confidence": "read"
        },
        {
          "at": "14B.5",
          "confidence": "read"
        },
        {
          "at": "R-14B-2.2",
          "confidence": "read"
        },
        {
          "at": "P.19",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14C_4",
      "active": "none",
      "pins": [
        {
          "at": "14C.4",
          "confidence": "read"
        },
        {
          "at": "14A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14C_3",
      "active": "none",
      "pins": [
        {
          "at": "14C.3",
          "confidence": "read"
        },
        {
          "at": "14A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14C_2",
      "active": "none",
      "pins": [
        {
          "at": "14C.2",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14C_1",
      "active": "none",
      "pins": [
        {
          "at": "14C.1",
          "confidence": "read"
        },
        {
          "at": "14B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN5",
      "active": "low",
      "printed": "IN5~",
      "pins": [
        {
          "at": "14C.6",
          "confidence": "read"
        },
        {
          "at": "R-14C-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D6",
      "active": "high",
      "pins": [
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "12A.12",
          "confidence": "read"
        },
        {
          "at": "12A.8",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        },
        {
          "at": "12B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A6",
      "active": "high",
      "pins": [
        {
          "at": "12A.11",
          "confidence": "read"
        },
        {
          "at": "12A.9",
          "confidence": "read"
        },
        {
          "at": "R-12A-1.2",
          "confidence": "read"
        },
        {
          "at": "P.43",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B6",
      "active": "high",
      "pins": [
        {
          "at": "12B.11",
          "confidence": "read"
        },
        {
          "at": "12B.9",
          "confidence": "read"
        },
        {
          "at": "R-12B-1.2",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_12",
      "active": "none",
      "pins": [
        {
          "at": "12C.12",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_13",
      "active": "none",
      "pins": [
        {
          "at": "12C.13",
          "confidence": "read"
        },
        {
          "at": "12A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_14",
      "active": "none",
      "pins": [
        {
          "at": "12C.14",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_15",
      "active": "none",
      "pins": [
        {
          "at": "12C.15",
          "confidence": "read"
        },
        {
          "at": "12B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN6",
      "active": "low",
      "printed": "IN6~",
      "pins": [
        {
          "at": "12C.10",
          "confidence": "read"
        },
        {
          "at": "R-12C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D7",
      "active": "high",
      "pins": [
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        },
        {
          "at": "12A.6",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        },
        {
          "at": "12B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A7",
      "active": "high",
      "pins": [
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "12A.5",
          "confidence": "read"
        },
        {
          "at": "R-12A-2.2",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B7",
      "active": "high",
      "pins": [
        {
          "at": "12B.3",
          "confidence": "read"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        },
        {
          "at": "R-12B-2.2",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_4",
      "active": "none",
      "pins": [
        {
          "at": "12C.4",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_3",
      "active": "none",
      "pins": [
        {
          "at": "12C.3",
          "confidence": "read"
        },
        {
          "at": "12A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_2",
      "active": "none",
      "pins": [
        {
          "at": "12C.2",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_1",
      "active": "none",
      "pins": [
        {
          "at": "12C.1",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN7",
      "active": "low",
      "printed": "IN7~",
      "pins": [
        {
          "at": "12C.6",
          "confidence": "read"
        },
        {
          "at": "R-12C-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D8",
      "active": "high",
      "pins": [
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "10A.12",
          "confidence": "read"
        },
        {
          "at": "10A.8",
          "confidence": "read"
        },
        {
          "at": "10B.12",
          "confidence": "read"
        },
        {
          "at": "10B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A8",
      "active": "high",
      "pins": [
        {
          "at": "10A.11",
          "confidence": "read"
        },
        {
          "at": "10A.9",
          "confidence": "read"
        },
        {
          "at": "R-10A-1.2",
          "confidence": "read"
        },
        {
          "at": "P.39",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B8",
      "active": "high",
      "pins": [
        {
          "at": "10B.11",
          "confidence": "read"
        },
        {
          "at": "10B.9",
          "confidence": "read"
        },
        {
          "at": "R-10B-1.2",
          "confidence": "read"
        },
        {
          "at": "P.13",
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
          "at": "10A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_13",
      "active": "none",
      "pins": [
        {
          "at": "10C.13",
          "confidence": "read"
        },
        {
          "at": "10A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_14",
      "active": "none",
      "pins": [
        {
          "at": "10C.14",
          "confidence": "read"
        },
        {
          "at": "10B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_15",
      "active": "none",
      "pins": [
        {
          "at": "10C.15",
          "confidence": "read"
        },
        {
          "at": "10B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN8",
      "active": "low",
      "printed": "IN8~",
      "pins": [
        {
          "at": "10C.10",
          "confidence": "read"
        },
        {
          "at": "R-10C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D9",
      "active": "high",
      "pins": [
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        },
        {
          "at": "10A.6",
          "confidence": "read"
        },
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "10B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A9",
      "active": "high",
      "pins": [
        {
          "at": "10A.3",
          "confidence": "read"
        },
        {
          "at": "10A.5",
          "confidence": "read"
        },
        {
          "at": "R-10A-2.2",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B9",
      "active": "high",
      "pins": [
        {
          "at": "10B.3",
          "confidence": "read"
        },
        {
          "at": "10B.5",
          "confidence": "read"
        },
        {
          "at": "R-10B-2.2",
          "confidence": "read"
        },
        {
          "at": "P.11",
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
          "at": "10A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_3",
      "active": "none",
      "pins": [
        {
          "at": "10C.3",
          "confidence": "read"
        },
        {
          "at": "10A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_2",
      "active": "none",
      "pins": [
        {
          "at": "10C.2",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_1",
      "active": "none",
      "pins": [
        {
          "at": "10C.1",
          "confidence": "read"
        },
        {
          "at": "10B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN9",
      "active": "low",
      "printed": "IN9~",
      "pins": [
        {
          "at": "10C.6",
          "confidence": "read"
        },
        {
          "at": "R-10C-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D10",
      "active": "high",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "8A.12",
          "confidence": "read"
        },
        {
          "at": "8A.8",
          "confidence": "read"
        },
        {
          "at": "8B.12",
          "confidence": "read"
        },
        {
          "at": "8B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A10",
      "active": "high",
      "pins": [
        {
          "at": "8A.11",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "R-8A-1.2",
          "confidence": "read"
        },
        {
          "at": "P.35",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B10",
      "active": "high",
      "pins": [
        {
          "at": "8B.11",
          "confidence": "read"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        },
        {
          "at": "R-8B-1.2",
          "confidence": "read"
        },
        {
          "at": "P.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_12",
      "active": "none",
      "pins": [
        {
          "at": "8C.12",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_13",
      "active": "none",
      "pins": [
        {
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "8A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_14",
      "active": "none",
      "pins": [
        {
          "at": "8C.14",
          "confidence": "read"
        },
        {
          "at": "8B.13",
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
          "at": "8B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN10",
      "active": "low",
      "printed": "IN10~",
      "pins": [
        {
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "R-8C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D11",
      "active": "high",
      "pins": [
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "8A.6",
          "confidence": "read"
        },
        {
          "at": "8B.2",
          "confidence": "read"
        },
        {
          "at": "8B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A11",
      "active": "high",
      "pins": [
        {
          "at": "8A.3",
          "confidence": "read"
        },
        {
          "at": "8A.5",
          "confidence": "read"
        },
        {
          "at": "R-8A-2.2",
          "confidence": "read"
        },
        {
          "at": "P.33",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B11",
      "active": "high",
      "pins": [
        {
          "at": "8B.3",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        },
        {
          "at": "R-8B-2.2",
          "confidence": "read"
        },
        {
          "at": "P.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_4",
      "active": "none",
      "pins": [
        {
          "at": "8C.4",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_3",
      "active": "none",
      "pins": [
        {
          "at": "8C.3",
          "confidence": "read"
        },
        {
          "at": "8A.4",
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
          "at": "8B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_1",
      "active": "none",
      "pins": [
        {
          "at": "8C.1",
          "confidence": "read"
        },
        {
          "at": "8B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN11",
      "active": "low",
      "printed": "IN11~",
      "pins": [
        {
          "at": "8C.6",
          "confidence": "read"
        },
        {
          "at": "R-8C-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D12",
      "active": "high",
      "pins": [
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "6A.12",
          "confidence": "read"
        },
        {
          "at": "6A.8",
          "confidence": "read"
        },
        {
          "at": "6B.12",
          "confidence": "read"
        },
        {
          "at": "6B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A12",
      "active": "high",
      "pins": [
        {
          "at": "6A.11",
          "confidence": "read"
        },
        {
          "at": "6A.9",
          "confidence": "read"
        },
        {
          "at": "R-6A-1.2",
          "confidence": "read"
        },
        {
          "at": "P.31",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B12",
      "active": "high",
      "pins": [
        {
          "at": "6B.11",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "R-6B-1.2",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_12",
      "active": "none",
      "pins": [
        {
          "at": "6C.12",
          "confidence": "read"
        },
        {
          "at": "6A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_13",
      "active": "none",
      "pins": [
        {
          "at": "6C.13",
          "confidence": "read"
        },
        {
          "at": "6A.10",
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
          "at": "6B.13",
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
          "at": "6B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN12",
      "active": "low",
      "printed": "IN12~",
      "pins": [
        {
          "at": "6C.10",
          "confidence": "read"
        },
        {
          "at": "R-6C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SELB",
      "active": "low",
      "printed": "SELB~",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "R-3A-1.2",
          "confidence": "read"
        },
        {
          "at": "3A.1",
          "confidence": "read"
        },
        {
          "at": "3A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SELB",
      "active": "high",
      "pins": [
        {
          "at": "3A.3",
          "confidence": "read"
        },
        {
          "at": "3A.4",
          "confidence": "read"
        },
        {
          "at": "3A.5",
          "confidence": "read"
        },
        {
          "at": "18C.9",
          "confidence": "read"
        },
        {
          "at": "18C.7",
          "confidence": "read"
        },
        {
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "16C.7",
          "confidence": "read"
        },
        {
          "at": "14C.9",
          "confidence": "read"
        },
        {
          "at": "14C.7",
          "confidence": "read"
        },
        {
          "at": "12C.9",
          "confidence": "read"
        },
        {
          "at": "12C.7",
          "confidence": "read"
        },
        {
          "at": "10C.9",
          "confidence": "read"
        },
        {
          "at": "10C.7",
          "confidence": "read"
        },
        {
          "at": "8C.9",
          "confidence": "read"
        },
        {
          "at": "8C.7",
          "confidence": "read"
        },
        {
          "at": "6C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_6",
      "active": "none",
      "pins": [
        {
          "at": "3A.6",
          "confidence": "read"
        },
        {
          "at": "R-3A-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-3A-2_2",
      "active": "none",
      "pins": [
        {
          "at": "R-3A-2.2",
          "confidence": "read"
        },
        {
          "at": "L-3A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "18C.11",
          "confidence": "read"
        },
        {
          "at": "18C.5",
          "confidence": "read"
        },
        {
          "at": "16C.11",
          "confidence": "read"
        },
        {
          "at": "16C.5",
          "confidence": "read"
        },
        {
          "at": "14C.11",
          "confidence": "read"
        },
        {
          "at": "14C.5",
          "confidence": "read"
        },
        {
          "at": "12C.11",
          "confidence": "read"
        },
        {
          "at": "12C.5",
          "confidence": "read"
        },
        {
          "at": "10C.11",
          "confidence": "read"
        },
        {
          "at": "10C.5",
          "confidence": "read"
        },
        {
          "at": "8C.11",
          "confidence": "read"
        },
        {
          "at": "8C.5",
          "confidence": "read"
        },
        {
          "at": "6C.11",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "P.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D13",
      "active": "high",
      "pins": [
        {
          "at": "P.69",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D14",
      "active": "high",
      "pins": [
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D15",
      "active": "high",
      "pins": [
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D16",
      "active": "high",
      "pins": [
        {
          "at": "P.63",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D17",
      "active": "high",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D18",
      "active": "high",
      "pins": [
        {
          "at": "P.57",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENABLE",
      "active": "low",
      "printed": "ENABLE~",
      "pins": [
        {
          "at": "6A.1",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1098",
    "title": "DEVICE SWITCH",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "1098-device-switch-files/sources/2A98-p113.png",
      "title": "2A98 DEVICE SWITCH (book page 113)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 113,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "DEVICE SWITCH",
      "source": 1,
      "sheetNumber": "2A98"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1026,
      "y": 1840,
      "width": 93,
      "height": 153,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0.42
    },
    {
      "source": 1,
      "x": 1027,
      "y": 1368,
      "width": 92,
      "height": 150,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 254,
      "y": 1367,
      "width": 94,
      "height": 149,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.46
    },
    {
      "source": 1,
      "x": 255,
      "y": 1838,
      "width": 93,
      "height": 153,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.442
    },
    {
      "source": 1,
      "x": 1804,
      "y": 1838,
      "width": 91,
      "height": 153,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0.416
    },
    {
      "source": 1,
      "x": 1801,
      "y": 1367,
      "width": 94,
      "height": 150,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0.416
    },
    {
      "source": 1,
      "x": 1803,
      "y": 895,
      "width": 91,
      "height": 152,
      "kind": "chip",
      "ref": "10C",
      "by": "tool",
      "score": 0.495
    },
    {
      "source": 1,
      "x": 1802,
      "y": 423,
      "width": 93,
      "height": 152,
      "kind": "chip",
      "ref": "10C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 255,
      "y": 896,
      "width": 91,
      "height": 152,
      "kind": "chip",
      "ref": "18C",
      "by": "tool",
      "score": 0.488
    },
    {
      "source": 1,
      "x": 256,
      "y": 423,
      "width": 91,
      "height": 152,
      "kind": "chip",
      "ref": "18C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1235,
      "y": 1133,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "ref": "12A",
      "gateKind": "and",
      "by": "tool",
      "score": 0.352
    },
    {
      "source": 1,
      "x": 1234,
      "y": 1605,
      "width": 63,
      "height": 61,
      "kind": "gate",
      "ref": "12A",
      "gateKind": "and",
      "by": "tool",
      "score": 0.446
    },
    {
      "source": 1,
      "x": 1236,
      "y": 1251,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "ref": "12A",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.455
    },
    {
      "source": 1,
      "x": 1237,
      "y": 1721,
      "width": 61,
      "height": 65,
      "kind": "gate",
      "ref": "12A",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.397
    },
    {
      "source": 1,
      "x": 1235,
      "y": 1368,
      "width": 63,
      "height": 62,
      "kind": "gate",
      "ref": "12B",
      "gateKind": "and",
      "by": "tool",
      "score": 0.371
    },
    {
      "source": 1,
      "x": 1237,
      "y": 1841,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "12B",
      "gateKind": "and",
      "by": "tool",
      "score": 0.447
    },
    {
      "source": 1,
      "x": 1236,
      "y": 1485,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "12B",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.409
    },
    {
      "source": 1,
      "x": 1238,
      "y": 1959,
      "width": 60,
      "height": 64,
      "kind": "gate",
      "ref": "12B",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.382
    },
    {
      "source": 1,
      "x": 2798,
      "y": 1576,
      "width": 47,
      "height": 60,
      "kind": "gate",
      "ref": "3A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.558
    },
    {
      "source": 1,
      "x": 2646,
      "y": 1589,
      "width": 46,
      "height": 61,
      "kind": "gate",
      "ref": "3A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.673
    },
    {
      "source": 1,
      "x": 733,
      "y": 2291,
      "width": 55,
      "height": 61,
      "kind": "gate",
      "ref": "3A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.448
    },
    {
      "source": 1,
      "x": 731,
      "y": 2171,
      "width": 44,
      "height": 63,
      "kind": "gate",
      "ref": "3A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.563
    },
    {
      "source": 1,
      "x": 2015,
      "y": 1838,
      "width": 62,
      "height": 65,
      "kind": "gate",
      "ref": "8B",
      "gateKind": "and",
      "by": "tool",
      "score": 0.388
    },
    {
      "source": 1,
      "x": 2013,
      "y": 1366,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "ref": "8B",
      "gateKind": "and",
      "by": "tool",
      "score": 0.32
    },
    {
      "source": 1,
      "x": 2013,
      "y": 1959,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "ref": "8B",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.399
    },
    {
      "source": 1,
      "x": 2013,
      "y": 1483,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "8B",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.426
    },
    {
      "source": 1,
      "x": 463,
      "y": 1132,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "ref": "16A",
      "gateKind": "and",
      "by": "tool",
      "score": 0.446
    },
    {
      "source": 1,
      "x": 462,
      "y": 1601,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "16A",
      "gateKind": "and",
      "by": "tool",
      "score": 0.404
    },
    {
      "source": 1,
      "x": 465,
      "y": 1721,
      "width": 60,
      "height": 62,
      "kind": "gate",
      "ref": "16A",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.346
    },
    {
      "source": 1,
      "x": 463,
      "y": 1249,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "ref": "16A",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.386
    },
    {
      "source": 1,
      "x": 2013,
      "y": 423,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "10B",
      "gateKind": "and",
      "by": "tool",
      "score": 0.393
    },
    {
      "source": 1,
      "x": 2014,
      "y": 897,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "ref": "10B",
      "gateKind": "and",
      "by": "tool",
      "score": 0.491
    },
    {
      "source": 1,
      "x": 2015,
      "y": 1016,
      "width": 60,
      "height": 63,
      "kind": "gate",
      "ref": "10B",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.446
    },
    {
      "source": 1,
      "x": 2015,
      "y": 541,
      "width": 60,
      "height": 65,
      "kind": "gate",
      "ref": "10B",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.405
    },
    {
      "source": 1,
      "x": 316,
      "y": 2290,
      "width": 61,
      "height": 63,
      "kind": "gate",
      "ref": "6A",
      "gateKind": "and",
      "by": "tool",
      "score": 0.449
    },
    {
      "source": 1,
      "x": 2764,
      "y": 185,
      "width": 64,
      "height": 62,
      "kind": "gate",
      "ref": "6A",
      "gateKind": "and",
      "by": "tool",
      "score": 0.458
    },
    {
      "source": 1,
      "x": 316,
      "y": 2170,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "6A",
      "gateKind": "and",
      "by": "tool",
      "score": 0.472
    },
    {
      "source": 1,
      "x": 2766,
      "y": 303,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "6A",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.304
    },
    {
      "source": 1,
      "x": 463,
      "y": 660,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "18A",
      "gateKind": "and",
      "by": "tool",
      "score": 0.445
    },
    {
      "source": 1,
      "x": 462,
      "y": 185,
      "width": 63,
      "height": 62,
      "kind": "gate",
      "ref": "18A",
      "gateKind": "and",
      "by": "tool",
      "score": 0.543
    },
    {
      "source": 1,
      "x": 463,
      "y": 304,
      "width": 61,
      "height": 64,
      "kind": "gate",
      "ref": "18A",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.431
    },
    {
      "source": 1,
      "x": 464,
      "y": 779,
      "width": 61,
      "height": 63,
      "kind": "gate",
      "ref": "18A",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.505
    },
    {
      "source": 1,
      "x": 462,
      "y": 1367,
      "width": 63,
      "height": 61,
      "kind": "gate",
      "ref": "16B",
      "gateKind": "and",
      "by": "tool",
      "score": 0.31
    },
    {
      "source": 1,
      "x": 463,
      "y": 1838,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "ref": "16B",
      "gateKind": "and",
      "by": "tool",
      "score": 0.427
    },
    {
      "source": 1,
      "x": 462,
      "y": 1483,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "ref": "16B",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.304
    },
    {
      "source": 1,
      "x": 464,
      "y": 1958,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "16B",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.458
    },
    {
      "source": 1,
      "x": 2765,
      "y": 423,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "ref": "6B",
      "gateKind": "and",
      "by": "tool",
      "score": 0.38
    },
    {
      "source": 1,
      "x": 523,
      "y": 2171,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "ref": "6B",
      "gateKind": "and",
      "by": "tool",
      "score": 0.445
    },
    {
      "source": 1,
      "x": 523,
      "y": 2290,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "6B",
      "gateKind": "and",
      "by": "tool",
      "score": 0.396
    },
    {
      "source": 1,
      "x": 2767,
      "y": 541,
      "width": 61,
      "height": 64,
      "kind": "gate",
      "ref": "6B",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.327
    },
    {
      "source": 1,
      "x": 2014,
      "y": 660,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "ref": "10A",
      "gateKind": "and",
      "by": "tool",
      "score": 0.515
    },
    {
      "source": 1,
      "x": 2013,
      "y": 185,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "ref": "10A",
      "gateKind": "and",
      "by": "tool",
      "score": 0.541
    },
    {
      "source": 1,
      "x": 2013,
      "y": 304,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "ref": "10A",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.374
    },
    {
      "source": 1,
      "x": 2014,
      "y": 779,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "ref": "10A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1235,
      "y": 661,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "ref": "14A",
      "gateKind": "and",
      "by": "tool",
      "score": 0.362
    },
    {
      "source": 1,
      "x": 1234,
      "y": 186,
      "width": 63,
      "height": 62,
      "kind": "gate",
      "ref": "14A",
      "gateKind": "and",
      "by": "tool",
      "score": 0.558
    },
    {
      "source": 1,
      "x": 1236,
      "y": 780,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "14A",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.546
    },
    {
      "source": 1,
      "x": 1235,
      "y": 305,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "14A",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.349
    },
    {
      "source": 1,
      "x": 463,
      "y": 423,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "ref": "18B",
      "gateKind": "and",
      "by": "tool",
      "score": 0.428
    },
    {
      "source": 1,
      "x": 462,
      "y": 898,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "ref": "18B",
      "gateKind": "and",
      "by": "tool",
      "score": 0.438
    },
    {
      "source": 1,
      "x": 464,
      "y": 542,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "18B",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.344
    },
    {
      "source": 1,
      "x": 462,
      "y": 1015,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "ref": "18B",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.343
    },
    {
      "source": 1,
      "x": 2012,
      "y": 1131,
      "width": 64,
      "height": 63,
      "kind": "gate",
      "ref": "8A",
      "gateKind": "and",
      "by": "tool",
      "score": 0.426
    },
    {
      "source": 1,
      "x": 2013,
      "y": 1601,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "8A",
      "gateKind": "and",
      "by": "tool",
      "score": 0.366
    },
    {
      "source": 1,
      "x": 2014,
      "y": 1249,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "8A",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.327
    },
    {
      "source": 1,
      "x": 2015,
      "y": 1721,
      "width": 61,
      "height": 63,
      "kind": "gate",
      "ref": "8A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1236,
      "y": 424,
      "width": 61,
      "height": 64,
      "kind": "gate",
      "ref": "14B",
      "gateKind": "and",
      "by": "tool",
      "score": 0.315
    },
    {
      "source": 1,
      "x": 1235,
      "y": 898,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "14B",
      "gateKind": "and",
      "by": "tool",
      "score": 0.396
    },
    {
      "source": 1,
      "x": 1236,
      "y": 1016,
      "width": 61,
      "height": 65,
      "kind": "gate",
      "ref": "14B",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.44
    },
    {
      "source": 1,
      "x": 1235,
      "y": 543,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "14B",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.362
    },
    {
      "source": 1,
      "x": 1026,
      "y": 424,
      "width": 94,
      "height": 153,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1026,
      "y": 898,
      "width": 92,
      "height": 151,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2558,
      "y": 421,
      "width": 92,
      "height": 153,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 939,
      "y": 2170,
      "width": 92,
      "height": 151,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 113,
        "sheetNumber": "2A98",
        "revision": "1098",
        "title": "DEVICE SWITCH",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/",
        "what": "norsk-data.com, the ND hardware pages"
      }
    ],
    "note": "Card file made 2026-11-29 from the NORD-10 drawings book research; no drawing of ours yet. Catalogue: not in catalogue."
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
      "x": 1026,
      "y": 1840,
      "width": 93,
      "height": 153,
      "kind": "chip",
      "code": "12C",
      "type": "MC4007",
      "readBy": "a person, 2026-12-24",
      "score": 0.42,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual decoder MC4007; no type at this half, typed from the other parts of the row and the parts list (7 pk MC4007 in the parts list)",
      "found": {
        "x": 1032,
        "y": 1763,
        "width": 92,
        "height": 309
      }
    },
    {
      "source": 1,
      "x": 254,
      "y": 1367,
      "width": 94,
      "height": 149,
      "kind": "chip",
      "code": "16C",
      "type": "MC4007",
      "readBy": "a person, 2026-12-24",
      "score": 0.46,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual decoder MC4007; no type at this half, typed from the other parts of the row and the parts list (7 pk MC4007 in the parts list)",
      "found": {
        "x": 262,
        "y": 1289,
        "width": 88,
        "height": 314
      }
    },
    {
      "source": 1,
      "x": 1804,
      "y": 1838,
      "width": 91,
      "height": 153,
      "kind": "chip",
      "code": "8C",
      "type": "MC4007",
      "readBy": "a person, 2026-12-24",
      "score": 0.416,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual decoder MC4007; no type at this half, typed from the other parts of the row and the parts list (7 pk MC4007 in the parts list)",
      "found": {
        "x": 1806,
        "y": 1772,
        "width": 89,
        "height": 292
      }
    },
    {
      "source": 1,
      "x": 1803,
      "y": 895,
      "width": 91,
      "height": 152,
      "kind": "chip",
      "code": "10C",
      "type": "MC4007",
      "readBy": "a person, 2026-12-24",
      "score": 0.495,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual decoder MC4007; no type at this half, typed from the other parts of the row and the parts list (7 pk MC4007 in the parts list)",
      "found": {
        "x": 1809,
        "y": 831,
        "width": 83,
        "height": 286
      }
    },
    {
      "source": 1,
      "x": 255,
      "y": 1838,
      "width": 93,
      "height": 153,
      "kind": "chip",
      "code": "16C",
      "type": "MC4007",
      "readBy": "a person, 2026-12-24",
      "score": 0.442,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual decoder MC4007; no type at this half, typed from the other parts of the row and the parts list (7 pk MC4007 in the parts list)",
      "found": {
        "x": 265,
        "y": 1778,
        "width": 82,
        "height": 288
      }
    },
    {
      "source": 1,
      "x": 255,
      "y": 896,
      "width": 91,
      "height": 152,
      "kind": "chip",
      "code": "18C",
      "type": "MC4007",
      "readBy": "a person, 2026-12-24",
      "score": 0.488,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual decoder MC4007; no type at this half, typed from the other parts of the row and the parts list (7 pk MC4007 in the parts list)",
      "found": {
        "x": 262,
        "y": 845,
        "width": 81,
        "height": 265
      }
    },
    {
      "source": 1,
      "x": 1801,
      "y": 1367,
      "width": 94,
      "height": 150,
      "kind": "chip",
      "code": "8C",
      "type": "MC4007",
      "readBy": "a person, 2026-12-24",
      "score": 0.416,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual decoder MC4007; no type at this half, typed from the other parts of the row and the parts list (7 pk MC4007 in the parts list)",
      "found": {
        "x": 1807,
        "y": 1328,
        "width": 87,
        "height": 228
      }
    },
    {
      "source": 1,
      "x": 1235,
      "y": 1133,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "12A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.352,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 1236,
        "y": 1132,
        "width": 66,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 1234,
      "y": 1605,
      "width": 63,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "12A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.446,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 1238,
        "y": 1603,
        "width": 61,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 1235,
      "y": 1368,
      "width": 63,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "12B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.371,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 1238,
        "y": 1368,
        "width": 63,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2798,
      "y": 1576,
      "width": 47,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.558,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (1 pk 7437)",
      "found": {
        "x": 2788,
        "y": 1573,
        "width": 60,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1237,
      "y": 1841,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "12B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.447,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 1239,
        "y": 1841,
        "width": 61,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2015,
      "y": 1838,
      "width": 62,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "8B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.388,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 2017,
        "y": 1842,
        "width": 58,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 463,
      "y": 1132,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "16A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.446,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 465,
        "y": 1137,
        "width": 59,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2013,
      "y": 423,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "10B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.393,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 2019,
        "y": 426,
        "width": 54,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2410,
      "y": 424,
      "width": 65,
      "height": 52,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.352,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over a switch lever; switches are not boxed"
    },
    {
      "source": 1,
      "x": 316,
      "y": 2290,
      "width": 61,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "6A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.449,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "spare three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 321,
        "y": 2292,
        "width": 57,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2646,
      "y": 1589,
      "width": 46,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.673,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (1 pk 7437)",
      "found": {
        "x": 2641,
        "y": 1590,
        "width": 51,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 462,
      "y": 1601,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "16A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.404,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 470,
        "y": 1604,
        "width": 55,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 463,
      "y": 660,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "18A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.445,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 466,
        "y": 666,
        "width": 57,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 886,
      "y": 1852,
      "width": 73,
      "height": 43,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over a switch lever; switches are not boxed"
    },
    {
      "source": 1,
      "x": 462,
      "y": 1367,
      "width": 63,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "16B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 466,
        "y": 1371,
        "width": 57,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2014,
      "y": 897,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "10B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.491,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 2019,
        "y": 900,
        "width": 53,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 110,
      "y": 1374,
      "width": 65,
      "height": 48,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.506,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over a switch lever; switches are not boxed"
    },
    {
      "source": 1,
      "x": 105,
      "y": 427,
      "width": 67,
      "height": 46,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.505,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over a switch lever; switches are not boxed"
    },
    {
      "source": 1,
      "x": 2765,
      "y": 423,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "6B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.38,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 2771,
        "y": 425,
        "width": 54,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1659,
      "y": 430,
      "width": 64,
      "height": 48,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.474,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over a switch lever; switches are not boxed"
    },
    {
      "source": 1,
      "x": 110,
      "y": 902,
      "width": 64,
      "height": 48,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.728,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over a switch lever; switches are not boxed"
    },
    {
      "source": 1,
      "x": 2014,
      "y": 660,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "10A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.515,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 2020,
        "y": 664,
        "width": 52,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2764,
      "y": 185,
      "width": 64,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "6A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.458,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 2772,
        "y": 189,
        "width": 52,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 462,
      "y": 185,
      "width": 63,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "18A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.543,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 468,
        "y": 190,
        "width": 52,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1235,
      "y": 661,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "14A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.362,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 1260,
        "y": 665,
        "width": 51,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2013,
      "y": 1366,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "8B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.32,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 2022,
        "y": 1368,
        "width": 49,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 733,
      "y": 2291,
      "width": 55,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.448,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (1 pk 7437)",
      "found": {
        "x": 727,
        "y": 2300,
        "width": 54,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 523,
      "y": 2171,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "6B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.445,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "spare three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 527,
        "y": 2179,
        "width": 53,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1658,
      "y": 1376,
      "width": 64,
      "height": 45,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.377,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over a switch lever; switches are not boxed"
    },
    {
      "source": 1,
      "x": 463,
      "y": 423,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "18B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.428,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 468,
        "y": 430,
        "width": 52,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 316,
      "y": 2170,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "6A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.472,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "spare three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 323,
        "y": 2174,
        "width": 52,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1660,
      "y": 1848,
      "width": 62,
      "height": 46,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.476,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over a switch lever; switches are not boxed"
    },
    {
      "source": 1,
      "x": 2012,
      "y": 1131,
      "width": 64,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "8A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.426,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 2037,
        "y": 1136,
        "width": 49,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 113,
      "y": 1846,
      "width": 58,
      "height": 49,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.706,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over a switch lever; switches are not boxed"
    },
    {
      "source": 1,
      "x": 462,
      "y": 898,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "18B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.438,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 468,
        "y": 903,
        "width": 52,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 463,
      "y": 1838,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "16B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.427,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 485,
        "y": 1843,
        "width": 50,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 523,
      "y": 2290,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "6B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.396,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "spare three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 528,
        "y": 2300,
        "width": 52,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 731,
      "y": 2171,
      "width": 44,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.563,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (1 pk 7437)",
      "found": {
        "x": 730,
        "y": 2178,
        "width": 47,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1234,
      "y": 186,
      "width": 63,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "14A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.558,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 1245,
        "y": 191,
        "width": 48,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1661,
      "y": 910,
      "width": 64,
      "height": 41,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.427,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over a switch lever; switches are not boxed"
    },
    {
      "source": 1,
      "x": 2013,
      "y": 1601,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "8A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.366,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 2038,
        "y": 1607,
        "width": 48,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1236,
      "y": 424,
      "width": 61,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "14B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.315,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 1260,
        "y": 429,
        "width": 45,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2013,
      "y": 185,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "10A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.541,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 2022,
        "y": 193,
        "width": 49,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1235,
      "y": 898,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "14B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.396,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 1259,
        "y": 904,
        "width": 47,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2409,
      "y": 1515,
      "width": 52,
      "height": 46,
      "kind": "gate",
      "gate": "not",
      "score": 0.378,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over a switch lever; switches are not boxed"
    },
    {
      "source": 1,
      "x": 2013,
      "y": 1959,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.399,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 2044,
        "y": 1960,
        "width": 35,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2014,
      "y": 1249,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 2043,
        "y": 1256,
        "width": 38,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 896,
      "y": 1383,
      "width": 59,
      "height": 39,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.358,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over a switch lever; switches are not boxed"
    },
    {
      "source": 1,
      "x": 2015,
      "y": 1016,
      "width": 60,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.446,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 2040,
        "y": 1022,
        "width": 38,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1236,
      "y": 780,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "14A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.546,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 1264,
        "y": 786,
        "width": 36,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1236,
      "y": 1251,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.455,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 1264,
        "y": 1255,
        "width": 37,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 465,
      "y": 1721,
      "width": 60,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "16A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.346,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 491,
        "y": 1732,
        "width": 38,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1236,
      "y": 1016,
      "width": 61,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "14B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.44,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 1266,
        "y": 1021,
        "width": 33,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2766,
      "y": 303,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 2800,
        "y": 317,
        "width": 36,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 464,
      "y": 542,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.344,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 493,
        "y": 551,
        "width": 34,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1236,
      "y": 1485,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.409,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 1265,
        "y": 1491,
        "width": 34,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1235,
      "y": 543,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "14B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.362,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 1267,
        "y": 550,
        "width": 32,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 463,
      "y": 304,
      "width": 61,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.431,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 493,
        "y": 316,
        "width": 35,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2013,
      "y": 304,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.374,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 2044,
        "y": 315,
        "width": 34,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 462,
      "y": 1015,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 493,
        "y": 1025,
        "width": 35,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 463,
      "y": 1249,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "16A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 492,
        "y": 1257,
        "width": 35,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 2013,
      "y": 1483,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.426,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 2046,
        "y": 1490,
        "width": 31,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 464,
      "y": 779,
      "width": 61,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.505,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 493,
        "y": 788,
        "width": 33,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2767,
      "y": 541,
      "width": 61,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 2798,
        "y": 552,
        "width": 33,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1235,
      "y": 305,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "14A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.349,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 1265,
        "y": 317,
        "width": 34,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1237,
      "y": 1721,
      "width": 61,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.397,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 1264,
        "y": 1735,
        "width": 36,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 2015,
      "y": 541,
      "width": 60,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.405,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 2047,
        "y": 553,
        "width": 30,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1238,
      "y": 1959,
      "width": 60,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.382,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 1267,
        "y": 1969,
        "width": 30,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 462,
      "y": 1483,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "16B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 497,
        "y": 1505,
        "width": 34,
        "height": 42
      }
    },
    {
      "source": 1,
      "x": 464,
      "y": 1958,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "16B",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0.458,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)",
      "found": {
        "x": 498,
        "y": 1967,
        "width": 26,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 256,
      "y": 423,
      "width": 91,
      "height": 152,
      "kind": "chip",
      "code": "18C",
      "type": "MC4007",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of the dual decoder MC4007, MC4007 written under the box"
    },
    {
      "source": 1,
      "x": 1026,
      "y": 424,
      "width": 94,
      "height": 153,
      "kind": "chip",
      "code": "14C",
      "type": "MC4007",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of the dual decoder MC4007, MC4007 written under the box"
    },
    {
      "source": 1,
      "x": 1026,
      "y": 898,
      "width": 92,
      "height": 151,
      "kind": "chip",
      "code": "14C",
      "type": "MC4007",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of the dual decoder MC4007; no type at this half, typed from the other parts of the row and the parts list (7 pk MC4007 in the parts list)"
    },
    {
      "source": 1,
      "x": 1027,
      "y": 1368,
      "width": 92,
      "height": 150,
      "kind": "chip",
      "code": "12C",
      "type": "MC4007",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of the dual decoder MC4007; no type at this half, typed from the other parts of the row and the parts list (7 pk MC4007 in the parts list)"
    },
    {
      "source": 1,
      "x": 1802,
      "y": 423,
      "width": 93,
      "height": 152,
      "kind": "chip",
      "code": "10C",
      "type": "MC4007",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of the dual decoder MC4007, MC4007 written under the box"
    },
    {
      "source": 1,
      "x": 2558,
      "y": 421,
      "width": 92,
      "height": 153,
      "kind": "chip",
      "code": "6C",
      "type": "MC4007",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of the dual decoder MC4007, MC4007 written under the box"
    },
    {
      "source": 1,
      "x": 939,
      "y": 2170,
      "width": 92,
      "height": 151,
      "kind": "chip",
      "code": "6C",
      "type": "MC4007",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "spare half of the dual decoder MC4007 drawn without position code and type; the parts list has 7 pk MC4007 = 14 halves, the 13 used ones are 18C, 16C, 14C, 12C, 10C, 8C (two each) and one 6C, and the pins 6, 7, 5 and 4, 3, 2, 1 are those of the second half, so this is the second half of 6C"
    },
    {
      "source": 1,
      "x": 2014,
      "y": 779,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "code": "10A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: buffer; three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)"
    },
    {
      "source": 1,
      "x": 2015,
      "y": 1721,
      "width": 61,
      "height": 63,
      "kind": "gate",
      "code": "8A",
      "type": "74125",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: buffer; three-state bus driver gate; no type at the symbol, typed from the parts list (14 pk 74125, also written DM 8093)"
    }
  ]
}
