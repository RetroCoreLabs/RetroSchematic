{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 8,
    "modified": "2026-12-26T02:08:10Z"
  },
  "sheet": {
    "id": "2A28",
    "title": "INTERRUPT CONTROL",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 35
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list as printed: 5 pk 7400, 4 7402, 1 7403, 2 7404, 1 7408, 1 7410, 1 7420, 1 7430, 3 7432, 2 7450, 1 74S64, 6 7474, 1 74123, 1 74157, 2 74174, 1 74175, 1 8831, 2 9318, sum 36 pk. Beside it: \"1 stk. BECKMAN 4,7k\" and \"71 term.\".\nsheet 1: Types from the parts list (no type printed at these symbols): each symbol kind is drawn at as many positions as its list line has packs, and the printed pin numbers fit the chip file. Plain two-input box = 7400 at 9C, 11C, 5C, 19C, 15A (5); box with X = 7402 at 7B, 5B, 17A, 13C (4); two-input box with a double line at the output = 7403 at 1A (1); box with a triangle = 7404 at 3A, 9A (2); box with a triangle half = 7408 at 3B (1); three-input plain box = 7410 at 13A (1); four-input plain box = 7420 at 15B (1); eight-input plain box = 7430 at 19D (1); box with an X half and a triangle half = 7432 at 1B, 11B, 17C (3); two-by-two AND-OR box = 7450 at 3D, 5A (2); the four-group AND-OR box = 74S64 at 11A (1); the two one-shot boxes marked 19A = 74123 (1).\nsheet 1: 11A: the list line reads 74S64 with a handwritten S that looks like a 5. The pins drawn (1, 12, 13, 11 in one group, 10, 9 in the next, 4, 5, 6, 2, 3 in the last two, output 8) are the pins of the 74S64 file.\nsheet 1: The parts list line \"1 stk. BECKMAN 4,7k\" has no symbol with that name or value on the page. OPEN: what it is and where it sits. The one resistor with no value (at circle 75, OK) is written as R; nothing printed ties it to that list line.\nsheet 1: The count \"71 term.\" fits: 71 circled plug pins are drawn.\nsheet 1: The names printed at circles 10-55 are this card's own (IOERR 10, IB14 12, PFAIL 13, IB2 14, T3 15 ...), not the I/O bus names of nord10-io-card-backplane: no connector line.\nsheet 1: C-19A-1: the drawing prints \"100\" with no unit beside it; written as C.\nsheet 1: R-19C-1: no value printed. It goes from the OK line at circle 75 up to a bare bar.\nsheet 1: The MCL~ line at circle 47 goes on past 15C pin 1 to a diamond with the letter B beside it. OPEN: what the B stands for; no other B is on the page.\nsheet 1: A diamond on a line marks a signal whose name is used at other places on the page; it is not a part.\nsheet 1: 9D pin 6 and 9D pin 15's use: pin 6 is not drawn at 9D. The lines from 9D pins 7 and 9 cross the lines of 11D pins 6, 7 and 9 with no dot (compared in close-up with the dot at 11C pin 5): not joined.\nsheet 1: ID5 at 11D pin 2 is printed with an open ring as level digit, the other ID names with a filled dot; both are read as 0.\nsheet 1: The three clock lines (to 13D/17D, to 15D/7D, to 5D) each carry the name TRAIIC with level 0 at the bottom and join only the clock pins (3 and 11) with dots. The MCALL, IE, MPV, PF, Z, PRIV, IOERR, MOR lines and the \"1\" lines cross them with no dot (close-up): not joined.\nsheet 1: The other outputs of the 7474 halves (pins 6 and 8) are not drawn.\nsheet 1: 7A: each of the outputs 12, 4 and 7 is drawn back round the box to the first input of its own pair (14, 2, 5); the second inputs 13, 3, 6 come from the 9A inverters. The line from 3A pin 12 up to pin 1 crosses the two return loops below the box with no dot: not joined.\nsheet 1: C-3A-1 and C-3A-2 end on a ground symbol.\nsheet 1: 1D: outputs 15 and 11 are not drawn. 1C: pins 10 and 11 are not drawn; pins 2 and 14 carry the text GND, pins 7 and 9 are joined and go to a ground symbol. The line from 1C pin 13 up to the dot at pin 3 crosses the line of pin 5 with no dot: not joined.\nsheet 1: R-19A-1 (10k), R-19A-2 (33k) and R-19C-1 each end on a bare bar with no text: left open, not put on +5V.\nsheet 1: 19A: the outputs used are the ones marked 0 in the box (pins 4 and 12); the outputs marked 1 have no line and no pin number. Circles 83 and 85 have no name of their own: they sit on the STARTP and PSTR lines. 19A pin 9 goes to a ground symbol.\nsheet 1: A dashed frame is drawn round the lower left part of the page (it starts above the two 19A boxes and runs down past the MDRY gates to 13B and circle 60); the text in it says \"This part is only used on machines with paging system\". Which gates are inside was not followed gate by gate.\nsheet 1: The TR14 line down to 7B pins 2 and 3 crosses the 3B pin 8 line with no dot, and the 7B pin 1 line up to 5A pin 2 crosses it with no dot (close-up): not joined.\nsheet 1: 11A: the bracket from the dot at pin 1 goes down to pin 13; the SI line to pin 12 crosses that bracket with no dot (close-up). Pins 11 and 10 are joined by a bracket and come from 15A pin 6, which also goes to pin 4. Pins 2 and 3 are joined at CDIFF.\nsheet 1: The name SI with level 1 is printed at TWO different wires: at circle 35 (the line into 3A pin 11) and at the diamond on the output of 11C pin 11 (SI~ inverted again). They are kept apart and each is named after a pin (3A_11, 11C_11). The three inputs that only carry the name SI with level 1 (11C pin 10, 11A pin 12, 11A pin 5) are left open: the drawing does not say which of the two wires they are on. The diamond (the page's mark for a name used elsewhere) is on the 11C pin 11 wire and not at circle 35.\nsheet 1: The T3 line from circle 15 to 13A pin 13 crosses the bracket that joins 13A pins 1 and 2 with no dot: not joined.\nsheet 1: TRAIIC: the outputs of 13C pin 10 and 13C pin 4 are drawn joined at one dot, and both gates have all inputs on 13C pin 13: two gates in parallel on one line, as drawn.\nsheet 1: The TRA line from circle 69 crosses the TR5 line that runs down to 13C pin 11 with no dot: not joined.\nsheet 1: 17C pin 13: the name is TR3 and its level digit is a blot (a filled blob with a tail). It is read as 0: the 0 digits on this page are filled dots and the 1 digits are thin strokes, and the only other TR3 on the page is TR3 with level 0 at circle 95. Marked as worked out.\nsheet 1: 13B pin 2 (the D input of the half with pins 1-5) is a short line that ends in nothing: no name, no dot.\nsheet 1: 13B: the outputs 6 and 8 are not drawn. Circle 60 has no name of its own: it sits on the PGSKL line.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nPins drawn as unconnected stubs: 13B.2\nOPEN, pins not settled from the drawing (left out of every net): 11A.12 11A.5 11C.10 R-19A-1.2 R-19A-2.2 R-19C-1.2"
  },
  "parts": [
    {
      "ref": "7C",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1C",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1D",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15C",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19A",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11A",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3D",
      "type": "7450",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5A",
      "type": "7450",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1A",
      "type": "7403",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19D",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11B",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "7400",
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
      "ref": "17A",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17C",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15B",
      "type": "7420",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13D",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "17D",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15D",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "7474",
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
      "ref": "9D",
      "type": "9318",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "9318",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "C-19A-1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-19A-2",
      "type": "C",
      "value": "4.7NF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-3A-1",
      "type": "C",
      "value": "100PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-3A-2",
      "type": "C",
      "value": "100PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-19A-1",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-19A-2",
      "type": "R",
      "value": "33KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-19C-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-1B-1",
      "type": "R",
      "value": "820OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-3A-1",
      "type": "R",
      "value": "100OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-3A-2",
      "type": "R",
      "value": "100OHM",
      "confidence": "read",
      "page": "1"
    }
  ],
  "gates": [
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
      "id": "11C/6",
      "part": "11C",
      "kind": "nand",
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
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11C/3",
      "part": "11C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "11C/11",
      "part": "11C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "5C/8",
      "part": "5C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5C/6",
      "part": "5C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "19C/11",
      "part": "19C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "19C/6",
      "part": "19C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "19C/8",
      "part": "19C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "19C/3",
      "part": "19C",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "15A/11",
      "part": "15A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "15A/3",
      "part": "15A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "15A/6",
      "part": "15A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "7B/13",
      "part": "7B",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "7B/10",
      "part": "7B",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "7B/1",
      "part": "7B",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "5B/10",
      "part": "5B",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "5B/13",
      "part": "5B",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "5B/1",
      "part": "5B",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "5B/4",
      "part": "5B",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "17A/10",
      "part": "17A",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "17A/13",
      "part": "17A",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "17A/1",
      "part": "17A",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "13C/1",
      "part": "13C",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "13C/13",
      "part": "13C",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "13C/10",
      "part": "13C",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "13C/4",
      "part": "13C",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "1A/3",
      "part": "1A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "3A/6",
      "part": "3A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "3A/12",
      "part": "3A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "3A/2",
      "part": "3A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "3A/4",
      "part": "3A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "3A/10",
      "part": "3A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "9A/8",
      "part": "9A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "9A/12",
      "part": "9A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "9A/2",
      "part": "9A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "9A/10",
      "part": "9A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "9A/4",
      "part": "9A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "9A/6",
      "part": "9A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "3B/8",
      "part": "3B",
      "kind": "and",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3B/3",
      "part": "3B",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "3B/11",
      "part": "3B",
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "13A/12",
      "part": "13A",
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
      "id": "13A/8",
      "part": "13A",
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
      "id": "15B/8",
      "part": "15B",
      "kind": "nand",
      "inputs": [
        12,
        13,
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "15B/6",
      "part": "15B",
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
      "id": "19D/8",
      "part": "19D",
      "kind": "nand",
      "inputs": [
        1,
        2,
        3,
        4,
        6,
        5,
        11,
        12
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "1B/6",
      "part": "1B",
      "kind": "or",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "1B/3",
      "part": "1B",
      "kind": "or",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "1B/11",
      "part": "1B",
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "11B/3",
      "part": "11B",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "11B/11",
      "part": "11B",
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "11B/8",
      "part": "11B",
      "kind": "or",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "17C/8",
      "part": "17C",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "17C/6",
      "part": "17C",
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "17C/11",
      "part": "17C",
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "3D/8",
      "part": "3D",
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
      "id": "3D/6",
      "part": "3D",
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
      "id": "5A/6",
      "part": "5A",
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
      "id": "5A/8",
      "part": "5A",
      "kind": "and-or-invert",
      "inputs": [
        13,
        1,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11A/8",
      "part": "11A",
      "kind": "and-or-invert",
      "inputs": [
        1,
        12,
        13,
        11,
        10,
        9,
        4,
        5,
        6,
        2,
        3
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
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "15C.1",
          "confidence": "read"
        },
        {
          "at": "7C.1",
          "confidence": "read"
        },
        {
          "at": "1D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB1",
      "active": "high",
      "pins": [
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "15C.11",
          "confidence": "read"
        },
        {
          "at": "5C.9",
          "confidence": "read"
        },
        {
          "at": "5C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB2",
      "active": "high",
      "pins": [
        {
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "15C.4",
          "confidence": "read"
        },
        {
          "at": "3D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB3",
      "active": "high",
      "pins": [
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "15C.13",
          "confidence": "read"
        },
        {
          "at": "5C.4",
          "confidence": "read"
        },
        {
          "at": "5C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB4",
      "active": "high",
      "pins": [
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "15C.6",
          "confidence": "read"
        },
        {
          "at": "1D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB5",
      "active": "high",
      "pins": [
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "15C.3",
          "confidence": "read"
        },
        {
          "at": "1D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IE1",
      "active": "high",
      "pins": [
        {
          "at": "15C.10",
          "confidence": "read"
        },
        {
          "at": "13D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IE2",
      "active": "high",
      "pins": [
        {
          "at": "15C.5",
          "confidence": "read"
        },
        {
          "at": "13D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IE3",
      "active": "high",
      "pins": [
        {
          "at": "15C.12",
          "confidence": "read"
        },
        {
          "at": "17D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IE4",
      "active": "high",
      "pins": [
        {
          "at": "15C.7",
          "confidence": "read"
        },
        {
          "at": "17D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IE5",
      "active": "high",
      "pins": [
        {
          "at": "15C.2",
          "confidence": "read"
        },
        {
          "at": "15D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IEKL",
      "active": "high",
      "pins": [
        {
          "at": "15C.9",
          "confidence": "read"
        },
        {
          "at": "7C.9",
          "confidence": "read"
        },
        {
          "at": "17C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB6",
      "active": "high",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "7C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB7",
      "active": "high",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "7C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB8",
      "active": "high",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "7C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB9",
      "active": "high",
      "pins": [
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "7C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB10",
      "active": "high",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "7C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IE6",
      "active": "high",
      "pins": [
        {
          "at": "7C.10",
          "confidence": "read"
        },
        {
          "at": "15D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IE7",
      "active": "high",
      "pins": [
        {
          "at": "7C.12",
          "confidence": "read"
        },
        {
          "at": "7D.10",
          "confidence": "read"
        },
        {
          "at": "3B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IE8",
      "active": "high",
      "pins": [
        {
          "at": "7C.5",
          "confidence": "read"
        },
        {
          "at": "7D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IE9",
      "active": "high",
      "pins": [
        {
          "at": "7C.2",
          "confidence": "read"
        },
        {
          "at": "5D.10",
          "confidence": "read"
        },
        {
          "at": "3B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IE10",
      "active": "high",
      "pins": [
        {
          "at": "7C.7",
          "confidence": "read"
        },
        {
          "at": "5D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "9D.5",
          "confidence": "read"
        },
        {
          "at": "C-3A-1.2",
          "confidence": "read"
        },
        {
          "at": "1C.2",
          "confidence": "read"
        },
        {
          "at": "1C.7",
          "confidence": "read"
        },
        {
          "at": "1C.9",
          "confidence": "read"
        },
        {
          "at": "1C.14",
          "confidence": "read"
        },
        {
          "at": "19A.9",
          "confidence": "read"
        },
        {
          "at": "C-3A-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "9D.4",
          "confidence": "read"
        },
        {
          "at": "9D.3",
          "confidence": "read"
        },
        {
          "at": "9D.2",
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
          "at": "11D.10",
          "confidence": "read"
        },
        {
          "at": "13D.12",
          "confidence": "read"
        },
        {
          "at": "13D.2",
          "confidence": "read"
        },
        {
          "at": "17D.2",
          "confidence": "read"
        },
        {
          "at": "17D.12",
          "confidence": "read"
        },
        {
          "at": "15D.2",
          "confidence": "read"
        },
        {
          "at": "15D.12",
          "confidence": "read"
        },
        {
          "at": "7D.12",
          "confidence": "read"
        },
        {
          "at": "7D.2",
          "confidence": "read"
        },
        {
          "at": "5D.12",
          "confidence": "read"
        },
        {
          "at": "5D.2",
          "confidence": "read"
        },
        {
          "at": "19A.2",
          "confidence": "read"
        },
        {
          "at": "19A.3",
          "confidence": "read"
        },
        {
          "at": "13B.10",
          "confidence": "read"
        },
        {
          "at": "13B.13",
          "confidence": "read"
        },
        {
          "at": "13B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID10",
      "active": "low",
      "printed": "ID10~",
      "pins": [
        {
          "at": "9D.12",
          "confidence": "read"
        },
        {
          "at": "5D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID9",
      "active": "low",
      "printed": "ID9~",
      "pins": [
        {
          "at": "9D.11",
          "confidence": "read"
        },
        {
          "at": "5D.9",
          "confidence": "read"
        },
        {
          "at": "19D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID8",
      "active": "low",
      "printed": "ID8~",
      "pins": [
        {
          "at": "9D.10",
          "confidence": "read"
        },
        {
          "at": "7D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID7",
      "active": "low",
      "printed": "ID7~",
      "pins": [
        {
          "at": "11D.4",
          "confidence": "read"
        },
        {
          "at": "7D.9",
          "confidence": "read"
        },
        {
          "at": "19D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID6",
      "active": "low",
      "printed": "ID6~",
      "pins": [
        {
          "at": "11D.3",
          "confidence": "read"
        },
        {
          "at": "15D.9",
          "confidence": "read"
        },
        {
          "at": "19D.1",
          "confidence": "read"
        },
        {
          "at": "19D.2",
          "confidence": "read"
        },
        {
          "at": "19D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID5",
      "active": "low",
      "printed": "ID5~",
      "pins": [
        {
          "at": "11D.2",
          "confidence": "read"
        },
        {
          "at": "15D.5",
          "confidence": "read"
        },
        {
          "at": "9A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID4",
      "active": "low",
      "printed": "ID4~",
      "pins": [
        {
          "at": "11D.1",
          "confidence": "read"
        },
        {
          "at": "17D.9",
          "confidence": "read"
        },
        {
          "at": "11C.1",
          "confidence": "read"
        },
        {
          "at": "11C.2",
          "confidence": "read"
        },
        {
          "at": "19D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID3",
      "active": "low",
      "printed": "ID3~",
      "pins": [
        {
          "at": "11D.13",
          "confidence": "read"
        },
        {
          "at": "17D.5",
          "confidence": "read"
        },
        {
          "at": "19D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID2",
      "active": "low",
      "printed": "ID2~",
      "pins": [
        {
          "at": "11D.12",
          "confidence": "read"
        },
        {
          "at": "13D.5",
          "confidence": "read"
        },
        {
          "at": "19D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID1",
      "active": "low",
      "printed": "ID1~",
      "pins": [
        {
          "at": "11D.11",
          "confidence": "read"
        },
        {
          "at": "13D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_15",
      "active": "none",
      "pins": [
        {
          "at": "9D.15",
          "confidence": "read"
        },
        {
          "at": "11D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_14",
      "active": "none",
      "pins": [
        {
          "at": "9D.14",
          "confidence": "read"
        },
        {
          "at": "9C.12",
          "confidence": "read"
        },
        {
          "at": "9C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IIC3",
      "active": "high",
      "pins": [
        {
          "at": "9C.11",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_7",
      "active": "none",
      "pins": [
        {
          "at": "9D.7",
          "confidence": "read"
        },
        {
          "at": "9C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_7",
      "active": "none",
      "pins": [
        {
          "at": "11D.7",
          "confidence": "read"
        },
        {
          "at": "9C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IIC1",
      "active": "high",
      "pins": [
        {
          "at": "9C.6",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_6",
      "active": "none",
      "pins": [
        {
          "at": "11D.6",
          "confidence": "read"
        },
        {
          "at": "11C.4",
          "confidence": "read"
        },
        {
          "at": "11C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IIC2",
      "active": "high",
      "pins": [
        {
          "at": "11C.6",
          "confidence": "read"
        },
        {
          "at": "P.93",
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
          "at": "9C.10",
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
          "at": "9C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IIC0",
      "active": "high",
      "pins": [
        {
          "at": "9C.8",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_15",
      "active": "none",
      "pins": [
        {
          "at": "11D.15",
          "confidence": "read"
        },
        {
          "at": "11C.9",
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
          "at": "11C.8",
          "confidence": "read"
        },
        {
          "at": "P.25",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRAIIC",
      "active": "low",
      "printed": "TRAIIC~",
      "pins": [
        {
          "at": "13D.11",
          "confidence": "read"
        },
        {
          "at": "13D.3",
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
          "at": "15D.11",
          "confidence": "read"
        },
        {
          "at": "7D.11",
          "confidence": "read"
        },
        {
          "at": "7D.3",
          "confidence": "read"
        },
        {
          "at": "5D.11",
          "confidence": "read"
        },
        {
          "at": "5D.3",
          "confidence": "read"
        },
        {
          "at": "13C.10",
          "confidence": "read"
        },
        {
          "at": "13C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCALL",
      "active": "low",
      "printed": "MCALL~",
      "pins": [
        {
          "at": "13D.13",
          "confidence": "read"
        },
        {
          "at": "1D.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPV",
      "active": "low",
      "printed": "MPV~",
      "pins": [
        {
          "at": "13D.1",
          "confidence": "read"
        },
        {
          "at": "15B.8",
          "confidence": "read"
        },
        {
          "at": "11B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PF",
      "active": "low",
      "printed": "PF~",
      "pins": [
        {
          "at": "P.57",
          "confidence": "read"
        },
        {
          "at": "17D.1",
          "confidence": "read"
        },
        {
          "at": "11B.13",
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
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "17D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID4",
      "active": "high",
      "pins": [
        {
          "at": "11C.3",
          "confidence": "read"
        },
        {
          "at": "11A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID5",
      "active": "high",
      "pins": [
        {
          "at": "9A.8",
          "confidence": "read"
        },
        {
          "at": "7A.11",
          "confidence": "read"
        },
        {
          "at": "7A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "Z",
      "active": "low",
      "printed": "Z~",
      "pins": [
        {
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "15D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PRIV",
      "active": "low",
      "printed": "PRIV~",
      "pins": [
        {
          "at": "15D.13",
          "confidence": "read"
        },
        {
          "at": "5A.6",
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
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "7D.13",
          "confidence": "read"
        },
        {
          "at": "5B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PERR",
      "active": "low",
      "printed": "PERR~",
      "pins": [
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "7D.1",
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
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "5D.13",
          "confidence": "read"
        },
        {
          "at": "5B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PFAIL",
      "active": "low",
      "printed": "PFAIL~",
      "pins": [
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "R-1B-1.1",
          "confidence": "read"
        },
        {
          "at": "1B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-1B-1.2",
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
          "at": "1B.4",
          "confidence": "read"
        },
        {
          "at": "1B.11",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "11C.12",
          "confidence": "read"
        },
        {
          "at": "11C.13",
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
      "name": "1B_6",
      "active": "none",
      "pins": [
        {
          "at": "1B.6",
          "confidence": "read"
        },
        {
          "at": "5D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CYCL3",
      "active": "low",
      "printed": "CYCL3~",
      "pins": [
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "7A.15",
          "confidence": "read"
        },
        {
          "at": "3A.5",
          "confidence": "read"
        },
        {
          "at": "13B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CDIFF",
      "active": "high",
      "pins": [
        {
          "at": "7A.12",
          "confidence": "read"
        },
        {
          "at": "7A.14",
          "confidence": "read"
        },
        {
          "at": "11A.2",
          "confidence": "read"
        },
        {
          "at": "11A.3",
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
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "9A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_12",
      "active": "none",
      "pins": [
        {
          "at": "9A.12",
          "confidence": "read"
        },
        {
          "at": "7A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CID5",
      "active": "high",
      "pins": [
        {
          "at": "7A.9",
          "confidence": "read"
        },
        {
          "at": "11A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7A_4",
      "active": "none",
      "pins": [
        {
          "at": "7A.4",
          "confidence": "read"
        },
        {
          "at": "7A.2",
          "confidence": "read"
        },
        {
          "at": "9A.3",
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
          "at": "9A.4",
          "confidence": "read"
        },
        {
          "at": "P.39",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STOP",
      "active": "low",
      "printed": "STOP~",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "9A.1",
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
          "at": "7A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7A_7",
      "active": "none",
      "pins": [
        {
          "at": "7A.7",
          "confidence": "read"
        },
        {
          "at": "7A.5",
          "confidence": "read"
        },
        {
          "at": "9A.5",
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
          "at": "9A.6",
          "confidence": "read"
        },
        {
          "at": "P.40",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "COINC",
      "active": "low",
      "printed": "COINC~",
      "pins": [
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "9A.11",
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
          "at": "7A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_6",
      "active": "none",
      "pins": [
        {
          "at": "3A.6",
          "confidence": "read"
        },
        {
          "at": "R-3A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_13",
      "active": "none",
      "pins": [
        {
          "at": "R-3A-1.2",
          "confidence": "read"
        },
        {
          "at": "3A.13",
          "confidence": "read"
        },
        {
          "at": "C-3A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_12",
      "active": "none",
      "pins": [
        {
          "at": "3A.12",
          "confidence": "read"
        },
        {
          "at": "7A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB0",
      "active": "high",
      "pins": [
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "3D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ION",
      "active": "high",
      "pins": [
        {
          "at": "1D.7",
          "confidence": "read"
        },
        {
          "at": "3D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ION",
      "active": "low",
      "printed": "ION~",
      "pins": [
        {
          "at": "1D.6",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "1C.4",
          "confidence": "read"
        },
        {
          "at": "3D.9",
          "confidence": "read"
        },
        {
          "at": "11B.2",
          "confidence": "read"
        },
        {
          "at": "5B.8",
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
          "at": "1D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PON",
      "active": "high",
      "pins": [
        {
          "at": "1D.2",
          "confidence": "read"
        },
        {
          "at": "3D.2",
          "confidence": "read"
        },
        {
          "at": "15B.9",
          "confidence": "read"
        },
        {
          "at": "3B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PON",
      "active": "low",
      "printed": "PON~",
      "pins": [
        {
          "at": "1D.3",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "1C.6",
          "confidence": "read"
        },
        {
          "at": "3D.4",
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
          "at": "3D.5",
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
          "at": "1D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MOPC",
      "active": "high",
      "pins": [
        {
          "at": "1D.10",
          "confidence": "read"
        },
        {
          "at": "P.4",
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
          "at": "1D.9",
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
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "1C.1",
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
          "at": "1C.3",
          "confidence": "read"
        },
        {
          "at": "1C.13",
          "confidence": "read"
        },
        {
          "at": "P.16",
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
          "at": "1C.5",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "QCY3",
      "active": "low",
      "printed": "QCY3~",
      "pins": [
        {
          "at": "1C.12",
          "confidence": "read"
        },
        {
          "at": "13B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PGSE",
      "active": "low",
      "printed": "PGSE~",
      "pins": [
        {
          "at": "1C.15",
          "confidence": "read"
        },
        {
          "at": "17C.11",
          "confidence": "read"
        },
        {
          "at": "13B.3",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_14",
      "active": "none",
      "pins": [
        {
          "at": "19A.14",
          "confidence": "read"
        },
        {
          "at": "C-19A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_15",
      "active": "none",
      "pins": [
        {
          "at": "19A.15",
          "confidence": "read"
        },
        {
          "at": "C-19A-1.2",
          "confidence": "read"
        },
        {
          "at": "R-19A-1.1",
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
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "19A.1",
          "confidence": "read"
        },
        {
          "at": "15A.12",
          "confidence": "read"
        },
        {
          "at": "15A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STARTP",
      "active": "low",
      "printed": "STARTP~",
      "pins": [
        {
          "at": "19A.4",
          "confidence": "read"
        },
        {
          "at": "19A.10",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "11B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15A_11",
      "active": "none",
      "pins": [
        {
          "at": "15A.11",
          "confidence": "read"
        },
        {
          "at": "19A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_6",
      "active": "none",
      "pins": [
        {
          "at": "19A.6",
          "confidence": "read"
        },
        {
          "at": "C-19A-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_7",
      "active": "none",
      "pins": [
        {
          "at": "19A.7",
          "confidence": "read"
        },
        {
          "at": "C-19A-2.2",
          "confidence": "read"
        },
        {
          "at": "R-19A-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PSTR",
      "active": "low",
      "printed": "PSTR~",
      "pins": [
        {
          "at": "19A.12",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "15B.10",
          "confidence": "read"
        },
        {
          "at": "17A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OK",
      "active": "high",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "R-19C-1.1",
          "confidence": "read"
        },
        {
          "at": "19C.12",
          "confidence": "read"
        },
        {
          "at": "19C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OK",
      "active": "low",
      "printed": "OK~",
      "pins": [
        {
          "at": "19C.11",
          "confidence": "read"
        },
        {
          "at": "15B.13",
          "confidence": "read"
        },
        {
          "at": "15B.12",
          "confidence": "read"
        },
        {
          "at": "5B.5",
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
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "7B.12",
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
      "name": "PCR1",
      "active": "low",
      "printed": "PCR1~",
      "pins": [
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "3B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_8",
      "active": "none",
      "pins": [
        {
          "at": "3B.8",
          "confidence": "read"
        },
        {
          "at": "7B.11",
          "confidence": "read"
        },
        {
          "at": "5A.3",
          "confidence": "read"
        },
        {
          "at": "5A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7B_13",
      "active": "none",
      "pins": [
        {
          "at": "7B.13",
          "confidence": "read"
        },
        {
          "at": "7B.8",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRIO",
      "active": "low",
      "printed": "TRIO~",
      "pins": [
        {
          "at": "7B.10",
          "confidence": "read"
        },
        {
          "at": "P.58",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7B_1",
      "active": "none",
      "pins": [
        {
          "at": "7B.1",
          "confidence": "read"
        },
        {
          "at": "5A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PJMP",
      "active": "high",
      "pins": [
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "5A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE14",
      "active": "high",
      "pins": [
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "15A.1",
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
          "at": "13A.10",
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
          "at": "13A.11",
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
          "at": "13A.9",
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
          "at": "15A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IIE",
      "active": "low",
      "printed": "IIE~",
      "pins": [
        {
          "at": "15A.3",
          "confidence": "read"
        },
        {
          "at": "15A.4",
          "confidence": "read"
        },
        {
          "at": "15A.5",
          "confidence": "read"
        },
        {
          "at": "5B.9",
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
          "at": "11A.4",
          "confidence": "read"
        },
        {
          "at": "11A.11",
          "confidence": "read"
        },
        {
          "at": "11A.10",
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
          "at": "11A.1",
          "confidence": "read"
        },
        {
          "at": "11A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11A_8",
      "active": "none",
      "pins": [
        {
          "at": "11A.8",
          "confidence": "read"
        },
        {
          "at": "11B.1",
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
          "at": "11B.3",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_11",
      "active": "none",
      "pins": [
        {
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "3A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_10",
      "active": "none",
      "pins": [
        {
          "at": "3A.10",
          "confidence": "read"
        },
        {
          "at": "1B.12",
          "confidence": "read"
        },
        {
          "at": "1B.13",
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
        }
      ]
    },
    {
      "name": "T3",
      "active": "high",
      "pins": [
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "13A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PILKL",
      "active": "high",
      "pins": [
        {
          "at": "13A.12",
          "confidence": "read"
        },
        {
          "at": "P.66",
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
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "17C.9",
          "confidence": "read"
        },
        {
          "at": "19C.5",
          "confidence": "read"
        },
        {
          "at": "19C.10",
          "confidence": "read"
        },
        {
          "at": "15B.4",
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
          "at": "17C.10",
          "confidence": "read"
        },
        {
          "at": "17C.4",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        },
        {
          "at": "17A.8",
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
          "at": "17C.5",
          "confidence": "read"
        },
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "15B.5",
          "confidence": "read"
        },
        {
          "at": "13C.11",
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
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "19C.4",
          "confidence": "read"
        },
        {
          "at": "15B.1",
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
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "19C.9",
          "confidence": "read"
        },
        {
          "at": "15B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IS1",
      "active": "high",
      "pins": [
        {
          "at": "19C.6",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IS0",
      "active": "high",
      "pins": [
        {
          "at": "19C.8",
          "confidence": "read"
        },
        {
          "at": "P.68",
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
          "at": "19C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_1",
      "active": "none",
      "pins": [
        {
          "at": "13C.1",
          "confidence": "read"
        },
        {
          "at": "19C.1",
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
          "at": "19C.3",
          "confidence": "read"
        },
        {
          "at": "P.72",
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
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "13C.2",
          "confidence": "read"
        },
        {
          "at": "13C.3",
          "confidence": "read"
        },
        {
          "at": "13C.12",
          "confidence": "read"
        },
        {
          "at": "17C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_13",
      "active": "none",
      "pins": [
        {
          "at": "13C.13",
          "confidence": "read"
        },
        {
          "at": "13C.8",
          "confidence": "read"
        },
        {
          "at": "13C.9",
          "confidence": "read"
        },
        {
          "at": "13C.5",
          "confidence": "read"
        },
        {
          "at": "13C.6",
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
          "at": "3B.2",
          "confidence": "read"
        },
        {
          "at": "3B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_3",
      "active": "none",
      "pins": [
        {
          "at": "3B.3",
          "confidence": "read"
        },
        {
          "at": "5B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_13",
      "active": "none",
      "pins": [
        {
          "at": "5B.13",
          "confidence": "read"
        },
        {
          "at": "1B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_11",
      "active": "none",
      "pins": [
        {
          "at": "3B.11",
          "confidence": "read"
        },
        {
          "at": "5B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_1",
      "active": "none",
      "pins": [
        {
          "at": "5B.1",
          "confidence": "read"
        },
        {
          "at": "1B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_3",
      "active": "none",
      "pins": [
        {
          "at": "1B.3",
          "confidence": "read"
        },
        {
          "at": "1A.1",
          "confidence": "read"
        },
        {
          "at": "1A.2",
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
          "at": "1A.3",
          "confidence": "read"
        },
        {
          "at": "P.41",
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
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "17A.9",
          "confidence": "read"
        },
        {
          "at": "17C.13",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "TRRPCR",
      "active": "high",
      "pins": [
        {
          "at": "17A.10",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "3A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_2",
      "active": "none",
      "pins": [
        {
          "at": "3A.2",
          "confidence": "read"
        },
        {
          "at": "3A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_4",
      "active": "none",
      "pins": [
        {
          "at": "3A.4",
          "confidence": "read"
        },
        {
          "at": "R-3A-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5A_13",
      "active": "none",
      "pins": [
        {
          "at": "R-3A-2.2",
          "confidence": "read"
        },
        {
          "at": "C-3A-2.1",
          "confidence": "read"
        },
        {
          "at": "5A.13",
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
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "5A.1",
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
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "5B.6",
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
          "at": "5A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SHADOW",
      "active": "high",
      "pins": [
        {
          "at": "17A.13",
          "confidence": "read"
        },
        {
          "at": "17A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17A_1",
      "active": "none",
      "pins": [
        {
          "at": "17A.1",
          "confidence": "read"
        },
        {
          "at": "5A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WPCR",
      "active": "low",
      "printed": "WPCR~",
      "pins": [
        {
          "at": "5A.8",
          "confidence": "read"
        },
        {
          "at": "P.65",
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
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "17A.11",
          "confidence": "read"
        },
        {
          "at": "17A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PGSKL",
      "active": "high",
      "pins": [
        {
          "at": "13B.11",
          "confidence": "read"
        },
        {
          "at": "11B.8",
          "confidence": "read"
        },
        {
          "at": "P.60",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11B_11",
      "active": "none",
      "pins": [
        {
          "at": "11B.11",
          "confidence": "read"
        },
        {
          "at": "13B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_5",
      "active": "none",
      "pins": [
        {
          "at": "13B.5",
          "confidence": "read"
        },
        {
          "at": "11B.10",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1028",
    "title": "INTERRUPT CONTROL",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "1028-interrupt-control-files/sources/2A28-p35.png",
      "title": "2A28 INTERRUPT CONTROL (book page 35)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 35,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "INTERRUPT CONTROL",
      "source": 1,
      "sheetNumber": "2A28"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 371,
      "y": 732,
      "width": 94,
      "height": 367,
      "kind": "chip",
      "ref": "7C",
      "by": "tool",
      "score": 0.782
    },
    {
      "source": 1,
      "x": 3058,
      "y": 900,
      "width": 94,
      "height": 335,
      "kind": "chip",
      "ref": "1C",
      "by": "tool",
      "score": 0.6
    },
    {
      "source": 1,
      "x": 2875,
      "y": 211,
      "width": 95,
      "height": 366,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0.842
    },
    {
      "source": 1,
      "x": 2639,
      "y": 902,
      "width": 94,
      "height": 366,
      "kind": "chip",
      "ref": "1D",
      "by": "tool",
      "score": 0.605
    },
    {
      "source": 1,
      "x": 369,
      "y": 222,
      "width": 95,
      "height": 366,
      "kind": "chip",
      "ref": "15C",
      "by": "tool",
      "score": 0.8
    },
    {
      "source": 1,
      "x": 374,
      "y": 1272,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "ref": "19A",
      "by": "tool",
      "score": 0.302
    },
    {
      "source": 1,
      "x": 703,
      "y": 1269,
      "width": 94,
      "height": 186,
      "kind": "chip",
      "ref": "19A",
      "by": "tool",
      "score": 0.472
    },
    {
      "source": 1,
      "x": 2018,
      "y": 2094,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "ref": "13B",
      "by": "tool",
      "score": 0.316
    },
    {
      "source": 1,
      "x": 1422,
      "y": 2154,
      "width": 95,
      "height": 187,
      "kind": "chip",
      "ref": "13B",
      "by": "tool",
      "score": 0.464
    },
    {
      "source": 1,
      "x": 1926,
      "y": 1517,
      "width": 64,
      "height": 332,
      "kind": "gate",
      "ref": "11A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.795
    },
    {
      "source": 1,
      "x": 2459,
      "y": 978,
      "width": 65,
      "height": 127,
      "kind": "gate",
      "ref": "3D",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.337
    },
    {
      "source": 1,
      "x": 2459,
      "y": 813,
      "width": 65,
      "height": 127,
      "kind": "gate",
      "ref": "3D",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.578
    },
    {
      "source": 1,
      "x": 975,
      "y": 2113,
      "width": 64,
      "height": 125,
      "kind": "gate",
      "ref": "5A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.576
    },
    {
      "source": 1,
      "x": 1241,
      "y": 1505,
      "width": 63,
      "height": 125,
      "kind": "gate",
      "ref": "5A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.517
    },
    {
      "source": 1,
      "x": 943,
      "y": 1774,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "ref": "3B",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.415
    },
    {
      "source": 1,
      "x": 945,
      "y": 1878,
      "width": 62,
      "height": 68,
      "kind": "gate",
      "ref": "3B",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.426
    },
    {
      "source": 1,
      "x": 973,
      "y": 1521,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "ref": "3B",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.393
    },
    {
      "source": 1,
      "x": 1420,
      "y": 1846,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "1A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.363
    },
    {
      "source": 1,
      "x": 2130,
      "y": 663,
      "width": 63,
      "height": 68,
      "kind": "gate",
      "ref": "1B",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.473
    },
    {
      "source": 1,
      "x": 2014,
      "y": 1353,
      "width": 65,
      "height": 66,
      "kind": "gate",
      "ref": "1B",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.354
    },
    {
      "source": 1,
      "x": 1242,
      "y": 1832,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "ref": "1B",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.38
    },
    {
      "source": 1,
      "x": 1687,
      "y": 1414,
      "width": 34,
      "height": 244,
      "kind": "gate",
      "ref": "19D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.535
    },
    {
      "source": 1,
      "x": 1928,
      "y": 2005,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "ref": "11B",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.417
    },
    {
      "source": 1,
      "x": 2227,
      "y": 2108,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "ref": "11B",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.415
    },
    {
      "source": 1,
      "x": 2105,
      "y": 1664,
      "width": 62,
      "height": 66,
      "kind": "gate",
      "ref": "11B",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.475
    },
    {
      "source": 1,
      "x": 2280,
      "y": 889,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "5C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.357
    },
    {
      "source": 1,
      "x": 2280,
      "y": 1055,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "5C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.312
    },
    {
      "source": 1,
      "x": 1027,
      "y": 219,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "9C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.328
    },
    {
      "source": 1,
      "x": 1028,
      "y": 804,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "ref": "9C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.309
    },
    {
      "source": 1,
      "x": 1028,
      "y": 715,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "9C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.524
    },
    {
      "source": 1,
      "x": 436,
      "y": 1924,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "17A",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.423
    },
    {
      "source": 1,
      "x": 679,
      "y": 2248,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "ref": "17A",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.574
    },
    {
      "source": 1,
      "x": 1421,
      "y": 2005,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "ref": "17A",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.524
    },
    {
      "source": 1,
      "x": 2552,
      "y": 1382,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "17C",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.478
    },
    {
      "source": 1,
      "x": 2552,
      "y": 1291,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "ref": "17C",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.434
    },
    {
      "source": 1,
      "x": 1869,
      "y": 2153,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "ref": "17C",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1240,
      "y": 1387,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "7B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.348
    },
    {
      "source": 1,
      "x": 1092,
      "y": 1596,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "7B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.369
    },
    {
      "source": 1,
      "x": 1121,
      "y": 1402,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "7B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.681
    },
    {
      "source": 1,
      "x": 2163,
      "y": 1278,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "11C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.434
    },
    {
      "source": 1,
      "x": 1027,
      "y": 623,
      "width": 35,
      "height": 69,
      "kind": "gate",
      "ref": "11C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.514
    },
    {
      "source": 1,
      "x": 1686,
      "y": 1310,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "11C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.363
    },
    {
      "source": 1,
      "x": 909,
      "y": 925,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "11C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.651
    },
    {
      "source": 1,
      "x": 434,
      "y": 1539,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "15A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.403
    },
    {
      "source": 1,
      "x": 1688,
      "y": 1681,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "15A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.325
    },
    {
      "source": 1,
      "x": 1569,
      "y": 1681,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "15A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.317
    },
    {
      "source": 1,
      "x": 3123,
      "y": 1794,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "13C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.338
    },
    {
      "source": 1,
      "x": 2972,
      "y": 1736,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "13C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.542
    },
    {
      "source": 1,
      "x": 3123,
      "y": 1877,
      "width": 33,
      "height": 71,
      "kind": "gate",
      "ref": "13C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.713
    },
    {
      "source": 1,
      "x": 2973,
      "y": 1839,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "13C",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.53
    },
    {
      "source": 1,
      "x": 2972,
      "y": 1572,
      "width": 35,
      "height": 125,
      "kind": "gate",
      "ref": "15B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.389
    },
    {
      "source": 1,
      "x": 585,
      "y": 1686,
      "width": 35,
      "height": 126,
      "kind": "gate",
      "ref": "15B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.458
    },
    {
      "source": 1,
      "x": 435,
      "y": 1703,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "19C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.411
    },
    {
      "source": 1,
      "x": 3122,
      "y": 1467,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "19C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.367
    },
    {
      "source": 1,
      "x": 3121,
      "y": 1378,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "19C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.404
    },
    {
      "source": 1,
      "x": 3122,
      "y": 1615,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "19C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.347
    },
    {
      "source": 1,
      "x": 676,
      "y": 2012,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "ref": "3A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.504
    },
    {
      "source": 1,
      "x": 2815,
      "y": 661,
      "width": 37,
      "height": 67,
      "kind": "gate",
      "ref": "3A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.509
    },
    {
      "source": 1,
      "x": 557,
      "y": 2012,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "ref": "3A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.602
    },
    {
      "source": 1,
      "x": 2637,
      "y": 662,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "3A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.636
    },
    {
      "source": 1,
      "x": 1895,
      "y": 1369,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "3A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.538
    },
    {
      "source": 1,
      "x": 1094,
      "y": 1921,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "5B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.303
    },
    {
      "source": 1,
      "x": 678,
      "y": 2155,
      "width": 34,
      "height": 70,
      "kind": "gate",
      "ref": "5B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.614
    },
    {
      "source": 1,
      "x": 1093,
      "y": 1819,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "5B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.614
    },
    {
      "source": 1,
      "x": 744,
      "y": 1839,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "5B",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.537
    },
    {
      "source": 1,
      "x": 1419,
      "y": 1682,
      "width": 35,
      "height": 96,
      "kind": "gate",
      "ref": "13A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.318
    },
    {
      "source": 1,
      "x": 2163,
      "y": 1427,
      "width": 35,
      "height": 96,
      "kind": "gate",
      "ref": "13A",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2725,
      "y": 421,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "9A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.6
    },
    {
      "source": 1,
      "x": 2068,
      "y": 96,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "9A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.518
    },
    {
      "source": 1,
      "x": 3085,
      "y": 404,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "9A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.484
    },
    {
      "source": 1,
      "x": 3084,
      "y": 494,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "9A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.571
    },
    {
      "source": 1,
      "x": 2724,
      "y": 241,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "ref": "9A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.545
    },
    {
      "source": 1,
      "x": 2724,
      "y": 510,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "9A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.581
    },
    {
      "source": 1,
      "x": 1533,
      "y": 216,
      "width": 95,
      "height": 186,
      "kind": "chip",
      "ref": "13D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1534,
      "y": 485,
      "width": 94,
      "height": 189,
      "kind": "chip",
      "ref": "13D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1535,
      "y": 757,
      "width": 94,
      "height": 188,
      "kind": "chip",
      "ref": "17D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1536,
      "y": 1027,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "17D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1891,
      "y": 215,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "15D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1892,
      "y": 484,
      "width": 93,
      "height": 188,
      "kind": "chip",
      "ref": "15D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2248,
      "y": 213,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "5D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2248,
      "y": 482,
      "width": 94,
      "height": 188,
      "kind": "chip",
      "ref": "5D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1893,
      "y": 755,
      "width": 93,
      "height": 188,
      "kind": "chip",
      "ref": "7D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1894,
      "y": 1025,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "7D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 817,
      "y": 219,
      "width": 95,
      "height": 276,
      "kind": "chip",
      "ref": "9D",
      "by": "tool",
      "score": 0.815
    },
    {
      "source": 1,
      "x": 819,
      "y": 578,
      "width": 93,
      "height": 280,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0.698
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 35,
        "sheetNumber": "2A28",
        "revision": "1028",
        "title": "INTERRUPT CONTROL",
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
      "x": 371,
      "y": 732,
      "width": 94,
      "height": 367,
      "kind": "chip",
      "code": "7C",
      "type": "74174",
      "score": 0.782,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74174",
      "found": {
        "x": 372,
        "y": 673,
        "width": 92,
        "height": 459
      }
    },
    {
      "source": 1,
      "x": 3058,
      "y": 900,
      "width": 94,
      "height": 335,
      "kind": "chip",
      "code": "1C",
      "type": "8831",
      "score": 0.6,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8831",
      "found": {
        "x": 3057,
        "y": 857,
        "width": 91,
        "height": 417
      }
    },
    {
      "source": 1,
      "x": 2875,
      "y": 211,
      "width": 95,
      "height": 366,
      "kind": "chip",
      "code": "7A",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.842,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74157",
      "found": {
        "x": 2880,
        "y": 187,
        "width": 85,
        "height": 439
      }
    },
    {
      "source": 1,
      "x": 2639,
      "y": 902,
      "width": 94,
      "height": 366,
      "kind": "chip",
      "code": "1D",
      "type": "74175",
      "score": 0.605,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74175",
      "found": {
        "x": 2642,
        "y": 870,
        "width": 89,
        "height": 401
      }
    },
    {
      "source": 1,
      "x": 369,
      "y": 222,
      "width": 95,
      "height": 366,
      "kind": "chip",
      "code": "15C",
      "type": "74174",
      "readBy": "a person, 2026-12-24",
      "score": 0.8,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74174",
      "found": {
        "x": 376,
        "y": 190,
        "width": 85,
        "height": 392
      }
    },
    {
      "source": 1,
      "x": 817,
      "y": 219,
      "width": 95,
      "height": 276,
      "kind": "chip",
      "code": "9D",
      "readBy": "a person, 2026-12-24",
      "score": 0.815,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 9318; no catalogue file for 9318, type left empty",
      "found": {
        "x": 820,
        "y": 189,
        "width": 85,
        "height": 331
      }
    },
    {
      "source": 1,
      "x": 819,
      "y": 578,
      "width": 93,
      "height": 280,
      "kind": "chip",
      "code": "11D",
      "score": 0.698,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 9318; no catalogue file for 9318, type left empty",
      "found": {
        "x": 819,
        "y": 569,
        "width": 86,
        "height": 298
      }
    },
    {
      "source": 1,
      "x": 374,
      "y": 1272,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "code": "19A",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the one-shot 19A; no type in the box; the parts list has 1 pk 74123",
      "found": {
        "x": 376,
        "y": 1224,
        "width": 91,
        "height": 276
      }
    },
    {
      "source": 1,
      "x": 703,
      "y": 1269,
      "width": 94,
      "height": 186,
      "kind": "chip",
      "code": "19A",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.472,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the one-shot 19A; no type in the box; the parts list has 1 pk 74123",
      "found": {
        "x": 706,
        "y": 1241,
        "width": 88,
        "height": 267
      }
    },
    {
      "source": 1,
      "x": 2018,
      "y": 2094,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "code": "13B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 13B, written 7474; the parts list has 6 pk 7474: 13D, 17D, 15D, 5D, 7D, 13B",
      "found": {
        "x": 2018,
        "y": 2075,
        "width": 89,
        "height": 247
      }
    },
    {
      "source": 1,
      "x": 1422,
      "y": 2154,
      "width": 95,
      "height": 187,
      "kind": "chip",
      "code": "13B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.464,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 13B, written 7474; the parts list has 6 pk 7474: 13D, 17D, 15D, 5D, 7D, 13B",
      "found": {
        "x": 1428,
        "y": 2149,
        "width": 84,
        "height": 218
      }
    },
    {
      "source": 1,
      "x": 1898,
      "y": 764,
      "width": 87,
      "height": 205,
      "kind": "gate",
      "gate": "other",
      "code": "7D",
      "score": 0.366,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "flip-flop half 7D found as a gate; it has its own chip box"
    },
    {
      "source": 1,
      "x": 1926,
      "y": 1517,
      "width": 64,
      "height": 332,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "11A",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.795,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "and-or-invert block; the parts list has 1 pk 74S64",
      "found": {
        "x": 1930,
        "y": 1587,
        "width": 57,
        "height": 190
      }
    },
    {
      "source": 1,
      "x": 2459,
      "y": 978,
      "width": 65,
      "height": 127,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "3D",
      "type": "7450",
      "readBy": "a person, 2026-12-24",
      "score": 0.337,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "and-or-invert gate with two two-input AND groups; the parts list has 2 pk 7450: 3D, 5A",
      "found": {
        "x": 2456,
        "y": 972,
        "width": 52,
        "height": 146
      }
    },
    {
      "source": 1,
      "x": 2459,
      "y": 813,
      "width": 65,
      "height": 127,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "3D",
      "type": "7450",
      "readBy": "a person, 2026-12-24",
      "score": 0.578,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "and-or-invert gate with two two-input AND groups; the parts list has 2 pk 7450: 3D, 5A",
      "found": {
        "x": 2456,
        "y": 815,
        "width": 51,
        "height": 134
      }
    },
    {
      "source": 1,
      "x": 975,
      "y": 2113,
      "width": 64,
      "height": 125,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "5A",
      "type": "7450",
      "readBy": "a person, 2026-12-24",
      "score": 0.576,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "and-or-invert gate with two two-input AND groups; the parts list has 2 pk 7450: 3D, 5A",
      "found": {
        "x": 974,
        "y": 2126,
        "width": 48,
        "height": 111
      }
    },
    {
      "source": 1,
      "x": 943,
      "y": 1774,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "3B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.415,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle half (AND); the parts list has 1 pk 7408; three of its four gates are drawn",
      "found": {
        "x": 945,
        "y": 1766,
        "width": 64,
        "height": 79
      }
    },
    {
      "source": 1,
      "x": 1420,
      "y": 1846,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "type": "7403",
      "readBy": "a person, 2026-12-24",
      "score": 0.363,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a double line (NAND with open-collector output); the parts list has 1 pk 7403; one of its four gates is drawn",
      "found": {
        "x": 1400,
        "y": 1828,
        "width": 52,
        "height": 85
      }
    },
    {
      "source": 1,
      "x": 945,
      "y": 1878,
      "width": 62,
      "height": 68,
      "kind": "gate",
      "gate": "and",
      "code": "3B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.426,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle half (AND); the parts list has 1 pk 7408; three of its four gates are drawn",
      "found": {
        "x": 948,
        "y": 1872,
        "width": 58,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 973,
      "y": 1521,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "3B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.393,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle half (AND); the parts list has 1 pk 7408; three of its four gates are drawn",
      "found": {
        "x": 975,
        "y": 1518,
        "width": 60,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1241,
      "y": 1505,
      "width": 63,
      "height": 125,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "5A",
      "type": "7450",
      "readBy": "a person, 2026-12-24",
      "score": 0.517,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "and-or-invert gate with two two-input AND groups; the parts list has 2 pk 7450: 3D, 5A",
      "found": {
        "x": 1240,
        "y": 1521,
        "width": 43,
        "height": 96
      }
    },
    {
      "source": 1,
      "x": 2130,
      "y": 663,
      "width": 63,
      "height": 68,
      "kind": "gate",
      "gate": "or",
      "code": "1B",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.473,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 3 pk 7432: 1B, 11B, 17C; three of the four gates of 1B are drawn",
      "found": {
        "x": 2132,
        "y": 665,
        "width": 62,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1687,
      "y": 1414,
      "width": 34,
      "height": 244,
      "kind": "gate",
      "gate": "nand",
      "code": "19D",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.535,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "eight-input plain box (NAND); the parts list has 1 pk 7430",
      "found": {
        "x": 1688,
        "y": 1478,
        "width": 35,
        "height": 113
      }
    },
    {
      "source": 1,
      "x": 1928,
      "y": 2005,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "11B",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.417,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 3 pk 7432: 1B, 11B, 17C; three of the four gates of 11B are drawn",
      "found": {
        "x": 1933,
        "y": 2001,
        "width": 58,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2280,
      "y": 889,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "5C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.357,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 5 pk 7400: 9C, 11C, 5C, 19C, 15A; two of the four gates of 5C are drawn",
      "found": {
        "x": 2265,
        "y": 856,
        "width": 51,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 1027,
      "y": 219,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "9C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 5 pk 7400: 9C, 11C, 5C, 19C, 15A; three of the four gates of 9C are drawn",
      "found": {
        "x": 1009,
        "y": 207,
        "width": 50,
        "height": 77
      }
    },
    {
      "source": 1,
      "x": 2014,
      "y": 1353,
      "width": 65,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "1B",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.354,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 3 pk 7432: 1B, 11B, 17C; three of the four gates of 1B are drawn",
      "found": {
        "x": 2020,
        "y": 1354,
        "width": 60,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 436,
      "y": 1924,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "17A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.423,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 4 pk 7402: 7B, 5B, 17A, 13C; three of the four gates of 17A are drawn",
      "found": {
        "x": 416,
        "y": 1914,
        "width": 52,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 2552,
      "y": 1382,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "17C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.478,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 3 pk 7432: 1B, 11B, 17C; three of the four gates of 17C are drawn",
      "found": {
        "x": 2556,
        "y": 1383,
        "width": 60,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2552,
      "y": 1291,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "17C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.434,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 3 pk 7432: 1B, 11B, 17C; three of the four gates of 17C are drawn",
      "found": {
        "x": 2557,
        "y": 1290,
        "width": 58,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1240,
      "y": 1387,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "7B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.348,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 4 pk 7402: 7B, 5B, 17A, 13C; three of the four gates of 7B are drawn",
      "found": {
        "x": 1220,
        "y": 1377,
        "width": 53,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2227,
      "y": 2108,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "11B",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.415,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 3 pk 7432: 1B, 11B, 17C; three of the four gates of 11B are drawn",
      "found": {
        "x": 2226,
        "y": 2111,
        "width": 55,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2280,
      "y": 1055,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "5C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 5 pk 7400: 9C, 11C, 5C, 19C, 15A; two of the four gates of 5C are drawn",
      "found": {
        "x": 2255,
        "y": 1046,
        "width": 53,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2105,
      "y": 1664,
      "width": 62,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "11B",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.475,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 3 pk 7432: 1B, 11B, 17C; three of the four gates of 11B are drawn",
      "found": {
        "x": 2109,
        "y": 1666,
        "width": 58,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1242,
      "y": 1832,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "1B",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.38,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 3 pk 7432: 1B, 11B, 17C; three of the four gates of 1B are drawn",
      "found": {
        "x": 1246,
        "y": 1834,
        "width": 56,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1092,
      "y": 1596,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "7B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.369,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 4 pk 7402: 7B, 5B, 17A, 13C; three of the four gates of 7B are drawn",
      "found": {
        "x": 1071,
        "y": 1592,
        "width": 54,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2163,
      "y": 1278,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.434,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 5 pk 7400: 9C, 11C, 5C, 19C, 15A",
      "found": {
        "x": 2158,
        "y": 1284,
        "width": 48,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 434,
      "y": 1539,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.403,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 5 pk 7400: 9C, 11C, 5C, 19C, 15A; three of the four gates of 15A are drawn",
      "found": {
        "x": 426,
        "y": 1509,
        "width": 40,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 3123,
      "y": 1794,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "13C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.338,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 4 pk 7402: 7B, 5B, 17A, 13C",
      "found": {
        "x": 3108,
        "y": 1785,
        "width": 45,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1688,
      "y": 1681,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.325,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 5 pk 7400: 9C, 11C, 5C, 19C, 15A; three of the four gates of 15A are drawn",
      "found": {
        "x": 1676,
        "y": 1656,
        "width": 47,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1028,
      "y": 804,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "gate": "nand",
      "code": "9C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 5 pk 7400: 9C, 11C, 5C, 19C, 15A; three of the four gates of 9C are drawn",
      "found": {
        "x": 1006,
        "y": 800,
        "width": 47,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1569,
      "y": 1681,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 5 pk 7400: 9C, 11C, 5C, 19C, 15A; three of the four gates of 15A are drawn",
      "found": {
        "x": 1547,
        "y": 1676,
        "width": 45,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2972,
      "y": 1572,
      "width": 35,
      "height": 125,
      "kind": "gate",
      "gate": "nand",
      "code": "15B",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.389,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input plain box (NAND); the parts list has 1 pk 7420",
      "found": {
        "x": 2974,
        "y": 1593,
        "width": 32,
        "height": 83
      }
    },
    {
      "source": 1,
      "x": 435,
      "y": 1703,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "19C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.411,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 5 pk 7400: 9C, 11C, 5C, 19C, 15A",
      "found": {
        "x": 433,
        "y": 1711,
        "width": 42,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1027,
      "y": 623,
      "width": 35,
      "height": 69,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.514,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 5 pk 7400: 9C, 11C, 5C, 19C, 15A",
      "found": {
        "x": 1025,
        "y": 631,
        "width": 41,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1686,
      "y": 1310,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.363,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 5 pk 7400: 9C, 11C, 5C, 19C, 15A",
      "found": {
        "x": 1681,
        "y": 1290,
        "width": 37,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 676,
      "y": 2012,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.504,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 9A, 3A; five of the six gates of 3A are drawn",
      "found": {
        "x": 677,
        "y": 2010,
        "width": 37,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 3122,
      "y": 1467,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "19C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.367,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 5 pk 7400: 9C, 11C, 5C, 19C, 15A",
      "found": {
        "x": 3121,
        "y": 1482,
        "width": 42,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 3121,
      "y": 1378,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "19C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.404,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 5 pk 7400: 9C, 11C, 5C, 19C, 15A",
      "found": {
        "x": 3121,
        "y": 1389,
        "width": 41,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1094,
      "y": 1921,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "5B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 4 pk 7402: 7B, 5B, 17A, 13C",
      "found": {
        "x": 1083,
        "y": 1921,
        "width": 40,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 585,
      "y": 1686,
      "width": 35,
      "height": 126,
      "kind": "gate",
      "gate": "nand",
      "code": "15B",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.458,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input plain box (NAND); the parts list has 1 pk 7420",
      "found": {
        "x": 587,
        "y": 1709,
        "width": 30,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 1419,
      "y": 1682,
      "width": 35,
      "height": 96,
      "kind": "gate",
      "gate": "nand",
      "code": "13A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.318,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input plain box (NAND); the parts list has 1 pk 7410; two of its three gates are drawn",
      "found": {
        "x": 1417,
        "y": 1711,
        "width": 42,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2972,
      "y": 1736,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "13C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.542,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 4 pk 7402: 7B, 5B, 17A, 13C",
      "found": {
        "x": 2974,
        "y": 1733,
        "width": 33,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2725,
      "y": 421,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.6,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 9A, 3A",
      "found": {
        "x": 2728,
        "y": 424,
        "width": 36,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2815,
      "y": 661,
      "width": 37,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.509,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 9A, 3A; five of the six gates of 3A are drawn",
      "found": {
        "x": 2817,
        "y": 664,
        "width": 36,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2068,
      "y": 96,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.518,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 9A, 3A",
      "found": {
        "x": 2071,
        "y": 97,
        "width": 32,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 557,
      "y": 2012,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.602,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 9A, 3A; five of the six gates of 3A are drawn",
      "found": {
        "x": 561,
        "y": 2016,
        "width": 35,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 3123,
      "y": 1877,
      "width": 33,
      "height": 71,
      "kind": "gate",
      "gate": "nor",
      "code": "13C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.713,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 4 pk 7402: 7B, 5B, 17A, 13C",
      "found": {
        "x": 3125,
        "y": 1884,
        "width": 33,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 3085,
      "y": 404,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.484,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 9A, 3A",
      "found": {
        "x": 3086,
        "y": 409,
        "width": 39,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 3122,
      "y": 1615,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "19C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.347,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 5 pk 7400: 9C, 11C, 5C, 19C, 15A",
      "found": {
        "x": 3115,
        "y": 1596,
        "width": 39,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 678,
      "y": 2155,
      "width": 34,
      "height": 70,
      "kind": "gate",
      "gate": "nor",
      "code": "5B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.614,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 4 pk 7402: 7B, 5B, 17A, 13C",
      "found": {
        "x": 680,
        "y": 2158,
        "width": 30,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 679,
      "y": 2248,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "17A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.574,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 4 pk 7402: 7B, 5B, 17A, 13C; three of the four gates of 17A are drawn",
      "found": {
        "x": 679,
        "y": 2246,
        "width": 30,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 3084,
      "y": 494,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.571,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 9A, 3A",
      "found": {
        "x": 3088,
        "y": 500,
        "width": 36,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2637,
      "y": 662,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.636,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 9A, 3A; five of the six gates of 3A are drawn",
      "found": {
        "x": 2639,
        "y": 668,
        "width": 36,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2724,
      "y": 241,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.545,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 9A, 3A",
      "found": {
        "x": 2728,
        "y": 248,
        "width": 35,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2724,
      "y": 510,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.581,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 9A, 3A",
      "found": {
        "x": 2729,
        "y": 516,
        "width": 35,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1895,
      "y": 1369,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.538,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 2 pk 7404: 9A, 3A; five of the six gates of 3A are drawn",
      "found": {
        "x": 1897,
        "y": 1372,
        "width": 34,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1028,
      "y": 715,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "9C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.524,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 5 pk 7400: 9C, 11C, 5C, 19C, 15A; three of the four gates of 9C are drawn",
      "found": {
        "x": 1032,
        "y": 723,
        "width": 34,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1093,
      "y": 1819,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "5B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.614,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 4 pk 7402: 7B, 5B, 17A, 13C",
      "found": {
        "x": 1095,
        "y": 1821,
        "width": 31,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1121,
      "y": 1402,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "7B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.681,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 4 pk 7402: 7B, 5B, 17A, 13C; three of the four gates of 7B are drawn",
      "found": {
        "x": 1123,
        "y": 1405,
        "width": 30,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2973,
      "y": 1839,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "13C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.53,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 4 pk 7402: 7B, 5B, 17A, 13C",
      "found": {
        "x": 2975,
        "y": 1841,
        "width": 30,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1421,
      "y": 2005,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "gate": "nor",
      "code": "17A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.524,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 4 pk 7402: 7B, 5B, 17A, 13C; three of the four gates of 17A are drawn",
      "found": {
        "x": 1425,
        "y": 2011,
        "width": 27,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 744,
      "y": 1839,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "5B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.537,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 4 pk 7402: 7B, 5B, 17A, 13C",
      "found": {
        "x": 747,
        "y": 1846,
        "width": 28,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 909,
      "y": 925,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.651,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 5 pk 7400: 9C, 11C, 5C, 19C, 15A",
      "found": {
        "x": 913,
        "y": 934,
        "width": 26,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 2950,
      "y": 1722,
      "width": 24,
      "height": 30,
      "kind": "gate",
      "gate": "nand",
      "score": 0.313,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the pin number 2 beside 13C found as a gate"
    },
    {
      "source": 1,
      "x": 1533,
      "y": 216,
      "width": 95,
      "height": 186,
      "kind": "chip",
      "code": "13D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 13D, written 7474; the parts list has 6 pk 7474: 13D, 17D, 15D, 5D, 7D, 13B"
    },
    {
      "source": 1,
      "x": 1534,
      "y": 485,
      "width": 94,
      "height": 189,
      "kind": "chip",
      "code": "13D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 13D, written 7474; the parts list has 6 pk 7474: 13D, 17D, 15D, 5D, 7D, 13B"
    },
    {
      "source": 1,
      "x": 1535,
      "y": 757,
      "width": 94,
      "height": 188,
      "kind": "chip",
      "code": "17D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 17D, written 7474; the parts list has 6 pk 7474: 13D, 17D, 15D, 5D, 7D, 13B"
    },
    {
      "source": 1,
      "x": 1536,
      "y": 1027,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "17D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 17D, written 7474; the parts list has 6 pk 7474: 13D, 17D, 15D, 5D, 7D, 13B"
    },
    {
      "source": 1,
      "x": 1891,
      "y": 215,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "15D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 15D, written 7474; the parts list has 6 pk 7474: 13D, 17D, 15D, 5D, 7D, 13B"
    },
    {
      "source": 1,
      "x": 1892,
      "y": 484,
      "width": 93,
      "height": 188,
      "kind": "chip",
      "code": "15D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 15D, written 7474; the parts list has 6 pk 7474: 13D, 17D, 15D, 5D, 7D, 13B"
    },
    {
      "source": 1,
      "x": 2248,
      "y": 213,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "5D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 5D, written 7474; the parts list has 6 pk 7474: 13D, 17D, 15D, 5D, 7D, 13B"
    },
    {
      "source": 1,
      "x": 2248,
      "y": 482,
      "width": 94,
      "height": 188,
      "kind": "chip",
      "code": "5D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 5D, written 7474; the parts list has 6 pk 7474: 13D, 17D, 15D, 5D, 7D, 13B"
    },
    {
      "source": 1,
      "x": 1893,
      "y": 755,
      "width": 93,
      "height": 188,
      "kind": "chip",
      "code": "7D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 7D, written 7474; the parts list has 6 pk 7474: 13D, 17D, 15D, 5D, 7D, 13B"
    },
    {
      "source": 1,
      "x": 1894,
      "y": 1025,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "7D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 7D, written 7474; the parts list has 6 pk 7474: 13D, 17D, 15D, 5D, 7D, 13B"
    },
    {
      "source": 1,
      "x": 2163,
      "y": 1427,
      "width": 35,
      "height": 96,
      "kind": "gate",
      "code": "13A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input plain box (NAND); the parts list has 1 pk 7410; two of its three gates are drawn"
    },
    {
      "source": 1,
      "x": 1869,
      "y": 2153,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "code": "17C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: or; box with an X half and a triangle half (OR); the parts list has 3 pk 7432: 1B, 11B, 17C; three of the four gates of 17C are drawn"
    }
  ]
}
