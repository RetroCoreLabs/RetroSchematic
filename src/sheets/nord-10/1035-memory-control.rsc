{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 9,
    "modified": "2026-12-26T02:08:19Z"
  },
  "sheet": {
    "id": "2A35",
    "title": "MEMORY CONTROL",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 44
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list on the page: 3 pk 7400, 1 74S00, 2 7402, 4 7404, 2 7410, 1 7413, 2 7420, 1 74S20, 1 7425, 2 7430, 1 7432, 1 7437, 1 74H51, 2 74S64, 2 7474, 1 74S74, 1 74123, 1 74154, 1 74157; \"30 pk\", \"88 term.\". Title block: MEMORY CONTROL 1035/II, 2A35/II, \"OPPDATERT T.O.M. ECO NR. 10.103\", drawn 21.1.74, \"Erst. 1035/II av 5.6.73\".\nsheet 1: The drawing shows 32 positions, the list 30 packs. The two over: boxes with a cross (NOR) stand at three positions (2B, 10D, 19B) and the list has 2 pk 7402; plain three-input boxes stand at three positions (8A, 10B, 19C) and the list has 2 pk 7410. OPEN: the list and the drawing do not agree on these two counts. Each of these symbol kinds fits one list line only and the drawn pins fit that chip, so all six are written 7402 and 7410.\nsheet 1: Types not printed at the symbol (the refs are on the inferred line): two-input plain boxes 2A, 6B, 8C = 7400 (3 in the list); 10A = 74S00 (an S is printed under three of its four gates, not under the gate with pins 13, 12, 11); boxes with a triangle 4A, 12C, 16B, 2C = 7404 (4 in the list); 6C = 74S20 (S printed under both gates); plain four-input boxes 6A, 4B = 7420; 14B = 7413: both gates of 14B are drawn with the top line run out to the right and the bottom line run out to the left of the box, unlike 6A and 4B, and the list has one 7413; 8D, 8B eight-input boxes = 7430; 14C box with a cross half and a triangle half = 7432; 4C box with a cross, four inputs and a fifth pin on the short side (3, 11) = 7425; 12B two-input box with a pointed end = 7437; 10C two-wide and-or-invert with an H printed in the box = 74H51; 19D the same symbol as 4D (which has S64 printed under it) = 74S64 (2 in the list).\nsheet 1: 12D: both halves have 123 printed in the box (74123 in the list). 4D has S64 printed under it (74S64 in the list). These two are on the inferred line as well, because the full type is not what is printed at the symbol. 6D has 74S74 printed in both halves, 16C and 18A have 7474.\nsheet 1: 4C is the 7425 NOR with strobe: four inputs on the left, the strobe on the short side under the box (pin 3 of the upper gate, pin 11 of the lower gate), written kind other with the strobe as the last input.\nsheet 1: P: the names at the circles are the card's own (MIR, TR, IR, PT lines), not the I/O bus names, so no connector line is written.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nsheet 1: Diamonds: an open diamond at a line end marks a line that goes on elsewhere on the page under its name. Many circle lines carry a diamond with no second name; the name at the circle is used.\nsheet 1: 15-16A: the names TR0 to TR14 (all level 0) stand in one column right of the staggered circles, one per output line from pin 1 down to pin 16 (no pin 12, the ground pin). Pins 2 (TR1) and 14 (TR12) end in a diamond with no circle. Pin 17 is not on the drawing.\nsheet 1: 12A pin 15 is drawn on a small tab under the box with the text GND.\nsheet 1: Circle 37 has no name of its own; it is on the output of 6A pin 8 together with the diamond IND (level 0).\nsheet 1: Circle 43 has the text N.C. beside it and no signal name; it is wired to 8C pin 12 and to a resistor. The line is named after the pin.\nsheet 1: R-8C-1 and R-8C-2: two resistors side by side with no value, each up to its own short bar with no text. The left one (R-8C-1) goes down across the line of circle 43 with no dot to a dot on the line of circle 39 (MDRY, level 0); the right one (R-8C-2) ends in a dot on the line of circle 43. Their bar ends are left open: no supply is printed there.\nsheet 1: C-8C-1 220pF: from the line of 8C pin 11 (diamond DRY, level 1) to a ground symbol; pin 1 = the signal end.\nsheet 1: The line CLDRY (level 0) runs to the bottom edge of the first half of 16C (the half with pins 4, 2, 3, 5, 6). No pin number is printed there, so no pin of 16C is written on CLDRY~.\nsheet 1: IDRY with level digit 1 is printed at two wires: at the diamond on 16C pin 5 and at circle 83 on the output of 19B pin 10. They are two outputs and are kept apart: the first is IDRY, the second is named 19B_10. The input 10D pin 3 carries only the name IDRY (level 1) and is left open, not put on either.\nsheet 1: R-2C-1 and R-2C-2: two resistors with no value at the top right, each from a bar with +5V printed over it down to a diamond: the first to the diamond named 1 with level digit 1 (the logic-one line, written as net 1), the second to the diamond VB. They carry no name and no position; named after 2C, the nearest chip symbol.\nsheet 1: 6D pin 6 carries two names: DMAGRANT (level 0) at circle 16 and GRANT (level 0) at the diamond. The net is written GRANT~, the name the other ends on the page use.\nsheet 1: EDRY with level digit 0 is printed at two wires: at the diamond on 12D pin 12 and at circle 4 on the output of 16B pin 6 (16B inverts 12D pin 5). They are two outputs and are kept apart: the first is EDRY~, the second is named 16B_6. The input 6D pin 3 carries only the name EDRY (level 0) and is left open, not put on either.\nsheet 1: 4D: pin 1 goes left to a vertical line that runs down to the dot on the CONNECT (level 0) line of pin 5; that vertical line crosses the line from 12C pin 4 with no dot. 12C pin 4 goes to pin 12 with a dot and a bracket down to pin 4. Pins 2, 3, 9, 10 are joined by dots on one vertical line with the text GND.\nsheet 1: 8D pins 11 and 12, 8B pins 5, 6, 11, 10B pins 3, 4, 5, 6C pins 12 and 13, 4B pins 12 and 13 and pins 9 and 10, 4C pins 12 and 13, 19D pins 11, 12, 13 and pins 4, 5 and pins 9, 10: joined by a bracket drawn left of the pin numbers.\nsheet 1: Circle 52 has no name of its own; it is on the output of 14C pin 3 together with circle 26 (STSRD, level 0).\nsheet 1: 19D pin 3 comes from a two-input plain box (NAND symbol) left of 19D with the pin numbers 13 (READ, level 0), 12 (IND, level 0) and output 11. The position code in that box cannot be read: a faint first sign that looks like a 1 or a 4, a small mark under it, and a clear D. All four gates of 2A, 6B, 8C and 10A are drawn elsewhere on the page, and pins 13, 12, 11 are used at each of them. The gate and its part are NOT written; its inputs are not put on READ~ and IND~; the line into 19D pin 3 is written as 19D_3 alone. OPEN: which chip this gate is.\nsheet 1: 19D: the lines of pins 11, 12, 13, of pin 3 and of pin 5 are drawn faint and broken in this scan.\nsheet 1: R-14B-1 (220 ohm printed), D-14B-1 (1N4151 printed) and C-14B-1 (820pF printed) stand between 2C pin 2 and 14B pin 5 with no names. The diode is drawn under the resistor, across it, bar on the left and triangle pointing left: cathode (pin 2) on the 2C pin 2 side, anode (pin 1) on the 14B pin 5 side. The capacitor goes from the 14B pin 5 side to a ground symbol (pin 1 = the signal end).\nsheet 1: 12D: at each half a capacitor is drawn with dashed lines between the two top pins (14 and 15, 6 and 7), no value printed; written C-12D-1 and C-12D-2 with type C (pin 1 on 14 and on 6). A resistor (10k at the first half, 22k at the second) goes from the dot at pin 15 and at pin 7 to a short bar with no text; those bar ends are left open: no supply is printed there.\nsheet 1: 12D pins 3 and 11 are drawn on small tabs under the boxes, each to the name 1 with level digit 1. 12D pin 9 carries the text GND. 12D pin 13 is not on the drawing.\nsheet 1: The output of 8B pin 8 goes to two circles with two names: 41 FETCH (level 0) and 5 CYCL3 (level 0). The net is written FETCH~; CYCL3 is the name at circle 5 on the same wire.\nsheet 1: R-16B-1: a resistor with no value from the line of circle 89 (ROMDRY, level 0) up to a short bar with no text; the bar end is left open: no supply is printed there.\nOPEN, pins not settled from the drawing (left out of every net): 10D.3 6D.3 R-12D-1.2 R-12D-2.2 R-16B-1.1 R-8C-1.1 R-8C-2.1"
  },
  "parts": [
    {
      "ref": "15-16A",
      "type": "74154",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12D",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6D",
      "type": "74S74",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4D",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "7425",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "74S20",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "74S00",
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
      "ref": "8C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "7413",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19C",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10D",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "7420",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "7420",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "7437",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19B",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16B",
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
      "ref": "10B",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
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
      "ref": "10C",
      "type": "74H51",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-12D-1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-12D-2",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-14B-1",
      "type": "C",
      "value": "820PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-8C-1",
      "type": "C",
      "value": "220PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "D-14B-1",
      "type": "1N4151",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12D-1",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12D-2",
      "type": "R",
      "value": "22KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-14B-1",
      "type": "R",
      "value": "220OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16B-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-2C-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-2C-2",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-8C-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-8C-2",
      "type": "R",
      "confidence": "read",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "10B/12",
      "part": "10B",
      "kind": "nand",
      "inputs": [
        13,
        1,
        2
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "10B/6",
      "part": "10B",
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
      "id": "12C/2",
      "part": "12C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "12C/12",
      "part": "12C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "12C/4",
      "part": "12C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "12C/8",
      "part": "12C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12C/10",
      "part": "12C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "16B/12",
      "part": "16B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "16B/10",
      "part": "16B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "16B/8",
      "part": "16B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "16B/2",
      "part": "16B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "16B/6",
      "part": "16B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16B/4",
      "part": "16B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "14B/8",
      "part": "14B",
      "kind": "nand",
      "inputs": [
        12,
        9,
        10,
        13
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14B/6",
      "part": "14B",
      "kind": "nand",
      "inputs": [
        1,
        4,
        5,
        2
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "2A/3",
      "part": "2A",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "2A/6",
      "part": "2A",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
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
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "6B/11",
      "part": "6B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "6B/3",
      "part": "6B",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "6B/8",
      "part": "6B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6B/6",
      "part": "6B",
      "kind": "nand",
      "inputs": [
        5,
        4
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
        10,
        12,
        13
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6A/6",
      "part": "6A",
      "kind": "nand",
      "inputs": [
        4,
        2,
        5,
        1
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8A/12",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        13,
        2,
        1
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "8A/6",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        3,
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8A/8",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        10,
        11,
        9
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
      "id": "8C/8",
      "part": "8C",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8C/6",
      "part": "8C",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8C/3",
      "part": "8C",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "19B/10",
      "part": "19B",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "19B/4",
      "part": "19B",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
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
      "id": "4C/6",
      "part": "4C",
      "kind": "other",
      "inputs": [
        4,
        2,
        5,
        1,
        3
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4C/8",
      "part": "4C",
      "kind": "other",
      "inputs": [
        9,
        10,
        12,
        13,
        11
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6C/6",
      "part": "6C",
      "kind": "nand",
      "inputs": [
        1,
        4,
        2,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "6C/8",
      "part": "6C",
      "kind": "nand",
      "inputs": [
        10,
        9,
        12,
        13
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2C/4",
      "part": "2C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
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
      "id": "2C/12",
      "part": "2C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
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
      "id": "4B/6",
      "part": "4B",
      "kind": "nand",
      "inputs": [
        5,
        4,
        1,
        2
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4B/8",
      "part": "4B",
      "kind": "nand",
      "inputs": [
        12,
        13,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8D/8",
      "part": "8D",
      "kind": "nand",
      "inputs": [
        1,
        2,
        4,
        3,
        5,
        6,
        11,
        12
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8B/8",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        1,
        2,
        3,
        4,
        12,
        5,
        6,
        11
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10A/11",
      "part": "10A",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "10A/3",
      "part": "10A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "10A/6",
      "part": "10A",
      "kind": "nand",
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
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4D/8",
      "part": "4D",
      "kind": "and-or-invert",
      "inputs": [
        11,
        13,
        1,
        12,
        4,
        5,
        6,
        2,
        3,
        9,
        10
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
        11,
        12,
        13,
        2,
        3,
        4,
        5,
        6,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10C/6",
      "part": "10C",
      "kind": "and-or-invert",
      "inputs": [
        3,
        2,
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10C/8",
      "part": "10C",
      "kind": "and-or-invert",
      "inputs": [
        9,
        10,
        1,
        13
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10D/13",
      "part": "10D",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "10D/10",
      "part": "10D",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "10D/4",
      "part": "10D",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "10D/1",
      "part": "10D",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "14C/3",
      "part": "14C",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "14C/6",
      "part": "14C",
      "kind": "or",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "14C/11",
      "part": "14C",
      "kind": "or",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "14C/8",
      "part": "14C",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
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
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2B/13",
      "part": "2B",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "2B/4",
      "part": "2B",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "2B/1",
      "part": "2B",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "19C/6",
      "part": "19C",
      "kind": "nand",
      "inputs": [
        5,
        4,
        3
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "19C/12",
      "part": "19C",
      "kind": "nand",
      "inputs": [
        1,
        13,
        2
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "19C/8",
      "part": "19C",
      "kind": "nand",
      "inputs": [
        11,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "MIR31",
      "active": "high",
      "pins": [
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "16B.13",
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
          "at": "16B.12",
          "confidence": "read"
        },
        {
          "at": "10B.13",
          "confidence": "read"
        },
        {
          "at": "12C.13",
          "confidence": "read"
        },
        {
          "at": "6C.10",
          "confidence": "read"
        },
        {
          "at": "8D.4",
          "confidence": "read"
        },
        {
          "at": "8B.1",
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
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR23",
      "active": "high",
      "pins": [
        {
          "at": "P.31",
          "confidence": "read"
        },
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "8A.4",
          "confidence": "read"
        },
        {
          "at": "8A.10",
          "confidence": "read"
        },
        {
          "at": "6B.1",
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
          "at": "12C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RCRY0",
      "active": "high",
      "pins": [
        {
          "at": "12C.2",
          "confidence": "read"
        },
        {
          "at": "P.50",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR4",
      "active": "high",
      "pins": [
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "14B.12",
          "confidence": "read"
        },
        {
          "at": "12A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR5",
      "active": "high",
      "pins": [
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "14B.9",
          "confidence": "read"
        },
        {
          "at": "12A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR6",
      "active": "high",
      "pins": [
        {
          "at": "P.23",
          "confidence": "read"
        },
        {
          "at": "14B.10",
          "confidence": "read"
        },
        {
          "at": "12A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR7",
      "active": "high",
      "pins": [
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "14B.13",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14B_8",
      "active": "none",
      "pins": [
        {
          "at": "14B.8",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR0",
      "active": "high",
      "pins": [
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR1",
      "active": "high",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "12A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR2",
      "active": "high",
      "pins": [
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "12A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR3",
      "active": "high",
      "pins": [
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "12A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "12A.15",
          "confidence": "read"
        },
        {
          "at": "C-8C-1.2",
          "confidence": "read"
        },
        {
          "at": "4D.2",
          "confidence": "read"
        },
        {
          "at": "4D.3",
          "confidence": "read"
        },
        {
          "at": "4D.9",
          "confidence": "read"
        },
        {
          "at": "4D.10",
          "confidence": "read"
        },
        {
          "at": "6D.2",
          "confidence": "read"
        },
        {
          "at": "C-14B-1.2",
          "confidence": "read"
        },
        {
          "at": "12D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_4",
      "active": "none",
      "pins": [
        {
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "15-16A.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_9",
      "active": "none",
      "pins": [
        {
          "at": "12A.9",
          "confidence": "read"
        },
        {
          "at": "15-16A.22",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_7",
      "active": "none",
      "pins": [
        {
          "at": "12A.7",
          "confidence": "read"
        },
        {
          "at": "15-16A.21",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_12",
      "active": "none",
      "pins": [
        {
          "at": "12A.12",
          "confidence": "read"
        },
        {
          "at": "15-16A.20",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_12",
      "active": "none",
      "pins": [
        {
          "at": "12C.12",
          "confidence": "read"
        },
        {
          "at": "15-16A.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_6",
      "active": "none",
      "pins": [
        {
          "at": "2A.6",
          "confidence": "read"
        },
        {
          "at": "15-16A.19",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_3",
      "active": "none",
      "pins": [
        {
          "at": "2A.3",
          "confidence": "read"
        },
        {
          "at": "2A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR0",
      "active": "low",
      "printed": "TR0~",
      "pins": [
        {
          "at": "15-16A.1",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "19C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR1",
      "active": "low",
      "printed": "TR1~",
      "pins": [
        {
          "at": "15-16A.2",
          "confidence": "read"
        },
        {
          "at": "14C.2",
          "confidence": "read"
        },
        {
          "at": "14C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR2",
      "active": "low",
      "printed": "TR2~",
      "pins": [
        {
          "at": "15-16A.3",
          "confidence": "read"
        },
        {
          "at": "P.56",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR3",
      "active": "low",
      "printed": "TR3~",
      "pins": [
        {
          "at": "15-16A.4",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR4",
      "active": "low",
      "printed": "TR4~",
      "pins": [
        {
          "at": "15-16A.5",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR5",
      "active": "low",
      "printed": "TR5~",
      "pins": [
        {
          "at": "15-16A.6",
          "confidence": "read"
        },
        {
          "at": "P.76",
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
          "at": "15-16A.7",
          "confidence": "read"
        },
        {
          "at": "P.86",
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
          "at": "15-16A.8",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR8",
      "active": "low",
      "printed": "TR8~",
      "pins": [
        {
          "at": "15-16A.9",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR9",
      "active": "low",
      "printed": "TR9~",
      "pins": [
        {
          "at": "15-16A.10",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR10",
      "active": "low",
      "printed": "TR10~",
      "pins": [
        {
          "at": "15-16A.11",
          "confidence": "read"
        },
        {
          "at": "P.70",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR11",
      "active": "low",
      "printed": "TR11~",
      "pins": [
        {
          "at": "15-16A.13",
          "confidence": "read"
        },
        {
          "at": "P.55",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR12",
      "active": "low",
      "printed": "TR12~",
      "pins": [
        {
          "at": "15-16A.14",
          "confidence": "read"
        },
        {
          "at": "14C.12",
          "confidence": "read"
        },
        {
          "at": "14C.10",
          "confidence": "read"
        },
        {
          "at": "19C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR13",
      "active": "low",
      "printed": "TR13~",
      "pins": [
        {
          "at": "15-16A.15",
          "confidence": "read"
        },
        {
          "at": "P.68",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR14",
      "active": "low",
      "printed": "TR14~",
      "pins": [
        {
          "at": "15-16A.16",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "19B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR22",
      "active": "high",
      "pins": [
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "6B.12",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "8B.3",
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
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "6B.13",
          "confidence": "read"
        },
        {
          "at": "8B.2",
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
          "at": "6A.9",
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
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "read"
        },
        {
          "at": "6A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR21",
      "active": "high",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "6A.12",
          "confidence": "read"
        },
        {
          "at": "8B.4",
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
          "at": "8A.1",
          "confidence": "read"
        },
        {
          "at": "6A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IND",
      "active": "low",
      "printed": "IND~",
      "pins": [
        {
          "at": "6A.8",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "10A.2",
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
          "at": "8A.3",
          "confidence": "read"
        },
        {
          "at": "8A.11",
          "confidence": "read"
        },
        {
          "at": "6B.2",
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
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "8A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE",
      "active": "low",
      "printed": "WRITE~",
      "pins": [
        {
          "at": "8A.6",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "10C.13",
          "confidence": "read"
        },
        {
          "at": "10A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ",
      "active": "low",
      "printed": "READ~",
      "pins": [
        {
          "at": "8A.8",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDWR",
      "active": "low",
      "printed": "RDWR~",
      "pins": [
        {
          "at": "6B.3",
          "confidence": "read"
        },
        {
          "at": "6C.2",
          "confidence": "read"
        },
        {
          "at": "6B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_12",
      "active": "none",
      "pins": [
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "8C.12",
          "confidence": "read"
        },
        {
          "at": "R-8C-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDRY",
      "active": "low",
      "printed": "MDRY~",
      "pins": [
        {
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "R-8C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRY",
      "active": "high",
      "pins": [
        {
          "at": "8C.11",
          "confidence": "read"
        },
        {
          "at": "16C.3",
          "confidence": "read"
        },
        {
          "at": "C-8C-1.1",
          "confidence": "read"
        },
        {
          "at": "12D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EGRANT",
      "active": "low",
      "printed": "EGRANT~",
      "pins": [
        {
          "at": "4C.8",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "16C.2",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        },
        {
          "at": "8D.2",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDRY",
      "active": "high",
      "pins": [
        {
          "at": "16C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDRY",
      "active": "low",
      "printed": "IDRY~",
      "pins": [
        {
          "at": "16C.6",
          "confidence": "read"
        },
        {
          "at": "19B.9",
          "confidence": "read"
        },
        {
          "at": "19C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19B_10",
      "active": "none",
      "pins": [
        {
          "at": "19B.10",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CONNECT",
      "active": "high",
      "pins": [
        {
          "at": "2C.12",
          "confidence": "read"
        },
        {
          "at": "14B.2",
          "confidence": "read"
        },
        {
          "at": "19B.8",
          "confidence": "read"
        },
        {
          "at": "8C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLDRY",
      "active": "low",
      "printed": "CLDRY~",
      "pins": [
        {
          "at": "19C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR0",
      "active": "high",
      "pins": [
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "4A.11",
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
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "6A.4",
          "confidence": "read"
        },
        {
          "at": "4C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR1",
      "active": "high",
      "pins": [
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "4A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR2",
      "active": "high",
      "pins": [
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "4C.5",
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
          "at": "6A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR3",
      "active": "high",
      "pins": [
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IOSOURCE",
      "active": "low",
      "printed": "IOSOURCE~",
      "pins": [
        {
          "at": "6A.6",
          "confidence": "read"
        },
        {
          "at": "2A.2",
          "confidence": "read"
        },
        {
          "at": "6C.4",
          "confidence": "read"
        },
        {
          "at": "12C.11",
          "confidence": "read"
        },
        {
          "at": "19C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_12",
      "active": "none",
      "pins": [
        {
          "at": "4A.12",
          "confidence": "read"
        },
        {
          "at": "4C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_2",
      "active": "none",
      "pins": [
        {
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "4C.1",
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
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "4C.3",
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
          "at": "4A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HSEL",
      "active": "low",
      "printed": "HSEL~",
      "pins": [
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FIND",
      "active": "low",
      "printed": "FIND~",
      "pins": [
        {
          "at": "10A.6",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
        },
        {
          "at": "6B.5",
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
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "6C.5",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        },
        {
          "at": "6B.10",
          "confidence": "read"
        },
        {
          "at": "12C.9",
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
          "at": "6C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BERQ",
      "active": "low",
      "printed": "BERQ~",
      "pins": [
        {
          "at": "6C.8",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "2C.3",
          "confidence": "read"
        },
        {
          "at": "4D.13",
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
          "at": "2A.9",
          "confidence": "read"
        },
        {
          "at": "4D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T123",
      "active": "high",
      "pins": [
        {
          "at": "2A.8",
          "confidence": "read"
        },
        {
          "at": "6C.12",
          "confidence": "read"
        },
        {
          "at": "6C.13",
          "confidence": "read"
        },
        {
          "at": "2A.5",
          "confidence": "read"
        },
        {
          "at": "6D.11",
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
          "at": "2A.13",
          "confidence": "read"
        },
        {
          "at": "2B.6",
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
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "2A.12",
          "confidence": "read"
        },
        {
          "at": "2B.11",
          "confidence": "read"
        },
        {
          "at": "2B.5",
          "confidence": "read"
        },
        {
          "at": "4B.12",
          "confidence": "read"
        },
        {
          "at": "4B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T23",
      "active": "low",
      "printed": "T23~",
      "pins": [
        {
          "at": "2A.11",
          "confidence": "read"
        },
        {
          "at": "2C.5",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "read"
        },
        {
          "at": "10D.8",
          "confidence": "read"
        },
        {
          "at": "4B.9",
          "confidence": "read"
        },
        {
          "at": "4B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T23",
      "active": "high",
      "pins": [
        {
          "at": "2C.6",
          "confidence": "read"
        },
        {
          "at": "8D.1",
          "confidence": "read"
        },
        {
          "at": "4B.2",
          "confidence": "read"
        },
        {
          "at": "18A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BERQ",
      "active": "high",
      "pins": [
        {
          "at": "2C.4",
          "confidence": "read"
        },
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "12B.1",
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
          "at": "4B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "AEN",
      "active": "low",
      "printed": "AEN~",
      "pins": [
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "P.17",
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
          "at": "8D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OPINT",
      "active": "low",
      "printed": "OPINT~",
      "pins": [
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "8D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OPCOM",
      "active": "low",
      "printed": "OPCOM~",
      "pins": [
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "8D.6",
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
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "8D.11",
          "confidence": "read"
        },
        {
          "at": "8D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IGRANT",
      "active": "low",
      "printed": "IGRANT~",
      "pins": [
        {
          "at": "8D.8",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "19C.5",
          "confidence": "read"
        },
        {
          "at": "10D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-2C-1.1",
          "confidence": "read"
        },
        {
          "at": "R-2C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "R-2C-1.2",
          "confidence": "read"
        },
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "12D.3",
          "confidence": "read"
        },
        {
          "at": "12D.11",
          "confidence": "read"
        },
        {
          "at": "18A.4",
          "confidence": "read"
        },
        {
          "at": "16C.10",
          "confidence": "read"
        },
        {
          "at": "16C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VB",
      "active": "high",
      "pins": [
        {
          "at": "R-2C-2.2",
          "confidence": "read"
        },
        {
          "at": "6D.10",
          "confidence": "read"
        },
        {
          "at": "4C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GRANT",
      "active": "low",
      "printed": "GRANT~",
      "pins": [
        {
          "at": "6D.6",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ERQ",
      "active": "low",
      "printed": "ERQ~",
      "pins": [
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "10A.12",
          "confidence": "read"
        },
        {
          "at": "12C.3",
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
          "at": "6D.13",
          "confidence": "read"
        },
        {
          "at": "6D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EXT",
      "active": "high",
      "pins": [
        {
          "at": "6D.9",
          "confidence": "read"
        },
        {
          "at": "4D.6",
          "confidence": "read"
        },
        {
          "at": "4C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_4",
      "active": "none",
      "pins": [
        {
          "at": "12C.4",
          "confidence": "read"
        },
        {
          "at": "4D.12",
          "confidence": "read"
        },
        {
          "at": "4D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CONNECT",
      "active": "low",
      "printed": "CONNECT~",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "2C.1",
          "confidence": "read"
        },
        {
          "at": "2C.13",
          "confidence": "read"
        },
        {
          "at": "4D.1",
          "confidence": "read"
        },
        {
          "at": "4D.5",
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
          "at": "6D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EDRY",
      "active": "low",
      "printed": "EDRY~",
      "pins": [
        {
          "at": "12D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_6",
      "active": "none",
      "pins": [
        {
          "at": "16B.6",
          "confidence": "read"
        },
        {
          "at": "P.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GRANT",
      "active": "high",
      "pins": [
        {
          "at": "6D.5",
          "confidence": "read"
        },
        {
          "at": "4C.9",
          "confidence": "read"
        },
        {
          "at": "14B.1",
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
          "at": "10B.3",
          "confidence": "read"
        },
        {
          "at": "10B.4",
          "confidence": "read"
        },
        {
          "at": "10B.5",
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
          "at": "10D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MOR",
      "active": "low",
      "printed": "MOR~",
      "pins": [
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "8C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IOERR",
      "active": "low",
      "printed": "IOERR~",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_3",
      "active": "none",
      "pins": [
        {
          "at": "8C.3",
          "confidence": "read"
        },
        {
          "at": "10D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10D_13",
      "active": "none",
      "pins": [
        {
          "at": "10D.13",
          "confidence": "read"
        },
        {
          "at": "6D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DMADRY",
      "active": "low",
      "printed": "DMADRY~",
      "pins": [
        {
          "at": "12D.4",
          "confidence": "read"
        },
        {
          "at": "12D.10",
          "confidence": "read"
        },
        {
          "at": "8C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EFIN",
      "active": "low",
      "printed": "EFIN~",
      "pins": [
        {
          "at": "8C.6",
          "confidence": "read"
        },
        {
          "at": "8C.9",
          "confidence": "read"
        },
        {
          "at": "14B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_8",
      "active": "none",
      "pins": [
        {
          "at": "8C.8",
          "confidence": "read"
        },
        {
          "at": "4C.12",
          "confidence": "read"
        },
        {
          "at": "4C.13",
          "confidence": "read"
        },
        {
          "at": "8C.5",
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
          "at": "12B.13",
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
          "at": "10D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10D_10",
      "active": "none",
      "pins": [
        {
          "at": "10D.10",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        },
        {
          "at": "12B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_10",
      "active": "none",
      "pins": [
        {
          "at": "12C.10",
          "confidence": "read"
        },
        {
          "at": "12B.9",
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
          "at": "12B.11",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "14C.5",
          "confidence": "read"
        },
        {
          "at": "14C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRA",
      "active": "low",
      "printed": "TRA~",
      "pins": [
        {
          "at": "12B.8",
          "confidence": "read"
        },
        {
          "at": "P.64",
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
          "at": "19B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STSRD",
      "active": "low",
      "printed": "STSRD~",
      "pins": [
        {
          "at": "14C.3",
          "confidence": "read"
        },
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "P.26",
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
          "at": "14C.6",
          "confidence": "read"
        },
        {
          "at": "P.78",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPCRD",
      "active": "low",
      "printed": "MPCRD~",
      "pins": [
        {
          "at": "14C.11",
          "confidence": "read"
        },
        {
          "at": "P.35",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRRIR",
      "active": "low",
      "printed": "TRRIR~",
      "pins": [
        {
          "at": "14C.8",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19B_4",
      "active": "none",
      "pins": [
        {
          "at": "19B.4",
          "confidence": "read"
        },
        {
          "at": "16B.11",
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
          "at": "19C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PT15",
      "active": "high",
      "pins": [
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "19D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE",
      "active": "high",
      "pins": [
        {
          "at": "4A.4",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "10C.3",
          "confidence": "read"
        },
        {
          "at": "19D.11",
          "confidence": "read"
        },
        {
          "at": "19D.12",
          "confidence": "read"
        },
        {
          "at": "19D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PT14",
      "active": "high",
      "pins": [
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "19D.2",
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
        }
      ]
    },
    {
      "name": "FIND",
      "active": "high",
      "pins": [
        {
          "at": "10A.3",
          "confidence": "read"
        },
        {
          "at": "10A.4",
          "confidence": "read"
        },
        {
          "at": "10A.5",
          "confidence": "read"
        },
        {
          "at": "19D.4",
          "confidence": "read"
        },
        {
          "at": "19D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PT13",
      "active": "high",
      "pins": [
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "19D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SHADOW",
      "active": "low",
      "printed": "SHADOW~",
      "pins": [
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "16B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_4",
      "active": "none",
      "pins": [
        {
          "at": "16B.4",
          "confidence": "read"
        },
        {
          "at": "19D.9",
          "confidence": "read"
        },
        {
          "at": "19D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PERM",
      "active": "low",
      "printed": "PERM~",
      "pins": [
        {
          "at": "19D.8",
          "confidence": "read"
        },
        {
          "at": "P.84",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_2",
      "active": "none",
      "pins": [
        {
          "at": "2C.2",
          "confidence": "read"
        },
        {
          "at": "R-14B-1.1",
          "confidence": "read"
        },
        {
          "at": "D-14B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14B_5",
      "active": "none",
      "pins": [
        {
          "at": "14B.5",
          "confidence": "read"
        },
        {
          "at": "R-14B-1.2",
          "confidence": "read"
        },
        {
          "at": "D-14B-1.1",
          "confidence": "read"
        },
        {
          "at": "C-14B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14B_6",
      "active": "none",
      "pins": [
        {
          "at": "14B.6",
          "confidence": "read"
        },
        {
          "at": "16B.9",
          "confidence": "read"
        },
        {
          "at": "12D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DMARQ",
      "active": "high",
      "pins": [
        {
          "at": "16B.8",
          "confidence": "read"
        },
        {
          "at": "10C.5",
          "confidence": "read"
        },
        {
          "at": "10C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_14",
      "active": "none",
      "pins": [
        {
          "at": "12D.14",
          "confidence": "read"
        },
        {
          "at": "C-12D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_15",
      "active": "none",
      "pins": [
        {
          "at": "12D.15",
          "confidence": "read"
        },
        {
          "at": "C-12D-1.2",
          "confidence": "read"
        },
        {
          "at": "R-12D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_6",
      "active": "none",
      "pins": [
        {
          "at": "12D.6",
          "confidence": "read"
        },
        {
          "at": "C-12D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_7",
      "active": "none",
      "pins": [
        {
          "at": "12D.7",
          "confidence": "read"
        },
        {
          "at": "C-12D-2.2",
          "confidence": "read"
        },
        {
          "at": "R-12D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_5",
      "active": "none",
      "pins": [
        {
          "at": "12D.5",
          "confidence": "read"
        },
        {
          "at": "16B.5",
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
          "at": "2B.3",
          "confidence": "read"
        },
        {
          "at": "2B.2",
          "confidence": "read"
        },
        {
          "at": "2B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T4",
      "active": "high",
      "pins": [
        {
          "at": "2B.13",
          "confidence": "read"
        },
        {
          "at": "18A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2B_1",
      "active": "none",
      "pins": [
        {
          "at": "2B.1",
          "confidence": "read"
        },
        {
          "at": "8B.12",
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
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        },
        {
          "at": "8B.6",
          "confidence": "read"
        },
        {
          "at": "8B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FETCH",
      "active": "low",
      "printed": "FETCH~",
      "pins": [
        {
          "at": "8B.8",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "10D.5",
          "confidence": "read"
        },
        {
          "at": "10A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10D_4",
      "active": "none",
      "pins": [
        {
          "at": "10D.4",
          "confidence": "read"
        },
        {
          "at": "18A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPCRY0",
      "active": "high",
      "pins": [
        {
          "at": "18A.5",
          "confidence": "read"
        },
        {
          "at": "P.54",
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
          "at": "18A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RGRANT",
      "active": "low",
      "printed": "RGRANT~",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "18A.10",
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
          "at": "10D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IRQE",
      "active": "high",
      "pins": [
        {
          "at": "10D.1",
          "confidence": "read"
        },
        {
          "at": "10C.2",
          "confidence": "read"
        },
        {
          "at": "10C.1",
          "confidence": "read"
        },
        {
          "at": "10A.10",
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
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        },
        {
          "at": "R-16B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDRY",
      "active": "high",
      "pins": [
        {
          "at": "16B.2",
          "confidence": "read"
        },
        {
          "at": "16C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRDRY",
      "active": "high",
      "pins": [
        {
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "P.67",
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
          "at": "16C.13",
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
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "2C.11",
          "confidence": "read"
        },
        {
          "at": "10C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_10",
      "active": "none",
      "pins": [
        {
          "at": "2C.10",
          "confidence": "read"
        },
        {
          "at": "10C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SIC",
      "active": "low",
      "printed": "SIC~",
      "pins": [
        {
          "at": "10C.6",
          "confidence": "read"
        },
        {
          "at": "P.48",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SOC",
      "active": "low",
      "printed": "SOC~",
      "pins": [
        {
          "at": "10C.8",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_8",
      "active": "none",
      "pins": [
        {
          "at": "10A.8",
          "confidence": "read"
        },
        {
          "at": "19C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19C_12",
      "active": "none",
      "pins": [
        {
          "at": "19C.12",
          "confidence": "read"
        },
        {
          "at": "19C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T3",
      "active": "high",
      "pins": [
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "19C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HKL",
      "active": "low",
      "printed": "HKL~",
      "pins": [
        {
          "at": "19C.8",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1035",
    "title": "MEMORY CONTROL",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "1035-memory-control-files/sources/2A35-p44.png",
      "title": "2A35/II MEMORY CONTROL (book page 44)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 44,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "MEMORY CONTROL",
      "source": 1,
      "sheetNumber": "2A35"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 673,
      "y": 697,
      "width": 93,
      "height": 507,
      "kind": "chip",
      "ref": "15-16A",
      "by": "tool",
      "score": 0.583
    },
    {
      "source": 1,
      "x": 434,
      "y": 595,
      "width": 93,
      "height": 360,
      "kind": "chip",
      "ref": "12A",
      "by": "tool",
      "score": 0.916
    },
    {
      "source": 1,
      "x": 1875,
      "y": 1320,
      "width": 96,
      "height": 184,
      "kind": "chip",
      "ref": "12D",
      "by": "tool",
      "score": 0.388
    },
    {
      "source": 1,
      "x": 2204,
      "y": 1318,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "ref": "12D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1479,
      "y": 911,
      "width": 97,
      "height": 184,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.393
    },
    {
      "source": 1,
      "x": 2208,
      "y": 1701,
      "width": 92,
      "height": 184,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.387
    },
    {
      "source": 1,
      "x": 2870,
      "y": 1059,
      "width": 95,
      "height": 182,
      "kind": "chip",
      "ref": "6D",
      "by": "tool",
      "score": 0.314
    },
    {
      "source": 1,
      "x": 2209,
      "y": 858,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "ref": "6D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1879,
      "y": 1704,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0.303
    },
    {
      "source": 1,
      "x": 771,
      "y": 2012,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2658,
      "y": 749,
      "width": 64,
      "height": 333,
      "kind": "gate",
      "ref": "4D",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.309
    },
    {
      "source": 1,
      "x": 3043,
      "y": 545,
      "width": 35,
      "height": 244,
      "kind": "gate",
      "ref": "8D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.346
    },
    {
      "source": 1,
      "x": 412,
      "y": 1837,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "14C",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.487
    },
    {
      "source": 1,
      "x": 734,
      "y": 1301,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "ref": "14C",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.33
    },
    {
      "source": 1,
      "x": 739,
      "y": 1833,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "ref": "14C",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.431
    },
    {
      "source": 1,
      "x": 409,
      "y": 1304,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "14C",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.452
    },
    {
      "source": 1,
      "x": 1959,
      "y": 478,
      "width": 33,
      "height": 125,
      "kind": "gate",
      "ref": "4C",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.359
    },
    {
      "source": 1,
      "x": 3251,
      "y": 793,
      "width": 38,
      "height": 124,
      "kind": "gate",
      "ref": "4C",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.459
    },
    {
      "source": 1,
      "x": 1245,
      "y": 1889,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "2B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.33
    },
    {
      "source": 1,
      "x": 1126,
      "y": 1905,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "2B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.568
    },
    {
      "source": 1,
      "x": 1245,
      "y": 1800,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "2B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.669
    },
    {
      "source": 1,
      "x": 2591,
      "y": 205,
      "width": 33,
      "height": 126,
      "kind": "gate",
      "ref": "6C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.743
    },
    {
      "source": 1,
      "x": 2738,
      "y": 219,
      "width": 35,
      "height": 127,
      "kind": "gate",
      "ref": "6C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.49
    },
    {
      "source": 1,
      "x": 2802,
      "y": 622,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "6B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.355
    },
    {
      "source": 1,
      "x": 1296,
      "y": 692,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "6B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.574
    },
    {
      "source": 1,
      "x": 1084,
      "y": 203,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "6B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.445
    },
    {
      "source": 1,
      "x": 3041,
      "y": 353,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "6B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.419
    },
    {
      "source": 1,
      "x": 1641,
      "y": 2092,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "10A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.316
    },
    {
      "source": 1,
      "x": 1763,
      "y": 2105,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "10A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.316
    },
    {
      "source": 1,
      "x": 2087,
      "y": 771,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "10A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.668
    },
    {
      "source": 1,
      "x": 2210,
      "y": 2057,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "10A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.38
    },
    {
      "source": 1,
      "x": 1776,
      "y": 288,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "4A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.313
    },
    {
      "source": 1,
      "x": 1778,
      "y": 465,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "4A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.538
    },
    {
      "source": 1,
      "x": 1779,
      "y": 555,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "ref": "4A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.618
    },
    {
      "source": 1,
      "x": 2078,
      "y": 506,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "ref": "4A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.502
    },
    {
      "source": 1,
      "x": 2784,
      "y": 1476,
      "width": 37,
      "height": 65,
      "kind": "gate",
      "ref": "4A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.586
    },
    {
      "source": 1,
      "x": 1776,
      "y": 193,
      "width": 37,
      "height": 69,
      "kind": "gate",
      "ref": "4A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.634
    },
    {
      "source": 1,
      "x": 3136,
      "y": 956,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "8C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.343
    },
    {
      "source": 1,
      "x": 3046,
      "y": 839,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "8C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.342
    },
    {
      "source": 1,
      "x": 2692,
      "y": 1283,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "8C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.458
    },
    {
      "source": 1,
      "x": 1298,
      "y": 972,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "8C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.326
    },
    {
      "source": 1,
      "x": 1576,
      "y": 1500,
      "width": 35,
      "height": 126,
      "kind": "gate",
      "ref": "14B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.331
    },
    {
      "source": 1,
      "x": 402,
      "y": 447,
      "width": 34,
      "height": 125,
      "kind": "gate",
      "ref": "14B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.484
    },
    {
      "source": 1,
      "x": 1574,
      "y": 1293,
      "width": 34,
      "height": 95,
      "kind": "gate",
      "ref": "19C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.349
    },
    {
      "source": 1,
      "x": 2331,
      "y": 2129,
      "width": 33,
      "height": 97,
      "kind": "gate",
      "ref": "19C",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2450,
      "y": 2218,
      "width": 34,
      "height": 96,
      "kind": "gate",
      "ref": "19C",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1295,
      "y": 573,
      "width": 34,
      "height": 94,
      "kind": "gate",
      "ref": "8A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.334
    },
    {
      "source": 1,
      "x": 1294,
      "y": 455,
      "width": 35,
      "height": 94,
      "kind": "gate",
      "ref": "8A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.305
    },
    {
      "source": 1,
      "x": 1026,
      "y": 427,
      "width": 34,
      "height": 95,
      "kind": "gate",
      "ref": "8A",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 554,
      "y": 1053,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "2A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.419
    },
    {
      "source": 1,
      "x": 2592,
      "y": 415,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "2A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.585
    },
    {
      "source": 1,
      "x": 2503,
      "y": 594,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "2A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.33
    },
    {
      "source": 1,
      "x": 437,
      "y": 1128,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "2A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.447
    },
    {
      "source": 1,
      "x": 440,
      "y": 1571,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "10D",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.315
    },
    {
      "source": 1,
      "x": 1008,
      "y": 2108,
      "width": 35,
      "height": 71,
      "kind": "gate",
      "ref": "10D",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.315
    },
    {
      "source": 1,
      "x": 2811,
      "y": 1267,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "10D",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.552
    },
    {
      "source": 1,
      "x": 1698,
      "y": 1707,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "10D",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.649
    },
    {
      "source": 1,
      "x": 1820,
      "y": 1913,
      "width": 36,
      "height": 125,
      "kind": "gate",
      "ref": "4B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.389
    },
    {
      "source": 1,
      "x": 3162,
      "y": 367,
      "width": 34,
      "height": 125,
      "kind": "gate",
      "ref": "4B",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2046,
      "y": 210,
      "width": 34,
      "height": 126,
      "kind": "gate",
      "ref": "6A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.39
    },
    {
      "source": 1,
      "x": 1292,
      "y": 217,
      "width": 35,
      "height": 125,
      "kind": "gate",
      "ref": "6A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.378
    },
    {
      "source": 1,
      "x": 559,
      "y": 1494,
      "width": 51,
      "height": 65,
      "kind": "gate",
      "ref": "12B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.407
    },
    {
      "source": 1,
      "x": 292,
      "y": 1565,
      "width": 50,
      "height": 55,
      "kind": "gate",
      "ref": "12B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.373
    },
    {
      "source": 1,
      "x": 559,
      "y": 1642,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "ref": "12B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.563
    },
    {
      "source": 1,
      "x": 1633,
      "y": 1118,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "19B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.352
    },
    {
      "source": 1,
      "x": 1240,
      "y": 1341,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "19B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.616
    },
    {
      "source": 1,
      "x": 2508,
      "y": 826,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "12C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.473
    },
    {
      "source": 1,
      "x": 439,
      "y": 1482,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "12C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.581
    },
    {
      "source": 1,
      "x": 553,
      "y": 964,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "12C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.486
    },
    {
      "source": 1,
      "x": 518,
      "y": 223,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "12C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.617
    },
    {
      "source": 1,
      "x": 440,
      "y": 1659,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "12C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.602
    },
    {
      "source": 1,
      "x": 211,
      "y": 2298,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "16B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.537
    },
    {
      "source": 1,
      "x": 2383,
      "y": 1433,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "16B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.583
    },
    {
      "source": 1,
      "x": 1305,
      "y": 2259,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "16B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.55
    },
    {
      "source": 1,
      "x": 1696,
      "y": 1529,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "16B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.531
    },
    {
      "source": 1,
      "x": 1360,
      "y": 1340,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "16B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.583
    },
    {
      "source": 1,
      "x": 518,
      "y": 343,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "16B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.594
    },
    {
      "source": 1,
      "x": 1303,
      "y": 1659,
      "width": 34,
      "height": 72,
      "kind": "gate",
      "ref": "2C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.56
    },
    {
      "source": 1,
      "x": 1302,
      "y": 1547,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "2C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.657
    },
    {
      "source": 1,
      "x": 3040,
      "y": 263,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "2C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.577
    },
    {
      "source": 1,
      "x": 2593,
      "y": 535,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "2C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.606
    },
    {
      "source": 1,
      "x": 2724,
      "y": 1581,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "2C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.581
    },
    {
      "source": 1,
      "x": 401,
      "y": 210,
      "width": 33,
      "height": 95,
      "kind": "gate",
      "ref": "10B",
      "gate": 1,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2691,
      "y": 1167,
      "width": 33,
      "height": 93,
      "kind": "gate",
      "ref": "10B",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1516,
      "y": 1782,
      "width": 35,
      "height": 240,
      "kind": "gate",
      "ref": "8B",
      "gate": 1,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 416,
      "y": 2014,
      "width": 62,
      "height": 331,
      "kind": "gate",
      "ref": "19D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2965,
      "y": 1489,
      "width": 65,
      "height": 125,
      "kind": "gate",
      "ref": "10C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.635
    },
    {
      "source": 1,
      "x": 2966,
      "y": 1666,
      "width": 66,
      "height": 125,
      "kind": "gate",
      "ref": "10C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.451
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 44,
        "sheetNumber": "2A35/II",
        "revision": "1035/II",
        "title": "MEMORY CONTROL",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/",
        "what": "norsk-data.com, the ND hardware pages"
      }
    ],
    "note": "Card file made 2026-11-29 from the NORD-10 drawings book research; no drawing of ours yet. Catalogue: not in catalogue."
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
      "x": 673,
      "y": 697,
      "width": 93,
      "height": 507,
      "kind": "chip",
      "code": "15-16A",
      "type": "74154",
      "readBy": "a person, 2026-12-24",
      "score": 0.583,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74154; the position is written 15-16 A",
      "found": {
        "x": 669,
        "y": 716,
        "width": 106,
        "height": 525
      }
    },
    {
      "source": 1,
      "x": 434,
      "y": 595,
      "width": 93,
      "height": 360,
      "kind": "chip",
      "code": "12A",
      "type": "74157",
      "score": 0.916,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74157",
      "found": {
        "x": 438,
        "y": 527,
        "width": 81,
        "height": 493
      }
    },
    {
      "source": 1,
      "x": 1875,
      "y": 1320,
      "width": 96,
      "height": 184,
      "kind": "chip",
      "code": "12D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.388,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the one-shot 12D, written 123; the parts list has 1 pk 74123",
      "found": {
        "x": 1877,
        "y": 1223,
        "width": 100,
        "height": 376
      }
    },
    {
      "source": 1,
      "x": 1479,
      "y": 911,
      "width": 97,
      "height": 184,
      "kind": "chip",
      "code": "16C",
      "type": "7474",
      "score": 0.393,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the flip-flop package 16C, written 7474; the parts list has 2 pk 7474: 16C, 18A",
      "found": {
        "x": 1482,
        "y": 865,
        "width": 103,
        "height": 266
      }
    },
    {
      "source": 1,
      "x": 2870,
      "y": 1059,
      "width": 95,
      "height": 182,
      "kind": "chip",
      "code": "6D",
      "type": "74S74",
      "readBy": "a person, 2026-12-24",
      "score": 0.314,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the flip-flop package 6D, written 74S74",
      "found": {
        "x": 2870,
        "y": 1024,
        "width": 97,
        "height": 245
      }
    },
    {
      "source": 1,
      "x": 1879,
      "y": 1704,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "code": "18A",
      "type": "7474",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the flip-flop package 18A, written 7474; the parts list has 2 pk 7474: 16C, 18A",
      "found": {
        "x": 1881,
        "y": 1689,
        "width": 91,
        "height": 226
      }
    },
    {
      "source": 1,
      "x": 406,
      "y": 2026,
      "width": 71,
      "height": 279,
      "kind": "chip",
      "score": 0.354,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the and-or-invert gate 19D (74S64) found as a chip; it has its own gate box"
    },
    {
      "source": 1,
      "x": 2208,
      "y": 1701,
      "width": 92,
      "height": 184,
      "kind": "chip",
      "code": "16C",
      "type": "7474",
      "score": 0.387,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the flip-flop package 16C, written 7474; the parts list has 2 pk 7474: 16C, 18A",
      "found": {
        "x": 2209,
        "y": 1693,
        "width": 90,
        "height": 203
      }
    },
    {
      "source": 1,
      "x": 2653,
      "y": 844,
      "width": 50,
      "height": 171,
      "kind": "chip",
      "score": 0.364,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "part of the and-or-invert gate 4D (74S64) found as a chip; the gate has its own box"
    },
    {
      "source": 1,
      "x": 2873,
      "y": 1063,
      "width": 90,
      "height": 199,
      "kind": "gate",
      "gate": "other",
      "code": "6D",
      "type": "74S74",
      "readBy": "carried from chip box 5 at 6D, settled by a person",
      "score": 0.365,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "one half of the flip-flop 6D found as a gate; it has its own chip box"
    },
    {
      "source": 1,
      "x": 2658,
      "y": 749,
      "width": 64,
      "height": 333,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "4D",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "and-or-invert gate written S64; the parts list has 2 pk 74S64: 4D, 19D",
      "found": {
        "x": 2656,
        "y": 852,
        "width": 51,
        "height": 132
      }
    },
    {
      "source": 1,
      "x": 3043,
      "y": 545,
      "width": 35,
      "height": 244,
      "kind": "gate",
      "gate": "nand",
      "code": "8D",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.346,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain eight-input box (NAND); the parts list has 2 pk 7430: 8B, 8D",
      "found": {
        "x": 3041,
        "y": 614,
        "width": 41,
        "height": 118
      }
    },
    {
      "source": 1,
      "x": 2965,
      "y": 1489,
      "width": 65,
      "height": 125,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "10C",
      "readBy": "a person, 2026-12-24",
      "score": 0.635,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "and-or-invert gate marked H; the parts list has 1 pk 74H51, which has no catalogue file, so the type is left empty",
      "found": {
        "x": 2967,
        "y": 1502,
        "width": 45,
        "height": 103
      }
    },
    {
      "source": 1,
      "x": 412,
      "y": 1837,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "14C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.487,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 1 pk 7432",
      "found": {
        "x": 414,
        "y": 1835,
        "width": 64,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 2966,
      "y": 1666,
      "width": 66,
      "height": 125,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "10C",
      "readBy": "a person, 2026-12-24",
      "score": 0.451,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "and-or-invert gate marked H; the parts list has 1 pk 74H51, which has no catalogue file, so the type is left empty",
      "found": {
        "x": 2969,
        "y": 1686,
        "width": 50,
        "height": 87
      }
    },
    {
      "source": 1,
      "x": 734,
      "y": 1301,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "14C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.33,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 1 pk 7432",
      "found": {
        "x": 738,
        "y": 1301,
        "width": 62,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 739,
      "y": 1833,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "14C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.431,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 1 pk 7432",
      "found": {
        "x": 742,
        "y": 1837,
        "width": 58,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1959,
      "y": 478,
      "width": 33,
      "height": 125,
      "kind": "gate",
      "gate": "nor",
      "code": "4C",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.359,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X, four inputs and a fifth input from below (NOR with strobe); the parts list has 1 pk 7425",
      "found": {
        "x": 1944,
        "y": 490,
        "width": 45,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 1245,
      "y": 1889,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "2B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.33,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the drawing has three such positions (2B, 10D, 19B), the parts list has 2 pk 7402",
      "found": {
        "x": 1224,
        "y": 1877,
        "width": 53,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2591,
      "y": 205,
      "width": 33,
      "height": 126,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "74S20",
      "readBy": "a person, 2026-12-24",
      "score": 0.743,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain four-input box (NAND) marked S; the parts list has 1 pk 74S20",
      "found": {
        "x": 2589,
        "y": 227,
        "width": 40,
        "height": 87
      }
    },
    {
      "source": 1,
      "x": 2802,
      "y": 622,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.355,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 3 pk 7400: 2A, 6B, 8C",
      "found": {
        "x": 2792,
        "y": 593,
        "width": 46,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 1641,
      "y": 2092,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); three of the four are marked S; the parts list has 1 pk 74S00",
      "found": {
        "x": 1629,
        "y": 2064,
        "width": 50,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 1776,
      "y": 288,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.313,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 1771,
        "y": 266,
        "width": 46,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 3136,
      "y": 956,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 3 pk 7400: 2A, 6B, 8C",
      "found": {
        "x": 3120,
        "y": 945,
        "width": 45,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 1576,
      "y": 1500,
      "width": 35,
      "height": 126,
      "kind": "gate",
      "gate": "nand",
      "code": "14B",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input box whose top line is drawn out past the box, unlike the plain four-input boxes 6A and 4B; no type written; the parts list has 1 pk 7413 and 2 pk 7420, so this one is stored as 7413",
      "found": {
        "x": 1576,
        "y": 1517,
        "width": 36,
        "height": 90
      }
    },
    {
      "source": 1,
      "x": 409,
      "y": 1304,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "14C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 1 pk 7432",
      "found": {
        "x": 414,
        "y": 1306,
        "width": 56,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1574,
      "y": 1293,
      "width": 34,
      "height": 95,
      "kind": "gate",
      "gate": "nand",
      "code": "19C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.349,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain three-input box (NAND); the drawing has three such positions (8A, 10B, 19C), the parts list has 2 pk 7410",
      "found": {
        "x": 1571,
        "y": 1318,
        "width": 45,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1763,
      "y": 2105,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); three of the four are marked S; the parts list has 1 pk 74S00",
      "found": {
        "x": 1738,
        "y": 2102,
        "width": 47,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1295,
      "y": 573,
      "width": 34,
      "height": 94,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.334,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain three-input box (NAND); the drawing has three such positions (8A, 10B, 19C), the parts list has 2 pk 7410",
      "found": {
        "x": 1293,
        "y": 585,
        "width": 41,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 554,
      "y": 1053,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.419,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 3 pk 7400: 2A, 6B, 8C",
      "found": {
        "x": 554,
        "y": 1044,
        "width": 40,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 440,
      "y": 1571,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.315,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the drawing has three such positions (2B, 10D, 19B), the parts list has 2 pk 7402",
      "found": {
        "x": 423,
        "y": 1561,
        "width": 46,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1820,
      "y": 1913,
      "width": 36,
      "height": 125,
      "kind": "gate",
      "gate": "nand",
      "code": "4B",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.389,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain four-input box (NAND); no type written; the parts list has 2 pk 7420 for the two plain four-input positions 6A and 4B",
      "found": {
        "x": 1820,
        "y": 1929,
        "width": 36,
        "height": 84
      }
    },
    {
      "source": 1,
      "x": 1294,
      "y": 455,
      "width": 35,
      "height": 94,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.305,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain three-input box (NAND); the drawing has three such positions (8A, 10B, 19C), the parts list has 2 pk 7410",
      "found": {
        "x": 1294,
        "y": 468,
        "width": 39,
        "height": 77
      }
    },
    {
      "source": 1,
      "x": 1008,
      "y": 2108,
      "width": 35,
      "height": 71,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.315,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the drawing has three such positions (2B, 10D, 19B), the parts list has 2 pk 7402",
      "found": {
        "x": 993,
        "y": 2108,
        "width": 44,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 2046,
      "y": 210,
      "width": 34,
      "height": 126,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.39,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain four-input box (NAND); no type written; the parts list has 2 pk 7420 for the two plain four-input positions 6A and 4B",
      "found": {
        "x": 2048,
        "y": 231,
        "width": 34,
        "height": 86
      }
    },
    {
      "source": 1,
      "x": 3046,
      "y": 839,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.342,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 3 pk 7400: 2A, 6B, 8C",
      "found": {
        "x": 3038,
        "y": 816,
        "width": 41,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 559,
      "y": 1494,
      "width": 51,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.407,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input box with a pointed right end; the parts list has 1 pk 7437",
      "found": {
        "x": 557,
        "y": 1492,
        "width": 42,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 292,
      "y": 1565,
      "width": 50,
      "height": 55,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.373,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input box with a pointed right end; the parts list has 1 pk 7437",
      "found": {
        "x": 292,
        "y": 1552,
        "width": 38,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 2592,
      "y": 415,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.585,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 3 pk 7400: 2A, 6B, 8C",
      "found": {
        "x": 2589,
        "y": 409,
        "width": 41,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2503,
      "y": 594,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.33,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 3 pk 7400: 2A, 6B, 8C",
      "found": {
        "x": 2494,
        "y": 572,
        "width": 40,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 559,
      "y": 1642,
      "width": 51,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.563,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input box with a pointed right end; the parts list has 1 pk 7437",
      "found": {
        "x": 557,
        "y": 1655,
        "width": 51,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 3251,
      "y": 793,
      "width": 38,
      "height": 124,
      "kind": "gate",
      "gate": "nor",
      "code": "4C",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.459,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X, four inputs and a fifth input from below (NOR with strobe); the parts list has 1 pk 7425",
      "found": {
        "x": 3252,
        "y": 816,
        "width": 35,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 1633,
      "y": 1118,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "19B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.352,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the drawing has three such positions (2B, 10D, 19B), the parts list has 2 pk 7402",
      "found": {
        "x": 1615,
        "y": 1113,
        "width": 45,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2087,
      "y": 771,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.668,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); three of the four are marked S; the parts list has 1 pk 74S00",
      "found": {
        "x": 2089,
        "y": 763,
        "width": 33,
        "height": 79
      }
    },
    {
      "source": 1,
      "x": 1296,
      "y": 692,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.574,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 3 pk 7400: 2A, 6B, 8C",
      "found": {
        "x": 1296,
        "y": 689,
        "width": 35,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2508,
      "y": 826,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.473,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 2509,
        "y": 825,
        "width": 35,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 402,
      "y": 447,
      "width": 34,
      "height": 125,
      "kind": "gate",
      "gate": "nand",
      "code": "14B",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0.484,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input box whose top line is drawn out past the box, unlike the plain four-input boxes 6A and 4B; no type written; the parts list has 1 pk 7413 and 2 pk 7420, so this one is stored as 7413",
      "found": {
        "x": 403,
        "y": 470,
        "width": 31,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 2692,
      "y": 1283,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.458,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 3 pk 7400: 2A, 6B, 8C",
      "found": {
        "x": 2694,
        "y": 1293,
        "width": 40,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1778,
      "y": 465,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.538,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 1780,
        "y": 466,
        "width": 36,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2302,
      "y": 2179,
      "width": 42,
      "height": 54,
      "kind": "gate",
      "gate": "nor",
      "code": "2C",
      "score": 0.315,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a pin number and a piece of the box of gate 19C found as a gate"
    },
    {
      "source": 1,
      "x": 2199,
      "y": 2039,
      "width": 47,
      "height": 48,
      "kind": "gate",
      "gate": "nand",
      "code": "1C",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a pin number and the top of gate 10A found as a gate; the gate has its own box"
    },
    {
      "source": 1,
      "x": 2086,
      "y": 202,
      "width": 46,
      "height": 49,
      "kind": "gate",
      "gate": "or",
      "score": 0.438,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a pin number and a wire end beside gate 6A found as a gate"
    },
    {
      "source": 1,
      "x": 211,
      "y": 2298,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.537,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 213,
        "y": 2298,
        "width": 35,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 437,
      "y": 1128,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.447,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 3 pk 7400: 2A, 6B, 8C",
      "found": {
        "x": 436,
        "y": 1132,
        "width": 37,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2738,
      "y": 219,
      "width": 35,
      "height": 127,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "74S20",
      "readBy": "a person, 2026-12-24",
      "score": 0.49,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain four-input box (NAND) marked S; the parts list has 1 pk 74S20",
      "found": {
        "x": 2743,
        "y": 259,
        "width": 37,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1298,
      "y": 972,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 3 pk 7400: 2A, 6B, 8C",
      "found": {
        "x": 1290,
        "y": 959,
        "width": 40,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 209,
      "y": 2151,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.409,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND), pins 13, 12 and 11; the position written in the box is not clear (it looks like 1 over D), so the code is left empty; type from the symbol",
      "found": {
        "x": 207,
        "y": 2156,
        "width": 37,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1084,
      "y": 203,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.445,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 3 pk 7400: 2A, 6B, 8C",
      "found": {
        "x": 1085,
        "y": 207,
        "width": 34,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1779,
      "y": 555,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.618,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 1782,
        "y": 555,
        "width": 34,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2383,
      "y": 1433,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.583,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 2386,
        "y": 1435,
        "width": 33,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1305,
      "y": 2259,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.55,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 1307,
        "y": 2260,
        "width": 33,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 439,
      "y": 1482,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.581,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 442,
        "y": 1484,
        "width": 34,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1696,
      "y": 1529,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.531,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 1699,
        "y": 1531,
        "width": 32,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2078,
      "y": 506,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.502,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 2078,
        "y": 513,
        "width": 39,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 553,
      "y": 964,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.486,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 556,
        "y": 968,
        "width": 36,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1303,
      "y": 1659,
      "width": 34,
      "height": 72,
      "kind": "gate",
      "gate": "not",
      "code": "2C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.56,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 1305,
        "y": 1669,
        "width": 34,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 518,
      "y": 223,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.617,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 521,
        "y": 227,
        "width": 35,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1302,
      "y": 1547,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "2C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.657,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 1305,
        "y": 1551,
        "width": 35,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1240,
      "y": 1341,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "19B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.616,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the drawing has three such positions (2B, 10D, 19B), the parts list has 2 pk 7402",
      "found": {
        "x": 1243,
        "y": 1342,
        "width": 30,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1360,
      "y": 1340,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.583,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 1362,
        "y": 1346,
        "width": 39,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 518,
      "y": 343,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.594,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 521,
        "y": 346,
        "width": 34,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 3040,
      "y": 263,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "2C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.577,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 3043,
        "y": 270,
        "width": 38,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2811,
      "y": 1267,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.552,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the drawing has three such positions (2B, 10D, 19B), the parts list has 2 pk 7402",
      "found": {
        "x": 2815,
        "y": 1266,
        "width": 30,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 3041,
      "y": 353,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.419,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 3 pk 7400: 2A, 6B, 8C",
      "found": {
        "x": 3043,
        "y": 355,
        "width": 30,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 440,
      "y": 1659,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.602,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 443,
        "y": 1665,
        "width": 37,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2210,
      "y": 2057,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.38,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); three of the four are marked S; the parts list has 1 pk 74S00",
      "found": {
        "x": 2211,
        "y": 2064,
        "width": 35,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2593,
      "y": 535,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.606,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 2595,
        "y": 542,
        "width": 37,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 2784,
      "y": 1476,
      "width": 37,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.586,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 2787,
        "y": 1482,
        "width": 37,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 2724,
      "y": 1581,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.581,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 2726,
        "y": 1586,
        "width": 37,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 1698,
      "y": 1707,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.649,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the drawing has three such positions (2B, 10D, 19B), the parts list has 2 pk 7402",
      "found": {
        "x": 1701,
        "y": 1710,
        "width": 32,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1126,
      "y": 1905,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "2B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.568,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the drawing has three such positions (2B, 10D, 19B), the parts list has 2 pk 7402",
      "found": {
        "x": 1129,
        "y": 1910,
        "width": 32,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1776,
      "y": 193,
      "width": 37,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.634,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 2C, 4A, 12C, 16B",
      "found": {
        "x": 1779,
        "y": 206,
        "width": 37,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 1245,
      "y": 1800,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "2B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.669,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the drawing has three such positions (2B, 10D, 19B), the parts list has 2 pk 7402",
      "found": {
        "x": 1248,
        "y": 1804,
        "width": 28,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1410,
      "y": 1608,
      "width": 33,
      "height": 35,
      "kind": "gate",
      "gate": "not",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the diode 1N4151 found as a gate"
    },
    {
      "source": 1,
      "x": 1292,
      "y": 217,
      "width": 35,
      "height": 125,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.378,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain four-input box (NAND); no type written; the parts list has 2 pk 7420 for the two plain four-input positions 6A and 4B",
      "found": {
        "x": 1299,
        "y": 251,
        "width": 28,
        "height": 40
      }
    },
    {
      "source": 1,
      "x": 2475,
      "y": 616,
      "width": 29,
      "height": 27,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a pin number beside gate 2A found as a gate"
    },
    {
      "source": 1,
      "x": 2209,
      "y": 858,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "code": "6D",
      "type": "74S74",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the flip-flop package 6D, written 74S74"
    },
    {
      "source": 1,
      "x": 771,
      "y": 2012,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "code": "18A",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the flip-flop package 18A, written 7474; the parts list has 2 pk 7474: 16C, 18A"
    },
    {
      "source": 1,
      "x": 2204,
      "y": 1318,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "code": "12D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 12D, written 123; the parts list has 1 pk 74123"
    },
    {
      "source": 1,
      "x": 1026,
      "y": 427,
      "width": 34,
      "height": 95,
      "kind": "gate",
      "code": "8A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; plain three-input box (NAND); the drawing has three such positions (8A, 10B, 19C), the parts list has 2 pk 7410"
    },
    {
      "source": 1,
      "x": 401,
      "y": 210,
      "width": 33,
      "height": 95,
      "kind": "gate",
      "code": "10B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; plain three-input box (NAND); the drawing has three such positions (8A, 10B, 19C), the parts list has 2 pk 7410"
    },
    {
      "source": 1,
      "x": 2691,
      "y": 1167,
      "width": 33,
      "height": 93,
      "kind": "gate",
      "code": "10B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; plain three-input box (NAND); the drawing has three such positions (8A, 10B, 19C), the parts list has 2 pk 7410"
    },
    {
      "source": 1,
      "x": 2331,
      "y": 2129,
      "width": 33,
      "height": 97,
      "kind": "gate",
      "code": "19C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; plain three-input box (NAND); the drawing has three such positions (8A, 10B, 19C), the parts list has 2 pk 7410"
    },
    {
      "source": 1,
      "x": 2450,
      "y": 2218,
      "width": 34,
      "height": 96,
      "kind": "gate",
      "code": "19C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; plain three-input box (NAND); the drawing has three such positions (8A, 10B, 19C), the parts list has 2 pk 7410"
    },
    {
      "source": 1,
      "x": 3162,
      "y": 367,
      "width": 34,
      "height": 125,
      "kind": "gate",
      "code": "4B",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; plain four-input box (NAND); no type written; the parts list has 2 pk 7420 for the two plain four-input positions 6A and 4B"
    },
    {
      "source": 1,
      "x": 1516,
      "y": 1782,
      "width": 35,
      "height": 240,
      "kind": "gate",
      "code": "8B",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; plain eight-input box (NAND); the parts list has 2 pk 7430: 8B, 8D"
    },
    {
      "source": 1,
      "x": 416,
      "y": 2014,
      "width": 62,
      "height": 331,
      "kind": "gate",
      "code": "19D",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: and-or-invert; and-or-invert gate written S64; the parts list has 2 pk 74S64: 4D, 19D"
    }
  ]
}
