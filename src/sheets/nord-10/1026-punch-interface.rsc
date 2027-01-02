{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 15,
    "modified": "2027-01-02T01:16:50Z"
  },
  "sheet": {
    "id": "2A26",
    "title": "PUNCH INTERFACE",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 33
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list printed on the page: 2 pk 7402, 2 74S04, 2 7408, 1 7430, 1 7432, 1 7438, 2 7474, 1 7486, 1 74123, 2 74153, 1 74155, 2 74157, 1 74S157, 2 74175, 1 74132, 3 8831; 25 pk. The parts above add up to this list, every type and count.\nsheet 1: Types from the parts list and the symbol shape (no type printed at the symbol): 10A eight-input plain box = the one 7430; 8A boxes with an equals mark = the one 7486; 12A and 2B boxes with a triangle half = the two 7408; 4A boxes with an X half and a triangle half = the one 7432; 14A and 16A boxes with an X = the two 7402; 6C box with a second bar and a pointed end = the one 7438; 4B and 12B boxes with a triangle = the two 74S04 (one 4B gate has an S printed under it); 18A plain boxes with a bar over and under = the one 74132. 18C prints only 123 in its two boxes = the one 74123. The pin numbers printed at every one of these fit the catalogue pinout of the type.\nsheet 1: Resistor and capacitor pins: pin 1 is the end named first in its note below, pin 2 the other end. The drawing prints no pin numbers for them.\nsheet 1: R-14B-1: 1k from +5V (pin 1) to the signal H (pin 2), drawn alone in the middle of the page; it is named after 14B, one of the chips whose H input it feeds. R-6A-1: 1k from +5V (pin 1) to 6A pin 1 (pin 2).\nsheet 1: 4C: only one half of the 7474 is drawn (pins 1-6). Pin 1 clear = CL~, pin 3 clock = BUSYCL_1, pin 2 D = GND, pin 4 preset = WACT~, pin 6 = BUSY~, pin 5 = BUSY_1.\nsheet 1: The wire of 12B pin 4 has a dot before 18A pin 4, with a branch down to a flag named CW_1.\nsheet 1: TEST is printed with no level digit, at 10B pin 5 and at 18B pin 1.\nsheet 1: INTRFT_1 (10B pin 9) is a flag used nowhere else on the page.\nsheet 1: LEN, LN0, LN1, LN2: printed with no level digit at the second input of each 8A gate; the wire ends at the name, nothing else on the page carries these names. The fourth is lettered so that it can be read LH2 or LN2; it is written LN2 after LN0 and LN1 beside it.\nsheet 1: 10A: the pin numbers down the left side are 12, 5, 6, 4, 3, 2, 1, 11. The third is lettered between a 5 and a 6; the 5 is clear on the line above and 6 is the only input of the 7430 not printed elsewhere, so pin 6 is on the inferred line.\nsheet 1: The name at circle 55 is lettered BNCL with level digit 0; the bus catalogue names pin 55 BMCL. The net keeps the name as drawn.\nsheet 1: One 4B inverter (pins 1, 2) and one 6C gate (pins 5, 4, 6) are drawn alone with short open stubs: spare gates.\nsheet 1: Circle 7 has no name printed; its wire goes to 8B pin 1 (select) and 4A pin 1. Circle 9 has no name printed; one wire joins it to circle 8 OUTGRANT~ and to nothing else.\nsheet 1: The wire of 8B pin 9 has a dot: branches up to a flag INT_1, to 4B pin 5, and down to 4A pin 2. 8B pin 11 is a separate short line with the name INT_1.\nsheet 1: IDENT0~ to IDENT7~: each is a name at one multiplexer input and nowhere else on the page; no strap, switch or source is drawn for them.\nsheet 1: The wires of 8C pin 5 (BD1~), 10C pin 5 (BD5~), 10C pin 13 (BD6~) and 10C pin 11 (BD7~) each have a dot and a branch to a flag with NO name printed. The registers 14B and 16B take BD1~, BD5~, BD6~ and BD7~ by name (level digit 0) at their D inputs; those join by the name at the circles.\nsheet 1: 14B and 16B: the output pins used are 14B 3, 7, 11, 14 and 16B 3, 7, 10, 15, with a 0 or 1 printed inside the box at each (14B: 0, 1, 0, 0; 16B: 0, 1, 1, 1). Bits 1, 5, 6, 7 are clocked from the bus line with level digit 0 and taken from the true output, the others from the line with level digit 1 and the inverted output.\nsheet 1: One vertical wire carries DATEN~ from the name at the bottom up to the second input of all eight NOR gates (dots at 14A pins 3, 12, 9 and 16A pins 6, 3, 12, 9; a corner at 14A pin 6) and to 12B pin 9. The DA wires to 14A pin 2 and 16A pins 5, 2, 11, 8 cross it with no dot.\nsheet 1: 12B pin 8 goes to circle 93 named SPROCKET CH.9 and, from a dot, to circle 75 named START: one wire, two names. CH.1 to CH.8, SPROCKET CH.9 and START have no level digit.\nsheet 1: Between 16A pin 9 and DATEN~ the vertical wire has two more dots with nothing joined to them, and beside them a loose dot with the text GND. No line goes from that dot or text to anything. OPEN: what it marks (it looks like the rest of a change to the drawing).\nsheet 1: 18C: two boxes, each with 123 printed; the upper one prints 1,3 ms (pins 14, 15, 2, 1, 4), the lower one 13 ms (pins 6, 7, 10, 9, 12). C-18C-1 0,1 uF between pins 14 (its pin 1) and 15; R-18C-1 39k from pin 15 (its pin 1). C-18C-2 1 uF between pins 6 (its pin 1) and 7; R-18C-2 39k from pin 7 (its pin 1). The clear pins 3 and 11 and the outputs 13 and 5 are not on the drawing.\nsheet 1: The far end of each 39k resistor is a bare bar with no text (the upper one has a pen stroke running on to the right). The same bar is drawn with the text +5V at the two 1k resistors on this page, so the two ends are placed on +5V as inferred.\nsheet 1: 18B pins 14 and 13: the wire from 18A pin 8 comes up the left side of a small box and turns in at its top to pin 14; the wire from 18C pin 12 comes in from the left, crosses that wire with no dot and goes on as the bottom of the small box to pin 13. They are kept apart: joined they would tie the outputs 18A pin 8 and 18C pin 12 together.\nsheet 1: From the dot that joins 18A pins 9 and 10 (fed by 18A pin 11) a wire goes up and to the right and ends in a dot in open paper, about 25 pixels short of the wire of 18A pin 8, which has two dots of its own there with nothing joined. Drawn not touching; not joined. OPEN: what it was (it looks like the rest of a change to the drawing).\nsheet 1: PR_1 is printed above circle 95. R-18A-1 220 ohm from circle 95 (its pin 1) to 18A pins 12 and 13 (joined by two dots); C-18A-1 2,2 uF from that point (its pin 1) to a ground symbol, drawn as a polarised capacitor.\nsheet 1: Circles 74, 76, 78, 80, 82, 84, 86, 88, 90, 92, 94 are all on one rail that ends in a ground symbol.\nsheet 1: C-8B-1 and C-8B-2 100 pF from 8B pins 4 and 12 (their pin 1) to ground; C-12A-1 1000 pF from 12A pin 6 to ground; C-2B-1 1000 pF from 2B pin 11 to ground.\nsheet 1: Ground is drawn as the text GND at chip inputs and as ground symbols at 8B pin 15, 16C pin 15, 18B pin 15 and the capacitors; all are written GND. No supply pins of the chips are drawn on this page; none are written.\nPins drawn as unconnected stubs: 4B.1 4B.2 6C.4 6C.5 6C.6"
  },
  "parts": [
    {
      "ref": "10B",
      "type": "7474",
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
      "ref": "14B",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "74S157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "74155",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "7486",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "74132",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "7438",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "74S04",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "74S04",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-12A-1",
      "type": "C",
      "confidence": "read",
      "value": "1000PF",
      "page": "1"
    },
    {
      "ref": "C-18A-1",
      "type": "C",
      "confidence": "read",
      "value": "2.2UF",
      "page": "1"
    },
    {
      "ref": "C-18C-1",
      "type": "C",
      "confidence": "read",
      "value": "0.1UF",
      "page": "1"
    },
    {
      "ref": "C-18C-2",
      "type": "C",
      "confidence": "read",
      "value": "1UF",
      "page": "1"
    },
    {
      "ref": "C-2B-1",
      "type": "C",
      "confidence": "read",
      "value": "1000PF",
      "page": "1"
    },
    {
      "ref": "C-8B-1",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-8B-2",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "R-14B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-18A-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-18C-1",
      "type": "R",
      "confidence": "read",
      "value": "39KOHM",
      "page": "1"
    },
    {
      "ref": "R-18C-2",
      "type": "R",
      "confidence": "read",
      "value": "39KOHM",
      "page": "1"
    },
    {
      "ref": "R-6A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "12A/11",
      "part": "12A",
      "kind": "and",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "12A/8",
      "part": "12A",
      "kind": "and",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12A/6",
      "part": "12A",
      "kind": "and",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12A/3",
      "part": "12A",
      "kind": "and",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "2B/11",
      "part": "2B",
      "kind": "and",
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
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4A/6",
      "part": "4A",
      "kind": "or",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4A/3",
      "part": "4A",
      "kind": "or",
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
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "4B/10",
      "part": "4B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "4B/6",
      "part": "4B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4B/4",
      "part": "4B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "4B/8",
      "part": "4B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4B/2",
      "part": "4B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "12B/4",
      "part": "12B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "12B/12",
      "part": "12B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "12B/6",
      "part": "12B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12B/2",
      "part": "12B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "12B/10",
      "part": "12B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "12B/8",
      "part": "12B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "18A/6",
      "part": "18A",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "18A/3",
      "part": "18A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "18A/11",
      "part": "18A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "18A/8",
      "part": "18A",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8A/3",
      "part": "8A",
      "kind": "other",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "8A/6",
      "part": "8A",
      "kind": "other",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8A/8",
      "part": "8A",
      "kind": "other",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8A/11",
      "part": "8A",
      "kind": "other",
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
      "kind": "nand",
      "inputs": [
        12,
        5,
        6,
        4,
        3,
        2,
        1,
        11
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6C/3",
      "part": "6C",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "6C/6",
      "part": "6C",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "14A/4",
      "part": "14A",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "14A/1",
      "part": "14A",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "14A/13",
      "part": "14A",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "14A/10",
      "part": "14A",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "16A/4",
      "part": "16A",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "16A/1",
      "part": "16A",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "16A/13",
      "part": "16A",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "16A/10",
      "part": "16A",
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
      "name": "BA0",
      "active": "low",
      "printed": "BA0~",
      "pins": [
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "6A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA1",
      "active": "low",
      "printed": "BA1~",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "6A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "6A.15",
          "confidence": "read"
        },
        {
          "at": "6A.14",
          "confidence": "read"
        },
        {
          "at": "4C.2",
          "confidence": "read"
        },
        {
          "at": "C-12A-1.2",
          "confidence": "read"
        },
        {
          "at": "C-8B-1.2",
          "confidence": "read"
        },
        {
          "at": "C-8B-2.2",
          "confidence": "read"
        },
        {
          "at": "8B.15",
          "confidence": "read"
        },
        {
          "at": "6B.7",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "16C.15",
          "confidence": "read"
        },
        {
          "at": "12C.6",
          "confidence": "read"
        },
        {
          "at": "12C.10",
          "confidence": "read"
        },
        {
          "at": "12C.1",
          "confidence": "read"
        },
        {
          "at": "12C.15",
          "confidence": "read"
        },
        {
          "at": "14C.6",
          "confidence": "read"
        },
        {
          "at": "14C.10",
          "confidence": "read"
        },
        {
          "at": "14C.1",
          "confidence": "read"
        },
        {
          "at": "14C.15",
          "confidence": "read"
        },
        {
          "at": "C-2B-1.2",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        },
        {
          "at": "8C.7",
          "confidence": "read"
        },
        {
          "at": "8C.9",
          "confidence": "read"
        },
        {
          "at": "8C.15",
          "confidence": "read"
        },
        {
          "at": "10C.1",
          "confidence": "read"
        },
        {
          "at": "10C.7",
          "confidence": "read"
        },
        {
          "at": "10C.9",
          "confidence": "read"
        },
        {
          "at": "10C.15",
          "confidence": "read"
        },
        {
          "at": "18B.15",
          "confidence": "read"
        },
        {
          "at": "C-18A-1.2",
          "confidence": "read"
        },
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "P.78",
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
      "name": "DEQL",
      "active": "low",
      "printed": "DEQL~",
      "pins": [
        {
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "10A.8",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_1",
      "active": "none",
      "pins": [
        {
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "R-6A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-6A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-14B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-18C-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-18C-2.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "BAINT",
      "active": "low",
      "printed": "BAINT~",
      "pins": [
        {
          "at": "6A.12",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_7",
      "active": "none",
      "pins": [
        {
          "at": "6A.7",
          "confidence": "read"
        },
        {
          "at": "12B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CW",
      "active": "high",
      "pins": [
        {
          "at": "12B.4",
          "confidence": "read"
        },
        {
          "at": "18A.4",
          "confidence": "read"
        },
        {
          "at": "10B.11",
          "confidence": "read"
        },
        {
          "at": "10B.3",
          "confidence": "read"
        },
        {
          "at": "18A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD2",
      "active": "high",
      "pins": [
        {
          "at": "18A.5",
          "confidence": "read"
        },
        {
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "14B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WACT",
      "active": "low",
      "printed": "WACT~",
      "pins": [
        {
          "at": "18A.6",
          "confidence": "read"
        },
        {
          "at": "4C.4",
          "confidence": "read"
        },
        {
          "at": "18C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR",
      "active": "low",
      "printed": "SR~",
      "pins": [
        {
          "at": "6A.6",
          "confidence": "read"
        },
        {
          "at": "12A.10",
          "confidence": "read"
        },
        {
          "at": "12C.14",
          "confidence": "read"
        },
        {
          "at": "14C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW",
      "active": "low",
      "printed": "DW~",
      "pins": [
        {
          "at": "6A.5",
          "confidence": "read"
        },
        {
          "at": "14B.9",
          "confidence": "read"
        },
        {
          "at": "16B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DR",
      "active": "low",
      "printed": "DR~",
      "pins": [
        {
          "at": "6A.4",
          "confidence": "read"
        },
        {
          "at": "18B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CL",
      "active": "low",
      "printed": "CL~",
      "pins": [
        {
          "at": "4C.1",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        },
        {
          "at": "12A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BUSYCL",
      "active": "high",
      "pins": [
        {
          "at": "4C.3",
          "confidence": "read"
        },
        {
          "at": "18B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BUSY",
      "active": "low",
      "printed": "BUSY~",
      "pins": [
        {
          "at": "4C.6",
          "confidence": "read"
        },
        {
          "at": "14C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BUSY",
      "active": "high",
      "pins": [
        {
          "at": "4C.5",
          "confidence": "read"
        },
        {
          "at": "4A.4",
          "confidence": "read"
        },
        {
          "at": "14C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TDR",
      "active": "low",
      "printed": "TDR~",
      "pins": [
        {
          "at": "12A.9",
          "confidence": "read"
        },
        {
          "at": "12A.5",
          "confidence": "read"
        },
        {
          "at": "12C.2",
          "confidence": "read"
        },
        {
          "at": "14C.2",
          "confidence": "read"
        },
        {
          "at": "18B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TDRSR",
      "active": "low",
      "printed": "TDRSR~",
      "pins": [
        {
          "at": "12A.8",
          "confidence": "read"
        },
        {
          "at": "8B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDR",
      "active": "low",
      "printed": "IDR~",
      "pins": [
        {
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "12A.12",
          "confidence": "read"
        },
        {
          "at": "8B.4",
          "confidence": "read"
        },
        {
          "at": "C-8B-1.1",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDRTDR",
      "active": "low",
      "printed": "IDRTDR~",
      "pins": [
        {
          "at": "12A.6",
          "confidence": "read"
        },
        {
          "at": "C-12A-1.1",
          "confidence": "read"
        },
        {
          "at": "10C.2",
          "confidence": "read"
        },
        {
          "at": "10C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_11",
      "active": "none",
      "pins": [
        {
          "at": "12A.11",
          "confidence": "read"
        },
        {
          "at": "10B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD0",
      "active": "high",
      "pins": [
        {
          "at": "10B.12",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        },
        {
          "at": "14B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "10B.4",
          "confidence": "read"
        },
        {
          "at": "R-14B-1.2",
          "confidence": "read"
        },
        {
          "at": "8B.3",
          "confidence": "read"
        },
        {
          "at": "12C.12",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        },
        {
          "at": "18C.2",
          "confidence": "read"
        },
        {
          "at": "18C.10",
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
      "name": "INTRFT",
      "active": "low",
      "printed": "INTRFT~",
      "pins": [
        {
          "at": "10B.8",
          "confidence": "read"
        },
        {
          "at": "4A.5",
          "confidence": "read"
        },
        {
          "at": "12C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INTRFT",
      "active": "high",
      "pins": [
        {
          "at": "10B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD3",
      "active": "high",
      "pins": [
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        },
        {
          "at": "14B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TEST",
      "active": "high",
      "pins": [
        {
          "at": "10B.5",
          "confidence": "read"
        },
        {
          "at": "18B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA2",
      "active": "low",
      "printed": "BA2~",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LEN",
      "active": "high",
      "pins": [
        {
          "at": "8A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_3",
      "active": "none",
      "pins": [
        {
          "at": "8A.3",
          "confidence": "read"
        },
        {
          "at": "10A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA3",
      "active": "low",
      "printed": "BA3~",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "8A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LN0",
      "active": "high",
      "pins": [
        {
          "at": "8A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_6",
      "active": "none",
      "pins": [
        {
          "at": "8A.6",
          "confidence": "read"
        },
        {
          "at": "10A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA4",
      "active": "low",
      "printed": "BA4~",
      "pins": [
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "8A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LN1",
      "active": "high",
      "pins": [
        {
          "at": "8A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_8",
      "active": "none",
      "pins": [
        {
          "at": "8A.8",
          "confidence": "read"
        },
        {
          "at": "10A.6",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "BA5",
      "active": "low",
      "printed": "BA5~",
      "pins": [
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LN2",
      "active": "high",
      "pins": [
        {
          "at": "8A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_11",
      "active": "none",
      "pins": [
        {
          "at": "8A.11",
          "confidence": "read"
        },
        {
          "at": "10A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA6",
      "active": "low",
      "printed": "BA6~",
      "pins": [
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "10A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA7",
      "active": "low",
      "printed": "BA7~",
      "pins": [
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA9",
      "active": "low",
      "printed": "BA9~",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "10A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA8",
      "active": "low",
      "printed": "BA8~",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "4A.12",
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
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "4A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_11",
      "active": "none",
      "pins": [
        {
          "at": "4A.11",
          "confidence": "read"
        },
        {
          "at": "4B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_8",
      "active": "none",
      "pins": [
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
      "name": "BD4",
      "active": "high",
      "pins": [
        {
          "at": "18A.1",
          "confidence": "read"
        },
        {
          "at": "12B.10",
          "confidence": "read"
        },
        {
          "at": "16B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_3",
      "active": "none",
      "pins": [
        {
          "at": "18A.3",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BNCL",
      "active": "low",
      "printed": "BNCL~",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INTW",
      "active": "low",
      "printed": "INTW~",
      "pins": [
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_4",
      "active": "none",
      "pins": [
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "6C.2",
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
          "at": "6C.3",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_8",
      "active": "none",
      "pins": [
        {
          "at": "4A.8",
          "confidence": "read"
        },
        {
          "at": "4B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_10",
      "active": "none",
      "pins": [
        {
          "at": "4B.10",
          "confidence": "read"
        },
        {
          "at": "8B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT",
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
          "at": "4B.5",
          "confidence": "read"
        },
        {
          "at": "4A.2",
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
          "at": "8B.2",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        },
        {
          "at": "8B.14",
          "confidence": "read"
        },
        {
          "at": "4B.6",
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
          "at": "8B.7",
          "confidence": "read"
        },
        {
          "at": "6B.6",
          "confidence": "read"
        },
        {
          "at": "2B.12",
          "confidence": "read"
        },
        {
          "at": "2B.13",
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
          "at": "8B.12",
          "confidence": "read"
        },
        {
          "at": "C-8B-2.1",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        },
        {
          "at": "6B.2",
          "confidence": "read"
        },
        {
          "at": "6B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "P_7",
      "active": "none",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OUTIDENT",
      "active": "low",
      "printed": "OUTIDENT~",
      "pins": [
        {
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OUTGRANT",
      "active": "low",
      "printed": "OUTGRANT~",
      "pins": [
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "P.8",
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
          "at": "6B.3",
          "confidence": "read"
        },
        {
          "at": "P.23",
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
          "at": "6B.5",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT4",
      "active": "low",
      "printed": "IDENT4~",
      "pins": [
        {
          "at": "16C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA4",
      "active": "low",
      "printed": "DA4~",
      "pins": [
        {
          "at": "16C.3",
          "confidence": "read"
        },
        {
          "at": "16B.3",
          "confidence": "read"
        },
        {
          "at": "16A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SDA4",
      "active": "low",
      "printed": "SDA4~",
      "pins": [
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "10C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT5",
      "active": "low",
      "printed": "IDENT5~",
      "pins": [
        {
          "at": "16C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA5",
      "active": "low",
      "printed": "DA5~",
      "pins": [
        {
          "at": "16C.6",
          "confidence": "read"
        },
        {
          "at": "16B.7",
          "confidence": "read"
        },
        {
          "at": "16A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SDA5",
      "active": "low",
      "printed": "SDA5~",
      "pins": [
        {
          "at": "16C.7",
          "confidence": "read"
        },
        {
          "at": "10C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT6",
      "active": "low",
      "printed": "IDENT6~",
      "pins": [
        {
          "at": "16C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA6",
      "active": "low",
      "printed": "DA6~",
      "pins": [
        {
          "at": "16C.13",
          "confidence": "read"
        },
        {
          "at": "16B.10",
          "confidence": "read"
        },
        {
          "at": "16A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SDA6",
      "active": "low",
      "printed": "SDA6~",
      "pins": [
        {
          "at": "16C.12",
          "confidence": "read"
        },
        {
          "at": "10C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT7",
      "active": "low",
      "printed": "IDENT7~",
      "pins": [
        {
          "at": "16C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA7",
      "active": "low",
      "printed": "DA7~",
      "pins": [
        {
          "at": "16C.10",
          "confidence": "read"
        },
        {
          "at": "16B.15",
          "confidence": "read"
        },
        {
          "at": "16A.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SDA7",
      "active": "low",
      "printed": "SDA7~",
      "pins": [
        {
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "10C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA0",
      "active": "low",
      "printed": "DA0~",
      "pins": [
        {
          "at": "12C.5",
          "confidence": "read"
        },
        {
          "at": "14B.3",
          "confidence": "read"
        },
        {
          "at": "14A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT0",
      "active": "low",
      "printed": "IDENT0~",
      "pins": [
        {
          "at": "12C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA1",
      "active": "low",
      "printed": "DA1~",
      "pins": [
        {
          "at": "12C.11",
          "confidence": "read"
        },
        {
          "at": "14B.7",
          "confidence": "read"
        },
        {
          "at": "14A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT1",
      "active": "low",
      "printed": "IDENT1~",
      "pins": [
        {
          "at": "12C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SDA0",
      "active": "low",
      "printed": "SDA0~",
      "pins": [
        {
          "at": "12C.7",
          "confidence": "read"
        },
        {
          "at": "8C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SDA1",
      "active": "low",
      "printed": "SDA1~",
      "pins": [
        {
          "at": "12C.9",
          "confidence": "read"
        },
        {
          "at": "8C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA2",
      "active": "low",
      "printed": "DA2~",
      "pins": [
        {
          "at": "14C.5",
          "confidence": "read"
        },
        {
          "at": "14B.11",
          "confidence": "read"
        },
        {
          "at": "14A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT2",
      "active": "low",
      "printed": "IDENT2~",
      "pins": [
        {
          "at": "14C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA3",
      "active": "low",
      "printed": "DA3~",
      "pins": [
        {
          "at": "14C.11",
          "confidence": "read"
        },
        {
          "at": "14B.14",
          "confidence": "read"
        },
        {
          "at": "14A.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT3",
      "active": "low",
      "printed": "IDENT3~",
      "pins": [
        {
          "at": "14C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SDA2",
      "active": "low",
      "printed": "SDA2~",
      "pins": [
        {
          "at": "14C.7",
          "confidence": "read"
        },
        {
          "at": "8C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SDA3",
      "active": "low",
      "printed": "SDA3~",
      "pins": [
        {
          "at": "14C.9",
          "confidence": "read"
        },
        {
          "at": "8C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEINPUT",
      "active": "low",
      "printed": "DEINPUT~",
      "pins": [
        {
          "at": "2B.11",
          "confidence": "read"
        },
        {
          "at": "C-2B-1.1",
          "confidence": "read"
        },
        {
          "at": "8C.2",
          "confidence": "read"
        },
        {
          "at": "8C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD0",
      "active": "low",
      "printed": "BD0~",
      "pins": [
        {
          "at": "8C.3",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD1",
      "active": "low",
      "printed": "BD1~",
      "pins": [
        {
          "at": "8C.5",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "14B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD2",
      "active": "low",
      "printed": "BD2~",
      "pins": [
        {
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD3",
      "active": "low",
      "printed": "BD3~",
      "pins": [
        {
          "at": "8C.11",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD4",
      "active": "low",
      "printed": "BD4~",
      "pins": [
        {
          "at": "10C.3",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "12B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD5",
      "active": "low",
      "printed": "BD5~",
      "pins": [
        {
          "at": "10C.5",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "16B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD6",
      "active": "low",
      "printed": "BD6~",
      "pins": [
        {
          "at": "10C.13",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "16B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD7",
      "active": "low",
      "printed": "BD7~",
      "pins": [
        {
          "at": "10C.11",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "16B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DATEN",
      "active": "low",
      "printed": "DATEN~",
      "pins": [
        {
          "at": "14A.6",
          "confidence": "read"
        },
        {
          "at": "14A.3",
          "confidence": "read"
        },
        {
          "at": "14A.12",
          "confidence": "read"
        },
        {
          "at": "14A.9",
          "confidence": "read"
        },
        {
          "at": "16A.6",
          "confidence": "read"
        },
        {
          "at": "16A.3",
          "confidence": "read"
        },
        {
          "at": "16A.12",
          "confidence": "read"
        },
        {
          "at": "16A.9",
          "confidence": "read"
        },
        {
          "at": "12B.9",
          "confidence": "read"
        },
        {
          "at": "18B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CH.1",
      "active": "high",
      "pins": [
        {
          "at": "14A.4",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CH.2",
      "active": "high",
      "pins": [
        {
          "at": "14A.1",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CH.3",
      "active": "high",
      "pins": [
        {
          "at": "14A.13",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CH.4",
      "active": "high",
      "pins": [
        {
          "at": "14A.10",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CH.5",
      "active": "high",
      "pins": [
        {
          "at": "16A.4",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CH.6",
      "active": "high",
      "pins": [
        {
          "at": "16A.1",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CH.7",
      "active": "high",
      "pins": [
        {
          "at": "16A.13",
          "confidence": "read"
        },
        {
          "at": "P.89",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CH.8",
      "active": "high",
      "pins": [
        {
          "at": "16A.10",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SPROCKET CH.9",
      "active": "high",
      "pins": [
        {
          "at": "12B.8",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "P.75",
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
          "at": "C-18C-1.1",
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
          "at": "C-18C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-18C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STBTS",
      "active": "low",
      "printed": "STBTS~",
      "pins": [
        {
          "at": "18C.4",
          "confidence": "read"
        },
        {
          "at": "18B.5",
          "confidence": "read"
        },
        {
          "at": "18C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_6",
      "active": "none",
      "pins": [
        {
          "at": "18C.6",
          "confidence": "read"
        },
        {
          "at": "C-18C-2.1",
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
          "at": "C-18C-2.2",
          "confidence": "read"
        },
        {
          "at": "R-18C-2.1",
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
          "at": "18B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_8",
      "active": "none",
      "pins": [
        {
          "at": "18A.8",
          "confidence": "read"
        },
        {
          "at": "18B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PR",
      "active": "high",
      "pins": [
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "R-18A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_12",
      "active": "none",
      "pins": [
        {
          "at": "R-18A-1.2",
          "confidence": "read"
        },
        {
          "at": "18A.12",
          "confidence": "read"
        },
        {
          "at": "18A.13",
          "confidence": "read"
        },
        {
          "at": "C-18A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_11",
      "active": "none",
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
          "at": "18A.10",
          "confidence": "read"
        }
      ]
    }
  ],
  "connectors": [
    {
      "ref": "P",
      "catalog": "nord10-io-card-backplane",
      "use": "the circled numbers: bus pins 6-55 (the names printed at them are the bus names of the catalogue file) and the card's own cable pins 74-95 to the punch (CH.1-CH.8, SPROCKET CH.9, START, PR, and the even pins 74-94 on ground)"
    }
  ],
  "board": {
    "number": "1026",
    "partNumber": "322025",
    "title": "Punch Interface",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Paper tape punch interface. Using interrupt level 10. Upto two interface cards can be installed. PAPER TAPE PUNCH",
    "printVersion": "IV",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "II",
        "eco": "3"
      },
      {
        "print": "IV",
        "eco": "_"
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322025.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322025.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322025.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322025.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322025.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322025.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322025.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322025.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322025.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322025.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322025.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322025.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1026-punch-interface-files/sources/2A26-p33.png",
      "title": "2A26 PUNCH INTERFACE (book page 33)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 33,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "1026-punch-interface-files/photos/322025-component-side-II.jpg",
      "side": "component",
      "version": "II",
      "caption": "Component side, PCB version II",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322025.html",
        "confidence": "read",
        "quote": "picture nd-322025-1.jpg on the board's page"
      },
      "chips": [
        {
          "x": 1077,
          "y": 536,
          "width": 125,
          "height": 319,
          "code": "8?",
          "print": "SN7486N 7102",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 819,
          "y": 527,
          "width": 119,
          "height": 369,
          "code": "6?",
          "print": "7248 SN74155N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1335,
          "y": 540,
          "width": 105,
          "height": 325,
          "code": "10?",
          "print": "7217 SN7430N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box was the lower part of the chip only - Claude, 2026-12-23"
        },
        {
          "x": 1580,
          "y": 540,
          "width": 105,
          "height": 330,
          "code": "12?",
          "print": "7402 SN7408N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box was the lower part of the chip only - Claude, 2026-12-23"
        },
        {
          "x": 555,
          "y": 535,
          "width": 110,
          "height": 335,
          "print": "7340 SN7432N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1835,
          "y": 540,
          "width": 100,
          "height": 330,
          "print": "7345 SN7402N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2095,
          "y": 540,
          "width": 100,
          "height": 330,
          "print": "7345 SN7402N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2350,
          "y": 535,
          "width": 100,
          "height": 330,
          "print": "7410 SN74132N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 300,
          "y": 1110,
          "width": 105,
          "height": 330,
          "print": "7402 SN7403N",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 555,
          "y": 1115,
          "width": 110,
          "height": 320,
          "print": "7231 SN74S04N",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 815,
          "y": 1110,
          "width": 105,
          "height": 360,
          "print": "DM8831N 320",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1070,
          "y": 1110,
          "width": 105,
          "height": 360,
          "print": "7344 SN74S157N",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1335,
          "y": 1105,
          "width": 105,
          "height": 330,
          "print": "7406 SN7474N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1580,
          "y": 1110,
          "width": 100,
          "height": 330,
          "print": "7231 SN74S04N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1830,
          "y": 1125,
          "width": 105,
          "height": 330,
          "print": "SN74175N 04 74",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2085,
          "y": 1125,
          "width": 105,
          "height": 330,
          "print": "SN74175N 04 74",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2345,
          "y": 1110,
          "width": 105,
          "height": 330,
          "print": "7344 SN74157N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 550,
          "y": 1780,
          "width": 120,
          "height": 330,
          "print": "7406 SN7474N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 810,
          "y": 1780,
          "width": 115,
          "height": 330,
          "print": "S7106 SN7438N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1065,
          "y": 1780,
          "width": 120,
          "height": 370,
          "print": "DM8831N 320",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1325,
          "y": 1770,
          "width": 110,
          "height": 370,
          "print": "DM8831N 320",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1555,
          "y": 1780,
          "width": 125,
          "height": 330,
          "print": "7348 SN74153N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1815,
          "y": 1780,
          "width": 125,
          "height": 330,
          "print": "7348 SN74153N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2080,
          "y": 1780,
          "width": 115,
          "height": 330,
          "print": "7344 SN74157N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2320,
          "y": 1790,
          "width": 135,
          "height": 320,
          "print": "7349 SN74123N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1026-punch-interface-files/photos/322025-solder-side-II.jpg",
      "side": "solder",
      "version": "II",
      "caption": "Solder side, PCB version II",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322025.html",
        "confidence": "read",
        "quote": "picture nd-322025-2.jpg on the board's page"
      }
    },
    {
      "file": "1026-punch-interface-files/photos/322025-component-side-IV-old.jpg",
      "side": "component",
      "version": "IV",
      "variant": "old",
      "caption": "Component side, PCB version IV, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322025.html",
        "confidence": "read",
        "quote": "picture nd-322025-3.jpg on the board's page"
      },
      "chips": [
        {
          "x": 150,
          "y": 353,
          "width": 167,
          "height": 170,
          "code": "1?",
          "state": "rejected",
          "comment": "capacitor - Claude, 2026-12-23"
        },
        {
          "x": 167,
          "y": 549,
          "width": 121,
          "height": 321,
          "code": "1?",
          "state": "rejected",
          "comment": "bare board, row of holes - Claude, 2026-12-23"
        },
        {
          "x": 2448,
          "y": 367,
          "width": 225,
          "height": 101,
          "code": "18?",
          "state": "rejected",
          "comment": "capacitors and resistor - Claude, 2026-12-23"
        },
        {
          "x": 2435,
          "y": 535,
          "width": 110,
          "height": 330,
          "code": "18?",
          "print": "SN74132N 75",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box was much too big - Claude, 2026-12-23"
        },
        {
          "x": 141,
          "y": 888,
          "width": 217,
          "height": 211,
          "code": "1?",
          "state": "rejected",
          "comment": "capacitor and transistor - Claude, 2026-12-23"
        },
        {
          "x": 1852,
          "y": 874,
          "width": 179,
          "height": 136,
          "code": "14?",
          "state": "rejected",
          "comment": "bare board and a transistor - Claude, 2026-12-23"
        },
        {
          "x": 2150,
          "y": 903,
          "width": 133,
          "height": 107,
          "code": "16?",
          "state": "rejected",
          "comment": "bare board and a transistor - Claude, 2026-12-23"
        },
        {
          "x": 1635,
          "y": 1115,
          "width": 110,
          "height": 335,
          "code": "15?",
          "print": "7414 SN74S04N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "huge box over many chips; kept the top-left one - Claude, 2026-12-23"
        },
        {
          "x": 575,
          "y": 530,
          "width": 110,
          "height": 340,
          "print": "9N32/7432 PCF7529",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 835,
          "y": 555,
          "width": 110,
          "height": 335,
          "print": "SN74155N 74 44",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1115,
          "y": 535,
          "width": 110,
          "height": 330,
          "print": "N7486A",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "print faint - Claude, 2026-12-23"
        },
        {
          "x": 1380,
          "y": 540,
          "width": 110,
          "height": 330,
          "print": "S7429 N7430A",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1635,
          "y": 535,
          "width": 110,
          "height": 335,
          "print": "SN7408N 75 37",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1890,
          "y": 535,
          "width": 110,
          "height": 330,
          "print": "9N02/7402 PCF7512",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2180,
          "y": 535,
          "width": 105,
          "height": 330,
          "print": "9N02/7402 PCF7512",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 305,
          "y": 1115,
          "width": 115,
          "height": 340,
          "print": "SN7408N 75 37",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 575,
          "y": 1115,
          "width": 115,
          "height": 340,
          "print": "7414 SN74S04N",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 845,
          "y": 1115,
          "width": 120,
          "height": 360,
          "print": "DS8831N 537",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1120,
          "y": 1140,
          "width": 105,
          "height": 335,
          "print": "SN74S157N 75 49",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1385,
          "y": 1115,
          "width": 110,
          "height": 340,
          "print": "9N74/7474PC QHF7514",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1890,
          "y": 1130,
          "width": 110,
          "height": 335,
          "print": "93175/74175 PCF7416",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2175,
          "y": 1130,
          "width": 110,
          "height": 335,
          "print": "93175/74175 PCF7416",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2435,
          "y": 1135,
          "width": 110,
          "height": 315,
          "print": "SN74157N 75 37",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 580,
          "y": 1785,
          "width": 120,
          "height": 335,
          "print": "9N74/7474PC QNF7514",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 850,
          "y": 1790,
          "width": 110,
          "height": 335,
          "print": "SN7438N F 7518",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1115,
          "y": 1785,
          "width": 115,
          "height": 370,
          "print": "DS8831N 537",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1365,
          "y": 1785,
          "width": 120,
          "height": 370,
          "print": "DS8831N 537",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1635,
          "y": 1795,
          "width": 110,
          "height": 335,
          "print": "SN74153N 75 00",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1900,
          "y": 1795,
          "width": 110,
          "height": 335,
          "print": "SN74153N 75 09",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2170,
          "y": 1795,
          "width": 115,
          "height": 335,
          "print": "SN74157N 75 37",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2440,
          "y": 1795,
          "width": 110,
          "height": 335,
          "print": "SN74123N F 7523",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1026-punch-interface-files/photos/322025-solder-side-IV-old.jpg",
      "side": "solder",
      "version": "IV",
      "variant": "old",
      "caption": "Solder side, PCB version IV, old",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322025.html",
        "confidence": "read",
        "quote": "picture nd-322025-4.jpg on the board's page"
      }
    },
    {
      "file": "1026-punch-interface-files/photos/322025-component-side-IV-new.jpg",
      "side": "component",
      "version": "IV",
      "variant": "new",
      "caption": "Component side, PCB version IV, new",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322025.html",
        "confidence": "read",
        "quote": "picture nd-322025-5.jpg on the board's page"
      },
      "chips": [
        {
          "x": 2454,
          "y": 375,
          "width": 307,
          "height": 159,
          "code": "18?",
          "state": "rejected",
          "comment": "capacitors and resistor - Claude, 2026-12-23"
        },
        {
          "x": 2470,
          "y": 560,
          "width": 110,
          "height": 335,
          "code": "18?",
          "print": "SN74132N PORTUGAL 8109X",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 580,
          "y": 545,
          "width": 110,
          "height": 345,
          "code": "4?",
          "print": "SN7432N 8105 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2195,
          "y": 560,
          "width": 115,
          "height": 335,
          "code": "16?",
          "print": "SN7402N 8143 PORTUGAL",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1130,
          "y": 560,
          "width": 110,
          "height": 330,
          "code": "8?",
          "print": "7486N 7950 5A",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1400,
          "y": 555,
          "width": 110,
          "height": 340,
          "code": "10?",
          "print": "SN7430N 8101 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1650,
          "y": 560,
          "width": 110,
          "height": 335,
          "code": "12?",
          "print": "F 7408PC 8152 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1925,
          "y": 560,
          "width": 110,
          "height": 335,
          "code": "14?",
          "print": "SN7402N 8143 PORTUGAL",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 845,
          "y": 575,
          "width": 115,
          "height": 340,
          "code": "6?",
          "print": "SN74155N 8109 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 850,
          "y": 1150,
          "width": 110,
          "height": 380,
          "code": "6?",
          "print": "DS8831N B8141",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 305,
          "y": 1145,
          "width": 105,
          "height": 355,
          "code": "2?",
          "print": "F 7408PC 8152 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 580,
          "y": 1145,
          "width": 110,
          "height": 360,
          "code": "4?",
          "print": "SN74S04N 8122 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1935,
          "y": 1155,
          "width": 110,
          "height": 385,
          "code": "14?",
          "print": "DM74175N 027P",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box was the top of the chip only - Claude, 2026-12-23"
        },
        {
          "x": 1660,
          "y": 1150,
          "width": 110,
          "height": 340,
          "code": "12?",
          "print": "SN74S04N 8122 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box was the lower part of the chip only - Claude, 2026-12-23"
        },
        {
          "x": 1939,
          "y": 1311,
          "width": 127,
          "height": 233,
          "code": "14?",
          "state": "rejected",
          "comment": "half-chip box, the same DM74175N as box 13 - Claude, 2026-12-23"
        },
        {
          "x": 1400,
          "y": 1150,
          "width": 110,
          "height": 340,
          "code": "10?",
          "print": "F 7474PC 7931 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2210,
          "y": 1155,
          "width": 110,
          "height": 385,
          "code": "16?",
          "print": "DM74175N 027P",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2490,
          "y": 1180,
          "width": 110,
          "height": 360,
          "code": "18?",
          "print": "DM74157N P109 9322",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "print faint - Claude, 2026-12-23"
        },
        {
          "x": 2424,
          "y": 1720,
          "width": 340,
          "height": 106,
          "code": "18?",
          "state": "rejected",
          "comment": "capacitor and resistor - Claude, 2026-12-23"
        },
        {
          "x": 2485,
          "y": 1905,
          "width": 110,
          "height": 355,
          "code": "18?",
          "print": "SN74123J TAIWAN 8127X",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 850,
          "y": 1880,
          "width": 110,
          "height": 310,
          "code": "6?",
          "print": "F-7438PC 7835 SINGAPORE",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2210,
          "y": 1905,
          "width": 115,
          "height": 345,
          "code": "16?",
          "print": "DM74157N P109 9322",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 575,
          "y": 1880,
          "width": 115,
          "height": 335,
          "code": "4?",
          "print": "F 7474PC 7931 INDONESIA",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1120,
          "y": 1880,
          "width": 110,
          "height": 390,
          "code": "8?",
          "print": "DS8831N B8141",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1390,
          "y": 1880,
          "width": 110,
          "height": 385,
          "code": "10?",
          "print": "DS8831N B8141",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1655,
          "y": 1900,
          "width": 110,
          "height": 335,
          "code": "12?",
          "print": "SN74153N 8105 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box was the top of the chip only - Claude, 2026-12-23"
        },
        {
          "x": 1643,
          "y": 2036,
          "width": 142,
          "height": 195,
          "code": "12?",
          "state": "rejected",
          "comment": "half-chip box, the same SN74153N as box 26 - Claude, 2026-12-23"
        },
        {
          "x": 1935,
          "y": 1905,
          "width": 110,
          "height": 340,
          "code": "14?",
          "print": "SN74153N 8105 ENGLAND",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2581,
          "y": 2392,
          "width": 168,
          "height": 352,
          "code": "19?",
          "state": "rejected",
          "comment": "capacitor - Claude, 2026-12-23"
        },
        {
          "x": 1120,
          "y": 1165,
          "width": 115,
          "height": 345,
          "print": "SN74S157J TAIWAN 812C",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1026-punch-interface-files/photos/322025-solder-side-IV-new.jpg",
      "side": "solder",
      "version": "IV",
      "variant": "new",
      "caption": "Solder side, PCB version IV, new",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322025.html",
        "confidence": "read",
        "quote": "picture nd-322025-6.jpg on the board's page"
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "PUNCH INTERFACE",
      "source": 1,
      "sheetNumber": "2A26"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1414,
      "y": 318,
      "width": 93,
      "height": 186,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0.395
    },
    {
      "source": 1,
      "x": 1415,
      "y": 645,
      "width": 92,
      "height": 181,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2340,
      "y": 876,
      "width": 94,
      "height": 358,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.873
    },
    {
      "source": 1,
      "x": 1448,
      "y": 1204,
      "width": 95,
      "height": 394,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0.945
    },
    {
      "source": 1,
      "x": 797,
      "y": 1808,
      "width": 93,
      "height": 364,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0.836
    },
    {
      "source": 1,
      "x": 2971,
      "y": 1402,
      "width": 93,
      "height": 338,
      "kind": "chip",
      "ref": "10C",
      "by": "tool",
      "score": 0.886
    },
    {
      "source": 1,
      "x": 2247,
      "y": 315,
      "width": 94,
      "height": 362,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0.896
    },
    {
      "source": 1,
      "x": 2343,
      "y": 1406,
      "width": 94,
      "height": 309,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0.823
    },
    {
      "source": 1,
      "x": 2968,
      "y": 872,
      "width": 94,
      "height": 330,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0.795
    },
    {
      "source": 1,
      "x": 1451,
      "y": 1774,
      "width": 95,
      "height": 397,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0.888
    },
    {
      "source": 1,
      "x": 2347,
      "y": 1887,
      "width": 94,
      "height": 309,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0.795
    },
    {
      "source": 1,
      "x": 2964,
      "y": 341,
      "width": 96,
      "height": 332,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.823
    },
    {
      "source": 1,
      "x": 399,
      "y": 473,
      "width": 95,
      "height": 302,
      "kind": "chip",
      "ref": "6A",
      "by": "tool",
      "score": 0.811
    },
    {
      "source": 1,
      "x": 1032,
      "y": 1577,
      "width": 64,
      "height": 71,
      "kind": "gate",
      "ref": "12A",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.353
    },
    {
      "source": 1,
      "x": 790,
      "y": 766,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "ref": "12A",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.519
    },
    {
      "source": 1,
      "x": 790,
      "y": 883,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "ref": "12A",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.425
    },
    {
      "source": 1,
      "x": 1323,
      "y": 200,
      "width": 65,
      "height": 68,
      "kind": "gate",
      "ref": "12A",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.539
    },
    {
      "source": 1,
      "x": 2457,
      "y": 699,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "4A",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.397
    },
    {
      "source": 1,
      "x": 495,
      "y": 1568,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "ref": "4A",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.327
    },
    {
      "source": 1,
      "x": 1952,
      "y": 614,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "ref": "4A",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.419
    },
    {
      "source": 1,
      "x": 1416,
      "y": 969,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "4A",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.391
    },
    {
      "source": 1,
      "x": 404,
      "y": 1299,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "8A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.78
    },
    {
      "source": 1,
      "x": 403,
      "y": 1210,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "ref": "8A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.742
    },
    {
      "source": 1,
      "x": 402,
      "y": 1123,
      "width": 64,
      "height": 64,
      "kind": "gate",
      "ref": "8A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.868
    },
    {
      "source": 1,
      "x": 401,
      "y": 1035,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "8A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.844
    },
    {
      "source": 1,
      "x": 2614,
      "y": 1286,
      "width": 66,
      "height": 66,
      "kind": "gate",
      "ref": "2B",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.464
    },
    {
      "source": 1,
      "x": 681,
      "y": 2260,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "18A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.395
    },
    {
      "source": 1,
      "x": 912,
      "y": 1564,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "ref": "18A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.336
    },
    {
      "source": 1,
      "x": 817,
      "y": 604,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "ref": "18A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.342
    },
    {
      "source": 1,
      "x": 562,
      "y": 2261,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "18A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.425
    },
    {
      "source": 1,
      "x": 1716,
      "y": 1337,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "14A",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.334
    },
    {
      "source": 1,
      "x": 1717,
      "y": 1515,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "14A",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.558
    },
    {
      "source": 1,
      "x": 1716,
      "y": 1217,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "14A",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.592
    },
    {
      "source": 1,
      "x": 1716,
      "y": 1426,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "14A",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.581
    },
    {
      "source": 1,
      "x": 732,
      "y": 1046,
      "width": 33,
      "height": 243,
      "kind": "gate",
      "ref": "10A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.444
    },
    {
      "source": 1,
      "x": 1719,
      "y": 1909,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "16A",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.334
    },
    {
      "source": 1,
      "x": 1720,
      "y": 1999,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "16A",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.589
    },
    {
      "source": 1,
      "x": 1718,
      "y": 1787,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "16A",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.41
    },
    {
      "source": 1,
      "x": 1722,
      "y": 2089,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "16A",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.495
    },
    {
      "source": 1,
      "x": 1675,
      "y": 978,
      "width": 58,
      "height": 66,
      "kind": "gate",
      "ref": "6C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.742
    },
    {
      "source": 1,
      "x": 1110,
      "y": 1173,
      "width": 57,
      "height": 69,
      "kind": "gate",
      "ref": "6C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.804
    },
    {
      "source": 1,
      "x": 2456,
      "y": 596,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "4B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.572
    },
    {
      "source": 1,
      "x": 2099,
      "y": 614,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "4B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.533
    },
    {
      "source": 1,
      "x": 645,
      "y": 1567,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "ref": "4B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.526
    },
    {
      "source": 1,
      "x": 1119,
      "y": 1060,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "4B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.608
    },
    {
      "source": 1,
      "x": 1565,
      "y": 969,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "4B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.525
    },
    {
      "source": 1,
      "x": 3146,
      "y": 785,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "12B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.545
    },
    {
      "source": 1,
      "x": 669,
      "y": 621,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "12B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.455
    },
    {
      "source": 1,
      "x": 3147,
      "y": 1005,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "12B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.595
    },
    {
      "source": 1,
      "x": 3148,
      "y": 1225,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "12B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.485
    },
    {
      "source": 1,
      "x": 1721,
      "y": 2223,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "12B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.641
    },
    {
      "source": 1,
      "x": 3149,
      "y": 1328,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "12B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.578
    },
    {
      "source": 1,
      "x": 877,
      "y": 321,
      "width": 93,
      "height": 186,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 496,
      "y": 1750,
      "width": 93,
      "height": 176,
      "kind": "chip",
      "ref": "18C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 500,
      "y": 2022,
      "width": 93,
      "height": 183,
      "kind": "chip",
      "ref": "18C",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 33,
        "sheetNumber": "2A26",
        "revision": "1026/IV",
        "title": "PUNCH INTERFACE",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322025-1.jpg",
        "catalogueFile": "322025/322025-Component Side - PCB Version II.jpg",
        "side": "component",
        "version": "II",
        "caption": "Component side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322025-2.jpg",
        "catalogueFile": "322025/322025-Solder Side - PCB Version II.jpg",
        "side": "solder",
        "version": "II",
        "caption": "Solder side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322025-3.jpg",
        "catalogueFile": "322025/322025-Component Side - PCB Version IV old.jpg",
        "side": "component",
        "version": "IV",
        "variant": "old",
        "caption": "Component side, PCB version IV, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322025-4.jpg",
        "catalogueFile": "322025/322025-Solder Side - PCB Version IV old.jpg",
        "side": "solder",
        "version": "IV",
        "variant": "old",
        "caption": "Solder side, PCB version IV, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322025-5.jpg",
        "catalogueFile": "322025/322025-Component Side - PCB Version IV new.jpg",
        "side": "component",
        "version": "IV",
        "variant": "new",
        "caption": "Component side, PCB version IV, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322025-6.jpg",
        "catalogueFile": "322025/322025-Solder Side - PCB Version IV new.jpg",
        "side": "solder",
        "version": "IV",
        "variant": "new",
        "caption": "Solder side, PCB version IV, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322025.html",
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
        "text": "Paper tape punch and line printer, from ND-06.012.01 Appendix D (proven, headings and register tables read): D.3 paper tape punch: device 410-413, level 10, ident 2. dev+3 write control: bit 0 enable interrupt, bit 2 activate, bit 3 test, bit 4 device clear. dev+2 read status: bit 0 interrupt enabled, bit 2 device active, bit 3 ready. dev+1 write data. dev+0 read data (test only). Card: 1026 PUNCH INTERFACE (inferred from title; its drawing shows BINT10 on pin 27; catalogue says level 10).",
        "source": "NORD-10 drawings book or ND-06.012.01, as the text says",
        "confidence": "inferred"
      },
      {
        "text": "Cards with only interrupt signal names (level inferred from the name): the drawing shows BINT10 pin 27; the catalogue says level 10",
        "source": "NORD-10 drawings book",
        "confidence": "inferred",
        "status": "level inferred from the interrupt signal name"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 1414,
      "y": 318,
      "width": 93,
      "height": 186,
      "kind": "chip",
      "code": "10B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.395,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 10B, written 7474",
      "found": {
        "x": 1420,
        "y": 293,
        "width": 84,
        "height": 577
      }
    },
    {
      "source": 1,
      "x": 2340,
      "y": 876,
      "width": 94,
      "height": 358,
      "kind": "chip",
      "code": "16C",
      "type": "74157",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.873,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74157",
      "found": {
        "x": 2342,
        "y": 818,
        "width": 96,
        "height": 479
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1448,
      "y": 1204,
      "width": 95,
      "height": 394,
      "kind": "chip",
      "code": "14B",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.945,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74175",
      "found": {
        "x": 1450,
        "y": 1159,
        "width": 95,
        "height": 479
      }
    },
    {
      "source": 1,
      "x": 797,
      "y": 1808,
      "width": 93,
      "height": 364,
      "kind": "chip",
      "code": "18B",
      "type": "74157",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.836,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74157",
      "found": {
        "x": 802,
        "y": 1752,
        "width": 87,
        "height": 485
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2971,
      "y": 1402,
      "width": 93,
      "height": 338,
      "kind": "chip",
      "code": "10C",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.886,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8831",
      "found": {
        "x": 2972,
        "y": 1343,
        "width": 91,
        "height": 445
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2247,
      "y": 315,
      "width": 94,
      "height": 362,
      "kind": "chip",
      "code": "8B",
      "type": "74S157",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.896,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S157",
      "found": {
        "x": 2246,
        "y": 303,
        "width": 96,
        "height": 390
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2343,
      "y": 1406,
      "width": 94,
      "height": 309,
      "kind": "chip",
      "code": "12C",
      "type": "74153",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.823,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74153",
      "found": {
        "x": 2342,
        "y": 1369,
        "width": 95,
        "height": 386
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2968,
      "y": 872,
      "width": 94,
      "height": 330,
      "kind": "chip",
      "code": "8C",
      "type": "8831",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.795,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8831",
      "found": {
        "x": 2969,
        "y": 836,
        "width": 89,
        "height": 397
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1451,
      "y": 1774,
      "width": 95,
      "height": 397,
      "kind": "chip",
      "code": "16B",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.888,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74175",
      "found": {
        "x": 1463,
        "y": 1755,
        "width": 78,
        "height": 430
      }
    },
    {
      "source": 1,
      "x": 2347,
      "y": 1887,
      "width": 94,
      "height": 309,
      "kind": "chip",
      "code": "14C",
      "type": "74153",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.795,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74153",
      "found": {
        "x": 2351,
        "y": 1887,
        "width": 86,
        "height": 317
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2964,
      "y": 341,
      "width": 96,
      "height": 332,
      "kind": "chip",
      "code": "6B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.823,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8831",
      "found": {
        "x": 2969,
        "y": 365,
        "width": 83,
        "height": 275
      }
    },
    {
      "source": 1,
      "x": 399,
      "y": 473,
      "width": 95,
      "height": 302,
      "kind": "chip",
      "code": "6A",
      "type": "74155",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.811,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74155",
      "found": {
        "x": 406,
        "y": 496,
        "width": 79,
        "height": 277
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1032,
      "y": 1577,
      "width": 64,
      "height": 71,
      "kind": "gate",
      "gate": "and",
      "code": "12A",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.353,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle half (AND); the parts list has 2 pk 7408: 12A, 2B",
      "found": {
        "x": 1013,
        "y": 1583,
        "width": 82,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 790,
      "y": 766,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "12A",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.519,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle half (AND); the parts list has 2 pk 7408: 12A, 2B",
      "found": {
        "x": 788,
        "y": 759,
        "width": 67,
        "height": 77
      }
    },
    {
      "source": 1,
      "x": 2457,
      "y": 699,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "4A",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.397,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 1 pk 7432",
      "found": {
        "x": 2458,
        "y": 697,
        "width": 63,
        "height": 67
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 404,
      "y": 1299,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "8A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.78,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals mark (exclusive OR); the parts list has 1 pk 7486",
      "found": {
        "x": 406,
        "y": 1289,
        "width": 57,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 495,
      "y": 1568,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "4A",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 1 pk 7432",
      "found": {
        "x": 499,
        "y": 1570,
        "width": 62,
        "height": 64
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 790,
      "y": 883,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "12A",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.425,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle half (AND); the parts list has 2 pk 7408: 12A, 2B",
      "found": {
        "x": 791,
        "y": 883,
        "width": 61,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2614,
      "y": 1286,
      "width": 66,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "2B",
      "type": "7408",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.464,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle half (AND); the parts list has 2 pk 7408: 12A, 2B; one of the four gates of 2B is drawn",
      "found": {
        "x": 2615,
        "y": 1292,
        "width": 61,
        "height": 60
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1952,
      "y": 614,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "4A",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.419,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 1 pk 7432",
      "found": {
        "x": 1956,
        "y": 616,
        "width": 59,
        "height": 60
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 681,
      "y": 2260,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.395,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 1 pk 74132 and no other type for 18A",
      "found": {
        "x": 668,
        "y": 2234,
        "width": 53,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1416,
      "y": 969,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "4A",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.391,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 1 pk 7432",
      "found": {
        "x": 1421,
        "y": 970,
        "width": 57,
        "height": 58
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1323,
      "y": 200,
      "width": 65,
      "height": 68,
      "kind": "gate",
      "gate": "and",
      "code": "12A",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.539,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle half (AND); the parts list has 2 pk 7408: 12A, 2B",
      "found": {
        "x": 1326,
        "y": 206,
        "width": 56,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1716,
      "y": 1337,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "14A",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.334,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 2 pk 7402: 14A, 16A",
      "found": {
        "x": 1699,
        "y": 1330,
        "width": 46,
        "height": 66
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 732,
      "y": 1046,
      "width": 33,
      "height": 243,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.444,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "eight-input plain box (NAND); the parts list has 1 pk 7430",
      "found": {
        "x": 731,
        "y": 1126,
        "width": 36,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 403,
      "y": 1210,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "gate": "other",
      "code": "8A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.742,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals mark (exclusive OR); the parts list has 1 pk 7486",
      "found": {
        "x": 408,
        "y": 1215,
        "width": 53,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 912,
      "y": 1564,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 1 pk 74132 and no other type for 18A",
      "found": {
        "x": 892,
        "y": 1558,
        "width": 44,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1719,
      "y": 1909,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "16A",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.334,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 2 pk 7402: 14A, 16A",
      "found": {
        "x": 1705,
        "y": 1904,
        "width": 44,
        "height": 62
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 402,
      "y": 1123,
      "width": 64,
      "height": 64,
      "kind": "gate",
      "gate": "other",
      "code": "8A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.868,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals mark (exclusive OR); the parts list has 1 pk 7486",
      "found": {
        "x": 411,
        "y": 1120,
        "width": 44,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1675,
      "y": 978,
      "width": 58,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.742,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end; the parts list has 1 pk 7438; two of its four gates are drawn",
      "found": {
        "x": 1683,
        "y": 981,
        "width": 39,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1110,
      "y": 1173,
      "width": 57,
      "height": 69,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.804,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end; the parts list has 1 pk 7438; two of its four gates are drawn",
      "found": {
        "x": 1118,
        "y": 1178,
        "width": 39,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1717,
      "y": 1515,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "14A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.558,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 2 pk 7402: 14A, 16A",
      "found": {
        "x": 1717,
        "y": 1511,
        "width": 34,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 817,
      "y": 604,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.342,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 1 pk 74132 and no other type for 18A",
      "found": {
        "x": 813,
        "y": 590,
        "width": 42,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2456,
      "y": 596,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.572,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); one gate is marked S; the parts list has 2 pk 74S04: 12B, 4B",
      "found": {
        "x": 2457,
        "y": 602,
        "width": 41,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1720,
      "y": 1999,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "16A",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.589,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 2 pk 7402: 14A, 16A",
      "found": {
        "x": 1722,
        "y": 1996,
        "width": 33,
        "height": 69
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 401,
      "y": 1035,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "8A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.844,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals mark (exclusive OR); the parts list has 1 pk 7486",
      "found": {
        "x": 411,
        "y": 1036,
        "width": 43,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 3146,
      "y": 785,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.545,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 74S04: 12B, 4B",
      "found": {
        "x": 3148,
        "y": 788,
        "width": 36,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 669,
      "y": 621,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.455,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 74S04: 12B, 4B",
      "found": {
        "x": 670,
        "y": 624,
        "width": 39,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 562,
      "y": 2261,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.425,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 1 pk 74132 and no other type for 18A",
      "found": {
        "x": 561,
        "y": 2273,
        "width": 35,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1718,
      "y": 1787,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "16A",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.41,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 2 pk 7402: 14A, 16A",
      "found": {
        "x": 1720,
        "y": 1788,
        "width": 33,
        "height": 62
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3147,
      "y": 1005,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.595,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 74S04: 12B, 4B",
      "found": {
        "x": 3149,
        "y": 1008,
        "width": 34,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2099,
      "y": 614,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); one gate is marked S; the parts list has 2 pk 74S04: 12B, 4B",
      "found": {
        "x": 2102,
        "y": 616,
        "width": 33,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 645,
      "y": 1567,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.526,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); one gate is marked S; the parts list has 2 pk 74S04: 12B, 4B",
      "found": {
        "x": 647,
        "y": 1572,
        "width": 38,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1716,
      "y": 1217,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "14A",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.592,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 2 pk 7402: 14A, 16A",
      "found": {
        "x": 1719,
        "y": 1218,
        "width": 30,
        "height": 65
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3148,
      "y": 1225,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.485,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 74S04: 12B, 4B",
      "found": {
        "x": 3151,
        "y": 1230,
        "width": 38,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1716,
      "y": 1426,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "14A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.581,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 2 pk 7402: 14A, 16A",
      "found": {
        "x": 1719,
        "y": 1425,
        "width": 29,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1748,
      "y": 2229,
      "width": 37,
      "height": 51,
      "kind": "gate",
      "gate": "nand",
      "code": "2B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.36,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the pin number 8 and the wire beside inverter 12B found as a gate",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1119,
      "y": 1060,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.608,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); one gate is marked S; the parts list has 2 pk 74S04: 12B, 4B",
      "found": {
        "x": 1122,
        "y": 1063,
        "width": 33,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1565,
      "y": 969,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.525,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); one gate is marked S; the parts list has 2 pk 74S04: 12B, 4B",
      "found": {
        "x": 1568,
        "y": 973,
        "width": 36,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1721,
      "y": 2223,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.641,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 74S04: 12B, 4B",
      "found": {
        "x": 1725,
        "y": 2227,
        "width": 34,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 3149,
      "y": 1328,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.578,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 74S04: 12B, 4B",
      "found": {
        "x": 3152,
        "y": 1334,
        "width": 35,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 1722,
      "y": 2089,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "16A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.495,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 2 pk 7402: 14A, 16A",
      "found": {
        "x": 1724,
        "y": 2091,
        "width": 28,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 877,
      "y": 321,
      "width": 93,
      "height": 186,
      "kind": "chip",
      "code": "4C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 4C, written 7474; the other half is not drawn"
    },
    {
      "source": 1,
      "x": 1415,
      "y": 645,
      "width": 92,
      "height": 181,
      "kind": "chip",
      "code": "10B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 10B, written 7474"
    },
    {
      "source": 1,
      "x": 496,
      "y": 1750,
      "width": 93,
      "height": 176,
      "kind": "chip",
      "code": "18C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 18C, written 123; the parts list has 1 pk 74123"
    },
    {
      "source": 1,
      "x": 500,
      "y": 2022,
      "width": 93,
      "height": 183,
      "kind": "chip",
      "code": "18C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 18C, written 123; the parts list has 1 pk 74123"
    }
  ]
}
