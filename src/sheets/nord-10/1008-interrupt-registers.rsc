{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 10,
    "modified": "2027-01-02T01:16:38Z"
  },
  "sheet": {
    "id": "2A08",
    "title": "INTERRUPT REGISTERS",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 11
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Types not printed at the symbol: the parts list on the page prints 5 pk 7400, 5 7404, 2 7432, 3 7474, 1 7485, 8 pk 74153, 5 74174, 2 74175, 5 8831, 2 9318, total 38 pk. Each kind of symbol with no type is drawn at exactly as many positions as one line of the list: the plain two-input gate boxes at 7C, 7D, 13C, 13D, 9B (5 = 7400; pins 1,2>3 4,5>6 9,10>8 12,13>11), the inverter boxes at 18B, 15B, 5B, 2B, 11A (5 = 7404; pins 1>2 3>4 5>6 9>8 11>10 13>12), the boxes with a cross and a half box at 10E, 12E (2 = 7432; same pin sets as the 7400) and the flip-flop boxes at 8E, 4E, 6E (3 = 7474; pins 4, 2, 3, 5, 1 and 10, 12, 11, 9, 13). The pin numbers printed at every one of them fit the catalogue file of that type.\nsheet 1: The circled numbers carry the card's own names (PI10 on 28, IB0 on 7, IS0 on 65 ...), not the I/O bus names of nord10-io-card-backplane, so no connector line is written.\nsheet 1: R-18A-1: drawn as an oblong with 1k beside it, between a bare bar above it and the line named H that goes to 18A pin 9 (dot on the line). The bar has no text and no bar on this page is named, so its pin 1 is left open. Pin 2 = the H end.\nsheet 1: The name printed is the digit 1 with level digit 1. It is made by inverter 11A pins 3 to 4, whose input is drawn to a ground symbol; every other end carries the name only.\nsheet 1: 12E_3 is the clock line of the PD register; it has no name on the drawing. The outputs of two gates of 12E, pin 3 and pin 11, are both drawn onto it (pin 3 with a dot on the long vertical line, pin 11 by a line round to the same vertical). Both gates have the same two inputs, TR6~ and TRR~. Written as drawn.\nsheet 1: The clock vertical carries a dot at 8E pin 11, 8E pin 3, 4E pin 3, 6E pin 11, 4E pin 11 and 6E pin 3. The IB10 to IB15 lines and the lines from the OR gates to the preset pins cross it with no dot: not joined.\nsheet 1: SI~: circle 63 with an open diamond, on a long vertical line with dots at 10E pin 2, 10E pin 9 and at the circle's own line; its top end turns to 10E pin 13 and its bottom end to 10E pin 5. 12E pin 10 carries the name SI with level digit 0 only. The lines from circle 32 to 10E pin 1 and from circle 22 to 10E pin 10 cross the vertical with no dot: not joined.\nsheet 1: PI13~: circles 34 and 36 are joined by a dot and go to 10E pin 4; the name stands at circle 34. That joint is not on the SI~ vertical, which ends above it at pin 5.\nsheet 1: The 10E gate at pins 12, 13, 11 is drawn very faint; its three pin numbers can be read.\nsheet 1: IINT~ (circle 24) goes straight to 4E pin 10 with no gate. The 7474 outputs on pins 6 and 8 are not drawn at any of the six halves; they are not written.\nsheet 1: PEKL (12E pin 6, open diamond, 2E pin 9) and PIEKL (18E pin 9 and 9D pin 9) are two different names as printed. They are kept as two signals. PIEKL has no driver and no circle on this page.\nsheet 1: 2E: above pin 13 two short stubs are drawn on the left side and two on the right, with no pin numbers and nothing on them (the two flip-flops not used). No pins are written for them.\nsheet 1: PE14: the line from 2E pin 15 has a dot before its diamond, with a branch to circle 26.\nsheet 1: 7B pin 5 goes up and round to a ground symbol. 7B pin 15 goes straight down to 13B pin 5. 13B pin 15 is a short stub that ends. 13B pin 14 is not drawn.\nsheet 1: 9B pins 1 and 2 are joined at the gate (a small box round the 2, dot on the PK3~ line).\nsheet 1: PIK0 to PIK3 (outputs of 9B, open diamonds) and PK0 to PK3 (inputs of 9A and of 11B, open diamonds at 9A) are different names as printed. They are kept as different signals: nothing on the page joins PIKn to PKn.\nsheet 1: MCL~: circles 38, 46 and 64 meet in one dot above 13A pin 1; 9A pin 1 carries the name only. The first letter is drawn like an H with a slanted middle stroke and is read as M.\nsheet 1: The four lines from 9A pins 14, 3, 11, 6 each have one dot where a vertical goes up to an inverter of 11A, and go on to 7A. The four lines from 9A pins 15, 2, 10, 7 go down to 11B and cross the others with no dot.\nsheet 1: 13A inputs are named PIL0 to PIL3 with level digit 0; the circles 57, 59, 61, 71 carry PIL0 to PIL3 with level digit 1. Different levels, so different signals; nothing on the page joins them.\nsheet 1: 11B top: the pins 2, 3, 4 stand in a row, each number to the left of its own wire (the way the 74153 and 8831 pins 1/15, 2/14, 14/15 are drawn on this page). The GND line has a dot at the wire of pin 2 and runs on over the top to the wire of pin 4; the line named 1 comes down between them to the wire of pin 3.\nsheet 1: 7A: pin 2 to a ground symbol, pin 1 to the name ST5RD~; pins 7 and 9 joined (box round the 9) and down to the GND line with pin 14; pin 15 to circle 27. Its four outputs carry the same names as the outputs of 5A.\nsheet 1: Circle 65: the paper's punch hole cuts the top of the circle and of its second digit. The digit has no closed loop (every 9 in a circle on this page has one), so it is read as 5; a 9 cannot be ruled out fully. Between the circle and the start of its line there is a gap of about 25 pixels in the damaged place. The line goes on to a dot above 18D pin 14 and an open diamond; the line of circle 72 has a dot above pin 2 and goes on to a second diamond, crossing the pin 14 wire with no dot.\nsheet 1: 18C pin 13 carries the name IS0 and 5C pin 3 the name IS1, as data inputs. Read as printed.\nsheet 1: Every 74153: pins 1 and 15 stand in a row under the box, the GND line has a dot at the wire of pin 1 and runs on to the wire of pin 15. Pins 2 and 14 stand in a row above the box, IS1 on the wire of pin 2 and IS0 on the wire of pin 14.\nsheet 1: INTRD~: circle 73 with an open diamond, dot under 2A pin 15. From there one vertical line runs up the page: each 8831's pin 15 line meets the name INTRD~ in a dot and goes on to pin 1 of the 8831 below it. 18A pin 1 carries the name only.\nsheet 1: H: the name H (no level digit) stands on the line of 18A pin 9, where the 1k resistor meets it, and at 15A pin 9. 5A pin 9 and 2A pin 9 carry the name 1 with level digit 1 instead.\nsheet 1: Each 8831 output goes to its circle through a dot with a branch to an open diamond. The inverter inputs in the middle of the page (18B, 15B, 5B, 2B) carry the names IB0 to IB15 with level digit 0 only.\nsheet 1: IB12 (2B pin 12) and IB13 (2B pin 2) end in an open diamond with no circle; the other fourteen go to a circle through a dot with a branch to a diamond.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nPins drawn as unconnected stubs: 13B.15\nOPEN, pins not settled from the drawing (left out of every net): R-18A-1.1"
  },
  "parts": [
    {
      "ref": "13A",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9D",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11B",
      "type": "7485",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18E",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2E",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15E",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15D",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18D",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15C",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2D",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4E",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10E",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12E",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9B",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7D",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13D",
      "type": "7400",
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
      "ref": "8E",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6E",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "9318",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "9318",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "R-18A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "10E/11",
      "part": "10E",
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "10E/3",
      "part": "10E",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "10E/8",
      "part": "10E",
      "kind": "or",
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
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12E/8",
      "part": "12E",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12E/3",
      "part": "12E",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "12E/11",
      "part": "12E",
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "12E/6",
      "part": "12E",
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "7C/3",
      "part": "7C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "7C/6",
      "part": "7C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "7C/8",
      "part": "7C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "7C/11",
      "part": "7C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "7D/3",
      "part": "7D",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "7D/6",
      "part": "7D",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "7D/8",
      "part": "7D",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "7D/11",
      "part": "7D",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "13C/3",
      "part": "13C",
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
      "id": "13C/8",
      "part": "13C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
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
      "id": "13D/3",
      "part": "13D",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "13D/6",
      "part": "13D",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "13D/8",
      "part": "13D",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13D/11",
      "part": "13D",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "9B/3",
      "part": "9B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "9B/11",
      "part": "9B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "9B/6",
      "part": "9B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "9B/8",
      "part": "9B",
      "kind": "nand",
      "inputs": [
        9,
        10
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
      "id": "15B/12",
      "part": "15B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "15B/2",
      "part": "15B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "15B/8",
      "part": "15B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "15B/6",
      "part": "15B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "15B/10",
      "part": "15B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "15B/4",
      "part": "15B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "5B/6",
      "part": "5B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5B/8",
      "part": "5B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5B/2",
      "part": "5B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "5B/12",
      "part": "5B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "5B/4",
      "part": "5B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "5B/10",
      "part": "5B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "2B/12",
      "part": "2B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "2B/2",
      "part": "2B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "2B/8",
      "part": "2B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2B/6",
      "part": "2B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "2B/10",
      "part": "2B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "2B/4",
      "part": "2B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "11A/4",
      "part": "11A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "11A/6",
      "part": "11A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11A/8",
      "part": "11A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11A/12",
      "part": "11A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "11A/10",
      "part": "11A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "11A.3",
          "confidence": "read"
        },
        {
          "at": "7B.5",
          "confidence": "read"
        },
        {
          "at": "11B.2",
          "confidence": "read"
        },
        {
          "at": "11B.4",
          "confidence": "read"
        },
        {
          "at": "7A.2",
          "confidence": "read"
        },
        {
          "at": "7A.7",
          "confidence": "read"
        },
        {
          "at": "7A.9",
          "confidence": "read"
        },
        {
          "at": "7A.14",
          "confidence": "read"
        },
        {
          "at": "18D.3",
          "confidence": "read"
        },
        {
          "at": "18D.1",
          "confidence": "read"
        },
        {
          "at": "18D.15",
          "confidence": "read"
        },
        {
          "at": "18C.3",
          "confidence": "read"
        },
        {
          "at": "18C.1",
          "confidence": "read"
        },
        {
          "at": "18C.15",
          "confidence": "read"
        },
        {
          "at": "15D.10",
          "confidence": "read"
        },
        {
          "at": "15D.6",
          "confidence": "read"
        },
        {
          "at": "15D.1",
          "confidence": "read"
        },
        {
          "at": "15D.15",
          "confidence": "read"
        },
        {
          "at": "15C.10",
          "confidence": "read"
        },
        {
          "at": "15C.6",
          "confidence": "read"
        },
        {
          "at": "15C.1",
          "confidence": "read"
        },
        {
          "at": "15C.15",
          "confidence": "read"
        },
        {
          "at": "5C.6",
          "confidence": "read"
        },
        {
          "at": "5C.10",
          "confidence": "read"
        },
        {
          "at": "5C.1",
          "confidence": "read"
        },
        {
          "at": "5C.15",
          "confidence": "read"
        },
        {
          "at": "5D.6",
          "confidence": "read"
        },
        {
          "at": "5D.10",
          "confidence": "read"
        },
        {
          "at": "5D.13",
          "confidence": "read"
        },
        {
          "at": "5D.1",
          "confidence": "read"
        },
        {
          "at": "5D.15",
          "confidence": "read"
        },
        {
          "at": "2D.10",
          "confidence": "read"
        },
        {
          "at": "2D.6",
          "confidence": "read"
        },
        {
          "at": "2D.3",
          "confidence": "read"
        },
        {
          "at": "2D.1",
          "confidence": "read"
        },
        {
          "at": "2D.15",
          "confidence": "read"
        },
        {
          "at": "2C.10",
          "confidence": "read"
        },
        {
          "at": "2C.6",
          "confidence": "read"
        },
        {
          "at": "2C.1",
          "confidence": "read"
        },
        {
          "at": "2C.15",
          "confidence": "read"
        },
        {
          "at": "18A.2",
          "confidence": "read"
        },
        {
          "at": "18A.7",
          "confidence": "read"
        },
        {
          "at": "18A.14",
          "confidence": "read"
        },
        {
          "at": "15A.2",
          "confidence": "read"
        },
        {
          "at": "15A.7",
          "confidence": "read"
        },
        {
          "at": "15A.14",
          "confidence": "read"
        },
        {
          "at": "5A.2",
          "confidence": "read"
        },
        {
          "at": "5A.7",
          "confidence": "read"
        },
        {
          "at": "5A.14",
          "confidence": "read"
        },
        {
          "at": "2A.2",
          "confidence": "read"
        },
        {
          "at": "2A.7",
          "confidence": "read"
        },
        {
          "at": "2A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "11A.4",
          "confidence": "read"
        },
        {
          "at": "11D.1",
          "confidence": "read"
        },
        {
          "at": "15E.1",
          "confidence": "read"
        },
        {
          "at": "18E.1",
          "confidence": "read"
        },
        {
          "at": "9D.1",
          "confidence": "read"
        },
        {
          "at": "2E.1",
          "confidence": "read"
        },
        {
          "at": "8E.13",
          "confidence": "read"
        },
        {
          "at": "8E.1",
          "confidence": "read"
        },
        {
          "at": "4E.1",
          "confidence": "read"
        },
        {
          "at": "6E.13",
          "confidence": "read"
        },
        {
          "at": "4E.13",
          "confidence": "read"
        },
        {
          "at": "6E.1",
          "confidence": "read"
        },
        {
          "at": "15C.3",
          "confidence": "read"
        },
        {
          "at": "5C.13",
          "confidence": "read"
        },
        {
          "at": "5D.3",
          "confidence": "read"
        },
        {
          "at": "2D.13",
          "confidence": "read"
        },
        {
          "at": "2C.13",
          "confidence": "read"
        },
        {
          "at": "2C.3",
          "confidence": "read"
        },
        {
          "at": "5A.9",
          "confidence": "read"
        },
        {
          "at": "2A.9",
          "confidence": "read"
        },
        {
          "at": "11B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB0",
      "active": "high",
      "pins": [
        {
          "at": "15E.4",
          "confidence": "read"
        },
        {
          "at": "18E.4",
          "confidence": "read"
        },
        {
          "at": "18B.6",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB1",
      "active": "high",
      "pins": [
        {
          "at": "15E.13",
          "confidence": "read"
        },
        {
          "at": "18E.13",
          "confidence": "read"
        },
        {
          "at": "18B.8",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB2",
      "active": "high",
      "pins": [
        {
          "at": "15E.6",
          "confidence": "read"
        },
        {
          "at": "18E.6",
          "confidence": "read"
        },
        {
          "at": "18B.2",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB3",
      "active": "high",
      "pins": [
        {
          "at": "15E.11",
          "confidence": "read"
        },
        {
          "at": "18E.11",
          "confidence": "read"
        },
        {
          "at": "18B.12",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB4",
      "active": "high",
      "pins": [
        {
          "at": "15E.14",
          "confidence": "read"
        },
        {
          "at": "18E.14",
          "confidence": "read"
        },
        {
          "at": "15B.12",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB5",
      "active": "high",
      "pins": [
        {
          "at": "15E.3",
          "confidence": "read"
        },
        {
          "at": "18E.3",
          "confidence": "read"
        },
        {
          "at": "15B.2",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB6",
      "active": "high",
      "pins": [
        {
          "at": "11D.13",
          "confidence": "read"
        },
        {
          "at": "9D.13",
          "confidence": "read"
        },
        {
          "at": "15B.8",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB7",
      "active": "high",
      "pins": [
        {
          "at": "11D.14",
          "confidence": "read"
        },
        {
          "at": "9D.14",
          "confidence": "read"
        },
        {
          "at": "15B.6",
          "confidence": "read"
        },
        {
          "at": "P.43",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB8",
      "active": "high",
      "pins": [
        {
          "at": "11D.3",
          "confidence": "read"
        },
        {
          "at": "9D.3",
          "confidence": "read"
        },
        {
          "at": "5B.6",
          "confidence": "read"
        },
        {
          "at": "P.35",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB9",
      "active": "high",
      "pins": [
        {
          "at": "11D.4",
          "confidence": "read"
        },
        {
          "at": "9D.4",
          "confidence": "read"
        },
        {
          "at": "5B.8",
          "confidence": "read"
        },
        {
          "at": "P.33",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB10",
      "active": "high",
      "pins": [
        {
          "at": "8E.12",
          "confidence": "read"
        },
        {
          "at": "9D.6",
          "confidence": "read"
        },
        {
          "at": "5B.2",
          "confidence": "read"
        },
        {
          "at": "P.31",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB11",
      "active": "high",
      "pins": [
        {
          "at": "8E.2",
          "confidence": "read"
        },
        {
          "at": "9D.11",
          "confidence": "read"
        },
        {
          "at": "5B.12",
          "confidence": "read"
        },
        {
          "at": "P.29",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB12",
      "active": "high",
      "pins": [
        {
          "at": "4E.2",
          "confidence": "read"
        },
        {
          "at": "2E.13",
          "confidence": "read"
        },
        {
          "at": "2B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB13",
      "active": "high",
      "pins": [
        {
          "at": "6E.12",
          "confidence": "read"
        },
        {
          "at": "2E.4",
          "confidence": "read"
        },
        {
          "at": "2B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB14",
      "active": "high",
      "pins": [
        {
          "at": "4E.12",
          "confidence": "read"
        },
        {
          "at": "2E.14",
          "confidence": "read"
        },
        {
          "at": "2B.8",
          "confidence": "read"
        },
        {
          "at": "P.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB15",
      "active": "high",
      "pins": [
        {
          "at": "6E.2",
          "confidence": "read"
        },
        {
          "at": "2E.3",
          "confidence": "read"
        },
        {
          "at": "2B.6",
          "confidence": "read"
        },
        {
          "at": "P.25",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PD0",
      "active": "high",
      "pins": [
        {
          "at": "15E.5",
          "confidence": "read"
        },
        {
          "at": "13C.13",
          "confidence": "read"
        },
        {
          "at": "18C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PD1",
      "active": "high",
      "pins": [
        {
          "at": "15E.12",
          "confidence": "read"
        },
        {
          "at": "13C.10",
          "confidence": "read"
        },
        {
          "at": "18C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PD2",
      "active": "high",
      "pins": [
        {
          "at": "15E.7",
          "confidence": "read"
        },
        {
          "at": "13D.13",
          "confidence": "read"
        },
        {
          "at": "18D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PD3",
      "active": "high",
      "pins": [
        {
          "at": "15E.10",
          "confidence": "read"
        },
        {
          "at": "13D.10",
          "confidence": "read"
        },
        {
          "at": "18D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PD4",
      "active": "high",
      "pins": [
        {
          "at": "15E.15",
          "confidence": "read"
        },
        {
          "at": "13D.4",
          "confidence": "read"
        },
        {
          "at": "15D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PD5",
      "active": "high",
      "pins": [
        {
          "at": "15E.2",
          "confidence": "read"
        },
        {
          "at": "13D.1",
          "confidence": "read"
        },
        {
          "at": "15D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PD6",
      "active": "high",
      "pins": [
        {
          "at": "11D.12",
          "confidence": "read"
        },
        {
          "at": "13C.4",
          "confidence": "read"
        },
        {
          "at": "15C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PD7",
      "active": "high",
      "pins": [
        {
          "at": "11D.15",
          "confidence": "read"
        },
        {
          "at": "13C.1",
          "confidence": "read"
        },
        {
          "at": "15C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PD8",
      "active": "high",
      "pins": [
        {
          "at": "11D.2",
          "confidence": "read"
        },
        {
          "at": "7C.13",
          "confidence": "read"
        },
        {
          "at": "5C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PD9",
      "active": "high",
      "pins": [
        {
          "at": "11D.5",
          "confidence": "read"
        },
        {
          "at": "7C.10",
          "confidence": "read"
        },
        {
          "at": "5C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PD10",
      "active": "high",
      "pins": [
        {
          "at": "8E.9",
          "confidence": "read"
        },
        {
          "at": "7D.13",
          "confidence": "read"
        },
        {
          "at": "5D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PD11",
      "active": "high",
      "pins": [
        {
          "at": "8E.5",
          "confidence": "read"
        },
        {
          "at": "7D.10",
          "confidence": "read"
        },
        {
          "at": "5D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PD12",
      "active": "high",
      "pins": [
        {
          "at": "4E.5",
          "confidence": "read"
        },
        {
          "at": "7D.4",
          "confidence": "read"
        },
        {
          "at": "2D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PD13",
      "active": "high",
      "pins": [
        {
          "at": "6E.9",
          "confidence": "read"
        },
        {
          "at": "7D.1",
          "confidence": "read"
        },
        {
          "at": "2D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PD14",
      "active": "high",
      "pins": [
        {
          "at": "4E.9",
          "confidence": "read"
        },
        {
          "at": "7C.4",
          "confidence": "read"
        },
        {
          "at": "2C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PD15",
      "active": "high",
      "pins": [
        {
          "at": "6E.5",
          "confidence": "read"
        },
        {
          "at": "7C.1",
          "confidence": "read"
        },
        {
          "at": "2C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12E_3",
      "active": "none",
      "pins": [
        {
          "at": "12E.3",
          "confidence": "read"
        },
        {
          "at": "12E.11",
          "confidence": "read"
        },
        {
          "at": "11D.9",
          "confidence": "read"
        },
        {
          "at": "15E.9",
          "confidence": "read"
        },
        {
          "at": "8E.11",
          "confidence": "read"
        },
        {
          "at": "8E.3",
          "confidence": "read"
        },
        {
          "at": "4E.3",
          "confidence": "read"
        },
        {
          "at": "6E.11",
          "confidence": "read"
        },
        {
          "at": "4E.11",
          "confidence": "read"
        },
        {
          "at": "6E.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PI10",
      "active": "low",
      "printed": "PI10~",
      "pins": [
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "10E.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PI11",
      "active": "low",
      "printed": "PI11~",
      "pins": [
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "10E.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PI12",
      "active": "low",
      "printed": "PI12~",
      "pins": [
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "10E.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PI13",
      "active": "low",
      "printed": "PI13~",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "10E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PI15",
      "active": "low",
      "printed": "PI15~",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "12E.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IINT",
      "active": "low",
      "printed": "IINT~",
      "pins": [
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "4E.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SI",
      "active": "low",
      "printed": "SI~",
      "pins": [
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "10E.13",
          "confidence": "read"
        },
        {
          "at": "10E.2",
          "confidence": "read"
        },
        {
          "at": "10E.9",
          "confidence": "read"
        },
        {
          "at": "10E.5",
          "confidence": "read"
        },
        {
          "at": "12E.10",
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
          "at": "8E.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10E_3",
      "active": "none",
      "pins": [
        {
          "at": "10E.3",
          "confidence": "read"
        },
        {
          "at": "8E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10E_8",
      "active": "none",
      "pins": [
        {
          "at": "10E.8",
          "confidence": "read"
        },
        {
          "at": "4E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10E_6",
      "active": "none",
      "pins": [
        {
          "at": "10E.6",
          "confidence": "read"
        },
        {
          "at": "6E.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12E_8",
      "active": "none",
      "pins": [
        {
          "at": "12E.8",
          "confidence": "read"
        },
        {
          "at": "6E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR6",
      "active": "low",
      "printed": "TR6~",
      "pins": [
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "12E.1",
          "confidence": "read"
        },
        {
          "at": "12E.13",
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
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "12E.2",
          "confidence": "read"
        },
        {
          "at": "12E.12",
          "confidence": "read"
        },
        {
          "at": "12E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR7",
      "active": "low",
      "printed": "TR7~",
      "pins": [
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "12E.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PEKL",
      "active": "high",
      "pins": [
        {
          "at": "12E.6",
          "confidence": "read"
        },
        {
          "at": "2E.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE0",
      "active": "high",
      "pins": [
        {
          "at": "18E.5",
          "confidence": "read"
        },
        {
          "at": "13C.12",
          "confidence": "read"
        },
        {
          "at": "18C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE1",
      "active": "high",
      "pins": [
        {
          "at": "18E.12",
          "confidence": "read"
        },
        {
          "at": "13C.9",
          "confidence": "read"
        },
        {
          "at": "18C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE2",
      "active": "high",
      "pins": [
        {
          "at": "18E.7",
          "confidence": "read"
        },
        {
          "at": "13D.12",
          "confidence": "read"
        },
        {
          "at": "18D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE3",
      "active": "high",
      "pins": [
        {
          "at": "18E.10",
          "confidence": "read"
        },
        {
          "at": "13D.9",
          "confidence": "read"
        },
        {
          "at": "18D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE4",
      "active": "high",
      "pins": [
        {
          "at": "18E.15",
          "confidence": "read"
        },
        {
          "at": "13D.5",
          "confidence": "read"
        },
        {
          "at": "15D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE5",
      "active": "high",
      "pins": [
        {
          "at": "18E.2",
          "confidence": "read"
        },
        {
          "at": "13D.2",
          "confidence": "read"
        },
        {
          "at": "15D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE6",
      "active": "high",
      "pins": [
        {
          "at": "9D.12",
          "confidence": "read"
        },
        {
          "at": "13C.5",
          "confidence": "read"
        },
        {
          "at": "15C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE7",
      "active": "high",
      "pins": [
        {
          "at": "9D.15",
          "confidence": "read"
        },
        {
          "at": "13C.2",
          "confidence": "read"
        },
        {
          "at": "15C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE8",
      "active": "high",
      "pins": [
        {
          "at": "9D.2",
          "confidence": "read"
        },
        {
          "at": "7C.12",
          "confidence": "read"
        },
        {
          "at": "5C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE9",
      "active": "high",
      "pins": [
        {
          "at": "9D.5",
          "confidence": "read"
        },
        {
          "at": "7C.9",
          "confidence": "read"
        },
        {
          "at": "5C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE10",
      "active": "high",
      "pins": [
        {
          "at": "9D.7",
          "confidence": "read"
        },
        {
          "at": "7D.12",
          "confidence": "read"
        },
        {
          "at": "5D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE11",
      "active": "high",
      "pins": [
        {
          "at": "9D.10",
          "confidence": "read"
        },
        {
          "at": "7D.9",
          "confidence": "read"
        },
        {
          "at": "5D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE12",
      "active": "high",
      "pins": [
        {
          "at": "2E.12",
          "confidence": "read"
        },
        {
          "at": "7D.5",
          "confidence": "read"
        },
        {
          "at": "2D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE13",
      "active": "high",
      "pins": [
        {
          "at": "2E.5",
          "confidence": "read"
        },
        {
          "at": "7D.2",
          "confidence": "read"
        },
        {
          "at": "2D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE14",
      "active": "high",
      "pins": [
        {
          "at": "2E.15",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "7C.5",
          "confidence": "read"
        },
        {
          "at": "2C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE15",
      "active": "high",
      "pins": [
        {
          "at": "2E.2",
          "confidence": "read"
        },
        {
          "at": "7C.2",
          "confidence": "read"
        },
        {
          "at": "2C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PIEKL",
      "active": "high",
      "pins": [
        {
          "at": "18E.9",
          "confidence": "read"
        },
        {
          "at": "9D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_3",
      "active": "none",
      "pins": [
        {
          "at": "7C.3",
          "confidence": "read"
        },
        {
          "at": "7B.4",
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
          "at": "7B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7D_3",
      "active": "none",
      "pins": [
        {
          "at": "7D.3",
          "confidence": "read"
        },
        {
          "at": "7B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7D_6",
      "active": "none",
      "pins": [
        {
          "at": "7D.6",
          "confidence": "read"
        },
        {
          "at": "7B.1",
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
          "confidence": "read"
        },
        {
          "at": "7B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7D_11",
      "active": "none",
      "pins": [
        {
          "at": "7D.11",
          "confidence": "read"
        },
        {
          "at": "7B.12",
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
          "at": "7B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_11",
      "active": "none",
      "pins": [
        {
          "at": "7C.11",
          "confidence": "read"
        },
        {
          "at": "7B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_3",
      "active": "none",
      "pins": [
        {
          "at": "13C.3",
          "confidence": "read"
        },
        {
          "at": "13B.4",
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
          "at": "13B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13D_3",
      "active": "none",
      "pins": [
        {
          "at": "13D.3",
          "confidence": "read"
        },
        {
          "at": "13B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13D_6",
      "active": "none",
      "pins": [
        {
          "at": "13D.6",
          "confidence": "read"
        },
        {
          "at": "13B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13D_8",
      "active": "none",
      "pins": [
        {
          "at": "13D.8",
          "confidence": "read"
        },
        {
          "at": "13B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13D_11",
      "active": "none",
      "pins": [
        {
          "at": "13D.11",
          "confidence": "read"
        },
        {
          "at": "13B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_8",
      "active": "none",
      "pins": [
        {
          "at": "13C.8",
          "confidence": "read"
        },
        {
          "at": "13B.11",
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
          "at": "13B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7B_15",
      "active": "none",
      "pins": [
        {
          "at": "7B.15",
          "confidence": "read"
        },
        {
          "at": "13B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PK3",
      "active": "low",
      "printed": "PK3~",
      "pins": [
        {
          "at": "7B.14",
          "confidence": "read"
        },
        {
          "at": "9B.1",
          "confidence": "read"
        },
        {
          "at": "9B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "AK2",
      "active": "low",
      "printed": "AK2~",
      "pins": [
        {
          "at": "7B.6",
          "confidence": "read"
        },
        {
          "at": "9B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "AK1",
      "active": "low",
      "printed": "AK1~",
      "pins": [
        {
          "at": "7B.7",
          "confidence": "read"
        },
        {
          "at": "9B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "AK0",
      "active": "low",
      "printed": "AK0~",
      "pins": [
        {
          "at": "7B.9",
          "confidence": "read"
        },
        {
          "at": "9B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BK2",
      "active": "low",
      "printed": "BK2~",
      "pins": [
        {
          "at": "13B.6",
          "confidence": "read"
        },
        {
          "at": "9B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BK1",
      "active": "low",
      "printed": "BK1~",
      "pins": [
        {
          "at": "13B.7",
          "confidence": "read"
        },
        {
          "at": "9B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BK0",
      "active": "low",
      "printed": "BK0~",
      "pins": [
        {
          "at": "13B.9",
          "confidence": "read"
        },
        {
          "at": "9B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PIK3",
      "active": "high",
      "pins": [
        {
          "at": "9B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PIK2",
      "active": "high",
      "pins": [
        {
          "at": "9B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PIK1",
      "active": "high",
      "pins": [
        {
          "at": "9B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PIK0",
      "active": "high",
      "pins": [
        {
          "at": "9B.8",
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
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "13A.1",
          "confidence": "read"
        },
        {
          "at": "9A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PILKL",
      "active": "high",
      "pins": [
        {
          "at": "P.67",
          "confidence": "read"
        },
        {
          "at": "9A.9",
          "confidence": "read"
        },
        {
          "at": "13A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PK0",
      "active": "high",
      "pins": [
        {
          "at": "9A.13",
          "confidence": "read"
        },
        {
          "at": "11B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PK1",
      "active": "high",
      "pins": [
        {
          "at": "9A.4",
          "confidence": "read"
        },
        {
          "at": "11B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PK2",
      "active": "high",
      "pins": [
        {
          "at": "9A.12",
          "confidence": "read"
        },
        {
          "at": "11B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PK3",
      "active": "high",
      "pins": [
        {
          "at": "9A.5",
          "confidence": "read"
        },
        {
          "at": "11B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_14",
      "active": "none",
      "pins": [
        {
          "at": "9A.14",
          "confidence": "read"
        },
        {
          "at": "11A.11",
          "confidence": "read"
        },
        {
          "at": "7A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_3",
      "active": "none",
      "pins": [
        {
          "at": "9A.3",
          "confidence": "read"
        },
        {
          "at": "11A.13",
          "confidence": "read"
        },
        {
          "at": "7A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_11",
      "active": "none",
      "pins": [
        {
          "at": "9A.11",
          "confidence": "read"
        },
        {
          "at": "11A.9",
          "confidence": "read"
        },
        {
          "at": "7A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_6",
      "active": "none",
      "pins": [
        {
          "at": "9A.6",
          "confidence": "read"
        },
        {
          "at": "11A.5",
          "confidence": "read"
        },
        {
          "at": "7A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_15",
      "active": "none",
      "pins": [
        {
          "at": "9A.15",
          "confidence": "read"
        },
        {
          "at": "11B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_2",
      "active": "none",
      "pins": [
        {
          "at": "9A.2",
          "confidence": "read"
        },
        {
          "at": "11B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_10",
      "active": "none",
      "pins": [
        {
          "at": "9A.10",
          "confidence": "read"
        },
        {
          "at": "11B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_7",
      "active": "none",
      "pins": [
        {
          "at": "9A.7",
          "confidence": "read"
        },
        {
          "at": "11B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PIL0",
      "active": "high",
      "pins": [
        {
          "at": "11A.10",
          "confidence": "read"
        },
        {
          "at": "P.57",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PIL1",
      "active": "high",
      "pins": [
        {
          "at": "11A.12",
          "confidence": "read"
        },
        {
          "at": "P.59",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PIL2",
      "active": "high",
      "pins": [
        {
          "at": "11A.8",
          "confidence": "read"
        },
        {
          "at": "P.61",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PIL3",
      "active": "high",
      "pins": [
        {
          "at": "11A.6",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PIL0",
      "active": "low",
      "printed": "PIL0~",
      "pins": [
        {
          "at": "13A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PIL1",
      "active": "low",
      "printed": "PIL1~",
      "pins": [
        {
          "at": "13A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PIL2",
      "active": "low",
      "printed": "PIL2~",
      "pins": [
        {
          "at": "13A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PIL3",
      "active": "low",
      "printed": "PIL3~",
      "pins": [
        {
          "at": "13A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PVL0",
      "active": "high",
      "pins": [
        {
          "at": "13A.6",
          "confidence": "read"
        },
        {
          "at": "18D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PVL1",
      "active": "high",
      "pins": [
        {
          "at": "13A.3",
          "confidence": "read"
        },
        {
          "at": "15D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PVL2",
      "active": "high",
      "pins": [
        {
          "at": "13A.11",
          "confidence": "read"
        },
        {
          "at": "15D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PVL3",
      "active": "high",
      "pins": [
        {
          "at": "13A.14",
          "confidence": "read"
        },
        {
          "at": "15C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DIFF",
      "active": "low",
      "printed": "DIFF~",
      "pins": [
        {
          "at": "11B.6",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ST5RD",
      "active": "low",
      "printed": "ST5RD~",
      "pins": [
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "7A.15",
          "confidence": "read"
        },
        {
          "at": "7A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB8",
      "active": "low",
      "printed": "IB8~",
      "pins": [
        {
          "at": "7A.13",
          "confidence": "read"
        },
        {
          "at": "5A.3",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "5B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB9",
      "active": "low",
      "printed": "IB9~",
      "pins": [
        {
          "at": "7A.3",
          "confidence": "read"
        },
        {
          "at": "5A.13",
          "confidence": "read"
        },
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "5B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB10",
      "active": "low",
      "printed": "IB10~",
      "pins": [
        {
          "at": "7A.11",
          "confidence": "read"
        },
        {
          "at": "5A.5",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "5B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB11",
      "active": "low",
      "printed": "IB11~",
      "pins": [
        {
          "at": "7A.5",
          "confidence": "read"
        },
        {
          "at": "5A.11",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "5B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IS0",
      "active": "high",
      "pins": [
        {
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "18D.14",
          "confidence": "read"
        },
        {
          "at": "18C.14",
          "confidence": "read"
        },
        {
          "at": "18C.13",
          "confidence": "read"
        },
        {
          "at": "15D.14",
          "confidence": "read"
        },
        {
          "at": "15C.14",
          "confidence": "read"
        },
        {
          "at": "5C.14",
          "confidence": "read"
        },
        {
          "at": "5D.14",
          "confidence": "read"
        },
        {
          "at": "2D.14",
          "confidence": "read"
        },
        {
          "at": "2C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IS1",
      "active": "high",
      "pins": [
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "18D.2",
          "confidence": "read"
        },
        {
          "at": "18C.2",
          "confidence": "read"
        },
        {
          "at": "15D.2",
          "confidence": "read"
        },
        {
          "at": "15C.2",
          "confidence": "read"
        },
        {
          "at": "5C.2",
          "confidence": "read"
        },
        {
          "at": "5C.3",
          "confidence": "read"
        },
        {
          "at": "5D.2",
          "confidence": "read"
        },
        {
          "at": "2D.2",
          "confidence": "read"
        },
        {
          "at": "2C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IIC0",
      "active": "high",
      "pins": [
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "18C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IIC1",
      "active": "high",
      "pins": [
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "18C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IIC2",
      "active": "high",
      "pins": [
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "18D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IIC3",
      "active": "high",
      "pins": [
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "18D.10",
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
          "at": "18A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_9",
      "active": "none",
      "pins": [
        {
          "at": "18C.9",
          "confidence": "read"
        },
        {
          "at": "18B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_10",
      "active": "none",
      "pins": [
        {
          "at": "18B.10",
          "confidence": "read"
        },
        {
          "at": "18A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_7",
      "active": "none",
      "pins": [
        {
          "at": "18D.7",
          "confidence": "read"
        },
        {
          "at": "18A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_9",
      "active": "none",
      "pins": [
        {
          "at": "18D.9",
          "confidence": "read"
        },
        {
          "at": "18A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15D_9",
      "active": "none",
      "pins": [
        {
          "at": "15D.9",
          "confidence": "read"
        },
        {
          "at": "15A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15D_7",
      "active": "none",
      "pins": [
        {
          "at": "15D.7",
          "confidence": "read"
        },
        {
          "at": "15A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15C_9",
      "active": "none",
      "pins": [
        {
          "at": "15C.9",
          "confidence": "read"
        },
        {
          "at": "15B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_10",
      "active": "none",
      "pins": [
        {
          "at": "15B.10",
          "confidence": "read"
        },
        {
          "at": "15A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15C_7",
      "active": "none",
      "pins": [
        {
          "at": "15C.7",
          "confidence": "read"
        },
        {
          "at": "15B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_4",
      "active": "none",
      "pins": [
        {
          "at": "15B.4",
          "confidence": "read"
        },
        {
          "at": "15A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_7",
      "active": "none",
      "pins": [
        {
          "at": "5C.7",
          "confidence": "read"
        },
        {
          "at": "5B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_4",
      "active": "none",
      "pins": [
        {
          "at": "5B.4",
          "confidence": "read"
        },
        {
          "at": "5A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_9",
      "active": "none",
      "pins": [
        {
          "at": "5C.9",
          "confidence": "read"
        },
        {
          "at": "5B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_10",
      "active": "none",
      "pins": [
        {
          "at": "5B.10",
          "confidence": "read"
        },
        {
          "at": "5A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5D_7",
      "active": "none",
      "pins": [
        {
          "at": "5D.7",
          "confidence": "read"
        },
        {
          "at": "5A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5D_9",
      "active": "none",
      "pins": [
        {
          "at": "5D.9",
          "confidence": "read"
        },
        {
          "at": "5A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2D_9",
      "active": "none",
      "pins": [
        {
          "at": "2D.9",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2D_7",
      "active": "none",
      "pins": [
        {
          "at": "2D.7",
          "confidence": "read"
        },
        {
          "at": "2A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_9",
      "active": "none",
      "pins": [
        {
          "at": "2C.9",
          "confidence": "read"
        },
        {
          "at": "2B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2B_10",
      "active": "none",
      "pins": [
        {
          "at": "2B.10",
          "confidence": "read"
        },
        {
          "at": "2A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_7",
      "active": "none",
      "pins": [
        {
          "at": "2C.7",
          "confidence": "read"
        },
        {
          "at": "2B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2B_4",
      "active": "none",
      "pins": [
        {
          "at": "2B.4",
          "confidence": "read"
        },
        {
          "at": "2A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INTRD",
      "active": "low",
      "printed": "INTRD~",
      "pins": [
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "2A.15",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        },
        {
          "at": "5A.15",
          "confidence": "read"
        },
        {
          "at": "5A.1",
          "confidence": "read"
        },
        {
          "at": "15A.15",
          "confidence": "read"
        },
        {
          "at": "15A.1",
          "confidence": "read"
        },
        {
          "at": "18A.15",
          "confidence": "read"
        },
        {
          "at": "18A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "18A.9",
          "confidence": "read"
        },
        {
          "at": "R-18A-1.2",
          "confidence": "read"
        },
        {
          "at": "15A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB0",
      "active": "low",
      "printed": "IB0~",
      "pins": [
        {
          "at": "18A.3",
          "confidence": "read"
        },
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "18B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB1",
      "active": "low",
      "printed": "IB1~",
      "pins": [
        {
          "at": "18A.13",
          "confidence": "read"
        },
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "18B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB2",
      "active": "low",
      "printed": "IB2~",
      "pins": [
        {
          "at": "18A.5",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "18B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB3",
      "active": "low",
      "printed": "IB3~",
      "pins": [
        {
          "at": "18A.11",
          "confidence": "read"
        },
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "18B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB4",
      "active": "low",
      "printed": "IB4~",
      "pins": [
        {
          "at": "15A.11",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "15B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB5",
      "active": "low",
      "printed": "IB5~",
      "pins": [
        {
          "at": "15A.5",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "15B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB6",
      "active": "low",
      "printed": "IB6~",
      "pins": [
        {
          "at": "15A.13",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "15B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB7",
      "active": "low",
      "printed": "IB7~",
      "pins": [
        {
          "at": "15A.3",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "15B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB12",
      "active": "low",
      "printed": "IB12~",
      "pins": [
        {
          "at": "2A.11",
          "confidence": "read"
        },
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "2B.13",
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
          "at": "2A.5",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "2B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB14",
      "active": "low",
      "printed": "IB14~",
      "pins": [
        {
          "at": "2A.13",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "2B.9",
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
          "at": "2A.3",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "2B.5",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1008",
    "partNumber": "322007",
    "title": "Interrupt Registers",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "The interrupt registers.",
    "printVersion": "II",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "I",
        "eco": "_"
      },
      {
        "print": "II",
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322007.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322007.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322007.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322007.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322007.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322007.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322007.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322007.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322007.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322007.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322007.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322007.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1008-interrupt-registers-files/sources/2A08-p11.png",
      "title": "2A08 INTERRUPT REGISTERS (book page 11)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 11,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "INTERRUPT REGISTERS",
      "source": 1,
      "sheetNumber": "2A08"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1263,
      "y": 1885,
      "width": 88,
      "height": 355,
      "kind": "chip",
      "ref": "13A",
      "by": "tool",
      "score": 0.954
    },
    {
      "source": 1,
      "x": 857,
      "y": 1055,
      "width": 89,
      "height": 352,
      "kind": "chip",
      "ref": "9D",
      "by": "tool",
      "score": 0.893
    },
    {
      "source": 1,
      "x": 2025,
      "y": 1977,
      "width": 120,
      "height": 355,
      "kind": "chip",
      "ref": "11B",
      "by": "tool",
      "score": 0.767
    },
    {
      "source": 1,
      "x": 858,
      "y": 585,
      "width": 90,
      "height": 353,
      "kind": "chip",
      "ref": "18E",
      "by": "tool",
      "score": 0.898
    },
    {
      "source": 1,
      "x": 853,
      "y": 1527,
      "width": 91,
      "height": 355,
      "kind": "chip",
      "ref": "2E",
      "by": "tool",
      "score": 0.499
    },
    {
      "source": 1,
      "x": 475,
      "y": 112,
      "width": 89,
      "height": 353,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0.775
    },
    {
      "source": 1,
      "x": 1618,
      "y": 1442,
      "width": 88,
      "height": 355,
      "kind": "chip",
      "ref": "9A",
      "by": "tool",
      "score": 0.627
    },
    {
      "source": 1,
      "x": 858,
      "y": 112,
      "width": 90,
      "height": 353,
      "kind": "chip",
      "ref": "15E",
      "by": "tool",
      "score": 0.902
    },
    {
      "source": 1,
      "x": 2472,
      "y": 565,
      "width": 89,
      "height": 290,
      "kind": "chip",
      "ref": "15D",
      "by": "tool",
      "score": 0.661
    },
    {
      "source": 1,
      "x": 2475,
      "y": 150,
      "width": 88,
      "height": 295,
      "kind": "chip",
      "ref": "18D",
      "by": "tool",
      "score": 0.827
    },
    {
      "source": 1,
      "x": 3180,
      "y": 597,
      "width": 89,
      "height": 323,
      "kind": "chip",
      "ref": "15A",
      "by": "tool",
      "score": 0.802
    },
    {
      "source": 1,
      "x": 2795,
      "y": 1152,
      "width": 89,
      "height": 293,
      "kind": "chip",
      "ref": "5D",
      "by": "tool",
      "score": 0.697
    },
    {
      "source": 1,
      "x": 2797,
      "y": 683,
      "width": 89,
      "height": 292,
      "kind": "chip",
      "ref": "15C",
      "by": "tool",
      "score": 0.795
    },
    {
      "source": 1,
      "x": 3180,
      "y": 152,
      "width": 89,
      "height": 328,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0.89
    },
    {
      "source": 1,
      "x": 2060,
      "y": 1445,
      "width": 86,
      "height": 325,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0.728
    },
    {
      "source": 1,
      "x": 2468,
      "y": 1385,
      "width": 88,
      "height": 295,
      "kind": "chip",
      "ref": "2D",
      "by": "tool",
      "score": 0.577
    },
    {
      "source": 1,
      "x": 3175,
      "y": 1477,
      "width": 88,
      "height": 323,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.779
    },
    {
      "source": 1,
      "x": 2797,
      "y": 150,
      "width": 89,
      "height": 297,
      "kind": "chip",
      "ref": "18C",
      "by": "tool",
      "score": 0.766
    },
    {
      "source": 1,
      "x": 3178,
      "y": 1035,
      "width": 88,
      "height": 323,
      "kind": "chip",
      "ref": "5A",
      "by": "tool",
      "score": 0.789
    },
    {
      "source": 1,
      "x": 2470,
      "y": 975,
      "width": 89,
      "height": 290,
      "kind": "chip",
      "ref": "5C",
      "by": "tool",
      "score": 0.673
    },
    {
      "source": 1,
      "x": 2792,
      "y": 1622,
      "width": 90,
      "height": 296,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0.696
    },
    {
      "source": 1,
      "x": 475,
      "y": 1112,
      "width": 89,
      "height": 178,
      "kind": "chip",
      "ref": "4E",
      "by": "tool",
      "score": 0.327
    },
    {
      "source": 1,
      "x": 472,
      "y": 1640,
      "width": 89,
      "height": 179,
      "kind": "chip",
      "ref": "4E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 325,
      "y": 1049,
      "width": 66,
      "height": 65,
      "kind": "gate",
      "ref": "10E",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.347
    },
    {
      "source": 1,
      "x": 325,
      "y": 1314,
      "width": 65,
      "height": 64,
      "kind": "gate",
      "ref": "10E",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.316
    },
    {
      "source": 1,
      "x": 324,
      "y": 790,
      "width": 50,
      "height": 56,
      "kind": "gate",
      "ref": "10E",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.41
    },
    {
      "source": 1,
      "x": 328,
      "y": 522,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "ref": "10E",
      "gate": 4,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 321,
      "y": 2201,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "ref": "12E",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.308
    },
    {
      "source": 1,
      "x": 323,
      "y": 2110,
      "width": 62,
      "height": 65,
      "kind": "gate",
      "ref": "12E",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.341
    },
    {
      "source": 1,
      "x": 324,
      "y": 1844,
      "width": 59,
      "height": 61,
      "kind": "gate",
      "ref": "12E",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.386
    },
    {
      "source": 1,
      "x": 763,
      "y": 2249,
      "width": 62,
      "height": 58,
      "kind": "gate",
      "ref": "12E",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.442
    },
    {
      "source": 1,
      "x": 2320,
      "y": 1768,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "9B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.378
    },
    {
      "source": 1,
      "x": 2320,
      "y": 1945,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "9B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.566
    },
    {
      "source": 1,
      "x": 2320,
      "y": 1858,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "9B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.692
    },
    {
      "source": 1,
      "x": 2320,
      "y": 2035,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "9B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.553
    },
    {
      "source": 1,
      "x": 1272,
      "y": 558,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "7D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.323
    },
    {
      "source": 1,
      "x": 1272,
      "y": 380,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "7D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.395
    },
    {
      "source": 1,
      "x": 1272,
      "y": 470,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "7D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.353
    },
    {
      "source": 1,
      "x": 1272,
      "y": 290,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "7D",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.459
    },
    {
      "source": 1,
      "x": 1272,
      "y": 115,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "7C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.689
    },
    {
      "source": 1,
      "x": 1272,
      "y": 205,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "7C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.493
    },
    {
      "source": 1,
      "x": 1272,
      "y": 645,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "7C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.539
    },
    {
      "source": 1,
      "x": 1272,
      "y": 735,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "7C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.352
    },
    {
      "source": 1,
      "x": 2059,
      "y": 619,
      "width": 40,
      "height": 62,
      "kind": "gate",
      "ref": "5B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.575
    },
    {
      "source": 1,
      "x": 1680,
      "y": 798,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "ref": "5B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.301
    },
    {
      "source": 1,
      "x": 1678,
      "y": 974,
      "width": 38,
      "height": 56,
      "kind": "gate",
      "ref": "5B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.615
    },
    {
      "source": 1,
      "x": 3001,
      "y": 1098,
      "width": 35,
      "height": 55,
      "kind": "gate",
      "ref": "5B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.568
    },
    {
      "source": 1,
      "x": 3059,
      "y": 1041,
      "width": 36,
      "height": 52,
      "kind": "gate",
      "ref": "5B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.582
    },
    {
      "source": 1,
      "x": 1679,
      "y": 890,
      "width": 36,
      "height": 47,
      "kind": "gate",
      "ref": "5B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.647
    },
    {
      "source": 1,
      "x": 2996,
      "y": 1651,
      "width": 38,
      "height": 64,
      "kind": "gate",
      "ref": "2B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.453
    },
    {
      "source": 1,
      "x": 2060,
      "y": 710,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "ref": "2B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.529
    },
    {
      "source": 1,
      "x": 2061,
      "y": 797,
      "width": 34,
      "height": 59,
      "kind": "gate",
      "ref": "2B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.608
    },
    {
      "source": 1,
      "x": 2058,
      "y": 889,
      "width": 40,
      "height": 50,
      "kind": "gate",
      "ref": "2B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.61
    },
    {
      "source": 1,
      "x": 3059,
      "y": 1596,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "ref": "2B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.599
    },
    {
      "source": 1,
      "x": 2059,
      "y": 976,
      "width": 38,
      "height": 52,
      "kind": "gate",
      "ref": "2B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.735
    },
    {
      "source": 1,
      "x": 1915,
      "y": 266,
      "width": 38,
      "height": 63,
      "kind": "gate",
      "ref": "18B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.638
    },
    {
      "source": 1,
      "x": 1916,
      "y": 356,
      "width": 37,
      "height": 60,
      "kind": "gate",
      "ref": "18B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.532
    },
    {
      "source": 1,
      "x": 1915,
      "y": 179,
      "width": 38,
      "height": 54,
      "kind": "gate",
      "ref": "18B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.573
    },
    {
      "source": 1,
      "x": 3061,
      "y": 155,
      "width": 39,
      "height": 52,
      "kind": "gate",
      "ref": "18B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.511
    },
    {
      "source": 1,
      "x": 1917,
      "y": 90,
      "width": 35,
      "height": 57,
      "kind": "gate",
      "ref": "18B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.703
    },
    {
      "source": 1,
      "x": 3003,
      "y": 214,
      "width": 38,
      "height": 49,
      "kind": "gate",
      "ref": "18B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.66
    },
    {
      "source": 1,
      "x": 2145,
      "y": 1151,
      "width": 36,
      "height": 61,
      "kind": "gate",
      "ref": "11A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.583
    },
    {
      "source": 1,
      "x": 1647,
      "y": 1328,
      "width": 38,
      "height": 53,
      "kind": "gate",
      "ref": "11A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.602
    },
    {
      "source": 1,
      "x": 2146,
      "y": 1270,
      "width": 34,
      "height": 56,
      "kind": "gate",
      "ref": "11A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.648
    },
    {
      "source": 1,
      "x": 2000,
      "y": 1332,
      "width": 35,
      "height": 51,
      "kind": "gate",
      "ref": "11A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.642
    },
    {
      "source": 1,
      "x": 2001,
      "y": 1212,
      "width": 34,
      "height": 52,
      "kind": "gate",
      "ref": "11A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.651
    },
    {
      "source": 1,
      "x": 1914,
      "y": 446,
      "width": 39,
      "height": 55,
      "kind": "gate",
      "ref": "15B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.598
    },
    {
      "source": 1,
      "x": 1680,
      "y": 623,
      "width": 36,
      "height": 55,
      "kind": "gate",
      "ref": "15B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.661
    },
    {
      "source": 1,
      "x": 1915,
      "y": 536,
      "width": 37,
      "height": 53,
      "kind": "gate",
      "ref": "15B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.744
    },
    {
      "source": 1,
      "x": 3003,
      "y": 775,
      "width": 37,
      "height": 53,
      "kind": "gate",
      "ref": "15B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.528
    },
    {
      "source": 1,
      "x": 3062,
      "y": 718,
      "width": 40,
      "height": 49,
      "kind": "gate",
      "ref": "15B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.456
    },
    {
      "source": 1,
      "x": 1681,
      "y": 712,
      "width": 35,
      "height": 53,
      "kind": "gate",
      "ref": "15B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.683
    },
    {
      "source": 1,
      "x": 1272,
      "y": 1265,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "13D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.63
    },
    {
      "source": 1,
      "x": 1272,
      "y": 1000,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "13D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.42
    },
    {
      "source": 1,
      "x": 1272,
      "y": 1088,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "13D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.533
    },
    {
      "source": 1,
      "x": 1272,
      "y": 1175,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "13D",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.572
    },
    {
      "source": 1,
      "x": 1272,
      "y": 910,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "13C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.434
    },
    {
      "source": 1,
      "x": 1272,
      "y": 1353,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "13C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.446
    },
    {
      "source": 1,
      "x": 1272,
      "y": 1443,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "13C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.601
    },
    {
      "source": 1,
      "x": 1272,
      "y": 823,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "13C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.556
    },
    {
      "source": 1,
      "x": 475,
      "y": 587,
      "width": 89,
      "height": 174,
      "kind": "chip",
      "ref": "8E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 475,
      "y": 848,
      "width": 89,
      "height": 175,
      "kind": "chip",
      "ref": "8E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 472,
      "y": 1375,
      "width": 89,
      "height": 178,
      "kind": "chip",
      "ref": "6E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 472,
      "y": 1908,
      "width": 89,
      "height": 178,
      "kind": "chip",
      "ref": "6E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1447,
      "y": 295,
      "width": 89,
      "height": 265,
      "kind": "chip",
      "ref": "7B",
      "by": "tool",
      "score": 0.669
    },
    {
      "source": 1,
      "x": 1447,
      "y": 1000,
      "width": 89,
      "height": 265,
      "kind": "chip",
      "ref": "13B",
      "by": "tool",
      "score": 0.647
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 11,
        "sheetNumber": "2A08",
        "revision": "1008, 1008/II",
        "title": "INTERRUPT REGISTERS",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322007-3.jpg",
        "catalogueFile": "322007/322007-Component Side - PCB Version I.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322007-4.jpg",
        "catalogueFile": "322007/322007-Solder Side - PCB Version I.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322007-1.jpg",
        "catalogueFile": "322007/322007-Component Side - PCB Version II old.jpg",
        "side": "component",
        "version": "II",
        "variant": "old",
        "caption": "Component side, PCB version II, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322007-2.jpg",
        "catalogueFile": "322007/322007-Solder Side - PCB Version II old.jpg",
        "side": "solder",
        "version": "II",
        "variant": "old",
        "caption": "Solder side, PCB version II, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322007-5.jpg",
        "catalogueFile": "322007/322007-Component Side - PCB Version II new.jpg",
        "side": "component",
        "version": "II",
        "variant": "new",
        "caption": "Component side, PCB version II, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322007-6.jpg",
        "catalogueFile": "322007/322007-Solder Side - PCB Version II new.jpg",
        "side": "solder",
        "version": "II",
        "variant": "new",
        "caption": "Solder side, PCB version II, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322007.html",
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
      "x": 1263,
      "y": 1885,
      "width": 88,
      "height": 355,
      "kind": "chip",
      "code": "13A",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.954,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1262,
        "y": 1782,
        "width": 96,
        "height": 560
      }
    },
    {
      "source": 1,
      "x": 857,
      "y": 1055,
      "width": 89,
      "height": 352,
      "kind": "chip",
      "code": "9D",
      "type": "74174",
      "readBy": "a person, 2026-12-24",
      "score": 0.893,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 847,
        "y": 991,
        "width": 110,
        "height": 487
      }
    },
    {
      "source": 1,
      "x": 2025,
      "y": 1977,
      "width": 120,
      "height": 355,
      "kind": "chip",
      "code": "11B",
      "type": "7485",
      "readBy": "a person, 2026-12-24",
      "score": 0.767,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2024,
        "y": 1960,
        "width": 124,
        "height": 412
      }
    },
    {
      "source": 1,
      "x": 858,
      "y": 585,
      "width": 90,
      "height": 353,
      "kind": "chip",
      "code": "18E",
      "type": "74174",
      "score": 0.898,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 857,
        "y": 511,
        "width": 89,
        "height": 509
      }
    },
    {
      "source": 1,
      "x": 853,
      "y": 1527,
      "width": 91,
      "height": 355,
      "kind": "chip",
      "code": "2E",
      "type": "74174",
      "readBy": "a person, 2026-12-24",
      "score": 0.499,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 841,
        "y": 1499,
        "width": 120,
        "height": 366
      }
    },
    {
      "source": 1,
      "x": 475,
      "y": 112,
      "width": 89,
      "height": 353,
      "kind": "chip",
      "code": "11D",
      "type": "74174",
      "readBy": "a person, 2026-12-24",
      "score": 0.775,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 474,
        "y": 85,
        "width": 97,
        "height": 411
      }
    },
    {
      "source": 1,
      "x": 1618,
      "y": 1442,
      "width": 88,
      "height": 355,
      "kind": "chip",
      "code": "9A",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.627,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1610,
        "y": 1448,
        "width": 113,
        "height": 332
      }
    },
    {
      "source": 1,
      "x": 858,
      "y": 112,
      "width": 90,
      "height": 353,
      "kind": "chip",
      "code": "15E",
      "type": "74174",
      "readBy": "a person, 2026-12-24",
      "score": 0.902,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 864,
        "y": 105,
        "width": 83,
        "height": 394
      }
    },
    {
      "source": 1,
      "x": 2472,
      "y": 565,
      "width": 89,
      "height": 290,
      "kind": "chip",
      "code": "15D",
      "type": "74153",
      "readBy": "a person, 2026-12-24",
      "score": 0.661,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2473,
        "y": 531,
        "width": 87,
        "height": 365
      }
    },
    {
      "source": 1,
      "x": 2475,
      "y": 150,
      "width": 88,
      "height": 295,
      "kind": "chip",
      "code": "18D",
      "type": "74153",
      "readBy": "a person, 2026-12-24",
      "score": 0.827,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2474,
        "y": 151,
        "width": 89,
        "height": 318
      }
    },
    {
      "source": 1,
      "x": 3180,
      "y": 597,
      "width": 89,
      "height": 323,
      "kind": "chip",
      "code": "15A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.802,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8831",
      "found": {
        "x": 3184,
        "y": 589,
        "width": 83,
        "height": 339
      }
    },
    {
      "source": 1,
      "x": 2795,
      "y": 1152,
      "width": 89,
      "height": 293,
      "kind": "chip",
      "code": "5D",
      "type": "74153",
      "readBy": "a person, 2026-12-24",
      "score": 0.697,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2789,
        "y": 1167,
        "width": 98,
        "height": 278
      }
    },
    {
      "source": 1,
      "x": 2797,
      "y": 683,
      "width": 89,
      "height": 292,
      "kind": "chip",
      "code": "15C",
      "type": "74153",
      "readBy": "a person, 2026-12-24",
      "score": 0.795,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2799,
        "y": 691,
        "width": 87,
        "height": 303
      }
    },
    {
      "source": 1,
      "x": 3180,
      "y": 152,
      "width": 89,
      "height": 328,
      "kind": "chip",
      "code": "18A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.89,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8831",
      "found": {
        "x": 3187,
        "y": 145,
        "width": 78,
        "height": 337
      }
    },
    {
      "source": 1,
      "x": 2060,
      "y": 1445,
      "width": 86,
      "height": 325,
      "kind": "chip",
      "code": "7A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.728,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8831",
      "found": {
        "x": 2061,
        "y": 1440,
        "width": 81,
        "height": 324
      }
    },
    {
      "source": 1,
      "x": 2468,
      "y": 1385,
      "width": 88,
      "height": 295,
      "kind": "chip",
      "code": "2D",
      "type": "74153",
      "readBy": "a person, 2026-12-24",
      "score": 0.577,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2469,
        "y": 1394,
        "width": 90,
        "height": 288
      }
    },
    {
      "source": 1,
      "x": 3175,
      "y": 1477,
      "width": 88,
      "height": 323,
      "kind": "chip",
      "code": "2A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.779,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8831",
      "found": {
        "x": 3178,
        "y": 1473,
        "width": 80,
        "height": 323
      }
    },
    {
      "source": 1,
      "x": 2797,
      "y": 150,
      "width": 89,
      "height": 297,
      "kind": "chip",
      "code": "18C",
      "type": "74153",
      "readBy": "a person, 2026-12-24",
      "score": 0.766,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2803,
        "y": 168,
        "width": 86,
        "height": 285
      }
    },
    {
      "source": 1,
      "x": 3178,
      "y": 1035,
      "width": 88,
      "height": 323,
      "kind": "chip",
      "code": "5A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.789,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8831",
      "found": {
        "x": 3180,
        "y": 1035,
        "width": 77,
        "height": 318
      }
    },
    {
      "source": 1,
      "x": 2470,
      "y": 975,
      "width": 89,
      "height": 290,
      "kind": "chip",
      "code": "5C",
      "type": "74153",
      "score": 0.673,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2471,
        "y": 994,
        "width": 85,
        "height": 281
      }
    },
    {
      "source": 1,
      "x": 1447,
      "y": 295,
      "width": 89,
      "height": 265,
      "kind": "chip",
      "code": "7B",
      "score": 0.669,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 9318; the chip catalogue has no 9318 file, so the type is left empty",
      "found": {
        "x": 1447,
        "y": 279,
        "width": 86,
        "height": 277
      }
    },
    {
      "source": 1,
      "x": 1447,
      "y": 1000,
      "width": 89,
      "height": 265,
      "kind": "chip",
      "code": "13B",
      "score": 0.647,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 9318; the chip catalogue has no 9318 file, so the type is left empty",
      "found": {
        "x": 1445,
        "y": 993,
        "width": 83,
        "height": 274
      }
    },
    {
      "source": 1,
      "x": 2792,
      "y": 1622,
      "width": 90,
      "height": 296,
      "kind": "chip",
      "code": "2C",
      "type": "74153",
      "readBy": "a person, 2026-12-24",
      "score": 0.696,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2793,
        "y": 1648,
        "width": 83,
        "height": 268
      }
    },
    {
      "source": 1,
      "x": 475,
      "y": 1112,
      "width": 89,
      "height": 178,
      "kind": "chip",
      "code": "4E",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of a 7474 (3 pk in the parts list: 8E, 4E, 6E); no type written at the box; pins 4, 2, 3, 5, 1",
      "found": {
        "x": 472,
        "y": 1113,
        "width": 85,
        "height": 195
      }
    },
    {
      "source": 1,
      "x": 474,
      "y": 843,
      "width": 96,
      "height": 222,
      "kind": "gate",
      "gate": "other",
      "code": "8E",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: one half of the 7474 flip-flop 8E, marked as a chip box"
    },
    {
      "source": 1,
      "x": 470,
      "y": 1108,
      "width": 89,
      "height": 220,
      "kind": "gate",
      "gate": "other",
      "code": "4E",
      "type": "7474",
      "readBy": "carried from chip box 24 at 4E, settled by a person",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: one half of the 7474 flip-flop 4E, marked as a chip box"
    },
    {
      "source": 1,
      "x": 473,
      "y": 586,
      "width": 89,
      "height": 208,
      "kind": "gate",
      "gate": "other",
      "code": "8E",
      "score": 0.371,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: one half of the 7474 flip-flop 8E, marked as a chip box"
    },
    {
      "source": 1,
      "x": 468,
      "y": 1920,
      "width": 92,
      "height": 197,
      "kind": "gate",
      "gate": "other",
      "code": "6E",
      "score": 0.445,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: one half of the 7474 flip-flop 6E, marked as a chip box"
    },
    {
      "source": 1,
      "x": 469,
      "y": 1388,
      "width": 90,
      "height": 187,
      "kind": "gate",
      "gate": "other",
      "code": "6E",
      "score": 0.517,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: one half of the 7474 flip-flop 6E, marked as a chip box"
    },
    {
      "source": 1,
      "x": 325,
      "y": 1049,
      "width": 66,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "10E",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.347,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input OR: 7432 (2 pk in the parts list: 10E, 12E)"
    },
    {
      "source": 1,
      "x": 321,
      "y": 2201,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "12E",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input OR: 7432 (2 pk in the parts list: 10E, 12E)"
    },
    {
      "source": 1,
      "x": 325,
      "y": 1314,
      "width": 65,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "10E",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input OR: 7432 (2 pk in the parts list: 10E, 12E)"
    },
    {
      "source": 1,
      "x": 323,
      "y": 2110,
      "width": 62,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "12E",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.341,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input OR: 7432 (2 pk in the parts list: 10E, 12E)"
    },
    {
      "source": 1,
      "x": 2320,
      "y": 1768,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "9B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.378,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (5 pk in the parts list: 7C, 7D, 13C, 13D, 9B)",
      "found": {
        "x": 2305,
        "y": 1737,
        "width": 51,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 1272,
      "y": 558,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "7D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (5 pk in the parts list: 7C, 7D, 13C, 13D, 9B)",
      "found": {
        "x": 1263,
        "y": 542,
        "width": 46,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 2320,
      "y": 1945,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "9B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.566,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (5 pk in the parts list: 7C, 7D, 13C, 13D, 9B)",
      "found": {
        "x": 2314,
        "y": 1934,
        "width": 40,
        "height": 90
      }
    },
    {
      "source": 1,
      "x": 324,
      "y": 1844,
      "width": 59,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "12E",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input OR: 7432 (2 pk in the parts list: 10E, 12E)"
    },
    {
      "source": 1,
      "x": 763,
      "y": 2249,
      "width": 62,
      "height": 58,
      "kind": "gate",
      "gate": "or",
      "code": "12E",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.442,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input OR: 7432 (2 pk in the parts list: 10E, 12E)"
    },
    {
      "source": 1,
      "x": 1272,
      "y": 380,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "7D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.395,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (5 pk in the parts list: 7C, 7D, 13C, 13D, 9B)",
      "found": {
        "x": 1267,
        "y": 364,
        "width": 37,
        "height": 92
      }
    },
    {
      "source": 1,
      "x": 1272,
      "y": 470,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "7D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.353,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (5 pk in the parts list: 7C, 7D, 13C, 13D, 9B)",
      "found": {
        "x": 1263,
        "y": 458,
        "width": 39,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 1272,
      "y": 115,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.689,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (5 pk in the parts list: 7C, 7D, 13C, 13D, 9B)",
      "found": {
        "x": 1268,
        "y": 116,
        "width": 43,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 1250,
      "y": 626,
      "width": 59,
      "height": 48,
      "kind": "gate",
      "gate": "nand",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the pin numbers 10, 9 and the top edge of the 7C gate in box 46"
    },
    {
      "source": 1,
      "x": 324,
      "y": 790,
      "width": 50,
      "height": 56,
      "kind": "gate",
      "gate": "or",
      "code": "10E",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.41,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input OR: 7432 (2 pk in the parts list: 10E, 12E)"
    },
    {
      "source": 1,
      "x": 1272,
      "y": 205,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.493,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (5 pk in the parts list: 7C, 7D, 13C, 13D, 9B)",
      "found": {
        "x": 1269,
        "y": 205,
        "width": 41,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2320,
      "y": 1858,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "9B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.692,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (5 pk in the parts list: 7C, 7D, 13C, 13D, 9B)",
      "found": {
        "x": 2315,
        "y": 1853,
        "width": 37,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 1272,
      "y": 645,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.539,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (5 pk in the parts list: 7C, 7D, 13C, 13D, 9B)",
      "found": {
        "x": 1264,
        "y": 655,
        "width": 43,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1272,
      "y": 290,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "7D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.459,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (5 pk in the parts list: 7C, 7D, 13C, 13D, 9B)",
      "found": {
        "x": 1267,
        "y": 283,
        "width": 37,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 2059,
      "y": 619,
      "width": 40,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.575,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 1680,
      "y": 798,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)",
      "found": {
        "x": 1676,
        "y": 773,
        "width": 37,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2996,
      "y": 1651,
      "width": 38,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.453,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 1915,
      "y": 266,
      "width": 38,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "18B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.638,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 2060,
      "y": 710,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.529,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 1916,
      "y": 356,
      "width": 37,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "18B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.532,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 2145,
      "y": 1151,
      "width": 36,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.583,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 1255,
      "y": 979,
      "width": 46,
      "height": 47,
      "kind": "gate",
      "gate": "nand",
      "score": 0.393,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the pin numbers 1, 2 and the top edge of the 13D gate in box 63"
    },
    {
      "source": 1,
      "x": 1914,
      "y": 446,
      "width": 39,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "15B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.598,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 1272,
      "y": 1265,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "13D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.63,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (5 pk in the parts list: 7C, 7D, 13C, 13D, 9B)",
      "found": {
        "x": 1266,
        "y": 1261,
        "width": 32,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2320,
      "y": 2035,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "9B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.553,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (5 pk in the parts list: 7C, 7D, 13C, 13D, 9B)",
      "found": {
        "x": 2318,
        "y": 2033,
        "width": 32,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1939,
      "y": 183,
      "width": 38,
      "height": 56,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "score": 0.422,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the right half of the 18B inverter in box 62"
    },
    {
      "source": 1,
      "x": 1678,
      "y": 974,
      "width": 38,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.615,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 2087,
      "y": 626,
      "width": 37,
      "height": 57,
      "kind": "gate",
      "gate": "nand",
      "code": "5B",
      "score": 0.398,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the right half of the 5B inverter in box 48"
    },
    {
      "source": 1,
      "x": 1915,
      "y": 179,
      "width": 38,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "18B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.573,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 1272,
      "y": 1000,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "13D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.42,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (5 pk in the parts list: 7C, 7D, 13C, 13D, 9B)",
      "found": {
        "x": 1266,
        "y": 997,
        "width": 31,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1272,
      "y": 1088,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "13D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (5 pk in the parts list: 7C, 7D, 13C, 13D, 9B)",
      "found": {
        "x": 1267,
        "y": 1083,
        "width": 30,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 3061,
      "y": 155,
      "width": 39,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "18B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.511,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 1647,
      "y": 1328,
      "width": 38,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.602,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 2061,
      "y": 797,
      "width": 34,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.608,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 2058,
      "y": 889,
      "width": 40,
      "height": 50,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.61,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 1917,
      "y": 90,
      "width": 35,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "18B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.703,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 1680,
      "y": 623,
      "width": 36,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "15B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.661,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 1272,
      "y": 735,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.352,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (5 pk in the parts list: 7C, 7D, 13C, 13D, 9B)",
      "found": {
        "x": 1256,
        "y": 804,
        "width": 45,
        "height": 44
      }
    },
    {
      "source": 1,
      "x": 3059,
      "y": 1596,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.599,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 2059,
      "y": 976,
      "width": 38,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.735,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 1915,
      "y": 536,
      "width": 37,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "15B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.744,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 3003,
      "y": 775,
      "width": 37,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "15B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.528,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 3062,
      "y": 718,
      "width": 40,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "code": "15B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.456,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 3001,
      "y": 1098,
      "width": 35,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.568,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 1272,
      "y": 910,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "13C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.434,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (5 pk in the parts list: 7C, 7D, 13C, 13D, 9B)",
      "found": {
        "x": 1266,
        "y": 912,
        "width": 32,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2146,
      "y": 1270,
      "width": 34,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.648,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 3059,
      "y": 1041,
      "width": 36,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.582,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 3003,
      "y": 214,
      "width": 38,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "code": "18B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.66,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 1272,
      "y": 1353,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "13C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.446,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (5 pk in the parts list: 7C, 7D, 13C, 13D, 9B)",
      "found": {
        "x": 1263,
        "y": 1352,
        "width": 31,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1681,
      "y": 712,
      "width": 35,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "15B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.683,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 1272,
      "y": 1443,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "13C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.601,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (5 pk in the parts list: 7C, 7D, 13C, 13D, 9B)",
      "found": {
        "x": 1264,
        "y": 1447,
        "width": 35,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2000,
      "y": 1332,
      "width": 35,
      "height": 51,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.642,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 2001,
      "y": 1212,
      "width": 34,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.651,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 1679,
      "y": 890,
      "width": 36,
      "height": 47,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.647,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (5 pk in the parts list: 18B, 15B, 5B, 2B, 11A)"
    },
    {
      "source": 1,
      "x": 2084,
      "y": 894,
      "width": 35,
      "height": 48,
      "kind": "gate",
      "gate": "nand",
      "code": "2B",
      "score": 0.416,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the right half of the 2B inverter in box 68"
    },
    {
      "source": 1,
      "x": 1272,
      "y": 1175,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "13D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.572,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (5 pk in the parts list: 7C, 7D, 13C, 13D, 9B)",
      "found": {
        "x": 1267,
        "y": 1178,
        "width": 30,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1272,
      "y": 823,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "13C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.556,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (5 pk in the parts list: 7C, 7D, 13C, 13D, 9B)",
      "found": {
        "x": 1269,
        "y": 826,
        "width": 26,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 475,
      "y": 587,
      "width": 89,
      "height": 174,
      "kind": "chip",
      "code": "8E",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of a 7474 (3 pk in the parts list: 8E, 4E, 6E); no type written at the box; pins 10, 12, 11, 9, 13"
    },
    {
      "source": 1,
      "x": 475,
      "y": 848,
      "width": 89,
      "height": 175,
      "kind": "chip",
      "code": "8E",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of a 7474 (3 pk in the parts list: 8E, 4E, 6E); no type written at the box; pins 4, 2, 3, 5, 1"
    },
    {
      "source": 1,
      "x": 472,
      "y": 1375,
      "width": 89,
      "height": 178,
      "kind": "chip",
      "code": "6E",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of a 7474 (3 pk in the parts list: 8E, 4E, 6E); no type written at the box; pins 10, 12, 11, 9, 13"
    },
    {
      "source": 1,
      "x": 472,
      "y": 1640,
      "width": 89,
      "height": 179,
      "kind": "chip",
      "code": "4E",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of a 7474 (3 pk in the parts list: 8E, 4E, 6E); no type written at the box; pins 10, 12, 11, 9, 13"
    },
    {
      "source": 1,
      "x": 472,
      "y": 1908,
      "width": 89,
      "height": 178,
      "kind": "chip",
      "code": "6E",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of a 7474 (3 pk in the parts list: 8E, 4E, 6E); no type written at the box; pins 4, 2, 3, 5, 1"
    },
    {
      "source": 1,
      "x": 328,
      "y": 522,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "code": "10E",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: or; 2-input OR: 7432 (2 pk in the parts list: 10E, 12E); drawn very faint, pins 12, 13 to 11"
    }
  ]
}
