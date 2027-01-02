{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 9,
    "modified": "2027-01-02T01:17:08Z"
  },
  "sheet": {
    "id": "2A61",
    "title": "HP PARITY",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 74
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list printed on the page: 3 pk 7400, 1 pk 7402, 3 pk 7404, 1 pk 7408, 3 pk 7430, 1 pk 7437, 5 pk 7438, 5 pk 7474, 4 pk 7486, 4 pk 74107, 2 pk 74180, 1 pk 74191; 33 pk, 68 Term. The 33 positions read on the drawing add up to this list type by type.\nsheet 1: Only 74191 (1D) and 74180 (12C, 1A) are printed in their boxes. Every other type is worked out: the five positions drawn as pointed gates with the double line of an open collector output and the 7400 pin groups are the 5 pk 7438; the one position drawn as a pointed gate without that line (3C) is the 1 pk 7437; the box gates with 7400 pin groups (6A, 4A, 9C) are the 3 pk 7400; the gates with pins 2,3>1 and 5,6>4 (19A) the 7402; the AND boxes (16A) the 7408; the inverters (15C, 13B, 5C) the 3 pk 7404; the eight-input gates (9B, 11B, 1B) the 3 pk 7430; the = boxes (19D, 17C, 13D, 7D) the 4 pk 7486; the flip-flop halves with pins 1-6 or 8-13 and a D input (17D, 15D, 11D, 9D, 5D) the 5 pk 7474; the halves with the 74107 pins (3B, 5B, 7B, 1C) the 4 pk 74107.\nsheet 1: The circled numbers run from 4 to 83 and the names printed at them are the card's own (NCL, DW0-7, DRT0-7, WDT0-7 ...), not the I/O bus names, so no connector file is named for the plug.\nsheet 1: No resistor has a printed name. R-1D-1: \"1,5K\" from the printed +5V to VB (below 1D). R-3D-1 (\"1,5K\") on the WDTP line above the top 3D gate; R-19B-1 (\"1,5K\") on the WDT0 line; R-16B-1, R-16B-2, R-13A-1, R-13A-2, R-13A-3, R-7C-1, R-3D-2: the pull-ups on the WDT1 to WDT7 lines, drawn with NO value. R-3D-3 (\"1,5K\") on the output of 3D pin 11, R-3D-4 (\"1,5K\") on the output of 3D pin 8. R-5C-1 (\"1K\") on the 7TR line at circle 20. R-13B-1 (\"620 ohm\") and R-13B-2 (\"1,5K\") on DRTP at circle 52; R-6A-1 (\"620 ohm\") and R-6A-2 (\"1,5K\") on DRT0 at circle 50; R-4A-1 and R-4A-2 on DRT7 at circle 36, drawn with NO value. Pin 1 is the supply or upper end, pin 2 the signal end; for the resistors that go down to ground pin 1 is the signal end and pin 2 the ground end.\nsheet 1: The supply end of every pull-up except R-1D-1 is a bare bar with no text. The same bar is drawn under the text +5V at R-1D-1, so those ends are written on +5V as inferred.\nsheet 1: At circles 48, 46, 44, 42, 40 and 38 (DRT1 to DRT6, level 0) the line carries a dot with a U-shaped mark above it and the same mark upside down below it. This is not a part symbol with a value; it stands where circle 50 (DRT0), circle 52 (DRTP) and circle 36 (DRT7) have a resistor up to the supply bar and a resistor down to ground. OPEN: whether each mark is such a resistor pair. No part is written for them.\nsheet 1: 13A gate with inputs 4 and 5 (the CRC4 gate): the drawing prints 5 at the output as well. Pin 5 is an input of that gate, so the output is written as pin 6 of the 7438 and marked inferred.\nsheet 1: 15C inverter on the WDT1 line: the drawing prints 5 at the input and 5 at the output. The output is written as pin 6 of the 7404 and marked inferred.\nsheet 1: 4A gate with inputs 12 and 13 (DRT4): the number at the output is smeared in the scan; written as pin 11 and marked inferred.\nsheet 1: 15C inverter between pins 3 and 4 of 12C is drawn turned round: its point is at the left, pin 13 (in) at the right, pin 12 (out) at the left.\nsheet 1: NCL (circle 6) runs down one vertical line with a dot at 3D pin 1, 19B pins 12 and 2, 16B pins 12 and 2, 13A pin 10, 7C pins 5 and 2, and ends in the corner at 7C pin 12. EN (circle 8) runs up the vertical line left of it with a dot at 3D pin 4, 7C pin 10, 13A pins 2, 5 and 13, 16B pins 10 and 5, 19B pin 5, and ends in the corner at 19B pin 10. Every other crossing of these two lines with the DW and CRC lines has no dot.\nsheet 1: Each WDT line joins two gate outputs: the DW gate at its circle and, through a vertical line with a dot at each end, the CRC gate below it with the pull-up resistor. WDTP joins 3D pin 3 and 19B pin 8.\nsheet 1: Circles 78, 76, 74, 72 are drawn to a ground symbol lying on its side; circles 70, 68, 66, 64, 62 to a ground symbol below them.\nsheet 1: The names CRCP 0, CRC0 0, CRC1 0, CRC2 1, CRC3 0, CRC4 1, CRC5 0, CRC6 0, CRC7 0 are printed only at the gate inputs on the left. The flip-flops are labelled CRC P, CRC 0 ... CRC 7 inside their boxes with the outputs marked 0 and 1; each has an open flag WITHOUT a name on one output: on the 0 output of CRC P, 0, 1, 3, 5, 6, 7 and on the 1 output (pin 5) of CRC 2 and CRC 4, which fits the level digits of the names. The joining of flag and name is worked out from that, not printed: 17D.6, 17D.8, 15D.6, 11D.8, 9D.8, 5D.8, 5D.6 and the gate inputs 16B.9 and 13A.4 are marked inferred.\nsheet 1: 15D pin 6: the digit at the 0 output of CRC 1 is damaged in the scan and read as 6 (the half has pins 1 to 5 printed). The 0 outputs of CRC 2 (11D) and CRC 4 (9D) have no pin number and no wire.\nsheet 1: VB is the name on the flag at the 1,5K pull-up from +5V; the same wire goes to circle 5, printed SHTE with level digit 0. VB is printed again at 19D pins 2 and 12.\nsheet 1: 12C: eight lines leave the bottom of the box with NO pin numbers printed, so which data input of the 74180 each one reaches is not on the drawing and the eight pins are left unwritten. In drawn order from left to right the lines end with a dot on: 19D_11 (19D pin 11), 15C_6 (15C pin 6), 15C_4 (15C pin 4), 13B_12 (13B pin 12), 13B_2 (13B pin 2), 13B_4 (13B pin 4), 13B_8 (13B pin 8), 5C_12 (5C pin 12). The line of 19D pin 3 to 19D pin 4 crosses all eight with no dot.\nsheet 1: EVEN with level 0 is printed at the flag on the wire 12C pin 3 - 15C pin 12 and at a short stub on 1A pin 3; EVEN with level 1 at circle 34 (wire to 12C pin 4 and 15C pin 13, with a second flag without a name) and at a short stub on 1A pin 4.\nsheet 1: 5D_5 is the 1 output of CRC 7 (5D pin 5): a vertical line up the page with a dot at 7D pin 5, 13D pin 10, 13D pin 2, 17C pin 5, then over the top to 19D pin 5.\nsheet 1: 3D_11 (output of the 3D gate fed by CRC, circle 12) goes up one vertical line with a dot at the branch to pin 1 or 13 of every flip-flop half; 3D_8 (output of the 3D gate fed by CL, circle 14) goes up the line right of it with a dot at pin 3 or 11 of every half. The branches to 15D pin 1, 11D pin 1, 11D pin 13 and 5D pin 13 cross a feedback line just above the box with no dot.\nsheet 1: TMP (circle 30) goes up one vertical line with dots at 13B pin 5, 15D pin 4 and 17D pin 10 and ends in the corner to 17D pin 4. Pin 4 of CRC 2 (11D), pin 10 of CRC 6 (5D) and pin 4 of CRC 7 (5D) are not drawn.\nsheet 1: 11D pin 10: the line from 9C pin 8 goes up to a stub at the bottom of the CRC 3 box with NO pin number; the bottom stub of the other halves is pin 4 or 10, so it is written as pin 10 and marked inferred.\nsheet 1: 7TR with level 0 is printed at circle 20, 7TR with level 1 at the flag on 5C pin 10, at 9C pin 9 and at 11B pin 3.\nsheet 1: The line from 9C pin 5 up to 13B pin 6 and the line from 9C pin 4 down to circle 20 turn at the same x but do not touch.\nsheet 1: 1D: pin 4 to a ground symbol; pins 15, 1, 10, 9 joined on one line to a ground symbol; pin 5 to a ground symbol; pin 11 from the name STP with level 0; pin 14 from circle 39; pin 2 to the flag WO.\nsheet 1: The outputs of 6A and 4A carry two names: DRTn with level 1 at the circle (25, 27, 21, 23, 11, 13, 7, 9) and SR7 ... SR0 with level 1 on the line to the 74180 (1A) and the LRC flip-flops (\"TO SR7\" on DRT0, then SR6, SR5, SR4, SR3, SR2, SR1, SR0 on DRT1 ... DRT7). The nets are named DRT0 ... DRT7.\nsheet 1: Each of these eight lines has a dot on one of the eight lines down from 1A (pins 8, 9, 10, 11, 12, 13, 1, 2 printed under the box) and crosses the others with no dot.\nsheet 1: The inputs of 9B and 11B are short stubs with a name: 9B pin 4 DRT0 0, pin 3 DRT1 0, pin 2 DRT2 0, pin 1 DRT3 1, pin 12 DRT4 0, pin 11 DRT5 0, pin 5 DRT6 1, pin 6 DRT7 1; 11B pin 6 DRT7 1, pin 5 DRT6 1, pin 4 DRT5 1, pin 1 DRT4 1, pin 12 DRT3 0, pin 2 DRT2 0, pin 11 DRTP 0, pin 3 7TR 1. They are joined by name to the lines at the circles. Open flags without a name stand on the level 0 lines of DRT0 to DRT5 and on the level 1 lines of DRT1, DRT2, DRT3, DRT4, DRT6, DRT7.\nsheet 1: 3C_6 (line up from 3C pin 6) has dots at 4A pin 1, 4A pin 13, 6A pin 1 and ends at 6A pin 12; 3C_8 (line up from 3C pin 8) has dots at 4A pin 4, 4A pin 9, 6A pin 4 and ends at 6A pin 9. The DRT lines from the circles cross both with no dot.\nsheet 1: TEST with level 1 is printed at the flag on 5C pin 6 (which also goes to 3C pin 4) and at 3C pin 10.\nsheet 1: The halves are labelled LRC0 (3B pins 13, 4, 12, 1, 2), LRC1 (5B 10, 11, 9, 8, 6), LRC2 (3B 10, 11, 9, 8, 6), LRC3 (5B 13, 4, 12, 1, 2), LRC4 (7B 13, 4, 12, 1, 2), LRC5 (7B 10, \"8,11\", 9, 6; drawn without a box), LRC6 (1C 13, 4, 12, 1, 2), LRC7 (1C 10, 11, 9, 8, 6). The two data pins of each half are joined to the DRT line of that bit.\nsheet 1: STP with level 0 is printed at the flag on 3C pin 3 and at 1D pin 11. From 3C pin 3 the wire goes to 3B pin 13 and down one vertical line with a dot at the branch to pin 10 or 13 of every LRC half. The output of 3C pin 11 has the flag RCTF with level 1 and goes up the vertical line right of it with a dot at pin 9 or 12 of every half; RCTF 1 is printed again at 16A pin 1.\nsheet 1: Circle 29 is printed SB10 with level 0 and (PARITY ERROR); circle 24 SB6 with level 0 and (LRC ERROR); circle 4 INHIBIT RC with level 0.\nsheet 1: Circle 10 is joined to circle 81 (TAPE WRITE CLOCK, level 0), circle 17 to circle 83 (WRS, level 0, \"Write Reset\"), circle 82 to circle 80 and a ground symbol. The page prints \"( ) = 7 TRACKS TAPE\": the letters in brackets at the circles (C, B, A, 8, 4, 2, 1) are the 7-track names of those lines.\nsheet 1: No supply pins of the chips are drawn on this page; none are written."
  },
  "parts": [
    {
      "ref": "1D",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9D",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "74107",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17C",
      "type": "7486",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "7438",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19B",
      "type": "7438",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "7438",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13D",
      "type": "7486",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3D",
      "type": "7438",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7C",
      "type": "7438",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3C",
      "type": "7437",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7D",
      "type": "7486",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11B",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19D",
      "type": "7486",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19A",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15C",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9B",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17D",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15D",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "74107",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "74107",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1C",
      "type": "74107",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "74180",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "1A",
      "type": "74180",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-13A-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-13A-2",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-13A-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-13B-1",
      "type": "R",
      "confidence": "read",
      "value": "620OHM",
      "page": "1"
    },
    {
      "ref": "R-13B-2",
      "type": "R",
      "confidence": "read",
      "value": "1.5KOHM",
      "page": "1"
    },
    {
      "ref": "R-16B-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16B-2",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-19B-1",
      "type": "R",
      "confidence": "read",
      "value": "1.5KOHM",
      "page": "1"
    },
    {
      "ref": "R-1D-1",
      "type": "R",
      "confidence": "read",
      "value": "1.5KOHM",
      "page": "1"
    },
    {
      "ref": "R-3D-1",
      "type": "R",
      "confidence": "read",
      "value": "1.5KOHM",
      "page": "1"
    },
    {
      "ref": "R-3D-2",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-3D-3",
      "type": "R",
      "confidence": "read",
      "value": "1.5KOHM",
      "page": "1"
    },
    {
      "ref": "R-3D-4",
      "type": "R",
      "confidence": "read",
      "value": "1.5KOHM",
      "page": "1"
    },
    {
      "ref": "R-4A-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-4A-2",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-5C-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-6A-1",
      "type": "R",
      "confidence": "read",
      "value": "620OHM",
      "page": "1"
    },
    {
      "ref": "R-6A-2",
      "type": "R",
      "confidence": "read",
      "value": "1.5KOHM",
      "page": "1"
    },
    {
      "ref": "R-7C-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "3D/3",
      "part": "3D",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "3D/6",
      "part": "3D",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "3D/8",
      "part": "3D",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3D/11",
      "part": "3D",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "19B/3",
      "part": "19B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "19B/6",
      "part": "19B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "19B/8",
      "part": "19B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "19B/11",
      "part": "19B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "16B/3",
      "part": "16B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "16B/6",
      "part": "16B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16B/8",
      "part": "16B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "16B/11",
      "part": "16B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "13A/3",
      "part": "13A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "13A/6",
      "part": "13A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "13A/8",
      "part": "13A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13A/11",
      "part": "13A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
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
      "id": "3C/3",
      "part": "3C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "3C/6",
      "part": "3C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "3C/8",
      "part": "3C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3C/11",
      "part": "3C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "6A/3",
      "part": "6A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "6A/6",
      "part": "6A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "6A/8",
      "part": "6A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6A/11",
      "part": "6A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "4A/3",
      "part": "4A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "4A/6",
      "part": "4A",
      "kind": "nand",
      "inputs": [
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
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4A/11",
      "part": "4A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "9C/6",
      "part": "9C",
      "kind": "nand",
      "inputs": [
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
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "9C/11",
      "part": "9C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "19A/1",
      "part": "19A",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "19A/4",
      "part": "19A",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "16A/3",
      "part": "16A",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "16A/6",
      "part": "16A",
      "kind": "and",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16A/8",
      "part": "16A",
      "kind": "and",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "16A/11",
      "part": "16A",
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "15C/2",
      "part": "15C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "15C/4",
      "part": "15C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "15C/6",
      "part": "15C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "15C/12",
      "part": "15C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "13B/2",
      "part": "13B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "13B/4",
      "part": "13B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "13B/6",
      "part": "13B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "13B/8",
      "part": "13B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13B/10",
      "part": "13B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "13B/12",
      "part": "13B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "5C/2",
      "part": "5C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "5C/4",
      "part": "5C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "5C/6",
      "part": "5C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5C/8",
      "part": "5C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5C/10",
      "part": "5C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "5C/12",
      "part": "5C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "9B/8",
      "part": "9B",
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
      "id": "11B/8",
      "part": "11B",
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
      "id": "1B/8",
      "part": "1B",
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
      "id": "19D/3",
      "part": "19D",
      "kind": "other",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "19D/6",
      "part": "19D",
      "kind": "other",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "19D/8",
      "part": "19D",
      "kind": "other",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "19D/11",
      "part": "19D",
      "kind": "other",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "17C/3",
      "part": "17C",
      "kind": "other",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "17C/6",
      "part": "17C",
      "kind": "other",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "17C/8",
      "part": "17C",
      "kind": "other",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "17C/11",
      "part": "17C",
      "kind": "other",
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
      "kind": "other",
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
      "kind": "other",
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
      "kind": "other",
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
      "kind": "other",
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
      "kind": "other",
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
      "kind": "other",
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
      "kind": "other",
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
      "name": "NCL",
      "active": "low",
      "printed": "NCL~",
      "pins": [
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "3D.1",
          "confidence": "read"
        },
        {
          "at": "19B.12",
          "confidence": "read"
        },
        {
          "at": "19B.2",
          "confidence": "read"
        },
        {
          "at": "16B.12",
          "confidence": "read"
        },
        {
          "at": "16B.2",
          "confidence": "read"
        },
        {
          "at": "13A.10",
          "confidence": "read"
        },
        {
          "at": "7C.5",
          "confidence": "read"
        },
        {
          "at": "7C.2",
          "confidence": "read"
        },
        {
          "at": "7C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EN",
      "active": "high",
      "pins": [
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "3D.4",
          "confidence": "read"
        },
        {
          "at": "19B.10",
          "confidence": "read"
        },
        {
          "at": "19B.5",
          "confidence": "read"
        },
        {
          "at": "16B.5",
          "confidence": "read"
        },
        {
          "at": "16B.10",
          "confidence": "read"
        },
        {
          "at": "13A.13",
          "confidence": "read"
        },
        {
          "at": "13A.5",
          "confidence": "read"
        },
        {
          "at": "13A.2",
          "confidence": "read"
        },
        {
          "at": "7C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW7",
      "active": "high",
      "pins": [
        {
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "19B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW6",
      "active": "high",
      "pins": [
        {
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "19B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW5",
      "active": "high",
      "pins": [
        {
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "16B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW4",
      "active": "high",
      "pins": [
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW3",
      "active": "high",
      "pins": [
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "13A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW2",
      "active": "high",
      "pins": [
        {
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "7C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW1",
      "active": "high",
      "pins": [
        {
          "at": "P.31",
          "confidence": "read"
        },
        {
          "at": "7C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW0",
      "active": "high",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "7C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_5",
      "active": "none",
      "pins": [
        {
          "at": "12C.5",
          "confidence": "read"
        },
        {
          "at": "3D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WDTP",
      "active": "low",
      "printed": "WDTP~",
      "pins": [
        {
          "at": "3D.3",
          "confidence": "read"
        },
        {
          "at": "19B.8",
          "confidence": "read"
        },
        {
          "at": "R-3D-1.2",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "19D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WDT0",
      "active": "low",
      "printed": "WDT0~",
      "pins": [
        {
          "at": "19B.11",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "19B.6",
          "confidence": "read"
        },
        {
          "at": "R-19B-1.2",
          "confidence": "read"
        },
        {
          "at": "19D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WDT1",
      "active": "low",
      "printed": "WDT1~",
      "pins": [
        {
          "at": "19B.3",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "16B.6",
          "confidence": "read"
        },
        {
          "at": "R-16B-1.2",
          "confidence": "read"
        },
        {
          "at": "15C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WDT2",
      "active": "low",
      "printed": "WDT2~",
      "pins": [
        {
          "at": "16B.11",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "16B.8",
          "confidence": "read"
        },
        {
          "at": "R-16B-2.2",
          "confidence": "read"
        },
        {
          "at": "15C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WDT3",
      "active": "low",
      "printed": "WDT3~",
      "pins": [
        {
          "at": "16B.3",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "13A.11",
          "confidence": "read"
        },
        {
          "at": "R-13A-1.2",
          "confidence": "read"
        },
        {
          "at": "13B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WDT4",
      "active": "low",
      "printed": "WDT4~",
      "pins": [
        {
          "at": "13A.8",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "13A.6",
          "confidence": "inferred"
        },
        {
          "at": "R-13A-2.2",
          "confidence": "read"
        },
        {
          "at": "13B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WDT5",
      "active": "low",
      "printed": "WDT5~",
      "pins": [
        {
          "at": "7C.6",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        },
        {
          "at": "13A.3",
          "confidence": "read"
        },
        {
          "at": "R-13A-3.2",
          "confidence": "read"
        },
        {
          "at": "13B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WDT6",
      "active": "low",
      "printed": "WDT6~",
      "pins": [
        {
          "at": "7C.3",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "7C.8",
          "confidence": "read"
        },
        {
          "at": "R-7C-1.2",
          "confidence": "read"
        },
        {
          "at": "13B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WDT7",
      "active": "low",
      "printed": "WDT7~",
      "pins": [
        {
          "at": "7C.11",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "3D.6",
          "confidence": "read"
        },
        {
          "at": "R-3D-2.2",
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
          "at": "R-3D-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-19B-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-16B-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-16B-2.1",
          "confidence": "inferred"
        },
        {
          "at": "R-13A-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-13A-2.1",
          "confidence": "inferred"
        },
        {
          "at": "R-13A-3.1",
          "confidence": "inferred"
        },
        {
          "at": "R-7C-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-3D-2.1",
          "confidence": "inferred"
        },
        {
          "at": "R-1D-1.1",
          "confidence": "read"
        },
        {
          "at": "R-3D-3.1",
          "confidence": "inferred"
        },
        {
          "at": "R-3D-4.1",
          "confidence": "inferred"
        },
        {
          "at": "R-5C-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-13B-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-6A-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-4A-1.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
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
          "at": "1D.4",
          "confidence": "read"
        },
        {
          "at": "1D.15",
          "confidence": "read"
        },
        {
          "at": "1D.1",
          "confidence": "read"
        },
        {
          "at": "1D.10",
          "confidence": "read"
        },
        {
          "at": "1D.9",
          "confidence": "read"
        },
        {
          "at": "1D.5",
          "confidence": "read"
        },
        {
          "at": "R-13B-2.2",
          "confidence": "read"
        },
        {
          "at": "R-6A-2.2",
          "confidence": "read"
        },
        {
          "at": "R-4A-2.2",
          "confidence": "read"
        },
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CRCP",
      "active": "low",
      "printed": "CRCP~",
      "pins": [
        {
          "at": "19B.9",
          "confidence": "read"
        },
        {
          "at": "17D.6",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "CRC0",
      "active": "low",
      "printed": "CRC0~",
      "pins": [
        {
          "at": "19B.4",
          "confidence": "read"
        },
        {
          "at": "17D.8",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "CRC1",
      "active": "low",
      "printed": "CRC1~",
      "pins": [
        {
          "at": "16B.4",
          "confidence": "read"
        },
        {
          "at": "15D.6",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "CRC2",
      "active": "high",
      "pins": [
        {
          "at": "16B.9",
          "confidence": "inferred"
        },
        {
          "at": "11D.5",
          "confidence": "read"
        },
        {
          "at": "13D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CRC3",
      "active": "low",
      "printed": "CRC3~",
      "pins": [
        {
          "at": "13A.12",
          "confidence": "read"
        },
        {
          "at": "11D.8",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "CRC4",
      "active": "high",
      "pins": [
        {
          "at": "13A.4",
          "confidence": "inferred"
        },
        {
          "at": "9D.5",
          "confidence": "read"
        },
        {
          "at": "7D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CRC5",
      "active": "low",
      "printed": "CRC5~",
      "pins": [
        {
          "at": "13A.1",
          "confidence": "read"
        },
        {
          "at": "9D.8",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "CRC6",
      "active": "low",
      "printed": "CRC6~",
      "pins": [
        {
          "at": "7C.9",
          "confidence": "read"
        },
        {
          "at": "5D.8",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "CRC7",
      "active": "low",
      "printed": "CRC7~",
      "pins": [
        {
          "at": "3D.5",
          "confidence": "read"
        },
        {
          "at": "5D.6",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "VB",
      "active": "high",
      "pins": [
        {
          "at": "R-1D-1.2",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "19D.2",
          "confidence": "read"
        },
        {
          "at": "19D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19D_3",
      "active": "none",
      "pins": [
        {
          "at": "19D.3",
          "confidence": "read"
        },
        {
          "at": "19D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19D_11",
      "active": "none",
      "pins": [
        {
          "at": "19D.11",
          "confidence": "read"
        },
        {
          "at": "19D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15C_6",
      "active": "none",
      "pins": [
        {
          "at": "15C.6",
          "confidence": "inferred"
        },
        {
          "at": "17C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15C_4",
      "active": "none",
      "pins": [
        {
          "at": "15C.4",
          "confidence": "read"
        },
        {
          "at": "17C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_12",
      "active": "none",
      "pins": [
        {
          "at": "13B.12",
          "confidence": "read"
        },
        {
          "at": "13D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_2",
      "active": "none",
      "pins": [
        {
          "at": "13B.2",
          "confidence": "read"
        },
        {
          "at": "13D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_4",
      "active": "none",
      "pins": [
        {
          "at": "13B.4",
          "confidence": "read"
        },
        {
          "at": "7D.10",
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
          "at": "7D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_12",
      "active": "none",
      "pins": [
        {
          "at": "5C.12",
          "confidence": "read"
        },
        {
          "at": "7D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EVEN",
      "active": "low",
      "printed": "EVEN~",
      "pins": [
        {
          "at": "12C.3",
          "confidence": "read"
        },
        {
          "at": "15C.12",
          "confidence": "read"
        },
        {
          "at": "1A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EVEN",
      "active": "high",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "12C.4",
          "confidence": "read"
        },
        {
          "at": "15C.13",
          "confidence": "read"
        },
        {
          "at": "1A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19D_6",
      "active": "none",
      "pins": [
        {
          "at": "19D.6",
          "confidence": "read"
        },
        {
          "at": "17D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5D_5",
      "active": "none",
      "pins": [
        {
          "at": "5D.5",
          "confidence": "read"
        },
        {
          "at": "19D.5",
          "confidence": "read"
        },
        {
          "at": "17C.5",
          "confidence": "read"
        },
        {
          "at": "13D.2",
          "confidence": "read"
        },
        {
          "at": "13D.10",
          "confidence": "read"
        },
        {
          "at": "7D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17D_5",
      "active": "none",
      "pins": [
        {
          "at": "17D.5",
          "confidence": "read"
        },
        {
          "at": "19D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19D_8",
      "active": "none",
      "pins": [
        {
          "at": "19D.8",
          "confidence": "read"
        },
        {
          "at": "17D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17D_9",
      "active": "none",
      "pins": [
        {
          "at": "17D.9",
          "confidence": "read"
        },
        {
          "at": "17C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17C_3",
      "active": "none",
      "pins": [
        {
          "at": "17C.3",
          "confidence": "read"
        },
        {
          "at": "15D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15D_5",
      "active": "none",
      "pins": [
        {
          "at": "15D.5",
          "confidence": "read"
        },
        {
          "at": "17C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17C_6",
      "active": "none",
      "pins": [
        {
          "at": "17C.6",
          "confidence": "read"
        },
        {
          "at": "17C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17C_8",
      "active": "none",
      "pins": [
        {
          "at": "17C.8",
          "confidence": "read"
        },
        {
          "at": "11D.2",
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
          "at": "13D.12",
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
          "at": "11D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_9",
      "active": "none",
      "pins": [
        {
          "at": "11D.9",
          "confidence": "read"
        },
        {
          "at": "13D.9",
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
          "at": "13D.5",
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
          "at": "9D.2",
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
          "at": "7D.9",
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
          "at": "9D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_9",
      "active": "none",
      "pins": [
        {
          "at": "9D.9",
          "confidence": "read"
        },
        {
          "at": "7D.12",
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
          "at": "5D.12",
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
          "at": "7D.2",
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
          "at": "5D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CRC",
      "active": "high",
      "pins": [
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "3D.13",
          "confidence": "read"
        },
        {
          "at": "3D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3D_11",
      "active": "none",
      "pins": [
        {
          "at": "3D.11",
          "confidence": "read"
        },
        {
          "at": "R-3D-3.2",
          "confidence": "read"
        },
        {
          "at": "17D.1",
          "confidence": "read"
        },
        {
          "at": "17D.13",
          "confidence": "read"
        },
        {
          "at": "15D.1",
          "confidence": "read"
        },
        {
          "at": "11D.1",
          "confidence": "read"
        },
        {
          "at": "11D.13",
          "confidence": "read"
        },
        {
          "at": "9D.1",
          "confidence": "read"
        },
        {
          "at": "9D.13",
          "confidence": "read"
        },
        {
          "at": "5D.13",
          "confidence": "read"
        },
        {
          "at": "5D.1",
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
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "3D.9",
          "confidence": "read"
        },
        {
          "at": "3D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3D_8",
      "active": "none",
      "pins": [
        {
          "at": "3D.8",
          "confidence": "read"
        },
        {
          "at": "R-3D-4.2",
          "confidence": "read"
        },
        {
          "at": "17D.3",
          "confidence": "read"
        },
        {
          "at": "17D.11",
          "confidence": "read"
        },
        {
          "at": "15D.3",
          "confidence": "read"
        },
        {
          "at": "11D.3",
          "confidence": "read"
        },
        {
          "at": "11D.11",
          "confidence": "read"
        },
        {
          "at": "9D.3",
          "confidence": "read"
        },
        {
          "at": "9D.11",
          "confidence": "read"
        },
        {
          "at": "5D.11",
          "confidence": "read"
        },
        {
          "at": "5D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TMP",
      "active": "low",
      "printed": "TMP~",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "17D.4",
          "confidence": "read"
        },
        {
          "at": "17D.10",
          "confidence": "read"
        },
        {
          "at": "15D.4",
          "confidence": "read"
        },
        {
          "at": "13B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_6",
      "active": "none",
      "pins": [
        {
          "at": "13B.6",
          "confidence": "read"
        },
        {
          "at": "9C.10",
          "confidence": "read"
        },
        {
          "at": "9C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7TR",
      "active": "low",
      "printed": "7TR~",
      "pins": [
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "R-5C-1.2",
          "confidence": "read"
        },
        {
          "at": "5C.11",
          "confidence": "read"
        },
        {
          "at": "9C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7TR",
      "active": "high",
      "pins": [
        {
          "at": "5C.10",
          "confidence": "read"
        },
        {
          "at": "9C.9",
          "confidence": "read"
        },
        {
          "at": "11B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9C_8",
      "active": "none",
      "pins": [
        {
          "at": "9C.8",
          "confidence": "read"
        },
        {
          "at": "11D.10",
          "confidence": "inferred"
        },
        {
          "at": "9D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9C_6",
      "active": "none",
      "pins": [
        {
          "at": "9C.6",
          "confidence": "read"
        },
        {
          "at": "9D.10",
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
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "1D.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STP",
      "active": "high",
      "pins": [
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "3C.1",
          "confidence": "read"
        },
        {
          "at": "3C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STP",
      "active": "low",
      "printed": "STP~",
      "pins": [
        {
          "at": "3C.3",
          "confidence": "read"
        },
        {
          "at": "1D.11",
          "confidence": "read"
        },
        {
          "at": "3B.13",
          "confidence": "read"
        },
        {
          "at": "5B.10",
          "confidence": "read"
        },
        {
          "at": "3B.10",
          "confidence": "read"
        },
        {
          "at": "5B.13",
          "confidence": "read"
        },
        {
          "at": "7B.13",
          "confidence": "read"
        },
        {
          "at": "7B.10",
          "confidence": "read"
        },
        {
          "at": "1C.13",
          "confidence": "read"
        },
        {
          "at": "1C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WO",
      "active": "high",
      "pins": [
        {
          "at": "1D.2",
          "confidence": "read"
        },
        {
          "at": "3C.5",
          "confidence": "read"
        },
        {
          "at": "5C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRTP",
      "active": "low",
      "printed": "DRTP~",
      "pins": [
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "R-13B-1.2",
          "confidence": "read"
        },
        {
          "at": "R-13B-2.1",
          "confidence": "read"
        },
        {
          "at": "13B.11",
          "confidence": "read"
        },
        {
          "at": "11B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_10",
      "active": "none",
      "pins": [
        {
          "at": "13B.10",
          "confidence": "read"
        },
        {
          "at": "17C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1A_5",
      "active": "none",
      "pins": [
        {
          "at": "1A.5",
          "confidence": "read"
        },
        {
          "at": "17C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VERT_ERROR",
      "active": "high",
      "pins": [
        {
          "at": "17C.11",
          "confidence": "read"
        },
        {
          "at": "16A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRT0",
      "active": "low",
      "printed": "DRT0~",
      "pins": [
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "R-6A-1.2",
          "confidence": "read"
        },
        {
          "at": "R-6A-2.1",
          "confidence": "read"
        },
        {
          "at": "6A.13",
          "confidence": "read"
        },
        {
          "at": "9B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRT0",
      "active": "high",
      "pins": [
        {
          "at": "6A.11",
          "confidence": "read"
        },
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "1A.8",
          "confidence": "read"
        },
        {
          "at": "3B.4",
          "confidence": "read"
        },
        {
          "at": "3B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRT1",
      "active": "low",
      "printed": "DRT1~",
      "pins": [
        {
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "6A.10",
          "confidence": "read"
        },
        {
          "at": "9B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRT1",
      "active": "high",
      "pins": [
        {
          "at": "6A.8",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "1A.9",
          "confidence": "read"
        },
        {
          "at": "5B.11",
          "confidence": "read"
        },
        {
          "at": "5B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRT2",
      "active": "low",
      "printed": "DRT2~",
      "pins": [
        {
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "9B.2",
          "confidence": "read"
        },
        {
          "at": "11B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRT2",
      "active": "high",
      "pins": [
        {
          "at": "6A.3",
          "confidence": "read"
        },
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "1A.10",
          "confidence": "read"
        },
        {
          "at": "3B.11",
          "confidence": "read"
        },
        {
          "at": "3B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRT3",
      "active": "low",
      "printed": "DRT3~",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "6A.5",
          "confidence": "read"
        },
        {
          "at": "11B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRT3",
      "active": "high",
      "pins": [
        {
          "at": "6A.6",
          "confidence": "read"
        },
        {
          "at": "P.23",
          "confidence": "read"
        },
        {
          "at": "1A.11",
          "confidence": "read"
        },
        {
          "at": "5B.4",
          "confidence": "read"
        },
        {
          "at": "5B.1",
          "confidence": "read"
        },
        {
          "at": "9B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRT4",
      "active": "low",
      "printed": "DRT4~",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        },
        {
          "at": "9B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRT4",
      "active": "high",
      "pins": [
        {
          "at": "4A.11",
          "confidence": "inferred"
        },
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "1A.12",
          "confidence": "read"
        },
        {
          "at": "7B.4",
          "confidence": "read"
        },
        {
          "at": "7B.1",
          "confidence": "read"
        },
        {
          "at": "11B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRT5",
      "active": "low",
      "printed": "DRT5~",
      "pins": [
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "9B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRT5",
      "active": "high",
      "pins": [
        {
          "at": "4A.8",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "1A.13",
          "confidence": "read"
        },
        {
          "at": "7B.11",
          "confidence": "read"
        },
        {
          "at": "7B.8",
          "confidence": "read"
        },
        {
          "at": "11B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRT6",
      "active": "low",
      "printed": "DRT6~",
      "pins": [
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "4A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRT6",
      "active": "high",
      "pins": [
        {
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "1A.1",
          "confidence": "read"
        },
        {
          "at": "1C.4",
          "confidence": "read"
        },
        {
          "at": "1C.1",
          "confidence": "read"
        },
        {
          "at": "9B.5",
          "confidence": "read"
        },
        {
          "at": "11B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRT7",
      "active": "low",
      "printed": "DRT7~",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "R-4A-1.2",
          "confidence": "read"
        },
        {
          "at": "R-4A-2.1",
          "confidence": "read"
        },
        {
          "at": "4A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRT7",
      "active": "high",
      "pins": [
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "1A.2",
          "confidence": "read"
        },
        {
          "at": "1C.11",
          "confidence": "read"
        },
        {
          "at": "1C.8",
          "confidence": "read"
        },
        {
          "at": "9B.6",
          "confidence": "read"
        },
        {
          "at": "11B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_6",
      "active": "none",
      "pins": [
        {
          "at": "3C.6",
          "confidence": "read"
        },
        {
          "at": "6A.12",
          "confidence": "read"
        },
        {
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "4A.13",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_8",
      "active": "none",
      "pins": [
        {
          "at": "3C.8",
          "confidence": "read"
        },
        {
          "at": "6A.9",
          "confidence": "read"
        },
        {
          "at": "6A.4",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "4A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TEST",
      "active": "high",
      "pins": [
        {
          "at": "5C.6",
          "confidence": "read"
        },
        {
          "at": "3C.4",
          "confidence": "read"
        },
        {
          "at": "3C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MO15",
      "active": "low",
      "printed": "MO15~",
      "pins": [
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "5C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_8",
      "active": "none",
      "pins": [
        {
          "at": "5C.8",
          "confidence": "read"
        },
        {
          "at": "3C.9",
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
          "at": "9C.12",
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
          "at": "9C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9C_11",
      "active": "none",
      "pins": [
        {
          "at": "9C.11",
          "confidence": "read"
        },
        {
          "at": "5C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TM",
      "active": "low",
      "printed": "TM~",
      "pins": [
        {
          "at": "5C.2",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RCT",
      "active": "high",
      "pins": [
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "5C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_4",
      "active": "none",
      "pins": [
        {
          "at": "5C.4",
          "confidence": "read"
        },
        {
          "at": "3C.13",
          "confidence": "read"
        },
        {
          "at": "3C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RCTF",
      "active": "high",
      "pins": [
        {
          "at": "3C.11",
          "confidence": "read"
        },
        {
          "at": "3B.12",
          "confidence": "read"
        },
        {
          "at": "5B.9",
          "confidence": "read"
        },
        {
          "at": "3B.9",
          "confidence": "read"
        },
        {
          "at": "5B.12",
          "confidence": "read"
        },
        {
          "at": "7B.12",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "read"
        },
        {
          "at": "1C.12",
          "confidence": "read"
        },
        {
          "at": "1C.9",
          "confidence": "read"
        },
        {
          "at": "16A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_2",
      "active": "none",
      "pins": [
        {
          "at": "3B.2",
          "confidence": "read"
        },
        {
          "at": "1B.2",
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
          "at": "1B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_6",
      "active": "none",
      "pins": [
        {
          "at": "3B.6",
          "confidence": "read"
        },
        {
          "at": "1B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_2",
      "active": "none",
      "pins": [
        {
          "at": "5B.2",
          "confidence": "read"
        },
        {
          "at": "1B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7B_2",
      "active": "none",
      "pins": [
        {
          "at": "7B.2",
          "confidence": "read"
        },
        {
          "at": "1B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7B_6",
      "active": "none",
      "pins": [
        {
          "at": "7B.6",
          "confidence": "read"
        },
        {
          "at": "1B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_2",
      "active": "none",
      "pins": [
        {
          "at": "1C.2",
          "confidence": "read"
        },
        {
          "at": "1B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_6",
      "active": "none",
      "pins": [
        {
          "at": "1C.6",
          "confidence": "read"
        },
        {
          "at": "1B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LRC_ERROR",
      "active": "high",
      "pins": [
        {
          "at": "1B.8",
          "confidence": "read"
        },
        {
          "at": "16A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CFOW",
      "active": "low",
      "printed": "CFOW~",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "19A.5",
          "confidence": "read"
        },
        {
          "at": "19A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_4",
      "active": "none",
      "pins": [
        {
          "at": "19A.4",
          "confidence": "read"
        },
        {
          "at": "16A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INHIBIT_RC",
      "active": "low",
      "printed": "INHIBIT_RC~",
      "pins": [
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "16A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16A_11",
      "active": "none",
      "pins": [
        {
          "at": "16A.11",
          "confidence": "read"
        },
        {
          "at": "16A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16A_3",
      "active": "none",
      "pins": [
        {
          "at": "16A.3",
          "confidence": "read"
        },
        {
          "at": "16A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16A_6",
      "active": "none",
      "pins": [
        {
          "at": "16A.6",
          "confidence": "read"
        },
        {
          "at": "15C.1",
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
          "at": "15C.2",
          "confidence": "read"
        },
        {
          "at": "P.29",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EOB",
      "active": "high",
      "pins": [
        {
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "16A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16A_8",
      "active": "none",
      "pins": [
        {
          "at": "16A.8",
          "confidence": "read"
        },
        {
          "at": "19A.2",
          "confidence": "read"
        },
        {
          "at": "19A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB6",
      "active": "low",
      "printed": "SB6~",
      "pins": [
        {
          "at": "19A.1",
          "confidence": "read"
        },
        {
          "at": "P.24",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TAPE_WRITE_CLOCK",
      "active": "low",
      "printed": "TAPE_WRITE_CLOCK~",
      "pins": [
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRS",
      "active": "low",
      "printed": "WRS~",
      "pins": [
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1061",
    "partNumber": "322142",
    "title": "HP Parity",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "HP parity.",
    "printVersion": "III",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "III",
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322142.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322142.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322142.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322142.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322142.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322142.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322142.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322142.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322142.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322142.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322142.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322142.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1061-hp-parity-files/sources/2A61-p74.png",
      "title": "2A61 HP PARITY (book page 74)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 74,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "HP PARITY",
      "source": 1,
      "sheetNumber": "2A61"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 331,
      "y": 477,
      "width": 94,
      "height": 365,
      "kind": "chip",
      "ref": "1D",
      "by": "tool",
      "score": 0.545
    },
    {
      "source": 1,
      "x": 1811,
      "y": 1470,
      "width": 91,
      "height": 154,
      "kind": "chip",
      "ref": "9D",
      "by": "tool",
      "score": 0.348
    },
    {
      "source": 1,
      "x": 1809,
      "y": 1705,
      "width": 91,
      "height": 155,
      "kind": "chip",
      "ref": "9D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2957,
      "y": 1241,
      "width": 95,
      "height": 153,
      "kind": "chip",
      "ref": "7B",
      "by": "tool",
      "score": 0.319
    },
    {
      "source": 1,
      "x": 2957,
      "y": 1398,
      "width": 95,
      "height": 92,
      "kind": "chip",
      "ref": "7B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2019,
      "y": 831,
      "width": 62,
      "height": 66,
      "kind": "gate",
      "ref": "17C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.308
    },
    {
      "source": 1,
      "x": 1401,
      "y": 1083,
      "width": 62,
      "height": 65,
      "kind": "gate",
      "ref": "17C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.615
    },
    {
      "source": 1,
      "x": 2639,
      "y": 163,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "ref": "17C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.731
    },
    {
      "source": 1,
      "x": 1402,
      "y": 844,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "ref": "17C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.79
    },
    {
      "source": 1,
      "x": 869,
      "y": 1422,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "ref": "13A",
      "gate": 1,
      "gateKind": "other",
      "by": "tool",
      "score": 0.344
    },
    {
      "source": 1,
      "x": 868,
      "y": 1569,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "ref": "13A",
      "gate": 2,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.61
    },
    {
      "source": 1,
      "x": 869,
      "y": 1332,
      "width": 50,
      "height": 63,
      "kind": "gate",
      "ref": "13A",
      "gate": 3,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.659
    },
    {
      "source": 1,
      "x": 866,
      "y": 1803,
      "width": 50,
      "height": 64,
      "kind": "gate",
      "ref": "13A",
      "gate": 4,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.586
    },
    {
      "source": 1,
      "x": 872,
      "y": 704,
      "width": 50,
      "height": 64,
      "kind": "gate",
      "ref": "19B",
      "gate": 1,
      "gateKind": "other",
      "by": "tool",
      "score": 0.491
    },
    {
      "source": 1,
      "x": 871,
      "y": 464,
      "width": 50,
      "height": 65,
      "kind": "gate",
      "ref": "19B",
      "gate": 2,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.639
    },
    {
      "source": 1,
      "x": 872,
      "y": 615,
      "width": 50,
      "height": 64,
      "kind": "gate",
      "ref": "19B",
      "gate": 3,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.641
    },
    {
      "source": 1,
      "x": 872,
      "y": 347,
      "width": 50,
      "height": 65,
      "kind": "gate",
      "ref": "19B",
      "gate": 4,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.532
    },
    {
      "source": 1,
      "x": 870,
      "y": 947,
      "width": 50,
      "height": 64,
      "kind": "gate",
      "ref": "16B",
      "gate": 1,
      "gateKind": "other",
      "by": "tool",
      "score": 0.334
    },
    {
      "source": 1,
      "x": 870,
      "y": 856,
      "width": 50,
      "height": 64,
      "kind": "gate",
      "ref": "16B",
      "gate": 2,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.644
    },
    {
      "source": 1,
      "x": 870,
      "y": 1096,
      "width": 50,
      "height": 65,
      "kind": "gate",
      "ref": "16B",
      "gate": 3,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.584
    },
    {
      "source": 1,
      "x": 869,
      "y": 1185,
      "width": 50,
      "height": 63,
      "kind": "gate",
      "ref": "16B",
      "gate": 4,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2016,
      "y": 1307,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "13D",
      "gateKind": "other",
      "by": "tool",
      "score": 0.641
    },
    {
      "source": 1,
      "x": 1400,
      "y": 1319,
      "width": 62,
      "height": 65,
      "kind": "gate",
      "ref": "13D",
      "gateKind": "other",
      "by": "tool",
      "score": 0.716
    },
    {
      "source": 1,
      "x": 2018,
      "y": 1071,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "13D",
      "gateKind": "other",
      "by": "tool",
      "score": 0.361
    },
    {
      "source": 1,
      "x": 1398,
      "y": 1556,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "13D",
      "gateKind": "other",
      "by": "tool",
      "score": 0.777
    },
    {
      "source": 1,
      "x": 209,
      "y": 1544,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "16A",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.353
    },
    {
      "source": 1,
      "x": 446,
      "y": 1515,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "ref": "16A",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.509
    },
    {
      "source": 1,
      "x": 327,
      "y": 1530,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "16A",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.611
    },
    {
      "source": 1,
      "x": 296,
      "y": 1720,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "16A",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.581
    },
    {
      "source": 1,
      "x": 1573,
      "y": 2148,
      "width": 50,
      "height": 64,
      "kind": "gate",
      "ref": "3D",
      "gate": 1,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.663
    },
    {
      "source": 1,
      "x": 864,
      "y": 2278,
      "width": 49,
      "height": 64,
      "kind": "gate",
      "ref": "3D",
      "gate": 2,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.69
    },
    {
      "source": 1,
      "x": 872,
      "y": 272,
      "width": 50,
      "height": 64,
      "kind": "gate",
      "ref": "3D",
      "gate": 3,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.558
    },
    {
      "source": 1,
      "x": 1688,
      "y": 2207,
      "width": 52,
      "height": 65,
      "kind": "gate",
      "ref": "3D",
      "gate": 4,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.457
    },
    {
      "source": 1,
      "x": 865,
      "y": 1892,
      "width": 48,
      "height": 65,
      "kind": "gate",
      "ref": "7C",
      "gate": 1,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.629
    },
    {
      "source": 1,
      "x": 867,
      "y": 1657,
      "width": 50,
      "height": 63,
      "kind": "gate",
      "ref": "7C",
      "gate": 2,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.639
    },
    {
      "source": 1,
      "x": 865,
      "y": 2042,
      "width": 50,
      "height": 61,
      "kind": "gate",
      "ref": "7C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.519
    },
    {
      "source": 1,
      "x": 865,
      "y": 2130,
      "width": 48,
      "height": 64,
      "kind": "gate",
      "ref": "7C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.632
    },
    {
      "source": 1,
      "x": 2778,
      "y": 1798,
      "width": 50,
      "height": 65,
      "kind": "gate",
      "ref": "3C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.356
    },
    {
      "source": 1,
      "x": 2903,
      "y": 312,
      "width": 50,
      "height": 65,
      "kind": "gate",
      "ref": "3C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.329
    },
    {
      "source": 1,
      "x": 2189,
      "y": 2048,
      "width": 50,
      "height": 64,
      "kind": "gate",
      "ref": "3C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.383
    },
    {
      "source": 1,
      "x": 2190,
      "y": 1884,
      "width": 50,
      "height": 63,
      "kind": "gate",
      "ref": "3C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.339
    },
    {
      "source": 1,
      "x": 2015,
      "y": 1544,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "7D",
      "gateKind": "other",
      "by": "tool",
      "score": 0.807
    },
    {
      "source": 1,
      "x": 1394,
      "y": 2267,
      "width": 62,
      "height": 65,
      "kind": "gate",
      "ref": "7D",
      "gateKind": "other",
      "by": "tool",
      "score": 0.779
    },
    {
      "source": 1,
      "x": 1397,
      "y": 1793,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "ref": "7D",
      "gateKind": "other",
      "by": "tool",
      "score": 0.746
    },
    {
      "source": 1,
      "x": 1396,
      "y": 2030,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "ref": "7D",
      "gateKind": "other",
      "by": "tool",
      "score": 0.585
    },
    {
      "source": 1,
      "x": 2342,
      "y": 607,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "6A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.639
    },
    {
      "source": 1,
      "x": 2343,
      "y": 400,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "6A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.483
    },
    {
      "source": 1,
      "x": 2340,
      "y": 1026,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "6A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.667
    },
    {
      "source": 1,
      "x": 2341,
      "y": 818,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "6A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.645
    },
    {
      "source": 1,
      "x": 2078,
      "y": 427,
      "width": 33,
      "height": 245,
      "kind": "gate",
      "ref": "11B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.584
    },
    {
      "source": 1,
      "x": 1047,
      "y": 631,
      "width": 64,
      "height": 64,
      "kind": "gate",
      "ref": "19D",
      "gateKind": "other",
      "by": "tool",
      "score": 0.63
    },
    {
      "source": 1,
      "x": 1048,
      "y": 407,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "ref": "19D",
      "gateKind": "other",
      "by": "tool",
      "score": 0.684
    },
    {
      "source": 1,
      "x": 1402,
      "y": 618,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "19D",
      "gateKind": "other",
      "by": "tool",
      "score": 0.689
    },
    {
      "source": 1,
      "x": 1403,
      "y": 394,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "ref": "19D",
      "gateKind": "other",
      "by": "tool",
      "score": 0.788
    },
    {
      "source": 1,
      "x": 1679,
      "y": 1596,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "9C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.784
    },
    {
      "source": 1,
      "x": 1677,
      "y": 1842,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "9C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.735
    },
    {
      "source": 1,
      "x": 2196,
      "y": 264,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "9C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.795
    },
    {
      "source": 1,
      "x": 2340,
      "y": 1236,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "4A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.583
    },
    {
      "source": 1,
      "x": 2337,
      "y": 1737,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "4A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.605
    },
    {
      "source": 1,
      "x": 2339,
      "y": 1413,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "4A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.62
    },
    {
      "source": 1,
      "x": 2338,
      "y": 1532,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "4A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.513
    },
    {
      "source": 1,
      "x": 448,
      "y": 1706,
      "width": 31,
      "height": 64,
      "kind": "gate",
      "ref": "19A",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.73
    },
    {
      "source": 1,
      "x": 357,
      "y": 1399,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "19A",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.736
    },
    {
      "source": 1,
      "x": 1011,
      "y": 2043,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "13B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.781
    },
    {
      "source": 1,
      "x": 1519,
      "y": 1478,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "13B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.672
    },
    {
      "source": 1,
      "x": 1016,
      "y": 1333,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "13B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.574
    },
    {
      "source": 1,
      "x": 1013,
      "y": 1803,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "13B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.672
    },
    {
      "source": 1,
      "x": 1014,
      "y": 1568,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "13B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.751
    },
    {
      "source": 1,
      "x": 2551,
      "y": 148,
      "width": 31,
      "height": 66,
      "kind": "gate",
      "ref": "13B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.633
    },
    {
      "source": 1,
      "x": 534,
      "y": 1516,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "15C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.777
    },
    {
      "source": 1,
      "x": 1017,
      "y": 857,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "15C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.737
    },
    {
      "source": 1,
      "x": 1019,
      "y": 1096,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "ref": "15C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.679
    },
    {
      "source": 1,
      "x": 1463,
      "y": 140,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "15C",
      "gate": 4,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2255,
      "y": 263,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "5C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.723
    },
    {
      "source": 1,
      "x": 1010,
      "y": 2280,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "5C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.631
    },
    {
      "source": 1,
      "x": 2661,
      "y": 1811,
      "width": 32,
      "height": 67,
      "kind": "gate",
      "ref": "5C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.656
    },
    {
      "source": 1,
      "x": 2073,
      "y": 2092,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "5C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.696
    },
    {
      "source": 1,
      "x": 2102,
      "y": 1972,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "5C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.688
    },
    {
      "source": 1,
      "x": 1614,
      "y": 1962,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "ref": "5C",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.754
    },
    {
      "source": 1,
      "x": 2079,
      "y": 159,
      "width": 33,
      "height": 245,
      "kind": "gate",
      "ref": "9B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.513
    },
    {
      "source": 1,
      "x": 1815,
      "y": 305,
      "width": 91,
      "height": 155,
      "kind": "chip",
      "ref": "17D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1815,
      "y": 530,
      "width": 90,
      "height": 155,
      "kind": "chip",
      "ref": "17D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1814,
      "y": 752,
      "width": 91,
      "height": 158,
      "kind": "chip",
      "ref": "15D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1813,
      "y": 995,
      "width": 91,
      "height": 155,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1811,
      "y": 1233,
      "width": 93,
      "height": 153,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1807,
      "y": 1944,
      "width": 92,
      "height": 153,
      "kind": "chip",
      "ref": "5D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1806,
      "y": 2180,
      "width": 92,
      "height": 154,
      "kind": "chip",
      "ref": "5D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2962,
      "y": 403,
      "width": 93,
      "height": 155,
      "kind": "chip",
      "ref": "3B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2959,
      "y": 823,
      "width": 94,
      "height": 155,
      "kind": "chip",
      "ref": "3B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2960,
      "y": 611,
      "width": 95,
      "height": 155,
      "kind": "chip",
      "ref": "5B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2959,
      "y": 1031,
      "width": 93,
      "height": 155,
      "kind": "chip",
      "ref": "5B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2956,
      "y": 1534,
      "width": 93,
      "height": 154,
      "kind": "chip",
      "ref": "1C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2954,
      "y": 1741,
      "width": 94,
      "height": 153,
      "kind": "chip",
      "ref": "1C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3079,
      "y": 344,
      "width": 240,
      "height": 35,
      "kind": "gate",
      "ref": "1B",
      "gate": 1,
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 74,
        "sheetNumber": "2A61",
        "revision": "1061/II, 1061/III",
        "title": "HP PARITY",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "ND-12.008.01 NORD-10 HP 7970 Mag Tape Interface (PDF kept outside the repository)",
        "pdfPage": 26,
        "sheetNumber": "2A61",
        "revision": "HP PARITY 1061/II, 1061/III",
        "confidence": "proven",
        "note": "a copy of the drawing in another document; \"( ) = 7 TRACKS TAPE\""
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322142-1.jpg",
        "catalogueFile": "322142/322142-Component Side - PCB Version III.jpg",
        "side": "component",
        "version": "III",
        "caption": "Component side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322142-2.jpg",
        "catalogueFile": "322142/322142-Solder Side - PCB Version III.jpg",
        "side": "solder",
        "version": "III",
        "caption": "Solder side, PCB version III"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322142.html",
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
      "x": 331,
      "y": 477,
      "width": 94,
      "height": 365,
      "kind": "chip",
      "code": "1D",
      "type": "74191",
      "readBy": "a person, 2026-12-24",
      "score": 0.545,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74191 written in the box",
      "found": {
        "x": 329,
        "y": 418,
        "width": 91,
        "height": 455
      }
    },
    {
      "source": 1,
      "x": 1811,
      "y": 1470,
      "width": 91,
      "height": 154,
      "kind": "chip",
      "code": "9D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.348,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a flip-flop with pins 1 to 6 or 8 to 13 of a 7474, no type in the box; type from the parts list (5 pk 7474)",
      "found": {
        "x": 1813,
        "y": 1422,
        "width": 75,
        "height": 262
      }
    },
    {
      "source": 1,
      "x": 2957,
      "y": 1241,
      "width": 95,
      "height": 153,
      "kind": "chip",
      "code": "7B",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0.319,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a flip-flop with the pins of a 74107, no type in the box; type from the parts list (4 pk 74107)",
      "found": {
        "x": 2950,
        "y": 1205,
        "width": 104,
        "height": 179
      }
    },
    {
      "source": 1,
      "x": 2019,
      "y": 831,
      "width": 62,
      "height": 66,
      "kind": "gate",
      "gate": "other",
      "code": "17C",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate, = in the box; type from the parts list (4 pk 7486)",
      "found": {
        "x": 1997,
        "y": 848,
        "width": 106,
        "height": 149
      }
    },
    {
      "source": 1,
      "x": 1901,
      "y": 731,
      "width": 91,
      "height": 159,
      "kind": "gate",
      "gate": "other",
      "score": 0.451,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the output pin numbers and wires beside flip-flop 15D, no symbol in it"
    },
    {
      "source": 1,
      "x": 1892,
      "y": 1690,
      "width": 92,
      "height": 153,
      "kind": "gate",
      "gate": "other",
      "score": 0.406,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the output pin numbers and wires beside flip-flop 9D, no symbol in it"
    },
    {
      "source": 1,
      "x": 869,
      "y": 1422,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "other",
      "code": "13A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.344,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (5 pk 7438)",
      "found": {
        "x": 845,
        "y": 1430,
        "width": 90,
        "height": 153
      }
    },
    {
      "source": 1,
      "x": 872,
      "y": 704,
      "width": 50,
      "height": 64,
      "kind": "gate",
      "gate": "other",
      "code": "19B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.491,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (5 pk 7438)",
      "found": {
        "x": 847,
        "y": 721,
        "width": 92,
        "height": 147
      }
    },
    {
      "source": 1,
      "x": 1898,
      "y": 1224,
      "width": 90,
      "height": 132,
      "kind": "gate",
      "gate": "other",
      "score": 0.355,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the output pin numbers and wires beside flip-flop 11D, no symbol in it"
    },
    {
      "source": 1,
      "x": 844,
      "y": 1210,
      "width": 92,
      "height": 128,
      "kind": "gate",
      "gate": "other",
      "code": "13A",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over gate 16B and the wires above it; the gate has its own box"
    },
    {
      "source": 1,
      "x": 870,
      "y": 947,
      "width": 50,
      "height": 64,
      "kind": "gate",
      "gate": "other",
      "code": "16B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.334,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (5 pk 7438)",
      "found": {
        "x": 846,
        "y": 970,
        "width": 88,
        "height": 128
      }
    },
    {
      "source": 1,
      "x": 2016,
      "y": 1307,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "13D",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.641,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate, = in the box; type from the parts list (4 pk 7486)",
      "found": {
        "x": 2014,
        "y": 1303,
        "width": 66,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 209,
      "y": 1544,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "16A",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.353,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 198,
        "y": 1550,
        "width": 73,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 868,
      "y": 1569,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "13A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.61,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (5 pk 7438)",
      "found": {
        "x": 862,
        "y": 1559,
        "width": 49,
        "height": 85
      }
    },
    {
      "source": 1,
      "x": 446,
      "y": 1515,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "16A",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.509,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 444,
        "y": 1519,
        "width": 67,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1573,
      "y": 2148,
      "width": 50,
      "height": 64,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "3D",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.663,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (5 pk 7438)",
      "found": {
        "x": 1573,
        "y": 2134,
        "width": 43,
        "height": 89
      }
    },
    {
      "source": 1,
      "x": 865,
      "y": 1892,
      "width": 48,
      "height": 65,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "7C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.629,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (5 pk 7438)",
      "found": {
        "x": 865,
        "y": 1877,
        "width": 42,
        "height": 90
      }
    },
    {
      "source": 1,
      "x": 869,
      "y": 1332,
      "width": 50,
      "height": 63,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "13A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.659,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (5 pk 7438)",
      "found": {
        "x": 869,
        "y": 1318,
        "width": 42,
        "height": 89
      }
    },
    {
      "source": 1,
      "x": 2778,
      "y": 1798,
      "width": 50,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate without the open collector line; type from the parts list (1 pk 7437)",
      "found": {
        "x": 2770,
        "y": 1793,
        "width": 57,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 871,
      "y": 464,
      "width": 50,
      "height": 65,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "19B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.639,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (5 pk 7438)",
      "found": {
        "x": 868,
        "y": 452,
        "width": 43,
        "height": 85
      }
    },
    {
      "source": 1,
      "x": 866,
      "y": 1803,
      "width": 50,
      "height": 64,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "13A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.586,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (5 pk 7438)",
      "found": {
        "x": 864,
        "y": 1792,
        "width": 43,
        "height": 84
      }
    },
    {
      "source": 1,
      "x": 2015,
      "y": 1544,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "7D",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.807,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate, = in the box; type from the parts list (4 pk 7486)",
      "found": {
        "x": 2020,
        "y": 1541,
        "width": 53,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 867,
      "y": 1657,
      "width": 50,
      "height": 63,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "7C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.639,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (5 pk 7438)",
      "found": {
        "x": 865,
        "y": 1649,
        "width": 40,
        "height": 82
      }
    },
    {
      "source": 1,
      "x": 870,
      "y": 856,
      "width": 50,
      "height": 64,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "16B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.644,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (5 pk 7438)",
      "found": {
        "x": 867,
        "y": 854,
        "width": 45,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 870,
      "y": 1096,
      "width": 50,
      "height": 65,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "16B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.584,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (5 pk 7438)",
      "found": {
        "x": 869,
        "y": 1092,
        "width": 43,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 864,
      "y": 2278,
      "width": 49,
      "height": 64,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "3D",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.69,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (5 pk 7438)",
      "found": {
        "x": 865,
        "y": 2273,
        "width": 43,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 872,
      "y": 615,
      "width": 50,
      "height": 64,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "19B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.641,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (5 pk 7438)",
      "found": {
        "x": 869,
        "y": 605,
        "width": 41,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 2342,
      "y": 607,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.639,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2341,
        "y": 605,
        "width": 41,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 1401,
      "y": 1083,
      "width": 62,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "17C",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.615,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate, = in the box; type from the parts list (4 pk 7486)",
      "found": {
        "x": 1406,
        "y": 1085,
        "width": 51,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 327,
      "y": 1530,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "16A",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.611,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 331,
        "y": 1535,
        "width": 54,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2343,
      "y": 400,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.483,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2343,
        "y": 394,
        "width": 38,
        "height": 78
      }
    },
    {
      "source": 1,
      "x": 2078,
      "y": 427,
      "width": 33,
      "height": 245,
      "kind": "gate",
      "gate": "nand",
      "code": "11B",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.584,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "eight-input NAND gate; type from the parts list (3 pk 7430)",
      "found": {
        "x": 2075,
        "y": 508,
        "width": 38,
        "height": 78
      }
    },
    {
      "source": 1,
      "x": 872,
      "y": 272,
      "width": 50,
      "height": 64,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "3D",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.558,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (5 pk 7438)",
      "found": {
        "x": 869,
        "y": 270,
        "width": 41,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 296,
      "y": 1720,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "16A",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.581,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 301,
        "y": 1723,
        "width": 52,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 865,
      "y": 2042,
      "width": 50,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.519,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (5 pk 7438)",
      "found": {
        "x": 863,
        "y": 2033,
        "width": 37,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 872,
      "y": 347,
      "width": 50,
      "height": 65,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "19B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.532,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (5 pk 7438)",
      "found": {
        "x": 874,
        "y": 344,
        "width": 41,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1400,
      "y": 1319,
      "width": 62,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "13D",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.716,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate, = in the box; type from the parts list (4 pk 7486)",
      "found": {
        "x": 1406,
        "y": 1319,
        "width": 50,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 865,
      "y": 2130,
      "width": 48,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.632,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (5 pk 7438)",
      "found": {
        "x": 863,
        "y": 2127,
        "width": 38,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 1047,
      "y": 631,
      "width": 64,
      "height": 64,
      "kind": "gate",
      "gate": "other",
      "code": "19D",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.63,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate, = in the box; type from the parts list (4 pk 7486)",
      "found": {
        "x": 1056,
        "y": 629,
        "width": 46,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1688,
      "y": 2207,
      "width": 52,
      "height": 65,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "3D",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.457,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (5 pk 7438)",
      "found": {
        "x": 1686,
        "y": 2206,
        "width": 41,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2639,
      "y": 163,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "other",
      "code": "17C",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.731,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate, = in the box; type from the parts list (4 pk 7486)",
      "found": {
        "x": 2646,
        "y": 163,
        "width": 47,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2903,
      "y": 312,
      "width": 50,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate without the open collector line; type from the parts list (1 pk 7437)",
      "found": {
        "x": 2900,
        "y": 315,
        "width": 47,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2078,
      "y": 605,
      "width": 33,
      "height": 73,
      "kind": "gate",
      "gate": "nand",
      "score": 0.416,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of the eight-input gate 11B; it has its own box"
    },
    {
      "source": 1,
      "x": 1679,
      "y": 1596,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "9C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.784,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1675,
        "y": 1603,
        "width": 44,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1048,
      "y": 407,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "19D",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.684,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate, = in the box; type from the parts list (4 pk 7486)",
      "found": {
        "x": 1058,
        "y": 408,
        "width": 45,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1394,
      "y": 2267,
      "width": 62,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "7D",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.779,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate, = in the box; type from the parts list (4 pk 7486)",
      "found": {
        "x": 1403,
        "y": 2269,
        "width": 44,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1402,
      "y": 618,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "other",
      "code": "19D",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.689,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate, = in the box; type from the parts list (4 pk 7486)",
      "found": {
        "x": 1412,
        "y": 620,
        "width": 43,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2340,
      "y": 1236,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.583,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2341,
        "y": 1235,
        "width": 33,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 448,
      "y": 1706,
      "width": 31,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "19A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.73,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 446,
        "y": 1707,
        "width": 33,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2340,
      "y": 1026,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.667,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2342,
        "y": 1029,
        "width": 31,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1403,
      "y": 394,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "other",
      "code": "19D",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.788,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate, = in the box; type from the parts list (4 pk 7486)",
      "found": {
        "x": 1411,
        "y": 399,
        "width": 45,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 2018,
      "y": 1071,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "other",
      "code": "13D",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.361,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate, = in the box; type from the parts list (4 pk 7486)",
      "found": {
        "x": 2027,
        "y": 1066,
        "width": 44,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 1398,
      "y": 1556,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "other",
      "code": "13D",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.777,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate, = in the box; type from the parts list (4 pk 7486)",
      "found": {
        "x": 1407,
        "y": 1562,
        "width": 44,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 1397,
      "y": 1793,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "gate": "other",
      "code": "7D",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.746,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate, = in the box; type from the parts list (4 pk 7486)",
      "found": {
        "x": 1406,
        "y": 1799,
        "width": 44,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 1011,
      "y": 2043,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "13B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.781,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1012,
        "y": 2045,
        "width": 36,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 534,
      "y": 1516,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "15C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.777,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 535,
        "y": 1523,
        "width": 44,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 1402,
      "y": 844,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "gate": "other",
      "code": "17C",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.79,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate, = in the box; type from the parts list (4 pk 7486)",
      "found": {
        "x": 1413,
        "y": 846,
        "width": 41,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 2337,
      "y": 1737,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.605,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2337,
        "y": 1740,
        "width": 34,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1017,
      "y": 857,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "15C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.737,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1019,
        "y": 863,
        "width": 37,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1519,
      "y": 1478,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "13B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.672,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1521,
        "y": 1479,
        "width": 36,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1677,
      "y": 1842,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "9C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.735,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1678,
        "y": 1840,
        "width": 33,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2341,
      "y": 818,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.645,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2341,
        "y": 825,
        "width": 33,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1016,
      "y": 1333,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "13B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.574,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1018,
        "y": 1337,
        "width": 34,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2189,
      "y": 2048,
      "width": 50,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.383,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate without the open collector line; type from the parts list (1 pk 7437)",
      "found": {
        "x": 2189,
        "y": 2057,
        "width": 44,
        "height": 43
      }
    },
    {
      "source": 1,
      "x": 357,
      "y": 1399,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "19A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.736,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 359,
        "y": 1400,
        "width": 31,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2255,
      "y": 263,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.723,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2256,
        "y": 268,
        "width": 36,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2079,
      "y": 159,
      "width": 33,
      "height": 245,
      "kind": "gate",
      "gate": "nand",
      "code": "9B",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.513,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "eight-input NAND gate; type from the parts list (3 pk 7430)",
      "found": {
        "x": 2082,
        "y": 251,
        "width": 30,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1010,
      "y": 2280,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.631,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1011,
        "y": 2285,
        "width": 37,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2339,
      "y": 1413,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.62,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2339,
        "y": 1416,
        "width": 30,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2338,
      "y": 1532,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.513,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2339,
        "y": 1538,
        "width": 32,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1013,
      "y": 1803,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "13B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.672,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1014,
        "y": 1809,
        "width": 32,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2661,
      "y": 1811,
      "width": 32,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.656,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2662,
        "y": 1815,
        "width": 33,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1014,
      "y": 1568,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "13B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.751,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1017,
        "y": 1575,
        "width": 34,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2551,
      "y": 148,
      "width": 31,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "13B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.633,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2552,
        "y": 154,
        "width": 36,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2073,
      "y": 2092,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.696,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2074,
        "y": 2102,
        "width": 37,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 1019,
      "y": 1096,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "15C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.679,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1020,
        "y": 1104,
        "width": 35,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2102,
      "y": 1972,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.688,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2104,
        "y": 1981,
        "width": 35,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2190,
      "y": 1884,
      "width": 50,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate without the open collector line; type from the parts list (1 pk 7437)",
      "found": {
        "x": 2190,
        "y": 1894,
        "width": 43,
        "height": 40
      }
    },
    {
      "source": 1,
      "x": 1396,
      "y": 2030,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "gate": "other",
      "code": "7D",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.585,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "exclusive OR gate, = in the box; type from the parts list (4 pk 7486)",
      "found": {
        "x": 1404,
        "y": 2040,
        "width": 44,
        "height": 38
      }
    },
    {
      "source": 1,
      "x": 1614,
      "y": 1962,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.754,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1616,
        "y": 1967,
        "width": 36,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 2196,
      "y": 264,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "9C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.795,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2198,
        "y": 271,
        "width": 31,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 1109,
      "y": 155,
      "width": 268,
      "height": 67,
      "kind": "chip",
      "code": "12C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "74180 written in the box; the catalogue has no 74180 file, type left empty"
    },
    {
      "source": 1,
      "x": 2477,
      "y": 252,
      "width": 268,
      "height": 66,
      "kind": "chip",
      "code": "1A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "74180 written in the box; the catalogue has no 74180 file, type left empty"
    },
    {
      "source": 1,
      "x": 1815,
      "y": 305,
      "width": 91,
      "height": 155,
      "kind": "chip",
      "code": "17D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a flip-flop with pins 1 to 6 or 8 to 13 of a 7474, no type in the box; type from the parts list (5 pk 7474)"
    },
    {
      "source": 1,
      "x": 1815,
      "y": 530,
      "width": 90,
      "height": 155,
      "kind": "chip",
      "code": "17D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a flip-flop with pins 1 to 6 or 8 to 13 of a 7474, no type in the box; type from the parts list (5 pk 7474)"
    },
    {
      "source": 1,
      "x": 1814,
      "y": 752,
      "width": 91,
      "height": 158,
      "kind": "chip",
      "code": "15D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a flip-flop with pins 1 to 6 or 8 to 13 of a 7474, no type in the box; type from the parts list (5 pk 7474)"
    },
    {
      "source": 1,
      "x": 1813,
      "y": 995,
      "width": 91,
      "height": 155,
      "kind": "chip",
      "code": "11D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a flip-flop with pins 1 to 6 or 8 to 13 of a 7474, no type in the box; type from the parts list (5 pk 7474)"
    },
    {
      "source": 1,
      "x": 1811,
      "y": 1233,
      "width": 93,
      "height": 153,
      "kind": "chip",
      "code": "11D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a flip-flop with pins 1 to 6 or 8 to 13 of a 7474, no type in the box; type from the parts list (5 pk 7474)"
    },
    {
      "source": 1,
      "x": 1809,
      "y": 1705,
      "width": 91,
      "height": 155,
      "kind": "chip",
      "code": "9D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a flip-flop with pins 1 to 6 or 8 to 13 of a 7474, no type in the box; type from the parts list (5 pk 7474)"
    },
    {
      "source": 1,
      "x": 1807,
      "y": 1944,
      "width": 92,
      "height": 153,
      "kind": "chip",
      "code": "5D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a flip-flop with pins 1 to 6 or 8 to 13 of a 7474, no type in the box; type from the parts list (5 pk 7474)"
    },
    {
      "source": 1,
      "x": 1806,
      "y": 2180,
      "width": 92,
      "height": 154,
      "kind": "chip",
      "code": "5D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a flip-flop with pins 1 to 6 or 8 to 13 of a 7474, no type in the box; type from the parts list (5 pk 7474)"
    },
    {
      "source": 1,
      "x": 2962,
      "y": 403,
      "width": 93,
      "height": 155,
      "kind": "chip",
      "code": "3B",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a flip-flop with the pins of a 74107, no type in the box; type from the parts list (4 pk 74107)"
    },
    {
      "source": 1,
      "x": 2960,
      "y": 611,
      "width": 95,
      "height": 155,
      "kind": "chip",
      "code": "5B",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a flip-flop with the pins of a 74107, no type in the box; type from the parts list (4 pk 74107)"
    },
    {
      "source": 1,
      "x": 2959,
      "y": 823,
      "width": 94,
      "height": 155,
      "kind": "chip",
      "code": "3B",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a flip-flop with the pins of a 74107, no type in the box; type from the parts list (4 pk 74107)"
    },
    {
      "source": 1,
      "x": 2959,
      "y": 1031,
      "width": 93,
      "height": 155,
      "kind": "chip",
      "code": "5B",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a flip-flop with the pins of a 74107, no type in the box; type from the parts list (4 pk 74107)"
    },
    {
      "source": 1,
      "x": 2956,
      "y": 1534,
      "width": 93,
      "height": 154,
      "kind": "chip",
      "code": "1C",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a flip-flop with the pins of a 74107, no type in the box; type from the parts list (4 pk 74107)"
    },
    {
      "source": 1,
      "x": 2954,
      "y": 1741,
      "width": 94,
      "height": 153,
      "kind": "chip",
      "code": "1C",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a flip-flop with the pins of a 74107, no type in the box; type from the parts list (4 pk 74107)"
    },
    {
      "source": 1,
      "x": 869,
      "y": 1185,
      "width": 50,
      "height": 63,
      "kind": "gate",
      "code": "16B",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; pointed NAND gate with the double line of an open collector output; type from the parts list (5 pk 7438)"
    },
    {
      "source": 1,
      "x": 1463,
      "y": 140,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "code": "15C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: not; inverter; type from the parts list"
    },
    {
      "source": 1,
      "x": 3079,
      "y": 344,
      "width": 240,
      "height": 35,
      "kind": "gate",
      "code": "1B",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; eight-input NAND gate; type from the parts list (3 pk 7430)"
    },
    {
      "source": 1,
      "x": 2957,
      "y": 1398,
      "width": 95,
      "height": 92,
      "kind": "chip",
      "code": "7B",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a flip-flop (LRC5) with the pins of a 74107; the scan shows no outline for it, only the name, the code 7B and the pin numbers 8, 11, 9, 10 and 6, so the box is laid round those; type from the parts list (4 pk 74107)"
    }
  ]
}
