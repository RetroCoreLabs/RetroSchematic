{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 10,
    "modified": "2027-01-02T01:16:48Z"
  },
  "sheet": {
    "id": "2A23",
    "title": "1K PROM",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 29
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: PROM type: DM6305 is printed in the first and last box of each column (2B, 8C, 10B, 16C), written 6305 as the catalogue file is named. The other twelve boxes are drawn the same with no type; the parts list prints 16 DM6305 and no other 16-pin memory, so they are written 6305 with their refs on an inferred line.\nsheet 1: Types of the gates and the one-shot are not printed at the symbols; they come from the parts list on the page (1 pk 7400, 1 7402, 7 7404, 2 7437, 1 7442, 1 74123, 16 DM6305 = 29 pk). Each symbol kind fits one list line: box with a pointed right end and two inputs = 7437 (2A, 8A); box with a triangle = 7404 (4A, 6A, 10A, 12A, 14A, 15A, 16A: seven positions, seven packs); box with a cross = 7402 (18D); plain box with two inputs = 7400 (16D); the two boxes 18A with timing parts = 74123. Every printed pin number fits the catalogue pins of these types. 18C has 7442 printed in the box.\nsheet 1: The names printed at the circles (ROM0-ROM31, MPC0-MPC11, ROMRQ, ROR, ROMDRY) are the card's own, not the I/O bus names of catalog/connectors/nord10-io-card-backplane.json, so no connector line is written.\nsheet 1: C-18A-2: the capacitor between 18A pins 6 and 7 has the text 0 printed above it where the other one has 22 pF. No other value is printed, so the type is C.\nsheet 1: Pin 12 of the C PROMs (2C, 4C, 6C, 8C, 10C, 12C, 14C, 16C) is OPEN. In each pair four vertical lines stand between the PROMs and the inverters. The second, third and fourth carry a dot on the B PROM line of pin 11, 10 and 9, a dot where the line to the inverter leaves, and end at the C PROM pin of the same number: those are read as joined. The first vertical line ends at C pin 12 and crosses the line from B pin 12 to the first inverter with NO dot, in all eight pairs (the ink at that crossing was measured: the same as the plain crossings, well under the dotted ones). As drawn C pin 12 reaches only the mark at the top of its line, not the inverter. Joining it to B pin 12 would be a guess from the pattern of the other three lines.\nsheet 1: Each of the four vertical lines of every pair ends at the top in a small U-shaped mark (32 on the page), with no text. What the mark stands for is not known; no part is written for it.\nsheet 1: The PROM output lines carry no names; each is named after the B PROM pin. The names ROM0-ROM31 with level digit 1 stand at the circles after the inverters.\nsheet 1: CSEL0 and CSEL1 (level 0) are printed at 18C pins 1 and 2 and at the head of the left and of the right PROM column; the same name joins them. In each column the CSEL0 line runs down with a dot at each B PROM pin 13, the CSEL1 line with a dot at each C PROM pin 13. The CSEL1 line to 2C and 10C and the A8* line cross the CSEL0 line with no dot: not joined.\nsheet 1: 18C: ten output lines are drawn on the right side; only the top two carry a pin number (1, 2). The other eight are short stubs with no number and no name; no pin is written for them. Pin 12 goes to a ground symbol.\nsheet 1: MPC10 and MPC11 at 18D pins 2 and 3 are lines that carry only the name (level 1); the same names stand at circles 54 and 56.\nsheet 1: 2A pin 8 (output of the gate with inputs 9 and 10, to A0): the printed number has its upper half blotted and reads 8 or 6. Pin 6 is printed clearly at the 2A gate with inputs 4 and 5, and inputs 9 and 10 belong with output 8 on the chip, so it is 8.\nsheet 1: MPC4 at circle 42: the level mark after the name is a filled dot like the level 0 marks on this page (A0 ... A8, CSEL0), where MPC0-MPC3 and MPC5-MPC11 carry a 1. It is written as printed, MPC4~. OPEN: whether it is a blotted 1.\nsheet 1: Address pins of the PROMs: the names A0 ... A8 (level 0) and the pin numbers 5, 6, 7, 4, 3, 2, 1, 15, 14 are printed above 2B, 8C, 10B and 16C only. The other twelve PROMs each have nine stubs on the top side with no pin number and no name; no pin is written for those stubs (108 address pins are not in this reading).\nsheet 1: A8: the page prints A8 (column B) at 14A pin 12 and A8* (column C) at 14A pin 10. The line named A8* runs to the first top stub of 2C and of 10C (the place of pin 14, no number printed there), so A8* has no PROM pin in this reading. Above 8C and 16C, which are in column C, the name at pin 14 is printed A8 with no star. That disagrees with the column C text, so 8C pin 14 and 16C pin 14 are OPEN.\nsheet 1: The far ends of the 4,7k and the 10k resistor are bare supply bars with no text: OPEN.\nsheet 1: 18A: drawn as two boxes, both marked 18A. First box: pins 14 and 15 on top with 22 pF between them and 4,7k from pin 15; pin 2 from ROMRQ; pin 1 to a ground symbol; pin 4 out to pin 10 of the second box. Second box: pins 6 and 7 on top with the capacitor marked 0 between them and 10k from pin 7; pin 9 to a ground symbol; pin 5 out. A small empty box is drawn inside each box at pin 1 and at pin 9. Pins 3, 11, 12 and 13 are not on the drawing.\nsheet 1: The line from 18D pin 4 to 16D pin 12 crosses the line down from 18A pin 5 with no dot: not joined. The line from 18A pin 5 has a dot at 16D pin 13 and a dot at 16D pin 9, which is tied to pin 10.\nsheet 1: The revision table prints \"Fjernet forb. m. 16D9 og 18D1,5,6\" (15.11.74): the connection between 16D pin 9 and 18D pins 1, 5, 6 was removed; the page shows the state after that.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nOPEN, pins not settled from the drawing (left out of every net): 10C.12 12C.12 14C.12 16C.12 16C.14 2C.12 4C.12 6C.12 8C.12 8C.14 R-18A-1.2 R-18A-2.2"
  },
  "parts": [
    {
      "ref": "18A",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "7442",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "7437",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "7437",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "7404",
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
      "ref": "16A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16D",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "7404",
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
      "ref": "15A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "6305",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "6305",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "6305",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "6305",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "6305",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "6305",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "6305",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "6305",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "6305",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "6305",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "6305",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "6305",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "6305",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "6305",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "6305",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "6305",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "C-18A-1",
      "type": "C",
      "confidence": "read",
      "value": "22PF",
      "page": "1"
    },
    {
      "ref": "C-18A-2",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18A-1",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-18A-2",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "4A/2",
      "part": "4A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "4A/4",
      "part": "4A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "4A/6",
      "part": "4A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4A/12",
      "part": "4A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "4A/10",
      "part": "4A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "4A/8",
      "part": "4A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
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
      "id": "10A/12",
      "part": "10A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "10A/2",
      "part": "10A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "10A/4",
      "part": "10A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "10A/6",
      "part": "10A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10A/10",
      "part": "10A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "10A/8",
      "part": "10A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12A/2",
      "part": "12A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "12A/4",
      "part": "12A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "12A/6",
      "part": "12A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12A/12",
      "part": "12A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "12A/10",
      "part": "12A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "12A/8",
      "part": "12A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14A/6",
      "part": "14A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "14A/4",
      "part": "14A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "14A/8",
      "part": "14A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14A/12",
      "part": "14A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "14A/10",
      "part": "14A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "15A/2",
      "part": "15A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "16A/4",
      "part": "16A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "16A/2",
      "part": "16A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "16A/10",
      "part": "16A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "16A/8",
      "part": "16A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2A/8",
      "part": "2A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2A/11",
      "part": "2A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "2A/3",
      "part": "2A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "2A/6",
      "part": "2A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8A/6",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8A/3",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "8A/8",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8A/11",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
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
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "16D/11",
      "part": "16D",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "16D/8",
      "part": "16D",
      "kind": "nand",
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
      "name": "2B_12",
      "active": "none",
      "pins": [
        {
          "at": "2B.12",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM0",
      "active": "high",
      "pins": [
        {
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "P.7",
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
          "at": "2C.11",
          "confidence": "read"
        },
        {
          "at": "4A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM1",
      "active": "high",
      "pins": [
        {
          "at": "4A.4",
          "confidence": "read"
        },
        {
          "at": "P.9",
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
          "at": "2C.10",
          "confidence": "read"
        },
        {
          "at": "4A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM2",
      "active": "high",
      "pins": [
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "P.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2B_9",
      "active": "none",
      "pins": [
        {
          "at": "2B.9",
          "confidence": "read"
        },
        {
          "at": "2C.9",
          "confidence": "read"
        },
        {
          "at": "4A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM3",
      "active": "high",
      "pins": [
        {
          "at": "4A.12",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_12",
      "active": "none",
      "pins": [
        {
          "at": "4B.12",
          "confidence": "read"
        },
        {
          "at": "4A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM4",
      "active": "high",
      "pins": [
        {
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_11",
      "active": "none",
      "pins": [
        {
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "4C.11",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM5",
      "active": "high",
      "pins": [
        {
          "at": "4A.8",
          "confidence": "read"
        },
        {
          "at": "P.31",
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
          "at": "4C.10",
          "confidence": "read"
        },
        {
          "at": "6A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM6",
      "active": "high",
      "pins": [
        {
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "P.33",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_9",
      "active": "none",
      "pins": [
        {
          "at": "4B.9",
          "confidence": "read"
        },
        {
          "at": "4C.9",
          "confidence": "read"
        },
        {
          "at": "6A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM7",
      "active": "high",
      "pins": [
        {
          "at": "6A.4",
          "confidence": "read"
        },
        {
          "at": "P.35",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_12",
      "active": "none",
      "pins": [
        {
          "at": "6B.12",
          "confidence": "read"
        },
        {
          "at": "6A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM8",
      "active": "high",
      "pins": [
        {
          "at": "6A.6",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_11",
      "active": "none",
      "pins": [
        {
          "at": "6B.11",
          "confidence": "read"
        },
        {
          "at": "6C.11",
          "confidence": "read"
        },
        {
          "at": "6A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM9",
      "active": "high",
      "pins": [
        {
          "at": "6A.12",
          "confidence": "read"
        },
        {
          "at": "P.39",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_10",
      "active": "none",
      "pins": [
        {
          "at": "6B.10",
          "confidence": "read"
        },
        {
          "at": "6C.10",
          "confidence": "read"
        },
        {
          "at": "6A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM10",
      "active": "high",
      "pins": [
        {
          "at": "6A.10",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_9",
      "active": "none",
      "pins": [
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "6C.9",
          "confidence": "read"
        },
        {
          "at": "6A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM11",
      "active": "high",
      "pins": [
        {
          "at": "6A.8",
          "confidence": "read"
        },
        {
          "at": "P.43",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_12",
      "active": "none",
      "pins": [
        {
          "at": "8B.12",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM12",
      "active": "high",
      "pins": [
        {
          "at": "10A.12",
          "confidence": "read"
        },
        {
          "at": "P.45",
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
          "at": "8C.11",
          "confidence": "read"
        },
        {
          "at": "10A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM13",
      "active": "high",
      "pins": [
        {
          "at": "10A.2",
          "confidence": "read"
        },
        {
          "at": "P.47",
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
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "10A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM14",
      "active": "high",
      "pins": [
        {
          "at": "10A.4",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_9",
      "active": "none",
      "pins": [
        {
          "at": "8B.9",
          "confidence": "read"
        },
        {
          "at": "8C.9",
          "confidence": "read"
        },
        {
          "at": "10A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM15",
      "active": "high",
      "pins": [
        {
          "at": "10A.6",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_12",
      "active": "none",
      "pins": [
        {
          "at": "10B.12",
          "confidence": "read"
        },
        {
          "at": "10A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM16",
      "active": "high",
      "pins": [
        {
          "at": "10A.10",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_11",
      "active": "none",
      "pins": [
        {
          "at": "10B.11",
          "confidence": "read"
        },
        {
          "at": "10C.11",
          "confidence": "read"
        },
        {
          "at": "10A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM17",
      "active": "high",
      "pins": [
        {
          "at": "10A.8",
          "confidence": "read"
        },
        {
          "at": "P.55",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_10",
      "active": "none",
      "pins": [
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "10C.10",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM18",
      "active": "high",
      "pins": [
        {
          "at": "12A.2",
          "confidence": "read"
        },
        {
          "at": "P.57",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_9",
      "active": "none",
      "pins": [
        {
          "at": "10B.9",
          "confidence": "read"
        },
        {
          "at": "10C.9",
          "confidence": "read"
        },
        {
          "at": "12A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM19",
      "active": "high",
      "pins": [
        {
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "P.59",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_12",
      "active": "none",
      "pins": [
        {
          "at": "12B.12",
          "confidence": "read"
        },
        {
          "at": "12A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM20",
      "active": "high",
      "pins": [
        {
          "at": "12A.6",
          "confidence": "read"
        },
        {
          "at": "P.58",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_11",
      "active": "none",
      "pins": [
        {
          "at": "12B.11",
          "confidence": "read"
        },
        {
          "at": "12C.11",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM21",
      "active": "high",
      "pins": [
        {
          "at": "12A.12",
          "confidence": "read"
        },
        {
          "at": "P.61",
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
          "at": "12C.10",
          "confidence": "read"
        },
        {
          "at": "12A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM22",
      "active": "high",
      "pins": [
        {
          "at": "12A.10",
          "confidence": "read"
        },
        {
          "at": "P.60",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_9",
      "active": "none",
      "pins": [
        {
          "at": "12B.9",
          "confidence": "read"
        },
        {
          "at": "12C.9",
          "confidence": "read"
        },
        {
          "at": "12A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM23",
      "active": "high",
      "pins": [
        {
          "at": "12A.8",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14B_12",
      "active": "none",
      "pins": [
        {
          "at": "14B.12",
          "confidence": "read"
        },
        {
          "at": "14A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM24",
      "active": "high",
      "pins": [
        {
          "at": "14A.6",
          "confidence": "read"
        },
        {
          "at": "P.62",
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
          "at": "14C.11",
          "confidence": "read"
        },
        {
          "at": "14A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM25",
      "active": "high",
      "pins": [
        {
          "at": "14A.4",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14B_10",
      "active": "none",
      "pins": [
        {
          "at": "14B.10",
          "confidence": "read"
        },
        {
          "at": "14C.10",
          "confidence": "read"
        },
        {
          "at": "15A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM26",
      "active": "high",
      "pins": [
        {
          "at": "15A.2",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14B_9",
      "active": "none",
      "pins": [
        {
          "at": "14B.9",
          "confidence": "read"
        },
        {
          "at": "14C.9",
          "confidence": "read"
        },
        {
          "at": "14A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM27",
      "active": "high",
      "pins": [
        {
          "at": "14A.8",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_12",
      "active": "none",
      "pins": [
        {
          "at": "16B.12",
          "confidence": "read"
        },
        {
          "at": "16A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM28",
      "active": "high",
      "pins": [
        {
          "at": "16A.4",
          "confidence": "read"
        },
        {
          "at": "P.66",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_11",
      "active": "none",
      "pins": [
        {
          "at": "16B.11",
          "confidence": "read"
        },
        {
          "at": "16C.11",
          "confidence": "read"
        },
        {
          "at": "16A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM29",
      "active": "high",
      "pins": [
        {
          "at": "16A.2",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_10",
      "active": "none",
      "pins": [
        {
          "at": "16B.10",
          "confidence": "read"
        },
        {
          "at": "16C.10",
          "confidence": "read"
        },
        {
          "at": "16A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM30",
      "active": "high",
      "pins": [
        {
          "at": "16A.10",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_9",
      "active": "none",
      "pins": [
        {
          "at": "16B.9",
          "confidence": "read"
        },
        {
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "16A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM31",
      "active": "high",
      "pins": [
        {
          "at": "16A.8",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CSEL0",
      "active": "low",
      "printed": "CSEL0~",
      "pins": [
        {
          "at": "18C.1",
          "confidence": "read"
        },
        {
          "at": "2B.13",
          "confidence": "read"
        },
        {
          "at": "4B.13",
          "confidence": "read"
        },
        {
          "at": "6B.13",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        },
        {
          "at": "10B.13",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        },
        {
          "at": "14B.13",
          "confidence": "read"
        },
        {
          "at": "16B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CSEL1",
      "active": "low",
      "printed": "CSEL1~",
      "pins": [
        {
          "at": "18C.2",
          "confidence": "read"
        },
        {
          "at": "2C.13",
          "confidence": "read"
        },
        {
          "at": "4C.13",
          "confidence": "read"
        },
        {
          "at": "6C.13",
          "confidence": "read"
        },
        {
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "10C.13",
          "confidence": "read"
        },
        {
          "at": "12C.13",
          "confidence": "read"
        },
        {
          "at": "14C.13",
          "confidence": "read"
        },
        {
          "at": "16C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC9",
      "active": "high",
      "pins": [
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "18C.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC10",
      "active": "high",
      "pins": [
        {
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "18C.14",
          "confidence": "read"
        },
        {
          "at": "18D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC11",
      "active": "high",
      "pins": [
        {
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "18C.13",
          "confidence": "read"
        },
        {
          "at": "18D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "18C.12",
          "confidence": "read"
        },
        {
          "at": "18A.1",
          "confidence": "read"
        },
        {
          "at": "18A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC0",
      "active": "high",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "2A.9",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A0",
      "active": "low",
      "printed": "A0~",
      "pins": [
        {
          "at": "2A.8",
          "confidence": "inferred"
        },
        {
          "at": "2B.5",
          "confidence": "read"
        },
        {
          "at": "8C.5",
          "confidence": "read"
        },
        {
          "at": "10B.5",
          "confidence": "read"
        },
        {
          "at": "16C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC1",
      "active": "high",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "8A.4",
          "confidence": "read"
        },
        {
          "at": "8A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A1",
      "active": "low",
      "printed": "A1~",
      "pins": [
        {
          "at": "8A.6",
          "confidence": "read"
        },
        {
          "at": "2B.6",
          "confidence": "read"
        },
        {
          "at": "8C.6",
          "confidence": "read"
        },
        {
          "at": "10B.6",
          "confidence": "read"
        },
        {
          "at": "16C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC2",
      "active": "high",
      "pins": [
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        },
        {
          "at": "8A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A2",
      "active": "low",
      "printed": "A2~",
      "pins": [
        {
          "at": "8A.3",
          "confidence": "read"
        },
        {
          "at": "2B.7",
          "confidence": "read"
        },
        {
          "at": "8C.7",
          "confidence": "read"
        },
        {
          "at": "10B.7",
          "confidence": "read"
        },
        {
          "at": "16C.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC3",
      "active": "high",
      "pins": [
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "2A.12",
          "confidence": "read"
        },
        {
          "at": "2A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A3",
      "active": "low",
      "printed": "A3~",
      "pins": [
        {
          "at": "2A.11",
          "confidence": "read"
        },
        {
          "at": "2B.4",
          "confidence": "read"
        },
        {
          "at": "8C.4",
          "confidence": "read"
        },
        {
          "at": "10B.4",
          "confidence": "read"
        },
        {
          "at": "16C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC4",
      "active": "low",
      "printed": "MPC4~",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        },
        {
          "at": "2A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A4",
      "active": "low",
      "printed": "A4~",
      "pins": [
        {
          "at": "2A.3",
          "confidence": "read"
        },
        {
          "at": "2B.3",
          "confidence": "read"
        },
        {
          "at": "8C.3",
          "confidence": "read"
        },
        {
          "at": "10B.3",
          "confidence": "read"
        },
        {
          "at": "16C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC5",
      "active": "high",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "8A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A5",
      "active": "low",
      "printed": "A5~",
      "pins": [
        {
          "at": "8A.8",
          "confidence": "read"
        },
        {
          "at": "2B.2",
          "confidence": "read"
        },
        {
          "at": "8C.2",
          "confidence": "read"
        },
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "16C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC6",
      "active": "high",
      "pins": [
        {
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "2A.4",
          "confidence": "read"
        },
        {
          "at": "2A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A6",
      "active": "low",
      "printed": "A6~",
      "pins": [
        {
          "at": "2A.6",
          "confidence": "read"
        },
        {
          "at": "2B.1",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC7",
      "active": "high",
      "pins": [
        {
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "8A.12",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A7",
      "active": "low",
      "printed": "A7~",
      "pins": [
        {
          "at": "8A.11",
          "confidence": "read"
        },
        {
          "at": "2B.15",
          "confidence": "read"
        },
        {
          "at": "8C.15",
          "confidence": "read"
        },
        {
          "at": "10B.15",
          "confidence": "read"
        },
        {
          "at": "16C.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC8",
      "active": "high",
      "pins": [
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "14A.13",
          "confidence": "read"
        },
        {
          "at": "14A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A8",
      "active": "low",
      "printed": "A8~",
      "pins": [
        {
          "at": "14A.12",
          "confidence": "read"
        },
        {
          "at": "2B.14",
          "confidence": "read"
        },
        {
          "at": "10B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A8*",
      "active": "low",
      "printed": "A8*~",
      "pins": [
        {
          "at": "14A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROMRQ",
      "active": "high",
      "pins": [
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "18A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_14",
      "active": "none",
      "pins": [
        {
          "at": "18A.14",
          "confidence": "read"
        },
        {
          "at": "C-18A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_15",
      "active": "none",
      "pins": [
        {
          "at": "18A.15",
          "confidence": "read"
        },
        {
          "at": "C-18A-1.2",
          "confidence": "read"
        },
        {
          "at": "R-18A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_4",
      "active": "none",
      "pins": [
        {
          "at": "18A.4",
          "confidence": "read"
        },
        {
          "at": "18A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_6",
      "active": "none",
      "pins": [
        {
          "at": "18A.6",
          "confidence": "read"
        },
        {
          "at": "C-18A-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_7",
      "active": "none",
      "pins": [
        {
          "at": "18A.7",
          "confidence": "read"
        },
        {
          "at": "C-18A-2.2",
          "confidence": "read"
        },
        {
          "at": "R-18A-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_5",
      "active": "none",
      "pins": [
        {
          "at": "18A.5",
          "confidence": "read"
        },
        {
          "at": "16D.13",
          "confidence": "read"
        },
        {
          "at": "16D.9",
          "confidence": "read"
        },
        {
          "at": "16D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_1",
      "active": "none",
      "pins": [
        {
          "at": "18D.1",
          "confidence": "read"
        },
        {
          "at": "18D.5",
          "confidence": "read"
        },
        {
          "at": "18D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_4",
      "active": "none",
      "pins": [
        {
          "at": "18D.4",
          "confidence": "read"
        },
        {
          "at": "16D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROR",
      "active": "low",
      "printed": "ROR~",
      "pins": [
        {
          "at": "16D.11",
          "confidence": "read"
        },
        {
          "at": "P.68",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROMDRY",
      "active": "low",
      "printed": "ROMDRY~",
      "pins": [
        {
          "at": "16D.8",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1023",
    "partNumber": "322022",
    "title": "1K PROM",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "1K PROM board, organized as 1K of 32 bits (4 bytes) words. Using 16 pieces of PROM chips, 512 x 4 bits x 16 pieces (total 4 KB).",
    "printVersion": "II",
    "ecoVersion": "_",
    "printVersions": [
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
    "chipset": [
      {
        "name": "00..17",
        "description": "N82S130 - PROM x 16 pieces"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322022.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322022.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322022.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322022.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322022.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322022.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322022.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322022.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322022.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322022.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322022.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322022.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322022.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1023-1k-prom-files/sources/2A23-p29.png",
      "title": "2A23/II 1K PROM (book page 29)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 29,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "1K PROM",
      "source": 1,
      "sheetNumber": "2A23"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2859,
      "y": 1495,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0.449
    },
    {
      "source": 1,
      "x": 2590,
      "y": 1498,
      "width": 93,
      "height": 181,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2589,
      "y": 1020,
      "width": 92,
      "height": 332,
      "kind": "chip",
      "ref": "18C",
      "by": "tool",
      "score": 0.925
    },
    {
      "source": 1,
      "x": 2585,
      "y": 543,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "ref": "8A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.755
    },
    {
      "source": 1,
      "x": 3065,
      "y": 450,
      "width": 48,
      "height": 59,
      "kind": "gate",
      "ref": "8A",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.33
    },
    {
      "source": 1,
      "x": 3063,
      "y": 632,
      "width": 46,
      "height": 63,
      "kind": "gate",
      "ref": "8A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.695
    },
    {
      "source": 1,
      "x": 2587,
      "y": 460,
      "width": 45,
      "height": 55,
      "kind": "gate",
      "ref": "8A",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.657
    },
    {
      "source": 1,
      "x": 3063,
      "y": 543,
      "width": 50,
      "height": 59,
      "kind": "gate",
      "ref": "2A",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.406
    },
    {
      "source": 1,
      "x": 3065,
      "y": 363,
      "width": 49,
      "height": 58,
      "kind": "gate",
      "ref": "2A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.332
    },
    {
      "source": 1,
      "x": 2583,
      "y": 632,
      "width": 47,
      "height": 63,
      "kind": "gate",
      "ref": "2A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.578
    },
    {
      "source": 1,
      "x": 2585,
      "y": 365,
      "width": 45,
      "height": 63,
      "kind": "gate",
      "ref": "2A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.579
    },
    {
      "source": 1,
      "x": 864,
      "y": 1037,
      "width": 36,
      "height": 62,
      "kind": "gate",
      "ref": "4A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.525
    },
    {
      "source": 1,
      "x": 864,
      "y": 553,
      "width": 31,
      "height": 64,
      "kind": "gate",
      "ref": "4A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.557
    },
    {
      "source": 1,
      "x": 864,
      "y": 765,
      "width": 31,
      "height": 63,
      "kind": "gate",
      "ref": "4A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.544
    },
    {
      "source": 1,
      "x": 862,
      "y": 432,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "4A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.604
    },
    {
      "source": 1,
      "x": 863,
      "y": 915,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "4A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.55
    },
    {
      "source": 1,
      "x": 862,
      "y": 645,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "ref": "4A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.573
    },
    {
      "source": 1,
      "x": 866,
      "y": 1723,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "6A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.563
    },
    {
      "source": 1,
      "x": 865,
      "y": 1514,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "6A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.517
    },
    {
      "source": 1,
      "x": 865,
      "y": 1245,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "6A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.588
    },
    {
      "source": 1,
      "x": 865,
      "y": 1123,
      "width": 32,
      "height": 65,
      "kind": "gate",
      "ref": "6A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.578
    },
    {
      "source": 1,
      "x": 865,
      "y": 1603,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "6A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.591
    },
    {
      "source": 1,
      "x": 864,
      "y": 1395,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "ref": "6A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.594
    },
    {
      "source": 1,
      "x": 1969,
      "y": 1865,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "16A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.554
    },
    {
      "source": 1,
      "x": 1970,
      "y": 1984,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "16A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.559
    },
    {
      "source": 1,
      "x": 1971,
      "y": 2074,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "ref": "16A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.566
    },
    {
      "source": 1,
      "x": 1971,
      "y": 2192,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "16A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.473
    },
    {
      "source": 1,
      "x": 3071,
      "y": 1792,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "ref": "16D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.643
    },
    {
      "source": 1,
      "x": 3070,
      "y": 1881,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "16D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.58
    },
    {
      "source": 1,
      "x": 1968,
      "y": 1240,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "12A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.544
    },
    {
      "source": 1,
      "x": 1967,
      "y": 758,
      "width": 32,
      "height": 65,
      "kind": "gate",
      "ref": "12A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.528
    },
    {
      "source": 1,
      "x": 1967,
      "y": 1120,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "12A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.545
    },
    {
      "source": 1,
      "x": 1966,
      "y": 639,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "12A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.573
    },
    {
      "source": 1,
      "x": 1966,
      "y": 1031,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "12A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.558
    },
    {
      "source": 1,
      "x": 1966,
      "y": 910,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "12A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.614
    },
    {
      "source": 1,
      "x": 869,
      "y": 1990,
      "width": 31,
      "height": 63,
      "kind": "gate",
      "ref": "10A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.542
    },
    {
      "source": 1,
      "x": 1965,
      "y": 549,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "10A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.536
    },
    {
      "source": 1,
      "x": 870,
      "y": 2198,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "ref": "10A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.577
    },
    {
      "source": 1,
      "x": 867,
      "y": 2079,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "ref": "10A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.508
    },
    {
      "source": 1,
      "x": 866,
      "y": 1870,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "10A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.584
    },
    {
      "source": 1,
      "x": 1964,
      "y": 429,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "ref": "10A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.608
    },
    {
      "source": 1,
      "x": 1967,
      "y": 1508,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "14A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.578
    },
    {
      "source": 1,
      "x": 2585,
      "y": 782,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "14A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.579
    },
    {
      "source": 1,
      "x": 1967,
      "y": 1390,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "14A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.615
    },
    {
      "source": 1,
      "x": 2586,
      "y": 871,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "14A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.561
    },
    {
      "source": 1,
      "x": 1968,
      "y": 1719,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "ref": "14A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.651
    },
    {
      "source": 1,
      "x": 2770,
      "y": 1766,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "ref": "18D",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.66
    },
    {
      "source": 1,
      "x": 2920,
      "y": 1779,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "18D",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.607
    },
    {
      "source": 1,
      "x": 1967,
      "y": 1598,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "15A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.64
    },
    {
      "source": 1,
      "x": 354,
      "y": 434,
      "width": 302,
      "height": 154,
      "kind": "chip",
      "ref": "2B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 354,
      "y": 675,
      "width": 303,
      "height": 155,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 355,
      "y": 916,
      "width": 303,
      "height": 154,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 356,
      "y": 1155,
      "width": 303,
      "height": 154,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 357,
      "y": 1397,
      "width": 303,
      "height": 151,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 357,
      "y": 1635,
      "width": 304,
      "height": 152,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 360,
      "y": 1873,
      "width": 303,
      "height": 153,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 361,
      "y": 2110,
      "width": 303,
      "height": 152,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1456,
      "y": 429,
      "width": 302,
      "height": 155,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1458,
      "y": 670,
      "width": 301,
      "height": 155,
      "kind": "chip",
      "ref": "10C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1457,
      "y": 911,
      "width": 303,
      "height": 153,
      "kind": "chip",
      "ref": "12B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1458,
      "y": 1151,
      "width": 303,
      "height": 154,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1459,
      "y": 1391,
      "width": 302,
      "height": 152,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1461,
      "y": 1631,
      "width": 301,
      "height": 151,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1461,
      "y": 1867,
      "width": 302,
      "height": 154,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1463,
      "y": 2106,
      "width": 301,
      "height": 152,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 29,
        "sheetNumber": "2A23/II",
        "revision": "1023/II",
        "title": "1K PROM",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322022-1.jpg",
        "catalogueFile": "322022/322022-Component Side - PCB Version II.jpg",
        "side": "component",
        "version": "II",
        "caption": "Component side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322022-2.jpg",
        "catalogueFile": "322022/322022-Solder Side - PCB Version II.jpg",
        "side": "solder",
        "version": "II",
        "caption": "Solder side, PCB version II"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322022.html",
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
      "x": 2698,
      "y": 1481,
      "width": 145,
      "height": 217,
      "kind": "chip",
      "code": "18D",
      "score": 0.322,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the wire between the two halves of 18A found as a chip"
    },
    {
      "source": 1,
      "x": 2859,
      "y": 1495,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "code": "18A",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.449,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the one-shot 18A (pins 5, 6, 7, 9, 10); no type written in the box, the parts list has 1 pk 74123",
      "found": {
        "x": 2866,
        "y": 1423,
        "width": 88,
        "height": 334
      }
    },
    {
      "source": 1,
      "x": 2589,
      "y": 1020,
      "width": 92,
      "height": 332,
      "kind": "chip",
      "code": "18C",
      "type": "7442",
      "score": 0.925,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7442",
      "found": {
        "x": 2597,
        "y": 1004,
        "width": 81,
        "height": 357
      }
    },
    {
      "source": 1,
      "x": 2585,
      "y": 543,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.755,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a pointed right end (buffer); the parts list counts 2 pk 7437: 2A, 8A",
      "found": {
        "x": 2582,
        "y": 541,
        "width": 56,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 3065,
      "y": 450,
      "width": 48,
      "height": 59,
      "kind": "gate",
      "gate": "and",
      "code": "8A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.33,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a pointed right end (buffer); the parts list counts 2 pk 7437: 2A, 8A",
      "found": {
        "x": 3066,
        "y": 445,
        "width": 63,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 3063,
      "y": 543,
      "width": 50,
      "height": 59,
      "kind": "gate",
      "gate": "and",
      "code": "2A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.406,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a pointed right end (buffer); the parts list counts 2 pk 7437: 2A, 8A",
      "found": {
        "x": 3062,
        "y": 541,
        "width": 63,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 3065,
      "y": 363,
      "width": 49,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.332,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a pointed right end (buffer); the parts list counts 2 pk 7437: 2A, 8A",
      "found": {
        "x": 3046,
        "y": 332,
        "width": 57,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 2583,
      "y": 632,
      "width": 47,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.578,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a pointed right end (buffer); the parts list counts 2 pk 7437: 2A, 8A",
      "found": {
        "x": 2581,
        "y": 628,
        "width": 50,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2585,
      "y": 365,
      "width": 45,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.579,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a pointed right end (buffer); the parts list counts 2 pk 7437: 2A, 8A",
      "found": {
        "x": 2583,
        "y": 357,
        "width": 45,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 3063,
      "y": 632,
      "width": 46,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.695,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a pointed right end (buffer); the parts list counts 2 pk 7437: 2A, 8A",
      "found": {
        "x": 3062,
        "y": 630,
        "width": 47,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2587,
      "y": 460,
      "width": 45,
      "height": 55,
      "kind": "gate",
      "gate": "and",
      "code": "8A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.657,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a pointed right end (buffer); the parts list counts 2 pk 7437: 2A, 8A",
      "found": {
        "x": 2586,
        "y": 460,
        "width": 47,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 845,
      "y": 2185,
      "width": 43,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "10A",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "pin number 5 in front of a 10A inverter found as a gate"
    },
    {
      "source": 1,
      "x": 864,
      "y": 1037,
      "width": 36,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.525,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 863,
        "y": 1041,
        "width": 45,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 866,
      "y": 1723,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.563,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 870,
        "y": 1721,
        "width": 35,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 865,
      "y": 1514,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.517,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 867,
        "y": 1517,
        "width": 38,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 845,
      "y": 2068,
      "width": 43,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "pin number 3 in front of a 10A inverter found as a gate"
    },
    {
      "source": 1,
      "x": 1969,
      "y": 1865,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 1972,
        "y": 1867,
        "width": 36,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1970,
      "y": 1984,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.559,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 1972,
        "y": 1987,
        "width": 35,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 865,
      "y": 1245,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.588,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 866,
        "y": 1251,
        "width": 40,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1971,
      "y": 2074,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.566,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 1972,
        "y": 2076,
        "width": 36,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 3071,
      "y": 1792,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "16D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.643,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 1 pk 7400",
      "found": {
        "x": 3072,
        "y": 1799,
        "width": 35,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 864,
      "y": 553,
      "width": 31,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.557,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 866,
        "y": 555,
        "width": 34,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1968,
      "y": 1240,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.544,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 1971,
        "y": 1242,
        "width": 33,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 869,
      "y": 1990,
      "width": 31,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "10A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.542,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 871,
        "y": 1990,
        "width": 33,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1967,
      "y": 758,
      "width": 32,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.528,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 1970,
        "y": 762,
        "width": 33,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 3070,
      "y": 1881,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "16D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.58,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 1 pk 7400",
      "found": {
        "x": 3073,
        "y": 1880,
        "width": 30,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 1967,
      "y": 1120,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.545,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 1970,
        "y": 1123,
        "width": 33,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1967,
      "y": 1508,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.578,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 1970,
        "y": 1515,
        "width": 38,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 864,
      "y": 765,
      "width": 31,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.544,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 867,
        "y": 768,
        "width": 33,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2770,
      "y": 1766,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "18D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.66,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 1 pk 7402",
      "found": {
        "x": 2773,
        "y": 1768,
        "width": 33,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1971,
      "y": 2192,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.473,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 1972,
        "y": 2195,
        "width": 37,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1966,
      "y": 639,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.573,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 1970,
        "y": 643,
        "width": 32,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 865,
      "y": 1123,
      "width": 32,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.578,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 867,
        "y": 1127,
        "width": 32,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1965,
      "y": 549,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "10A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.536,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 1968,
        "y": 555,
        "width": 36,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2585,
      "y": 782,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.579,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 2588,
        "y": 787,
        "width": 36,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1966,
      "y": 1031,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.558,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 1969,
        "y": 1035,
        "width": 36,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 865,
      "y": 1603,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.591,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 869,
        "y": 1606,
        "width": 34,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 862,
      "y": 432,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.604,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 867,
        "y": 435,
        "width": 32,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 870,
      "y": 2198,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "10A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.577,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 872,
        "y": 2203,
        "width": 35,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 867,
      "y": 2079,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "10A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.508,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 871,
        "y": 2085,
        "width": 37,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 866,
      "y": 1870,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "10A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.584,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 870,
        "y": 1874,
        "width": 33,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1967,
      "y": 1598,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "15A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.64,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "position written 15A on the drawing (pins 1, 2), the only gate of 15A; box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 1971,
        "y": 1604,
        "width": 36,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1966,
      "y": 910,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.614,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 1970,
        "y": 914,
        "width": 33,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 863,
      "y": 915,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.55,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 867,
        "y": 918,
        "width": 32,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 864,
      "y": 1395,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.594,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 868,
        "y": 1401,
        "width": 35,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1967,
      "y": 1390,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.615,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 1971,
        "y": 1394,
        "width": 32,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2586,
      "y": 871,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.561,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 2589,
        "y": 876,
        "width": 34,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 862,
      "y": 645,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.573,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 867,
        "y": 649,
        "width": 31,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1964,
      "y": 429,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "10A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.608,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 1969,
        "y": 436,
        "width": 33,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1968,
      "y": 1719,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.651,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list counts 7 pk 7404: 4A, 6A, 10A, 12A, 14A, 15A, 16A",
      "found": {
        "x": 1972,
        "y": 1726,
        "width": 35,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 2920,
      "y": 1779,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "18D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.607,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 1 pk 7402",
      "found": {
        "x": 2924,
        "y": 1782,
        "width": 28,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 354,
      "y": 434,
      "width": 302,
      "height": 154,
      "kind": "chip",
      "code": "2B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "DM6305 PROM (the type is written in the first and last box of each column; the parts list counts 16 DM6305); no catalogue file for DM6305, type left empty"
    },
    {
      "source": 1,
      "x": 354,
      "y": 675,
      "width": 303,
      "height": 155,
      "kind": "chip",
      "code": "2C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "DM6305 PROM (the type is written in the first and last box of each column; the parts list counts 16 DM6305); no catalogue file for DM6305, type left empty"
    },
    {
      "source": 1,
      "x": 355,
      "y": 916,
      "width": 303,
      "height": 154,
      "kind": "chip",
      "code": "4B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "DM6305 PROM (the type is written in the first and last box of each column; the parts list counts 16 DM6305); no catalogue file for DM6305, type left empty"
    },
    {
      "source": 1,
      "x": 356,
      "y": 1155,
      "width": 303,
      "height": 154,
      "kind": "chip",
      "code": "4C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "DM6305 PROM (the type is written in the first and last box of each column; the parts list counts 16 DM6305); no catalogue file for DM6305, type left empty"
    },
    {
      "source": 1,
      "x": 357,
      "y": 1397,
      "width": 303,
      "height": 151,
      "kind": "chip",
      "code": "6B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "DM6305 PROM (the type is written in the first and last box of each column; the parts list counts 16 DM6305); no catalogue file for DM6305, type left empty"
    },
    {
      "source": 1,
      "x": 357,
      "y": 1635,
      "width": 304,
      "height": 152,
      "kind": "chip",
      "code": "6C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "DM6305 PROM (the type is written in the first and last box of each column; the parts list counts 16 DM6305); no catalogue file for DM6305, type left empty"
    },
    {
      "source": 1,
      "x": 360,
      "y": 1873,
      "width": 303,
      "height": 153,
      "kind": "chip",
      "code": "8B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "DM6305 PROM (the type is written in the first and last box of each column; the parts list counts 16 DM6305); no catalogue file for DM6305, type left empty"
    },
    {
      "source": 1,
      "x": 361,
      "y": 2110,
      "width": 303,
      "height": 152,
      "kind": "chip",
      "code": "8C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "DM6305 PROM (the type is written in the first and last box of each column; the parts list counts 16 DM6305); no catalogue file for DM6305, type left empty"
    },
    {
      "source": 1,
      "x": 1456,
      "y": 429,
      "width": 302,
      "height": 155,
      "kind": "chip",
      "code": "10B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "DM6305 PROM (the type is written in the first and last box of each column; the parts list counts 16 DM6305); no catalogue file for DM6305, type left empty"
    },
    {
      "source": 1,
      "x": 1458,
      "y": 670,
      "width": 301,
      "height": 155,
      "kind": "chip",
      "code": "10C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "DM6305 PROM (the type is written in the first and last box of each column; the parts list counts 16 DM6305); no catalogue file for DM6305, type left empty"
    },
    {
      "source": 1,
      "x": 1457,
      "y": 911,
      "width": 303,
      "height": 153,
      "kind": "chip",
      "code": "12B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "DM6305 PROM (the type is written in the first and last box of each column; the parts list counts 16 DM6305); no catalogue file for DM6305, type left empty"
    },
    {
      "source": 1,
      "x": 1458,
      "y": 1151,
      "width": 303,
      "height": 154,
      "kind": "chip",
      "code": "12C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "DM6305 PROM (the type is written in the first and last box of each column; the parts list counts 16 DM6305); no catalogue file for DM6305, type left empty"
    },
    {
      "source": 1,
      "x": 1459,
      "y": 1391,
      "width": 302,
      "height": 152,
      "kind": "chip",
      "code": "14B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "DM6305 PROM (the type is written in the first and last box of each column; the parts list counts 16 DM6305); no catalogue file for DM6305, type left empty"
    },
    {
      "source": 1,
      "x": 1461,
      "y": 1631,
      "width": 301,
      "height": 151,
      "kind": "chip",
      "code": "14C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "DM6305 PROM (the type is written in the first and last box of each column; the parts list counts 16 DM6305); no catalogue file for DM6305, type left empty"
    },
    {
      "source": 1,
      "x": 1461,
      "y": 1867,
      "width": 302,
      "height": 154,
      "kind": "chip",
      "code": "16B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "DM6305 PROM (the type is written in the first and last box of each column; the parts list counts 16 DM6305); no catalogue file for DM6305, type left empty"
    },
    {
      "source": 1,
      "x": 1463,
      "y": 2106,
      "width": 301,
      "height": 152,
      "kind": "chip",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "DM6305 PROM (the type is written in the first and last box of each column; the parts list counts 16 DM6305); no catalogue file for DM6305, type left empty"
    },
    {
      "source": 1,
      "x": 2590,
      "y": 1498,
      "width": 93,
      "height": 181,
      "kind": "chip",
      "code": "18A",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 18A (pins 1, 2, 4, 14, 15); no type written in the box, the parts list has 1 pk 74123"
    }
  ]
}
