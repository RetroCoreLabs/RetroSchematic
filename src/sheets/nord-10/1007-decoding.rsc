{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 11,
    "modified": "2027-01-02T01:16:36Z"
  },
  "sheet": {
    "id": "2A07",
    "title": "DECODING",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 10
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Types of the gate symbols: none is printed at a symbol. The page's parts list prints 1 pk 7425, 3 pk 7400, 1 7404, 2 7410, 3 7432, 2 74H51, 1 74H55, 2 74S64, 1 7474, 1 74151, 1 74154, 2 74157, 4 74175, 24 pk in all. Each symbol shape is drawn at exactly as many positions as one list line has packs, and the pin numbers printed at the symbols fit that type's catalogue pins: 2-input plain box at 8C, 4C, 18A (pins 1,2>3 4,5>6 9,10>8 12,13>11) = 7400; 3-input plain box at 6C, 4A (1,2,13>12 3,4,5>6 9,10,11>8) = 7410; box with a diagonal at 6A (1>2 3>4 5>6 9>8 11>10 13>12) = 7404; crossed box with a triangle box at 8A, 10A, 12A (pins as 7432) = 7432; crossed box with four inputs and a fifth pin at the bottom at 1D (1,2,4,5 and 3 > 6; 13,12,10,9 and 11 > 8) = 7425; two-part box with crossed box at 10B, 6B (2,3,4,5>6 and 1,13,9,10>8) = 74H51; four-part box with crossed box at 18B, 19D (1,13,12,11 / 10,9 / 6,5,4 / 2,3 > 8) = 74S64; two-part box of four and four at 2B (1,2,3,4 / 10,11,12,13 > 8) = 74H55. The list's line for the 74S64 is written 74S64 with an S that looks like a 5.\nsheet 1: 14-15A: the drawing writes 14/15 A in the box.\nsheet 1: P: the names printed at the circles are the card's own (ROM19 ... MIR31, S0 ... S3, WD ... WSSTS), not the I/O bus names of catalog/connectors/nord10-io-card-backplane.json, and no supply pin is drawn at a circle. No connector line is written.\nsheet 1: C1: the name C1 is printed at the capacitor. Two values are printed beside it: N10 : 220pF and N10/5 : 22pF (the last sign of N10/5 may be an S). The value depends on the machine, so the type is written C with no value. Pin 1 = the end on the line to 1D pins 9 and 10, pin 2 = the end on the ground symbol.\nsheet 1: R-1D-1: 180 ohm, no name printed; pin 1 = the TC2 end, pin 2 = the end at C1 and 1D. R-16C-1: 1k, no name printed, drawn below 16C at circle 62; pin 1 = the upper end, pin 2 = the end on the line of circle 62.\nsheet 1: 1D: each gate has a fifth pin drawn at the bottom of the symbol (11 on the upper gate, 3 on the lower); both go to the text 1. They are in the net 1 and not in the gate lines.\nsheet 1: 19D: only pins 1, 10, 9, 6, 5, 4, 3, 2 and 8 are drawn; pins 11, 12, 13 are not on the drawing.\nsheet 1: 12C: only pins 1, 13, 15 and 9 are drawn; the other three flip-flops of the chip are not on the drawing.\nsheet 1: Circles 93 and 86 have no name printed at them: 93 hangs on the line of 14B pin 14 (MIR31 with digit 0), 86 on the line of 14B pin 15 (MIR31 with digit 1). The wire down from pin 14 crosses the pin 15 line with no dot.\nsheet 1: The open diamonds on the page (at MCL, MIRKL, the MIR outputs, TC1, TC2, AT3, WREN, DTC1, WSTS, ACTLOOP, CPSEL, T5, DDBL, CPDEST, STSDEST, SHDEST, 1) are name flags on a wire; no part is written for them.\nsheet 1: Lines drawn touching a circle they pass: the line to circle 28 runs along the top of circle 33, 30 along 29, 32 along 31, 22 along 27, 88 along 90; the MIR30 line to 10A pin 12 runs along the bottom of circle 50; 14-15A pin 10's line along the top of circle 6; pin 14's line along the top of circle 18; the corner of pin 16's line touches the bottom of circle 18. Each circle has its own line entering at its side with its own name, so the touching lines are read as passing, not joined. This is a reading of the drawing style, not of a printed mark.\nsheet 1: 16B: pins 14, 13 and 12 (the fourth section) are not on the drawing. Pin 15 of 4B and of 16B goes to a ground symbol.\nsheet 1: 18B: the text GND goes to pin 9 with a dot and a bracket up to pin 10, and to pin 3 with a bracket up to pin 2.\nsheet 1: The line of 6A pin 8 crosses the WREN wire (down from 6C pin 2 to pin 10) with no dot and has its dot further right, where the wire to 6C pin 11 leaves. The wires down from 6C pin 12, 6C pin 8, 4C pin 3 and 4C pin 6 cross each other's lines with no dot; each has one dot, on its own line.\nsheet 1: R-16C-1 pin 1 ends at a short bar with no text; the page prints no supply name anywhere. It is left open.\nsheet 1: 16C data pins, read from the dots: SIR9 goes to pin 3 (dot) and down a wire to pin 14 (dot) and pin 12 (corner); GND goes to pin 13 (dot) and up a wire to pin 15 (dot) and pin 4 (corner); CPDEST goes to pin 1 (dot) and round a corner to pin 2. The two wires cross the other pin lines with no dot. Pin 5 is not on the drawing.\nsheet 1: 14C: two halves drawn as two boxes, both marked 14C and 7474. Pin 8 is not on the drawing. The wire from pin 6 down to the 16C pin 7 line crosses the line 1 (pin 1 to pin 13) with no dot. The wire from circle 42 down to pin 5 crosses the T5 line with no dot.\nsheet 1: The net 1 is printed as the digit 1 with level digit 1 at circle 62, at 14C pin 1 and at 1D pin 3; at 1D pin 11 it is printed as a 1 with no level digit. All four are written as the net 1.\nsheet 1: 14-15A: pin 1 (output 0) is not on the drawing. Circle 4 has no name of its own; it hangs on the WREN line after 6A pin 2.\nsheet 1: The AT3 wire runs down past all ten OR gates with a dot at each gate's AT3 input; it crosses the ten 74154 output lines with no dot.\nsheet 1: 2B: MIR31 (digit 0) goes to pin 3 and down a wire to pin 10. MIR30 goes to pin 11 with a dot and up the side of the small box to pin 4; that side crosses the pin 10 line with no dot.\nsheet 1: 1D upper gate: DTC1 goes to pin 12 with a dot and a bracket up to pin 13; the line from the 180 ohm resistor and C1 goes to pin 9 with a dot and a bracket up to pin 10.\nsheet 1: 19D: the line of 4A pin 8 goes to pin 4 with a dot; from the dot a wire goes up to pin 9 and down to pin 3. It crosses the MIR19 (pin 6) and WREN (pin 5) lines with no dot.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nOPEN, pins not settled from the drawing (left out of every net): R-16C-1.1"
  },
  "parts": [
    {
      "ref": "14-15A",
      "type": "74154",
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
      "ref": "8B",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "74151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19D",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "74H55",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "7432",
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
      "ref": "12A",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1D",
      "type": "7425",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "7400",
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
      "ref": "4A",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "74H51",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "74H51",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16C-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-1D-1",
      "type": "R",
      "confidence": "read",
      "value": "180OHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "10B/8",
      "part": "10B",
      "kind": "and-or-invert",
      "inputs": [
        1,
        13,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10B/6",
      "part": "10B",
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
      "id": "6B/8",
      "part": "6B",
      "kind": "and-or-invert",
      "inputs": [
        1,
        13,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6B/6",
      "part": "6B",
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
      "id": "18B/8",
      "part": "18B",
      "kind": "and-or-invert",
      "inputs": [
        1,
        13,
        12,
        11,
        10,
        9,
        6,
        5,
        4,
        2,
        3
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "19D/8",
      "part": "19D",
      "kind": "and-or-invert",
      "inputs": [
        1,
        10,
        9,
        6,
        5,
        4,
        3,
        2
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2B/8",
      "part": "2B",
      "kind": "and-or-invert",
      "inputs": [
        1,
        2,
        3,
        4,
        10,
        11,
        12,
        13
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "1D/8",
      "part": "1D",
      "kind": "nor",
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
      "id": "1D/6",
      "part": "1D",
      "kind": "nor",
      "inputs": [
        1,
        2,
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8C/6",
      "part": "8C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8C/8",
      "part": "8C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8C/11",
      "part": "8C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "8C/3",
      "part": "8C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "4C/3",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "4C/6",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4C/8",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4C/11",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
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
      "id": "18A/6",
      "part": "18A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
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
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6C/12",
      "part": "6C",
      "kind": "nand",
      "inputs": [
        1,
        2,
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "6C/8",
      "part": "6C",
      "kind": "nand",
      "inputs": [
        11,
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6C/6",
      "part": "6C",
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
      "id": "4A/8",
      "part": "4A",
      "kind": "nand",
      "inputs": [
        9,
        10,
        11
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4A/6",
      "part": "4A",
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
      "id": "4A/12",
      "part": "4A",
      "kind": "nand",
      "inputs": [
        1,
        2,
        13
      ],
      "output": 12,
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
      "id": "8A/11",
      "part": "8A",
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "8A/8",
      "part": "8A",
      "kind": "or",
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
      "kind": "or",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "8A/6",
      "part": "8A",
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10A/3",
      "part": "10A",
      "kind": "or",
      "inputs": [
        2,
        1
      ],
      "output": 3,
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
      "id": "12A/6",
      "part": "12A",
      "kind": "or",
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
      "kind": "or",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "12A/11",
      "part": "12A",
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "12A/8",
      "part": "12A",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "MCL",
      "active": "low",
      "printed": "MCL~",
      "pins": [
        {
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "12C.1",
          "confidence": "read"
        },
        {
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRKL",
      "active": "high",
      "pins": [
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "12C.9",
          "confidence": "read"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        },
        {
          "at": "12B.9",
          "confidence": "read"
        },
        {
          "at": "14B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM19",
      "active": "high",
      "pins": [
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "12C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM20",
      "active": "high",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "8B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM21",
      "active": "high",
      "pins": [
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM22",
      "active": "high",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "8B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM23",
      "active": "high",
      "pins": [
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM24",
      "active": "high",
      "pins": [
        {
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM25",
      "active": "high",
      "pins": [
        {
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM26",
      "active": "high",
      "pins": [
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM27",
      "active": "high",
      "pins": [
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM28",
      "active": "high",
      "pins": [
        {
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "14B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM29",
      "active": "high",
      "pins": [
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "14B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM30",
      "active": "high",
      "pins": [
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "14B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM31",
      "active": "high",
      "pins": [
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "14B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR19",
      "active": "high",
      "pins": [
        {
          "at": "12C.15",
          "confidence": "read"
        },
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "19D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR20",
      "active": "low",
      "printed": "MIR20~",
      "pins": [
        {
          "at": "8B.3",
          "confidence": "read"
        },
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "2B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR20",
      "active": "high",
      "pins": [
        {
          "at": "8B.2",
          "confidence": "read"
        },
        {
          "at": "6B.2",
          "confidence": "read"
        },
        {
          "at": "18A.5",
          "confidence": "read"
        },
        {
          "at": "2B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR21",
      "active": "low",
      "printed": "MIR21~",
      "pins": [
        {
          "at": "8B.6",
          "confidence": "read"
        },
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "4B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR21",
      "active": "high",
      "pins": [
        {
          "at": "8B.7",
          "confidence": "read"
        },
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "18B.5",
          "confidence": "read"
        },
        {
          "at": "16C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR22",
      "active": "low",
      "printed": "MIR22~",
      "pins": [
        {
          "at": "8B.11",
          "confidence": "read"
        },
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "16B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR22",
      "active": "high",
      "pins": [
        {
          "at": "8B.10",
          "confidence": "read"
        },
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "10B.5",
          "confidence": "read"
        },
        {
          "at": "18B.12",
          "confidence": "read"
        },
        {
          "at": "4C.13",
          "confidence": "read"
        },
        {
          "at": "16C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR23",
      "active": "low",
      "printed": "MIR23~",
      "pins": [
        {
          "at": "8B.14",
          "confidence": "read"
        },
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "16B.10",
          "confidence": "read"
        },
        {
          "at": "18B.13",
          "confidence": "read"
        },
        {
          "at": "4C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR23",
      "active": "high",
      "pins": [
        {
          "at": "8B.15",
          "confidence": "read"
        },
        {
          "at": "P.31",
          "confidence": "read"
        },
        {
          "at": "6B.5",
          "confidence": "read"
        },
        {
          "at": "16C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR24",
      "active": "low",
      "printed": "MIR24~",
      "pins": [
        {
          "at": "12B.3",
          "confidence": "read"
        },
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "10B.3",
          "confidence": "read"
        },
        {
          "at": "6B.3",
          "confidence": "read"
        },
        {
          "at": "6C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR24",
      "active": "high",
      "pins": [
        {
          "at": "12B.2",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "10B.4",
          "confidence": "read"
        },
        {
          "at": "6B.4",
          "confidence": "read"
        },
        {
          "at": "16B.3",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR25",
      "active": "low",
      "printed": "MIR25~",
      "pins": [
        {
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "4B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR25",
      "active": "high",
      "pins": [
        {
          "at": "12B.7",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR26",
      "active": "low",
      "printed": "MIR26~",
      "pins": [
        {
          "at": "12B.11",
          "confidence": "read"
        },
        {
          "at": "4B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR26",
      "active": "high",
      "pins": [
        {
          "at": "12B.10",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR27",
      "active": "low",
      "printed": "MIR27~",
      "pins": [
        {
          "at": "12B.14",
          "confidence": "read"
        },
        {
          "at": "16B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR27",
      "active": "high",
      "pins": [
        {
          "at": "12B.15",
          "confidence": "read"
        },
        {
          "at": "10B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR28",
      "active": "low",
      "printed": "MIR28~",
      "pins": [
        {
          "at": "14B.3",
          "confidence": "read"
        },
        {
          "at": "16B.11",
          "confidence": "read"
        },
        {
          "at": "1D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR28",
      "active": "high",
      "pins": [
        {
          "at": "14B.2",
          "confidence": "read"
        },
        {
          "at": "6B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR29",
      "active": "low",
      "printed": "MIR29~",
      "pins": [
        {
          "at": "14B.6",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "10B.13",
          "confidence": "read"
        },
        {
          "at": "6B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR29",
      "active": "high",
      "pins": [
        {
          "at": "14B.7",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "10B.9",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "16B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR30",
      "active": "low",
      "printed": "MIR30~",
      "pins": [
        {
          "at": "14B.11",
          "confidence": "read"
        },
        {
          "at": "18A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR30",
      "active": "high",
      "pins": [
        {
          "at": "14B.10",
          "confidence": "read"
        },
        {
          "at": "10A.12",
          "confidence": "read"
        },
        {
          "at": "2B.4",
          "confidence": "read"
        },
        {
          "at": "2B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR31",
      "active": "low",
      "printed": "MIR31~",
      "pins": [
        {
          "at": "14B.14",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "18B.11",
          "confidence": "read"
        },
        {
          "at": "18B.6",
          "confidence": "read"
        },
        {
          "at": "6C.4",
          "confidence": "read"
        },
        {
          "at": "2B.3",
          "confidence": "read"
        },
        {
          "at": "2B.10",
          "confidence": "read"
        },
        {
          "at": "1D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR31",
      "active": "high",
      "pins": [
        {
          "at": "14B.15",
          "confidence": "read"
        },
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "18A.1",
          "confidence": "read"
        },
        {
          "at": "18A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BMIR31",
      "active": "low",
      "printed": "BMIR31~",
      "pins": [
        {
          "at": "18A.3",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALT",
      "active": "high",
      "pins": [
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_8",
      "active": "none",
      "pins": [
        {
          "at": "10B.8",
          "confidence": "read"
        },
        {
          "at": "4B.11",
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
          "at": "4B.10",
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
          "at": "4B.14",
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
          "at": "4B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S0",
      "active": "low",
      "printed": "S0~",
      "pins": [
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "P.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S1",
      "active": "low",
      "printed": "S1~",
      "pins": [
        {
          "at": "4B.7",
          "confidence": "read"
        },
        {
          "at": "P.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S2",
      "active": "low",
      "printed": "S2~",
      "pins": [
        {
          "at": "4B.9",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S3",
      "active": "low",
      "printed": "S3~",
      "pins": [
        {
          "at": "4B.12",
          "confidence": "read"
        },
        {
          "at": "P.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "4B.15",
          "confidence": "read"
        },
        {
          "at": "16B.15",
          "confidence": "read"
        },
        {
          "at": "18B.10",
          "confidence": "read"
        },
        {
          "at": "18B.9",
          "confidence": "read"
        },
        {
          "at": "18B.2",
          "confidence": "read"
        },
        {
          "at": "18B.3",
          "confidence": "read"
        },
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "16C.15",
          "confidence": "read"
        },
        {
          "at": "16C.13",
          "confidence": "read"
        },
        {
          "at": "C1.2",
          "confidence": "read"
        },
        {
          "at": "19D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ARM",
      "active": "high",
      "pins": [
        {
          "at": "16B.4",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CRSEL0",
      "active": "low",
      "printed": "CRSEL0~",
      "pins": [
        {
          "at": "16B.7",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CRSEL1",
      "active": "low",
      "printed": "CRSEL1~",
      "pins": [
        {
          "at": "16B.9",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPDEST",
      "active": "low",
      "printed": "CPDEST~",
      "pins": [
        {
          "at": "18B.1",
          "confidence": "read"
        },
        {
          "at": "6A.11",
          "confidence": "read"
        },
        {
          "at": "14-15A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPSEL",
      "active": "low",
      "printed": "CPSEL~",
      "pins": [
        {
          "at": "18B.4",
          "confidence": "read"
        },
        {
          "at": "4C.11",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RLD",
      "active": "low",
      "printed": "RLD~",
      "pins": [
        {
          "at": "18B.8",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SHDEST",
      "active": "low",
      "printed": "SHDEST~",
      "pins": [
        {
          "at": "6A.9",
          "confidence": "read"
        },
        {
          "at": "14-15A.10",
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
          "at": "6C.13",
          "confidence": "read"
        },
        {
          "at": "6C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WREN",
      "active": "high",
      "pins": [
        {
          "at": "6C.2",
          "confidence": "read"
        },
        {
          "at": "6C.10",
          "confidence": "read"
        },
        {
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "19D.5",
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
          "at": "8C.4",
          "confidence": "read"
        },
        {
          "at": "8C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_8",
      "active": "none",
      "pins": [
        {
          "at": "6C.8",
          "confidence": "read"
        },
        {
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "4C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR15",
      "active": "high",
      "pins": [
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "4C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR15",
      "active": "low",
      "printed": "MIR15~",
      "pins": [
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "4C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ACTLOOP",
      "active": "high",
      "pins": [
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "4C.2",
          "confidence": "read"
        },
        {
          "at": "4C.4",
          "confidence": "read"
        },
        {
          "at": "19D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_3",
      "active": "none",
      "pins": [
        {
          "at": "4C.3",
          "confidence": "read"
        },
        {
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "8C.9",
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
          "at": "4C.9",
          "confidence": "read"
        },
        {
          "at": "8C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSHS1",
      "active": "high",
      "pins": [
        {
          "at": "8C.6",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ASHS0",
      "active": "high",
      "pins": [
        {
          "at": "8C.8",
          "confidence": "read"
        },
        {
          "at": "P.25",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSHS0",
      "active": "high",
      "pins": [
        {
          "at": "8C.11",
          "confidence": "read"
        },
        {
          "at": "P.21",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ASHS1",
      "active": "high",
      "pins": [
        {
          "at": "4C.8",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TC2",
      "active": "low",
      "printed": "TC2~",
      "pins": [
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "4A.5",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        },
        {
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "4A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TC2",
      "active": "high",
      "pins": [
        {
          "at": "4A.12",
          "confidence": "read"
        },
        {
          "at": "6A.13",
          "confidence": "read"
        },
        {
          "at": "R-1D-1.1",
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
          "at": "8C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPDEST",
      "active": "high",
      "pins": [
        {
          "at": "6A.10",
          "confidence": "read"
        },
        {
          "at": "8C.2",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "16C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPLD",
      "active": "low",
      "printed": "CPLD~",
      "pins": [
        {
          "at": "8C.3",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SIR9",
      "active": "high",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "16C.3",
          "confidence": "read"
        },
        {
          "at": "16C.14",
          "confidence": "read"
        },
        {
          "at": "16C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_6",
      "active": "none",
      "pins": [
        {
          "at": "16C.6",
          "confidence": "read"
        },
        {
          "at": "14C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14C_6",
      "active": "none",
      "pins": [
        {
          "at": "14C.6",
          "confidence": "read"
        },
        {
          "at": "16C.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T1",
      "active": "low",
      "printed": "T1~",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "14C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T5",
      "active": "low",
      "printed": "T5~",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "14C.4",
          "confidence": "read"
        },
        {
          "at": "14C.10",
          "confidence": "read"
        },
        {
          "at": "1D.4",
          "confidence": "read"
        },
        {
          "at": "1D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DBL",
      "active": "low",
      "printed": "DBL~",
      "pins": [
        {
          "at": "14C.5",
          "confidence": "read"
        },
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "14C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "AT3",
      "active": "low",
      "printed": "AT3~",
      "pins": [
        {
          "at": "14C.11",
          "confidence": "read"
        },
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        },
        {
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "8A.12",
          "confidence": "read"
        },
        {
          "at": "10A.4",
          "confidence": "read"
        },
        {
          "at": "8A.10",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        },
        {
          "at": "10A.10",
          "confidence": "read"
        },
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "8A.4",
          "confidence": "read"
        },
        {
          "at": "12A.12",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "4A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DDBL",
      "active": "low",
      "printed": "DDBL~",
      "pins": [
        {
          "at": "14C.9",
          "confidence": "read"
        },
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "6C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "R-16C-1.2",
          "confidence": "read"
        },
        {
          "at": "14C.1",
          "confidence": "read"
        },
        {
          "at": "14C.13",
          "confidence": "read"
        },
        {
          "at": "1D.11",
          "confidence": "read"
        },
        {
          "at": "1D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SI",
      "active": "high",
      "pins": [
        {
          "at": "18A.6",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRUE",
      "active": "high",
      "pins": [
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "12A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BMSRC",
      "active": "high",
      "pins": [
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_11",
      "active": "none",
      "pins": [
        {
          "at": "10A.11",
          "confidence": "read"
        },
        {
          "at": "12A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_8",
      "active": "none",
      "pins": [
        {
          "at": "12A.8",
          "confidence": "read"
        },
        {
          "at": "6C.3",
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
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "14-15A.19",
          "confidence": "read"
        },
        {
          "at": "14-15A.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR8",
      "active": "high",
      "pins": [
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "14-15A.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR9",
      "active": "high",
      "pins": [
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "14-15A.22",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR10",
      "active": "high",
      "pins": [
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "14-15A.21",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR11",
      "active": "high",
      "pins": [
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "14-15A.20",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14-15A_2",
      "active": "none",
      "pins": [
        {
          "at": "14-15A.2",
          "confidence": "read"
        },
        {
          "at": "10A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14-15A_4",
      "active": "none",
      "pins": [
        {
          "at": "14-15A.4",
          "confidence": "read"
        },
        {
          "at": "12A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14-15A_5",
      "active": "none",
      "pins": [
        {
          "at": "14-15A.5",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14-15A_6",
      "active": "none",
      "pins": [
        {
          "at": "14-15A.6",
          "confidence": "read"
        },
        {
          "at": "10A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14-15A_7",
      "active": "none",
      "pins": [
        {
          "at": "14-15A.7",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14-15A_8",
      "active": "none",
      "pins": [
        {
          "at": "14-15A.8",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STSDEST",
      "active": "low",
      "printed": "STSDEST~",
      "pins": [
        {
          "at": "14-15A.9",
          "confidence": "read"
        },
        {
          "at": "18A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IODEST",
      "active": "low",
      "printed": "IODEST~",
      "pins": [
        {
          "at": "14-15A.11",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14-15A_13",
      "active": "none",
      "pins": [
        {
          "at": "14-15A.13",
          "confidence": "read"
        },
        {
          "at": "10A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14-15A_14",
      "active": "none",
      "pins": [
        {
          "at": "14-15A.14",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEST15",
      "active": "low",
      "printed": "DEST15~",
      "pins": [
        {
          "at": "14-15A.15",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14-15A_16",
      "active": "none",
      "pins": [
        {
          "at": "14-15A.16",
          "confidence": "read"
        },
        {
          "at": "8A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14-15A_17",
      "active": "none",
      "pins": [
        {
          "at": "14-15A.17",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TC1",
      "active": "high",
      "pins": [
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "6A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TC0",
      "active": "low",
      "printed": "TC0~",
      "pins": [
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "4A.4",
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
          "at": "10A.3",
          "confidence": "read"
        },
        {
          "at": "P.47",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WB",
      "active": "low",
      "printed": "WB~",
      "pins": [
        {
          "at": "12A.6",
          "confidence": "read"
        },
        {
          "at": "P.56",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL",
      "active": "low",
      "printed": "WL~",
      "pins": [
        {
          "at": "8A.11",
          "confidence": "read"
        },
        {
          "at": "P.39",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WA",
      "active": "low",
      "printed": "WA~",
      "pins": [
        {
          "at": "10A.6",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WT",
      "active": "low",
      "printed": "WT~",
      "pins": [
        {
          "at": "8A.8",
          "confidence": "read"
        },
        {
          "at": "P.38",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WX",
      "active": "low",
      "printed": "WX~",
      "pins": [
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "P.57",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WSHC",
      "active": "low",
      "printed": "WSHC~",
      "pins": [
        {
          "at": "10A.8",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WSCR",
      "active": "low",
      "printed": "WSCR~",
      "pins": [
        {
          "at": "8A.3",
          "confidence": "read"
        },
        {
          "at": "P.35",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WSP",
      "active": "low",
      "printed": "WSP~",
      "pins": [
        {
          "at": "8A.6",
          "confidence": "read"
        },
        {
          "at": "P.43",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WSSTS",
      "active": "low",
      "printed": "WSSTS~",
      "pins": [
        {
          "at": "12A.11",
          "confidence": "read"
        },
        {
          "at": "P.63",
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
          "at": "6A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DTC1",
      "active": "high",
      "pins": [
        {
          "at": "6A.6",
          "confidence": "read"
        },
        {
          "at": "2B.13",
          "confidence": "read"
        },
        {
          "at": "1D.13",
          "confidence": "read"
        },
        {
          "at": "1D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1D_9",
      "active": "none",
      "pins": [
        {
          "at": "R-1D-1.2",
          "confidence": "read"
        },
        {
          "at": "C1.1",
          "confidence": "read"
        },
        {
          "at": "1D.10",
          "confidence": "read"
        },
        {
          "at": "1D.9",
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
          "at": "2B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LSEL",
      "active": "low",
      "printed": "LSEL~",
      "pins": [
        {
          "at": "2B.8",
          "confidence": "read"
        },
        {
          "at": "P.54",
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
          "at": "19D.9",
          "confidence": "read"
        },
        {
          "at": "19D.4",
          "confidence": "read"
        },
        {
          "at": "19D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WSTS",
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
          "at": "18A.10",
          "confidence": "read"
        },
        {
          "at": "19D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SKL",
      "active": "low",
      "printed": "SKL~",
      "pins": [
        {
          "at": "19D.8",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRRSTS",
      "active": "low",
      "printed": "TRRSTS~",
      "pins": [
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "18A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WSTS",
      "active": "low",
      "printed": "WSTS~",
      "pins": [
        {
          "at": "18A.8",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PJMP",
      "active": "high",
      "pins": [
        {
          "at": "1D.6",
          "confidence": "read"
        },
        {
          "at": "P.78",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1007",
    "partNumber": "322006",
    "title": "Decoding",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Instruction decoding.",
    "printVersion": "V",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "III",
        "eco": "8"
      },
      {
        "print": "V",
        "eco": "0"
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
        "name": "DM74154",
        "description": "4-Line to 16-Line Demultiplexer",
        "url": "http://sintran.com/library/libother/extern/DM74154.pdf"
      },
      {
        "name": "SN74154",
        "description": "4-Line to 16-Line Demultiplexer",
        "url": "http://sintran.com/library/libother/extern/SN74154.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1007-decoding-files/sources/2A07-p10.png",
      "title": "2A07 DECODING (book page 10)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 10,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "DECODING",
      "source": 1,
      "sheetNumber": "2A07"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2497,
      "y": 1268,
      "width": 87,
      "height": 510,
      "kind": "chip",
      "ref": "14-15A",
      "by": "tool",
      "score": 0.323
    },
    {
      "source": 1,
      "x": 467,
      "y": 1680,
      "width": 89,
      "height": 358,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0.961
    },
    {
      "source": 1,
      "x": 468,
      "y": 730,
      "width": 89,
      "height": 353,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0.968
    },
    {
      "source": 1,
      "x": 2035,
      "y": 230,
      "width": 88,
      "height": 355,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0.901
    },
    {
      "source": 1,
      "x": 467,
      "y": 1202,
      "width": 89,
      "height": 358,
      "kind": "chip",
      "ref": "12B",
      "by": "tool",
      "score": 0.963
    },
    {
      "source": 1,
      "x": 1505,
      "y": 230,
      "width": 88,
      "height": 355,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.882
    },
    {
      "source": 1,
      "x": 470,
      "y": 257,
      "width": 89,
      "height": 355,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0.702
    },
    {
      "source": 1,
      "x": 1270,
      "y": 1795,
      "width": 118,
      "height": 267,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.557
    },
    {
      "source": 1,
      "x": 1598,
      "y": 1915,
      "width": 88,
      "height": 180,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0.412
    },
    {
      "source": 1,
      "x": 1860,
      "y": 1915,
      "width": 88,
      "height": 180,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0.403
    },
    {
      "source": 1,
      "x": 2432,
      "y": 485,
      "width": 60,
      "height": 325,
      "kind": "gate",
      "ref": "19D",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.756
    },
    {
      "source": 1,
      "x": 1180,
      "y": 990,
      "width": 60,
      "height": 325,
      "kind": "gate",
      "ref": "18B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.783
    },
    {
      "source": 1,
      "x": 2915,
      "y": 345,
      "width": 57,
      "height": 233,
      "kind": "gate",
      "ref": "2B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.721
    },
    {
      "source": 1,
      "x": 2060,
      "y": 790,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "8C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.348
    },
    {
      "source": 1,
      "x": 1472,
      "y": 1467,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "ref": "8C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.521
    },
    {
      "source": 1,
      "x": 2057,
      "y": 1042,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "8C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.498
    },
    {
      "source": 1,
      "x": 2058,
      "y": 910,
      "width": 31,
      "height": 63,
      "kind": "gate",
      "ref": "8C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.522
    },
    {
      "source": 1,
      "x": 2067,
      "y": 1768,
      "width": 30,
      "height": 90,
      "kind": "gate",
      "ref": "6C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.398
    },
    {
      "source": 1,
      "x": 1823,
      "y": 760,
      "width": 29,
      "height": 90,
      "kind": "gate",
      "ref": "6C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.495
    },
    {
      "source": 1,
      "x": 1823,
      "y": 910,
      "width": 29,
      "height": 87,
      "kind": "gate",
      "ref": "6C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.314
    },
    {
      "source": 1,
      "x": 1823,
      "y": 1055,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "ref": "4C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.321
    },
    {
      "source": 1,
      "x": 2060,
      "y": 1160,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "ref": "4C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.416
    },
    {
      "source": 1,
      "x": 1823,
      "y": 1172,
      "width": 29,
      "height": 63,
      "kind": "gate",
      "ref": "4C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.303
    },
    {
      "source": 1,
      "x": 1912,
      "y": 1344,
      "width": 43,
      "height": 74,
      "kind": "gate",
      "ref": "4C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.645
    },
    {
      "source": 1,
      "x": 3028,
      "y": 1355,
      "width": 60,
      "height": 70,
      "kind": "gate",
      "ref": "8A",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.481
    },
    {
      "source": 1,
      "x": 3028,
      "y": 1181,
      "width": 61,
      "height": 67,
      "kind": "gate",
      "ref": "8A",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.46
    },
    {
      "source": 1,
      "x": 3027,
      "y": 1716,
      "width": 60,
      "height": 68,
      "kind": "gate",
      "ref": "8A",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.416
    },
    {
      "source": 1,
      "x": 3030,
      "y": 1626,
      "width": 57,
      "height": 65,
      "kind": "gate",
      "ref": "8A",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.386
    },
    {
      "source": 1,
      "x": 3027,
      "y": 1269,
      "width": 61,
      "height": 66,
      "kind": "gate",
      "ref": "10A",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.452
    },
    {
      "source": 1,
      "x": 3028,
      "y": 1535,
      "width": 59,
      "height": 64,
      "kind": "gate",
      "ref": "10A",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.356
    },
    {
      "source": 1,
      "x": 3030,
      "y": 1000,
      "width": 56,
      "height": 60,
      "kind": "gate",
      "ref": "10A",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.448
    },
    {
      "source": 1,
      "x": 1708,
      "y": 1645,
      "width": 59,
      "height": 58,
      "kind": "gate",
      "ref": "10A",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.402
    },
    {
      "source": 1,
      "x": 3027,
      "y": 1805,
      "width": 61,
      "height": 66,
      "kind": "gate",
      "ref": "12A",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.394
    },
    {
      "source": 1,
      "x": 1882,
      "y": 1556,
      "width": 64,
      "height": 61,
      "kind": "gate",
      "ref": "12A",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.366
    },
    {
      "source": 1,
      "x": 3027,
      "y": 1447,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "ref": "12A",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.355
    },
    {
      "source": 1,
      "x": 3030,
      "y": 1094,
      "width": 57,
      "height": 65,
      "kind": "gate",
      "ref": "12A",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.479
    },
    {
      "source": 1,
      "x": 2542,
      "y": 1045,
      "width": 32,
      "height": 117,
      "kind": "gate",
      "ref": "1D",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.454
    },
    {
      "source": 1,
      "x": 2680,
      "y": 128,
      "width": 30,
      "height": 114,
      "kind": "gate",
      "ref": "1D",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.498
    },
    {
      "source": 1,
      "x": 2767,
      "y": 705,
      "width": 29,
      "height": 60,
      "kind": "gate",
      "ref": "18A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.314
    },
    {
      "source": 1,
      "x": 640,
      "y": 2200,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "18A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.414
    },
    {
      "source": 1,
      "x": 2917,
      "y": 705,
      "width": 28,
      "height": 60,
      "kind": "gate",
      "ref": "18A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.333
    },
    {
      "source": 1,
      "x": 1000,
      "y": 2079,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "ref": "18A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.68
    },
    {
      "source": 1,
      "x": 2678,
      "y": 328,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "6A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.552
    },
    {
      "source": 1,
      "x": 1326,
      "y": 1553,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "6A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.53
    },
    {
      "source": 1,
      "x": 1590,
      "y": 803,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "6A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.555
    },
    {
      "source": 1,
      "x": 1327,
      "y": 1452,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "ref": "6A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.552
    },
    {
      "source": 1,
      "x": 2215,
      "y": 1783,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "ref": "6A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.562
    },
    {
      "source": 1,
      "x": 2679,
      "y": 536,
      "width": 32,
      "height": 59,
      "kind": "gate",
      "ref": "6A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.629
    },
    {
      "source": 1,
      "x": 2215,
      "y": 685,
      "width": 30,
      "height": 92,
      "kind": "gate",
      "ref": "4A",
      "gate": 1,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2880,
      "y": 885,
      "width": 30,
      "height": 92,
      "kind": "gate",
      "ref": "4A",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1180,
      "y": 1435,
      "width": 28,
      "height": 87,
      "kind": "gate",
      "ref": "4A",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1180,
      "y": 583,
      "width": 60,
      "height": 115,
      "kind": "gate",
      "ref": "6B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.326
    },
    {
      "source": 1,
      "x": 1180,
      "y": 760,
      "width": 60,
      "height": 115,
      "kind": "gate",
      "ref": "6B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.51
    },
    {
      "source": 1,
      "x": 1180,
      "y": 407,
      "width": 60,
      "height": 113,
      "kind": "gate",
      "ref": "10B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.549
    },
    {
      "source": 1,
      "x": 1180,
      "y": 230,
      "width": 60,
      "height": 115,
      "kind": "gate",
      "ref": "10B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.339
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 10,
        "sheetNumber": "2A07",
        "revision": "1007/V",
        "title": "DECODING",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006-1.jpg",
        "catalogueFile": "322006/322006-Component Side - PCB Version III old.jpg",
        "side": "component",
        "version": "III",
        "variant": "old",
        "caption": "Component side, PCB version III, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006-2.jpg",
        "catalogueFile": "322006/322006-Solder Side - PCB Version III old.jpg",
        "side": "solder",
        "version": "III",
        "variant": "old",
        "caption": "Solder side, PCB version III, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006-3.jpg",
        "catalogueFile": "322006/322006-Component Side - PCB Version V old.jpg",
        "side": "component",
        "version": "V",
        "variant": "old",
        "caption": "Component side, PCB version V, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006-4.jpg",
        "catalogueFile": "322006/322006-Solder Side - PCB Version V old.jpg",
        "side": "solder",
        "version": "V",
        "variant": "old",
        "caption": "Solder side, PCB version V, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006-5.jpg",
        "catalogueFile": "322006/322006-Component Side - PCB Version V new.jpg",
        "side": "component",
        "version": "V",
        "variant": "new",
        "caption": "Component side, PCB version V, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006-6.jpg",
        "catalogueFile": "322006/322006-Solder Side - PCB Version V new.jpg",
        "side": "solder",
        "version": "V",
        "variant": "new",
        "caption": "Solder side, PCB version V, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322006.html",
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
      "x": 2497,
      "y": 1268,
      "width": 87,
      "height": 510,
      "kind": "chip",
      "code": "14-15A",
      "type": "74154",
      "readBy": "a person, 2026-12-24",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "the drawing writes 14/15 A",
      "found": {
        "x": 2479,
        "y": 1203,
        "width": 103,
        "height": 607
      }
    },
    {
      "source": 1,
      "x": 467,
      "y": 1680,
      "width": 89,
      "height": 358,
      "kind": "chip",
      "code": "14B",
      "type": "74175",
      "score": 0.961,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 469,
        "y": 1539,
        "width": 90,
        "height": 646
      }
    },
    {
      "source": 1,
      "x": 468,
      "y": 730,
      "width": 89,
      "height": 353,
      "kind": "chip",
      "code": "8B",
      "type": "74175",
      "score": 0.968,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 467,
        "y": 649,
        "width": 93,
        "height": 530
      }
    },
    {
      "source": 1,
      "x": 2035,
      "y": 230,
      "width": 88,
      "height": 355,
      "kind": "chip",
      "code": "16B",
      "type": "74157",
      "score": 0.901,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2033,
        "y": 179,
        "width": 97,
        "height": 470
      }
    },
    {
      "source": 1,
      "x": 467,
      "y": 1202,
      "width": 89,
      "height": 358,
      "kind": "chip",
      "code": "12B",
      "type": "74175",
      "score": 0.963,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 472,
        "y": 1122,
        "width": 84,
        "height": 527
      }
    },
    {
      "source": 1,
      "x": 1505,
      "y": 230,
      "width": 88,
      "height": 355,
      "kind": "chip",
      "code": "4B",
      "type": "74157",
      "score": 0.882,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1502,
        "y": 185,
        "width": 96,
        "height": 458
      }
    },
    {
      "source": 1,
      "x": 470,
      "y": 257,
      "width": 89,
      "height": 355,
      "kind": "chip",
      "code": "12C",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.702,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 475,
        "y": 261,
        "width": 84,
        "height": 363
      }
    },
    {
      "source": 1,
      "x": 1270,
      "y": 1795,
      "width": 118,
      "height": 267,
      "kind": "chip",
      "code": "16C",
      "type": "74151",
      "score": 0.557,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1280,
        "y": 1785,
        "width": 107,
        "height": 282
      }
    },
    {
      "source": 1,
      "x": 1598,
      "y": 1915,
      "width": 88,
      "height": 180,
      "kind": "chip",
      "code": "14C",
      "type": "7474",
      "score": 0.412,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the 7474; pins 2, 3, 4, 1, 5, 6",
      "found": {
        "x": 1598,
        "y": 1902,
        "width": 89,
        "height": 232
      }
    },
    {
      "source": 1,
      "x": 1860,
      "y": 1915,
      "width": 88,
      "height": 180,
      "kind": "chip",
      "code": "14C",
      "type": "7474",
      "score": 0.403,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the 7474; pins 12, 11, 10, 13, 9",
      "found": {
        "x": 1860,
        "y": 1916,
        "width": 84,
        "height": 195
      }
    },
    {
      "source": 1,
      "x": 1180,
      "y": 583,
      "width": 60,
      "height": 115,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "6B",
      "readBy": "a person, 2026-12-24",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input AND pairs into a NOR: 74H51 (2 pk in the parts list: 10B, 6B); the chip catalogue has no 74H51 file, so the type is left empty",
      "found": {
        "x": 1175,
        "y": 534,
        "width": 69,
        "height": 209
      }
    },
    {
      "source": 1,
      "x": 2432,
      "y": 485,
      "width": 60,
      "height": 325,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "19D",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.756,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT: 74S64 (2 pk in the parts list: 18B, 19D)",
      "found": {
        "x": 2431,
        "y": 548,
        "width": 62,
        "height": 203
      }
    },
    {
      "source": 1,
      "x": 1180,
      "y": 990,
      "width": 60,
      "height": 325,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "18B",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.783,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT: 74S64 (2 pk in the parts list: 18B, 19D)",
      "found": {
        "x": 1180,
        "y": 1066,
        "width": 60,
        "height": 177
      }
    },
    {
      "source": 1,
      "x": 1180,
      "y": 407,
      "width": 60,
      "height": 113,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "10B",
      "readBy": "a person, 2026-12-24",
      "score": 0.549,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input AND pairs into a NOR: 74H51 (2 pk in the parts list: 10B, 6B); the chip catalogue has no 74H51 file, so the type is left empty",
      "found": {
        "x": 1175,
        "y": 396,
        "width": 53,
        "height": 139
      }
    },
    {
      "source": 1,
      "x": 1180,
      "y": 230,
      "width": 60,
      "height": 115,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "10B",
      "readBy": "a person, 2026-12-24",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input AND pairs into a NOR: 74H51 (2 pk in the parts list: 10B, 6B); the chip catalogue has no 74H51 file, so the type is left empty",
      "found": {
        "x": 1174,
        "y": 225,
        "width": 56,
        "height": 129
      }
    },
    {
      "source": 1,
      "x": 2915,
      "y": 345,
      "width": 57,
      "height": 233,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "2B",
      "type": "74H55",
      "readBy": "a person, 2026-12-24",
      "score": 0.721,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two 4-input ANDs into a NOR: 74H55 (1 pk in the parts list)",
      "found": {
        "x": 2911,
        "y": 404,
        "width": 54,
        "height": 125
      }
    },
    {
      "source": 1,
      "x": 2060,
      "y": 790,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.348,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (3 pk in the parts list: 18A, 4C, 8C)",
      "found": {
        "x": 2039,
        "y": 743,
        "width": 56,
        "height": 101
      }
    },
    {
      "source": 1,
      "x": 1180,
      "y": 760,
      "width": 60,
      "height": 115,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "6B",
      "readBy": "a person, 2026-12-24",
      "score": 0.51,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input AND pairs into a NOR: 74H51 (2 pk in the parts list: 10B, 6B); the chip catalogue has no 74H51 file, so the type is left empty",
      "found": {
        "x": 1174,
        "y": 766,
        "width": 48,
        "height": 112
      }
    },
    {
      "source": 1,
      "x": 2067,
      "y": 1768,
      "width": 30,
      "height": 90,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.398,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "3-input NAND: 7410 (2 pk in the parts list: 4A, 6C)",
      "found": {
        "x": 2060,
        "y": 1773,
        "width": 51,
        "height": 91
      }
    },
    {
      "source": 1,
      "x": 1823,
      "y": 1055,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (3 pk in the parts list: 18A, 4C, 8C)",
      "found": {
        "x": 1805,
        "y": 1017,
        "width": 53,
        "height": 82
      }
    },
    {
      "source": 1,
      "x": 3028,
      "y": 1355,
      "width": 60,
      "height": 70,
      "kind": "gate",
      "gate": "or",
      "code": "8A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.481,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input OR: 7432 (3 pk in the parts list: 8A, 10A, 12A)"
    },
    {
      "source": 1,
      "x": 1823,
      "y": 760,
      "width": 29,
      "height": 90,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.495,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "3-input NAND: 7410 (2 pk in the parts list: 4A, 6C)",
      "found": {
        "x": 1818,
        "y": 766,
        "width": 47,
        "height": 89
      }
    },
    {
      "source": 1,
      "x": 3028,
      "y": 1181,
      "width": 61,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "8A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.46,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input OR: 7432 (3 pk in the parts list: 8A, 10A, 12A)"
    },
    {
      "source": 1,
      "x": 3027,
      "y": 1716,
      "width": 60,
      "height": 68,
      "kind": "gate",
      "gate": "or",
      "code": "8A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.416,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input OR: 7432 (3 pk in the parts list: 8A, 10A, 12A)"
    },
    {
      "source": 1,
      "x": 3027,
      "y": 1269,
      "width": 61,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "10A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input OR: 7432 (3 pk in the parts list: 8A, 10A, 12A)"
    },
    {
      "source": 1,
      "x": 3027,
      "y": 1805,
      "width": 61,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "12A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.394,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input OR: 7432 (3 pk in the parts list: 8A, 10A, 12A)"
    },
    {
      "source": 1,
      "x": 1882,
      "y": 1556,
      "width": 64,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "12A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.366,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input OR: 7432 (3 pk in the parts list: 8A, 10A, 12A)"
    },
    {
      "source": 1,
      "x": 3027,
      "y": 1447,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "12A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.355,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input OR: 7432 (3 pk in the parts list: 8A, 10A, 12A)"
    },
    {
      "source": 1,
      "x": 3028,
      "y": 1535,
      "width": 59,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "10A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input OR: 7432 (3 pk in the parts list: 8A, 10A, 12A)"
    },
    {
      "source": 1,
      "x": 3030,
      "y": 1094,
      "width": 57,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "12A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.479,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input OR: 7432 (3 pk in the parts list: 8A, 10A, 12A)"
    },
    {
      "source": 1,
      "x": 3030,
      "y": 1626,
      "width": 57,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "8A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input OR: 7432 (3 pk in the parts list: 8A, 10A, 12A)"
    },
    {
      "source": 1,
      "x": 2542,
      "y": 1045,
      "width": 32,
      "height": 117,
      "kind": "gate",
      "gate": "nor",
      "code": "1D",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.454,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input NOR: 7425 (1 pk in the parts list)",
      "found": {
        "x": 2537,
        "y": 1058,
        "width": 40,
        "height": 89
      }
    },
    {
      "source": 1,
      "x": 2060,
      "y": 1160,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.416,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (3 pk in the parts list: 18A, 4C, 8C)",
      "found": {
        "x": 2031,
        "y": 1149,
        "width": 53,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 3030,
      "y": 1000,
      "width": 56,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "10A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.448,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input OR: 7432 (3 pk in the parts list: 8A, 10A, 12A)"
    },
    {
      "source": 1,
      "x": 1823,
      "y": 1172,
      "width": 29,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (3 pk in the parts list: 18A, 4C, 8C)",
      "found": {
        "x": 1797,
        "y": 1165,
        "width": 49,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1912,
      "y": 1344,
      "width": 43,
      "height": 74,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.645,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input NAND: 7400 (3 pk in the parts list: 18A, 4C, 8C)"
    },
    {
      "source": 1,
      "x": 2767,
      "y": 705,
      "width": 29,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.314,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (3 pk in the parts list: 18A, 4C, 8C)",
      "found": {
        "x": 2759,
        "y": 679,
        "width": 39,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 1708,
      "y": 1645,
      "width": 59,
      "height": 58,
      "kind": "gate",
      "gate": "or",
      "code": "10A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input OR: 7432 (3 pk in the parts list: 8A, 10A, 12A)",
      "found": {
        "x": 1712,
        "y": 1643,
        "width": 52,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2680,
      "y": 128,
      "width": 30,
      "height": 114,
      "kind": "gate",
      "gate": "nor",
      "code": "1D",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.498,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input NOR: 7425 (1 pk in the parts list)",
      "found": {
        "x": 2676,
        "y": 147,
        "width": 35,
        "height": 78
      }
    },
    {
      "source": 1,
      "x": 640,
      "y": 2200,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.414,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (3 pk in the parts list: 18A, 4C, 8C)",
      "found": {
        "x": 630,
        "y": 2174,
        "width": 41,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2917,
      "y": 705,
      "width": 28,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.333,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (3 pk in the parts list: 18A, 4C, 8C)",
      "found": {
        "x": 2904,
        "y": 683,
        "width": 46,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2678,
      "y": 328,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.552,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1326,
      "y": 1553,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.53,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1823,
      "y": 910,
      "width": 29,
      "height": 87,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.314,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "3-input NAND: 7410 (2 pk in the parts list: 4A, 6C)",
      "found": {
        "x": 1811,
        "y": 903,
        "width": 39,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1472,
      "y": 1467,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.521,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input NAND: 7400 (3 pk in the parts list: 18A, 4C, 8C)"
    },
    {
      "source": 1,
      "x": 2654,
      "y": 524,
      "width": 40,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.305,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the pin number 5 and the left edge of the 6A inverter in box 52"
    },
    {
      "source": 1,
      "x": 1590,
      "y": 803,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.555,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2057,
      "y": 1042,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.498,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input NAND: 7400 (3 pk in the parts list: 18A, 4C, 8C)"
    },
    {
      "source": 1,
      "x": 1327,
      "y": 1452,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.552,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1325,
        "y": 1454,
        "width": 41,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 2215,
      "y": 1783,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.562,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2058,
      "y": 910,
      "width": 31,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.522,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input NAND: 7400 (3 pk in the parts list: 18A, 4C, 8C)"
    },
    {
      "source": 1,
      "x": 2679,
      "y": 536,
      "width": 32,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.629,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 1000,
      "y": 2079,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.68,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input NAND: 7400 (3 pk in the parts list: 18A, 4C, 8C)"
    },
    {
      "source": 1,
      "x": 2215,
      "y": 685,
      "width": 30,
      "height": 92,
      "kind": "gate",
      "code": "4A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; 3-input NAND: 7410 (2 pk in the parts list: 4A, 6C)"
    },
    {
      "source": 1,
      "x": 2880,
      "y": 885,
      "width": 30,
      "height": 92,
      "kind": "gate",
      "code": "4A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; 3-input NAND: 7410 (2 pk in the parts list: 4A, 6C)"
    },
    {
      "source": 1,
      "x": 1180,
      "y": 1435,
      "width": 28,
      "height": 87,
      "kind": "gate",
      "code": "4A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; 3-input NAND: 7410 (2 pk in the parts list: 4A, 6C)"
    }
  ]
}
