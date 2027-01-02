{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 9,
    "modified": "2027-01-02T01:17:12Z"
  },
  "sheet": {
    "id": "2A72",
    "title": "HP CONTROL B",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 85
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Types. 11D and 8D have 123 printed in the box and 18D has 121: read. 15D and 15C are flip-flop boxes with no type in them; every gate symbol carries only its position code. Their types come from the parts list printed on the page (4 pk 7400, 3 7402, 4 7404, 2 7408, 1 7410, 1 74H11, 1 7430, 2 7451, 2 7474, 1 74121, 2 74123, 23 pk) together with the symbol shape and the pin numbers at each symbol, which fit the catalogue pinout of the type given: plain two-input boxes with outputs 3, 6, 8, 11 = 7400 (3A, 2C, 17A, 6B); boxes with a cross and outputs 1, 4, 10, 13 = 7402 (1B, 13A, 2D); boxes with one input and an arrow head = 7404 (3B, 9B, 12C, 18C); two-input boxes with an arrow head part = 7408 (8C, 5D); three-input plain boxes = 7410 (5C); three-input boxes with an arrow head part = 74H11 (13B); the eight-input box = 7430 (6A); the double boxes with a cross = 7451 (18B, 9A); pins 1-6 and 8-13 of the flip-flop boxes fit the 7474.\nsheet 1: The parts list also prints \"80 term.\".\nsheet 1: 18B: only the half with pins 1, 13 (one AND), 9, 10 (the other AND) and output 8 is drawn. 9A: both halves are drawn (10, 9 / 13, 1 > 8 and 4, 5 / 3, 2 > 6). 12C: five inverters are drawn (pins 1 and 2 are not on the page).\nsheet 1: Circle 12 carries the text WRITE SKIP M6 (level 0), circle 10 WRITE EOF M4 (0), circle 9 WRITE ONE RECORD M1 (0), circle 8 ADVANCE TO EOF M2 (0).\nsheet 1: Circle 6 carries the text READ ONE RECORD and a name that reads M1 with level 0 on the scan, the same as at circle 9. Its wire is a different wire from circle 9's: it goes to 3A pin 9, to 1B pins 6 and 5, and to a signal flag with the name M0 (level 0) printed at it; the output of that 1B gate (pin 4) carries the flag M0 (level 1). The net is named M0~ after the flag on the wire. Whether the text at circle 6 is a misprint for M0 is not settled from this page.\nsheet 1: The wire of circle 9 has a signal flag with no name at it (below the wire); the net is M1~ from the circle text, and the output of 3B pin 8 carries the flag M1 (level 1).\nsheet 1: WSWT with level 0 is printed above circle 59; circle 14 on the same wire has no name.\nsheet 1: 15D pin 6 carries the flag CF with level 1 and pin 5 the flag CF with level 0, as printed.\nsheet 1: Circle 65 is printed COM FOW (level 0) on two lines. Circle 52 is printed RCF (level 0) with \"(Reset CF)\" under it. Circle 55 (MC, level 0) has a flag with no name on its wire.\nsheet 1: 18B pins 10 and 9 are joined by a bracket with a dot on the NR wire. The wire of 18B pin 8 has a flag with no name beside circle 4 (RBUSY, level 0). Circle 93 (SLP, level 0) ends in a flag with no name; the SLP~ wire at 18C pin 13 is drawn with the name only.\nsheet 1: 8D first half: 47pF between pins 14 and 15, 5,6k from pin 15 to a bare bar, \"150 ns\" printed under it. Circle 37 (START, level 1) and circle 34 (STP, level 1) each have a flag with no name on the wire.\nsheet 1: Circle 13 is printed M5 (level 0) with (REWIND) under it; its wire has a flag with the name M5 (level 0).\nsheet 1: CRW with level 0 is printed twice: at the flag on 15D pin 9 and at circle 69, which is the output of 12C pin 4 (fed by 15D pin 8). These are two outputs and two wires. The signal CRW~ used inside the card is the flag at 15D pin 9; the wire to circle 69 is named 12C_4 after its driver so that the two do not merge by name.\nsheet 1: 1,5k from the SRW wire (circle 91) to a bare bar with no text.\nsheet 1: Circle 15 is printed M7 (level 0) (BACKSPACE 1 REC.), circle 11 M3 (level 0) (REVERSE TO EOF); each wire has a flag with no name. Circle 20 (TEST, level 1) has a flag with no name before 3B pin 3. Circle 87 is printed SR (level 0) with READY under it.\nsheet 1: Circle 63 reads CRT (level 0) and the flag at 15C pin 5 reads CRI (level 0); they are different wires (12C pin 8 and 15C pin 5) and are written as printed.\nsheet 1: Circle 47 is printed WCZ (level 0); the flag on its wire is printed WC=0 (level 0), and the net takes that name because the other ends use it. The output of 9B pin 12 carries the flag WC=0 (level 1).\nsheet 1: RCM0: the third letter can be read as M or H in this hand (the flag at 2D pin 4 and the name at 6B pin 2 look the same).\nsheet 1: Circles 89 and 28 are one wire: 89 is printed SET (level 0), 28 SB9 (level 0) (EOT); the wire has a flag with no name. The net is SB9~ because 6A pin 5 uses that name. In the same way 83 is printed SD8T and 19 SD8, 81 SD5T and 40 SD5, 79 SD2T and 45 SD2 (all level 0); each pair is one wire with nothing else on it.\nsheet 1: Circle 85 is printed FILE PROT with no level digit.\nsheet 1: Circle 95 is printed SL (level 0) and has no wire drawn.\nsheet 1: Circles 88, 82, 80, 78, 84, 94, 92 and 68 are on one vertical rail that ends in a ground symbol.\nsheet 1: 11D first half: 15uF between pins 14 (marked -) and 15 (marked +), 10k from pin 15 to a bare bar, \"50 ms\" printed under it and a pulse sketch marked 50 ms beside pin 13. C-11D-1 pin 1 is the + end. 11D second half: 100pF between pins 6 and 7, 10k from pin 7 to a bare bar.\nsheet 1: The wire from 8C pin 6 runs down to a clear dot on the wire into 11D pin 10 and on down to the 10nF capacitor and a ground symbol. On its way it crosses the wire from 11D pin 13 to 11D pin 9. At that crossing the scan shows only a small thickening (about 4 pixels), much smaller than the dot 30 pixels above it. It is read as a crossing with no joint, so 8C_6 (8C pin 6, 11D pin 10, the capacitor) and 11D_13 (11D pins 13 and 9) are two nets. OPEN: if the thickening is a dot, the two are one net.\nsheet 1: GCPL (level 1) is printed at the flag on 13B pin 6 and again at 8C pins 4 and 5 (joined by a bracket with a dot).\nsheet 1: Circle 5 (output of 2D pin 1) has no name printed. Circle 17 is printed M015 with level 0.\nsheet 1: 18D: 47pF between pins 10 and 11, 5,6k from pin 11 to a bare bar, \"150 ns\" under it; pins 4 and 3 joined to a ground symbol; 10nF from the wire into pin 5 to ground. Circles 50 (WDC, level 1) and 38 (RC, level 0) each have a flag with no name on the wire.\nsheet 1: A 1k resistor is drawn on its own from +5V (printed, with a bar) down to a flag VB. It is named R-15D-1 after the first chip VB reaches.\nsheet 1: The far ends of the five timing resistors (R-11D-1, R-11D-2, R-8D-1, R-8D-2, R-18D-1) and of the 1,5k on SRW (R-17A-1) end in a bare bar with no text. The page prints +5V only at the 1k resistor of VB. Those six pins are left open: the drawing does not say what the bar is.\nsheet 1: 8D second half: 100pF between pins 6 and 7, 10k from pin 7 to a bare bar, \"500 ns\" under it. Circle 53 is printed DATA READY (level 0) on two lines.\nsheet 1: Circle 48 (EOB, level 1) has a flag with no name on its wire. The output of 9B pin 2 carries the flag FG (level 1).\nsheet 1: Circle 36 is printed ERROR (level 0) with (SB4, level 0) under it. The wire of circle 31 (SB12, level 0) has a flag with no name.\nsheet 1: Circles 71, 73, 75 and 77 are printed HP UNIT 0, 1, 2 and 3 (level 0) and have no wire drawn. Circles 70, 72, 74 and 76 beside them are on one rail to a ground symbol.\nsheet 1: The plug is written NORD10-CARD-EDGE with no connector line: the names at circles 6-55 are the card's own (M0-M7, SB.., RC, WDC ...), not the bus names of nord10-io-card-backplane, and the ground circles (58, 62, 64, 68, 70-94 even, 86, 88, 90) do not fit that file's supply pins.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nsheet 1: Title block: HP CONTROL B, 1072/IV,V, 2A72, A/S NORSK DATA-ELEKTRONIKK; \"OPPDATERT T.O.M. ECO NR 10-333\", 12/2/76; \"Paafort V\".\nOPEN, pins not settled from the drawing (left out of every net): R-11D-1.2 R-11D-2.2 R-17A-1.2 R-18D-1.2 R-8D-1.2 R-8D-2.2"
  },
  "parts": [
    {
      "ref": "15D",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15C",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18D",
      "type": "74121",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "7451",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "7451",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "7410",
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
      "ref": "2C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "74H11",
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
      "ref": "13A",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17A",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2D",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "7430",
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
      "ref": "9B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-11D-1",
      "type": "C",
      "confidence": "read",
      "value": "15UF",
      "page": "1"
    },
    {
      "ref": "C-11D-2",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-11D-3",
      "type": "C",
      "confidence": "read",
      "value": "10NF",
      "page": "1"
    },
    {
      "ref": "C-18D-1",
      "type": "C",
      "confidence": "read",
      "value": "47PF",
      "page": "1"
    },
    {
      "ref": "C-18D-2",
      "type": "C",
      "confidence": "read",
      "value": "10NF",
      "page": "1"
    },
    {
      "ref": "C-8D-1",
      "type": "C",
      "confidence": "read",
      "value": "47PF",
      "page": "1"
    },
    {
      "ref": "C-8D-2",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "R-11D-1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-11D-2",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-15D-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-17A-1",
      "type": "R",
      "confidence": "read",
      "value": "1.5KOHM",
      "page": "1"
    },
    {
      "ref": "R-18D-1",
      "type": "R",
      "confidence": "read",
      "value": "5.6KOHM",
      "page": "1"
    },
    {
      "ref": "R-8D-1",
      "type": "R",
      "confidence": "read",
      "value": "5.6KOHM",
      "page": "1"
    },
    {
      "ref": "R-8D-2",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "3A/11",
      "part": "3A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "3A/8",
      "part": "3A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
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
      "id": "3A/6",
      "part": "3A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "2C/3",
      "part": "2C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "2C/11",
      "part": "2C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "2C/6",
      "part": "2C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "2C/8",
      "part": "2C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "17A/3",
      "part": "17A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "17A/11",
      "part": "17A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "17A/8",
      "part": "17A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "17A/6",
      "part": "17A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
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
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "6B/6",
      "part": "6B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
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
      "id": "1B/10",
      "part": "1B",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "1B/4",
      "part": "1B",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "1B/13",
      "part": "1B",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "1B/1",
      "part": "1B",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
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
      "id": "13A/1",
      "part": "13A",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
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
      "id": "13A/10",
      "part": "13A",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "2D/4",
      "part": "2D",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "2D/13",
      "part": "2D",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "2D/10",
      "part": "2D",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "2D/1",
      "part": "2D",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "3B/8",
      "part": "3B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3B/10",
      "part": "3B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "3B/2",
      "part": "3B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "3B/4",
      "part": "3B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "3B/6",
      "part": "3B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "3B/12",
      "part": "3B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "9B/10",
      "part": "9B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "9B/12",
      "part": "9B",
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
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "9B/4",
      "part": "9B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "9B/2",
      "part": "9B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "9B/6",
      "part": "9B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12C/6",
      "part": "12C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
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
      "id": "18C/12",
      "part": "18C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "18C/10",
      "part": "18C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "18C/8",
      "part": "18C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "18C/2",
      "part": "18C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "18C/6",
      "part": "18C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "18C/4",
      "part": "18C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "8C/8",
      "part": "8C",
      "kind": "and",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8C/6",
      "part": "8C",
      "kind": "and",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8C/11",
      "part": "8C",
      "kind": "and",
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
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "5D/3",
      "part": "5D",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "5D/6",
      "part": "5D",
      "kind": "and",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5D/8",
      "part": "5D",
      "kind": "and",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5D/11",
      "part": "5D",
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "5C/12",
      "part": "5C",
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
      "id": "5C/6",
      "part": "5C",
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
      "id": "5C/8",
      "part": "5C",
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
      "id": "13B/6",
      "part": "13B",
      "kind": "and",
      "inputs": [
        3,
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "13B/8",
      "part": "13B",
      "kind": "and",
      "inputs": [
        9,
        10,
        11
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13B/12",
      "part": "13B",
      "kind": "and",
      "inputs": [
        1,
        2,
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "6A/8",
      "part": "6A",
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
      "id": "18B/8",
      "part": "18B",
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
      "id": "9A/8",
      "part": "9A",
      "kind": "and-or-invert",
      "inputs": [
        9,
        10,
        13,
        1
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "9A/6",
      "part": "9A",
      "kind": "and-or-invert",
      "inputs": [
        2,
        3,
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "M6",
      "active": "low",
      "printed": "M6~",
      "pins": [
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "3A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M4",
      "active": "low",
      "printed": "M4~",
      "pins": [
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "3A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_11",
      "active": "none",
      "pins": [
        {
          "at": "3A.11",
          "confidence": "read"
        },
        {
          "at": "1B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M1",
      "active": "low",
      "printed": "M1~",
      "pins": [
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "3B.9",
          "confidence": "read"
        },
        {
          "at": "3A.4",
          "confidence": "read"
        },
        {
          "at": "8D.9",
          "confidence": "read"
        },
        {
          "at": "9A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M1",
      "active": "high",
      "pins": [
        {
          "at": "3B.8",
          "confidence": "read"
        },
        {
          "at": "1B.8",
          "confidence": "read"
        },
        {
          "at": "13B.1",
          "confidence": "read"
        },
        {
          "at": "5D.1",
          "confidence": "read"
        },
        {
          "at": "5D.13",
          "confidence": "read"
        },
        {
          "at": "5C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M2",
      "active": "low",
      "printed": "M2~",
      "pins": [
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "3B.11",
          "confidence": "read"
        },
        {
          "at": "3A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M2",
      "active": "high",
      "pins": [
        {
          "at": "3B.10",
          "confidence": "read"
        },
        {
          "at": "2C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M0",
      "active": "low",
      "printed": "M0~",
      "pins": [
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "3A.9",
          "confidence": "read"
        },
        {
          "at": "1B.6",
          "confidence": "read"
        },
        {
          "at": "1B.5",
          "confidence": "read"
        },
        {
          "at": "2D.5",
          "confidence": "read"
        },
        {
          "at": "3A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M0",
      "active": "high",
      "pins": [
        {
          "at": "1B.4",
          "confidence": "read"
        },
        {
          "at": "2C.1",
          "confidence": "read"
        },
        {
          "at": "2D.2",
          "confidence": "read"
        },
        {
          "at": "3A.2",
          "confidence": "read"
        },
        {
          "at": "5C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_8",
      "active": "none",
      "pins": [
        {
          "at": "3A.8",
          "confidence": "read"
        },
        {
          "at": "1B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WSWT",
      "active": "low",
      "printed": "WSWT~",
      "pins": [
        {
          "at": "1B.10",
          "confidence": "read"
        },
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "3B.1",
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
          "at": "1B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_13",
      "active": "none",
      "pins": [
        {
          "at": "1B.13",
          "confidence": "read"
        },
        {
          "at": "1B.2",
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
          "at": "1B.3",
          "confidence": "read"
        },
        {
          "at": "8D.4",
          "confidence": "read"
        },
        {
          "at": "13A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_1",
      "active": "none",
      "pins": [
        {
          "at": "1B.1",
          "confidence": "read"
        },
        {
          "at": "15D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VB",
      "active": "high",
      "pins": [
        {
          "at": "15D.1",
          "confidence": "read"
        },
        {
          "at": "8D.3",
          "confidence": "read"
        },
        {
          "at": "15D.13",
          "confidence": "read"
        },
        {
          "at": "15C.1",
          "confidence": "read"
        },
        {
          "at": "11D.11",
          "confidence": "read"
        },
        {
          "at": "R-15D-1.2",
          "confidence": "read"
        },
        {
          "at": "15C.10",
          "confidence": "read"
        },
        {
          "at": "8D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "15D.2",
          "confidence": "read"
        },
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "8D.1",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "15C.2",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "11D.1",
          "confidence": "read"
        },
        {
          "at": "C-11D-3.2",
          "confidence": "read"
        },
        {
          "at": "C-18D-2.2",
          "confidence": "read"
        },
        {
          "at": "18D.4",
          "confidence": "read"
        },
        {
          "at": "18D.3",
          "confidence": "read"
        },
        {
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "P.76",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CF",
      "active": "high",
      "pins": [
        {
          "at": "15D.6",
          "confidence": "read"
        },
        {
          "at": "18C.11",
          "confidence": "read"
        },
        {
          "at": "18C.9",
          "confidence": "read"
        },
        {
          "at": "13B.13",
          "confidence": "read"
        },
        {
          "at": "17A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CF",
      "active": "low",
      "printed": "CF~",
      "pins": [
        {
          "at": "15D.5",
          "confidence": "read"
        },
        {
          "at": "13A.3",
          "confidence": "read"
        },
        {
          "at": "13B.3",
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
          "at": "18C.10",
          "confidence": "read"
        },
        {
          "at": "P.54",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "COM_FOW",
      "active": "low",
      "printed": "COM_FOW~",
      "pins": [
        {
          "at": "18C.8",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MC",
      "active": "low",
      "printed": "MC~",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "8C.9",
          "confidence": "read"
        },
        {
          "at": "8C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EOB",
      "active": "high",
      "pins": [
        {
          "at": "2C.2",
          "confidence": "read"
        },
        {
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "9A.2",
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
          "at": "5C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FG",
      "active": "high",
      "pins": [
        {
          "at": "2C.13",
          "confidence": "read"
        },
        {
          "at": "9B.2",
          "confidence": "read"
        },
        {
          "at": "9A.5",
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
      "name": "RCF",
      "active": "low",
      "printed": "RCF~",
      "pins": [
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "5C.13",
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
          "at": "13A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "NR",
      "active": "high",
      "pins": [
        {
          "at": "13A.5",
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
          "at": "13B.8",
          "confidence": "read"
        },
        {
          "at": "13A.8",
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
          "at": "8C.10",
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
          "at": "15D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CRW",
      "active": "low",
      "printed": "CRW~",
      "pins": [
        {
          "at": "17A.2",
          "confidence": "read"
        },
        {
          "at": "15D.9",
          "confidence": "read"
        },
        {
          "at": "13B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CRI",
      "active": "low",
      "printed": "CRI~",
      "pins": [
        {
          "at": "17A.1",
          "confidence": "read"
        },
        {
          "at": "15C.5",
          "confidence": "read"
        },
        {
          "at": "13B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17A_3",
      "active": "none",
      "pins": [
        {
          "at": "17A.3",
          "confidence": "read"
        },
        {
          "at": "18B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SLP",
      "active": "low",
      "printed": "SLP~",
      "pins": [
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "18C.13",
          "confidence": "read"
        },
        {
          "at": "13A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SLP",
      "active": "high",
      "pins": [
        {
          "at": "18C.12",
          "confidence": "read"
        },
        {
          "at": "18B.13",
          "confidence": "read"
        },
        {
          "at": "6B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBUSY",
      "active": "low",
      "printed": "RBUSY~",
      "pins": [
        {
          "at": "18B.8",
          "confidence": "read"
        },
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "17A.12",
          "confidence": "read"
        },
        {
          "at": "17A.9",
          "confidence": "read"
        },
        {
          "at": "6A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "START",
      "active": "high",
      "pins": [
        {
          "at": "12C.5",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "8D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_6",
      "active": "none",
      "pins": [
        {
          "at": "12C.6",
          "confidence": "read"
        },
        {
          "at": "6B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB8",
      "active": "low",
      "printed": "SB8~",
      "pins": [
        {
          "at": "6B.11",
          "confidence": "read"
        },
        {
          "at": "P.25",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CFLP",
      "active": "high",
      "pins": [
        {
          "at": "13A.1",
          "confidence": "read"
        },
        {
          "at": "P.46",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STP",
      "active": "high",
      "pins": [
        {
          "at": "8D.13",
          "confidence": "read"
        },
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "15D.11",
          "confidence": "read"
        },
        {
          "at": "2C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_14",
      "active": "none",
      "pins": [
        {
          "at": "8D.14",
          "confidence": "read"
        },
        {
          "at": "C-8D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_15",
      "active": "none",
      "pins": [
        {
          "at": "8D.15",
          "confidence": "read"
        },
        {
          "at": "C-8D-1.2",
          "confidence": "read"
        },
        {
          "at": "R-8D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M5",
      "active": "low",
      "printed": "M5~",
      "pins": [
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "15D.12",
          "confidence": "read"
        },
        {
          "at": "13B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15D_8",
      "active": "none",
      "pins": [
        {
          "at": "15D.8",
          "confidence": "read"
        },
        {
          "at": "12C.3",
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
          "at": "P.69",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SRW",
      "active": "low",
      "printed": "SRW~",
      "pins": [
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "R-17A-1.1",
          "confidence": "read"
        },
        {
          "at": "17A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17A_11",
      "active": "none",
      "pins": [
        {
          "at": "17A.11",
          "confidence": "read"
        },
        {
          "at": "18C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_6",
      "active": "none",
      "pins": [
        {
          "at": "18C.6",
          "confidence": "read"
        },
        {
          "at": "15D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M7",
      "active": "low",
      "printed": "M7~",
      "pins": [
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "9B.5",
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
          "at": "8C.12",
          "confidence": "read"
        },
        {
          "at": "9B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_11",
      "active": "none",
      "pins": [
        {
          "at": "8C.11",
          "confidence": "read"
        },
        {
          "at": "13A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_13",
      "active": "none",
      "pins": [
        {
          "at": "13A.13",
          "confidence": "read"
        },
        {
          "at": "15C.3",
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
          "confidence": "read"
        },
        {
          "at": "12C.11",
          "confidence": "read"
        },
        {
          "at": "12C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CR",
      "active": "low",
      "printed": "CR~",
      "pins": [
        {
          "at": "12C.10",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CRT",
      "active": "low",
      "printed": "CRT~",
      "pins": [
        {
          "at": "12C.8",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TEST",
      "active": "high",
      "pins": [
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "3B.3",
          "confidence": "read"
        },
        {
          "at": "3A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TEST",
      "active": "low",
      "printed": "TEST~",
      "pins": [
        {
          "at": "3B.4",
          "confidence": "read"
        },
        {
          "at": "13B.11",
          "confidence": "read"
        },
        {
          "at": "11D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR",
      "active": "low",
      "printed": "SR~",
      "pins": [
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "13B.9",
          "confidence": "read"
        },
        {
          "at": "3B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB14",
      "active": "high",
      "pins": [
        {
          "at": "3B.6",
          "confidence": "read"
        },
        {
          "at": "P.33",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLCR",
      "active": "low",
      "printed": "CLCR~",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "9B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9B_10",
      "active": "none",
      "pins": [
        {
          "at": "9B.10",
          "confidence": "read"
        },
        {
          "at": "13A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_10",
      "active": "none",
      "pins": [
        {
          "at": "13A.10",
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
          "at": "17A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17A_8",
      "active": "none",
      "pins": [
        {
          "at": "17A.8",
          "confidence": "read"
        },
        {
          "at": "18C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_4",
      "active": "none",
      "pins": [
        {
          "at": "18C.4",
          "confidence": "read"
        },
        {
          "at": "15C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WC=0",
      "active": "low",
      "printed": "WC=0~",
      "pins": [
        {
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "9B.13",
          "confidence": "read"
        },
        {
          "at": "6B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WC=0",
      "active": "high",
      "pins": [
        {
          "at": "9B.12",
          "confidence": "read"
        },
        {
          "at": "13B.2",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE_EOR",
      "active": "high",
      "pins": [
        {
          "at": "13B.12",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RCM0",
      "active": "high",
      "pins": [
        {
          "at": "6B.2",
          "confidence": "read"
        },
        {
          "at": "2D.4",
          "confidence": "read"
        },
        {
          "at": "2D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB12",
      "active": "low",
      "printed": "SB12~",
      "pins": [
        {
          "at": "6B.3",
          "confidence": "read"
        },
        {
          "at": "P.31",
          "confidence": "read"
        },
        {
          "at": "6A.6",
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
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "6A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SD8",
      "active": "low",
      "printed": "SD8~",
      "pins": [
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "P.19",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SD5",
      "active": "low",
      "printed": "SD5~",
      "pins": [
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "P.40",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SD2",
      "active": "low",
      "printed": "SD2~",
      "pins": [
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FILE_PROT",
      "active": "high",
      "pins": [
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "18C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB5",
      "active": "low",
      "printed": "SB5~",
      "pins": [
        {
          "at": "18C.2",
          "confidence": "read"
        },
        {
          "at": "P.24",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SL",
      "active": "low",
      "printed": "SL~",
      "pins": [
        {
          "at": "P.95",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GCPL",
      "active": "high",
      "pins": [
        {
          "at": "13B.6",
          "confidence": "read"
        },
        {
          "at": "11D.2",
          "confidence": "read"
        },
        {
          "at": "8C.4",
          "confidence": "read"
        },
        {
          "at": "8C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_14",
      "active": "none",
      "pins": [
        {
          "at": "11D.14",
          "confidence": "read"
        },
        {
          "at": "C-11D-1.2",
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
          "at": "C-11D-1.1",
          "confidence": "read"
        },
        {
          "at": "R-11D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_13",
      "active": "none",
      "pins": [
        {
          "at": "11D.13",
          "confidence": "read"
        },
        {
          "at": "11D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_6",
      "active": "none",
      "pins": [
        {
          "at": "8C.6",
          "confidence": "read"
        },
        {
          "at": "11D.10",
          "confidence": "read"
        },
        {
          "at": "C-11D-3.1",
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
          "at": "C-11D-2.1",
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
          "at": "C-11D-2.2",
          "confidence": "read"
        },
        {
          "at": "R-11D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "COMPL",
      "active": "low",
      "printed": "COMPL~",
      "pins": [
        {
          "at": "11D.12",
          "confidence": "read"
        },
        {
          "at": "P.21",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FB",
      "active": "high",
      "pins": [
        {
          "at": "5D.2",
          "confidence": "read"
        },
        {
          "at": "15C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FMB",
      "active": "high",
      "pins": [
        {
          "at": "5D.3",
          "confidence": "read"
        },
        {
          "at": "5D.4",
          "confidence": "read"
        },
        {
          "at": "2D.3",
          "confidence": "read"
        },
        {
          "at": "9A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DCL",
      "active": "high",
      "pins": [
        {
          "at": "5D.5",
          "confidence": "read"
        },
        {
          "at": "18D.6",
          "confidence": "read"
        },
        {
          "at": "5C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5D_6",
      "active": "none",
      "pins": [
        {
          "at": "5D.6",
          "confidence": "read"
        },
        {
          "at": "2D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MKSD",
      "active": "high",
      "pins": [
        {
          "at": "2D.8",
          "confidence": "read"
        },
        {
          "at": "8D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2D_10",
      "active": "none",
      "pins": [
        {
          "at": "2D.10",
          "confidence": "read"
        },
        {
          "at": "5D.10",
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
          "at": "5D.9",
          "confidence": "read"
        },
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "2D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PL",
      "active": "low",
      "printed": "PL~",
      "pins": [
        {
          "at": "5D.8",
          "confidence": "read"
        },
        {
          "at": "P.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2D_1",
      "active": "none",
      "pins": [
        {
          "at": "2D.1",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M015",
      "active": "low",
      "printed": "M015~",
      "pins": [
        {
          "at": "3A.3",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WDC",
      "active": "high",
      "pins": [
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "5D.12",
          "confidence": "read"
        },
        {
          "at": "9A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5D_11",
      "active": "none",
      "pins": [
        {
          "at": "5D.11",
          "confidence": "read"
        },
        {
          "at": "2D.12",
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
          "at": "2D.13",
          "confidence": "read"
        },
        {
          "at": "12C.13",
          "confidence": "read"
        },
        {
          "at": "15C.11",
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
          "at": "17A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17A_6",
      "active": "none",
      "pins": [
        {
          "at": "17A.6",
          "confidence": "read"
        },
        {
          "at": "18D.5",
          "confidence": "read"
        },
        {
          "at": "C-18D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_10",
      "active": "none",
      "pins": [
        {
          "at": "18D.10",
          "confidence": "read"
        },
        {
          "at": "C-18D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_11",
      "active": "none",
      "pins": [
        {
          "at": "18D.11",
          "confidence": "read"
        },
        {
          "at": "C-18D-1.2",
          "confidence": "read"
        },
        {
          "at": "R-18D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DCL",
      "active": "low",
      "printed": "DCL~",
      "pins": [
        {
          "at": "18D.1",
          "confidence": "read"
        },
        {
          "at": "2C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-15D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FB",
      "active": "low",
      "printed": "FB~",
      "pins": [
        {
          "at": "15C.12",
          "confidence": "read"
        },
        {
          "at": "15C.8",
          "confidence": "read"
        },
        {
          "at": "5C.4",
          "confidence": "read"
        },
        {
          "at": "5C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STREC",
      "active": "low",
      "printed": "STREC~",
      "pins": [
        {
          "at": "15C.13",
          "confidence": "read"
        },
        {
          "at": "2C.6",
          "confidence": "read"
        },
        {
          "at": "2C.9",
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
          "at": "2C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DATA_READY",
      "active": "low",
      "printed": "DATA_READY~",
      "pins": [
        {
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "8D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_6",
      "active": "none",
      "pins": [
        {
          "at": "8D.6",
          "confidence": "read"
        },
        {
          "at": "C-8D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_7",
      "active": "none",
      "pins": [
        {
          "at": "8D.7",
          "confidence": "read"
        },
        {
          "at": "C-8D-2.2",
          "confidence": "read"
        },
        {
          "at": "R-8D-2.1",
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
          "at": "5C.5",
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
          "at": "6B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DCS",
      "active": "low",
      "printed": "DCS~",
      "pins": [
        {
          "at": "5C.8",
          "confidence": "read"
        },
        {
          "at": "6B.5",
          "confidence": "read"
        },
        {
          "at": "P.23",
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
          "at": "6B.9",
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
          "at": "9B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IRQ",
      "active": "high",
      "pins": [
        {
          "at": "9B.8",
          "confidence": "read"
        },
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "9A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DWC",
      "active": "low",
      "printed": "DWC~",
      "pins": [
        {
          "at": "9A.8",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9B_4",
      "active": "none",
      "pins": [
        {
          "at": "9B.4",
          "confidence": "read"
        },
        {
          "at": "9A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB7",
      "active": "low",
      "printed": "SB7~",
      "pins": [
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "9B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9B_6",
      "active": "none",
      "pins": [
        {
          "at": "9B.6",
          "confidence": "read"
        },
        {
          "at": "9A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CCR",
      "active": "low",
      "printed": "CCR~",
      "pins": [
        {
          "at": "9A.6",
          "confidence": "read"
        },
        {
          "at": "P.42",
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
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "6A.3",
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
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "6A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB11",
      "active": "low",
      "printed": "SB11~",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "6A.12",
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
          "at": "3B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ERROR",
      "active": "low",
      "printed": "ERROR~",
      "pins": [
        {
          "at": "3B.12",
          "confidence": "read"
        },
        {
          "at": "P.36",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HP_UNIT_0",
      "active": "low",
      "printed": "HP_UNIT_0~",
      "pins": [
        {
          "at": "P.71",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HP_UNIT_1",
      "active": "low",
      "printed": "HP_UNIT_1~",
      "pins": [
        {
          "at": "P.73",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HP_UNIT_2",
      "active": "low",
      "printed": "HP_UNIT_2~",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HP_UNIT_3",
      "active": "low",
      "printed": "HP_UNIT_3~",
      "pins": [
        {
          "at": "P.77",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1072",
    "partNumber": "322153",
    "title": "HP Control B",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "HP control B.",
    "printVersion": "V",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "IV",
        "eco": "_"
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1072-hp-control-b-files/sources/2A72-p85.png",
      "title": "2A72 HP CONTROL B (book page 85)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 85,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "HP CONTROL B",
      "source": 1,
      "sheetNumber": "2A72"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1364,
      "y": 742,
      "width": 95,
      "height": 180,
      "kind": "chip",
      "ref": "15D",
      "by": "tool",
      "score": 0.597
    },
    {
      "source": 1,
      "x": 1365,
      "y": 287,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "ref": "15D",
      "by": "tool",
      "score": 0.618
    },
    {
      "source": 1,
      "x": 3048,
      "y": 277,
      "width": 93,
      "height": 181,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0.318
    },
    {
      "source": 1,
      "x": 2638,
      "y": 277,
      "width": 93,
      "height": 180,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1360,
      "y": 1153,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "ref": "15C",
      "by": "tool",
      "score": 0.426
    },
    {
      "source": 1,
      "x": 2014,
      "y": 1303,
      "width": 94,
      "height": 182,
      "kind": "chip",
      "ref": "15C",
      "by": "tool",
      "score": 0.461
    },
    {
      "source": 1,
      "x": 2636,
      "y": 952,
      "width": 91,
      "height": 181,
      "kind": "chip",
      "ref": "18D",
      "by": "tool",
      "score": 0.317
    },
    {
      "source": 1,
      "x": 800,
      "y": 933,
      "width": 92,
      "height": 182,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0.321
    },
    {
      "source": 1,
      "x": 2632,
      "y": 1304,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2159,
      "y": 2129,
      "width": 65,
      "height": 123,
      "kind": "gate",
      "ref": "9A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.455
    },
    {
      "source": 1,
      "x": 2657,
      "y": 1645,
      "width": 63,
      "height": 124,
      "kind": "gate",
      "ref": "9A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.529
    },
    {
      "source": 1,
      "x": 417,
      "y": 723,
      "width": 66,
      "height": 123,
      "kind": "gate",
      "ref": "18B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.378
    },
    {
      "source": 1,
      "x": 2902,
      "y": 320,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "8C",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.384
    },
    {
      "source": 1,
      "x": 1034,
      "y": 1196,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "ref": "8C",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.408
    },
    {
      "source": 1,
      "x": 1033,
      "y": 1387,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "8C",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.437
    },
    {
      "source": 1,
      "x": 1276,
      "y": 537,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "8C",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.413
    },
    {
      "source": 1,
      "x": 2160,
      "y": 1892,
      "width": 33,
      "height": 94,
      "kind": "gate",
      "ref": "5C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.358
    },
    {
      "source": 1,
      "x": 979,
      "y": 549,
      "width": 33,
      "height": 93,
      "kind": "gate",
      "ref": "5C",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2160,
      "y": 1774,
      "width": 34,
      "height": 93,
      "kind": "gate",
      "ref": "5C",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3076,
      "y": 835,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "3A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.445
    },
    {
      "source": 1,
      "x": 687,
      "y": 180,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "3A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.35
    },
    {
      "source": 1,
      "x": 2013,
      "y": 1626,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "3A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.394
    },
    {
      "source": 1,
      "x": 685,
      "y": 445,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "3A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.494
    },
    {
      "source": 1,
      "x": 2161,
      "y": 1642,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "2C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.301
    },
    {
      "source": 1,
      "x": 832,
      "y": 535,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "2C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.307
    },
    {
      "source": 1,
      "x": 2012,
      "y": 1819,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "ref": "2C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.43
    },
    {
      "source": 1,
      "x": 831,
      "y": 623,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "2C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.624
    },
    {
      "source": 1,
      "x": 2017,
      "y": 921,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "ref": "5D",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.37
    },
    {
      "source": 1,
      "x": 2872,
      "y": 613,
      "width": 62,
      "height": 65,
      "kind": "gate",
      "ref": "5D",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.372
    },
    {
      "source": 1,
      "x": 3223,
      "y": 644,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "ref": "5D",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.3
    },
    {
      "source": 1,
      "x": 2667,
      "y": 628,
      "width": 62,
      "height": 65,
      "kind": "gate",
      "ref": "5D",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.374
    },
    {
      "source": 1,
      "x": 1359,
      "y": 1594,
      "width": 63,
      "height": 94,
      "kind": "gate",
      "ref": "13B",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.331
    },
    {
      "source": 1,
      "x": 2491,
      "y": 349,
      "width": 65,
      "height": 91,
      "kind": "gate",
      "ref": "13B",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.339
    },
    {
      "source": 1,
      "x": 739,
      "y": 1371,
      "width": 62,
      "height": 94,
      "kind": "gate",
      "ref": "13B",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2425,
      "y": 1834,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "6B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.357
    },
    {
      "source": 1,
      "x": 416,
      "y": 972,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "6B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.302
    },
    {
      "source": 1,
      "x": 1208,
      "y": 1799,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "6B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.537
    },
    {
      "source": 1,
      "x": 2278,
      "y": 1847,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "6B",
      "gate": 4,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 915,
      "y": 1404,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "ref": "13A",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.34
    },
    {
      "source": 1,
      "x": 1212,
      "y": 1211,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "13A",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.649
    },
    {
      "source": 1,
      "x": 1157,
      "y": 551,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "13A",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.676
    },
    {
      "source": 1,
      "x": 416,
      "y": 1091,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "13A",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.679
    },
    {
      "source": 1,
      "x": 2429,
      "y": 1010,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "17A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.354
    },
    {
      "source": 1,
      "x": 1328,
      "y": 1021,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "17A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.593
    },
    {
      "source": 1,
      "x": 271,
      "y": 649,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "17A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.646
    },
    {
      "source": 1,
      "x": 1211,
      "y": 1402,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "17A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.504
    },
    {
      "source": 1,
      "x": 835,
      "y": 196,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "1B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.367
    },
    {
      "source": 1,
      "x": 1158,
      "y": 345,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "1B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.551
    },
    {
      "source": 1,
      "x": 536,
      "y": 636,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "1B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.542
    },
    {
      "source": 1,
      "x": 1037,
      "y": 432,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "1B",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.602
    },
    {
      "source": 1,
      "x": 2871,
      "y": 718,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "2D",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.331
    },
    {
      "source": 1,
      "x": 2046,
      "y": 1010,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "2D",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.659
    },
    {
      "source": 1,
      "x": 3077,
      "y": 629,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "2D",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.687
    },
    {
      "source": 1,
      "x": 2165,
      "y": 995,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "ref": "2D",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.622
    },
    {
      "source": 1,
      "x": 1207,
      "y": 2035,
      "width": 34,
      "height": 240,
      "kind": "gate",
      "ref": "6A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.355
    },
    {
      "source": 1,
      "x": 1540,
      "y": 1067,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "12C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.541
    },
    {
      "source": 1,
      "x": 1540,
      "y": 1153,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "12C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.524
    },
    {
      "source": 1,
      "x": 2281,
      "y": 993,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "12C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.587
    },
    {
      "source": 1,
      "x": 1541,
      "y": 743,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "12C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.559
    },
    {
      "source": 1,
      "x": 269,
      "y": 959,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "ref": "12C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.645
    },
    {
      "source": 1,
      "x": 2014,
      "y": 2140,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "9B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.489
    },
    {
      "source": 1,
      "x": 2545,
      "y": 1820,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "ref": "9B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.504
    },
    {
      "source": 1,
      "x": 1209,
      "y": 1579,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "9B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.563
    },
    {
      "source": 1,
      "x": 825,
      "y": 1503,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "9B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.597
    },
    {
      "source": 1,
      "x": 2011,
      "y": 2055,
      "width": 36,
      "height": 63,
      "kind": "gate",
      "ref": "9B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.55
    },
    {
      "source": 1,
      "x": 2013,
      "y": 2228,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "9B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.609
    },
    {
      "source": 1,
      "x": 270,
      "y": 737,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "18C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.53
    },
    {
      "source": 1,
      "x": 1545,
      "y": 196,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "18C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.598
    },
    {
      "source": 1,
      "x": 1545,
      "y": 289,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "ref": "18C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.676
    },
    {
      "source": 1,
      "x": 1328,
      "y": 1401,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "18C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.61
    },
    {
      "source": 1,
      "x": 1447,
      "y": 1021,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "18C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.638
    },
    {
      "source": 1,
      "x": 2077,
      "y": 539,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "18C",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.664
    },
    {
      "source": 1,
      "x": 1354,
      "y": 2124,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "ref": "3B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.597
    },
    {
      "source": 1,
      "x": 686,
      "y": 268,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "3B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.674
    },
    {
      "source": 1,
      "x": 686,
      "y": 357,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "3B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.657
    },
    {
      "source": 1,
      "x": 563,
      "y": 1353,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "ref": "3B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.642
    },
    {
      "source": 1,
      "x": 949,
      "y": 374,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "3B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.676
    },
    {
      "source": 1,
      "x": 561,
      "y": 1560,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "3B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.603
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 85,
        "sheetNumber": "2A72",
        "revision": "1072/IV,V",
        "title": "HP CONTROL B",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "ND-12.008.01 NORD-10 HP 7970 Mag Tape Interface (PDF kept outside the repository)",
        "pdfPage": 29,
        "sheetNumber": "2A72",
        "revision": "HP CONTROL B 1072/IV,V",
        "confidence": "proven",
        "note": "a copy of the drawing in another document"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322153-1.jpg",
        "catalogueFile": "322153/322153-Component Side - PCB Version IV.jpg",
        "side": "component",
        "version": "IV",
        "caption": "Component side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322153-2.jpg",
        "catalogueFile": "322153/322153-Solder Side - PCB Version IV.jpg",
        "side": "solder",
        "version": "IV",
        "caption": "Solder side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322153-3.jpg",
        "catalogueFile": "322153/322153-Component Side - PCB Version V.jpg",
        "side": "component",
        "version": "V",
        "caption": "Component side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322153-4.jpg",
        "catalogueFile": "322153/322153-Solder Side - PCB Version V.jpg",
        "side": "solder",
        "version": "V",
        "caption": "Solder side, PCB version V"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322153.html",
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
      "x": 1364,
      "y": 742,
      "width": 95,
      "height": 180,
      "kind": "chip",
      "code": "15D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.597,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a flip-flop pack, no type in the box; type from the parts list (2 pk 7474: 15D, 15C)",
      "found": {
        "x": 1370,
        "y": 690,
        "width": 88,
        "height": 312
      }
    },
    {
      "source": 1,
      "x": 1365,
      "y": 287,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "code": "15D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.618,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a flip-flop pack, no type in the box; type from the parts list (2 pk 7474: 15D, 15C)",
      "found": {
        "x": 1373,
        "y": 239,
        "width": 82,
        "height": 309
      }
    },
    {
      "source": 1,
      "x": 3048,
      "y": 277,
      "width": 93,
      "height": 181,
      "kind": "chip",
      "code": "11D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.318,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a one-shot, 123 written in the box",
      "found": {
        "x": 3050,
        "y": 236,
        "width": 88,
        "height": 269
      }
    },
    {
      "source": 1,
      "x": 1360,
      "y": 1153,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "code": "15C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.426,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a flip-flop pack, no type in the box; type from the parts list (2 pk 7474: 15D, 15C)",
      "found": {
        "x": 1365,
        "y": 1131,
        "width": 90,
        "height": 254
      }
    },
    {
      "source": 1,
      "x": 2636,
      "y": 952,
      "width": 91,
      "height": 181,
      "kind": "chip",
      "code": "18D",
      "type": "74121",
      "readBy": "a person, 2026-12-24",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one-shot, 121 written in the box",
      "found": {
        "x": 2643,
        "y": 913,
        "width": 86,
        "height": 258
      }
    },
    {
      "source": 1,
      "x": 2014,
      "y": 1303,
      "width": 94,
      "height": 182,
      "kind": "chip",
      "code": "15C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.461,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a flip-flop pack, no type in the box; type from the parts list (2 pk 7474: 15D, 15C)",
      "found": {
        "x": 2020,
        "y": 1293,
        "width": 92,
        "height": 226
      }
    },
    {
      "source": 1,
      "x": 800,
      "y": 933,
      "width": 92,
      "height": 182,
      "kind": "chip",
      "code": "8D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a one-shot, 123 written in the box",
      "found": {
        "x": 802,
        "y": 922,
        "width": 88,
        "height": 201
      }
    },
    {
      "source": 1,
      "x": 800,
      "y": 923,
      "width": 91,
      "height": 206,
      "kind": "gate",
      "gate": "other",
      "code": "8D",
      "type": "74123",
      "readBy": "carried from chip box 7 at 8D, settled by a person",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "second box on one-shot 8D, found as a gate; the one-shot half has its own chip box"
    },
    {
      "source": 1,
      "x": 2159,
      "y": 2129,
      "width": 65,
      "height": 123,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "9A",
      "type": "7451",
      "readBy": "a person, 2026-12-24",
      "score": 0.455,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate; type from the parts list (2 pk 7451: 18B, 9A)",
      "found": {
        "x": 2157,
        "y": 2138,
        "width": 49,
        "height": 112
      }
    },
    {
      "source": 1,
      "x": 417,
      "y": 723,
      "width": 66,
      "height": 123,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "18B",
      "type": "7451",
      "readBy": "a person, 2026-12-24",
      "score": 0.378,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate; type from the parts list (2 pk 7451: 18B, 9A)",
      "found": {
        "x": 415,
        "y": 738,
        "width": 47,
        "height": 103
      }
    },
    {
      "source": 1,
      "x": 2902,
      "y": 320,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "8C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.384,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (2 pk 7408: 8C, 5D)",
      "found": {
        "x": 2901,
        "y": 315,
        "width": 66,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 2160,
      "y": 1892,
      "width": 33,
      "height": 94,
      "kind": "gate",
      "gate": "nand",
      "code": "5C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.358,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; type from the parts list (1 pk 7410)",
      "found": {
        "x": 2156,
        "y": 1909,
        "width": 53,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 3076,
      "y": 835,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.445,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 3071,
        "y": 816,
        "width": 46,
        "height": 92
      }
    },
    {
      "source": 1,
      "x": 2161,
      "y": 1642,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 2142,
        "y": 1609,
        "width": 57,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 2017,
      "y": 921,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "5D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.37,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (2 pk 7408: 8C, 5D)",
      "found": {
        "x": 2019,
        "y": 920,
        "width": 62,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1034,
      "y": 1196,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "8C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.408,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (2 pk 7408: 8C, 5D)",
      "found": {
        "x": 1030,
        "y": 1199,
        "width": 65,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2657,
      "y": 1645,
      "width": 63,
      "height": 124,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "9A",
      "type": "7451",
      "readBy": "a person, 2026-12-24",
      "score": 0.529,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate; type from the parts list (2 pk 7451: 18B, 9A)",
      "found": {
        "x": 2656,
        "y": 1669,
        "width": 43,
        "height": 88
      }
    },
    {
      "source": 1,
      "x": 2872,
      "y": 613,
      "width": 62,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "5D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.372,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (2 pk 7408: 8C, 5D)",
      "found": {
        "x": 2867,
        "y": 620,
        "width": 63,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1033,
      "y": 1387,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "8C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.437,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (2 pk 7408: 8C, 5D)",
      "found": {
        "x": 1036,
        "y": 1386,
        "width": 60,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1359,
      "y": 1594,
      "width": 63,
      "height": 94,
      "kind": "gate",
      "gate": "and",
      "code": "13B",
      "type": "74H11",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate; type from the parts list (1 pk 74H11)",
      "found": {
        "x": 1365,
        "y": 1591,
        "width": 48,
        "height": 78
      }
    },
    {
      "source": 1,
      "x": 687,
      "y": 180,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.35,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 683,
        "y": 170,
        "width": 45,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 1276,
      "y": 537,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "8C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (2 pk 7408: 8C, 5D)",
      "found": {
        "x": 1272,
        "y": 541,
        "width": 62,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 3223,
      "y": 644,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "5D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.3,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (2 pk 7408: 8C, 5D)",
      "found": {
        "x": 3222,
        "y": 646,
        "width": 58,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2425,
      "y": 1834,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.357,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 2412,
        "y": 1818,
        "width": 45,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 2667,
      "y": 628,
      "width": 62,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "5D",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.374,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (2 pk 7408: 8C, 5D)",
      "found": {
        "x": 2671,
        "y": 629,
        "width": 54,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 915,
      "y": 1404,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "13A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.34,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 898,
        "y": 1395,
        "width": 49,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2429,
      "y": 1010,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "17A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.354,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 2422,
        "y": 987,
        "width": 42,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 835,
      "y": 196,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "1B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.367,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 820,
        "y": 190,
        "width": 45,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2871,
      "y": 718,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "2D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 2856,
        "y": 710,
        "width": 45,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 832,
      "y": 535,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 828,
        "y": 530,
        "width": 44,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1207,
      "y": 2035,
      "width": 34,
      "height": 240,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.355,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "eight-input NAND gate; type from the parts list (1 pk 7430)",
      "found": {
        "x": 1207,
        "y": 2120,
        "width": 36,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 1328,
      "y": 1021,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "17A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.593,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 1326,
        "y": 1017,
        "width": 39,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2684,
      "y": 1667,
      "width": 37,
      "height": 70,
      "kind": "gate",
      "gate": "and-or-invert",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "right half of AND-OR-INVERT gate 9A found as a gate of its own; the gate has its own box"
    },
    {
      "source": 1,
      "x": 2013,
      "y": 1626,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.394,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 2009,
        "y": 1627,
        "width": 41,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2491,
      "y": 349,
      "width": 65,
      "height": 91,
      "kind": "gate",
      "gate": "and",
      "code": "13B",
      "type": "74H11",
      "readBy": "a person, 2026-12-24",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate; type from the parts list (1 pk 74H11)",
      "found": {
        "x": 2500,
        "y": 358,
        "width": 45,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2012,
      "y": 1819,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.43,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 2006,
        "y": 1817,
        "width": 48,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 416,
      "y": 972,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 418,
        "y": 979,
        "width": 39,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1540,
      "y": 1067,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.541,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 1541,
        "y": 1065,
        "width": 35,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1208,
      "y": 1799,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.537,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 1209,
        "y": 1795,
        "width": 33,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 271,
      "y": 649,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "17A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.646,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 271,
        "y": 646,
        "width": 36,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1211,
      "y": 1402,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "17A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.504,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 1212,
        "y": 1398,
        "width": 35,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2014,
      "y": 2140,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "9B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.489,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 2013,
        "y": 2142,
        "width": 35,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1158,
      "y": 345,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "1B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.551,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 1157,
        "y": 342,
        "width": 34,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2545,
      "y": 1820,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "9B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.504,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 2545,
        "y": 1823,
        "width": 36,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1209,
      "y": 1579,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "9B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.563,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 1210,
        "y": 1581,
        "width": 38,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 412,
      "y": 705,
      "width": 37,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "score": 0.341,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin number 1 and the top left corner of AND-OR-INVERT gate 18B; the gate has its own box"
    },
    {
      "source": 1,
      "x": 270,
      "y": 737,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.53,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 269,
        "y": 740,
        "width": 41,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1354,
      "y": 2124,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.597,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 1357,
        "y": 2123,
        "width": 35,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 685,
      "y": 445,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.494,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 688,
        "y": 447,
        "width": 34,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 536,
      "y": 636,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "1B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.542,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 535,
        "y": 637,
        "width": 36,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1540,
      "y": 1153,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.524,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 1542,
        "y": 1155,
        "width": 33,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2281,
      "y": 993,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.587,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 2284,
        "y": 998,
        "width": 36,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1212,
      "y": 1211,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "13A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.649,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 1214,
        "y": 1210,
        "width": 32,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1545,
      "y": 196,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.598,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 1547,
        "y": 203,
        "width": 37,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2046,
      "y": 1010,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "2D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.659,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 2048,
        "y": 1012,
        "width": 33,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1541,
      "y": 743,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.559,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 1543,
        "y": 748,
        "width": 38,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1545,
      "y": 289,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.676,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 1545,
        "y": 294,
        "width": 41,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 1328,
      "y": 1401,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.61,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 1331,
        "y": 1405,
        "width": 33,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 686,
      "y": 268,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.674,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 689,
        "y": 271,
        "width": 36,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 686,
      "y": 357,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.657,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 688,
        "y": 362,
        "width": 36,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1157,
      "y": 551,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "13A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.676,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 1159,
        "y": 550,
        "width": 30,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 3077,
      "y": 629,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "2D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.687,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 3078,
        "y": 629,
        "width": 32,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1447,
      "y": 1021,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.638,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 1450,
        "y": 1027,
        "width": 34,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2077,
      "y": 539,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.664,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 2079,
        "y": 545,
        "width": 38,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2165,
      "y": 995,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "2D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.622,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 2166,
        "y": 995,
        "width": 30,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 825,
      "y": 1503,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "9B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.597,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 827,
        "y": 1506,
        "width": 33,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 563,
      "y": 1353,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.642,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 565,
        "y": 1359,
        "width": 34,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2011,
      "y": 2055,
      "width": 36,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "9B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.55,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 2014,
        "y": 2058,
        "width": 33,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 949,
      "y": 374,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.676,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 952,
        "y": 381,
        "width": 36,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 416,
      "y": 1091,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "13A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.679,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 418,
        "y": 1091,
        "width": 30,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2013,
      "y": 2228,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "9B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.609,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 2015,
        "y": 2233,
        "width": 32,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 269,
      "y": 959,
      "width": 35,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.645,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 271,
        "y": 963,
        "width": 37,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 831,
      "y": 623,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.624,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)",
      "found": {
        "x": 833,
        "y": 627,
        "width": 32,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 561,
      "y": 1560,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.603,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 3B, 18C, 12C, 9B)",
      "found": {
        "x": 563,
        "y": 1567,
        "width": 36,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 1037,
      "y": 432,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "1B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.602,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (3 pk 7402: 1B, 13A, 2D)",
      "found": {
        "x": 1040,
        "y": 437,
        "width": 28,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2632,
      "y": 1304,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "code": "8D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a one-shot, 123 written in the box"
    },
    {
      "source": 1,
      "x": 2638,
      "y": 277,
      "width": 93,
      "height": 180,
      "kind": "chip",
      "code": "11D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a one-shot, 123 written in the box"
    },
    {
      "source": 1,
      "x": 2278,
      "y": 1847,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "code": "6B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; NAND gate; type from the parts list (4 pk 7400: 3A, 2C, 17A, 6B)"
    },
    {
      "source": 1,
      "x": 979,
      "y": 549,
      "width": 33,
      "height": 93,
      "kind": "gate",
      "code": "5C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list (1 pk 7410)"
    },
    {
      "source": 1,
      "x": 2160,
      "y": 1774,
      "width": 34,
      "height": 93,
      "kind": "gate",
      "code": "5C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list (1 pk 7410)"
    },
    {
      "source": 1,
      "x": 739,
      "y": 1371,
      "width": 62,
      "height": 94,
      "kind": "gate",
      "code": "13B",
      "type": "74H11",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: and; three-input AND gate; type from the parts list (1 pk 74H11)"
    }
  ]
}
