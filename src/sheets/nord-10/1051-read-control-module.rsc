{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 11,
    "modified": "2027-01-02T01:17:01Z"
  },
  "sheet": {
    "id": "2A51",
    "title": "READ CONTROL MODULE",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 65
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list as printed (bottom middle of the page): 2 pk 7404, 2 7408, 2 7420, 2 7425, 1 7430, 2 7432, 1 7437, 2 74118, 2 74123, 1 7442, 1 74161, 3 74194, 4 DM8096 (8098), 2 DM8123, 2 DM8551, total 29 pk.\nsheet 1: 3B, 4A, 7A, 8B: tall boxes with the driver triangle; the type text in the dotted corner of each box cannot be read in this scan. The parts list has 4 DM8096 with (8098) in brackets after it; 8096 is written. The drawn pins (inputs 2,4,6,10,12,14, outputs 3,5,7,9,11,13, enables 1 and 15 joined) fit the 8096 catalogue file. OPEN: whether any of the four is an 8098.\nsheet 1: 11C, 10B: four-input box with a cross (NOR), pins 1,2,4,5 to 6 and 9,10,12,13 to 8 with pin 11 on its own line: fits 7425 of the list. 12B: box with the inverter triangle (AND), position 12 B written inside the box, pins 9,10 to 8, 12,13 to 11, 1,2 to 3: 7408 of the list. 2A, 7C: inverter boxes: 7404. 9D, 16C: four-input plain boxes, pins 1,2,4,5 to 6 and 9,10,12,13 to 8: 7420. 9C: eight-input plain box, pins 1,2,3,4,5,6,11,12 to 8: 7430. 9A, 11A: box with a cross and a half box (OR): 7432. 11D: pointed box with 11 D written inside, four gates (pins 1,2-3, 4,5-6, 9,10-8, 12,13-11): the one 7437 of the list.\nsheet 1: The parts list has 2 x 7408; the drawing shows one position only (12B, three gates). OPEN: the second 7408 is not on the page.\nsheet 1: 17D and 15D: each drawn as two boxes with 123 printed in the box; 74123 from the parts list (pins 1,2,3,4,13,14,15 and 9,10,11,12,5,6,7 fit the 74123 catalogue file).\nsheet 1: Circled numbers: the names printed at circles 6-55 are the card's own (FLAG 0, STAT 5, SET SUBFLAG 2 ...), not the I/O bus names of nord10-io-card-backplane, so no connector line is written.\nsheet 1: R-16C-1: the resistor under gate 16C prints 1k ohm and under it the two characters 25. OPEN: whether 25 is a badly drawn R5 (R1 to R4 are on the page). It is named after its place.\nsheet 1: Supply bars: R1 pin 1, R-16C-1 pin 1 (a T bar on top) and the far ends of R2, R3, R4 (a short cross bar) end in a bare bar with no text. No bar on this page carries a supply name, so these five pins are on the open line. No supply pins of the chips are drawn.\nsheet 1: The hand-written 8 on this page often looks like a 3 or a 2 (output of 9D lower gate, of 7C at input 9, of 9A at inputs 9,10). They are written 8: no other output pin fits the inputs printed at those gates. 9D.8, 7C.8 and 9A.8 are on the inferred line for that reason.\nsheet 1: MASK CLEAR FLAG at circle 29: no level digit is printed after the name.\nsheet 1: Circles at 14B: 76, 78 are clear; the circle at DR2 reads 80 or 90 and the one at DEQL reads 82 or 92. Circles 90 (BRBUSY) and 92 (BSTART) stand elsewhere on the page with no wire, so 80 and 82 are written; P.80 and P.82 are on the inferred line.\nsheet 1: Circles 88 BCOMPL, 90 BRBUSY, 92 BSTART (level digit 0 each) stand alone at the top of the page with no wire drawn to anything. The first digit of 88 is unclear (83 or 88); 88 is written because the three stand in a row 88, 90, 92: P.88 is on the inferred line.\nsheet 1: The circle at BERROR reads 36 or 86. Circle 36 is the STAT 11 input, so 86 is written; P.86 is on the inferred line.\nsheet 1: SU0 to SU7 are printed with no level digit. 11C pin 3 (the strobe of that 7425 half) is not drawn.\nsheet 1: The set inputs are drawn under one bracket SET SUBFLAG x with level digit 0 and the numbers 1, 2, 3 (5C) and 4, 5, 6, 7 (6B). Input 1 (5C pin 10) has no circle: its line ends open and is the diamond SET SUBFLAG 1 at gate 9A pin 8.\nsheet 1: The reset of 6B is printed CLEAR SUBFLAG 12-15 (level 0) although its outputs are SU4 to SU7; written as printed.\nsheet 1: 15A and 16B: pin 3 starts a rail down the left side with dots at pins 6, 13 and 10, ending in a ground symbol.\nsheet 1: 10B pin 11 is a short line under the gate with the name HIGH (no level digit).\nsheet 1: Circle 58 is printed SYSTEM CLEAR (level 0) on its left and a second short name above it that reads MCH or MCL with level 0. The net takes SYSTEM CLEAR.\nsheet 1: R1 (1k) hangs from a bare bar and its lower end is the diamond printed VB1/VB2; the pins on this page are printed VB2 (17D pins 3, 10, 11; 15D pins 10, 11; 14C pins 7, 10). The net is named VB2. No VB1 is used on the page.\nsheet 1: 17D first half: C1 100 pF from pin 14 to pin 15, R2 22k from pin 15 to a bar; the text ~0.8 us is printed beside it. Second half: C2 100 pF pin 6 to pin 7, R3 22k from pin 7 to a bar, ~0.8 us. 15D (the half at the bottom of the page): C3 100 pF pin 6 to pin 7, R4 22k from pin 7 to a bar, 0.8 us. Capacitor pin 1 = the end at the Cext pin (14 or 6), pin 2 = the end at the Rext/Cext pin; resistor pin 1 = the chip end.\nsheet 1: At 17D pin 2 the name SHIFT READ (level 0) has a small tilde-like mark above the word SHIFT; its meaning is not known.\nsheet 1: 17D pin 4 and 15D pin 5 are short stubs. The other half of 15D (top right of the page) is drawn with seven short stubs (pins 14, 15, 4, 2, 1, 13, 3) joined to nothing.\nsheet 1: The status inputs are drawn under brackets STATx with level digit 0 and the numbers 5 to 9 (7A) and 10 to 15 (8B); written STAT5~ to STAT15~.\nsheet 1: MDB circles: the row is 59, 61, 63, 65 (3B), 67 (4A pin 7), 69, 71, 73, 75, 77 (7A), 79, 81, 83, 85, 87, 89 (8B), every second number. The digits of 69, 81, 83, 85, 87 and 89 are damaged in the scan (they read 60, 31, 53, 35, 37, 69); they are written from their place in the row and are on the inferred line. The circles at STAT 8 and STAT 13 read 35 and 33; written 33 and 38 from the row 30 to 40, on the inferred line.\nsheet 1: 4A pins 9, 11, 13 end in diamonds MDB5, MDB6, MDB7 only; the circles 69, 71, 73 of those lines are drawn at 7A. Each of 3B, 7A, 8B outputs and 4A pin 7 has a dot joining its diamond and its circle.\nsheet 1: At each of 3B, 4A, 7A, 8B the enable line runs under the box to pin 1 with a dot and on to pin 15: pins 1 and 15 joined.\nsheet 1: Circle 44 is printed MODE4 (level 0) with (TAPE REVERS) under it. Its wire joins 11D pins 4 and 5 (two dots) and runs up to a diamond printed S1 (level 1); the 74194 pins 10 are printed S1 (level 1). One wire, two names: the net takes the name at the plug, MODE4~.\nsheet 1: The twelve outputs end in diamonds printed 00 to 11 under one bracket READ DATA x with level digit 1; written READ DATA 00 to READ DATA 11. Circles 5 and 4 are printed READ-DATA 00 and READ-DATA 11 with level 0 and (@TEST).\nsheet 1: 3D pin 7 runs right and down to the dot on the 04 line; 5D pin 7 the same to the dot on the 08 line. Each crosses the line that runs down from the dot on 03 (to 5D pin 2) and on 07 (to 7D pin 2) with no dot: not joined. The parallel inputs (pins 3, 4, 5, 6) of the three 74194 are not drawn.\nsheet 1: At 9A pin 12 the name DATAWORD MATCH is printed with no level digit that can be seen. The only DATAWORD MATCH on the page is the level 0 one from 9D pin 6; 9A.12 is joined to it and is on the inferred line.\nsheet 1: 9A pin 8 runs to a dot, from there up to circle 41 printed SET SUBFLAG 5 (level 0) and right to a diamond printed SET SUBFLAG 1 (level 0) with (SYNC FAIL). The net is named SET SUBFLAG 1~ and holds 5C pin 10 by that name. Circle 22, the input SET SUBFLAG 5 of latch 6B, is NOT the same wire on this card: it is kept apart as SET SUBFLAG 5~ (P.22, 6B.10).\nsheet 1: 9A pin 11 (SET FLAG 2, level 0, (DATAWORD)) ends at a circle whose number reads 43 or 48: OPEN, the plug pin is left out. 11A pin 6 ends at a circle that reads 46 or 48, printed SET FLAG 4 (SYNCWORD 1...) with the rest cut off by the page edge: OPEN, plug pin left out, net named 11A_6. 11A pin 3 ends at circle 49 printed SET FLAG 3 (SYNCWORD 0...), the level digit cut off by the page edge: net named 11A_3.\nsheet 1: 11D pin 11 is printed SET READ-WORD (level 1) at its diamond and SET READWORD (level 1) at 3C pin 7 and 13A pin 7.\nsheet 1: 16C left gate: its four inputs are a stack of small boxes numbered 9 (above the top line), 10, 12, 13, joined by one line down their left side with dots; the wire from 14C pin 12 ends on that line. All four inputs are on 14C_12.\nsheet 1: 3C and 13A: pin 15 runs to a ground symbol drawn on its side; pins 9 and 10 are joined (dot) to a ground symbol; pins 1 and 2 are joined (dot) on the SENS DATA line. The inputs are printed 01, 02, 03, 04 (3C) and 07, 08, 09, 10 (13A) under brackets READ DATA with level digit 1.\nPins drawn as unconnected stubs: 14C.15 15D.1 15D.13 15D.14 15D.15 15D.2 15D.3 15D.4 15D.5 17D.4\nOPEN, pins not settled from the drawing (left out of every net): R-16C-1.1 R1.1 R2.2 R3.2 R4.2"
  },
  "parts": [
    {
      "ref": "13A",
      "type": "8551",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "74118",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3C",
      "type": "8551",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "8123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "8123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "74118",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "7442",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15D",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "8096",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "8096",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "8096",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "8096",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "7425",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "7437",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11A",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11C",
      "type": "7425",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9D",
      "type": "7420",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9C",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7C",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "7420",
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
      "ref": "17D",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3D",
      "type": "74194",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "74194",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7D",
      "type": "74194",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "C1",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C2",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C3",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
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
      "ref": "R1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R2",
      "type": "R",
      "confidence": "read",
      "value": "22KOHM",
      "page": "1"
    },
    {
      "ref": "R3",
      "type": "R",
      "confidence": "read",
      "value": "22KOHM",
      "page": "1"
    },
    {
      "ref": "R4",
      "type": "R",
      "confidence": "read",
      "value": "22KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "11C/6",
      "part": "11C",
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
      "id": "10B/8",
      "part": "10B",
      "kind": "nor",
      "inputs": [
        9,
        10,
        12,
        13
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12B/8",
      "part": "12B",
      "kind": "and",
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
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "12B/3",
      "part": "12B",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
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
      "id": "7C/2",
      "part": "7C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "7C/4",
      "part": "7C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "7C/6",
      "part": "7C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "7C/8",
      "part": "7C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "7C/10",
      "part": "7C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "7C/12",
      "part": "7C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "9D/6",
      "part": "9D",
      "kind": "nand",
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
      "id": "9D/8",
      "part": "9D",
      "kind": "nand",
      "inputs": [
        9,
        10,
        12,
        13
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "16C/8",
      "part": "16C",
      "kind": "nand",
      "inputs": [
        9,
        10,
        12,
        13
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "16C/6",
      "part": "16C",
      "kind": "nand",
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
      "id": "9C/8",
      "part": "9C",
      "kind": "nand",
      "inputs": [
        1,
        2,
        3,
        4,
        5,
        6,
        11,
        12
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "9A/8",
      "part": "9A",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "9A/3",
      "part": "9A",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "9A/11",
      "part": "9A",
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "9A/6",
      "part": "9A",
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11A/3",
      "part": "11A",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "11A/6",
      "part": "11A",
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11D/8",
      "part": "11D",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11D/11",
      "part": "11D",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "11D/3",
      "part": "11D",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "11D/6",
      "part": "11D",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "DR0",
      "active": "high",
      "pins": [
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "14B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DR1",
      "active": "high",
      "pins": [
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "14B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DR2",
      "active": "high",
      "pins": [
        {
          "at": "P.80",
          "confidence": "inferred"
        },
        {
          "at": "14B.13",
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
          "at": "P.82",
          "confidence": "inferred"
        },
        {
          "at": "14B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LOAD WRITE WORD",
      "active": "low",
      "printed": "LOAD WRITE WORD~",
      "pins": [
        {
          "at": "14B.2",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SENS DATA",
      "active": "low",
      "printed": "SENS DATA~",
      "pins": [
        {
          "at": "14B.3",
          "confidence": "read"
        },
        {
          "at": "12B.10",
          "confidence": "read"
        },
        {
          "at": "3C.1",
          "confidence": "read"
        },
        {
          "at": "3C.2",
          "confidence": "read"
        },
        {
          "at": "13A.1",
          "confidence": "read"
        },
        {
          "at": "13A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LOAD MODUS",
      "active": "low",
      "printed": "LOAD MODUS~",
      "pins": [
        {
          "at": "14B.4",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SENS STAT",
      "active": "low",
      "printed": "SENS STAT~",
      "pins": [
        {
          "at": "14B.5",
          "confidence": "read"
        },
        {
          "at": "7A.1",
          "confidence": "read"
        },
        {
          "at": "7A.15",
          "confidence": "read"
        },
        {
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "8B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LOAD CONTROL W",
      "active": "low",
      "printed": "LOAD CONTROL W~",
      "pins": [
        {
          "at": "14B.6",
          "confidence": "read"
        },
        {
          "at": "P.28",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SENS FLAG",
      "active": "low",
      "printed": "SENS FLAG~",
      "pins": [
        {
          "at": "14B.7",
          "confidence": "read"
        },
        {
          "at": "12B.9",
          "confidence": "read"
        },
        {
          "at": "15A.1",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        },
        {
          "at": "3B.1",
          "confidence": "read"
        },
        {
          "at": "3B.15",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        },
        {
          "at": "4A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MASK CLEAR FLAG",
      "active": "high",
      "pins": [
        {
          "at": "14B.9",
          "confidence": "read"
        },
        {
          "at": "P.29",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BCOMPL",
      "active": "low",
      "printed": "BCOMPL~",
      "pins": [
        {
          "at": "P.88",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "BRBUSY",
      "active": "low",
      "printed": "BRBUSY~",
      "pins": [
        {
          "at": "P.90",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSTART",
      "active": "low",
      "printed": "BSTART~",
      "pins": [
        {
          "at": "P.92",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BERROR",
      "active": "low",
      "printed": "BERROR~",
      "pins": [
        {
          "at": "11C.6",
          "confidence": "read"
        },
        {
          "at": "P.86",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "SU0",
      "active": "high",
      "pins": [
        {
          "at": "5C.5",
          "confidence": "read"
        },
        {
          "at": "11C.5",
          "confidence": "read"
        },
        {
          "at": "15A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SU1",
      "active": "high",
      "pins": [
        {
          "at": "5C.11",
          "confidence": "read"
        },
        {
          "at": "11C.4",
          "confidence": "read"
        },
        {
          "at": "15A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SU2",
      "active": "high",
      "pins": [
        {
          "at": "5C.13",
          "confidence": "read"
        },
        {
          "at": "15A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SU3",
      "active": "high",
      "pins": [
        {
          "at": "5C.14",
          "confidence": "read"
        },
        {
          "at": "15A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SU4",
      "active": "high",
      "pins": [
        {
          "at": "6B.5",
          "confidence": "read"
        },
        {
          "at": "11C.1",
          "confidence": "read"
        },
        {
          "at": "16B.2",
          "confidence": "read"
        },
        {
          "at": "10B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SU5",
      "active": "high",
      "pins": [
        {
          "at": "6B.11",
          "confidence": "read"
        },
        {
          "at": "11C.2",
          "confidence": "read"
        },
        {
          "at": "16B.5",
          "confidence": "read"
        },
        {
          "at": "10B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SU6",
      "active": "high",
      "pins": [
        {
          "at": "6B.13",
          "confidence": "read"
        },
        {
          "at": "16B.14",
          "confidence": "read"
        },
        {
          "at": "10B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SU7",
      "active": "high",
      "pins": [
        {
          "at": "6B.14",
          "confidence": "read"
        },
        {
          "at": "16B.11",
          "confidence": "read"
        },
        {
          "at": "10B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SFLSD",
      "active": "low",
      "printed": "SFLSD~",
      "pins": [
        {
          "at": "12B.8",
          "confidence": "read"
        },
        {
          "at": "15A.15",
          "confidence": "read"
        },
        {
          "at": "16B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLEAR SUBFLAG 0-3",
      "active": "low",
      "printed": "CLEAR SUBFLAG 0-3~",
      "pins": [
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "5C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ FAIL",
      "active": "low",
      "printed": "READ FAIL~",
      "pins": [
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "5C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SET SUBFLAG 2",
      "active": "low",
      "printed": "SET SUBFLAG 2~",
      "pins": [
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "5C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SET SUBFLAG 3",
      "active": "low",
      "printed": "SET SUBFLAG 3~",
      "pins": [
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "5C.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLEAR SUBFLAG 12-15",
      "active": "low",
      "printed": "CLEAR SUBFLAG 12-15~",
      "pins": [
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SET SUBFLAG 4",
      "active": "low",
      "printed": "SET SUBFLAG 4~",
      "pins": [
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "6B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SET SUBFLAG 5",
      "active": "low",
      "printed": "SET SUBFLAG 5~",
      "pins": [
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "6B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SET SUBFLAG 6",
      "active": "low",
      "printed": "SET SUBFLAG 6~",
      "pins": [
        {
          "at": "P.23",
          "confidence": "read"
        },
        {
          "at": "6B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SET SUBFLAG 7",
      "active": "low",
      "printed": "SET SUBFLAG 7~",
      "pins": [
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "6B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "15A.3",
          "confidence": "read"
        },
        {
          "at": "15A.6",
          "confidence": "read"
        },
        {
          "at": "15A.13",
          "confidence": "read"
        },
        {
          "at": "15A.10",
          "confidence": "read"
        },
        {
          "at": "16B.3",
          "confidence": "read"
        },
        {
          "at": "16B.6",
          "confidence": "read"
        },
        {
          "at": "16B.13",
          "confidence": "read"
        },
        {
          "at": "16B.10",
          "confidence": "read"
        },
        {
          "at": "17D.1",
          "confidence": "read"
        },
        {
          "at": "14C.3",
          "confidence": "read"
        },
        {
          "at": "14C.4",
          "confidence": "read"
        },
        {
          "at": "14C.5",
          "confidence": "read"
        },
        {
          "at": "14C.6",
          "confidence": "read"
        },
        {
          "at": "3C.15",
          "confidence": "read"
        },
        {
          "at": "3C.9",
          "confidence": "read"
        },
        {
          "at": "3C.10",
          "confidence": "read"
        },
        {
          "at": "13A.15",
          "confidence": "read"
        },
        {
          "at": "13A.9",
          "confidence": "read"
        },
        {
          "at": "13A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB8",
      "active": "high",
      "pins": [
        {
          "at": "15A.4",
          "confidence": "read"
        },
        {
          "at": "7A.11",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB9",
      "active": "high",
      "pins": [
        {
          "at": "15A.7",
          "confidence": "read"
        },
        {
          "at": "7A.13",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB10",
      "active": "high",
      "pins": [
        {
          "at": "15A.12",
          "confidence": "read"
        },
        {
          "at": "8B.3",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB11",
      "active": "high",
      "pins": [
        {
          "at": "15A.9",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "MDB12",
      "active": "high",
      "pins": [
        {
          "at": "16B.4",
          "confidence": "read"
        },
        {
          "at": "8B.7",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "MDB13",
      "active": "high",
      "pins": [
        {
          "at": "16B.7",
          "confidence": "read"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "MDB14",
      "active": "high",
      "pins": [
        {
          "at": "16B.12",
          "confidence": "read"
        },
        {
          "at": "8B.11",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "MDB15",
      "active": "high",
      "pins": [
        {
          "at": "16B.9",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        },
        {
          "at": "P.89",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "SET FLAG 6",
      "active": "low",
      "printed": "SET FLAG 6~",
      "pins": [
        {
          "at": "10B.8",
          "confidence": "read"
        },
        {
          "at": "P.42",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HIGH",
      "active": "high",
      "pins": [
        {
          "at": "10B.11",
          "confidence": "read"
        },
        {
          "at": "R-16C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SYSTEM CLEAR",
      "active": "low",
      "printed": "SYSTEM CLEAR~",
      "pins": [
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ-CLEAR",
      "active": "low",
      "printed": "READ-CLEAR~",
      "pins": [
        {
          "at": "12B.11",
          "confidence": "read"
        },
        {
          "at": "3D.1",
          "confidence": "read"
        },
        {
          "at": "5D.1",
          "confidence": "read"
        },
        {
          "at": "7D.1",
          "confidence": "read"
        },
        {
          "at": "14C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SHIFT READ",
      "active": "low",
      "printed": "SHIFT READ~",
      "pins": [
        {
          "at": "17D.2",
          "confidence": "read"
        },
        {
          "at": "15D.12",
          "confidence": "read"
        },
        {
          "at": "3D.11",
          "confidence": "read"
        },
        {
          "at": "5D.11",
          "confidence": "read"
        },
        {
          "at": "7D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VB2",
      "active": "high",
      "pins": [
        {
          "at": "17D.3",
          "confidence": "read"
        },
        {
          "at": "17D.10",
          "confidence": "read"
        },
        {
          "at": "17D.11",
          "confidence": "read"
        },
        {
          "at": "15D.10",
          "confidence": "read"
        },
        {
          "at": "15D.11",
          "confidence": "read"
        },
        {
          "at": "R1.2",
          "confidence": "read"
        },
        {
          "at": "14C.7",
          "confidence": "read"
        },
        {
          "at": "14C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17D_14",
      "active": "none",
      "pins": [
        {
          "at": "17D.14",
          "confidence": "read"
        },
        {
          "at": "C1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17D_15",
      "active": "none",
      "pins": [
        {
          "at": "17D.15",
          "confidence": "read"
        },
        {
          "at": "C1.2",
          "confidence": "read"
        },
        {
          "at": "R2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17D_13",
      "active": "none",
      "pins": [
        {
          "at": "17D.13",
          "confidence": "read"
        },
        {
          "at": "17D.9",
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
          "at": "C2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17D_7",
      "active": "none",
      "pins": [
        {
          "at": "17D.7",
          "confidence": "read"
        },
        {
          "at": "C2.2",
          "confidence": "read"
        },
        {
          "at": "R3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ-BIT CLOCK",
      "active": "low",
      "printed": "READ-BIT CLOCK~",
      "pins": [
        {
          "at": "17D.12",
          "confidence": "read"
        },
        {
          "at": "9A.2",
          "confidence": "read"
        },
        {
          "at": "9A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ-BIT CLOCK",
      "active": "high",
      "pins": [
        {
          "at": "17D.5",
          "confidence": "read"
        },
        {
          "at": "11D.1",
          "confidence": "read"
        },
        {
          "at": "11D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15D_6",
      "active": "none",
      "pins": [
        {
          "at": "15D.6",
          "confidence": "read"
        },
        {
          "at": "C3.1",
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
          "at": "C3.2",
          "confidence": "read"
        },
        {
          "at": "R4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ BIT AVAIL",
      "active": "low",
      "printed": "READ BIT AVAIL~",
      "pins": [
        {
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "15D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG 0",
      "active": "low",
      "printed": "FLAG 0~",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "3B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG 1",
      "active": "low",
      "printed": "FLAG 1~",
      "pins": [
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "3B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG 2",
      "active": "low",
      "printed": "FLAG 2~",
      "pins": [
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "3B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG 3",
      "active": "low",
      "printed": "FLAG 3~",
      "pins": [
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "3B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG 4",
      "active": "low",
      "printed": "FLAG 4~",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "4A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG 5",
      "active": "low",
      "printed": "FLAG 5~",
      "pins": [
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG 6",
      "active": "low",
      "printed": "FLAG 6~",
      "pins": [
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLAG 7",
      "active": "low",
      "printed": "FLAG 7~",
      "pins": [
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "4A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STAT5",
      "active": "low",
      "printed": "STAT5~",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "7A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STAT6",
      "active": "low",
      "printed": "STAT6~",
      "pins": [
        {
          "at": "P.31",
          "confidence": "read"
        },
        {
          "at": "7A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STAT7",
      "active": "low",
      "printed": "STAT7~",
      "pins": [
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "7A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STAT8",
      "active": "low",
      "printed": "STAT8~",
      "pins": [
        {
          "at": "P.33",
          "confidence": "inferred"
        },
        {
          "at": "7A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STAT9",
      "active": "low",
      "printed": "STAT9~",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "7A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STAT10",
      "active": "low",
      "printed": "STAT10~",
      "pins": [
        {
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "8B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STAT11",
      "active": "low",
      "printed": "STAT11~",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "8B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STAT12",
      "active": "low",
      "printed": "STAT12~",
      "pins": [
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "8B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STAT13",
      "active": "low",
      "printed": "STAT13~",
      "pins": [
        {
          "at": "P.38",
          "confidence": "inferred"
        },
        {
          "at": "8B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STAT14",
      "active": "low",
      "printed": "STAT14~",
      "pins": [
        {
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "8B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STAT15",
      "active": "low",
      "printed": "STAT15~",
      "pins": [
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "8B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB0",
      "active": "high",
      "pins": [
        {
          "at": "3B.7",
          "confidence": "read"
        },
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "3C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB1",
      "active": "high",
      "pins": [
        {
          "at": "3B.9",
          "confidence": "read"
        },
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "3C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB2",
      "active": "high",
      "pins": [
        {
          "at": "3B.11",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "3C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB3",
      "active": "high",
      "pins": [
        {
          "at": "3B.13",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "3C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB4",
      "active": "high",
      "pins": [
        {
          "at": "4A.7",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        },
        {
          "at": "13A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB5",
      "active": "high",
      "pins": [
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "7A.5",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "inferred"
        },
        {
          "at": "13A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB6",
      "active": "high",
      "pins": [
        {
          "at": "4A.11",
          "confidence": "read"
        },
        {
          "at": "7A.7",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "13A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB7",
      "active": "high",
      "pins": [
        {
          "at": "4A.13",
          "confidence": "read"
        },
        {
          "at": "7A.9",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "13A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ-BIT",
      "active": "low",
      "printed": "READ-BIT~",
      "pins": [
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ-BIT",
      "active": "high",
      "pins": [
        {
          "at": "2A.2",
          "confidence": "read"
        },
        {
          "at": "3D.2",
          "confidence": "read"
        },
        {
          "at": "7D.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MODE4",
      "active": "low",
      "printed": "MODE4~",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "11D.4",
          "confidence": "read"
        },
        {
          "at": "11D.5",
          "confidence": "read"
        },
        {
          "at": "3D.10",
          "confidence": "read"
        },
        {
          "at": "5D.10",
          "confidence": "read"
        },
        {
          "at": "7D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S0",
      "active": "high",
      "pins": [
        {
          "at": "11D.6",
          "confidence": "read"
        },
        {
          "at": "3D.9",
          "confidence": "read"
        },
        {
          "at": "5D.9",
          "confidence": "read"
        },
        {
          "at": "7D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ DATA 00",
      "active": "high",
      "pins": [
        {
          "at": "3D.15",
          "confidence": "read"
        },
        {
          "at": "2A.5",
          "confidence": "read"
        },
        {
          "at": "9D.1",
          "confidence": "read"
        },
        {
          "at": "9C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ DATA 01",
      "active": "high",
      "pins": [
        {
          "at": "3D.14",
          "confidence": "read"
        },
        {
          "at": "9D.13",
          "confidence": "read"
        },
        {
          "at": "3C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ DATA 02",
      "active": "high",
      "pins": [
        {
          "at": "3D.13",
          "confidence": "read"
        },
        {
          "at": "9D.12",
          "confidence": "read"
        },
        {
          "at": "3C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ DATA 03",
      "active": "high",
      "pins": [
        {
          "at": "3D.12",
          "confidence": "read"
        },
        {
          "at": "5D.2",
          "confidence": "read"
        },
        {
          "at": "9D.10",
          "confidence": "read"
        },
        {
          "at": "3C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ DATA 04",
      "active": "high",
      "pins": [
        {
          "at": "5D.15",
          "confidence": "read"
        },
        {
          "at": "3D.7",
          "confidence": "read"
        },
        {
          "at": "9D.9",
          "confidence": "read"
        },
        {
          "at": "3C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ DATA 05",
      "active": "high",
      "pins": [
        {
          "at": "5D.14",
          "confidence": "read"
        },
        {
          "at": "9D.2",
          "confidence": "read"
        },
        {
          "at": "9C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ DATA 06",
      "active": "high",
      "pins": [
        {
          "at": "5D.13",
          "confidence": "read"
        },
        {
          "at": "9D.4",
          "confidence": "read"
        },
        {
          "at": "7C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ DATA 07",
      "active": "high",
      "pins": [
        {
          "at": "5D.12",
          "confidence": "read"
        },
        {
          "at": "7D.2",
          "confidence": "read"
        },
        {
          "at": "7C.3",
          "confidence": "read"
        },
        {
          "at": "13A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ DATA 08",
      "active": "high",
      "pins": [
        {
          "at": "7D.15",
          "confidence": "read"
        },
        {
          "at": "5D.7",
          "confidence": "read"
        },
        {
          "at": "7C.5",
          "confidence": "read"
        },
        {
          "at": "13A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ DATA 09",
      "active": "high",
      "pins": [
        {
          "at": "7D.14",
          "confidence": "read"
        },
        {
          "at": "7C.9",
          "confidence": "read"
        },
        {
          "at": "13A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ DATA 10",
      "active": "high",
      "pins": [
        {
          "at": "7D.13",
          "confidence": "read"
        },
        {
          "at": "7C.11",
          "confidence": "read"
        },
        {
          "at": "13A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ DATA 11",
      "active": "high",
      "pins": [
        {
          "at": "7D.12",
          "confidence": "read"
        },
        {
          "at": "2A.3",
          "confidence": "read"
        },
        {
          "at": "9D.5",
          "confidence": "read"
        },
        {
          "at": "9C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ-DATA 00",
      "active": "low",
      "printed": "READ-DATA 00~",
      "pins": [
        {
          "at": "2A.6",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ-DATA 11",
      "active": "low",
      "printed": "READ-DATA 11~",
      "pins": [
        {
          "at": "2A.4",
          "confidence": "read"
        },
        {
          "at": "P.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_2",
      "active": "none",
      "pins": [
        {
          "at": "7C.2",
          "confidence": "read"
        },
        {
          "at": "9C.1",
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
          "at": "9C.3",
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
          "at": "9C.5",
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
          "confidence": "inferred"
        },
        {
          "at": "9C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_10",
      "active": "none",
      "pins": [
        {
          "at": "7C.10",
          "confidence": "read"
        },
        {
          "at": "9C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DATAWORD MATCH",
      "active": "low",
      "printed": "DATAWORD MATCH~",
      "pins": [
        {
          "at": "9D.6",
          "confidence": "read"
        },
        {
          "at": "11D.9",
          "confidence": "read"
        },
        {
          "at": "9A.12",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "SYNCWORD MATCH",
      "active": "low",
      "printed": "SYNCWORD MATCH~",
      "pins": [
        {
          "at": "9C.8",
          "confidence": "read"
        },
        {
          "at": "11D.10",
          "confidence": "read"
        },
        {
          "at": "9A.5",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SYNCWORD 15",
      "active": "low",
      "printed": "SYNCWORD 15~",
      "pins": [
        {
          "at": "9D.8",
          "confidence": "inferred"
        },
        {
          "at": "7C.13",
          "confidence": "read"
        },
        {
          "at": "11A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SYNCWORD 15",
      "active": "high",
      "pins": [
        {
          "at": "7C.12",
          "confidence": "read"
        },
        {
          "at": "11A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STATE 11",
      "active": "low",
      "printed": "STATE 11~",
      "pins": [
        {
          "at": "16C.6",
          "confidence": "read"
        },
        {
          "at": "9A.1",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_8",
      "active": "none",
      "pins": [
        {
          "at": "11D.8",
          "confidence": "read"
        },
        {
          "at": "9A.9",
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
          "at": "9A.10",
          "confidence": "read"
        },
        {
          "at": "9A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SET SUBFLAG 1",
      "active": "low",
      "printed": "SET SUBFLAG 1~",
      "pins": [
        {
          "at": "9A.8",
          "confidence": "inferred"
        },
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "5C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SET FLAG 2",
      "active": "low",
      "printed": "SET FLAG 2~",
      "pins": [
        {
          "at": "9A.11",
          "confidence": "read"
        },
        {
          "at": "11D.12",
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
          "at": "11A.1",
          "confidence": "read"
        },
        {
          "at": "11A.4",
          "confidence": "read"
        },
        {
          "at": "11D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SET READWORD",
      "active": "high",
      "pins": [
        {
          "at": "11D.11",
          "confidence": "read"
        },
        {
          "at": "3C.7",
          "confidence": "read"
        },
        {
          "at": "13A.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11A_3",
      "active": "none",
      "pins": [
        {
          "at": "11A.3",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11A_6",
      "active": "none",
      "pins": [
        {
          "at": "11A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_3",
      "active": "none",
      "pins": [
        {
          "at": "12B.3",
          "confidence": "read"
        },
        {
          "at": "14C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_3",
      "active": "none",
      "pins": [
        {
          "at": "11D.3",
          "confidence": "read"
        },
        {
          "at": "14C.2",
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
          "at": "16C.2",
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
          "at": "16C.4",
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
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "16C.10",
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
      "name": "14C_11",
      "active": "none",
      "pins": [
        {
          "at": "14C.11",
          "confidence": "read"
        },
        {
          "at": "16C.5",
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
          "at": "16C.1",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1051",
    "partNumber": "322050",
    "title": "Read Control Module",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "SMD read control module.",
    "printVersion": "A",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "A",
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
    "releaseDate": "01. Jan. 1981",
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1051-read-control-module-files/sources/2A51-p65.png",
      "title": "2A51 READ CONTROL MODULE (book page 65)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 65,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "READ CONTROL MODULE",
      "source": 1,
      "sheetNumber": "2A51"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 3199,
      "y": 1273,
      "width": 126,
      "height": 333,
      "kind": "chip",
      "ref": "13A",
      "by": "tool",
      "score": 0.778
    },
    {
      "source": 1,
      "x": 325,
      "y": 964,
      "width": 96,
      "height": 357,
      "kind": "chip",
      "ref": "5C",
      "by": "tool",
      "score": 0.915
    },
    {
      "source": 1,
      "x": 2649,
      "y": 1277,
      "width": 125,
      "height": 332,
      "kind": "chip",
      "ref": "3C",
      "by": "tool",
      "score": 0.777
    },
    {
      "source": 1,
      "x": 723,
      "y": 961,
      "width": 95,
      "height": 360,
      "kind": "chip",
      "ref": "15A",
      "by": "tool",
      "score": 0.905
    },
    {
      "source": 1,
      "x": 1984,
      "y": 1519,
      "width": 94,
      "height": 360,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0.776
    },
    {
      "source": 1,
      "x": 723,
      "y": 1437,
      "width": 96,
      "height": 361,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0.942
    },
    {
      "source": 1,
      "x": 326,
      "y": 1437,
      "width": 95,
      "height": 362,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.855
    },
    {
      "source": 1,
      "x": 324,
      "y": 366,
      "width": 96,
      "height": 332,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0.89
    },
    {
      "source": 1,
      "x": 1267,
      "y": 2120,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "ref": "15D",
      "by": "tool",
      "score": 0.532
    },
    {
      "source": 1,
      "x": 3196,
      "y": 441,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "ref": "15D",
      "by": "tool",
      "score": 0.336
    },
    {
      "source": 1,
      "x": 1296,
      "y": 153,
      "width": 63,
      "height": 363,
      "kind": "chip",
      "ref": "3B",
      "by": "tool",
      "score": 0.908
    },
    {
      "source": 1,
      "x": 1297,
      "y": 1107,
      "width": 61,
      "height": 347,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0.728
    },
    {
      "source": 1,
      "x": 1296,
      "y": 1583,
      "width": 63,
      "height": 363,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0.728
    },
    {
      "source": 1,
      "x": 1297,
      "y": 631,
      "width": 62,
      "height": 361,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.915
    },
    {
      "source": 1,
      "x": 3108,
      "y": 1750,
      "width": 34,
      "height": 123,
      "kind": "gate",
      "ref": "10B",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.336
    },
    {
      "source": 1,
      "x": 3235,
      "y": 898,
      "width": 70,
      "height": 67,
      "kind": "gate",
      "ref": "11D",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.54
    },
    {
      "source": 1,
      "x": 1834,
      "y": 1848,
      "width": 66,
      "height": 62,
      "kind": "gate",
      "ref": "11D",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.653
    },
    {
      "source": 1,
      "x": 1804,
      "y": 2163,
      "width": 49,
      "height": 66,
      "kind": "gate",
      "ref": "11D",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.456
    },
    {
      "source": 1,
      "x": 2837,
      "y": 738,
      "width": 56,
      "height": 61,
      "kind": "gate",
      "ref": "11D",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.496
    },
    {
      "source": 1,
      "x": 3177,
      "y": 1005,
      "width": 63,
      "height": 61,
      "kind": "gate",
      "ref": "11A",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.39
    },
    {
      "source": 1,
      "x": 3177,
      "y": 1094,
      "width": 63,
      "height": 61,
      "kind": "gate",
      "ref": "11A",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.405
    },
    {
      "source": 1,
      "x": 326,
      "y": 784,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "ref": "12B",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.582
    },
    {
      "source": 1,
      "x": 325,
      "y": 1885,
      "width": 66,
      "height": 63,
      "kind": "gate",
      "ref": "12B",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.571
    },
    {
      "source": 1,
      "x": 1834,
      "y": 1758,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "ref": "12B",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.36
    },
    {
      "source": 1,
      "x": 2960,
      "y": 719,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "9A",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.405
    },
    {
      "source": 1,
      "x": 2837,
      "y": 827,
      "width": 66,
      "height": 63,
      "kind": "gate",
      "ref": "9A",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.326
    },
    {
      "source": 1,
      "x": 2839,
      "y": 947,
      "width": 64,
      "height": 62,
      "kind": "gate",
      "ref": "9A",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.337
    },
    {
      "source": 1,
      "x": 3115,
      "y": 807,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "9A",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.598
    },
    {
      "source": 1,
      "x": 325,
      "y": 157,
      "width": 34,
      "height": 122,
      "kind": "gate",
      "ref": "11C",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.414
    },
    {
      "source": 1,
      "x": 2406,
      "y": 1061,
      "width": 34,
      "height": 101,
      "kind": "gate",
      "ref": "9D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.321
    },
    {
      "source": 1,
      "x": 2405,
      "y": 299,
      "width": 35,
      "height": 120,
      "kind": "gate",
      "ref": "9D",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2648,
      "y": 446,
      "width": 34,
      "height": 241,
      "kind": "gate",
      "ref": "9C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.501
    },
    {
      "source": 1,
      "x": 2406,
      "y": 835,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "ref": "7C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.714
    },
    {
      "source": 1,
      "x": 2406,
      "y": 924,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "ref": "7C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.686
    },
    {
      "source": 1,
      "x": 2528,
      "y": 1073,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "ref": "7C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.507
    },
    {
      "source": 1,
      "x": 2406,
      "y": 745,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "ref": "7C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.637
    },
    {
      "source": 1,
      "x": 2407,
      "y": 566,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "ref": "7C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.591
    },
    {
      "source": 1,
      "x": 2406,
      "y": 655,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "7C",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.544
    },
    {
      "source": 1,
      "x": 2316,
      "y": 1592,
      "width": 34,
      "height": 122,
      "kind": "gate",
      "ref": "16C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.419
    },
    {
      "source": 1,
      "x": 2164,
      "y": 1608,
      "width": 35,
      "height": 122,
      "kind": "gate",
      "ref": "16C",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1984,
      "y": 2268,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "ref": "2A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.651
    },
    {
      "source": 1,
      "x": 2074,
      "y": 166,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "ref": "2A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.625
    },
    {
      "source": 1,
      "x": 2074,
      "y": 1326,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "2A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.557
    },
    {
      "source": 1,
      "x": 330,
      "y": 2124,
      "width": 96,
      "height": 184,
      "kind": "chip",
      "ref": "17D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 605,
      "y": 2123,
      "width": 96,
      "height": 183,
      "kind": "chip",
      "ref": "17D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1864,
      "y": 240,
      "width": 125,
      "height": 244,
      "kind": "chip",
      "ref": "3D",
      "by": "tool",
      "score": 0.902
    },
    {
      "source": 1,
      "x": 1864,
      "y": 659,
      "width": 123,
      "height": 242,
      "kind": "chip",
      "ref": "5D",
      "by": "tool",
      "score": 0.838
    },
    {
      "source": 1,
      "x": 1863,
      "y": 1077,
      "width": 124,
      "height": 224,
      "kind": "chip",
      "ref": "7D",
      "by": "tool",
      "score": 0.848
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 65,
        "sheetNumber": "2A51",
        "revision": "1051",
        "title": "READ CONTROL MODULE",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322050-1.jpg",
        "catalogueFile": "322050/322050-Component Side - PCB Version A.jpg",
        "side": "component",
        "version": "A",
        "caption": "Component side, PCB version A"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322050-2.jpg",
        "catalogueFile": "322050/322050-Solder Side - PCB Version A.jpg",
        "side": "solder",
        "version": "A",
        "caption": "Solder side, PCB version A"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322050.html",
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
      "x": 3199,
      "y": 1273,
      "width": 126,
      "height": 333,
      "kind": "chip",
      "code": "13A",
      "type": "8551",
      "readBy": "a person, 2026-12-24",
      "score": 0.778,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "DM8551 written in the box",
      "found": {
        "x": 3208,
        "y": 1217,
        "width": 115,
        "height": 442
      }
    },
    {
      "source": 1,
      "x": 325,
      "y": 964,
      "width": 96,
      "height": 357,
      "kind": "chip",
      "code": "5C",
      "type": "74118",
      "score": 0.915,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74118 written in the box",
      "found": {
        "x": 325,
        "y": 890,
        "width": 99,
        "height": 513
      }
    },
    {
      "source": 1,
      "x": 2649,
      "y": 1277,
      "width": 125,
      "height": 332,
      "kind": "chip",
      "code": "3C",
      "type": "8551",
      "readBy": "a person, 2026-12-24",
      "score": 0.777,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "DM8551 written in the box",
      "found": {
        "x": 2652,
        "y": 1247,
        "width": 124,
        "height": 391
      }
    },
    {
      "source": 1,
      "x": 723,
      "y": 961,
      "width": 95,
      "height": 360,
      "kind": "chip",
      "code": "15A",
      "type": "8123",
      "readBy": "a person, 2026-12-24",
      "score": 0.905,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "DM 8123 written in the box",
      "found": {
        "x": 726,
        "y": 905,
        "width": 95,
        "height": 474
      }
    },
    {
      "source": 1,
      "x": 1984,
      "y": 1519,
      "width": 94,
      "height": 360,
      "kind": "chip",
      "code": "14C",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.776,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74161 written in the box",
      "found": {
        "x": 1987,
        "y": 1489,
        "width": 94,
        "height": 442
      }
    },
    {
      "source": 1,
      "x": 723,
      "y": 1437,
      "width": 96,
      "height": 361,
      "kind": "chip",
      "code": "16B",
      "type": "8123",
      "readBy": "a person, 2026-12-24",
      "score": 0.942,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "DM 8123 written in the box",
      "found": {
        "x": 731,
        "y": 1400,
        "width": 86,
        "height": 460
      }
    },
    {
      "source": 1,
      "x": 326,
      "y": 1437,
      "width": 95,
      "height": 362,
      "kind": "chip",
      "code": "6B",
      "type": "74118",
      "readBy": "a person, 2026-12-24",
      "score": 0.855,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74118 written in the box",
      "found": {
        "x": 326,
        "y": 1423,
        "width": 96,
        "height": 398
      }
    },
    {
      "source": 1,
      "x": 324,
      "y": 366,
      "width": 96,
      "height": 332,
      "kind": "chip",
      "code": "14B",
      "type": "7442",
      "readBy": "a person, 2026-12-24",
      "score": 0.89,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7442 written in the box",
      "found": {
        "x": 331,
        "y": 329,
        "width": 94,
        "height": 402
      }
    },
    {
      "source": 1,
      "x": 419,
      "y": 2111,
      "width": 149,
      "height": 214,
      "kind": "chip",
      "type": "7413",
      "score": 0.32,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no symbol here: covers the wires and names between the two halves of one-shot 17D"
    },
    {
      "source": 1,
      "x": 1267,
      "y": 2120,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "code": "15D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.532,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74123, 123 written in the box",
      "found": {
        "x": 1271,
        "y": 2064,
        "width": 93,
        "height": 331
      }
    },
    {
      "source": 1,
      "x": 1296,
      "y": 153,
      "width": 63,
      "height": 363,
      "kind": "chip",
      "code": "3B",
      "type": "8096",
      "readBy": "a person, 2026-12-24",
      "score": 0.908,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "type in the box not readable; the parts list has 4 pk DM8096 (8098) and no other bus driver",
      "found": {
        "x": 1293,
        "y": 145,
        "width": 75,
        "height": 402
      }
    },
    {
      "source": 1,
      "x": 1864,
      "y": 240,
      "width": 125,
      "height": 244,
      "kind": "chip",
      "code": "3D",
      "score": 0.902,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74194 written in the box; the catalogue has no 74194 file, type left empty",
      "found": {
        "x": 1877,
        "y": 239,
        "width": 106,
        "height": 271
      }
    },
    {
      "source": 1,
      "x": 1864,
      "y": 659,
      "width": 123,
      "height": 242,
      "kind": "chip",
      "code": "5D",
      "readBy": "a person, 2026-12-24",
      "score": 0.838,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74194 written in the box; the catalogue has no 74194 file, type left empty",
      "found": {
        "x": 1878,
        "y": 658,
        "width": 111,
        "height": 249
      }
    },
    {
      "source": 1,
      "x": 1297,
      "y": 1107,
      "width": 61,
      "height": 347,
      "kind": "chip",
      "code": "7A",
      "type": "8096",
      "readBy": "a person, 2026-12-24",
      "score": 0.728,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "type in the box not readable; the parts list has 4 pk DM8096 (8098) and no other bus driver",
      "found": {
        "x": 1294,
        "y": 1113,
        "width": 72,
        "height": 338
      }
    },
    {
      "source": 1,
      "x": 1863,
      "y": 1077,
      "width": 124,
      "height": 224,
      "kind": "chip",
      "code": "7D",
      "score": 0.848,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74194 written in the box; the catalogue has no 74194 file, type left empty",
      "found": {
        "x": 1882,
        "y": 1095,
        "width": 104,
        "height": 230
      }
    },
    {
      "source": 1,
      "x": 1296,
      "y": 1583,
      "width": 63,
      "height": 363,
      "kind": "chip",
      "code": "8B",
      "type": "8096",
      "readBy": "a person, 2026-12-24",
      "score": 0.728,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "type in the box not readable; the parts list has 4 pk DM8096 (8098) and no other bus driver",
      "found": {
        "x": 1295,
        "y": 1609,
        "width": 70,
        "height": 299
      }
    },
    {
      "source": 1,
      "x": 3196,
      "y": 441,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "code": "15D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74123, 123 written in the box",
      "found": {
        "x": 3200,
        "y": 435,
        "width": 93,
        "height": 222
      }
    },
    {
      "source": 1,
      "x": 1297,
      "y": 631,
      "width": 62,
      "height": 361,
      "kind": "chip",
      "code": "4A",
      "type": "8096",
      "readBy": "a person, 2026-12-24",
      "score": 0.915,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "type in the box not readable; the parts list has 4 pk DM8096 (8098) and no other bus driver",
      "found": {
        "x": 1298,
        "y": 742,
        "width": 57,
        "height": 159
      }
    },
    {
      "source": 1,
      "x": 3108,
      "y": 1750,
      "width": 34,
      "height": 123,
      "kind": "gate",
      "gate": "nor",
      "code": "10B",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NOR gate with pin 11 tied high; type from the parts list",
      "found": {
        "x": 3102,
        "y": 1711,
        "width": 55,
        "height": 164
      }
    },
    {
      "source": 1,
      "x": 3235,
      "y": 898,
      "width": 70,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "11D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.54,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate without the double line; type from the parts list (1 pk 7437)",
      "found": {
        "x": 3227,
        "y": 902,
        "width": 70,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 3177,
      "y": 1005,
      "width": 63,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "11A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.39,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 3176,
        "y": 1001,
        "width": 68,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 326,
      "y": 784,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "12B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.582,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (2 pk 7408; only position 12B is drawn)",
      "found": {
        "x": 323,
        "y": 784,
        "width": 70,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2960,
      "y": 719,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "9A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.405,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 2959,
        "y": 721,
        "width": 70,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2837,
      "y": 827,
      "width": 66,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "9A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 2841,
        "y": 823,
        "width": 65,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 2839,
      "y": 947,
      "width": 64,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "9A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.337,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 2841,
        "y": 949,
        "width": 66,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 325,
      "y": 157,
      "width": 34,
      "height": 122,
      "kind": "gate",
      "gate": "nor",
      "code": "11C",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.414,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NOR gate; type from the parts list",
      "found": {
        "x": 302,
        "y": 175,
        "width": 54,
        "height": 79
      }
    },
    {
      "source": 1,
      "x": 325,
      "y": 1885,
      "width": 66,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "12B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.571,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (2 pk 7408; only position 12B is drawn)",
      "found": {
        "x": 326,
        "y": 1885,
        "width": 64,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1834,
      "y": 1848,
      "width": 66,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "11D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.653,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate without the double line; type from the parts list (1 pk 7437)",
      "found": {
        "x": 1825,
        "y": 1855,
        "width": 67,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1804,
      "y": 2163,
      "width": 49,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "11D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.456,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate without the double line; type from the parts list (1 pk 7437)",
      "found": {
        "x": 1795,
        "y": 2169,
        "width": 63,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2406,
      "y": 1061,
      "width": 34,
      "height": 101,
      "kind": "gate",
      "gate": "nand",
      "code": "9D",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; type from the parts list",
      "found": {
        "x": 2404,
        "y": 1059,
        "width": 43,
        "height": 94
      }
    },
    {
      "source": 1,
      "x": 2837,
      "y": 738,
      "width": 56,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "11D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.496,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate without the double line; type from the parts list (1 pk 7437)",
      "found": {
        "x": 2830,
        "y": 747,
        "width": 65,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 3177,
      "y": 1094,
      "width": 63,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "11A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.405,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 3171,
        "y": 1099,
        "width": 61,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2648,
      "y": 446,
      "width": 34,
      "height": 241,
      "kind": "gate",
      "gate": "nand",
      "code": "9C",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.501,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "eight-input NAND gate; type from the parts list",
      "found": {
        "x": 2649,
        "y": 533,
        "width": 41,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 3115,
      "y": 807,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "9A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.598,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 3115,
        "y": 814,
        "width": 54,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2553,
      "y": 1071,
      "width": 42,
      "height": 70,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number beside gate 7C, not the gate; the gate has its own box"
    },
    {
      "source": 1,
      "x": 1834,
      "y": 1758,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "12B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.36,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (2 pk 7408; only position 12B is drawn)",
      "found": {
        "x": 1843,
        "y": 1756,
        "width": 45,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2406,
      "y": 835,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "7C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.714,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2405,
        "y": 837,
        "width": 42,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2406,
      "y": 924,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "7C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.686,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2405,
        "y": 926,
        "width": 42,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2336,
      "y": 2348,
      "width": 52,
      "height": 43,
      "kind": "gate",
      "gate": "nand",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no symbol here: covers the total line of the parts list"
    },
    {
      "source": 1,
      "x": 2528,
      "y": 1073,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "7C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.507,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2529,
        "y": 1074,
        "width": 35,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2316,
      "y": 1592,
      "width": 34,
      "height": 122,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.419,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; type from the parts list",
      "found": {
        "x": 2292,
        "y": 1657,
        "width": 44,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2406,
      "y": 745,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "7C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.637,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2409,
        "y": 747,
        "width": 36,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1984,
      "y": 2268,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.651,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1989,
        "y": 2269,
        "width": 36,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2817,
      "y": 894,
      "width": 42,
      "height": 48,
      "kind": "gate",
      "gate": "or",
      "score": 0.314,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no symbol here: covers a wire corner between two 9A gates"
    },
    {
      "source": 1,
      "x": 2407,
      "y": 566,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "7C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.591,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2410,
        "y": 569,
        "width": 34,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2406,
      "y": 655,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "7C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.544,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2408,
        "y": 660,
        "width": 37,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2074,
      "y": 166,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.625,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2075,
        "y": 169,
        "width": 39,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 2074,
      "y": 1326,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.557,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2078,
        "y": 1330,
        "width": 34,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 330,
      "y": 2124,
      "width": 96,
      "height": 184,
      "kind": "chip",
      "code": "17D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 605,
      "y": 2123,
      "width": 96,
      "height": 183,
      "kind": "chip",
      "code": "17D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 2405,
      "y": 299,
      "width": 35,
      "height": 120,
      "kind": "gate",
      "code": "9D",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; four-input NAND gate; type from the parts list"
    },
    {
      "source": 1,
      "x": 2164,
      "y": 1608,
      "width": 35,
      "height": 122,
      "kind": "gate",
      "code": "16C",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; four-input NAND gate; type from the parts list"
    }
  ]
}
