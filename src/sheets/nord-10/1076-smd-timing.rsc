{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 11,
    "modified": "2027-01-02T01:17:13Z"
  },
  "sheet": {
    "id": "2A76",
    "title": "SMD TIMING",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 91
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list printed on the page: 1 pk 74S04, 4 7400, 3 7402, 3 7404, 2 7410, 1 74S20, 1 7430, 1 7432, 1 7442, 2 74S51, 1 74S64, 1 7474, 1 74S86, 1 74S151, 1 74163, 4 74S163, 2 74199, Totalt 30 pk. The 30 positions read on the page add up to this list.\nsheet 1: Types of the gate packs come from that list and the symbol, not from a type printed at the symbol: AND-OR-INVERT halves with an S at the foot = 74S51 (7C, 5D; pins 2,3,4,5>6 and 10,9,13,1>8 fit the 7451); four-input NAND with an S = 74S20 (9C); box with an equal sign and an S = 74S86 (9D); inverters with an S = 74S04 (18B, all six gates used: 1>2, 3>4, 5>6, 9>8, 11>10, 13>12) and without = 7404 (15A, 11B, 2C); box with an X = 7402 (13A, 18D, 15C; pins 2,3>1 5,6>4 8,9>10 11,12>13); plain two-input box = 7400 (13B, 13C, 3A, 3B); three-input box = 7410 (9B, 3D); eight-input box = 7430 (18C); X box with half box = 7432 (11C).\nsheet 1: 7B: 74S64 is printed under the box. 5B is printed 74163 (no S); the other four counters are printed 74S163.\nsheet 1: Connector: the circles on this page run from 11 to 46 and the names printed at them are the card's own (M3, PH1-PH8, TD, SB9, SB10, SEC, SYNCHC, B15, B31 ...), not the bus names of nord10-io-card-backplane; no supply pin is drawn at a circle. So the plug is NORD10-CARD-EDGE with no connector line.\nsheet 1: R-7D-1 (printed 1k) and C-7D-1 (printed 10 uF) carry no name and no position on the drawing; they stand alone at the foot of the page, below 7D, and are named after that chip. The capacitor is drawn with one plate as an open bar (the upper one, on H) and no + sign printed; pin 1 = the H end, pin 2 = the ground end.\nsheet 1: 9D: the four gates are exclusive OR (box with an equal sign); the gate kinds of the format have no exclusive OR, so they are written other.\nsheet 1: 7C/6 = NOT(2 AND 3 OR 4 AND 5); 7C/8 = NOT(10 AND 9 OR 13 AND 1); 5D/8 = NOT(10 AND 9 OR 1 AND 13), the groups as the dividing line in each box shows. 7B: the dividing lines in the box make the groups 11,12,1,13 / 10,9 / 4,6,5 / 2,3, which is the 74S64.\nsheet 1: 18B_9: circle 33 prints CL with level digit 0 and its wire goes to 18B pin 9 only, with no diamond. The output of 18B pin 10 is ALSO printed CL 0, with a diamond, and is wired to 18A pin 2. The two are different wires (plug pin 33 > 18B 9/8 > CL 1 > 18B 11/10 > CL 0); joining them by name would tie the output 18B pin 10 to the plug pin. Every other end printed CL 0 (15B, 10A, 5B pin 2, 7D pin 3, 11C pin 4) is put on the net with the diamond; the net at the plug is named after 18B pin 9.\nsheet 1: 18A pin 11 runs to 15A pin 9 with no name on it (the name BC3 0 is at the inverter output); 15B pin 12 runs to 18B pin 13 with no name (BC6 0 at the output). BC6 0 ends at its diamond; no other end on the page carries that name.\nsheet 1: 18A: the H wire meets pin 7 with a dot and goes on to pin 10. 15B: pin 7 comes down from the BCY1 wire (dot at 18A pin 15 and at 15A pin 13); pin 10 has its own short wire to an H. 10A and 5B: pin 7 is printed BCY1 1, pin 10 comes from the carry of the counter above.\nsheet 1: Not on the drawing: the data inputs 3, 4, 5, 6 of the five counters, outputs 13, 12, 11 of 10A and 5B, pin 15 of 5B, and every supply pin. None are written.\nsheet 1: GB 0 carries the text (Bit 384-391). The second letter of GB is drawn like the B of BC, and is read as B, not 8. B7 0 at the diamond after 9B pin 6 is drawn like 87; the same signal is printed B7 0 at 4C pin 13.\nsheet 1: 8A: H meets pin 7 with a dot and goes on to pin 10. Outputs 11 and 15 and the data inputs are not drawn.\nsheet 1: 6A: the circles 12, 14, 27, 18, 20, 22, 24, 26 are staggered in two columns and the lines of pins 2, 4, 6 pass close under the circles of the pins above; each line ends at its own circle. Outputs 10 and 11 are not drawn. Pin 12 (input D) goes to a ground symbol.\nsheet 1: 4C: the wire from 7C pin 6 forks at a dot to pins 4 and 1. Pin 7 goes to a ground symbol. Pin 6 is not drawn.\nsheet 1: 7B inputs: a bracket joins pins 11 and 12 and runs down (dot at 12) to the GB 1 wire at pin 13 (dot); the PH14 1 wire to pin 1 crosses that bracket with no dot. Pins 6 and 5 are joined by a bracket on C15 1; pins 2 and 3 by a bracket on the wire from 11B pin 4.\nsheet 1: 7B_8, OPEN: the wire from 7B pin 8 runs to 13A pin 12. Circle 23 stands on that wire: its outline touches the wire from above (checked in the picture's pixels: no gap), there is no dot, and a short wire goes from the circle to 13A pin 11. Circle 23 has no name. Read here as one wire (7B pin 8, 13A pins 11 and 12, plug pin 23), because a plug pin with no name of its own that only feeds a gate input is found nowhere else on the page; 13A.11 and P.23 are marked inferred for that reason. The other reading is that plug pin 23 is a separate input to 13A pin 11.\nsheet 1: SB10 0 at circle 31 carries the text (COMPARE ERROR). 7D: only this half of the 7474 is drawn (pins 1, 2, 3, 4, 5).\nsheet 1: RD: circle 19 is printed DRD 1; circles 19 and 29 are joined at a dot and the wire ends in a diamond printed RD 1, the name the input of 11B pin 11 carries. Circle 29 has no name of its own. The net is written RD.\nsheet 1: Between the two 74199: three wires run from pins 13, 11, 23 of 11-12D straight down to pins 13, 11, 23 of 15-16D (each number stands left of its wire). The wire of pin 13 takes 13C pin 6 at a dot; the wire of pin 11 has a dot with a wire to a ground symbol, which crosses the wire of pin 23; the wire of pin 23 has its own dot and wire to a second ground symbol. Both end in ground, so the crossing changes nothing.\nsheet 1: 11-12D pins 1 and 2 are joined at a dot to a ground symbol above the chip; 15-16D pins 1 and 2 the same below the chip. CLEC 0 goes to pin 14 of both (dot on the wire from 11C pin 8 under 15-16D; printed name at 11-12D).\nsheet 1: 11-12D pin 8: the wire is not inked for the first 25 pixels beside the chip edge; it starts at the dot of the C2 1 diamond and the branch to 18D pin 6, at the height of the printed 8.\nsheet 1: 9D pin 6 (CT 1): the wire turns down to 9D pin 1 and goes on to a dot with the CT 1 diamond and to 11-12D pin 3.\nsheet 1: SB9 0 at circle 30 carries the text (PARITY ERROR). The RG 1 wire from 2C pin 2 has a dot with a branch up to 3D pin 3.\nsheet 1: 11C pins 1 and 2 each end in a filled dot with the text \"Brukt til gjennomføring\" (used for a feed-through) and no name; what they join on the board is not on the drawing, so both are open. Pin 3 is a short stub.\nPins drawn as unconnected stubs: 11C.3\nOPEN, pins not settled from the drawing (left out of every net): 11C.1 11C.2"
  },
  "parts": [
    {
      "ref": "15-16D",
      "type": "74199",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11-12D",
      "type": "74199",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "74163",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "7442",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7D",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "74S64",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7C",
      "type": "74S51",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "74S51",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11C",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18D",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15C",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "74S04",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9B",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3D",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "74S151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "74S163",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "74S163",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15B",
      "type": "74S163",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "74S163",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9C",
      "type": "74S20",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9D",
      "type": "74S86",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-7D-1",
      "type": "C",
      "confidence": "read",
      "value": "10UF",
      "page": "1"
    },
    {
      "ref": "R-7D-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "15A/10",
      "part": "15A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "15A/8",
      "part": "15A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "15A/12",
      "part": "15A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "15A/6",
      "part": "15A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "18B/10",
      "part": "18B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "18B/2",
      "part": "18B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "18B/12",
      "part": "18B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "18B/4",
      "part": "18B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "18B/8",
      "part": "18B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "18B/6",
      "part": "18B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11B/2",
      "part": "11B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "11B/4",
      "part": "11B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "11B/10",
      "part": "11B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "11B/8",
      "part": "11B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2C/8",
      "part": "2C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2C/2",
      "part": "2C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "2C/6",
      "part": "2C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "2C/10",
      "part": "2C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "9B/8",
      "part": "9B",
      "kind": "nand",
      "inputs": [
        11,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "9B/6",
      "part": "9B",
      "kind": "nand",
      "inputs": [
        3,
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "3D/12",
      "part": "3D",
      "kind": "nand",
      "inputs": [
        2,
        1,
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "3D/6",
      "part": "3D",
      "kind": "nand",
      "inputs": [
        4,
        5,
        3
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "13B/11",
      "part": "13B",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "13B/3",
      "part": "13B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "13C/6",
      "part": "13C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "13C/11",
      "part": "13C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "3A/11",
      "part": "3A",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "3A/8",
      "part": "3A",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3A/6",
      "part": "3A",
      "kind": "nand",
      "inputs": [
        5,
        4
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
      "id": "3B/8",
      "part": "3B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "9C/8",
      "part": "9C",
      "kind": "nand",
      "inputs": [
        10,
        12,
        13,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "9C/6",
      "part": "9C",
      "kind": "nand",
      "inputs": [
        2,
        1,
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "18C/8",
      "part": "18C",
      "kind": "nand",
      "inputs": [
        4,
        3,
        12,
        11,
        5,
        1,
        6,
        2
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13A/1",
      "part": "13A",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "13A/10",
      "part": "13A",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "13A/13",
      "part": "13A",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "13A/4",
      "part": "13A",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "18D/1",
      "part": "18D",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "18D/4",
      "part": "18D",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "18D/10",
      "part": "18D",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "18D/13",
      "part": "18D",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "15C/4",
      "part": "15C",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "15C/1",
      "part": "15C",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "15C/10",
      "part": "15C",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "15C/13",
      "part": "15C",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "11C/6",
      "part": "11C",
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11C/8",
      "part": "11C",
      "kind": "or",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11C/11",
      "part": "11C",
      "kind": "or",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "11C/3",
      "part": "11C",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "9D/6",
      "part": "9D",
      "kind": "other",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "9D/3",
      "part": "9D",
      "kind": "other",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "9D/8",
      "part": "9D",
      "kind": "other",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "9D/11",
      "part": "9D",
      "kind": "other",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "7C/6",
      "part": "7C",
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
      "id": "7C/8",
      "part": "7C",
      "kind": "and-or-invert",
      "inputs": [
        10,
        9,
        13,
        1
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5D/8",
      "part": "5D",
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
      "id": "7B/8",
      "part": "7B",
      "kind": "and-or-invert",
      "inputs": [
        11,
        12,
        1,
        13,
        10,
        9,
        4,
        6,
        5,
        2,
        3
      ],
      "output": 8,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-7D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "R-7D-1.2",
          "confidence": "read"
        },
        {
          "at": "C-7D-1.1",
          "confidence": "read"
        },
        {
          "at": "18A.7",
          "confidence": "read"
        },
        {
          "at": "18A.10",
          "confidence": "read"
        },
        {
          "at": "18A.9",
          "confidence": "read"
        },
        {
          "at": "15B.10",
          "confidence": "read"
        },
        {
          "at": "15B.9",
          "confidence": "read"
        },
        {
          "at": "10A.9",
          "confidence": "read"
        },
        {
          "at": "5B.9",
          "confidence": "read"
        },
        {
          "at": "8A.7",
          "confidence": "read"
        },
        {
          "at": "8A.10",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "7D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "C-7D-1.2",
          "confidence": "read"
        },
        {
          "at": "6A.12",
          "confidence": "read"
        },
        {
          "at": "4C.7",
          "confidence": "read"
        },
        {
          "at": "11-12D.1",
          "confidence": "read"
        },
        {
          "at": "11-12D.2",
          "confidence": "read"
        },
        {
          "at": "11-12D.11",
          "confidence": "read"
        },
        {
          "at": "11-12D.23",
          "confidence": "read"
        },
        {
          "at": "15-16D.11",
          "confidence": "read"
        },
        {
          "at": "15-16D.23",
          "confidence": "read"
        },
        {
          "at": "15-16D.1",
          "confidence": "read"
        },
        {
          "at": "15-16D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CL",
      "active": "high",
      "pins": [
        {
          "at": "18B.11",
          "confidence": "read"
        },
        {
          "at": "18B.8",
          "confidence": "read"
        },
        {
          "at": "13C.4",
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
          "at": "18B.10",
          "confidence": "read"
        },
        {
          "at": "18A.2",
          "confidence": "read"
        },
        {
          "at": "15B.2",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        },
        {
          "at": "5B.2",
          "confidence": "read"
        },
        {
          "at": "11C.4",
          "confidence": "read"
        },
        {
          "at": "7D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_9",
      "active": "none",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "18B.9",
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
          "at": "18A.1",
          "confidence": "read"
        },
        {
          "at": "15B.1",
          "confidence": "read"
        },
        {
          "at": "10A.1",
          "confidence": "read"
        },
        {
          "at": "5B.1",
          "confidence": "read"
        },
        {
          "at": "4C.5",
          "confidence": "read"
        },
        {
          "at": "11C.5",
          "confidence": "read"
        },
        {
          "at": "11C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC0",
      "active": "high",
      "pins": [
        {
          "at": "18A.14",
          "confidence": "read"
        },
        {
          "at": "15A.11",
          "confidence": "read"
        },
        {
          "at": "9B.5",
          "confidence": "read"
        },
        {
          "at": "5D.1",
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
          "at": "15A.10",
          "confidence": "read"
        },
        {
          "at": "5D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC1",
      "active": "high",
      "pins": [
        {
          "at": "18A.13",
          "confidence": "read"
        },
        {
          "at": "9B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC2",
      "active": "high",
      "pins": [
        {
          "at": "18A.12",
          "confidence": "read"
        },
        {
          "at": "9B.3",
          "confidence": "read"
        },
        {
          "at": "3D.5",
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
          "at": "15A.9",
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
          "at": "15A.8",
          "confidence": "read"
        },
        {
          "at": "9B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BCY1",
      "active": "high",
      "pins": [
        {
          "at": "18A.15",
          "confidence": "read"
        },
        {
          "at": "15A.13",
          "confidence": "read"
        },
        {
          "at": "15B.7",
          "confidence": "read"
        },
        {
          "at": "10A.7",
          "confidence": "read"
        },
        {
          "at": "5B.7",
          "confidence": "read"
        },
        {
          "at": "13B.13",
          "confidence": "read"
        },
        {
          "at": "9C.10",
          "confidence": "read"
        },
        {
          "at": "13B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B15",
      "active": "low",
      "printed": "B15~",
      "pins": [
        {
          "at": "15A.12",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "4C.2",
          "confidence": "read"
        },
        {
          "at": "4C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC4",
      "active": "high",
      "pins": [
        {
          "at": "15B.14",
          "confidence": "read"
        },
        {
          "at": "18B.1",
          "confidence": "read"
        },
        {
          "at": "13B.12",
          "confidence": "read"
        },
        {
          "at": "5D.13",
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
          "at": "18B.2",
          "confidence": "read"
        },
        {
          "at": "5D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC5",
      "active": "high",
      "pins": [
        {
          "at": "15B.13",
          "confidence": "read"
        },
        {
          "at": "15A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_12",
      "active": "none",
      "pins": [
        {
          "at": "15B.12",
          "confidence": "read"
        },
        {
          "at": "18B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC6",
      "active": "low",
      "printed": "BC6~",
      "pins": [
        {
          "at": "18B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC7",
      "active": "high",
      "pins": [
        {
          "at": "15B.11",
          "confidence": "read"
        },
        {
          "at": "9B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BCY2",
      "active": "high",
      "pins": [
        {
          "at": "15B.15",
          "confidence": "read"
        },
        {
          "at": "10A.10",
          "confidence": "read"
        },
        {
          "at": "9C.12",
          "confidence": "read"
        },
        {
          "at": "13B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC8",
      "active": "high",
      "pins": [
        {
          "at": "10A.14",
          "confidence": "read"
        },
        {
          "at": "9B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BCY3",
      "active": "high",
      "pins": [
        {
          "at": "10A.15",
          "confidence": "read"
        },
        {
          "at": "5B.10",
          "confidence": "read"
        },
        {
          "at": "9C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BC12",
      "active": "high",
      "pins": [
        {
          "at": "5B.14",
          "confidence": "read"
        },
        {
          "at": "9C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GB",
      "active": "low",
      "printed": "GB~",
      "pins": [
        {
          "at": "9B.8",
          "confidence": "read"
        },
        {
          "at": "11B.1",
          "confidence": "read"
        },
        {
          "at": "13A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GB",
      "active": "high",
      "pins": [
        {
          "at": "11B.2",
          "confidence": "read"
        },
        {
          "at": "7B.11",
          "confidence": "read"
        },
        {
          "at": "7B.12",
          "confidence": "read"
        },
        {
          "at": "7B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B7",
      "active": "low",
      "printed": "B7~",
      "pins": [
        {
          "at": "9B.6",
          "confidence": "read"
        },
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "13A.2",
          "confidence": "read"
        },
        {
          "at": "4C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B391",
      "active": "high",
      "pins": [
        {
          "at": "13A.1",
          "confidence": "read"
        },
        {
          "at": "7C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B31",
      "active": "low",
      "printed": "B31~",
      "pins": [
        {
          "at": "13B.11",
          "confidence": "read"
        },
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "13A.8",
          "confidence": "read"
        },
        {
          "at": "4C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B8191",
      "active": "low",
      "printed": "B8191~",
      "pins": [
        {
          "at": "9C.8",
          "confidence": "read"
        },
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "4C.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15A_6",
      "active": "none",
      "pins": [
        {
          "at": "15A.6",
          "confidence": "read"
        },
        {
          "at": "13A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B63",
      "active": "high",
      "pins": [
        {
          "at": "13A.10",
          "confidence": "read"
        },
        {
          "at": "P.46",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B255",
      "active": "low",
      "printed": "B255~",
      "pins": [
        {
          "at": "13B.3",
          "confidence": "read"
        },
        {
          "at": "P.42",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD",
      "active": "low",
      "printed": "TD~",
      "pins": [
        {
          "at": "5D.8",
          "confidence": "read"
        },
        {
          "at": "P.21",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLB",
      "active": "low",
      "printed": "CLB~",
      "pins": [
        {
          "at": "11C.6",
          "confidence": "read"
        },
        {
          "at": "8A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SEC",
      "active": "low",
      "printed": "SEC~",
      "pins": [
        {
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        },
        {
          "at": "4C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "P1",
      "active": "high",
      "pins": [
        {
          "at": "8A.14",
          "confidence": "read"
        },
        {
          "at": "6A.15",
          "confidence": "read"
        },
        {
          "at": "4C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "P2",
      "active": "high",
      "pins": [
        {
          "at": "8A.13",
          "confidence": "read"
        },
        {
          "at": "6A.14",
          "confidence": "read"
        },
        {
          "at": "4C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "P3",
      "active": "high",
      "pins": [
        {
          "at": "8A.12",
          "confidence": "read"
        },
        {
          "at": "6A.13",
          "confidence": "read"
        },
        {
          "at": "4C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH1",
      "active": "low",
      "printed": "PH1~",
      "pins": [
        {
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "3A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH2",
      "active": "low",
      "printed": "PH2~",
      "pins": [
        {
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "3A.10",
          "confidence": "read"
        },
        {
          "at": "9C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH3",
      "active": "low",
      "printed": "PH3~",
      "pins": [
        {
          "at": "6A.3",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "3A.5",
          "confidence": "read"
        },
        {
          "at": "9C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH4",
      "active": "low",
      "printed": "PH4~",
      "pins": [
        {
          "at": "6A.4",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "3A.12",
          "confidence": "read"
        },
        {
          "at": "3A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH5",
      "active": "low",
      "printed": "PH5~",
      "pins": [
        {
          "at": "6A.5",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "3A.9",
          "confidence": "read"
        },
        {
          "at": "9C.4",
          "confidence": "read"
        },
        {
          "at": "2C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH6",
      "active": "low",
      "printed": "PH6~",
      "pins": [
        {
          "at": "6A.6",
          "confidence": "read"
        },
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "3A.4",
          "confidence": "read"
        },
        {
          "at": "9C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH7",
      "active": "low",
      "printed": "PH7~",
      "pins": [
        {
          "at": "6A.7",
          "confidence": "read"
        },
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "3A.2",
          "confidence": "read"
        },
        {
          "at": "11B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH8",
      "active": "low",
      "printed": "PH8~",
      "pins": [
        {
          "at": "6A.9",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RG",
      "active": "low",
      "printed": "RG~",
      "pins": [
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "2C.1",
          "confidence": "read"
        },
        {
          "at": "7C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RG",
      "active": "high",
      "pins": [
        {
          "at": "2C.2",
          "confidence": "read"
        },
        {
          "at": "7C.4",
          "confidence": "read"
        },
        {
          "at": "3D.1",
          "confidence": "read"
        },
        {
          "at": "11C.13",
          "confidence": "read"
        },
        {
          "at": "3D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SYNCHC",
      "active": "high",
      "pins": [
        {
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "7C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_6",
      "active": "none",
      "pins": [
        {
          "at": "7C.6",
          "confidence": "read"
        },
        {
          "at": "4C.4",
          "confidence": "read"
        },
        {
          "at": "4C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH14",
      "active": "high",
      "pins": [
        {
          "at": "3A.11",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "7B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH25",
      "active": "high",
      "pins": [
        {
          "at": "3A.8",
          "confidence": "read"
        },
        {
          "at": "7B.10",
          "confidence": "read"
        },
        {
          "at": "7C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH36",
      "active": "high",
      "pins": [
        {
          "at": "3A.6",
          "confidence": "read"
        },
        {
          "at": "2C.11",
          "confidence": "read"
        },
        {
          "at": "7B.4",
          "confidence": "read"
        },
        {
          "at": "13A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH36",
      "active": "low",
      "printed": "PH36~",
      "pins": [
        {
          "at": "2C.10",
          "confidence": "read"
        },
        {
          "at": "11C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH47",
      "active": "high",
      "pins": [
        {
          "at": "3A.3",
          "confidence": "read"
        },
        {
          "at": "3D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH2356",
      "active": "high",
      "pins": [
        {
          "at": "9C.6",
          "confidence": "read"
        },
        {
          "at": "7C.13",
          "confidence": "read"
        },
        {
          "at": "13C.5",
          "confidence": "read"
        },
        {
          "at": "11C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW7",
      "active": "high",
      "pins": [
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "read"
        },
        {
          "at": "9D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C15",
      "active": "high",
      "pins": [
        {
          "at": "7B.6",
          "confidence": "read"
        },
        {
          "at": "7B.5",
          "confidence": "read"
        },
        {
          "at": "15-16D.21",
          "confidence": "read"
        },
        {
          "at": "15C.11",
          "confidence": "read"
        },
        {
          "at": "13C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11B_4",
      "active": "none",
      "pins": [
        {
          "at": "11B.4",
          "confidence": "read"
        },
        {
          "at": "7B.2",
          "confidence": "read"
        },
        {
          "at": "7B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7B_8",
      "active": "none",
      "pins": [
        {
          "at": "7B.8",
          "confidence": "read"
        },
        {
          "at": "13A.12",
          "confidence": "read"
        },
        {
          "at": "13A.11",
          "confidence": "inferred"
        },
        {
          "at": "P.23",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "WD",
      "active": "high",
      "pins": [
        {
          "at": "13A.13",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "7C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDD",
      "active": "high",
      "pins": [
        {
          "at": "9D.12",
          "confidence": "read"
        },
        {
          "at": "11B.8",
          "confidence": "read"
        },
        {
          "at": "7C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_11",
      "active": "none",
      "pins": [
        {
          "at": "9D.11",
          "confidence": "read"
        },
        {
          "at": "3D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_8",
      "active": "none",
      "pins": [
        {
          "at": "2C.8",
          "confidence": "read"
        },
        {
          "at": "3D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3D_12",
      "active": "none",
      "pins": [
        {
          "at": "3D.12",
          "confidence": "read"
        },
        {
          "at": "7D.2",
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
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "13A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_4",
      "active": "none",
      "pins": [
        {
          "at": "13A.4",
          "confidence": "read"
        },
        {
          "at": "7D.4",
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
          "at": "7D.5",
          "confidence": "read"
        },
        {
          "at": "P.31",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RD",
      "active": "high",
      "pins": [
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "11B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11B_10",
      "active": "none",
      "pins": [
        {
          "at": "11B.10",
          "confidence": "read"
        },
        {
          "at": "11B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_8",
      "active": "none",
      "pins": [
        {
          "at": "7C.8",
          "confidence": "read"
        },
        {
          "at": "18B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_4",
      "active": "none",
      "pins": [
        {
          "at": "18B.4",
          "confidence": "read"
        },
        {
          "at": "9D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T15",
      "active": "high",
      "pins": [
        {
          "at": "18B.6",
          "confidence": "read"
        },
        {
          "at": "9D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CT",
      "active": "high",
      "pins": [
        {
          "at": "9D.6",
          "confidence": "read"
        },
        {
          "at": "9D.1",
          "confidence": "read"
        },
        {
          "at": "11-12D.3",
          "confidence": "read"
        },
        {
          "at": "9D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C1",
      "active": "high",
      "pins": [
        {
          "at": "9D.2",
          "confidence": "read"
        },
        {
          "at": "11-12D.6",
          "confidence": "read"
        },
        {
          "at": "18D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_3",
      "active": "none",
      "pins": [
        {
          "at": "9D.3",
          "confidence": "read"
        },
        {
          "at": "11-12D.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C0",
      "active": "high",
      "pins": [
        {
          "at": "11-12D.4",
          "confidence": "read"
        },
        {
          "at": "18D.2",
          "confidence": "read"
        },
        {
          "at": "11-12D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C2",
      "active": "high",
      "pins": [
        {
          "at": "11-12D.8",
          "confidence": "read"
        },
        {
          "at": "18D.6",
          "confidence": "read"
        },
        {
          "at": "11-12D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C3",
      "active": "high",
      "pins": [
        {
          "at": "11-12D.10",
          "confidence": "read"
        },
        {
          "at": "18D.5",
          "confidence": "read"
        },
        {
          "at": "11-12D.16",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C4",
      "active": "high",
      "pins": [
        {
          "at": "11-12D.15",
          "confidence": "read"
        },
        {
          "at": "18D.9",
          "confidence": "read"
        },
        {
          "at": "11-12D.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C5",
      "active": "high",
      "pins": [
        {
          "at": "11-12D.17",
          "confidence": "read"
        },
        {
          "at": "18D.8",
          "confidence": "read"
        },
        {
          "at": "11-12D.20",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C6",
      "active": "high",
      "pins": [
        {
          "at": "11-12D.19",
          "confidence": "read"
        },
        {
          "at": "18D.12",
          "confidence": "read"
        },
        {
          "at": "11-12D.22",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C7",
      "active": "high",
      "pins": [
        {
          "at": "11-12D.21",
          "confidence": "read"
        },
        {
          "at": "18D.11",
          "confidence": "read"
        },
        {
          "at": "15-16D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C8",
      "active": "high",
      "pins": [
        {
          "at": "15-16D.4",
          "confidence": "read"
        },
        {
          "at": "15C.6",
          "confidence": "read"
        },
        {
          "at": "15-16D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C9",
      "active": "high",
      "pins": [
        {
          "at": "15-16D.6",
          "confidence": "read"
        },
        {
          "at": "15C.5",
          "confidence": "read"
        },
        {
          "at": "15-16D.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C10",
      "active": "high",
      "pins": [
        {
          "at": "15-16D.8",
          "confidence": "read"
        },
        {
          "at": "15C.3",
          "confidence": "read"
        },
        {
          "at": "15-16D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C11",
      "active": "high",
      "pins": [
        {
          "at": "15-16D.10",
          "confidence": "read"
        },
        {
          "at": "15C.2",
          "confidence": "read"
        },
        {
          "at": "15-16D.16",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C12",
      "active": "high",
      "pins": [
        {
          "at": "15-16D.15",
          "confidence": "read"
        },
        {
          "at": "15C.9",
          "confidence": "read"
        },
        {
          "at": "15-16D.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C13",
      "active": "high",
      "pins": [
        {
          "at": "15-16D.17",
          "confidence": "read"
        },
        {
          "at": "15C.8",
          "confidence": "read"
        },
        {
          "at": "15-16D.20",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C14",
      "active": "high",
      "pins": [
        {
          "at": "15-16D.19",
          "confidence": "read"
        },
        {
          "at": "15C.12",
          "confidence": "read"
        },
        {
          "at": "9D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_8",
      "active": "none",
      "pins": [
        {
          "at": "9D.8",
          "confidence": "read"
        },
        {
          "at": "15-16D.22",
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
          "at": "18D.1",
          "confidence": "read"
        },
        {
          "at": "18C.4",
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
          "at": "18D.4",
          "confidence": "read"
        },
        {
          "at": "18C.3",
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
          "at": "18D.10",
          "confidence": "read"
        },
        {
          "at": "18C.12",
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
          "at": "18D.13",
          "confidence": "read"
        },
        {
          "at": "18C.11",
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
          "at": "15C.4",
          "confidence": "read"
        },
        {
          "at": "18C.5",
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
          "at": "15C.1",
          "confidence": "read"
        },
        {
          "at": "18C.1",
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
          "at": "15C.10",
          "confidence": "read"
        },
        {
          "at": "18C.6",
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
          "at": "15C.13",
          "confidence": "read"
        },
        {
          "at": "18C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_6",
      "active": "none",
      "pins": [
        {
          "at": "13C.6",
          "confidence": "read"
        },
        {
          "at": "11-12D.13",
          "confidence": "read"
        },
        {
          "at": "15-16D.13",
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
          "at": "11C.8",
          "confidence": "read"
        },
        {
          "at": "15-16D.14",
          "confidence": "read"
        },
        {
          "at": "11-12D.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_11",
      "active": "none",
      "pins": [
        {
          "at": "11C.11",
          "confidence": "read"
        },
        {
          "at": "13C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_11",
      "active": "none",
      "pins": [
        {
          "at": "13C.11",
          "confidence": "read"
        },
        {
          "at": "18B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3D_6",
      "active": "none",
      "pins": [
        {
          "at": "3D.6",
          "confidence": "read"
        },
        {
          "at": "2C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_6",
      "active": "none",
      "pins": [
        {
          "at": "2C.6",
          "confidence": "read"
        },
        {
          "at": "3B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_8",
      "active": "none",
      "pins": [
        {
          "at": "18C.8",
          "confidence": "read"
        },
        {
          "at": "3B.9",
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
          "at": "3B.8",
          "confidence": "read"
        },
        {
          "at": "P.30",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1076",
    "partNumber": "322157",
    "title": "SMD Timing",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "SMD timing.",
    "printVersion": "VII",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "VII",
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
        "name": "DM74199",
        "description": "Shift register x 2 pieces",
        "url": "http://sintran.com/library/libother/extern/SN74199.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322157.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322157.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322157.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322157.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322157.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322157.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322157.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322157.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322157.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322157.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322157.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322157.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322157.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1076-smd-timing-files/sources/2A76-p91.png",
      "title": "2A76 SMD TIMING (book page 91)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 91,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "SMD TIMING",
      "source": 1,
      "sheetNumber": "2A76"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2945,
      "y": 862,
      "width": 123,
      "height": 476,
      "kind": "chip",
      "ref": "15-16D",
      "by": "tool",
      "score": 0.703
    },
    {
      "source": 1,
      "x": 2948,
      "y": 211,
      "width": 123,
      "height": 479,
      "kind": "chip",
      "ref": "11-12D",
      "by": "tool",
      "score": 0.729
    },
    {
      "source": 1,
      "x": 398,
      "y": 1704,
      "width": 124,
      "height": 331,
      "kind": "chip",
      "ref": "5B",
      "by": "tool",
      "score": 0.637
    },
    {
      "source": 1,
      "x": 1919,
      "y": 418,
      "width": 91,
      "height": 327,
      "kind": "chip",
      "ref": "6A",
      "by": "tool",
      "score": 0.691
    },
    {
      "source": 1,
      "x": 1320,
      "y": 1827,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "ref": "7D",
      "by": "tool",
      "score": 0.355
    },
    {
      "source": 1,
      "x": 1117,
      "y": 1219,
      "width": 63,
      "height": 332,
      "kind": "gate",
      "ref": "7B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.818
    },
    {
      "source": 1,
      "x": 1622,
      "y": 990,
      "width": 64,
      "height": 124,
      "kind": "gate",
      "ref": "7C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.374
    },
    {
      "source": 1,
      "x": 2388,
      "y": 166,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "ref": "7C",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.38
    },
    {
      "source": 1,
      "x": 457,
      "y": 2177,
      "width": 63,
      "height": 123,
      "kind": "gate",
      "ref": "5D",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.622
    },
    {
      "source": 1,
      "x": 3031,
      "y": 1510,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "11C",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.317
    },
    {
      "source": 1,
      "x": 2384,
      "y": 1871,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "11C",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.428
    },
    {
      "source": 1,
      "x": 2123,
      "y": 1051,
      "width": 62,
      "height": 66,
      "kind": "gate",
      "ref": "11C",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.33
    },
    {
      "source": 1,
      "x": 2766,
      "y": 1421,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "11C",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.37
    },
    {
      "source": 1,
      "x": 2450,
      "y": 427,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "ref": "11B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.373
    },
    {
      "source": 1,
      "x": 1272,
      "y": 149,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "11B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.595
    },
    {
      "source": 1,
      "x": 2566,
      "y": 427,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "11B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.662
    },
    {
      "source": 1,
      "x": 936,
      "y": 1504,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "11B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.542
    },
    {
      "source": 1,
      "x": 1974,
      "y": 1359,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "3A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.323
    },
    {
      "source": 1,
      "x": 1970,
      "y": 1829,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "3A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.382
    },
    {
      "source": 1,
      "x": 1972,
      "y": 1594,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "3A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.312
    },
    {
      "source": 1,
      "x": 1973,
      "y": 1477,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "3A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.317
    },
    {
      "source": 1,
      "x": 3244,
      "y": 257,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "ref": "18D",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.336
    },
    {
      "source": 1,
      "x": 3242,
      "y": 614,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "18D",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.31
    },
    {
      "source": 1,
      "x": 3243,
      "y": 493,
      "width": 31,
      "height": 63,
      "kind": "gate",
      "ref": "18D",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.326
    },
    {
      "source": 1,
      "x": 3243,
      "y": 375,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "ref": "18D",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.473
    },
    {
      "source": 1,
      "x": 2858,
      "y": 742,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "13C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.401
    },
    {
      "source": 1,
      "x": 3148,
      "y": 1379,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "13C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.356
    },
    {
      "source": 1,
      "x": 1382,
      "y": 1343,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "13A",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.674
    },
    {
      "source": 1,
      "x": 1271,
      "y": 296,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "13A",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.507
    },
    {
      "source": 1,
      "x": 1261,
      "y": 1739,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "13A",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.6
    },
    {
      "source": 1,
      "x": 1148,
      "y": 914,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "13A",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.614
    },
    {
      "source": 1,
      "x": 1969,
      "y": 1946,
      "width": 35,
      "height": 242,
      "kind": "gate",
      "ref": "18C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.376
    },
    {
      "source": 1,
      "x": 3239,
      "y": 1143,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "15C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.58
    },
    {
      "source": 1,
      "x": 3239,
      "y": 1262,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "ref": "15C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.504
    },
    {
      "source": 1,
      "x": 3240,
      "y": 906,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "15C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.515
    },
    {
      "source": 1,
      "x": 3240,
      "y": 1025,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "15C",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.562
    },
    {
      "source": 1,
      "x": 1150,
      "y": 590,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "13B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.637
    },
    {
      "source": 1,
      "x": 1146,
      "y": 1091,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "13B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.458
    },
    {
      "source": 1,
      "x": 2537,
      "y": 196,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "18B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.478
    },
    {
      "source": 1,
      "x": 611,
      "y": 705,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "18B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.618
    },
    {
      "source": 1,
      "x": 670,
      "y": 823,
      "width": 32,
      "height": 65,
      "kind": "gate",
      "ref": "18B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.672
    },
    {
      "source": 1,
      "x": 3267,
      "y": 1379,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "18B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.604
    },
    {
      "source": 1,
      "x": 231,
      "y": 466,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "18B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.676
    },
    {
      "source": 1,
      "x": 2681,
      "y": 729,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "18B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.631
    },
    {
      "source": 1,
      "x": 2087,
      "y": 2052,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "ref": "3B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.44
    },
    {
      "source": 1,
      "x": 613,
      "y": 560,
      "width": 36,
      "height": 61,
      "kind": "gate",
      "ref": "15A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.604
    },
    {
      "source": 1,
      "x": 586,
      "y": 143,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "15A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.619
    },
    {
      "source": 1,
      "x": 674,
      "y": 381,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "15A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.598
    },
    {
      "source": 1,
      "x": 967,
      "y": 899,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "15A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.578
    },
    {
      "source": 1,
      "x": 2177,
      "y": 1653,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "2C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.567
    },
    {
      "source": 1,
      "x": 1968,
      "y": 2213,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "2C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.62
    },
    {
      "source": 1,
      "x": 992,
      "y": 1885,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "2C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.652
    },
    {
      "source": 1,
      "x": 1733,
      "y": 2287,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "2C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.551
    },
    {
      "source": 1,
      "x": 1151,
      "y": 369,
      "width": 35,
      "height": 94,
      "kind": "gate",
      "ref": "9B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.338
    },
    {
      "source": 1,
      "x": 1152,
      "y": 206,
      "width": 34,
      "height": 94,
      "kind": "gate",
      "ref": "9B",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1172,
      "y": 1813,
      "width": 34,
      "height": 93,
      "kind": "gate",
      "ref": "3D",
      "gate": 1,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1851,
      "y": 2197,
      "width": 35,
      "height": 95,
      "kind": "gate",
      "ref": "3D",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1887,
      "y": 977,
      "width": 122,
      "height": 271,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0.471
    },
    {
      "source": 1,
      "x": 408,
      "y": 202,
      "width": 122,
      "height": 330,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0.626
    },
    {
      "source": 1,
      "x": 402,
      "y": 1205,
      "width": 122,
      "height": 330,
      "kind": "chip",
      "ref": "10A",
      "by": "tool",
      "score": 0.617
    },
    {
      "source": 1,
      "x": 405,
      "y": 703,
      "width": 122,
      "height": 331,
      "kind": "chip",
      "ref": "15B",
      "by": "tool",
      "score": 0.799
    },
    {
      "source": 1,
      "x": 1595,
      "y": 416,
      "width": 93,
      "height": 358,
      "kind": "chip",
      "ref": "8A",
      "by": "tool",
      "score": 0.688
    },
    {
      "source": 1,
      "x": 1148,
      "y": 707,
      "width": 35,
      "height": 125,
      "kind": "gate",
      "ref": "9C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.489
    },
    {
      "source": 1,
      "x": 2410,
      "y": 1173,
      "width": 37,
      "height": 121,
      "kind": "gate",
      "ref": "9C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.629
    },
    {
      "source": 1,
      "x": 992,
      "y": 1797,
      "width": 67,
      "height": 63,
      "kind": "gate",
      "ref": "9D",
      "gateKind": "other",
      "by": "tool",
      "score": 0.726
    },
    {
      "source": 1,
      "x": 2767,
      "y": 1274,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "9D",
      "gateKind": "other",
      "by": "tool",
      "score": 0.702
    },
    {
      "source": 1,
      "x": 2771,
      "y": 329,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "9D",
      "gateKind": "other",
      "by": "tool",
      "score": 0.519
    },
    {
      "source": 1,
      "x": 2654,
      "y": 211,
      "width": 62,
      "height": 60,
      "kind": "gate",
      "ref": "9D",
      "gateKind": "other",
      "by": "tool",
      "score": 0.607
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 91,
        "sheetNumber": "2A76",
        "revision": "1076/VII",
        "title": "SMD TIMING",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322157-1.jpg",
        "catalogueFile": "322157/322157-Component Side - PCB Version VII.jpg",
        "side": "component",
        "version": "VII",
        "caption": "Component side, PCB version VII"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322157-2.jpg",
        "catalogueFile": "322157/322157-Solder Side - PCB Version VII.jpg",
        "side": "solder",
        "version": "VII",
        "caption": "Solder side, PCB version VII"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322157.html",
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
      "x": 2945,
      "y": 862,
      "width": 123,
      "height": 476,
      "kind": "chip",
      "code": "15-16D",
      "type": "74199",
      "readBy": "a person, 2026-12-24",
      "score": 0.703,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74199 written in the box; the code 15-16 D names the two positions the wide package covers",
      "found": {
        "x": 2929,
        "y": 769,
        "width": 164,
        "height": 690
      }
    },
    {
      "source": 1,
      "x": 2948,
      "y": 211,
      "width": 123,
      "height": 479,
      "kind": "chip",
      "code": "11-12D",
      "type": "74199",
      "readBy": "a person, 2026-12-24",
      "score": 0.729,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74199 written in the box; the code 11-12 D names the two positions the wide package covers",
      "found": {
        "x": 2938,
        "y": 103,
        "width": 144,
        "height": 709
      }
    },
    {
      "source": 1,
      "x": 1887,
      "y": 977,
      "width": 122,
      "height": 271,
      "kind": "chip",
      "code": "4C",
      "readBy": "a person, 2026-12-24",
      "score": 0.471,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S151 written in the box; the catalogue has no 74S151 file, type left empty",
      "found": {
        "x": 1897,
        "y": 918,
        "width": 121,
        "height": 376
      }
    },
    {
      "source": 1,
      "x": 408,
      "y": 202,
      "width": 122,
      "height": 330,
      "kind": "chip",
      "code": "18A",
      "score": 0.626,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S163 written in the box; the catalogue has no 74S163 file, type left empty",
      "found": {
        "x": 420,
        "y": 150,
        "width": 107,
        "height": 399
      }
    },
    {
      "source": 1,
      "x": 402,
      "y": 1205,
      "width": 122,
      "height": 330,
      "kind": "chip",
      "code": "10A",
      "readBy": "a person, 2026-12-24",
      "score": 0.617,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S163 written in the box; the catalogue has no 74S163 file, type left empty",
      "found": {
        "x": 411,
        "y": 1161,
        "width": 110,
        "height": 378
      }
    },
    {
      "source": 1,
      "x": 405,
      "y": 703,
      "width": 122,
      "height": 331,
      "kind": "chip",
      "code": "15B",
      "score": 0.799,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S163 written in the box; the catalogue has no 74S163 file, type left empty",
      "found": {
        "x": 415,
        "y": 673,
        "width": 103,
        "height": 361
      }
    },
    {
      "source": 1,
      "x": 398,
      "y": 1704,
      "width": 124,
      "height": 331,
      "kind": "chip",
      "code": "5B",
      "type": "74163",
      "score": 0.637,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74163 written in the box",
      "found": {
        "x": 409,
        "y": 1680,
        "width": 105,
        "height": 341
      }
    },
    {
      "source": 1,
      "x": 1919,
      "y": 418,
      "width": 91,
      "height": 327,
      "kind": "chip",
      "code": "6A",
      "type": "7442",
      "score": 0.691,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7442 written in the box",
      "found": {
        "x": 1918,
        "y": 385,
        "width": 94,
        "height": 355
      }
    },
    {
      "source": 1,
      "x": 1595,
      "y": 416,
      "width": 93,
      "height": 358,
      "kind": "chip",
      "code": "8A",
      "readBy": "a person, 2026-12-24",
      "score": 0.688,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S163 written in the box; the catalogue has no 74S163 file, type left empty",
      "found": {
        "x": 1600,
        "y": 421,
        "width": 85,
        "height": 339
      }
    },
    {
      "source": 1,
      "x": 1320,
      "y": 1827,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "code": "7D",
      "type": "7474",
      "score": 0.355,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "the one drawn half of a dual flip-flop, 7474 written in the box",
      "found": {
        "x": 1322,
        "y": 1819,
        "width": 96,
        "height": 200
      }
    },
    {
      "source": 1,
      "x": 1117,
      "y": 1219,
      "width": 63,
      "height": 332,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "7B",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.818,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate, 74S64 written below the box",
      "found": {
        "x": 1116,
        "y": 1297,
        "width": 60,
        "height": 186
      }
    },
    {
      "source": 1,
      "x": 1622,
      "y": 990,
      "width": 64,
      "height": 124,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "7C",
      "type": "74S51",
      "readBy": "a person, 2026-12-24",
      "score": 0.374,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of an AND-OR-INVERT pack with an S for Schottky at its foot; type from the parts list (2 pk 74S51: 7C, 5D)",
      "found": {
        "x": 1617,
        "y": 993,
        "width": 57,
        "height": 120
      }
    },
    {
      "source": 1,
      "x": 2388,
      "y": 166,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "type": "74S51",
      "readBy": "a person, 2026-12-24",
      "score": 0.38,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of an AND-OR-INVERT pack with an S for Schottky at its foot; type from the parts list (2 pk 74S51: 7C, 5D)",
      "found": {
        "x": 2383,
        "y": 170,
        "width": 54,
        "height": 119
      }
    },
    {
      "source": 1,
      "x": 457,
      "y": 2177,
      "width": 63,
      "height": 123,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "5D",
      "type": "74S51",
      "readBy": "a person, 2026-12-24",
      "score": 0.622,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of an AND-OR-INVERT pack with an S for Schottky at its foot; type from the parts list (2 pk 74S51: 7C, 5D); the one drawn half",
      "found": {
        "x": 454,
        "y": 2183,
        "width": 47,
        "height": 117
      }
    },
    {
      "source": 1,
      "x": 1148,
      "y": 707,
      "width": 35,
      "height": 125,
      "kind": "gate",
      "gate": "nand",
      "code": "9C",
      "readBy": "a person, 2026-12-24",
      "score": 0.489,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate with an S for Schottky below it; type from the parts list (1 pk 74S20); the catalogue has no 74S20 file, type left empty",
      "found": {
        "x": 1147,
        "y": 721,
        "width": 43,
        "height": 97
      }
    },
    {
      "source": 1,
      "x": 3031,
      "y": 1510,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "11C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list (1 pk 7432)",
      "found": {
        "x": 3032,
        "y": 1510,
        "width": 66,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2450,
      "y": 427,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.373,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404 and 1 pk 74S04 for the inverter packs 15A, 18B, 11B, 2C; 18B is the one with an S for Schottky drawn below its gates)",
      "found": {
        "x": 2454,
        "y": 421,
        "width": 47,
        "height": 82
      }
    },
    {
      "source": 1,
      "x": 2384,
      "y": 1871,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "11C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.428,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list (1 pk 7432)",
      "found": {
        "x": 2387,
        "y": 1871,
        "width": 62,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2410,
      "y": 1173,
      "width": 37,
      "height": 121,
      "kind": "gate",
      "gate": "nand",
      "code": "9C",
      "readBy": "a person, 2026-12-24",
      "score": 0.629,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate with an S for Schottky below it; type from the parts list (1 pk 74S20); the catalogue has no 74S20 file, type left empty",
      "found": {
        "x": 2410,
        "y": 1197,
        "width": 47,
        "height": 81
      }
    },
    {
      "source": 1,
      "x": 1974,
      "y": 1359,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 13B, 13C, 3A, 3B)",
      "found": {
        "x": 1972,
        "y": 1343,
        "width": 43,
        "height": 88
      }
    },
    {
      "source": 1,
      "x": 1970,
      "y": 1829,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.382,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 13B, 13C, 3A, 3B)",
      "found": {
        "x": 1957,
        "y": 1802,
        "width": 51,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2123,
      "y": 1051,
      "width": 62,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "11C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.33,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list (1 pk 7432)",
      "found": {
        "x": 2125,
        "y": 1058,
        "width": 59,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1972,
      "y": 1594,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 13B, 13C, 3A, 3B)",
      "found": {
        "x": 1961,
        "y": 1586,
        "width": 44,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 992,
      "y": 1797,
      "width": 67,
      "height": 63,
      "kind": "gate",
      "gate": "other",
      "code": "9D",
      "readBy": "a person, 2026-12-24",
      "score": 0.726,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate (box with an equal sign) with an S for Schottky below it; type from the parts list (1 pk 74S86); the catalogue has no 74S86 file, type left empty",
      "found": {
        "x": 998,
        "y": 1791,
        "width": 50,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 3244,
      "y": 257,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "18D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 13A, 18D, 15C)",
      "found": {
        "x": 3228,
        "y": 247,
        "width": 44,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 2766,
      "y": 1421,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "11C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.37,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list (1 pk 7432)",
      "found": {
        "x": 2769,
        "y": 1428,
        "width": 57,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1120,
      "y": 409,
      "width": 44,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "score": 0.347,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin number 5 and the input wires left of gate 9B, not a symbol; the gate has its own box"
    },
    {
      "source": 1,
      "x": 3242,
      "y": 614,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "18D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 13A, 18D, 15C)",
      "found": {
        "x": 3228,
        "y": 607,
        "width": 45,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2858,
      "y": 742,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "13C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.401,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 13B, 13C, 3A, 3B)",
      "found": {
        "x": 2851,
        "y": 719,
        "width": 40,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1973,
      "y": 1477,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 13B, 13C, 3A, 3B)",
      "found": {
        "x": 1955,
        "y": 1471,
        "width": 45,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1382,
      "y": 1343,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "13A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.674,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 13A, 18D, 15C)",
      "found": {
        "x": 1381,
        "y": 1338,
        "width": 39,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 3215,
      "y": 319,
      "width": 44,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "6E",
      "score": 0.364,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin numbers and wires between two gates of 18D, not a symbol"
    },
    {
      "source": 1,
      "x": 1969,
      "y": 1946,
      "width": 35,
      "height": 242,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.376,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "eight-input NAND gate; type from the parts list (1 pk 7430)",
      "found": {
        "x": 1971,
        "y": 2031,
        "width": 36,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 3239,
      "y": 1143,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "15C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.58,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 13A, 18D, 15C)",
      "found": {
        "x": 3238,
        "y": 1140,
        "width": 37,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 3243,
      "y": 493,
      "width": 31,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "18D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 13A, 18D, 15C)",
      "found": {
        "x": 3226,
        "y": 496,
        "width": 47,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 3148,
      "y": 1379,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "13C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 13B, 13C, 3A, 3B)",
      "found": {
        "x": 3146,
        "y": 1384,
        "width": 40,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 3239,
      "y": 1262,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "15C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.504,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 13A, 18D, 15C)",
      "found": {
        "x": 3237,
        "y": 1258,
        "width": 35,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2767,
      "y": 1274,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "other",
      "code": "9D",
      "score": 0.702,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate (box with an equal sign) with an S for Schottky below it; type from the parts list (1 pk 74S86); the catalogue has no 74S86 file, type left empty",
      "found": {
        "x": 2774,
        "y": 1278,
        "width": 47,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 1150,
      "y": 590,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "13B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.637,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 13B, 13C, 3A, 3B)",
      "found": {
        "x": 1151,
        "y": 590,
        "width": 35,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2537,
      "y": 196,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "18B",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.478,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404 and 1 pk 74S04 for the inverter packs 15A, 18B, 11B, 2C; 18B is the one with an S for Schottky drawn below its gates)",
      "found": {
        "x": 2536,
        "y": 196,
        "width": 37,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2087,
      "y": 2052,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "3B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.44,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 13B, 13C, 3A, 3B)",
      "found": {
        "x": 2087,
        "y": 2056,
        "width": 37,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2771,
      "y": 329,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "9D",
      "score": 0.519,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate (box with an equal sign) with an S for Schottky below it; type from the parts list (1 pk 74S86); the catalogue has no 74S86 file, type left empty",
      "found": {
        "x": 2778,
        "y": 335,
        "width": 48,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 613,
      "y": 560,
      "width": 36,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "15A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.604,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404 and 1 pk 74S04 for the inverter packs 15A, 18B, 11B, 2C; 18B is the one with an S for Schottky drawn below its gates)",
      "found": {
        "x": 614,
        "y": 563,
        "width": 39,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2177,
      "y": 1653,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.567,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404 and 1 pk 74S04 for the inverter packs 15A, 18B, 11B, 2C; 18B is the one with an S for Schottky drawn below its gates)",
      "found": {
        "x": 2178,
        "y": 1656,
        "width": 34,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 586,
      "y": 143,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "15A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.619,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404 and 1 pk 74S04 for the inverter packs 15A, 18B, 11B, 2C; 18B is the one with an S for Schottky drawn below its gates)",
      "found": {
        "x": 588,
        "y": 146,
        "width": 37,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1271,
      "y": 296,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "13A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.507,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 13A, 18D, 15C)",
      "found": {
        "x": 1271,
        "y": 301,
        "width": 36,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1272,
      "y": 149,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.595,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404 and 1 pk 74S04 for the inverter packs 15A, 18B, 11B, 2C; 18B is the one with an S for Schottky drawn below its gates)",
      "found": {
        "x": 1274,
        "y": 152,
        "width": 34,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1261,
      "y": 1739,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "13A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.6,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 13A, 18D, 15C)",
      "found": {
        "x": 1264,
        "y": 1737,
        "width": 30,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 3243,
      "y": 375,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "18D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.473,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 13A, 18D, 15C)",
      "found": {
        "x": 3240,
        "y": 378,
        "width": 35,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1968,
      "y": 2213,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "2C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.62,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404 and 1 pk 74S04 for the inverter packs 15A, 18B, 11B, 2C; 18B is the one with an S for Schottky drawn below its gates)",
      "found": {
        "x": 1969,
        "y": 2214,
        "width": 35,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2566,
      "y": 427,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.662,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404 and 1 pk 74S04 for the inverter packs 15A, 18B, 11B, 2C; 18B is the one with an S for Schottky drawn below its gates)",
      "found": {
        "x": 2567,
        "y": 433,
        "width": 39,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1146,
      "y": 1091,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "13B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.458,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 13B, 13C, 3A, 3B)",
      "found": {
        "x": 1146,
        "y": 1096,
        "width": 33,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 611,
      "y": 705,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "18B",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.618,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404 and 1 pk 74S04 for the inverter packs 15A, 18B, 11B, 2C; 18B is the one with an S for Schottky drawn below its gates)",
      "found": {
        "x": 614,
        "y": 711,
        "width": 38,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 670,
      "y": 823,
      "width": 32,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "18B",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.672,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404 and 1 pk 74S04 for the inverter packs 15A, 18B, 11B, 2C; 18B is the one with an S for Schottky drawn below its gates)",
      "found": {
        "x": 673,
        "y": 826,
        "width": 35,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 3267,
      "y": 1379,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "18B",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.604,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404 and 1 pk 74S04 for the inverter packs 15A, 18B, 11B, 2C; 18B is the one with an S for Schottky drawn below its gates)",
      "found": {
        "x": 3270,
        "y": 1381,
        "width": 33,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 231,
      "y": 466,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "18B",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.676,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404 and 1 pk 74S04 for the inverter packs 15A, 18B, 11B, 2C; 18B is the one with an S for Schottky drawn below its gates)",
      "found": {
        "x": 234,
        "y": 469,
        "width": 34,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2654,
      "y": 211,
      "width": 62,
      "height": 60,
      "kind": "gate",
      "gate": "other",
      "code": "9D",
      "score": 0.607,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate (box with an equal sign) with an S for Schottky below it; type from the parts list (1 pk 74S86); the catalogue has no 74S86 file, type left empty",
      "found": {
        "x": 2663,
        "y": 216,
        "width": 44,
        "height": 44
      }
    },
    {
      "source": 1,
      "x": 674,
      "y": 381,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "15A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.598,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404 and 1 pk 74S04 for the inverter packs 15A, 18B, 11B, 2C; 18B is the one with an S for Schottky drawn below its gates)",
      "found": {
        "x": 675,
        "y": 385,
        "width": 37,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1148,
      "y": 914,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "13A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.614,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 13A, 18D, 15C)",
      "found": {
        "x": 1151,
        "y": 913,
        "width": 29,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 3240,
      "y": 906,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "15C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.515,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 13A, 18D, 15C)",
      "found": {
        "x": 3242,
        "y": 907,
        "width": 31,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 967,
      "y": 899,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "15A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.578,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404 and 1 pk 74S04 for the inverter packs 15A, 18B, 11B, 2C; 18B is the one with an S for Schottky drawn below its gates)",
      "found": {
        "x": 971,
        "y": 901,
        "width": 32,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 936,
      "y": 1504,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.542,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404 and 1 pk 74S04 for the inverter packs 15A, 18B, 11B, 2C; 18B is the one with an S for Schottky drawn below its gates)",
      "found": {
        "x": 938,
        "y": 1506,
        "width": 33,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 992,
      "y": 1885,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.652,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404 and 1 pk 74S04 for the inverter packs 15A, 18B, 11B, 2C; 18B is the one with an S for Schottky drawn below its gates)",
      "found": {
        "x": 993,
        "y": 1889,
        "width": 36,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1733,
      "y": 2287,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "2C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.551,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404 and 1 pk 74S04 for the inverter packs 15A, 18B, 11B, 2C; 18B is the one with an S for Schottky drawn below its gates)",
      "found": {
        "x": 1735,
        "y": 2290,
        "width": 32,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2681,
      "y": 729,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "18B",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.631,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404 and 1 pk 74S04 for the inverter packs 15A, 18B, 11B, 2C; 18B is the one with an S for Schottky drawn below its gates)",
      "found": {
        "x": 2683,
        "y": 734,
        "width": 37,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 3240,
      "y": 1025,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "15C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.562,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 13A, 18D, 15C)",
      "found": {
        "x": 3242,
        "y": 1029,
        "width": 31,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1151,
      "y": 369,
      "width": 35,
      "height": 94,
      "kind": "gate",
      "gate": "nand",
      "code": "9B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.338,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; type from the parts list (2 pk 7410: 9B, 3D)",
      "found": {
        "x": 1153,
        "y": 408,
        "width": 34,
        "height": 44
      }
    },
    {
      "source": 1,
      "x": 1152,
      "y": 206,
      "width": 34,
      "height": 94,
      "kind": "gate",
      "code": "9B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list (2 pk 7410: 9B, 3D)"
    },
    {
      "source": 1,
      "x": 1172,
      "y": 1813,
      "width": 34,
      "height": 93,
      "kind": "gate",
      "code": "3D",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list (2 pk 7410: 9B, 3D)"
    },
    {
      "source": 1,
      "x": 1851,
      "y": 2197,
      "width": 35,
      "height": 95,
      "kind": "gate",
      "code": "3D",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list (2 pk 7410: 9B, 3D)"
    }
  ]
}
