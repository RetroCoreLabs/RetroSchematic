{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 11,
    "modified": "2027-01-02T01:16:35Z"
  },
  "sheet": {
    "id": "2A06",
    "title": "OR LOGIC",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 9
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list printed on the page: 1 pk 74S04, 1 74S10, 1 74H21, 1 7425, 2 7437, 1 74H55, 7 74S64, 6 74S153, 1 74157, 1 74S157, 1 74S158, 4 74175, 27 pk; 76 term.\nsheet 1: Types not printed at the symbol (the refs on the inferred line): the seven AND-OR-INVERT symbols with S under them (13A, 13B, 13D, 11D, 9A, 9B, 3C; input groups of 4, 2, 3 and 2 pins: 1,11,12,13 / 9,10 / 4,5,6 / 2,3, output 8) are the list's 7 74S64. 11B: two 4-input ANDs into a NOR, H under it, pins 1-4 and 10-13 to 8: the list's 74H55. 17B: two 4-input AND symbols (1,2,4,5 to 6 with H under it; 9,10,12,13 to 8): the list's 74H21. 11A: six inverters with S under them (9-8, 5-6, 13-12, 11-10, 3-4, 1-2): the list's 74S04. 15B: three 3-input NANDs with S under them (3,4,5 to 6; 1,2,13 to 12; 9,10,11 to 8): the list's 74S10. 5A, 5B: 2-input gate symbols with no letter (1,2-3; 4,5-6; 9,10-8; 12,13-11): the list's 2 7437, the only 2-input gate type on the list. 7D: 4-input NOR symbols (1,2,4,5 to 6 with pin 3 at the bottom; 13 to 8 with pin 11 at the bottom): the list's 7425. Each type is the only one on the list that fits its symbol and pin numbers.\nsheet 1: Plug: the circles run from 4 to 95 and the names at circles 6-55 are the card's own (ROM, MIR, MIRKL, MCL, LEV, SL, TC1, ASH0, CJARG, DBL, BMSRC, ALT, LSEL); they are not the I/O bus names of nord10-io-card-backplane. So the plug is NORD10-CARD-EDGE with no connector line. No supply circles are drawn.\nsheet 1: Three 1k resistors are drawn: R-11C-1 at the top between 11C and 5C, from +5V down to a diamond named 1 with level digit 1; R-7D-1 from +5V to 7D pin 13 (the 7D symbol left of 3C); R-7D-2 from +5V to the dot on the line named 1 at 7D pin 3 (the 7D symbol at circle 51). Pin 1 of each is the +5V end; the drawing prints no pin numbers on resistors.\nsheet 1: Margin text on the page: \"Fjernet 1 stk. 1k (R3). 11/7/77\" (one 1k, R3, removed) and \"Paafoert 1006/IV (ingen rettelser) 9.12.75\"; title block change line: \"1k i forb. m. 7D13, paafoert II\" 19.12.74. The drawing does not show which of the three drawn 1k resistors is R3, so all three are written as drawn. OPEN: which one was removed.\nsheet 1: 7D, the symbol left of 3C: only pin 13 is drawn as an input (to the 1k), pin 8 as the output and pin 11 at the bottom of the symbol. Pins 9, 10 and 12 of that gate are not on the drawing; they are in no net.\nsheet 1: How the stacked pins are read: a pin number stands above its wire. A small box drawn round a number is a loop of wire from the dot on the line next to it to that pin, so the boxed pin is on the same line. On the chips, a pin at the top or bottom edge has its number left of its wire.\nsheet 1: Each of the six lines from the circles 95, 93, 56, 54, 52, 50 has a dot with a diamond before its inverter (the level 1 name is used elsewhere on the page); each inverter output ends in a diamond with the level 0 name.\nsheet 1: 13C: pins 1 and 15 both have a dot on the line from 13B pin 8. 11C: pin 1 is the end of that line, pin 15 goes to GND, and pin 11 is on the same line through a dot under circle 12.\nsheet 1: 13C pin 13: in the scan there is a gap of about 7 px between circle 75 and the dot with the diamond, and one of about 18 px between that dot and the wire into pin 13; all are on one height, drawn like circle 66 on pin 3. The line is taken as faded in the scan, so 13C.13 is on the inferred line.\nsheet 1: 7A: pins 14, 13 and 12 (the fourth selector) are not on the drawing. 3B: pins 14, 13 and 12 are not on the drawing.\nsheet 1: 5C: pin 3 goes to a diamond named MIR0 level 0 and to 5A pins 1 and 2; pin 2 ends in a diamond named MIR0 level 1. Circle 19 on 5A pin 3 is also printed MIR0 level 1. These are two wires with two drivers (5C pin 2 and 5A pin 3), so the wire at circle 19 is named 5A_3 after its driver and the name MIR0 stays on the diamond at 5C pin 2.\nsheet 1: 5C pins 7, 10 and 15 are not on the drawing. The circles 47 (MCL level 0) and 41 (MIRKL level 1) have a dot with a diamond; the name alone is printed at pins 1 and 9 of 7C, 7B and 15A.\nsheet 1: 7B: pin 2 ends in a diamond named MIR4 level 1 and pin 10 in a diamond named MIR6 level 1; the circles 21 (5B pin 3) and 23 (5B pin 8) are printed MIR4 level 1 and MIR6 level 1 too. Two wires with two drivers each, so the wires at the circles are named 5B_3 and 5B_8 and the names MIR4 and MIR6 stay on the diamonds at 7B pins 2 and 10. MIR5 level 1 is printed only at circle 24 (5B pin 6); 7B pin 7 is not on the drawing.\nsheet 1: 13D: ROM17 level 0 comes in at the middle of the left side of the box round the 3; that side joins the pin 4 wire above it and the pin 3 wire below it, so pins 4 and 3 are both on ROM17 level 0. Pins 6 and 5 are both on ROM16 level 0 the same way.\nsheet 1: 15A pins 11 and 14 are not on the drawing.\nsheet 1: 9C pins 5, 4, 3: the line from circle 44 has a dot and goes into pin 5; from that dot a line goes down and into pin 3. The line from circle 78 goes into pin 4 and CROSSES that down line with no dot (looked at pixel by pixel: no blob at the crossing): not joined. So pins 5 and 3 are on circle 44 and pin 4 on circle 78. The name ROM12 level 1 stands under circle 44 and IR8 level 1 under circle 78. On the other five 74S153 the ROM bit is on pin 4 or 12; here the drawing has it on 5 and 3.\nsheet 1: 9C pins 11 and 12: the line from circle 79 (IR9) has a dot with a diamond, then a second dot at the corner of the box round the 12; pin 11 and pin 12 are both on it.\nsheet 1: 7C pins 3, 6 and 11 are not on the drawing. The lines to the circles 29, 27, 26 and 28 each have a dot with a diamond.\nsheet 1: 7D at circle 51: the input pins are printed 1, 2, 5, 4 from the top (MIR4 level 1, MIR5 level 0, MIR6 level 1, MIR7 level 0); pin 3 leaves the bottom of the symbol to a dot on the line named 1, which goes on through the 1k to +5V.\nsheet 1: OPEN: the names MIR0, MIR4 and MIR6 (level 1) are each printed at two wires on the page: the diamond at the register output (5C pin 2, 7B pin 2, 7B pin 10) and the circle at the 7437 driver output (19 on 5A pin 3, 21 on 5B pin 3, 23 on 5B pin 8). The drawing does not say which of the two the inputs 3C pins 1, 13, 12 (printed MIR0 level 1; pin 1 has the dot, 13 and 12 are looped to it) and 7D pins 1 and 5 (printed MIR4 level 1 and MIR6 level 1) take, so these five pins are on open lines and in no net.\nsheet 1: The line named 1 (level digit 1) is printed at 13C pin 10, 11C pins 6 and 10, 15D pin 11, 17B pin 10 and 7D pin 3, and at the diamond under R-11C-1; all are one net named 1.\nsheet 1: No supply pins of the chips are drawn on this page; none are written. GND is printed as the word GND at each pin or pin group.\nsheet 1: The page prints \"76 term.\" beside the parts list. This reading has 77 circles, each number once: 4, 6, 8, 10, 12-15, 17-44, 46-57, 59-62, 64, 66, 68, 70-73, 75-88, 91, 93-95. OPEN: why the printed count is one lower (supply terminals are not drawn, and the note may be older than the last change to the page).\nOPEN, pins not settled from the drawing (left out of every net): 3C.1 3C.12 3C.13 7D.1 7D.5"
  },
  "parts": [
    {
      "ref": "5C",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7C",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "74S157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11B",
      "type": "74H55",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9B",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13D",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3C",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17B",
      "type": "74H21",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5A",
      "type": "7437",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "7437",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7D",
      "type": "7425",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11A",
      "type": "74S04",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15B",
      "type": "74S10",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15D",
      "type": "74S153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11C",
      "type": "74S153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "74S153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9C",
      "type": "74S153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9D",
      "type": "74S153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15C",
      "type": "74S153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "74S158",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "R-11C-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-7D-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-7D-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    }
  ],
  "gates": [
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
      "id": "11A/2",
      "part": "11A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "13A/8",
      "part": "13A",
      "kind": "and-or-invert",
      "inputs": [
        1,
        12,
        11,
        13,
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
      "id": "11B/8",
      "part": "11B",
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
      "id": "13B/8",
      "part": "13B",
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
        3,
        2
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13D/8",
      "part": "13D",
      "kind": "and-or-invert",
      "inputs": [
        11,
        12,
        13,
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
      "id": "11D/8",
      "part": "11D",
      "kind": "and-or-invert",
      "inputs": [
        13,
        1,
        12,
        11,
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
      "id": "9A/8",
      "part": "9A",
      "kind": "and-or-invert",
      "inputs": [
        11,
        13,
        12,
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
      "id": "9B/8",
      "part": "9B",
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
        3,
        2
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3C/8",
      "part": "3C",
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
        3,
        2
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "15B/6",
      "part": "15B",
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
      "id": "15B/12",
      "part": "15B",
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
      "id": "15B/8",
      "part": "15B",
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
      "id": "17B/8",
      "part": "17B",
      "kind": "and",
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
      "id": "17B/6",
      "part": "17B",
      "kind": "and",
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
      "id": "5A/3",
      "part": "5A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "5A/6",
      "part": "5A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5A/8",
      "part": "5A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5A/11",
      "part": "5A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "5B/3",
      "part": "5B",
      "kind": "nand",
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
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5B/8",
      "part": "5B",
      "kind": "nand",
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
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "7D/6",
      "part": "7D",
      "kind": "nor",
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
      "id": "7D/8",
      "part": "7D",
      "kind": "nor",
      "inputs": [
        13
      ],
      "output": 8,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "ROM31",
      "active": "high",
      "pins": [
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "11A.9",
          "confidence": "read"
        },
        {
          "at": "13A.10",
          "confidence": "read"
        },
        {
          "at": "13A.9",
          "confidence": "read"
        },
        {
          "at": "13D.10",
          "confidence": "read"
        },
        {
          "at": "13D.9",
          "confidence": "read"
        },
        {
          "at": "9B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM31",
      "active": "low",
      "printed": "ROM31~",
      "pins": [
        {
          "at": "11A.8",
          "confidence": "read"
        },
        {
          "at": "11B.1",
          "confidence": "read"
        },
        {
          "at": "11B.12",
          "confidence": "read"
        },
        {
          "at": "15B.3",
          "confidence": "read"
        },
        {
          "at": "9A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM30",
      "active": "high",
      "pins": [
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "11A.5",
          "confidence": "read"
        },
        {
          "at": "13A.1",
          "confidence": "read"
        },
        {
          "at": "13A.12",
          "confidence": "read"
        },
        {
          "at": "11B.13",
          "confidence": "read"
        },
        {
          "at": "11D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM30",
      "active": "low",
      "printed": "ROM30~",
      "pins": [
        {
          "at": "11A.6",
          "confidence": "read"
        },
        {
          "at": "11B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM18",
      "active": "high",
      "pins": [
        {
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "11A.13",
          "confidence": "read"
        },
        {
          "at": "15B.4",
          "confidence": "read"
        },
        {
          "at": "17B.12",
          "confidence": "read"
        },
        {
          "at": "13D.13",
          "confidence": "read"
        },
        {
          "at": "13D.1",
          "confidence": "read"
        },
        {
          "at": "11D.4",
          "confidence": "read"
        },
        {
          "at": "9A.1",
          "confidence": "read"
        },
        {
          "at": "9B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM18",
      "active": "low",
      "printed": "ROM18~",
      "pins": [
        {
          "at": "11A.12",
          "confidence": "read"
        },
        {
          "at": "13A.2",
          "confidence": "read"
        },
        {
          "at": "11B.3",
          "confidence": "read"
        },
        {
          "at": "13D.2",
          "confidence": "read"
        },
        {
          "at": "17B.1",
          "confidence": "read"
        },
        {
          "at": "9A.9",
          "confidence": "read"
        },
        {
          "at": "9B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM17",
      "active": "high",
      "pins": [
        {
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "11A.11",
          "confidence": "read"
        },
        {
          "at": "13D.12",
          "confidence": "read"
        },
        {
          "at": "11D.1",
          "confidence": "read"
        },
        {
          "at": "11D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM17",
      "active": "low",
      "printed": "ROM17~",
      "pins": [
        {
          "at": "11A.10",
          "confidence": "read"
        },
        {
          "at": "11B.11",
          "confidence": "read"
        },
        {
          "at": "13D.4",
          "confidence": "read"
        },
        {
          "at": "13D.3",
          "confidence": "read"
        },
        {
          "at": "9A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM16",
      "active": "high",
      "pins": [
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "11A.3",
          "confidence": "read"
        },
        {
          "at": "11B.4",
          "confidence": "read"
        },
        {
          "at": "11B.10",
          "confidence": "read"
        },
        {
          "at": "17B.9",
          "confidence": "read"
        },
        {
          "at": "13D.11",
          "confidence": "read"
        },
        {
          "at": "11D.6",
          "confidence": "read"
        },
        {
          "at": "9A.10",
          "confidence": "read"
        },
        {
          "at": "9B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM16",
      "active": "low",
      "printed": "ROM16~",
      "pins": [
        {
          "at": "11A.4",
          "confidence": "read"
        },
        {
          "at": "13A.3",
          "confidence": "read"
        },
        {
          "at": "13D.6",
          "confidence": "read"
        },
        {
          "at": "13D.5",
          "confidence": "read"
        },
        {
          "at": "9A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM15",
      "active": "high",
      "pins": [
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "11A.1",
          "confidence": "read"
        },
        {
          "at": "13A.6",
          "confidence": "read"
        },
        {
          "at": "13A.5",
          "confidence": "read"
        },
        {
          "at": "13A.4",
          "confidence": "read"
        },
        {
          "at": "9D.12",
          "confidence": "read"
        },
        {
          "at": "9D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM15",
      "active": "low",
      "printed": "ROM15~",
      "pins": [
        {
          "at": "11A.2",
          "confidence": "read"
        },
        {
          "at": "15B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR0",
      "active": "low",
      "printed": "IR0~",
      "pins": [
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "13A.11",
          "confidence": "read"
        },
        {
          "at": "11D.12",
          "confidence": "read"
        },
        {
          "at": "17B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR2",
      "active": "low",
      "printed": "IR2~",
      "pins": [
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "13A.13",
          "confidence": "read"
        },
        {
          "at": "11D.11",
          "confidence": "read"
        },
        {
          "at": "17B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_8",
      "active": "none",
      "pins": [
        {
          "at": "13A.8",
          "confidence": "read"
        },
        {
          "at": "13C.14",
          "confidence": "read"
        },
        {
          "at": "11C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11B_8",
      "active": "none",
      "pins": [
        {
          "at": "11B.8",
          "confidence": "read"
        },
        {
          "at": "13B.1",
          "confidence": "read"
        },
        {
          "at": "13B.13",
          "confidence": "read"
        },
        {
          "at": "13B.12",
          "confidence": "read"
        },
        {
          "at": "13B.11",
          "confidence": "read"
        },
        {
          "at": "13C.2",
          "confidence": "read"
        },
        {
          "at": "11C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR0",
      "active": "high",
      "pins": [
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "13B.10",
          "confidence": "read"
        },
        {
          "at": "13B.9",
          "confidence": "read"
        },
        {
          "at": "13C.5",
          "confidence": "read"
        },
        {
          "at": "7A.2",
          "confidence": "read"
        },
        {
          "at": "15C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR1",
      "active": "high",
      "pins": [
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "13B.6",
          "confidence": "read"
        },
        {
          "at": "13B.5",
          "confidence": "read"
        },
        {
          "at": "13B.4",
          "confidence": "read"
        },
        {
          "at": "13C.11",
          "confidence": "read"
        },
        {
          "at": "7A.5",
          "confidence": "read"
        },
        {
          "at": "15C.11",
          "confidence": "read"
        },
        {
          "at": "15C.13",
          "confidence": "read"
        },
        {
          "at": "15D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR2",
      "active": "high",
      "pins": [
        {
          "at": "13B.3",
          "confidence": "read"
        },
        {
          "at": "13B.2",
          "confidence": "read"
        },
        {
          "at": "11C.5",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "7A.11",
          "confidence": "read"
        },
        {
          "at": "15D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_8",
      "active": "none",
      "pins": [
        {
          "at": "13B.8",
          "confidence": "read"
        },
        {
          "at": "13C.1",
          "confidence": "read"
        },
        {
          "at": "13C.15",
          "confidence": "read"
        },
        {
          "at": "11C.11",
          "confidence": "read"
        },
        {
          "at": "11C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "13C.6",
          "confidence": "read"
        },
        {
          "at": "11C.13",
          "confidence": "read"
        },
        {
          "at": "11C.15",
          "confidence": "read"
        },
        {
          "at": "3B.5",
          "confidence": "read"
        },
        {
          "at": "3B.11",
          "confidence": "read"
        },
        {
          "at": "3B.15",
          "confidence": "read"
        },
        {
          "at": "11D.10",
          "confidence": "read"
        },
        {
          "at": "11D.9",
          "confidence": "read"
        },
        {
          "at": "11D.3",
          "confidence": "read"
        },
        {
          "at": "11D.2",
          "confidence": "read"
        },
        {
          "at": "15C.5",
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
          "at": "15D.10",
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
          "at": "9A.6",
          "confidence": "read"
        },
        {
          "at": "9A.5",
          "confidence": "read"
        },
        {
          "at": "9A.4",
          "confidence": "read"
        },
        {
          "at": "9A.3",
          "confidence": "read"
        },
        {
          "at": "9A.2",
          "confidence": "read"
        },
        {
          "at": "9B.1",
          "confidence": "read"
        },
        {
          "at": "9B.13",
          "confidence": "read"
        },
        {
          "at": "9B.12",
          "confidence": "read"
        },
        {
          "at": "9B.11",
          "confidence": "read"
        },
        {
          "at": "9B.6",
          "confidence": "read"
        },
        {
          "at": "9B.5",
          "confidence": "read"
        },
        {
          "at": "9B.4",
          "confidence": "read"
        },
        {
          "at": "9C.1",
          "confidence": "read"
        },
        {
          "at": "9C.15",
          "confidence": "read"
        },
        {
          "at": "9D.1",
          "confidence": "read"
        },
        {
          "at": "9D.15",
          "confidence": "read"
        },
        {
          "at": "3C.10",
          "confidence": "read"
        },
        {
          "at": "3C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM0",
      "active": "high",
      "pins": [
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "13C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR3",
      "active": "high",
      "pins": [
        {
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "13C.3",
          "confidence": "read"
        },
        {
          "at": "15C.6",
          "confidence": "read"
        },
        {
          "at": "9C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "13C.10",
          "confidence": "read"
        },
        {
          "at": "11C.6",
          "confidence": "read"
        },
        {
          "at": "11C.10",
          "confidence": "read"
        },
        {
          "at": "R-11C-1.2",
          "confidence": "read"
        },
        {
          "at": "17B.10",
          "confidence": "read"
        },
        {
          "at": "15D.11",
          "confidence": "read"
        },
        {
          "at": "7D.3",
          "confidence": "read"
        },
        {
          "at": "R-7D-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM1",
      "active": "high",
      "pins": [
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "13C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR4",
      "active": "high",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "13C.13",
          "confidence": "inferred"
        },
        {
          "at": "15C.10",
          "confidence": "read"
        },
        {
          "at": "9C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRD0",
      "active": "high",
      "pins": [
        {
          "at": "13C.7",
          "confidence": "read"
        },
        {
          "at": "5C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRD1",
      "active": "high",
      "pins": [
        {
          "at": "13C.9",
          "confidence": "read"
        },
        {
          "at": "5C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM2",
      "active": "high",
      "pins": [
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "11C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR5",
      "active": "high",
      "pins": [
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "11C.3",
          "confidence": "read"
        },
        {
          "at": "15D.6",
          "confidence": "read"
        },
        {
          "at": "9D.6",
          "confidence": "read"
        },
        {
          "at": "9D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM3",
      "active": "high",
      "pins": [
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "11C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRD2",
      "active": "high",
      "pins": [
        {
          "at": "11C.7",
          "confidence": "read"
        },
        {
          "at": "5C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRD3",
      "active": "high",
      "pins": [
        {
          "at": "11C.9",
          "confidence": "read"
        },
        {
          "at": "5C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-11C-1.1",
          "confidence": "read"
        },
        {
          "at": "R-7D-1.1",
          "confidence": "read"
        },
        {
          "at": "R-7D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_6",
      "active": "none",
      "pins": [
        {
          "at": "15B.6",
          "confidence": "read"
        },
        {
          "at": "7A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM4",
      "active": "high",
      "pins": [
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "7A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM5",
      "active": "high",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "7A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM6",
      "active": "high",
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
      "name": "MIRD4",
      "active": "high",
      "pins": [
        {
          "at": "7A.4",
          "confidence": "read"
        },
        {
          "at": "7B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRD5",
      "active": "high",
      "pins": [
        {
          "at": "7A.7",
          "confidence": "read"
        },
        {
          "at": "7B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRD6",
      "active": "high",
      "pins": [
        {
          "at": "7A.9",
          "confidence": "read"
        },
        {
          "at": "7B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR6",
      "active": "high",
      "pins": [
        {
          "at": "17B.13",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "9D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17B_8",
      "active": "none",
      "pins": [
        {
          "at": "17B.8",
          "confidence": "read"
        },
        {
          "at": "7A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR7",
      "active": "high",
      "pins": [
        {
          "at": "3B.1",
          "confidence": "read"
        },
        {
          "at": "7B.15",
          "confidence": "read"
        },
        {
          "at": "P.25",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TC1",
      "active": "high",
      "pins": [
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "3B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR4",
      "active": "low",
      "printed": "MIR4~",
      "pins": [
        {
          "at": "3B.3",
          "confidence": "read"
        },
        {
          "at": "7B.3",
          "confidence": "read"
        },
        {
          "at": "5B.1",
          "confidence": "read"
        },
        {
          "at": "5B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR5",
      "active": "low",
      "printed": "MIR5~",
      "pins": [
        {
          "at": "3B.6",
          "confidence": "read"
        },
        {
          "at": "7B.6",
          "confidence": "read"
        },
        {
          "at": "5B.4",
          "confidence": "read"
        },
        {
          "at": "5B.5",
          "confidence": "read"
        },
        {
          "at": "7D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR6",
      "active": "low",
      "printed": "MIR6~",
      "pins": [
        {
          "at": "3B.10",
          "confidence": "read"
        },
        {
          "at": "7B.11",
          "confidence": "read"
        },
        {
          "at": "5B.9",
          "confidence": "read"
        },
        {
          "at": "5B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SL0",
      "active": "low",
      "printed": "SL0~",
      "pins": [
        {
          "at": "3B.4",
          "confidence": "read"
        },
        {
          "at": "P.33",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SL1",
      "active": "low",
      "printed": "SL1~",
      "pins": [
        {
          "at": "3B.7",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SL2",
      "active": "low",
      "printed": "SL2~",
      "pins": [
        {
          "at": "3B.9",
          "confidence": "read"
        },
        {
          "at": "P.31",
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
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "5C.1",
          "confidence": "read"
        },
        {
          "at": "7C.1",
          "confidence": "read"
        },
        {
          "at": "7B.1",
          "confidence": "read"
        },
        {
          "at": "15A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRKL",
      "active": "high",
      "pins": [
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "5C.9",
          "confidence": "read"
        },
        {
          "at": "7C.9",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "read"
        },
        {
          "at": "15A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR0",
      "active": "low",
      "printed": "MIR0~",
      "pins": [
        {
          "at": "5C.3",
          "confidence": "read"
        },
        {
          "at": "5A.1",
          "confidence": "read"
        },
        {
          "at": "5A.2",
          "confidence": "read"
        },
        {
          "at": "3C.5",
          "confidence": "read"
        },
        {
          "at": "3C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR0",
      "active": "high",
      "pins": [
        {
          "at": "5C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5A_3",
      "active": "none",
      "pins": [
        {
          "at": "5A.3",
          "confidence": "read"
        },
        {
          "at": "P.19",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_6",
      "active": "none",
      "pins": [
        {
          "at": "5C.6",
          "confidence": "read"
        },
        {
          "at": "5A.4",
          "confidence": "read"
        },
        {
          "at": "5A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR1",
      "active": "high",
      "pins": [
        {
          "at": "5A.6",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_11",
      "active": "none",
      "pins": [
        {
          "at": "5C.11",
          "confidence": "read"
        },
        {
          "at": "5A.9",
          "confidence": "read"
        },
        {
          "at": "5A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR2",
      "active": "high",
      "pins": [
        {
          "at": "5A.8",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_14",
      "active": "none",
      "pins": [
        {
          "at": "5C.14",
          "confidence": "read"
        },
        {
          "at": "5A.12",
          "confidence": "read"
        },
        {
          "at": "5A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR3",
      "active": "high",
      "pins": [
        {
          "at": "5A.11",
          "confidence": "read"
        },
        {
          "at": "P.22",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM7",
      "active": "high",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "7B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR4",
      "active": "high",
      "pins": [
        {
          "at": "7B.2",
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
          "at": "P.21",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR5",
      "active": "high",
      "pins": [
        {
          "at": "5B.6",
          "confidence": "read"
        },
        {
          "at": "P.24",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR6",
      "active": "high",
      "pins": [
        {
          "at": "7B.10",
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
          "at": "P.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR7",
      "active": "low",
      "printed": "MIR7~",
      "pins": [
        {
          "at": "7B.14",
          "confidence": "read"
        },
        {
          "at": "7D.4",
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
          "at": "15C.14",
          "confidence": "read"
        },
        {
          "at": "15D.14",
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
          "at": "15C.2",
          "confidence": "read"
        },
        {
          "at": "15D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM8",
      "active": "high",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "15C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM9",
      "active": "high",
      "pins": [
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "15C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRD8",
      "active": "high",
      "pins": [
        {
          "at": "15C.7",
          "confidence": "read"
        },
        {
          "at": "15A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRD9",
      "active": "high",
      "pins": [
        {
          "at": "15C.9",
          "confidence": "read"
        },
        {
          "at": "15A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM10",
      "active": "high",
      "pins": [
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "15D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM11",
      "active": "high",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "15D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRD10",
      "active": "high",
      "pins": [
        {
          "at": "15D.7",
          "confidence": "read"
        },
        {
          "at": "15A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRD11",
      "active": "high",
      "pins": [
        {
          "at": "15D.9",
          "confidence": "read"
        },
        {
          "at": "15A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR1",
      "active": "low",
      "printed": "IR1~",
      "pins": [
        {
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "17B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17B_6",
      "active": "none",
      "pins": [
        {
          "at": "17B.6",
          "confidence": "read"
        },
        {
          "at": "15D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR8",
      "active": "low",
      "printed": "MIR8~",
      "pins": [
        {
          "at": "15A.3",
          "confidence": "read"
        },
        {
          "at": "P.86",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR8",
      "active": "high",
      "pins": [
        {
          "at": "15A.2",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR9",
      "active": "low",
      "printed": "MIR9~",
      "pins": [
        {
          "at": "15A.6",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR9",
      "active": "high",
      "pins": [
        {
          "at": "15A.7",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR10",
      "active": "high",
      "pins": [
        {
          "at": "15A.10",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR11",
      "active": "high",
      "pins": [
        {
          "at": "15A.15",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_8",
      "active": "none",
      "pins": [
        {
          "at": "9A.8",
          "confidence": "read"
        },
        {
          "at": "9C.14",
          "confidence": "read"
        },
        {
          "at": "9D.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9B_8",
      "active": "none",
      "pins": [
        {
          "at": "9B.8",
          "confidence": "read"
        },
        {
          "at": "9C.2",
          "confidence": "read"
        },
        {
          "at": "9D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM12",
      "active": "high",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "9C.5",
          "confidence": "read"
        },
        {
          "at": "9C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR8",
      "active": "high",
      "pins": [
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "9C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR9",
      "active": "high",
      "pins": [
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "9C.11",
          "confidence": "read"
        },
        {
          "at": "9C.12",
          "confidence": "read"
        },
        {
          "at": "15B.1",
          "confidence": "read"
        },
        {
          "at": "15B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM13",
      "active": "high",
      "pins": [
        {
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "9C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRD12",
      "active": "high",
      "pins": [
        {
          "at": "9C.7",
          "confidence": "read"
        },
        {
          "at": "7C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRD13",
      "active": "high",
      "pins": [
        {
          "at": "9C.9",
          "confidence": "read"
        },
        {
          "at": "7C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR10",
      "active": "high",
      "pins": [
        {
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "9D.5",
          "confidence": "read"
        },
        {
          "at": "9D.4",
          "confidence": "read"
        },
        {
          "at": "15B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM14",
      "active": "high",
      "pins": [
        {
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "9D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRD14",
      "active": "high",
      "pins": [
        {
          "at": "9D.7",
          "confidence": "read"
        },
        {
          "at": "7C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRD15",
      "active": "high",
      "pins": [
        {
          "at": "9D.9",
          "confidence": "read"
        },
        {
          "at": "7C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR12",
      "active": "high",
      "pins": [
        {
          "at": "7C.2",
          "confidence": "read"
        },
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "5D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR13",
      "active": "high",
      "pins": [
        {
          "at": "7C.7",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "5D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR14",
      "active": "high",
      "pins": [
        {
          "at": "7C.10",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "5D.11",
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
          "at": "7C.14",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR15",
      "active": "high",
      "pins": [
        {
          "at": "7C.15",
          "confidence": "read"
        },
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "5D.14",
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
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "5D.1",
          "confidence": "read"
        },
        {
          "at": "5B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PIL0",
      "active": "high",
      "pins": [
        {
          "at": "P.57",
          "confidence": "read"
        },
        {
          "at": "5D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PIL1",
      "active": "high",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "5D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PIL2",
      "active": "high",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "5D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PIL3",
      "active": "high",
      "pins": [
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "5D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LEV0",
      "active": "low",
      "printed": "LEV0~",
      "pins": [
        {
          "at": "5D.4",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LEV1",
      "active": "low",
      "printed": "LEV1~",
      "pins": [
        {
          "at": "5D.7",
          "confidence": "read"
        },
        {
          "at": "P.39",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LEV2",
      "active": "low",
      "printed": "LEV2~",
      "pins": [
        {
          "at": "5D.9",
          "confidence": "read"
        },
        {
          "at": "P.84",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LEV3",
      "active": "low",
      "printed": "LEV3~",
      "pins": [
        {
          "at": "5D.12",
          "confidence": "read"
        },
        {
          "at": "P.82",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MOPC",
      "active": "high",
      "pins": [
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "5B.13",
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
          "at": "7D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7D_13",
      "active": "none",
      "pins": [
        {
          "at": "R-7D-1.2",
          "confidence": "read"
        },
        {
          "at": "7D.13",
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
          "at": "5D.15",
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
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "15B.13",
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
          "at": "15B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CJARG",
      "active": "low",
      "printed": "CJARG~",
      "pins": [
        {
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "15B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BRXAD",
      "active": "low",
      "printed": "BRXAD~",
      "pins": [
        {
          "at": "15B.8",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ASH0",
      "active": "low",
      "printed": "ASH0~",
      "pins": [
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "3C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSH15",
      "active": "low",
      "printed": "BSH15~",
      "pins": [
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "3C.6",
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
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "3C.3",
          "confidence": "read"
        },
        {
          "at": "3C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALT",
      "active": "high",
      "pins": [
        {
          "at": "3C.8",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BMSRC",
      "active": "high",
      "pins": [
        {
          "at": "7D.6",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1006",
    "partNumber": "322005",
    "title": "OR Logic",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "OR logic in the NORD-10 CPU.",
    "printVersion": "IV",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "I",
        "eco": "_"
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322005.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322005.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322005.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322005.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322005.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322005.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322005.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322005.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322005.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322005.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322005.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322005.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1006-or-logic-files/sources/2A06-p9.png",
      "title": "2A06 OR LOGIC (book page 9)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 9,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "OR LOGIC",
      "source": 1,
      "sheetNumber": "2A06"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2739,
      "y": 321,
      "width": 88,
      "height": 364,
      "kind": "chip",
      "ref": "5C",
      "by": "tool",
      "score": 0.949
    },
    {
      "source": 1,
      "x": 2735,
      "y": 807,
      "width": 89,
      "height": 361,
      "kind": "chip",
      "ref": "7B",
      "by": "tool",
      "score": 0.958
    },
    {
      "source": 1,
      "x": 2730,
      "y": 1290,
      "width": 89,
      "height": 355,
      "kind": "chip",
      "ref": "15A",
      "by": "tool",
      "score": 0.921
    },
    {
      "source": 1,
      "x": 2198,
      "y": 802,
      "width": 89,
      "height": 360,
      "kind": "chip",
      "ref": "7C",
      "by": "tool",
      "score": 0.891
    },
    {
      "source": 1,
      "x": 1755,
      "y": 800,
      "width": 89,
      "height": 362,
      "kind": "chip",
      "ref": "3B",
      "by": "tool",
      "score": 0.913
    },
    {
      "source": 1,
      "x": 1193,
      "y": 795,
      "width": 88,
      "height": 363,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0.867
    },
    {
      "source": 1,
      "x": 1197,
      "y": 308,
      "width": 61,
      "height": 240,
      "kind": "gate",
      "ref": "11B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.403
    },
    {
      "source": 1,
      "x": 901,
      "y": 305,
      "width": 61,
      "height": 332,
      "kind": "gate",
      "ref": "13A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.835
    },
    {
      "source": 1,
      "x": 1449,
      "y": 1955,
      "width": 60,
      "height": 326,
      "kind": "gate",
      "ref": "9B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.819
    },
    {
      "source": 1,
      "x": 1463,
      "y": 310,
      "width": 61,
      "height": 335,
      "kind": "gate",
      "ref": "13B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.83
    },
    {
      "source": 1,
      "x": 1190,
      "y": 1363,
      "width": 59,
      "height": 327,
      "kind": "gate",
      "ref": "13D",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.868
    },
    {
      "source": 1,
      "x": 1183,
      "y": 1953,
      "width": 60,
      "height": 326,
      "kind": "gate",
      "ref": "9A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.742
    },
    {
      "source": 1,
      "x": 589,
      "y": 1948,
      "width": 60,
      "height": 325,
      "kind": "gate",
      "ref": "3C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.791
    },
    {
      "source": 1,
      "x": 1453,
      "y": 1365,
      "width": 62,
      "height": 328,
      "kind": "gate",
      "ref": "11D",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.782
    },
    {
      "source": 1,
      "x": 1893,
      "y": 1727,
      "width": 61,
      "height": 117,
      "kind": "gate",
      "ref": "17B",
      "gate": 1,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.366
    },
    {
      "source": 1,
      "x": 893,
      "y": 1125,
      "width": 63,
      "height": 120,
      "kind": "gate",
      "ref": "17B",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.315
    },
    {
      "source": 1,
      "x": 2978,
      "y": 340,
      "width": 48,
      "height": 61,
      "kind": "gate",
      "ref": "5A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.539
    },
    {
      "source": 1,
      "x": 2978,
      "y": 430,
      "width": 48,
      "height": 61,
      "kind": "gate",
      "ref": "5A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.494
    },
    {
      "source": 1,
      "x": 2978,
      "y": 521,
      "width": 48,
      "height": 61,
      "kind": "gate",
      "ref": "5A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.531
    },
    {
      "source": 1,
      "x": 2978,
      "y": 612,
      "width": 48,
      "height": 61,
      "kind": "gate",
      "ref": "5A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.478
    },
    {
      "source": 1,
      "x": 2973,
      "y": 1007,
      "width": 50,
      "height": 61,
      "kind": "gate",
      "ref": "5B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.606
    },
    {
      "source": 1,
      "x": 2973,
      "y": 916,
      "width": 50,
      "height": 61,
      "kind": "gate",
      "ref": "5B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.601
    },
    {
      "source": 1,
      "x": 2973,
      "y": 826,
      "width": 50,
      "height": 61,
      "kind": "gate",
      "ref": "5B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.468
    },
    {
      "source": 1,
      "x": 245,
      "y": 1981,
      "width": 45,
      "height": 62,
      "kind": "gate",
      "ref": "5B",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.306
    },
    {
      "source": 1,
      "x": 2501,
      "y": 1729,
      "width": 33,
      "height": 118,
      "kind": "gate",
      "ref": "7D",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.526
    },
    {
      "source": 1,
      "x": 385,
      "y": 1869,
      "width": 36,
      "height": 119,
      "kind": "gate",
      "ref": "7D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 449,
      "y": 543,
      "width": 42,
      "height": 55,
      "kind": "gate",
      "ref": "11A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.564
    },
    {
      "source": 1,
      "x": 449,
      "y": 665,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "11A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.579
    },
    {
      "source": 1,
      "x": 453,
      "y": 303,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "ref": "11A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.545
    },
    {
      "source": 1,
      "x": 452,
      "y": 423,
      "width": 36,
      "height": 56,
      "kind": "gate",
      "ref": "11A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.602
    },
    {
      "source": 1,
      "x": 448,
      "y": 910,
      "width": 35,
      "height": 56,
      "kind": "gate",
      "ref": "11A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.633
    },
    {
      "source": 1,
      "x": 450,
      "y": 790,
      "width": 33,
      "height": 57,
      "kind": "gate",
      "ref": "11A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.576
    },
    {
      "source": 1,
      "x": 897,
      "y": 713,
      "width": 32,
      "height": 94,
      "kind": "gate",
      "ref": "15B",
      "gate": 1,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 445,
      "y": 1280,
      "width": 30,
      "height": 91,
      "kind": "gate",
      "ref": "15B",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 594,
      "y": 1356,
      "width": 30,
      "height": 90,
      "kind": "gate",
      "ref": "15B",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2195,
      "y": 1372,
      "width": 89,
      "height": 298,
      "kind": "chip",
      "ref": "15D",
      "by": "tool",
      "score": 0.735
    },
    {
      "source": 1,
      "x": 2202,
      "y": 318,
      "width": 89,
      "height": 302,
      "kind": "chip",
      "ref": "11C",
      "by": "tool",
      "score": 0.812
    },
    {
      "source": 1,
      "x": 1758,
      "y": 315,
      "width": 90,
      "height": 300,
      "kind": "chip",
      "ref": "13C",
      "by": "tool",
      "score": 0.632
    },
    {
      "source": 1,
      "x": 1745,
      "y": 1960,
      "width": 90,
      "height": 293,
      "kind": "chip",
      "ref": "9C",
      "by": "tool",
      "score": 0.465
    },
    {
      "source": 1,
      "x": 2188,
      "y": 1965,
      "width": 90,
      "height": 295,
      "kind": "chip",
      "ref": "9D",
      "by": "tool",
      "score": 0.478
    },
    {
      "source": 1,
      "x": 1750,
      "y": 1370,
      "width": 89,
      "height": 298,
      "kind": "chip",
      "ref": "15C",
      "by": "tool",
      "score": 0.492
    },
    {
      "source": 1,
      "x": 745,
      "y": 1548,
      "width": 89,
      "height": 355,
      "kind": "chip",
      "ref": "5D",
      "by": "tool",
      "score": 0.754
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 9,
        "sheetNumber": "2A06",
        "revision": "1006/III, 1006/IV",
        "title": "OR LOGIC",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322005-5.jpg",
        "catalogueFile": "322005/322005-Component Side - PCB Version I old.jpg",
        "side": "component",
        "version": "I",
        "variant": "old",
        "caption": "Component side, PCB version I, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322005-6.jpg",
        "catalogueFile": "322005/322005-Solder Side - PCB Version I old.jpg",
        "side": "solder",
        "version": "I",
        "variant": "old",
        "caption": "Solder side, PCB version I, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322005-1.jpg",
        "catalogueFile": "322005/322005-Component Side - PCB Version IV old.jpg",
        "side": "component",
        "version": "IV",
        "variant": "old",
        "caption": "Component side, PCB version IV, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322005-2.jpg",
        "catalogueFile": "322005/322005-Solder Side - PCB Version IV old.jpg",
        "side": "solder",
        "version": "IV",
        "variant": "old",
        "caption": "Solder side, PCB version IV, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322005-3.jpg",
        "catalogueFile": "322005/322005-Component Side - PCB Version IV new.jpg",
        "side": "component",
        "version": "IV",
        "variant": "new",
        "caption": "Component side, PCB version IV, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322005-4.jpg",
        "catalogueFile": "322005/322005-Solder Side - PCB Version IV new.jpg",
        "side": "solder",
        "version": "IV",
        "variant": "new",
        "caption": "Solder side, PCB version IV, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322005.html",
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
      "x": 2739,
      "y": 321,
      "width": 88,
      "height": 364,
      "kind": "chip",
      "code": "5C",
      "type": "74175",
      "score": 0.949,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2733,
        "y": 181,
        "width": 100,
        "height": 643
      }
    },
    {
      "source": 1,
      "x": 2735,
      "y": 807,
      "width": 89,
      "height": 361,
      "kind": "chip",
      "code": "7B",
      "type": "74175",
      "score": 0.958,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2732,
        "y": 710,
        "width": 93,
        "height": 567
      }
    },
    {
      "source": 1,
      "x": 2730,
      "y": 1290,
      "width": 89,
      "height": 355,
      "kind": "chip",
      "code": "15A",
      "type": "74175",
      "score": 0.921,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2732,
        "y": 1211,
        "width": 84,
        "height": 509
      }
    },
    {
      "source": 1,
      "x": 2198,
      "y": 802,
      "width": 89,
      "height": 360,
      "kind": "chip",
      "code": "7C",
      "type": "74175",
      "score": 0.891,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2199,
        "y": 744,
        "width": 86,
        "height": 493
      }
    },
    {
      "source": 1,
      "x": 2195,
      "y": 1372,
      "width": 89,
      "height": 298,
      "kind": "chip",
      "code": "15D",
      "readBy": "a person, 2026-12-24",
      "score": 0.735,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S153; the chip catalogue has no 74S153 file, so the type is left empty",
      "found": {
        "x": 2192,
        "y": 1322,
        "width": 93,
        "height": 432
      }
    },
    {
      "source": 1,
      "x": 1297,
      "y": 1874,
      "width": 131,
      "height": 287,
      "kind": "chip",
      "score": 0.333,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no chip: the input pin numbers and signal names left of the 9B gate"
    },
    {
      "source": 1,
      "x": 2202,
      "y": 318,
      "width": 89,
      "height": 302,
      "kind": "chip",
      "code": "11C",
      "readBy": "a person, 2026-12-24",
      "score": 0.812,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S153; the chip catalogue has no 74S153 file, so the type is left empty",
      "found": {
        "x": 2202,
        "y": 281,
        "width": 87,
        "height": 379
      }
    },
    {
      "source": 1,
      "x": 745,
      "y": 1548,
      "width": 89,
      "height": 355,
      "kind": "chip",
      "code": "5D",
      "score": 0.754,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S158; the chip catalogue has no 74S158 file, so the type is left empty",
      "found": {
        "x": 745,
        "y": 1551,
        "width": 85,
        "height": 366
      }
    },
    {
      "source": 1,
      "x": 1755,
      "y": 800,
      "width": 89,
      "height": 362,
      "kind": "chip",
      "code": "3B",
      "type": "74157",
      "score": 0.913,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1754,
        "y": 790,
        "width": 80,
        "height": 385
      }
    },
    {
      "source": 1,
      "x": 1193,
      "y": 795,
      "width": 88,
      "height": 363,
      "kind": "chip",
      "code": "7A",
      "type": "74S157",
      "readBy": "a person, 2026-12-24",
      "score": 0.867,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1203,
        "y": 785,
        "width": 78,
        "height": 387
      }
    },
    {
      "source": 1,
      "x": 1758,
      "y": 315,
      "width": 90,
      "height": 300,
      "kind": "chip",
      "code": "13C",
      "readBy": "a person, 2026-12-24",
      "score": 0.632,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S153; the chip catalogue has no 74S153 file, so the type is left empty",
      "found": {
        "x": 1756,
        "y": 335,
        "width": 92,
        "height": 277
      }
    },
    {
      "source": 1,
      "x": 1745,
      "y": 1960,
      "width": 90,
      "height": 293,
      "kind": "chip",
      "code": "9C",
      "score": 0.465,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S153; the chip catalogue has no 74S153 file, so the type is left empty",
      "found": {
        "x": 1748,
        "y": 1943,
        "width": 84,
        "height": 295
      }
    },
    {
      "source": 1,
      "x": 2188,
      "y": 1965,
      "width": 90,
      "height": 295,
      "kind": "chip",
      "code": "9D",
      "readBy": "a person, 2026-12-24",
      "score": 0.478,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S153; the chip catalogue has no 74S153 file, so the type is left empty",
      "found": {
        "x": 2189,
        "y": 1995,
        "width": 82,
        "height": 293
      }
    },
    {
      "source": 1,
      "x": 1750,
      "y": 1370,
      "width": 89,
      "height": 298,
      "kind": "chip",
      "code": "15C",
      "score": 0.492,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S153; the chip catalogue has no 74S153 file, so the type is left empty",
      "found": {
        "x": 1752,
        "y": 1399,
        "width": 84,
        "height": 286
      }
    },
    {
      "source": 1,
      "x": 1190,
      "y": 2004,
      "width": 56,
      "height": 221,
      "kind": "chip",
      "score": 0.378,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no chip: this is the 9A AND-OR-INVERT gate, gate box 21"
    },
    {
      "source": 1,
      "x": 1197,
      "y": 308,
      "width": 61,
      "height": 240,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "11B",
      "type": "74H55",
      "readBy": "a person, 2026-12-24",
      "score": 0.403,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two 4-input ANDs into a NOR, H under it: 74H55 (1 pk in the parts list)",
      "found": {
        "x": 1193,
        "y": 314,
        "width": 66,
        "height": 216
      }
    },
    {
      "source": 1,
      "x": 901,
      "y": 305,
      "width": 61,
      "height": 332,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "13A",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.835,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with S under it: 74S64 (7 pk in the parts list: 13A, 13B, 13D, 11D, 3C, 9A, 9B)",
      "found": {
        "x": 898,
        "y": 370,
        "width": 65,
        "height": 202
      }
    },
    {
      "source": 1,
      "x": 1449,
      "y": 1955,
      "width": 60,
      "height": 326,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "9B",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.819,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with S under it: 74S64 (7 pk in the parts list: 13A, 13B, 13D, 11D, 3C, 9A, 9B)",
      "found": {
        "x": 1448,
        "y": 2014,
        "width": 60,
        "height": 215
      }
    },
    {
      "source": 1,
      "x": 1463,
      "y": 310,
      "width": 61,
      "height": 335,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "13B",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.83,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with S under it: 74S64 (7 pk in the parts list: 13A, 13B, 13D, 11D, 3C, 9A, 9B)",
      "found": {
        "x": 1465,
        "y": 372,
        "width": 59,
        "height": 212
      }
    },
    {
      "source": 1,
      "x": 1190,
      "y": 1363,
      "width": 59,
      "height": 327,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "13D",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.868,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with S under it: 74S64 (7 pk in the parts list: 13A, 13B, 13D, 11D, 3C, 9A, 9B)",
      "found": {
        "x": 1186,
        "y": 1436,
        "width": 64,
        "height": 189
      }
    },
    {
      "source": 1,
      "x": 1183,
      "y": 1953,
      "width": 60,
      "height": 326,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "9A",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.742,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with S under it: 74S64 (7 pk in the parts list: 13A, 13B, 13D, 11D, 3C, 9A, 9B)",
      "found": {
        "x": 1179,
        "y": 2032,
        "width": 63,
        "height": 173
      }
    },
    {
      "source": 1,
      "x": 589,
      "y": 1948,
      "width": 60,
      "height": 325,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "3C",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.791,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with S under it: 74S64 (7 pk in the parts list: 13A, 13B, 13D, 11D, 3C, 9A, 9B)",
      "found": {
        "x": 588,
        "y": 2023,
        "width": 60,
        "height": 175
      }
    },
    {
      "source": 1,
      "x": 1453,
      "y": 1365,
      "width": 62,
      "height": 328,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "11D",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.782,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with S under it: 74S64 (7 pk in the parts list: 13A, 13B, 13D, 11D, 3C, 9A, 9B)",
      "found": {
        "x": 1451,
        "y": 1455,
        "width": 63,
        "height": 158
      }
    },
    {
      "source": 1,
      "x": 1893,
      "y": 1727,
      "width": 61,
      "height": 117,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "17B",
      "type": "74H21",
      "readBy": "a person, 2026-12-24",
      "score": 0.366,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input AND: 74H21 (1 pk in the parts list); H written under it",
      "found": {
        "x": 1894,
        "y": 1739,
        "width": 56,
        "height": 101
      }
    },
    {
      "source": 1,
      "x": 893,
      "y": 1125,
      "width": 63,
      "height": 120,
      "kind": "gate",
      "gate": "and",
      "code": "17B",
      "type": "74H21",
      "readBy": "a person, 2026-12-24",
      "score": 0.315,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input AND: 74H21 (1 pk in the parts list)",
      "found": {
        "x": 889,
        "y": 1135,
        "width": 49,
        "height": 100
      }
    },
    {
      "source": 1,
      "x": 2978,
      "y": 340,
      "width": 48,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "5A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.539,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND buffer: 7437 (2 pk in the parts list: 5A, 5B)",
      "found": {
        "x": 2968,
        "y": 334,
        "width": 59,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 2973,
      "y": 1007,
      "width": 50,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "5B",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.606,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND buffer: 7437 (2 pk in the parts list: 5A, 5B)",
      "found": {
        "x": 2964,
        "y": 1016,
        "width": 60,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2501,
      "y": 1729,
      "width": 33,
      "height": 118,
      "kind": "gate",
      "gate": "nor",
      "code": "7D",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.526,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input NOR: 7425 (1 pk in the parts list)",
      "found": {
        "x": 2496,
        "y": 1751,
        "width": 37,
        "height": 78
      }
    },
    {
      "source": 1,
      "x": 2973,
      "y": 916,
      "width": 50,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "5B",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.601,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND buffer: 7437 (2 pk in the parts list: 5A, 5B)",
      "found": {
        "x": 2967,
        "y": 924,
        "width": 54,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 232,
      "y": 1956,
      "width": 47,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "score": 0.361,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the pin numbers 12, 13 and the left edge of the 5B gate in box 33"
    },
    {
      "source": 1,
      "x": 2973,
      "y": 826,
      "width": 50,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "5B",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.468,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND buffer: 7437 (2 pk in the parts list: 5A, 5B)",
      "found": {
        "x": 2970,
        "y": 835,
        "width": 48,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2978,
      "y": 430,
      "width": 48,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "5A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.494,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND buffer: 7437 (2 pk in the parts list: 5A, 5B)",
      "found": {
        "x": 2975,
        "y": 433,
        "width": 46,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 245,
      "y": 1981,
      "width": 45,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "5B",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND buffer: 7437 (2 pk in the parts list: 5A, 5B)",
      "found": {
        "x": 255,
        "y": 1986,
        "width": 54,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 449,
      "y": 543,
      "width": 42,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.564,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter with S under it: 74S04 (1 pk in the parts list)"
    },
    {
      "source": 1,
      "x": 2978,
      "y": 521,
      "width": 48,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "5A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.531,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND buffer: 7437 (2 pk in the parts list: 5A, 5B)",
      "found": {
        "x": 2973,
        "y": 535,
        "width": 48,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 2978,
      "y": 612,
      "width": 48,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "5A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.478,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND buffer: 7437 (2 pk in the parts list: 5A, 5B)",
      "found": {
        "x": 2973,
        "y": 624,
        "width": 44,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 449,
      "y": 665,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.579,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter with S under it: 74S04 (1 pk in the parts list)"
    },
    {
      "source": 1,
      "x": 453,
      "y": 303,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.545,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter with S under it: 74S04 (1 pk in the parts list)"
    },
    {
      "source": 1,
      "x": 452,
      "y": 423,
      "width": 36,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.602,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter with S under it: 74S04 (1 pk in the parts list)"
    },
    {
      "source": 1,
      "x": 448,
      "y": 910,
      "width": 35,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.633,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter with S under it: 74S04 (1 pk in the parts list)"
    },
    {
      "source": 1,
      "x": 450,
      "y": 790,
      "width": 33,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.576,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter with S under it: 74S04 (1 pk in the parts list)"
    },
    {
      "source": 1,
      "x": 897,
      "y": 713,
      "width": 32,
      "height": 94,
      "kind": "gate",
      "code": "15B",
      "type": "74S10",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; 3-input NAND with S under it: 74S10 (1 pk in the parts list)"
    },
    {
      "source": 1,
      "x": 445,
      "y": 1280,
      "width": 30,
      "height": 91,
      "kind": "gate",
      "code": "15B",
      "type": "74S10",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; 3-input NAND with S under it: 74S10 (1 pk in the parts list)"
    },
    {
      "source": 1,
      "x": 594,
      "y": 1356,
      "width": 30,
      "height": 90,
      "kind": "gate",
      "code": "15B",
      "type": "74S10",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; 3-input NAND with S under it: 74S10 (1 pk in the parts list)"
    },
    {
      "source": 1,
      "x": 385,
      "y": 1869,
      "width": 36,
      "height": 119,
      "kind": "gate",
      "code": "7D",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nor; 4-input NOR: 7425 (1 pk in the parts list); pins 13 and 11 to 8 are numbered"
    }
  ]
}
