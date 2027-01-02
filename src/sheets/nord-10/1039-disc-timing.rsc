{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 11,
    "modified": "2027-01-02T01:16:58Z"
  },
  "sheet": {
    "id": "2A39",
    "title": "DISC TIMING",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 49
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list printed on the page: 2 pk 7400, 3 7402, 4 7404, 1 7408, 2 7420, 3 7430, 1 7432, 3 7451, 1 7454, 1 7486, 1 74123, 3 74163, 2 74199, 1 DM8095, 28 pk. The drawing has 28 chip positions and every count fits: 7400 = 10D 14A; 7402 = 12D 14B 14C; 7404 = 4B 4D 6A 17D; 7408 = 8D; 7420 = 8B 12B; 7430 = 10B 10C 12C; 7432 = 4A; 7451 = 6B 6D 8A; 7454 = 10A; 7486 = 17A; 74123 = 14D; 74163 = 4C 6C 8C; 74199 = 16-17D 16-17B; DM8095 = 12A.\nsheet 1: Types of the parts on the inferred line are not printed at their symbols. Each comes from the parts list: every symbol shape on the page (plain 2-input box, box with X, box with triangle, box plus triangle half, 4-input box, 8-input box, X half plus triangle half, split box with two AND groups and X, split box with four AND groups and X, box with equals sign, one-shot box) has exactly one type in the list, and the pin numbers drawn at every symbol fit that type's catalogue pinout.\nsheet 1: 12A: the box prints (8097) above 8095; the parts list prints DM8095. Pins 1 and 15 (the two enables) fit the 8095.\nsheet 1: 16-17D and 16-17B: the drawing prints the positions as 16/17D and 16/17B.\nsheet 1: The edge plug is written NORD10-CARD-EDGE with no connector line: the names at the circled pins are the card's own (M0~ on 6, PH1 on 7, RC~ on 14, CLBC~ on 28, B0~ on 36, ground on 52 and 53) and not the I/O bus names of catalog/connectors/nord10-io-card-backplane.json, so that file does not describe this card's position.\nsheet 1: R1, R2, R3 and C1 are printed names. The 33k resistor at 14D pin 15 and the 220pF capacitor at 12D pin 4 have no printed name.\nsheet 1: The far ends of R1 (22k), R2 (1k), R3 (1k) and the 33k resistor are bare supply bars with no text. They are placed on +5V as inferred (a pull-up bar; the page prints no supply name anywhere).\nsheet 1: The text 3us is printed above C1 and R1 at the second half of 14D (the pulse time).\nsheet 1: CLBC*~ is printed CLBC with level digit 0 and a star: the output of 8D pin 3 (CLBC~ from circle 28 ANDed with SECT~ from circle 34). It is a different wire from CLBC~ at circle 28.\nsheet 1: 4C pin 11 goes only to 4B pin 9 and has no name flag (no BC3 with level digit 1 is printed on the page).\nsheet 1: BCY1 also carries the name B15 (level digit 1) at circle 31; the net takes the name at the driver 4C pin 15.\nsheet 1: 10C: pins 2, 12 and 11 are drawn as three small boxed numbers under pin 3, joined to the BC8 line by dots.\nsheet 1: 8C pins 11 and 15, and the data inputs (pins 3, 4, 5, 6) of all three 74163 are not on the drawing.\nsheet 1: The wires from circles 13 (PH4), 15 (PH5), 19 (PH7), 24 and 12 (M3~) each have a flag with no name printed at it; the names are those at the circles.\nsheet 1: COMP IND~ and OP IND~ are printed COMP. IND and OP. IND (with a full stop).\nsheet 1: Circle 24 has no name printed; its wire goes to 14D pin 2 and to a flag with no name.\nsheet 1: C1* is printed C1 with level digit 1 and a star, at 14D pin 13 and at 6B pin 5.\nsheet 1: 14D pin 3: a wire leaves the bottom of the box, turns left and ends with no name, no dot and no part (the second half's pin 11 is drawn the same way and ends at the name VB2). OPEN: where pin 3 goes.\nsheet 1: 14D first half: no capacitor is drawn and pin 14 is not on the drawing; only the 33k resistor on pin 15.\nsheet 1: 8A pin 4 is printed C1 with level digit 1 and NO star. No other end with that name is on the page (the one-shot output is C1 with a star, the shift register output is CC1). It is kept as a net of its own with one pin; OPEN: whether it is meant to be C1* or CC1.\nsheet 1: READ DATA is printed with level digit 1 at 12D pin 10 and at 6D pin 3, and with no level digit at 17A pin 10; taken as one signal.\nsheet 1: READ GATE~ (circle 16) also carries the name WRITE with level digit 1 on a flag on the same wire. The net takes the name at the circle; the ends printed WRITE (8A pin 5, 12D pin 9, 10D pin 4 with level digit 1, 8D pin 4 with no level digit) are on this net.\nsheet 1: WRITE DATA is printed with no level digit at the flag on 8D pin 6 and with level digit 1 at 6D pin 5; taken as one signal.\nsheet 1: SB10~ at circle 29 has (COMP. ERROR) printed under it; SB9~ at circle 27 has (READ PAR ERR).\nsheet 1: 74199 pins: 1 and 2 of each chip are joined and go to a ground symbol; pins 11 and 23 of the two chips are joined chip to chip, pin 11 to the ground symbol on the left and pin 23 to the one on the right. The pin 13 line (CLCC) crosses the left ground line with no dot: not joined.\nsheet 1: Circles 57, 59, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87, 89, 91, 93 and 95 stand in a column at the left edge, each with a name and level digit 0 and no wire to anything on the page. The revision text says \"Inntegn.: 57-:95. 10/3-75\" (drawn in: 57 to 95).\nsheet 1: The name at circle 79 is read letter by letter as CEYL; the second letter may be a badly formed C (CCYL). Not settled from the page.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nOPEN, pins not settled from the drawing (left out of every net): 14D.3"
  },
  "parts": [
    {
      "ref": "16-17B",
      "type": "74199",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16-17D",
      "type": "74199",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "74163",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "8095",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "74163",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "74163",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "7451",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "7451",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6D",
      "type": "7451",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10D",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "7420",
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
      "ref": "12B",
      "type": "7420",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4D",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17A",
      "type": "7486",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12D",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17D",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14D",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "7454",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-12D-1",
      "type": "C",
      "confidence": "read",
      "value": "220PF",
      "page": "1"
    },
    {
      "ref": "C1",
      "type": "C",
      "confidence": "read",
      "value": "560PF",
      "page": "1"
    },
    {
      "ref": "R-14D-1",
      "type": "R",
      "confidence": "read",
      "value": "33KOHM",
      "page": "1"
    },
    {
      "ref": "R1",
      "type": "R",
      "confidence": "read",
      "value": "22KOHM",
      "page": "1"
    },
    {
      "ref": "R2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R3",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "4B/12",
      "part": "4B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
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
      "id": "4D/12",
      "part": "4D",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "4D/2",
      "part": "4D",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "4D/8",
      "part": "4D",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4D/6",
      "part": "4D",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4D/4",
      "part": "4D",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "4D/10",
      "part": "4D",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "6A/12",
      "part": "6A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "6A/4",
      "part": "6A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "6A/6",
      "part": "6A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "6A/2",
      "part": "6A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "6A/8",
      "part": "6A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6A/10",
      "part": "6A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "17D/12",
      "part": "17D",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "17D/6",
      "part": "17D",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "17D/2",
      "part": "17D",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "8D/3",
      "part": "8D",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "8D/8",
      "part": "8D",
      "kind": "and",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8D/6",
      "part": "8D",
      "kind": "and",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8D/11",
      "part": "8D",
      "kind": "and",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "8B/8",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        13,
        12,
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8B/6",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        5,
        2,
        4,
        1
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12B/8",
      "part": "12B",
      "kind": "nand",
      "inputs": [
        9,
        13,
        12,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12B/6",
      "part": "12B",
      "kind": "nand",
      "inputs": [
        1,
        2,
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10B/8",
      "part": "10B",
      "kind": "nand",
      "inputs": [
        5,
        4,
        6,
        2,
        1,
        3,
        11,
        12
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10C/8",
      "part": "10C",
      "kind": "nand",
      "inputs": [
        6,
        1,
        5,
        4,
        3,
        2,
        12,
        11
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12C/8",
      "part": "12C",
      "kind": "nand",
      "inputs": [
        1,
        3,
        11,
        5,
        4,
        2,
        12,
        6
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4A/3",
      "part": "4A",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "4A/11",
      "part": "4A",
      "kind": "or",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "4A/8",
      "part": "4A",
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
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12D/1",
      "part": "12D",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "12D/4",
      "part": "12D",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "12D/10",
      "part": "12D",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "12D/13",
      "part": "12D",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "14C/1",
      "part": "14C",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "14C/13",
      "part": "14C",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "14C/4",
      "part": "14C",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "14C/10",
      "part": "14C",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "14B/1",
      "part": "14B",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "14B/13",
      "part": "14B",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "14B/10",
      "part": "14B",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "14B/4",
      "part": "14B",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "10D/3",
      "part": "10D",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "10D/11",
      "part": "10D",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "10D/8",
      "part": "10D",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10D/6",
      "part": "10D",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "14A/3",
      "part": "14A",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "6D/6",
      "part": "6D",
      "kind": "and-or-invert",
      "inputs": [
        5,
        4,
        2,
        3
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "6B/6",
      "part": "6B",
      "kind": "and-or-invert",
      "inputs": [
        4,
        5,
        3,
        2
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "6B/8",
      "part": "6B",
      "kind": "and-or-invert",
      "inputs": [
        10,
        9,
        1,
        13
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8A/6",
      "part": "8A",
      "kind": "and-or-invert",
      "inputs": [
        2,
        3,
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8A/8",
      "part": "8A",
      "kind": "and-or-invert",
      "inputs": [
        9,
        10,
        13,
        1
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10A/8",
      "part": "10A",
      "kind": "and-or-invert",
      "inputs": [
        3,
        2,
        4,
        5,
        9,
        10,
        1,
        13
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "17A/3",
      "part": "17A",
      "kind": "other",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "17A/6",
      "part": "17A",
      "kind": "other",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "17A/8",
      "part": "17A",
      "kind": "other",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "17A/11",
      "part": "17A",
      "kind": "other",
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
      "name": "VB1",
      "active": "high",
      "pins": [
        {
          "at": "R2.2",
          "confidence": "read"
        },
        {
          "at": "4C.7",
          "confidence": "read"
        },
        {
          "at": "4C.10",
          "confidence": "read"
        },
        {
          "at": "4C.9",
          "confidence": "read"
        },
        {
          "at": "6C.9",
          "confidence": "read"
        },
        {
          "at": "8C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VB2",
      "active": "high",
      "pins": [
        {
          "at": "R3.2",
          "confidence": "read"
        },
        {
          "at": "14D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R2.1",
          "confidence": "inferred"
        },
        {
          "at": "R3.1",
          "confidence": "inferred"
        },
        {
          "at": "R1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-14D-1.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "CL",
      "active": "high",
      "pins": [
        {
          "at": "6A.6",
          "confidence": "read"
        },
        {
          "at": "4D.13",
          "confidence": "read"
        },
        {
          "at": "10D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CP",
      "active": "low",
      "printed": "CP~",
      "pins": [
        {
          "at": "4D.12",
          "confidence": "read"
        },
        {
          "at": "4C.2",
          "confidence": "read"
        },
        {
          "at": "6C.2",
          "confidence": "read"
        },
        {
          "at": "8C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLBC",
      "active": "low",
      "printed": "CLBC~",
      "pins": [
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "8D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SECT",
      "active": "low",
      "printed": "SECT~",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "8D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLBC*",
      "active": "low",
      "printed": "CLBC*~",
      "pins": [
        {
          "at": "8D.3",
          "confidence": "read"
        },
        {
          "at": "4C.1",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        },
        {
          "at": "4D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC0",
      "active": "high",
      "pins": [
        {
          "at": "4C.14",
          "confidence": "read"
        },
        {
          "at": "4B.13",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        },
        {
          "at": "10B.5",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC0",
      "active": "low",
      "printed": "BC0~",
      "pins": [
        {
          "at": "4B.12",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC1",
      "active": "high",
      "pins": [
        {
          "at": "4C.13",
          "confidence": "read"
        },
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "10B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC1",
      "active": "low",
      "printed": "BC1~",
      "pins": [
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "8B.12",
          "confidence": "read"
        },
        {
          "at": "8B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC2",
      "active": "high",
      "pins": [
        {
          "at": "4C.12",
          "confidence": "read"
        },
        {
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "10B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC2",
      "active": "low",
      "printed": "BC2~",
      "pins": [
        {
          "at": "4B.10",
          "confidence": "read"
        },
        {
          "at": "8B.10",
          "confidence": "read"
        },
        {
          "at": "8B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_11",
      "active": "none",
      "pins": [
        {
          "at": "4C.11",
          "confidence": "read"
        },
        {
          "at": "4B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC3",
      "active": "low",
      "printed": "BC3~",
      "pins": [
        {
          "at": "4B.8",
          "confidence": "read"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        },
        {
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "10B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BCY1",
      "active": "high",
      "pins": [
        {
          "at": "4C.15",
          "confidence": "read"
        },
        {
          "at": "6C.7",
          "confidence": "read"
        },
        {
          "at": "6C.10",
          "confidence": "read"
        },
        {
          "at": "P.31",
          "confidence": "read"
        },
        {
          "at": "12B.9",
          "confidence": "read"
        },
        {
          "at": "10C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC4",
      "active": "high",
      "pins": [
        {
          "at": "6C.14",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC4",
      "active": "low",
      "printed": "BC4~",
      "pins": [
        {
          "at": "4B.2",
          "confidence": "read"
        },
        {
          "at": "8A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC5",
      "active": "high",
      "pins": [
        {
          "at": "6C.13",
          "confidence": "read"
        },
        {
          "at": "4B.5",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC5",
      "active": "low",
      "printed": "BC5~",
      "pins": [
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "10B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC6",
      "active": "high",
      "pins": [
        {
          "at": "6C.12",
          "confidence": "read"
        },
        {
          "at": "12B.10",
          "confidence": "read"
        },
        {
          "at": "10B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC7",
      "active": "high",
      "pins": [
        {
          "at": "6C.11",
          "confidence": "read"
        },
        {
          "at": "10B.12",
          "confidence": "read"
        },
        {
          "at": "8D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BCY2",
      "active": "high",
      "pins": [
        {
          "at": "6C.15",
          "confidence": "read"
        },
        {
          "at": "8C.7",
          "confidence": "read"
        },
        {
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "10C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC8",
      "active": "high",
      "pins": [
        {
          "at": "8C.14",
          "confidence": "read"
        },
        {
          "at": "10C.3",
          "confidence": "read"
        },
        {
          "at": "10C.2",
          "confidence": "read"
        },
        {
          "at": "10C.12",
          "confidence": "read"
        },
        {
          "at": "10C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC9",
      "active": "high",
      "pins": [
        {
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "10C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC10",
      "active": "high",
      "pins": [
        {
          "at": "8C.12",
          "confidence": "read"
        },
        {
          "at": "10C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B0",
      "active": "low",
      "printed": "B0~",
      "pins": [
        {
          "at": "8B.8",
          "confidence": "read"
        },
        {
          "at": "P.36",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B1",
      "active": "low",
      "printed": "B1~",
      "pins": [
        {
          "at": "8B.6",
          "confidence": "read"
        },
        {
          "at": "P.35",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B127",
      "active": "low",
      "printed": "B127~",
      "pins": [
        {
          "at": "12B.8",
          "confidence": "read"
        },
        {
          "at": "P.39",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B215",
      "active": "low",
      "printed": "B215~",
      "pins": [
        {
          "at": "10B.8",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "17D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B215",
      "active": "high",
      "pins": [
        {
          "at": "17D.12",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B2047",
      "active": "low",
      "printed": "B2047~",
      "pins": [
        {
          "at": "10C.8",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SEARCH",
      "active": "high",
      "pins": [
        {
          "at": "8D.8",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH1",
      "active": "high",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH4",
      "active": "high",
      "pins": [
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "12D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH2",
      "active": "high",
      "pins": [
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "4A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH5",
      "active": "high",
      "pins": [
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH3",
      "active": "high",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH6",
      "active": "high",
      "pins": [
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH7",
      "active": "high",
      "pins": [
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "12D.2",
          "confidence": "read"
        },
        {
          "at": "10A.1",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH14",
      "active": "high",
      "pins": [
        {
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "8D.10",
          "confidence": "read"
        },
        {
          "at": "10A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH25",
      "active": "high",
      "pins": [
        {
          "at": "4A.11",
          "confidence": "read"
        },
        {
          "at": "4A.4",
          "confidence": "read"
        },
        {
          "at": "6D.4",
          "confidence": "read"
        },
        {
          "at": "10A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH36",
      "active": "high",
      "pins": [
        {
          "at": "4A.8",
          "confidence": "read"
        },
        {
          "at": "4A.5",
          "confidence": "read"
        },
        {
          "at": "10A.9",
          "confidence": "read"
        },
        {
          "at": "10D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH2356",
      "active": "high",
      "pins": [
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "4D.1",
          "confidence": "read"
        },
        {
          "at": "10D.1",
          "confidence": "read"
        },
        {
          "at": "6D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH2356",
      "active": "low",
      "printed": "PH2356~",
      "pins": [
        {
          "at": "4D.2",
          "confidence": "read"
        },
        {
          "at": "10D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH47",
      "active": "low",
      "printed": "PH47~",
      "pins": [
        {
          "at": "12D.1",
          "confidence": "read"
        },
        {
          "at": "12D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLCC",
      "active": "high",
      "pins": [
        {
          "at": "10D.3",
          "confidence": "read"
        },
        {
          "at": "16-17D.13",
          "confidence": "read"
        },
        {
          "at": "16-17B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M0",
      "active": "low",
      "printed": "M0~",
      "pins": [
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M1",
      "active": "low",
      "printed": "M1~",
      "pins": [
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "12A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M2",
      "active": "low",
      "printed": "M2~",
      "pins": [
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "12A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M3",
      "active": "low",
      "printed": "M3~",
      "pins": [
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "12A.10",
          "confidence": "read"
        },
        {
          "at": "12D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLEAR",
      "active": "high",
      "pins": [
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "12A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBUSY",
      "active": "low",
      "printed": "RBUSY~",
      "pins": [
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "12A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ IND",
      "active": "low",
      "printed": "READ IND~",
      "pins": [
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "P.54",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE IND",
      "active": "low",
      "printed": "WRITE IND~",
      "pins": [
        {
          "at": "12A.5",
          "confidence": "read"
        },
        {
          "at": "P.55",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PARITY IND",
      "active": "low",
      "printed": "PARITY IND~",
      "pins": [
        {
          "at": "12A.7",
          "confidence": "read"
        },
        {
          "at": "P.60",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "COMP IND",
      "active": "low",
      "printed": "COMP IND~",
      "pins": [
        {
          "at": "12A.9",
          "confidence": "read"
        },
        {
          "at": "P.61",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OP IND",
      "active": "low",
      "printed": "OP IND~",
      "pins": [
        {
          "at": "12A.11",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ERROR IND",
      "active": "low",
      "printed": "ERROR IND~",
      "pins": [
        {
          "at": "12A.13",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "12A.1",
          "confidence": "read"
        },
        {
          "at": "12A.15",
          "confidence": "read"
        },
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "14D.1",
          "confidence": "read"
        },
        {
          "at": "16-17D.1",
          "confidence": "read"
        },
        {
          "at": "16-17D.2",
          "confidence": "read"
        },
        {
          "at": "16-17D.11",
          "confidence": "read"
        },
        {
          "at": "16-17D.23",
          "confidence": "read"
        },
        {
          "at": "16-17B.1",
          "confidence": "read"
        },
        {
          "at": "16-17B.2",
          "confidence": "read"
        },
        {
          "at": "16-17B.11",
          "confidence": "read"
        },
        {
          "at": "16-17B.23",
          "confidence": "read"
        },
        {
          "at": "C-12D-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14D_2",
      "active": "none",
      "pins": [
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "14D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14D_15",
      "active": "none",
      "pins": [
        {
          "at": "14D.15",
          "confidence": "read"
        },
        {
          "at": "R-14D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C1*",
      "active": "high",
      "pins": [
        {
          "at": "14D.13",
          "confidence": "read"
        },
        {
          "at": "6B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MS",
      "active": "low",
      "printed": "MS~",
      "pins": [
        {
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "14A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIS",
      "active": "low",
      "printed": "MIS~",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "14A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_3",
      "active": "none",
      "pins": [
        {
          "at": "14A.3",
          "confidence": "read"
        },
        {
          "at": "14D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ON CYL",
      "active": "low",
      "printed": "ON CYL~",
      "pins": [
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "14D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14D_6",
      "active": "none",
      "pins": [
        {
          "at": "14D.6",
          "confidence": "read"
        },
        {
          "at": "C1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14D_7",
      "active": "none",
      "pins": [
        {
          "at": "14D.7",
          "confidence": "read"
        },
        {
          "at": "C1.2",
          "confidence": "read"
        },
        {
          "at": "R1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TAS",
      "active": "low",
      "printed": "TAS~",
      "pins": [
        {
          "at": "14D.12",
          "confidence": "read"
        },
        {
          "at": "P.30",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TEST",
      "active": "high",
      "pins": [
        {
          "at": "P.23",
          "confidence": "read"
        },
        {
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "6B.10",
          "confidence": "read"
        },
        {
          "at": "6B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TEST",
      "active": "low",
      "printed": "TEST~",
      "pins": [
        {
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "6B.3",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RC",
      "active": "low",
      "printed": "RC~",
      "pins": [
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "6A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_4",
      "active": "none",
      "pins": [
        {
          "at": "6A.4",
          "confidence": "read"
        },
        {
          "at": "6B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_6",
      "active": "none",
      "pins": [
        {
          "at": "6B.6",
          "confidence": "read"
        },
        {
          "at": "6A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_12",
      "active": "none",
      "pins": [
        {
          "at": "6A.12",
          "confidence": "read"
        },
        {
          "at": "8A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C1",
      "active": "high",
      "pins": [
        {
          "at": "8A.4",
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
          "at": "8A.6",
          "confidence": "read"
        },
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "6A.5",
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
          "at": "6A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_8",
      "active": "none",
      "pins": [
        {
          "at": "6A.8",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RD",
      "active": "high",
      "pins": [
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "6B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_8",
      "active": "none",
      "pins": [
        {
          "at": "6B.8",
          "confidence": "read"
        },
        {
          "at": "12D.8",
          "confidence": "read"
        },
        {
          "at": "6A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRD",
      "active": "high",
      "pins": [
        {
          "at": "6A.10",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ DATA",
      "active": "high",
      "pins": [
        {
          "at": "12D.10",
          "confidence": "read"
        },
        {
          "at": "6D.3",
          "confidence": "read"
        },
        {
          "at": "17A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ GATE",
      "active": "low",
      "printed": "READ GATE~",
      "pins": [
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "12D.5",
          "confidence": "read"
        },
        {
          "at": "4D.3",
          "confidence": "read"
        },
        {
          "at": "8A.5",
          "confidence": "read"
        },
        {
          "at": "12D.9",
          "confidence": "read"
        },
        {
          "at": "8D.4",
          "confidence": "read"
        },
        {
          "at": "10D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ",
      "active": "high",
      "pins": [
        {
          "at": "4D.4",
          "confidence": "read"
        },
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW7",
      "active": "high",
      "pins": [
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "10A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WD",
      "active": "low",
      "printed": "WD~",
      "pins": [
        {
          "at": "10A.8",
          "confidence": "read"
        },
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "4D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4D_8",
      "active": "none",
      "pins": [
        {
          "at": "4D.8",
          "confidence": "read"
        },
        {
          "at": "8D.5",
          "confidence": "read"
        },
        {
          "at": "17A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE DATA",
      "active": "high",
      "pins": [
        {
          "at": "8D.6",
          "confidence": "read"
        },
        {
          "at": "6D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17A_8",
      "active": "none",
      "pins": [
        {
          "at": "17A.8",
          "confidence": "read"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SL",
      "active": "low",
      "printed": "SL~",
      "pins": [
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "4D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4D_6",
      "active": "none",
      "pins": [
        {
          "at": "4D.6",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_6",
      "active": "none",
      "pins": [
        {
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "12D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_13",
      "active": "none",
      "pins": [
        {
          "at": "12D.13",
          "confidence": "read"
        },
        {
          "at": "17D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB10",
      "active": "low",
      "printed": "SB10~",
      "pins": [
        {
          "at": "17D.2",
          "confidence": "read"
        },
        {
          "at": "P.29",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6D_6",
      "active": "none",
      "pins": [
        {
          "at": "6D.6",
          "confidence": "read"
        },
        {
          "at": "17D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17D_6",
      "active": "none",
      "pins": [
        {
          "at": "17D.6",
          "confidence": "read"
        },
        {
          "at": "17A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T15",
      "active": "high",
      "pins": [
        {
          "at": "8D.11",
          "confidence": "read"
        },
        {
          "at": "17A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CT",
      "active": "high",
      "pins": [
        {
          "at": "17A.3",
          "confidence": "read"
        },
        {
          "at": "16-17D.3",
          "confidence": "read"
        },
        {
          "at": "17A.4",
          "confidence": "read"
        },
        {
          "at": "17A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CC1",
      "active": "high",
      "pins": [
        {
          "at": "16-17D.6",
          "confidence": "read"
        },
        {
          "at": "14C.3",
          "confidence": "read"
        },
        {
          "at": "17A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17A_6",
      "active": "none",
      "pins": [
        {
          "at": "17A.6",
          "confidence": "read"
        },
        {
          "at": "16-17D.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C0",
      "active": "high",
      "pins": [
        {
          "at": "16-17D.4",
          "confidence": "read"
        },
        {
          "at": "14C.2",
          "confidence": "read"
        },
        {
          "at": "16-17D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C2",
      "active": "high",
      "pins": [
        {
          "at": "16-17D.8",
          "confidence": "read"
        },
        {
          "at": "14C.11",
          "confidence": "read"
        },
        {
          "at": "16-17D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C3",
      "active": "high",
      "pins": [
        {
          "at": "16-17D.10",
          "confidence": "read"
        },
        {
          "at": "14C.12",
          "confidence": "read"
        },
        {
          "at": "16-17D.16",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C4",
      "active": "high",
      "pins": [
        {
          "at": "16-17D.15",
          "confidence": "read"
        },
        {
          "at": "14C.6",
          "confidence": "read"
        },
        {
          "at": "16-17D.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C5",
      "active": "high",
      "pins": [
        {
          "at": "16-17D.17",
          "confidence": "read"
        },
        {
          "at": "14C.5",
          "confidence": "read"
        },
        {
          "at": "16-17D.20",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C6",
      "active": "high",
      "pins": [
        {
          "at": "16-17D.19",
          "confidence": "read"
        },
        {
          "at": "14C.9",
          "confidence": "read"
        },
        {
          "at": "16-17D.22",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C7",
      "active": "high",
      "pins": [
        {
          "at": "16-17D.21",
          "confidence": "read"
        },
        {
          "at": "14C.8",
          "confidence": "read"
        },
        {
          "at": "16-17B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C8",
      "active": "high",
      "pins": [
        {
          "at": "16-17B.4",
          "confidence": "read"
        },
        {
          "at": "14B.2",
          "confidence": "read"
        },
        {
          "at": "16-17B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C9",
      "active": "high",
      "pins": [
        {
          "at": "16-17B.6",
          "confidence": "read"
        },
        {
          "at": "14B.3",
          "confidence": "read"
        },
        {
          "at": "16-17B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C10",
      "active": "high",
      "pins": [
        {
          "at": "16-17B.8",
          "confidence": "read"
        },
        {
          "at": "14B.12",
          "confidence": "read"
        },
        {
          "at": "16-17B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C11",
      "active": "high",
      "pins": [
        {
          "at": "16-17B.10",
          "confidence": "read"
        },
        {
          "at": "14B.11",
          "confidence": "read"
        },
        {
          "at": "16-17B.16",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C12",
      "active": "high",
      "pins": [
        {
          "at": "16-17B.15",
          "confidence": "read"
        },
        {
          "at": "14B.9",
          "confidence": "read"
        },
        {
          "at": "16-17B.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C13",
      "active": "high",
      "pins": [
        {
          "at": "16-17B.17",
          "confidence": "read"
        },
        {
          "at": "14B.8",
          "confidence": "read"
        },
        {
          "at": "16-17B.20",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C14",
      "active": "high",
      "pins": [
        {
          "at": "16-17B.19",
          "confidence": "read"
        },
        {
          "at": "14B.5",
          "confidence": "read"
        },
        {
          "at": "17A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17A_11",
      "active": "none",
      "pins": [
        {
          "at": "17A.11",
          "confidence": "read"
        },
        {
          "at": "16-17B.22",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C15",
      "active": "high",
      "pins": [
        {
          "at": "16-17B.21",
          "confidence": "read"
        },
        {
          "at": "14B.6",
          "confidence": "read"
        },
        {
          "at": "8D.13",
          "confidence": "read"
        },
        {
          "at": "10A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLEC",
      "active": "low",
      "printed": "CLEC~",
      "pins": [
        {
          "at": "10D.8",
          "confidence": "read"
        },
        {
          "at": "16-17D.14",
          "confidence": "read"
        },
        {
          "at": "16-17B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4D_10",
      "active": "none",
      "pins": [
        {
          "at": "4D.10",
          "confidence": "read"
        },
        {
          "at": "10D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10D_6",
      "active": "none",
      "pins": [
        {
          "at": "10D.6",
          "confidence": "read"
        },
        {
          "at": "8D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C01",
      "active": "low",
      "printed": "C01~",
      "pins": [
        {
          "at": "14C.1",
          "confidence": "read"
        },
        {
          "at": "12C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C23",
      "active": "low",
      "printed": "C23~",
      "pins": [
        {
          "at": "14C.13",
          "confidence": "read"
        },
        {
          "at": "12C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C45",
      "active": "low",
      "printed": "C45~",
      "pins": [
        {
          "at": "14C.4",
          "confidence": "read"
        },
        {
          "at": "12C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C67",
      "active": "low",
      "printed": "C67~",
      "pins": [
        {
          "at": "14C.10",
          "confidence": "read"
        },
        {
          "at": "12C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C89",
      "active": "low",
      "printed": "C89~",
      "pins": [
        {
          "at": "14B.1",
          "confidence": "read"
        },
        {
          "at": "12C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C101",
      "active": "low",
      "printed": "C101~",
      "pins": [
        {
          "at": "14B.13",
          "confidence": "read"
        },
        {
          "at": "12C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C123",
      "active": "low",
      "printed": "C123~",
      "pins": [
        {
          "at": "14B.10",
          "confidence": "read"
        },
        {
          "at": "12C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C145",
      "active": "low",
      "printed": "C145~",
      "pins": [
        {
          "at": "14B.4",
          "confidence": "read"
        },
        {
          "at": "12C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_8",
      "active": "none",
      "pins": [
        {
          "at": "12C.8",
          "confidence": "read"
        },
        {
          "at": "10D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_4",
      "active": "none",
      "pins": [
        {
          "at": "12D.4",
          "confidence": "read"
        },
        {
          "at": "10D.12",
          "confidence": "read"
        },
        {
          "at": "C-12D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB9",
      "active": "low",
      "printed": "SB9~",
      "pins": [
        {
          "at": "10D.11",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DHS0",
      "active": "low",
      "printed": "DHS0~",
      "pins": [
        {
          "at": "P.57",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DHS1",
      "active": "low",
      "printed": "DHS1~",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DWG",
      "active": "low",
      "printed": "DWG~",
      "pins": [
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEG",
      "active": "low",
      "printed": "DEG~",
      "pins": [
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DWD",
      "active": "low",
      "printed": "DWD~",
      "pins": [
        {
          "at": "P.69",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRG",
      "active": "low",
      "printed": "DRG~",
      "pins": [
        {
          "at": "P.71",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RRD",
      "active": "low",
      "printed": "RRD~",
      "pins": [
        {
          "at": "P.73",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CRC",
      "active": "low",
      "printed": "CRC~",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CREADY",
      "active": "low",
      "printed": "CREADY~",
      "pins": [
        {
          "at": "P.77",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CEYL",
      "active": "low",
      "printed": "CEYL~",
      "pins": [
        {
          "at": "P.79",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FAULT",
      "active": "low",
      "printed": "FAULT~",
      "pins": [
        {
          "at": "P.81",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SEEK ERR",
      "active": "low",
      "printed": "SEEK ERR~",
      "pins": [
        {
          "at": "P.83",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SECTOR",
      "active": "low",
      "printed": "SECTOR~",
      "pins": [
        {
          "at": "P.85",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CART INDEX",
      "active": "low",
      "printed": "CART INDEX~",
      "pins": [
        {
          "at": "P.87",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "US1",
      "active": "low",
      "printed": "US1~",
      "pins": [
        {
          "at": "P.89",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "US2",
      "active": "low",
      "printed": "US2~",
      "pins": [
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "US3",
      "active": "low",
      "printed": "US3~",
      "pins": [
        {
          "at": "P.93",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "US4",
      "active": "low",
      "printed": "US4~",
      "pins": [
        {
          "at": "P.95",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1039",
    "partNumber": "322038",
    "title": "Disc Timing",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Disc timing",
    "printVersion": "V",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "I",
        "eco": "_"
      },
      {
        "print": "V",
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
    "chipset": [
      {
        "name": "SN74199",
        "description": "8 bit shift register x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74199.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322038.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322038.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322038.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322038.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322038.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322038.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322038.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322038.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322038.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322038.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322038.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322038.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322038.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1039-disc-timing-files/sources/2A39-p49.png",
      "title": "2A39 DISC TIMING (book page 49)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 49,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "DISC TIMING",
      "source": 1,
      "sheetNumber": "2A39"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2946,
      "y": 884,
      "width": 123,
      "height": 479,
      "kind": "chip",
      "ref": "16-17B",
      "by": "tool",
      "score": 0.742
    },
    {
      "source": 1,
      "x": 2944,
      "y": 276,
      "width": 123,
      "height": 481,
      "kind": "chip",
      "ref": "16-17D",
      "by": "tool",
      "score": 0.759
    },
    {
      "source": 1,
      "x": 439,
      "y": 751,
      "width": 124,
      "height": 331,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0.424
    },
    {
      "source": 1,
      "x": 1785,
      "y": 1039,
      "width": 66,
      "height": 359,
      "kind": "chip",
      "ref": "12A",
      "by": "tool",
      "score": 0.788
    },
    {
      "source": 1,
      "x": 437,
      "y": 248,
      "width": 125,
      "height": 332,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0.431
    },
    {
      "source": 1,
      "x": 442,
      "y": 1251,
      "width": 123,
      "height": 331,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0.307
    },
    {
      "source": 1,
      "x": 445,
      "y": 2064,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "ref": "8A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.482
    },
    {
      "source": 1,
      "x": 710,
      "y": 1737,
      "width": 64,
      "height": 126,
      "kind": "gate",
      "ref": "8A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.654
    },
    {
      "source": 1,
      "x": 443,
      "y": 1724,
      "width": 63,
      "height": 125,
      "kind": "gate",
      "ref": "6B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.434
    },
    {
      "source": 1,
      "x": 711,
      "y": 2078,
      "width": 65,
      "height": 124,
      "kind": "gate",
      "ref": "6B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.409
    },
    {
      "source": 1,
      "x": 2320,
      "y": 237,
      "width": 65,
      "height": 124,
      "kind": "gate",
      "ref": "6D",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.649
    },
    {
      "source": 1,
      "x": 3124,
      "y": 1533,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "10D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.325
    },
    {
      "source": 1,
      "x": 2562,
      "y": 812,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "ref": "10D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.489
    },
    {
      "source": 1,
      "x": 2918,
      "y": 1446,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "10D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.529
    },
    {
      "source": 1,
      "x": 1784,
      "y": 861,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "10D",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.832
    },
    {
      "source": 1,
      "x": 235,
      "y": 606,
      "width": 61,
      "height": 64,
      "kind": "gate",
      "ref": "8D",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.326
    },
    {
      "source": 1,
      "x": 2056,
      "y": 1671,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "8D",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.317
    },
    {
      "source": 1,
      "x": 1214,
      "y": 1365,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "8D",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.396
    },
    {
      "source": 1,
      "x": 3213,
      "y": 1386,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "8D",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.515
    },
    {
      "source": 1,
      "x": 1211,
      "y": 420,
      "width": 35,
      "height": 125,
      "kind": "gate",
      "ref": "8B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.614
    },
    {
      "source": 1,
      "x": 1211,
      "y": 242,
      "width": 35,
      "height": 124,
      "kind": "gate",
      "ref": "8B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.364
    },
    {
      "source": 1,
      "x": 1783,
      "y": 476,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "ref": "4A",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.356
    },
    {
      "source": 1,
      "x": 1783,
      "y": 595,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "4A",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.455
    },
    {
      "source": 1,
      "x": 1782,
      "y": 239,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "4A",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.394
    },
    {
      "source": 1,
      "x": 1782,
      "y": 358,
      "width": 65,
      "height": 66,
      "kind": "gate",
      "ref": "4A",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.361
    },
    {
      "source": 1,
      "x": 1211,
      "y": 598,
      "width": 36,
      "height": 124,
      "kind": "gate",
      "ref": "12B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.573
    },
    {
      "source": 1,
      "x": 2265,
      "y": 1745,
      "width": 34,
      "height": 124,
      "kind": "gate",
      "ref": "12B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.489
    },
    {
      "source": 1,
      "x": 1936,
      "y": 1687,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "4D",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.305
    },
    {
      "source": 1,
      "x": 2443,
      "y": 1123,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "4D",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.554
    },
    {
      "source": 1,
      "x": 2146,
      "y": 1878,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "4D",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.635
    },
    {
      "source": 1,
      "x": 1933,
      "y": 668,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "4D",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.615
    },
    {
      "source": 1,
      "x": 2800,
      "y": 1431,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "4D",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.59
    },
    {
      "source": 1,
      "x": 259,
      "y": 515,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "4D",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.579
    },
    {
      "source": 1,
      "x": 1212,
      "y": 775,
      "width": 35,
      "height": 243,
      "kind": "gate",
      "ref": "10B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.488
    },
    {
      "source": 1,
      "x": 1637,
      "y": 2160,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "14A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.45
    },
    {
      "source": 1,
      "x": 3211,
      "y": 677,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "14C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.492
    },
    {
      "source": 1,
      "x": 3210,
      "y": 559,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "14C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.502
    },
    {
      "source": 1,
      "x": 3209,
      "y": 322,
      "width": 38,
      "height": 63,
      "kind": "gate",
      "ref": "14C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.54
    },
    {
      "source": 1,
      "x": 3211,
      "y": 440,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "14C",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.632
    },
    {
      "source": 1,
      "x": 2056,
      "y": 1791,
      "width": 64,
      "height": 64,
      "kind": "gate",
      "ref": "17A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.659
    },
    {
      "source": 1,
      "x": 2769,
      "y": 1299,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "17A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.766
    },
    {
      "source": 1,
      "x": 2619,
      "y": 280,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "ref": "17A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.717
    },
    {
      "source": 1,
      "x": 2767,
      "y": 397,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "ref": "17A",
      "gateKind": "other",
      "by": "tool",
      "score": 0.757
    },
    {
      "source": 1,
      "x": 3212,
      "y": 1159,
      "width": 35,
      "height": 69,
      "kind": "gate",
      "ref": "14B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.602
    },
    {
      "source": 1,
      "x": 3212,
      "y": 922,
      "width": 35,
      "height": 71,
      "kind": "gate",
      "ref": "14B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.473
    },
    {
      "source": 1,
      "x": 3212,
      "y": 1047,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "14B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.469
    },
    {
      "source": 1,
      "x": 3212,
      "y": 1282,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "14B",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.53
    },
    {
      "source": 1,
      "x": 593,
      "y": 2093,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "6A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.562
    },
    {
      "source": 1,
      "x": 593,
      "y": 1740,
      "width": 31,
      "height": 79,
      "kind": "gate",
      "ref": "6A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.533
    },
    {
      "source": 1,
      "x": 323,
      "y": 1844,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "ref": "6A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.513
    },
    {
      "source": 1,
      "x": 739,
      "y": 1959,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "6A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.587
    },
    {
      "source": 1,
      "x": 859,
      "y": 2194,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "6A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.486
    },
    {
      "source": 1,
      "x": 858,
      "y": 1767,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "6A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.605
    },
    {
      "source": 1,
      "x": 796,
      "y": 807,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "4B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.54
    },
    {
      "source": 1,
      "x": 794,
      "y": 305,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "4B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.539
    },
    {
      "source": 1,
      "x": 706,
      "y": 360,
      "width": 33,
      "height": 70,
      "kind": "gate",
      "ref": "4B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.561
    },
    {
      "source": 1,
      "x": 706,
      "y": 750,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "4B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.601
    },
    {
      "source": 1,
      "x": 704,
      "y": 247,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "4B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.519
    },
    {
      "source": 1,
      "x": 795,
      "y": 423,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "4B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.601
    },
    {
      "source": 1,
      "x": 1783,
      "y": 744,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "12D",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.682
    },
    {
      "source": 1,
      "x": 2442,
      "y": 1005,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "12D",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.633
    },
    {
      "source": 1,
      "x": 2415,
      "y": 1759,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "12D",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.579
    },
    {
      "source": 1,
      "x": 859,
      "y": 2091,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "12D",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.639
    },
    {
      "source": 1,
      "x": 1333,
      "y": 952,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "17D",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.517
    },
    {
      "source": 1,
      "x": 2470,
      "y": 266,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "17D",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.633
    },
    {
      "source": 1,
      "x": 2534,
      "y": 1758,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "17D",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.635
    },
    {
      "source": 1,
      "x": 1212,
      "y": 1071,
      "width": 35,
      "height": 241,
      "kind": "gate",
      "ref": "10C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.575
    },
    {
      "source": 1,
      "x": 2441,
      "y": 709,
      "width": 35,
      "height": 243,
      "kind": "gate",
      "ref": "12C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.565
    },
    {
      "source": 1,
      "x": 843,
      "y": 1391,
      "width": 96,
      "height": 192,
      "kind": "chip",
      "ref": "14D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1756,
      "y": 2065,
      "width": 96,
      "height": 192,
      "kind": "chip",
      "ref": "14D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1786,
      "y": 1598,
      "width": 64,
      "height": 243,
      "kind": "gate",
      "ref": "10A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.609
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 49,
        "sheetNumber": "2A39",
        "revision": "1039/V",
        "title": "DISC TIMING",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322038-1.jpg",
        "catalogueFile": "322038/322038-Component Side - PCB Version I.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322038-2.jpg",
        "catalogueFile": "322038/322038-Solder Side - PCB Version I.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322038-3.jpg",
        "catalogueFile": "322038/322038-Component Side - PCB Version V.jpg",
        "side": "component",
        "version": "V",
        "caption": "Component side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322038-4.jpg",
        "catalogueFile": "322038/322038-Solder Side - PCB Version V.jpg",
        "side": "solder",
        "version": "V",
        "caption": "Solder side, PCB version V"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322038.html",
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
      "x": 2946,
      "y": 884,
      "width": 123,
      "height": 479,
      "kind": "chip",
      "code": "16-17B",
      "type": "74199",
      "readBy": "a person, 2026-12-24",
      "score": 0.742,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74199; the drawing writes the position as 16/17B (the chip covers both positions)",
      "found": {
        "x": 2935,
        "y": 789,
        "width": 150,
        "height": 705
      }
    },
    {
      "source": 1,
      "x": 2944,
      "y": 276,
      "width": 123,
      "height": 481,
      "kind": "chip",
      "code": "16-17D",
      "type": "74199",
      "readBy": "a person, 2026-12-24",
      "score": 0.759,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74199; the drawing writes the position as 16/17D (the chip covers both positions)",
      "found": {
        "x": 2939,
        "y": 171,
        "width": 142,
        "height": 709
      }
    },
    {
      "source": 1,
      "x": 439,
      "y": 751,
      "width": 124,
      "height": 331,
      "kind": "chip",
      "code": "6C",
      "type": "74163",
      "score": 0.424,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74163",
      "found": {
        "x": 446,
        "y": 690,
        "width": 111,
        "height": 384
      }
    },
    {
      "source": 1,
      "x": 1785,
      "y": 1039,
      "width": 66,
      "height": 359,
      "kind": "chip",
      "code": "12A",
      "type": "8095",
      "score": 0.788,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written (8097) 8095 in the box; the parts list has 1 pk DM8095",
      "found": {
        "x": 1780,
        "y": 975,
        "width": 75,
        "height": 486
      }
    },
    {
      "source": 1,
      "x": 437,
      "y": 248,
      "width": 125,
      "height": 332,
      "kind": "chip",
      "code": "4C",
      "type": "74163",
      "readBy": "a person, 2026-12-24",
      "score": 0.431,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74163",
      "found": {
        "x": 445,
        "y": 222,
        "width": 121,
        "height": 296
      }
    },
    {
      "source": 1,
      "x": 442,
      "y": 1251,
      "width": 123,
      "height": 331,
      "kind": "chip",
      "code": "8C",
      "type": "74163",
      "readBy": "a person, 2026-12-24",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74163",
      "found": {
        "x": 462,
        "y": 1316,
        "width": 87,
        "height": 243
      }
    },
    {
      "source": 1,
      "x": 445,
      "y": 2064,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "8A",
      "type": "7451",
      "readBy": "a person, 2026-12-24",
      "score": 0.482,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "split box with two AND groups and an X (AND-OR-INVERT); the parts list has 3 pk 7451: 6D, 6B, 8A",
      "found": {
        "x": 442,
        "y": 2069,
        "width": 55,
        "height": 121
      }
    },
    {
      "source": 1,
      "x": 1786,
      "y": 1598,
      "width": 64,
      "height": 243,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "10A",
      "readBy": "a person, 2026-12-24",
      "score": 0.609,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "split box with four AND groups and an X (AND-OR-INVERT); the parts list has 1 pk 7454, which has no catalogue file, so the type is left empty",
      "found": {
        "x": 1785,
        "y": 1656,
        "width": 49,
        "height": 132
      }
    },
    {
      "source": 1,
      "x": 443,
      "y": 1724,
      "width": 63,
      "height": 125,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "6B",
      "type": "7451",
      "readBy": "a person, 2026-12-24",
      "score": 0.434,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "split box with two AND groups and an X (AND-OR-INVERT); the parts list has 3 pk 7451: 6D, 6B, 8A",
      "found": {
        "x": 441,
        "y": 1728,
        "width": 50,
        "height": 122
      }
    },
    {
      "source": 1,
      "x": 2320,
      "y": 237,
      "width": 65,
      "height": 124,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "6D",
      "type": "7451",
      "readBy": "a person, 2026-12-24",
      "score": 0.649,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "split box with two AND groups and an X (AND-OR-INVERT); the parts list has 3 pk 7451: 6D, 6B, 8A",
      "found": {
        "x": 2318,
        "y": 241,
        "width": 49,
        "height": 121
      }
    },
    {
      "source": 1,
      "x": 711,
      "y": 2078,
      "width": 65,
      "height": 124,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "6B",
      "type": "7451",
      "readBy": "a person, 2026-12-24",
      "score": 0.409,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "split box with two AND groups and an X (AND-OR-INVERT); the parts list has 3 pk 7451: 6D, 6B, 8A",
      "found": {
        "x": 709,
        "y": 2085,
        "width": 49,
        "height": 114
      }
    },
    {
      "source": 1,
      "x": 710,
      "y": 1737,
      "width": 64,
      "height": 126,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "8A",
      "type": "7451",
      "readBy": "a person, 2026-12-24",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "split box with two AND groups and an X (AND-OR-INVERT); the parts list has 3 pk 7451: 6D, 6B, 8A",
      "found": {
        "x": 707,
        "y": 1743,
        "width": 46,
        "height": 117
      }
    },
    {
      "source": 1,
      "x": 3124,
      "y": 1533,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "10D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.325,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 2 pk 7400: 10D, 14A",
      "found": {
        "x": 3109,
        "y": 1490,
        "width": 52,
        "height": 96
      }
    },
    {
      "source": 1,
      "x": 235,
      "y": 606,
      "width": 61,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "8D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box followed by a triangle half (AND); the parts list has 1 pk 7408",
      "found": {
        "x": 230,
        "y": 608,
        "width": 65,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 1211,
      "y": 420,
      "width": 35,
      "height": 125,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.614,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain four-input box (NAND); the parts list has 2 pk 7420: 8B, 12B",
      "found": {
        "x": 1209,
        "y": 434,
        "width": 42,
        "height": 96
      }
    },
    {
      "source": 1,
      "x": 1783,
      "y": 476,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "4A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 1 pk 7432",
      "found": {
        "x": 1789,
        "y": 473,
        "width": 58,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1783,
      "y": 595,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "4A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.455,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 1 pk 7432",
      "found": {
        "x": 1788,
        "y": 594,
        "width": 59,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1782,
      "y": 239,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "4A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.394,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 1 pk 7432",
      "found": {
        "x": 1787,
        "y": 240,
        "width": 61,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2056,
      "y": 1671,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "8D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box followed by a triangle half (AND); the parts list has 1 pk 7408",
      "found": {
        "x": 2063,
        "y": 1666,
        "width": 52,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 1782,
      "y": 358,
      "width": 65,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "4A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.361,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 1 pk 7432",
      "found": {
        "x": 1788,
        "y": 360,
        "width": 60,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1211,
      "y": 242,
      "width": 35,
      "height": 124,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.364,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain four-input box (NAND); the parts list has 2 pk 7420: 8B, 12B",
      "found": {
        "x": 1209,
        "y": 260,
        "width": 40,
        "height": 91
      }
    },
    {
      "source": 1,
      "x": 1211,
      "y": 598,
      "width": 36,
      "height": 124,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.573,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain four-input box (NAND); the parts list has 2 pk 7420: 8B, 12B",
      "found": {
        "x": 1212,
        "y": 611,
        "width": 36,
        "height": 95
      }
    },
    {
      "source": 1,
      "x": 1214,
      "y": 1365,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "8D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.396,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box followed by a triangle half (AND); the parts list has 1 pk 7408",
      "found": {
        "x": 1220,
        "y": 1362,
        "width": 53,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 3213,
      "y": 1386,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "8D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.515,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box followed by a triangle half (AND); the parts list has 1 pk 7408",
      "found": {
        "x": 3219,
        "y": 1388,
        "width": 53,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1936,
      "y": 1687,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.305,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 1931,
        "y": 1668,
        "width": 44,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 1212,
      "y": 775,
      "width": 35,
      "height": 243,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.488,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain tall box with eight inputs (NAND); the parts list has 3 pk 7430: 10B, 10C, 12C",
      "found": {
        "x": 1214,
        "y": 850,
        "width": 31,
        "height": 90
      }
    },
    {
      "source": 1,
      "x": 829,
      "y": 1766,
      "width": 43,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.358,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the input wire and pin number of the inverter 6A found as a gate; the inverter has its own box"
    },
    {
      "source": 1,
      "x": 2265,
      "y": 1745,
      "width": 34,
      "height": 124,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.489,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain four-input box (NAND); the parts list has 2 pk 7420: 8B, 12B",
      "found": {
        "x": 2267,
        "y": 1762,
        "width": 30,
        "height": 89
      }
    },
    {
      "source": 1,
      "x": 735,
      "y": 1756,
      "width": 39,
      "height": 68,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.389,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the X half of the and-or-invert gate 8A found as a gate; the whole gate has its own box"
    },
    {
      "source": 1,
      "x": 1637,
      "y": 2160,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "14A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.45,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 2 pk 7400: 10D, 14A",
      "found": {
        "x": 1637,
        "y": 2159,
        "width": 35,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 3211,
      "y": 677,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "14C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.492,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 12D, 14C, 14B",
      "found": {
        "x": 3212,
        "y": 676,
        "width": 35,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 3210,
      "y": 559,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "14C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.502,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 12D, 14C, 14B",
      "found": {
        "x": 3211,
        "y": 559,
        "width": 36,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2056,
      "y": 1791,
      "width": 64,
      "height": 64,
      "kind": "gate",
      "gate": "other",
      "code": "17A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.659,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals sign and two inputs (exclusive OR); the parts list has 1 pk 7486",
      "found": {
        "x": 2064,
        "y": 1794,
        "width": 46,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 3212,
      "y": 1159,
      "width": 35,
      "height": 69,
      "kind": "gate",
      "gate": "nor",
      "code": "14B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.602,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 12D, 14C, 14B",
      "found": {
        "x": 3213,
        "y": 1161,
        "width": 33,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 3209,
      "y": 322,
      "width": 38,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "14C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.54,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 12D, 14C, 14B",
      "found": {
        "x": 3212,
        "y": 321,
        "width": 34,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 593,
      "y": 2093,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.562,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 595,
        "y": 2097,
        "width": 37,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 796,
      "y": 807,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.54,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 798,
        "y": 810,
        "width": 34,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 794,
      "y": 305,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.539,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 796,
        "y": 308,
        "width": 36,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2769,
      "y": 1299,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "17A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.766,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals sign and two inputs (exclusive OR); the parts list has 1 pk 7486",
      "found": {
        "x": 2779,
        "y": 1303,
        "width": 45,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 3212,
      "y": 922,
      "width": 35,
      "height": 71,
      "kind": "gate",
      "gate": "nor",
      "code": "14B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.473,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 12D, 14C, 14B",
      "found": {
        "x": 3214,
        "y": 926,
        "width": 32,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 706,
      "y": 360,
      "width": 33,
      "height": 70,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.561,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 706,
        "y": 370,
        "width": 38,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2562,
      "y": 812,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "10D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.489,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 2 pk 7400: 10D, 14A",
      "found": {
        "x": 2565,
        "y": 813,
        "width": 32,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1783,
      "y": 744,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "12D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.682,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 12D, 14C, 14B",
      "found": {
        "x": 1787,
        "y": 741,
        "width": 30,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 706,
      "y": 750,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.601,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 709,
        "y": 752,
        "width": 34,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2443,
      "y": 1123,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 2446,
        "y": 1124,
        "width": 34,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 593,
      "y": 1740,
      "width": 31,
      "height": 79,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 594,
        "y": 1756,
        "width": 34,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2918,
      "y": 1446,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "10D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.529,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 2 pk 7400: 10D, 14A",
      "found": {
        "x": 2920,
        "y": 1445,
        "width": 30,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 323,
      "y": 1844,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.513,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 326,
        "y": 1845,
        "width": 34,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 3211,
      "y": 440,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "14C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.632,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 12D, 14C, 14B",
      "found": {
        "x": 3213,
        "y": 443,
        "width": 32,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 704,
      "y": 247,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.519,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 705,
        "y": 254,
        "width": 41,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 1333,
      "y": 952,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "17D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.517,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 1334,
        "y": 957,
        "width": 39,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 3212,
      "y": 1047,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "14B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.469,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 12D, 14C, 14B",
      "found": {
        "x": 3214,
        "y": 1046,
        "width": 30,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 739,
      "y": 1959,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.587,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 742,
        "y": 1961,
        "width": 33,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2619,
      "y": 280,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "gate": "other",
      "code": "17A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.717,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals sign and two inputs (exclusive OR); the parts list has 1 pk 7486",
      "found": {
        "x": 2627,
        "y": 290,
        "width": 46,
        "height": 42
      }
    },
    {
      "source": 1,
      "x": 2767,
      "y": 397,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "gate": "other",
      "code": "17A",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.757,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals sign and two inputs (exclusive OR); the parts list has 1 pk 7486",
      "found": {
        "x": 2777,
        "y": 404,
        "width": 42,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 1212,
      "y": 1071,
      "width": 35,
      "height": 241,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.575,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain tall box with eight inputs (NAND); the parts list has 3 pk 7430: 10B, 10C, 12C",
      "found": {
        "x": 1217,
        "y": 1167,
        "width": 32,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 859,
      "y": 2194,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.486,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 862,
        "y": 2198,
        "width": 33,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2470,
      "y": 266,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "17D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.633,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 2474,
        "y": 269,
        "width": 33,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 286,
      "y": 526,
      "width": 39,
      "height": 48,
      "kind": "gate",
      "gate": "nand",
      "code": "4D",
      "score": 0.319,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the output wire and pin number of the inverter 4D found as a gate; the inverter has its own box"
    },
    {
      "source": 1,
      "x": 2146,
      "y": 1878,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.635,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 2149,
        "y": 1883,
        "width": 34,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1933,
      "y": 668,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "4D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.615,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 1935,
        "y": 673,
        "width": 37,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2800,
      "y": 1431,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.59,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 2803,
        "y": 1435,
        "width": 33,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2441,
      "y": 709,
      "width": 35,
      "height": 243,
      "kind": "gate",
      "gate": "nand",
      "code": "12C",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.565,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain tall box with eight inputs (NAND); the parts list has 3 pk 7430: 10B, 10C, 12C",
      "found": {
        "x": 2446,
        "y": 804,
        "width": 31,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2442,
      "y": 1005,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "12D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.633,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 12D, 14C, 14B",
      "found": {
        "x": 2446,
        "y": 1008,
        "width": 31,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1784,
      "y": 861,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "10D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.832,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 2 pk 7400: 10D, 14A",
      "found": {
        "x": 1788,
        "y": 863,
        "width": 29,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 858,
      "y": 1767,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.605,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 860,
        "y": 1772,
        "width": 35,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 3212,
      "y": 1282,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "14B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.53,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 12D, 14C, 14B",
      "found": {
        "x": 3217,
        "y": 1280,
        "width": 27,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 795,
      "y": 423,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.601,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 797,
        "y": 428,
        "width": 34,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2534,
      "y": 1758,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "17D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.635,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 2537,
        "y": 1764,
        "width": 34,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2415,
      "y": 1759,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "12D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.579,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 12D, 14C, 14B",
      "found": {
        "x": 2418,
        "y": 1762,
        "width": 31,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 259,
      "y": 515,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.579,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 4B, 6A, 4D, 17D",
      "found": {
        "x": 262,
        "y": 524,
        "width": 39,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 859,
      "y": 2091,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "12D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.639,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 12D, 14C, 14B",
      "found": {
        "x": 866,
        "y": 2099,
        "width": 32,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 843,
      "y": 1391,
      "width": 96,
      "height": 192,
      "kind": "chip",
      "code": "14D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 14D; no type written in the box; the parts list has 1 pk 74123"
    },
    {
      "source": 1,
      "x": 1756,
      "y": 2065,
      "width": 96,
      "height": 192,
      "kind": "chip",
      "code": "14D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 14D; no type written in the box; the parts list has 1 pk 74123"
    }
  ]
}
