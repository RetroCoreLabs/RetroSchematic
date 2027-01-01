{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 12,
    "modified": "2027-01-01T21:21:55Z"
  },
  "sheet": {
    "id": "2A04",
    "title": "MEMORY DATA",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 7
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Left column, 18 rows alike: circle - inverter - NAND - circle. Rows 0-15: the inverter output goes to the upper NAND input and, from a dot, to a flag with the name D0 ... D15 (level digit 1). Rows 16 and 17 start at the names M16 and M17 (level 0) with no circle and have no flag; their inverter outputs are named after the pins 8A_10 and 8A_12.\nsheet 1: MDE (level digit 1) comes in at the bottom of the column and runs up one vertical line with a dot at the lower input of every NAND; at the top it turns into pin 2 of the first 8B gate. It crosses the D lines with no dot: not joined. Some dots and line pieces of this column are faint in the print (rows 3, 5, 12, 13); the lines were followed in close-up.\nsheet 1: The circles on the left are 7, 11, 15, 19, 6, 10, 14, 18, 5, 9, 13, 17, 4, 8, 12, 16 for IB0 ... IB15, as printed.\nsheet 1: Each 8831: pins 2 and 14 are joined above the box and go to a ground symbol; pins 7 and 9 are joined and go to a ground symbol; pins 1 and 15 are joined below the box to the name MBE (level 0). The outputs end in flags IB0 ... IB15 (level 0).\nsheet 1: Resistor network on the MB lines, NOT written as parts: at 15A one resistor symbol stands on the MB0 line (a dot on the line), its upper end on a short bar with no text. Below it a chain of small hook marks runs across MB1, MB2 and MB3, and the same hook marks stand on every other MB line (MB4-MB15 at 15B, 18A, 18B and MB16, MB17 at 5D), each with a dot on the line. No value, no type, no position code and no pin numbers are printed at any of them. The parts list has 2 H-988-470 and 2 H-988-390, which may be these; the list does not say which is where. OPEN: what each MB line is tied to, through what value, and to which supply.\nsheet 1: 5C pin 6 goes to a dot; from it one line up to the flag M16 (level 0) and one down to 5C pin 9. 5C pin 3 goes to a dot; from it one line up to 5C pin 12 and one down to the flag M17 (level 0). PYE1 and PYE2 carry level digit 1.\nsheet 1: The exclusive-OR boxes (a box with a middle line and an equals mark) are written kind other: the format has no exclusive-OR kind.\nsheet 1: 2D: three gates drawn (pins 9,10>8; 1,2>3; 12,13>11); the fourth gate of the chip (4,5>6) is not on the page. The level mark after BMBE1 at circle 49 is a small ring, read as 0; BMBE2 at circle 47 has the digit 1.\nsheet 1: Left of the MDE gate a gate symbol is drawn with two input lines, no code, no pin numbers and its output on an empty circle. It is not written as a part.\nsheet 1: 5D: pin 3 goes to a dot and on to the flag IB16; from the dot a line down to pin 11. That line crosses the pin 5 line with no dot: not joined. Pin 5 goes to a dot and on to the flag IB17; from the dot a line down to pin 13. Pin 1 goes to the name MBE (level 0). Pin 15 goes alone to circle 43, where no name is printed.\nsheet 1: Circles 54+55, 74+75 and 94+95: each pair joined at a dot and taken to a ground symbol.\nsheet 1: Types not printed at the symbol, from the parts list and the symbol shape, each checked with the drawn pin numbers against the catalogue pinout: boxes with a triangle 2A, 5A, 8A = the 3 pk 7404 (all six inverters of each drawn); pointed gates with a second bar at the input side 8B, 8C, 12A, 12B, 12C = the 5 pk 7438 (18 gates drawn; 8C has only pins 13,12>11 and 9,10>8 on the page); boxes with an equals mark 2B, 2C, 5B, 5C = the 4 pk 74S86 (all four gates of each drawn); pointed gates without the second bar, code 2D = the 1 pk 7437.\nsheet 1: Parts list printed on the page: 3 pk 7404, 1 7437, 5 7438, 4 74S86, 5 DM 8831, 2 H-988-470, 2 H-988-390; 22 pk; 64 term. The chips in this reading are 18 of the 22; the four H-988 packs are not written as parts (see the resistor network note). The reading has 64 circled plug pins, the same number as the 64 term. of the list.\nsheet 1: Connector: the circles run from 4 to 95, the names at them are the card's own (IB, MD, MB, MDE, BMBE, PYE) and ground is drawn on 54, 55, 74, 75, 94, 95; that does not fit the I/O bus position file. So the plug is NORD10-CARD-EDGE with no connector line.\nsheet 1: No supply pins of the chips (+5V, and pin 8 of the 8831) are drawn on this page; none are written.\nsheet 1: Title block: MEMORY DATA 1004, 2A04, A/S NORSK DATA-ELEKTRONIKK; drawn 10.1.73; changes 17.1.73 (Ajourfort, pafort pakkepos. og term.nr.) and 29.6.73 (Term.nr. MD0-MD17 forandr.)."
  },
  "parts": [
    {
      "ref": "15A",
      "type": "8831",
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
      "ref": "15B",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "7438",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "7438",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "7438",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2D",
      "type": "7437",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "7438",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "7438",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "74S86",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "74S86",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "74S86",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "74S86",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "2A/12",
      "part": "2A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "8A/6",
      "part": "8A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5A/4",
      "part": "5A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "5A/12",
      "part": "5A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "2A/6",
      "part": "2A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8A/8",
      "part": "8A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5A/6",
      "part": "5A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5A/10",
      "part": "5A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "2A/4",
      "part": "2A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "2A/8",
      "part": "2A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8A/2",
      "part": "8A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "5A/8",
      "part": "5A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2A/2",
      "part": "2A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "2A/10",
      "part": "2A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "8A/4",
      "part": "8A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "5A/2",
      "part": "5A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "8A/10",
      "part": "8A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "8A/12",
      "part": "8A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "8B/3",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "8B/6",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8B/11",
      "part": "8B",
      "kind": "nand",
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
        13,
        12
      ],
      "output": 11,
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
      "id": "12C/6",
      "part": "12C",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12C/3",
      "part": "12C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "12B/6",
      "part": "12B",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12B/3",
      "part": "12B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "12A/6",
      "part": "12A",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12A/3",
      "part": "12A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "12A/11",
      "part": "12A",
      "kind": "nand",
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
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12B/11",
      "part": "12B",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "12B/8",
      "part": "12B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12C/8",
      "part": "12C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12C/11",
      "part": "12C",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "2B/11",
      "part": "2B",
      "kind": "other",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "2B/3",
      "part": "2B",
      "kind": "other",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "2B/6",
      "part": "2B",
      "kind": "other",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "2B/8",
      "part": "2B",
      "kind": "other",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2C/3",
      "part": "2C",
      "kind": "other",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "2C/6",
      "part": "2C",
      "kind": "other",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "2C/8",
      "part": "2C",
      "kind": "other",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2C/11",
      "part": "2C",
      "kind": "other",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "5B/8",
      "part": "5B",
      "kind": "other",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5B/11",
      "part": "5B",
      "kind": "other",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "5B/3",
      "part": "5B",
      "kind": "other",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "5B/6",
      "part": "5B",
      "kind": "other",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5C/6",
      "part": "5C",
      "kind": "other",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5C/8",
      "part": "5C",
      "kind": "other",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5C/11",
      "part": "5C",
      "kind": "other",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "5C/3",
      "part": "5C",
      "kind": "other",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "2D/8",
      "part": "2D",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2D/3",
      "part": "2D",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "2D/11",
      "part": "2D",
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
      "name": "IB0",
      "active": "low",
      "printed": "IB0~",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "2A.13",
          "confidence": "read"
        },
        {
          "at": "15A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D0",
      "active": "high",
      "pins": [
        {
          "at": "2A.12",
          "confidence": "read"
        },
        {
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "2B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD0",
      "active": "low",
      "printed": "MD0~",
      "pins": [
        {
          "at": "8B.3",
          "confidence": "read"
        },
        {
          "at": "P.56",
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
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "8A.5",
          "confidence": "read"
        },
        {
          "at": "15A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D1",
      "active": "high",
      "pins": [
        {
          "at": "8A.6",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        },
        {
          "at": "2B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD1",
      "active": "low",
      "printed": "MD1~",
      "pins": [
        {
          "at": "8B.6",
          "confidence": "read"
        },
        {
          "at": "P.57",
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
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "5A.3",
          "confidence": "read"
        },
        {
          "at": "15A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D2",
      "active": "high",
      "pins": [
        {
          "at": "5A.4",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        },
        {
          "at": "2B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD2",
      "active": "low",
      "printed": "MD2~",
      "pins": [
        {
          "at": "8B.11",
          "confidence": "read"
        },
        {
          "at": "P.58",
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
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "5A.13",
          "confidence": "read"
        },
        {
          "at": "15A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D3",
      "active": "high",
      "pins": [
        {
          "at": "5A.12",
          "confidence": "read"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        },
        {
          "at": "2B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD3",
      "active": "low",
      "printed": "MD3~",
      "pins": [
        {
          "at": "8B.8",
          "confidence": "read"
        },
        {
          "at": "P.59",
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
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "2A.5",
          "confidence": "read"
        },
        {
          "at": "15B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D4",
      "active": "high",
      "pins": [
        {
          "at": "2A.6",
          "confidence": "read"
        },
        {
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "2B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD4",
      "active": "low",
      "printed": "MD4~",
      "pins": [
        {
          "at": "8C.11",
          "confidence": "read"
        },
        {
          "at": "P.60",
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
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "15B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D5",
      "active": "high",
      "pins": [
        {
          "at": "8A.8",
          "confidence": "read"
        },
        {
          "at": "8C.9",
          "confidence": "read"
        },
        {
          "at": "2B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD5",
      "active": "low",
      "printed": "MD5~",
      "pins": [
        {
          "at": "8C.8",
          "confidence": "read"
        },
        {
          "at": "P.61",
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
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "5A.5",
          "confidence": "read"
        },
        {
          "at": "15B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D6",
      "active": "high",
      "pins": [
        {
          "at": "5A.6",
          "confidence": "read"
        },
        {
          "at": "12C.5",
          "confidence": "read"
        },
        {
          "at": "2B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD6",
      "active": "low",
      "printed": "MD6~",
      "pins": [
        {
          "at": "12C.6",
          "confidence": "read"
        },
        {
          "at": "P.62",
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
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "5A.11",
          "confidence": "read"
        },
        {
          "at": "15B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D7",
      "active": "high",
      "pins": [
        {
          "at": "5A.10",
          "confidence": "read"
        },
        {
          "at": "12C.1",
          "confidence": "read"
        },
        {
          "at": "2B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD7",
      "active": "low",
      "printed": "MD7~",
      "pins": [
        {
          "at": "12C.3",
          "confidence": "read"
        },
        {
          "at": "P.63",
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
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "2A.3",
          "confidence": "read"
        },
        {
          "at": "18A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D8",
      "active": "high",
      "pins": [
        {
          "at": "2A.4",
          "confidence": "read"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        },
        {
          "at": "5B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD8",
      "active": "low",
      "printed": "MD8~",
      "pins": [
        {
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "P.64",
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
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "2A.9",
          "confidence": "read"
        },
        {
          "at": "18A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D9",
      "active": "high",
      "pins": [
        {
          "at": "2A.8",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "5B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD9",
      "active": "low",
      "printed": "MD9~",
      "pins": [
        {
          "at": "12B.3",
          "confidence": "read"
        },
        {
          "at": "P.65",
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
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        },
        {
          "at": "18A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D10",
      "active": "high",
      "pins": [
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "12A.5",
          "confidence": "read"
        },
        {
          "at": "5B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD10",
      "active": "low",
      "printed": "MD10~",
      "pins": [
        {
          "at": "12A.6",
          "confidence": "read"
        },
        {
          "at": "P.66",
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
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "5A.9",
          "confidence": "read"
        },
        {
          "at": "18A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D11",
      "active": "high",
      "pins": [
        {
          "at": "5A.8",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        },
        {
          "at": "5B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD11",
      "active": "low",
      "printed": "MD11~",
      "pins": [
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "P.67",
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
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        },
        {
          "at": "18B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D12",
      "active": "high",
      "pins": [
        {
          "at": "2A.2",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        },
        {
          "at": "5B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD12",
      "active": "low",
      "printed": "MD12~",
      "pins": [
        {
          "at": "12A.11",
          "confidence": "read"
        },
        {
          "at": "P.68",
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
          "at": "2A.11",
          "confidence": "read"
        },
        {
          "at": "18B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D13",
      "active": "high",
      "pins": [
        {
          "at": "2A.10",
          "confidence": "read"
        },
        {
          "at": "12A.9",
          "confidence": "read"
        },
        {
          "at": "5B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD13",
      "active": "low",
      "printed": "MD13~",
      "pins": [
        {
          "at": "12A.8",
          "confidence": "read"
        },
        {
          "at": "P.69",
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
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "8A.3",
          "confidence": "read"
        },
        {
          "at": "18B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D14",
      "active": "high",
      "pins": [
        {
          "at": "8A.4",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        },
        {
          "at": "5B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD14",
      "active": "low",
      "printed": "MD14~",
      "pins": [
        {
          "at": "12B.11",
          "confidence": "read"
        },
        {
          "at": "P.70",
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
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "5A.1",
          "confidence": "read"
        },
        {
          "at": "18B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D15",
      "active": "high",
      "pins": [
        {
          "at": "5A.2",
          "confidence": "read"
        },
        {
          "at": "12B.9",
          "confidence": "read"
        },
        {
          "at": "5B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD15",
      "active": "low",
      "printed": "MD15~",
      "pins": [
        {
          "at": "12B.8",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M16",
      "active": "low",
      "printed": "M16~",
      "pins": [
        {
          "at": "8A.11",
          "confidence": "read"
        },
        {
          "at": "5C.6",
          "confidence": "read"
        },
        {
          "at": "5C.9",
          "confidence": "read"
        },
        {
          "at": "5D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_10",
      "active": "none",
      "pins": [
        {
          "at": "8A.10",
          "confidence": "read"
        },
        {
          "at": "12C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD16",
      "active": "low",
      "printed": "MD16~",
      "pins": [
        {
          "at": "12C.8",
          "confidence": "read"
        },
        {
          "at": "P.72",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M17",
      "active": "low",
      "printed": "M17~",
      "pins": [
        {
          "at": "8A.13",
          "confidence": "read"
        },
        {
          "at": "5C.3",
          "confidence": "read"
        },
        {
          "at": "5C.12",
          "confidence": "read"
        },
        {
          "at": "5D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_12",
      "active": "none",
      "pins": [
        {
          "at": "8A.12",
          "confidence": "read"
        },
        {
          "at": "12C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MD17",
      "active": "low",
      "printed": "MD17~",
      "pins": [
        {
          "at": "12C.11",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDE",
      "active": "high",
      "pins": [
        {
          "at": "8B.2",
          "confidence": "read"
        },
        {
          "at": "8B.4",
          "confidence": "read"
        },
        {
          "at": "8B.12",
          "confidence": "read"
        },
        {
          "at": "8B.10",
          "confidence": "read"
        },
        {
          "at": "8C.12",
          "confidence": "read"
        },
        {
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "12C.4",
          "confidence": "read"
        },
        {
          "at": "12C.2",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        },
        {
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        },
        {
          "at": "12A.12",
          "confidence": "read"
        },
        {
          "at": "12A.10",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        },
        {
          "at": "12B.10",
          "confidence": "read"
        },
        {
          "at": "12C.10",
          "confidence": "read"
        },
        {
          "at": "12C.12",
          "confidence": "read"
        },
        {
          "at": "2D.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB0",
      "active": "low",
      "printed": "MB0~",
      "pins": [
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "15A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB1",
      "active": "low",
      "printed": "MB1~",
      "pins": [
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "15A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB2",
      "active": "low",
      "printed": "MB2~",
      "pins": [
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "15A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB3",
      "active": "low",
      "printed": "MB3~",
      "pins": [
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "15A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "15A.2",
          "confidence": "read"
        },
        {
          "at": "15A.14",
          "confidence": "read"
        },
        {
          "at": "15A.7",
          "confidence": "read"
        },
        {
          "at": "15A.9",
          "confidence": "read"
        },
        {
          "at": "15B.2",
          "confidence": "read"
        },
        {
          "at": "15B.14",
          "confidence": "read"
        },
        {
          "at": "15B.7",
          "confidence": "read"
        },
        {
          "at": "15B.9",
          "confidence": "read"
        },
        {
          "at": "18A.2",
          "confidence": "read"
        },
        {
          "at": "18A.14",
          "confidence": "read"
        },
        {
          "at": "18A.7",
          "confidence": "read"
        },
        {
          "at": "18A.9",
          "confidence": "read"
        },
        {
          "at": "18B.2",
          "confidence": "read"
        },
        {
          "at": "18B.14",
          "confidence": "read"
        },
        {
          "at": "18B.7",
          "confidence": "read"
        },
        {
          "at": "18B.9",
          "confidence": "read"
        },
        {
          "at": "5D.2",
          "confidence": "read"
        },
        {
          "at": "5D.14",
          "confidence": "read"
        },
        {
          "at": "5D.7",
          "confidence": "read"
        },
        {
          "at": "5D.9",
          "confidence": "read"
        },
        {
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MBE",
      "active": "low",
      "printed": "MBE~",
      "pins": [
        {
          "at": "15A.1",
          "confidence": "read"
        },
        {
          "at": "15A.15",
          "confidence": "read"
        },
        {
          "at": "15B.1",
          "confidence": "read"
        },
        {
          "at": "15B.15",
          "confidence": "read"
        },
        {
          "at": "18A.1",
          "confidence": "read"
        },
        {
          "at": "18A.15",
          "confidence": "read"
        },
        {
          "at": "18B.1",
          "confidence": "read"
        },
        {
          "at": "18B.15",
          "confidence": "read"
        },
        {
          "at": "2D.11",
          "confidence": "read"
        },
        {
          "at": "5D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB4",
      "active": "low",
      "printed": "MB4~",
      "pins": [
        {
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "15B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB5",
      "active": "low",
      "printed": "MB5~",
      "pins": [
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "15B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB6",
      "active": "low",
      "printed": "MB6~",
      "pins": [
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "15B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB7",
      "active": "low",
      "printed": "MB7~",
      "pins": [
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "15B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB8",
      "active": "low",
      "printed": "MB8~",
      "pins": [
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "18A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB9",
      "active": "low",
      "printed": "MB9~",
      "pins": [
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "18A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB10",
      "active": "low",
      "printed": "MB10~",
      "pins": [
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "18A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB11",
      "active": "low",
      "printed": "MB11~",
      "pins": [
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "18A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB12",
      "active": "low",
      "printed": "MB12~",
      "pins": [
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "18B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB13",
      "active": "low",
      "printed": "MB13~",
      "pins": [
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "18B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB14",
      "active": "low",
      "printed": "MB14~",
      "pins": [
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "18B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB15",
      "active": "low",
      "printed": "MB15~",
      "pins": [
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "18B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2B_11",
      "active": "none",
      "pins": [
        {
          "at": "2B.11",
          "confidence": "read"
        },
        {
          "at": "2C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2B_3",
      "active": "none",
      "pins": [
        {
          "at": "2B.3",
          "confidence": "read"
        },
        {
          "at": "2C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2B_6",
      "active": "none",
      "pins": [
        {
          "at": "2B.6",
          "confidence": "read"
        },
        {
          "at": "2C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2B_8",
      "active": "none",
      "pins": [
        {
          "at": "2B.8",
          "confidence": "read"
        },
        {
          "at": "2C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_3",
      "active": "none",
      "pins": [
        {
          "at": "2C.3",
          "confidence": "read"
        },
        {
          "at": "5C.4",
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
          "at": "5C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_8",
      "active": "none",
      "pins": [
        {
          "at": "5B.8",
          "confidence": "read"
        },
        {
          "at": "2C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_11",
      "active": "none",
      "pins": [
        {
          "at": "5B.11",
          "confidence": "read"
        },
        {
          "at": "2C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_3",
      "active": "none",
      "pins": [
        {
          "at": "5B.3",
          "confidence": "read"
        },
        {
          "at": "2C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_6",
      "active": "none",
      "pins": [
        {
          "at": "5B.6",
          "confidence": "read"
        },
        {
          "at": "2C.13",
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
          "at": "5C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_11",
      "active": "none",
      "pins": [
        {
          "at": "2C.11",
          "confidence": "read"
        },
        {
          "at": "5C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB16",
      "active": "low",
      "printed": "IB16~",
      "pins": [
        {
          "at": "5C.10",
          "confidence": "read"
        },
        {
          "at": "5D.3",
          "confidence": "read"
        },
        {
          "at": "5D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PYE1",
      "active": "high",
      "pins": [
        {
          "at": "5C.8",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB17",
      "active": "low",
      "printed": "IB17~",
      "pins": [
        {
          "at": "5C.13",
          "confidence": "read"
        },
        {
          "at": "5D.5",
          "confidence": "read"
        },
        {
          "at": "5D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PYE2",
      "active": "high",
      "pins": [
        {
          "at": "5C.11",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDE",
      "active": "low",
      "printed": "MDE~",
      "pins": [
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "2D.9",
          "confidence": "read"
        },
        {
          "at": "2D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BMBE1",
      "active": "low",
      "printed": "BMBE1~",
      "pins": [
        {
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "2D.1",
          "confidence": "read"
        },
        {
          "at": "2D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2D_3",
      "active": "none",
      "pins": [
        {
          "at": "2D.3",
          "confidence": "read"
        },
        {
          "at": "2D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BMBE2",
      "active": "high",
      "pins": [
        {
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "2D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB16",
      "active": "low",
      "printed": "MB16~",
      "pins": [
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "5D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB17",
      "active": "low",
      "printed": "MB17~",
      "pins": [
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "5D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5D_15",
      "active": "none",
      "pins": [
        {
          "at": "5D.15",
          "confidence": "read"
        },
        {
          "at": "P.43",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1004",
    "partNumber": "322003",
    "title": "Memory Data",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Memory data.",
    "printVersion": "I",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "I",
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1004-memory-data-files/sources/2A04-p7.png",
      "title": "2A04 MEMORY DATA (book page 7)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 7,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "MEMORY DATA",
      "source": 1,
      "sheetNumber": "2A04"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1505,
      "y": 432,
      "width": 150,
      "height": 330,
      "kind": "chip",
      "ref": "15A",
      "by": "tool",
      "score": 0.735
    },
    {
      "source": 1,
      "x": 1505,
      "y": 1325,
      "width": 150,
      "height": 325,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0.703
    },
    {
      "source": 1,
      "x": 1505,
      "y": 878,
      "width": 150,
      "height": 327,
      "kind": "chip",
      "ref": "15B",
      "by": "tool",
      "score": 0.709
    },
    {
      "source": 1,
      "x": 1505,
      "y": 1770,
      "width": 150,
      "height": 325,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0.777
    },
    {
      "source": 1,
      "x": 2192,
      "y": 1878,
      "width": 150,
      "height": 330,
      "kind": "chip",
      "ref": "5D",
      "by": "tool",
      "score": 0.631
    },
    {
      "source": 1,
      "x": 677,
      "y": 1609,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "12A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.537
    },
    {
      "source": 1,
      "x": 677,
      "y": 1520,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "12A",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.308
    },
    {
      "source": 1,
      "x": 677,
      "y": 1341,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "12A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.631
    },
    {
      "source": 1,
      "x": 677,
      "y": 1431,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "12A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.619
    },
    {
      "source": 1,
      "x": 677,
      "y": 896,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "8C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.485
    },
    {
      "source": 1,
      "x": 677,
      "y": 807,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "8C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.583
    },
    {
      "source": 1,
      "x": 677,
      "y": 451,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "8B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.325
    },
    {
      "source": 1,
      "x": 677,
      "y": 718,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "8B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.552
    },
    {
      "source": 1,
      "x": 677,
      "y": 540,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "8B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.731
    },
    {
      "source": 1,
      "x": 677,
      "y": 629,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "8B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.695
    },
    {
      "source": 1,
      "x": 2481,
      "y": 1414,
      "width": 57,
      "height": 63,
      "kind": "gate",
      "ref": "2D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.654
    },
    {
      "source": 1,
      "x": 2483,
      "y": 1653,
      "width": 54,
      "height": 58,
      "kind": "gate",
      "ref": "2D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.547
    },
    {
      "source": 1,
      "x": 2188,
      "y": 1662,
      "width": 47,
      "height": 48,
      "kind": "gate",
      "ref": "2D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.706
    },
    {
      "source": 1,
      "x": 677,
      "y": 1074,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "12C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.414
    },
    {
      "source": 1,
      "x": 677,
      "y": 985,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "12C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.594
    },
    {
      "source": 1,
      "x": 677,
      "y": 1876,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "12C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.618
    },
    {
      "source": 1,
      "x": 677,
      "y": 1965,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "12C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.698
    },
    {
      "source": 1,
      "x": 677,
      "y": 1698,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "12B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.649
    },
    {
      "source": 1,
      "x": 677,
      "y": 1252,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "12B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.557
    },
    {
      "source": 1,
      "x": 677,
      "y": 1163,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "12B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.59
    },
    {
      "source": 1,
      "x": 677,
      "y": 1787,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "12B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.633
    },
    {
      "source": 1,
      "x": 468,
      "y": 793,
      "width": 38,
      "height": 65,
      "kind": "gate",
      "ref": "2A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.698
    },
    {
      "source": 1,
      "x": 467,
      "y": 1593,
      "width": 38,
      "height": 64,
      "kind": "gate",
      "ref": "2A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.622
    },
    {
      "source": 1,
      "x": 469,
      "y": 1240,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "ref": "2A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.656
    },
    {
      "source": 1,
      "x": 469,
      "y": 1149,
      "width": 35,
      "height": 58,
      "kind": "gate",
      "ref": "2A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.568
    },
    {
      "source": 1,
      "x": 469,
      "y": 438,
      "width": 35,
      "height": 56,
      "kind": "gate",
      "ref": "2A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.511
    },
    {
      "source": 1,
      "x": 470,
      "y": 1506,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "ref": "2A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.634
    },
    {
      "source": 1,
      "x": 466,
      "y": 1065,
      "width": 39,
      "height": 57,
      "kind": "gate",
      "ref": "5A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.634
    },
    {
      "source": 1,
      "x": 469,
      "y": 972,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "ref": "5A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.622
    },
    {
      "source": 1,
      "x": 470,
      "y": 1772,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "ref": "5A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.642
    },
    {
      "source": 1,
      "x": 469,
      "y": 1417,
      "width": 35,
      "height": 59,
      "kind": "gate",
      "ref": "5A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.582
    },
    {
      "source": 1,
      "x": 469,
      "y": 618,
      "width": 35,
      "height": 57,
      "kind": "gate",
      "ref": "5A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.654
    },
    {
      "source": 1,
      "x": 469,
      "y": 707,
      "width": 34,
      "height": 55,
      "kind": "gate",
      "ref": "5A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.559
    },
    {
      "source": 1,
      "x": 469,
      "y": 527,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "ref": "8A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.614
    },
    {
      "source": 1,
      "x": 470,
      "y": 1683,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "ref": "8A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.569
    },
    {
      "source": 1,
      "x": 470,
      "y": 1864,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "ref": "8A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.531
    },
    {
      "source": 1,
      "x": 470,
      "y": 885,
      "width": 34,
      "height": 59,
      "kind": "gate",
      "ref": "8A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.613
    },
    {
      "source": 1,
      "x": 470,
      "y": 1328,
      "width": 34,
      "height": 59,
      "kind": "gate",
      "ref": "8A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.688
    },
    {
      "source": 1,
      "x": 470,
      "y": 1958,
      "width": 38,
      "height": 48,
      "kind": "gate",
      "ref": "8A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.541
    },
    {
      "source": 1,
      "x": 2371,
      "y": 857,
      "width": 56,
      "height": 67,
      "kind": "gate",
      "ref": "2C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.758
    },
    {
      "source": 1,
      "x": 2370,
      "y": 474,
      "width": 57,
      "height": 63,
      "kind": "gate",
      "ref": "2C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.648
    },
    {
      "source": 1,
      "x": 2374,
      "y": 1042,
      "width": 51,
      "height": 56,
      "kind": "gate",
      "ref": "2C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.748
    },
    {
      "source": 1,
      "x": 2376,
      "y": 660,
      "width": 47,
      "height": 51,
      "kind": "gate",
      "ref": "2C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.631
    },
    {
      "source": 1,
      "x": 2192,
      "y": 1077,
      "width": 54,
      "height": 66,
      "kind": "gate",
      "ref": "5B",
      "gateKind": "other",
      "by": "tool",
      "score": 0.643
    },
    {
      "source": 1,
      "x": 2195,
      "y": 816,
      "width": 48,
      "height": 61,
      "kind": "gate",
      "ref": "5B",
      "gateKind": "other",
      "by": "tool",
      "score": 0.724
    },
    {
      "source": 1,
      "x": 2195,
      "y": 992,
      "width": 47,
      "height": 61,
      "kind": "gate",
      "ref": "5B",
      "gateKind": "other",
      "by": "tool",
      "score": 0.715
    },
    {
      "source": 1,
      "x": 2195,
      "y": 905,
      "width": 48,
      "height": 59,
      "kind": "gate",
      "ref": "5B",
      "gateKind": "other",
      "by": "tool",
      "score": 0.75
    },
    {
      "source": 1,
      "x": 2193,
      "y": 605,
      "width": 53,
      "height": 67,
      "kind": "gate",
      "ref": "2B",
      "gateKind": "other",
      "by": "tool",
      "score": 0.811
    },
    {
      "source": 1,
      "x": 2195,
      "y": 523,
      "width": 49,
      "height": 54,
      "kind": "gate",
      "ref": "2B",
      "gateKind": "other",
      "by": "tool",
      "score": 0.747
    },
    {
      "source": 1,
      "x": 2199,
      "y": 689,
      "width": 44,
      "height": 58,
      "kind": "gate",
      "ref": "2B",
      "gateKind": "other",
      "by": "tool",
      "score": 0.508
    },
    {
      "source": 1,
      "x": 2189,
      "y": 430,
      "width": 65,
      "height": 64,
      "kind": "gate",
      "ref": "2B",
      "gateKind": "other",
      "by": "tool",
      "score": 0.674
    },
    {
      "source": 1,
      "x": 2555,
      "y": 565,
      "width": 49,
      "height": 58,
      "kind": "gate",
      "ref": "5C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.662
    },
    {
      "source": 1,
      "x": 2855,
      "y": 835,
      "width": 48,
      "height": 55,
      "kind": "gate",
      "ref": "5C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.679
    },
    {
      "source": 1,
      "x": 2555,
      "y": 951,
      "width": 48,
      "height": 55,
      "kind": "gate",
      "ref": "5C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.718
    },
    {
      "source": 1,
      "x": 2859,
      "y": 682,
      "width": 46,
      "height": 56,
      "kind": "gate",
      "ref": "5C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.654
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 7,
        "sheetNumber": "2A04",
        "revision": "1004",
        "title": "MEMORY DATA",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322003-1.jpg",
        "catalogueFile": "322003/322003-Component Side - PCB Version I.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322003-2.jpg",
        "catalogueFile": "322003/322003-Solder Side - PCB Version I.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322003.html",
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
      "x": 1505,
      "y": 432,
      "width": 150,
      "height": 330,
      "kind": "chip",
      "code": "15A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.735,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1516,
        "y": 362,
        "width": 141,
        "height": 479
      }
    },
    {
      "source": 1,
      "x": 1505,
      "y": 1325,
      "width": 150,
      "height": 325,
      "kind": "chip",
      "code": "18A",
      "type": "8831",
      "score": 0.703,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1512,
        "y": 1263,
        "width": 141,
        "height": 469
      }
    },
    {
      "source": 1,
      "x": 1505,
      "y": 878,
      "width": 150,
      "height": 327,
      "kind": "chip",
      "code": "15B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.709,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1510,
        "y": 838,
        "width": 144,
        "height": 432
      }
    },
    {
      "source": 1,
      "x": 1505,
      "y": 1770,
      "width": 150,
      "height": 325,
      "kind": "chip",
      "code": "18B",
      "type": "8831",
      "score": 0.777,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1513,
        "y": 1721,
        "width": 138,
        "height": 441
      }
    },
    {
      "source": 1,
      "x": 2192,
      "y": 1878,
      "width": 150,
      "height": 330,
      "kind": "chip",
      "code": "5D",
      "type": "8831",
      "score": 0.631,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 2197,
        "y": 1841,
        "width": 137,
        "height": 409
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 1609,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.537,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 672,
        "y": 1593,
        "width": 45,
        "height": 89
      }
    },
    {
      "source": 1,
      "x": 2371,
      "y": 857,
      "width": 56,
      "height": 67,
      "kind": "gate",
      "gate": "other",
      "code": "2C",
      "score": 0.758,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 677,
      "y": 896,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.485,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 671,
        "y": 885,
        "width": 45,
        "height": 83
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 451,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.325,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 660,
        "y": 433,
        "width": 45,
        "height": 81
      }
    },
    {
      "source": 1,
      "x": 2370,
      "y": 474,
      "width": 57,
      "height": 63,
      "kind": "gate",
      "gate": "other",
      "code": "2C",
      "score": 0.648,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2481,
      "y": 1414,
      "width": 57,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "1 pk 7437 in the parts list"
    },
    {
      "source": 1,
      "x": 2192,
      "y": 1077,
      "width": 54,
      "height": 66,
      "kind": "gate",
      "gate": "other",
      "code": "5B",
      "score": 0.643,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2193,
      "y": 605,
      "width": 53,
      "height": 67,
      "kind": "gate",
      "gate": "other",
      "code": "2B",
      "score": 0.811,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 677,
      "y": 1520,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "12A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 677,
        "y": 1523,
        "width": 65,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 1074,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.414,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 679,
        "y": 1058,
        "width": 46,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 1698,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.649,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 672,
        "y": 1689,
        "width": 43,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 2483,
      "y": 1653,
      "width": 54,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.547,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "1 pk 7437 in the parts list"
    },
    {
      "source": 1,
      "x": 677,
      "y": 1252,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.557,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 672,
        "y": 1246,
        "width": 43,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 1341,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.631,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 672,
        "y": 1335,
        "width": 43,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 1431,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.619,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 673,
        "y": 1421,
        "width": 41,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 985,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.594,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 673,
        "y": 982,
        "width": 42,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 718,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.552,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 671,
        "y": 718,
        "width": 46,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2195,
      "y": 816,
      "width": 48,
      "height": 61,
      "kind": "gate",
      "gate": "other",
      "code": "5B",
      "score": 0.724,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 677,
      "y": 807,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.583,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 674,
        "y": 798,
        "width": 40,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 2184,
      "y": 1414,
      "width": 53,
      "height": 55,
      "kind": "gate",
      "gate": "and",
      "score": 0.65,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "gate drawn without code and without pin numbers, output to an empty circle; nothing written, so nothing filled in"
    },
    {
      "source": 1,
      "x": 677,
      "y": 1163,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.59,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 670,
        "y": 1155,
        "width": 41,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 2195,
      "y": 992,
      "width": 47,
      "height": 61,
      "kind": "gate",
      "gate": "other",
      "code": "5B",
      "score": 0.715,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2374,
      "y": 1042,
      "width": 51,
      "height": 56,
      "kind": "gate",
      "gate": "other",
      "code": "2C",
      "score": 0.748,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2555,
      "y": 565,
      "width": 49,
      "height": 58,
      "kind": "gate",
      "gate": "other",
      "code": "5C",
      "score": 0.662,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2195,
      "y": 905,
      "width": 48,
      "height": 59,
      "kind": "gate",
      "gate": "other",
      "code": "5B",
      "score": 0.75,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 677,
      "y": 1876,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.618,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 672,
        "y": 1874,
        "width": 44,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 540,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.731,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 673,
        "y": 537,
        "width": 41,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 629,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.695,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 674,
        "y": 626,
        "width": 41,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 1787,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.633,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 673,
        "y": 1786,
        "width": 43,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2195,
      "y": 523,
      "width": 49,
      "height": 54,
      "kind": "gate",
      "gate": "other",
      "code": "2B",
      "score": 0.747,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2855,
      "y": 835,
      "width": 48,
      "height": 55,
      "kind": "gate",
      "gate": "other",
      "code": "5C",
      "score": 0.679,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2555,
      "y": 951,
      "width": 48,
      "height": 55,
      "kind": "gate",
      "gate": "other",
      "code": "5C",
      "score": 0.718,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2859,
      "y": 682,
      "width": 46,
      "height": 56,
      "kind": "gate",
      "gate": "other",
      "code": "5C",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2199,
      "y": 689,
      "width": 44,
      "height": 58,
      "kind": "gate",
      "gate": "other",
      "code": "2B",
      "score": 0.508,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 677,
      "y": 1965,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.698,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND with open collector (box with double line): 7438, 5 in the parts list at 8B, 8C, 12A, 12B, 12C",
      "found": {
        "x": 674,
        "y": 1963,
        "width": 40,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 468,
      "y": 793,
      "width": 38,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.698,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 467,
      "y": 1593,
      "width": 38,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.622,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2376,
      "y": 660,
      "width": 47,
      "height": 51,
      "kind": "gate",
      "gate": "other",
      "code": "2C",
      "score": 0.631,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 2188,
      "y": 1662,
      "width": 47,
      "height": 48,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.706,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "1 pk 7437 in the parts list"
    },
    {
      "source": 1,
      "x": 466,
      "y": 1065,
      "width": 39,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.634,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 469,
      "y": 527,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.614,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 469,
      "y": 972,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.622,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 470,
      "y": 1683,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.569,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 470,
      "y": 1772,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.642,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 470,
      "y": 1864,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.531,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 469,
      "y": 1417,
      "width": 35,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.582,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 469,
      "y": 1240,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.656,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 469,
      "y": 1149,
      "width": 35,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.568,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 470,
      "y": 885,
      "width": 34,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.613,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 470,
      "y": 1328,
      "width": 34,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.688,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 469,
      "y": 618,
      "width": 35,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 469,
      "y": 438,
      "width": 35,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.511,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 470,
      "y": 1506,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.634,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 469,
      "y": 707,
      "width": 34,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.559,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 470,
      "y": 1958,
      "width": 38,
      "height": 48,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.541,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted"
    },
    {
      "source": 1,
      "x": 2189,
      "y": 430,
      "width": 65,
      "height": 64,
      "kind": "gate",
      "gate": "other",
      "code": "2B",
      "score": 0.674,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive-OR, 4 pk 74S86 in the parts list (2B, 5B, 2C, 5C); the chip catalogue has no 74S86 file, so the type is left empty",
      "found": {
        "x": 2201,
        "y": 439,
        "width": 40,
        "height": 39
      }
    }
  ]
}
