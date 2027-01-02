{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 11,
    "modified": "2027-01-02T01:17:23Z"
  },
  "sheet": {
    "id": "4A20",
    "title": "TIME CONTROL",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 142
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list as printed: 6 pk 7400, 1 74S02, 1 7402, 1 74S04, 4 7404, 2 7408, 1 DC10-35, 1 pk 74S10, 4 7410, 2 74S11, 4 7420, 1 7430, 2 7432, 1 7437, 1 pk 7451, 2 74S64, 1 7474, 3 74S112, 1 74132, 1 74154, 1 74157. That is 40 packs, and 40 positions are drawn.\nsheet 1: Types printed in the box: 74S112 at 2D (two halves), 4D (two halves) and 14D (two halves); 7474 at 10B (two halves); 74157 at 14A; 74154 at 11-12A (the position is printed \"11-12 A\"); \"DC10 -35T\" at 2E, the catalogue file is DC1035T.\nsheet 1: 8D and 16A: the symbol prints S64 under it, written in full as 74S64 (parts list 2 pk 74S64). 6E and 8B: the symbols print S11 (6E pins 5,4,3 to 6 and pins 13,2,1 to 12; 8B both gates); the 6E gate with pins 11,10,9 to 8 prints S only. Written in full as 74S11 (parts list 2 pk 74S11). All four are on the inferred line because the print is short.\nsheet 1: 4E (six inverters, S printed under five of them; the one with pins 5 and 6 at the delay line has no S), 2C (three NOR gates marked S) and 6D (two three-input NAND gates marked S): no type number at the symbol. 74S04, 74S02 and 74S10 are the only S inverter, S NOR and S three-input NAND lines of the parts list.\nsheet 1: Gates with no type and no letter at the symbol, typed from the parts list by symbol kind and count: plain two-input NAND box = 7400 (6 positions: 6C 10C 4B 6B 18A 12D, list 6 pk); NOR box with a cross = 7402 (10D, list 1); inverter = 7404 (4C 6A 18B 18E, list 4); AND = 7408 (2A 16C, list 2); three-input NAND = 7410 (8C 14B 16B 18D, list 4); four-input NAND = 7420 (8A 4A 18C 10E, list 4); the NAND with eight inputs = 7430 (12B, list 1); OR = 7432 (14C 12C, list 2); the two by two AND-OR-INVERT = 7451 (16D, list 1). 8E is drawn as the pointed box that catalog/symbols/nd1976/7437.png shows for the 7437 (list 1 pk 7437). 2B is drawn as the box with its top and bottom lines drawn past it that catalog/symbols/nd1976/74132.png shows for the 74132 (list 1 pk 74132). The drawn pin numbers of every one of these fit the catalogue pins of the type.\nsheet 1: Level digits: at many names the small 0 is filled in with ink in the scan and shows as a round dot (LTC2 at 2D pin 6, FETCH at circle 41 and at 6E pin 3 and 18C pin 5, DBL at 6E pin 4, TR12 at 12C pin 9, IGRANT at 14C pin 5, T1 at circle 75, PERM, HSEL, ACTLOOP at 6D pin 6 and others). A level digit 1 is drawn as an upright stroke; the round dot is read as 0.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nsheet 1: P: the circled numbers. The names printed at circles 4 to 95 are the card's own (TC2 at 11, TC1 at 13, MIR and TR lines), not the I/O bus names of catalog/connectors/nord10-io-card-backplane.json, and no supply circle is drawn: the plug is written NORD10-CARD-EDGE with no connector line.\nsheet 1: 2E: pin 1 on top to the OSC line; pins 2, 3, 4 (taps printed 10, 20, 30) and pins 12, 11, 10, 9 (taps 60 to 90) are short stubs; pin 5 (tap 40) is D40, pin 6 (tap 50) is D50, pin 8 at the bottom (100) is D100; pin 7 to a ground symbol; pin 14 has a line to the text N.C.\nsheet 1: R-4E-1 is printed \"47\" with the ohm sign, between 4E pin 6 and the dot at 4E pin 11. C-4E-1 is printed \"C=\" (the second mark is a small blot) and 150pF, from that dot to a ground symbol.\nsheet 1: The page prints \"OSC1: 64-66 ns\" and \"u-cycle: 255-265 ns\" beside the oscillator.\nsheet 1: OSC: the upright line at x 857 joins the OSC diamond, the wire from 2E pin 1 (dot), 8E pin 6 (dot), 2D pin 13 (dot) and ends at 4E pin 9.\nsheet 1: Net 1: the page draws +5V, a 1k resistor and a diamond with the name \"1\" (below the 4D flip-flop of LTC0). Every pin on this net carries the printed name \"1\".\nsheet 1: 8D: the box is cut in four parts: pins 13, 12, 1, 11; pins 10, 9 (joined by a dot, LMCL); pins 4, 5, 6; pins 3, 2.\nsheet 1: R-14D-1 is printed 470 with the ohm sign, from the +5V bar to the dot on the MDRY line at circle 36. A diamond with no name hangs on the same dot.\nsheet 1: 4D, the half with pins 3, 1, 2, 4, 5, 6, 15: the diamond at pin 5 (drawn at the Q mark) prints LTC0 with level digit 0, the diamond at pin 6 prints LTC0 with level digit 1. Written as printed.\nsheet 1: 2D pins 15 and 10 are joined by a dot to the name \"1\"; 2D pin 14 and 4D pin 4 are joined by a dot to the name LMCL0.\nsheet 1: ROMRQ: the wire from 18A pin 11 carries two names, ROMRQ1 at circle 91 and T04 with level digit 0 at a diamond. 14D pin 10 prints ROMRQ1 and 12D pin 13 prints T040; both are this wire.\nsheet 1: 14D: only the outputs at pins 5 and 9 are drawn; pins 6 and 7 are not on the page.\nsheet 1: T5~: circle 38 prints T50 and under it (T560) in brackets.\nsheet 1: The diamond at 4C pin 12 (circle 57, CPKL1) and the diamonds at circle 75 (T10), circle 8 (T31) and circle 40 (MIRKL1) have no name of their own; the name at the circle is used.\nsheet 1: 10C: two latches of crossed NAND gates. The crossing wires have no dot: 10C pin 8 goes to pin 12 and to 2C pin 6, pin 11 goes to pin 10; 10C pin 6 goes to pin 2 and to 6C pin 2, pin 3 goes to pin 4.\nsheet 1: 16D: pins 3 and 4 are joined by a dot to 2C pin 4; pins 13 and 9 are joined by a dot to LTC10.\nsheet 1: At 14B: the MIR310 line has a dot at x 1708 and goes up to pin 13 and down to pin 9; the T11 line crosses it with no dot and ends on the upright line between pins 1 and 11; the MIR24 line from circle 27 goes down at x 1590, crosses both with no dot, and reaches the dot at pin 10, from where it runs on to 4B pin 5. The wire from 6A pin 6 has a dot at pin 2 and runs up and over to 4B pin 1.\nsheet 1: R-2B-1 is printed 1k, from the +5V bar to the dot on the MCL line at circle 47.\nsheet 1: FETCH with level digit 0 is printed at TWO different wires: at a diamond on the output of 12B pin 8 (the wire that also goes to circle 4 CYCL30, to 2A pins 1, 2 and 13), and under circle 41 on the output of 2A pin 3. The wire of 12B pin 8 is named CYCL3~ after its circle; the wire of 2A pin 3 is named 2A_3. The four inputs that carry only the name FETCH0 (6E pin 3, 16C pin 5, 18C pin 5, 10D pin 8) are open: the page does not say which of the two wires they are on.\nsheet 1: 12B: pins 11, 3 and 4 are joined by two dots to 6C pin 11.\nsheet 1: 16A: the box is cut in four parts: pins 11, 13, 12, 1; pins 2, 3; pins 6, 5, 4; pins 10, 9. Pins 6 and 5 are joined by a bracket with a dot to FIND1; pins 10 and 9 are joined by a bracket with a dot to 18B pin 4.\nsheet 1: 16A pins 13, 12 and 1: the name WRITE1 ends at a dot (x 3063, y 1667) on an upright bracket. The bracket's lower end turns right and reaches the box under the number 1 (y 1698): pin 1 is read. Its upper end turns right under the number 13 (y 1638) but only 5 pixels of that line are left in the scan; the box edge has a small tick at that height. At the height of the dot (y 1667), under the number 12, the box edge has a small tick and no line is left between. Pins 13 and 12 are placed on WRITE from the bracket shape and the ticks, not from a whole line: they are on the inferred line. OPEN for a person: look at the paper original.\nsheet 1: 11-12A: fifteen output lines, pins 1 to 11 and 13 to 16, each with its number above the line; the names TR00 to TR140 are printed in one column to the right of the circles, one per line in the same order. Pins 2 (TR10) and 14 (TR120) end at diamonds with no circle. Pin 17 and pin 12 are not drawn.\nsheet 1: The four upright lines from the dots on MIR4 to MIR7 cross the other MIR lines and the IR lines with no dot: MIR4 to 14A pin 3, MIR5 to pin 13, MIR6 to pin 10, MIR7 to pin 6.\nsheet 1: Circle 51 has no name: it is joined by a dot to the wire from 12C pin 11 to circle 16 (STSRD0).\nPins drawn as unconnected stubs: 2E.10 2E.11 2E.12 2E.14 2E.2 2E.3 2E.4 2E.9\nOPEN, pins not settled from the drawing (left out of every net): 10D.8 16C.5 18C.5 6E.3"
  },
  "parts": [
    {
      "ref": "11-12A",
      "type": "74154",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4D",
      "type": "74S112",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2E",
      "type": "DC1035T",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14D",
      "type": "74S112",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2D",
      "type": "74S112",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16D",
      "type": "7451",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "7408",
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
      "ref": "16C",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6D",
      "type": "74S10",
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
      "ref": "12C",
      "type": "7432",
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
      "ref": "8A",
      "type": "7420",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "74132",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8E",
      "type": "7437",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10E",
      "type": "7420",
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
      "ref": "2C",
      "type": "74S02",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12D",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18D",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "7420",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "7420",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4E",
      "type": "74S04",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18E",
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
      "ref": "18B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6E",
      "type": "74S11",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "74S11",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-4E-1",
      "type": "C",
      "confidence": "read",
      "value": "150PF",
      "page": "1"
    },
    {
      "ref": "R-14D-1",
      "type": "R",
      "confidence": "read",
      "value": "470OHM",
      "page": "1"
    },
    {
      "ref": "R-2B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-4E-1",
      "type": "R",
      "confidence": "read",
      "value": "47OHM",
      "page": "1"
    },
    {
      "ref": "R-4E-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "6C/6",
      "part": "6C",
      "kind": "nand",
      "inputs": [
        5,
        4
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
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6C/3",
      "part": "6C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "6C/11",
      "part": "6C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "10C/8",
      "part": "10C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10C/11",
      "part": "10C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "10C/6",
      "part": "10C",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10C/3",
      "part": "10C",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "4B/8",
      "part": "4B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4B/3",
      "part": "4B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "4B/6",
      "part": "4B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4B/11",
      "part": "4B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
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
      "id": "18A/11",
      "part": "18A",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "18A/8",
      "part": "18A",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "18A/6",
      "part": "18A",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "18A/3",
      "part": "18A",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "12D/3",
      "part": "12D",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "12D/6",
      "part": "12D",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12D/11",
      "part": "12D",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "2C/10",
      "part": "2C",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "2C/13",
      "part": "2C",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "2C/4",
      "part": "2C",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "10D/10",
      "part": "10D",
      "kind": "nor",
      "inputs": [
        8,
        9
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
      "id": "4E/6",
      "part": "4E",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4E/10",
      "part": "4E",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "4E/4",
      "part": "4E",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "4E/8",
      "part": "4E",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4E/2",
      "part": "4E",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "4E/12",
      "part": "4E",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "4C/8",
      "part": "4C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4C/12",
      "part": "4C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "4C/4",
      "part": "4C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "4C/10",
      "part": "4C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "4C/2",
      "part": "4C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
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
      "id": "18E/4",
      "part": "18E",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "18E/2",
      "part": "18E",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "18E/12",
      "part": "18E",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "18E/10",
      "part": "18E",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "2A/8",
      "part": "2A",
      "kind": "and",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2A/3",
      "part": "2A",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "2A/11",
      "part": "2A",
      "kind": "and",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "2A/6",
      "part": "2A",
      "kind": "and",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16C/6",
      "part": "16C",
      "kind": "and",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16C/3",
      "part": "16C",
      "kind": "and",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "16C/11",
      "part": "16C",
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "16C/8",
      "part": "16C",
      "kind": "and",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6D/6",
      "part": "6D",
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
      "id": "6D/8",
      "part": "6D",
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
      "id": "8C/8",
      "part": "8C",
      "kind": "nand",
      "inputs": [
        11,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8C/12",
      "part": "8C",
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
      "id": "8C/6",
      "part": "8C",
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
      "id": "14B/12",
      "part": "14B",
      "kind": "nand",
      "inputs": [
        2,
        13,
        1
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "14B/8",
      "part": "14B",
      "kind": "nand",
      "inputs": [
        11,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14B/6",
      "part": "14B",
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
      "id": "16B/12",
      "part": "16B",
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
      "id": "16B/6",
      "part": "16B",
      "kind": "nand",
      "inputs": [
        5,
        3,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16B/8",
      "part": "16B",
      "kind": "nand",
      "inputs": [
        11,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "18D/8",
      "part": "18D",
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
      "id": "6E/6",
      "part": "6E",
      "kind": "and",
      "inputs": [
        5,
        4,
        3
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "6E/12",
      "part": "6E",
      "kind": "and",
      "inputs": [
        13,
        2,
        1
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "6E/8",
      "part": "6E",
      "kind": "and",
      "inputs": [
        11,
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8B/8",
      "part": "8B",
      "kind": "and",
      "inputs": [
        11,
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8B/12",
      "part": "8B",
      "kind": "and",
      "inputs": [
        13,
        1,
        2
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "8A/8",
      "part": "8A",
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
      "id": "8A/6",
      "part": "8A",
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
      "id": "4A/8",
      "part": "4A",
      "kind": "nand",
      "inputs": [
        9,
        10,
        13,
        12
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4A/6",
      "part": "4A",
      "kind": "nand",
      "inputs": [
        4,
        2,
        1,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "18C/6",
      "part": "18C",
      "kind": "nand",
      "inputs": [
        2,
        4,
        1,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "18C/8",
      "part": "18C",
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
      "id": "10E/6",
      "part": "10E",
      "kind": "nand",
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
      "id": "10E/8",
      "part": "10E",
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
      "id": "12B/8",
      "part": "12B",
      "kind": "nand",
      "inputs": [
        11,
        3,
        4,
        6,
        5,
        1,
        2,
        12
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14C/11",
      "part": "14C",
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "14C/3",
      "part": "14C",
      "kind": "or",
      "inputs": [
        2,
        1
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
      "id": "12C/8",
      "part": "12C",
      "kind": "or",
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
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "12C/3",
      "part": "12C",
      "kind": "or",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "8E/6",
      "part": "8E",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8E/3",
      "part": "8E",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "8E/8",
      "part": "8E",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8E/11",
      "part": "8E",
      "kind": "nand",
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
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "2B/11",
      "part": "2B",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "16D/6",
      "part": "16D",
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
      "id": "16D/8",
      "part": "16D",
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
      "id": "8D/8",
      "part": "8D",
      "kind": "and-or-invert",
      "inputs": [
        13,
        12,
        1,
        11,
        10,
        9,
        4,
        5,
        6,
        3,
        2
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "16A/8",
      "part": "16A",
      "kind": "and-or-invert",
      "inputs": [
        11,
        13,
        12,
        1,
        2,
        3,
        6,
        5,
        4,
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "OSC",
      "active": "high",
      "pins": [
        {
          "at": "8E.6",
          "confidence": "read"
        },
        {
          "at": "2E.1",
          "confidence": "read"
        },
        {
          "at": "2D.13",
          "confidence": "read"
        },
        {
          "at": "4E.9",
          "confidence": "read"
        },
        {
          "at": "8C.3",
          "confidence": "read"
        },
        {
          "at": "10E.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D40",
      "active": "high",
      "pins": [
        {
          "at": "2E.5",
          "confidence": "read"
        },
        {
          "at": "4E.5",
          "confidence": "read"
        },
        {
          "at": "6C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4E_6",
      "active": "none",
      "pins": [
        {
          "at": "4E.6",
          "confidence": "read"
        },
        {
          "at": "R-4E-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4E_11",
      "active": "none",
      "pins": [
        {
          "at": "R-4E-1.2",
          "confidence": "read"
        },
        {
          "at": "4E.11",
          "confidence": "read"
        },
        {
          "at": "C-4E-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "C-4E-1.2",
          "confidence": "read"
        },
        {
          "at": "2E.7",
          "confidence": "read"
        },
        {
          "at": "14D.3",
          "confidence": "read"
        },
        {
          "at": "14D.11",
          "confidence": "read"
        },
        {
          "at": "14A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DOSC",
      "active": "high",
      "pins": [
        {
          "at": "4E.10",
          "confidence": "read"
        },
        {
          "at": "8E.5",
          "confidence": "read"
        },
        {
          "at": "8C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D50",
      "active": "high",
      "pins": [
        {
          "at": "2E.6",
          "confidence": "read"
        },
        {
          "at": "18E.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D100",
      "active": "high",
      "pins": [
        {
          "at": "2E.8",
          "confidence": "read"
        },
        {
          "at": "8C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_8",
      "active": "none",
      "pins": [
        {
          "at": "8D.8",
          "confidence": "read"
        },
        {
          "at": "8E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6E_6",
      "active": "none",
      "pins": [
        {
          "at": "6E.6",
          "confidence": "read"
        },
        {
          "at": "8D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRDRY",
      "active": "low",
      "printed": "MIRDRY~",
      "pins": [
        {
          "at": "14D.9",
          "confidence": "read"
        },
        {
          "at": "8D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T37",
      "active": "high",
      "pins": [
        {
          "at": "2C.13",
          "confidence": "read"
        },
        {
          "at": "4C.13",
          "confidence": "read"
        },
        {
          "at": "8D.12",
          "confidence": "read"
        },
        {
          "at": "8D.4",
          "confidence": "read"
        },
        {
          "at": "2D.1",
          "confidence": "read"
        },
        {
          "at": "10E.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DBINT",
      "active": "low",
      "printed": "DBINT~",
      "pins": [
        {
          "at": "16C.11",
          "confidence": "read"
        },
        {
          "at": "8D.1",
          "confidence": "read"
        },
        {
          "at": "8D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LMCL",
      "active": "high",
      "pins": [
        {
          "at": "4E.12",
          "confidence": "read"
        },
        {
          "at": "8D.10",
          "confidence": "read"
        },
        {
          "at": "8D.9",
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
          "at": "14D.5",
          "confidence": "read"
        },
        {
          "at": "8D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T1",
      "active": "high",
      "pins": [
        {
          "at": "6E.8",
          "confidence": "read"
        },
        {
          "at": "6C.10",
          "confidence": "read"
        },
        {
          "at": "8D.3",
          "confidence": "read"
        },
        {
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        },
        {
          "at": "14B.11",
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
          "at": "8D.2",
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
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "R-14D-1.2",
          "confidence": "read"
        },
        {
          "at": "14D.1",
          "confidence": "read"
        },
        {
          "at": "2B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-14D-1.1",
          "confidence": "read"
        },
        {
          "at": "R-4E-2.1",
          "confidence": "read"
        },
        {
          "at": "R-2B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4D_9",
      "active": "none",
      "pins": [
        {
          "at": "4D.9",
          "confidence": "read"
        },
        {
          "at": "2B.2",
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
          "at": "4D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_8",
      "active": "none",
      "pins": [
        {
          "at": "4C.8",
          "confidence": "read"
        },
        {
          "at": "4D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "R-4E-2.2",
          "confidence": "read"
        },
        {
          "at": "4D.14",
          "confidence": "read"
        },
        {
          "at": "14D.2",
          "confidence": "read"
        },
        {
          "at": "2D.15",
          "confidence": "read"
        },
        {
          "at": "2D.10",
          "confidence": "read"
        },
        {
          "at": "4D.15",
          "confidence": "read"
        },
        {
          "at": "14D.12",
          "confidence": "read"
        },
        {
          "at": "14D.14",
          "confidence": "read"
        },
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "10B.13",
          "confidence": "read"
        },
        {
          "at": "10B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LTC0",
      "active": "low",
      "printed": "LTC0~",
      "pins": [
        {
          "at": "4D.5",
          "confidence": "read"
        },
        {
          "at": "14D.4",
          "confidence": "read"
        },
        {
          "at": "2D.12",
          "confidence": "read"
        },
        {
          "at": "6E.1",
          "confidence": "read"
        },
        {
          "at": "18A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LTC0",
      "active": "high",
      "pins": [
        {
          "at": "4D.6",
          "confidence": "read"
        },
        {
          "at": "4E.1",
          "confidence": "read"
        },
        {
          "at": "2D.11",
          "confidence": "read"
        },
        {
          "at": "2C.12",
          "confidence": "read"
        },
        {
          "at": "6D.9",
          "confidence": "read"
        },
        {
          "at": "6E.9",
          "confidence": "read"
        },
        {
          "at": "10E.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LTC1",
      "active": "high",
      "pins": [
        {
          "at": "2D.9",
          "confidence": "read"
        },
        {
          "at": "4D.3",
          "confidence": "read"
        },
        {
          "at": "6E.2",
          "confidence": "read"
        },
        {
          "at": "6C.5",
          "confidence": "read"
        },
        {
          "at": "6C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LTC1",
      "active": "low",
      "printed": "LTC1~",
      "pins": [
        {
          "at": "2D.7",
          "confidence": "read"
        },
        {
          "at": "2C.8",
          "confidence": "read"
        },
        {
          "at": "4D.2",
          "confidence": "read"
        },
        {
          "at": "2C.11",
          "confidence": "read"
        },
        {
          "at": "6D.11",
          "confidence": "read"
        },
        {
          "at": "6E.10",
          "confidence": "read"
        },
        {
          "at": "10C.13",
          "confidence": "read"
        },
        {
          "at": "18A.12",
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
          "at": "10D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LTC2",
      "active": "high",
      "pins": [
        {
          "at": "2D.5",
          "confidence": "read"
        },
        {
          "at": "4E.3",
          "confidence": "read"
        },
        {
          "at": "2C.9",
          "confidence": "read"
        },
        {
          "at": "6C.4",
          "confidence": "read"
        },
        {
          "at": "10C.5",
          "confidence": "read"
        },
        {
          "at": "6C.12",
          "confidence": "read"
        },
        {
          "at": "10D.6",
          "confidence": "read"
        },
        {
          "at": "16D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LTC2",
      "active": "low",
      "printed": "LTC2~",
      "pins": [
        {
          "at": "2D.6",
          "confidence": "read"
        },
        {
          "at": "6E.13",
          "confidence": "read"
        },
        {
          "at": "6D.5",
          "confidence": "read"
        },
        {
          "at": "6D.10",
          "confidence": "read"
        },
        {
          "at": "6E.11",
          "confidence": "read"
        },
        {
          "at": "2C.5",
          "confidence": "read"
        },
        {
          "at": "12D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LMCL",
      "active": "low",
      "printed": "LMCL~",
      "pins": [
        {
          "at": "8E.3",
          "confidence": "read"
        },
        {
          "at": "4E.13",
          "confidence": "read"
        },
        {
          "at": "2D.4",
          "confidence": "read"
        },
        {
          "at": "2D.14",
          "confidence": "read"
        },
        {
          "at": "4D.4",
          "confidence": "read"
        },
        {
          "at": "10C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RET3",
      "active": "low",
      "printed": "RET3~",
      "pins": [
        {
          "at": "16C.8",
          "confidence": "read"
        },
        {
          "at": "2D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RET7",
      "active": "high",
      "pins": [
        {
          "at": "16C.3",
          "confidence": "read"
        },
        {
          "at": "2D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4E_8",
      "active": "none",
      "pins": [
        {
          "at": "4E.8",
          "confidence": "read"
        },
        {
          "at": "4D.1",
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
          "at": "4E.4",
          "confidence": "read"
        },
        {
          "at": "P.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TC1",
      "active": "high",
      "pins": [
        {
          "at": "2C.10",
          "confidence": "read"
        },
        {
          "at": "P.13",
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
          "at": "4E.2",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_12",
      "active": "none",
      "pins": [
        {
          "at": "8C.12",
          "confidence": "read"
        },
        {
          "at": "14D.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROMRQ",
      "active": "high",
      "pins": [
        {
          "at": "18A.11",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "14D.10",
          "confidence": "read"
        },
        {
          "at": "12D.13",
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
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "14D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPKL",
      "active": "high",
      "pins": [
        {
          "at": "4C.12",
          "confidence": "read"
        },
        {
          "at": "P.57",
          "confidence": "read"
        },
        {
          "at": "10B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T3",
      "active": "high",
      "pins": [
        {
          "at": "6E.12",
          "confidence": "read"
        },
        {
          "at": "4C.3",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "8C.4",
          "confidence": "read"
        },
        {
          "at": "4D.13",
          "confidence": "read"
        },
        {
          "at": "12D.5",
          "confidence": "read"
        },
        {
          "at": "6B.13",
          "confidence": "read"
        },
        {
          "at": "6B.2",
          "confidence": "read"
        },
        {
          "at": "18A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SHKL",
      "active": "high",
      "pins": [
        {
          "at": "4C.4",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SHCKL",
      "active": "high",
      "pins": [
        {
          "at": "8C.6",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TERM",
      "active": "low",
      "printed": "TERM~",
      "pins": [
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "6D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR31",
      "active": "high",
      "pins": [
        {
          "at": "10B.9",
          "confidence": "read"
        },
        {
          "at": "6D.4",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
        },
        {
          "at": "10D.2",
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
          "at": "10B.8",
          "confidence": "read"
        },
        {
          "at": "14B.13",
          "confidence": "read"
        },
        {
          "at": "14B.9",
          "confidence": "read"
        },
        {
          "at": "16B.9",
          "confidence": "read"
        },
        {
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "18C.12",
          "confidence": "read"
        },
        {
          "at": "8B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ACTLOOP",
      "active": "low",
      "printed": "ACTLOOP~",
      "pins": [
        {
          "at": "6D.6",
          "confidence": "read"
        },
        {
          "at": "4C.11",
          "confidence": "read"
        },
        {
          "at": "6E.5",
          "confidence": "read"
        },
        {
          "at": "2A.9",
          "confidence": "read"
        },
        {
          "at": "10E.10",
          "confidence": "read"
        },
        {
          "at": "6B.10",
          "confidence": "read"
        },
        {
          "at": "6B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ACTLOOP",
      "active": "high",
      "pins": [
        {
          "at": "4C.10",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "8C.5",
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
          "at": "6D.8",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "10B.1",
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
          "at": "6C.6",
          "confidence": "read"
        },
        {
          "at": "P.38",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RKL",
      "active": "high",
      "pins": [
        {
          "at": "6C.8",
          "confidence": "read"
        },
        {
          "at": "P.42",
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
          "at": "18A.9",
          "confidence": "read"
        },
        {
          "at": "10B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRKL",
      "active": "high",
      "pins": [
        {
          "at": "10E.6",
          "confidence": "read"
        },
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "10B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_8",
      "active": "none",
      "pins": [
        {
          "at": "10C.8",
          "confidence": "read"
        },
        {
          "at": "10C.12",
          "confidence": "read"
        },
        {
          "at": "2C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_11",
      "active": "none",
      "pins": [
        {
          "at": "10C.11",
          "confidence": "read"
        },
        {
          "at": "10C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_4",
      "active": "none",
      "pins": [
        {
          "at": "2C.4",
          "confidence": "read"
        },
        {
          "at": "16D.3",
          "confidence": "read"
        },
        {
          "at": "16D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRUE",
      "active": "high",
      "pins": [
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "16D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_3",
      "active": "none",
      "pins": [
        {
          "at": "6C.3",
          "confidence": "read"
        },
        {
          "at": "16D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPCLD",
      "active": "low",
      "printed": "MPCLD~",
      "pins": [
        {
          "at": "16D.6",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_6",
      "active": "none",
      "pins": [
        {
          "at": "10C.6",
          "confidence": "read"
        },
        {
          "at": "10C.2",
          "confidence": "read"
        },
        {
          "at": "6C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_3",
      "active": "none",
      "pins": [
        {
          "at": "10C.3",
          "confidence": "read"
        },
        {
          "at": "10C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PRIVINT",
      "active": "low",
      "printed": "PRIVINT~",
      "pins": [
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "10C.1",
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
          "at": "11-12A.13",
          "confidence": "read"
        },
        {
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "14C.12",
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
          "at": "8E.8",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "14C.13",
          "confidence": "read"
        },
        {
          "at": "14C.2",
          "confidence": "read"
        },
        {
          "at": "12C.1",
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
          "at": "11-12A.14",
          "confidence": "read"
        },
        {
          "at": "14C.1",
          "confidence": "read"
        },
        {
          "at": "14B.4",
          "confidence": "read"
        },
        {
          "at": "12C.9",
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
          "at": "12D.1",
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
          "at": "14C.3",
          "confidence": "read"
        },
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "18C.4",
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
          "at": "12D.2",
          "confidence": "read"
        },
        {
          "at": "10E.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_3",
      "active": "none",
      "pins": [
        {
          "at": "12D.3",
          "confidence": "read"
        },
        {
          "at": "12D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CIKL",
      "active": "high",
      "pins": [
        {
          "at": "12D.6",
          "confidence": "read"
        },
        {
          "at": "P.14",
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
          "at": "2A.4",
          "confidence": "read"
        },
        {
          "at": "6E.4",
          "confidence": "read"
        },
        {
          "at": "16C.10",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "read"
        },
        {
          "at": "16D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_8",
      "active": "none",
      "pins": [
        {
          "at": "2A.8",
          "confidence": "read"
        },
        {
          "at": "10E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18E_4",
      "active": "none",
      "pins": [
        {
          "at": "18E.4",
          "confidence": "read"
        },
        {
          "at": "10E.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_8",
      "active": "none",
      "pins": [
        {
          "at": "16D.8",
          "confidence": "read"
        },
        {
          "at": "18E.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18E_2",
      "active": "none",
      "pins": [
        {
          "at": "18E.2",
          "confidence": "read"
        },
        {
          "at": "10E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPCKL",
      "active": "high",
      "pins": [
        {
          "at": "10E.8",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE",
      "active": "high",
      "pins": [
        {
          "at": "18B.8",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "14C.4",
          "confidence": "read"
        },
        {
          "at": "16A.1",
          "confidence": "read"
        },
        {
          "at": "16A.12",
          "confidence": "inferred"
        },
        {
          "at": "16A.13",
          "confidence": "inferred"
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
          "at": "14B.3",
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
          "at": "8E.11",
          "confidence": "read"
        },
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "14B.5",
          "confidence": "read"
        },
        {
          "at": "12C.10",
          "confidence": "read"
        },
        {
          "at": "12C.12",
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
          "at": "18A.4",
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
          "at": "18A.6",
          "confidence": "read"
        },
        {
          "at": "P.86",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR24",
      "active": "high",
      "pins": [
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "6A.5",
          "confidence": "read"
        },
        {
          "at": "14B.10",
          "confidence": "read"
        },
        {
          "at": "4B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_6",
      "active": "none",
      "pins": [
        {
          "at": "6A.6",
          "confidence": "read"
        },
        {
          "at": "14B.2",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "AAKL",
      "active": "low",
      "printed": "AAKL~",
      "pins": [
        {
          "at": "14B.12",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BAKL",
      "active": "low",
      "printed": "BAKL~",
      "pins": [
        {
          "at": "14B.8",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WREN",
      "active": "high",
      "pins": [
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "4B.2",
          "confidence": "read"
        },
        {
          "at": "4B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_3",
      "active": "none",
      "pins": [
        {
          "at": "4B.3",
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
          "at": "6B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ACKL",
      "active": "high",
      "pins": [
        {
          "at": "6B.11",
          "confidence": "read"
        },
        {
          "at": "P.31",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_6",
      "active": "none",
      "pins": [
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "6B.5",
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
          "at": "6B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BCKL",
      "active": "high",
      "pins": [
        {
          "at": "6B.3",
          "confidence": "read"
        },
        {
          "at": "P.26",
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
          "at": "16B.6",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "18B.9",
          "confidence": "read"
        },
        {
          "at": "4B.12",
          "confidence": "read"
        },
        {
          "at": "18D.9",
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
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "4C.1",
          "confidence": "read"
        },
        {
          "at": "4B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IODEST",
      "active": "high",
      "pins": [
        {
          "at": "4C.2",
          "confidence": "read"
        },
        {
          "at": "8E.9",
          "confidence": "read"
        },
        {
          "at": "10D.12",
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
          "at": "16B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T123",
      "active": "high",
      "pins": [
        {
          "at": "18B.2",
          "confidence": "read"
        },
        {
          "at": "16B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T123",
      "active": "low",
      "printed": "T123~",
      "pins": [
        {
          "at": "12D.11",
          "confidence": "read"
        },
        {
          "at": "18B.1",
          "confidence": "read"
        },
        {
          "at": "11-12A.18",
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
          "at": "16B.8",
          "confidence": "read"
        },
        {
          "at": "P.15",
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
          "at": "18B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_6",
      "active": "none",
      "pins": [
        {
          "at": "18B.6",
          "confidence": "read"
        },
        {
          "at": "18A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "NJMP",
      "active": "low",
      "printed": "NJMP~",
      "pins": [
        {
          "at": "18A.8",
          "confidence": "read"
        },
        {
          "at": "16C.2",
          "confidence": "read"
        },
        {
          "at": "18C.1",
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
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "8B.11",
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
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "8B.10",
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
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BINT",
      "active": "low",
      "printed": "BINT~",
      "pins": [
        {
          "at": "8B.8",
          "confidence": "read"
        },
        {
          "at": "16C.12",
          "confidence": "read"
        },
        {
          "at": "16C.13",
          "confidence": "read"
        },
        {
          "at": "18C.2",
          "confidence": "read"
        },
        {
          "at": "18C.13",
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
          "at": "16C.9",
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
          "at": "11-12A.16",
          "confidence": "read"
        },
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "8C.1",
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
          "at": "11-12A.1",
          "confidence": "read"
        },
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "8C.13",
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
          "at": "18C.8",
          "confidence": "read"
        },
        {
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "10D.9",
          "confidence": "read"
        },
        {
          "at": "8C.2",
          "confidence": "read"
        },
        {
          "at": "14C.5",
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
          "at": "R-2B-1.2",
          "confidence": "read"
        },
        {
          "at": "2B.12",
          "confidence": "read"
        },
        {
          "at": "2B.13",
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
          "at": "8E.1",
          "confidence": "read"
        },
        {
          "at": "8E.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR22",
      "active": "high",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        },
        {
          "at": "6A.13",
          "confidence": "read"
        },
        {
          "at": "4B.9",
          "confidence": "read"
        },
        {
          "at": "12B.1",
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
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "6A.11",
          "confidence": "read"
        },
        {
          "at": "4B.10",
          "confidence": "read"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR23",
      "active": "high",
      "pins": [
        {
          "at": "6A.10",
          "confidence": "read"
        },
        {
          "at": "16B.13",
          "confidence": "read"
        },
        {
          "at": "16B.5",
          "confidence": "read"
        },
        {
          "at": "8B.1",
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
          "at": "8A.10",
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
          "at": "8A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR21",
      "active": "high",
      "pins": [
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "6A.9",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SIR9",
      "active": "high",
      "pins": [
        {
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "8A.13",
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
          "at": "8A.8",
          "confidence": "read"
        },
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "16B.2",
          "confidence": "read"
        },
        {
          "at": "16B.3",
          "confidence": "read"
        },
        {
          "at": "4D.11",
          "confidence": "read"
        },
        {
          "at": "4C.9",
          "confidence": "read"
        },
        {
          "at": "2A.12",
          "confidence": "read"
        },
        {
          "at": "18A.1",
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
          "at": "16B.12",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "18D.11",
          "confidence": "read"
        },
        {
          "at": "18A.2",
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
          "at": "16B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_11",
      "active": "none",
      "pins": [
        {
          "at": "6C.11",
          "confidence": "read"
        },
        {
          "at": "12B.11",
          "confidence": "read"
        },
        {
          "at": "12B.3",
          "confidence": "read"
        },
        {
          "at": "12B.4",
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
          "at": "12B.12",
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
          "at": "12B.8",
          "confidence": "read"
        },
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        },
        {
          "at": "2A.2",
          "confidence": "read"
        },
        {
          "at": "2A.13",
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
          "at": "P.41",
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
          "at": "2A.11",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "18B.13",
          "confidence": "read"
        },
        {
          "at": "18D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FIND",
      "active": "high",
      "pins": [
        {
          "at": "18B.12",
          "confidence": "read"
        },
        {
          "at": "16A.6",
          "confidence": "read"
        },
        {
          "at": "16A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_8",
      "active": "none",
      "pins": [
        {
          "at": "18D.8",
          "confidence": "read"
        },
        {
          "at": "18C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T23",
      "active": "high",
      "pins": [
        {
          "at": "10D.4",
          "confidence": "read"
        },
        {
          "at": "8E.10",
          "confidence": "read"
        },
        {
          "at": "8E.13",
          "confidence": "read"
        },
        {
          "at": "18E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18E_12",
      "active": "none",
      "pins": [
        {
          "at": "18E.12",
          "confidence": "read"
        },
        {
          "at": "18E.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18E_10",
      "active": "none",
      "pins": [
        {
          "at": "18E.10",
          "confidence": "read"
        },
        {
          "at": "18C.10",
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
          "at": "10B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPCRY0",
      "active": "high",
      "pins": [
        {
          "at": "10B.5",
          "confidence": "read"
        },
        {
          "at": "P.55",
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
          "at": "8B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RCRY0",
      "active": "high",
      "pins": [
        {
          "at": "8B.12",
          "confidence": "read"
        },
        {
          "at": "P.48",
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
          "at": "16A.11",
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
          "at": "16A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_3",
      "active": "none",
      "pins": [
        {
          "at": "18A.3",
          "confidence": "read"
        },
        {
          "at": "16A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PT13",
      "active": "high",
      "pins": [
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "16A.4",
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
          "at": "P.85",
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
          "at": "16A.10",
          "confidence": "read"
        },
        {
          "at": "16A.9",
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
          "at": "16A.8",
          "confidence": "read"
        },
        {
          "at": "P.84",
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
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "14A.3",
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
          "at": "8A.1",
          "confidence": "read"
        },
        {
          "at": "14A.13",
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
          "at": "8A.4",
          "confidence": "read"
        },
        {
          "at": "14A.10",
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
          "at": "8A.5",
          "confidence": "read"
        },
        {
          "at": "14A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_6",
      "active": "none",
      "pins": [
        {
          "at": "8A.6",
          "confidence": "read"
        },
        {
          "at": "14A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR0",
      "active": "high",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "14A.2",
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
          "at": "14A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR2",
      "active": "high",
      "pins": [
        {
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "14A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR3",
      "active": "high",
      "pins": [
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "14A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_4",
      "active": "none",
      "pins": [
        {
          "at": "14A.4",
          "confidence": "read"
        },
        {
          "at": "11-12A.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_7",
      "active": "none",
      "pins": [
        {
          "at": "14A.7",
          "confidence": "read"
        },
        {
          "at": "11-12A.22",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_9",
      "active": "none",
      "pins": [
        {
          "at": "14A.9",
          "confidence": "read"
        },
        {
          "at": "11-12A.21",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_12",
      "active": "none",
      "pins": [
        {
          "at": "14A.12",
          "confidence": "read"
        },
        {
          "at": "11-12A.20",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR",
      "active": "low",
      "printed": "TR~",
      "pins": [
        {
          "at": "10D.13",
          "confidence": "read"
        },
        {
          "at": "11-12A.19",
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
          "at": "11-12A.2",
          "confidence": "read"
        },
        {
          "at": "12C.13",
          "confidence": "read"
        },
        {
          "at": "12C.2",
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
          "at": "11-12A.3",
          "confidence": "read"
        },
        {
          "at": "P.60",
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
          "at": "11-12A.4",
          "confidence": "read"
        },
        {
          "at": "P.92",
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
          "at": "11-12A.5",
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
          "at": "11-12A.6",
          "confidence": "read"
        },
        {
          "at": "P.74",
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
          "at": "11-12A.7",
          "confidence": "read"
        },
        {
          "at": "P.83",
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
          "at": "11-12A.8",
          "confidence": "read"
        },
        {
          "at": "P.78",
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
          "at": "11-12A.9",
          "confidence": "read"
        },
        {
          "at": "P.56",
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
          "at": "11-12A.10",
          "confidence": "read"
        },
        {
          "at": "P.62",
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
          "at": "11-12A.11",
          "confidence": "read"
        },
        {
          "at": "P.58",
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
          "at": "11-12A.15",
          "confidence": "read"
        },
        {
          "at": "P.46",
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
      "name": "6A_2",
      "active": "none",
      "pins": [
        {
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "4A.9",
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
          "at": "4A.13",
          "confidence": "read"
        },
        {
          "at": "4A.2",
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
          "at": "6A.3",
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
          "at": "4A.4",
          "confidence": "read"
        },
        {
          "at": "4A.12",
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
          "at": "4A.5",
          "confidence": "read"
        },
        {
          "at": "4A.10",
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
          "at": "10D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10D_1",
      "active": "none",
      "pins": [
        {
          "at": "10D.1",
          "confidence": "read"
        },
        {
          "at": "8E.12",
          "confidence": "read"
        },
        {
          "at": "10D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_6",
      "active": "none",
      "pins": [
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "2A.5",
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
          "at": "2A.6",
          "confidence": "read"
        },
        {
          "at": "P.9",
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
          "at": "12C.8",
          "confidence": "read"
        },
        {
          "at": "P.33",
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
          "at": "12C.11",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "P.51",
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
          "at": "12C.3",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1120",
    "partNumber": "322385",
    "title": "Time Control",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Time control. Some of the old cards are marked \"MADE IN USA\".",
    "printVersion": "C",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "C",
        "eco": "_"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 179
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
        "name": "SN74154",
        "description": "4-Line to 16-Line Demultiplexer",
        "url": "http://sintran.com/library/libother/extern/SN74154.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322385.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322385.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322385.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322385.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322385.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322385.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322385.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322385.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322385.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322385.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322385.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322385.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322385.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1120-time-control-files/sources/4A20-p142.png",
      "title": "4A20 TIME CONTROL (book page 142)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 142,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "TIME CONTROL",
      "source": 1,
      "sheetNumber": "4A20"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 821,
      "y": 1759,
      "width": 88,
      "height": 510,
      "kind": "chip",
      "ref": "11-12A",
      "by": "tool",
      "score": 0.667
    },
    {
      "source": 1,
      "x": 481,
      "y": 1938,
      "width": 88,
      "height": 357,
      "kind": "chip",
      "ref": "14A",
      "by": "tool",
      "score": 0.85
    },
    {
      "source": 1,
      "x": 1004,
      "y": 636,
      "width": 87,
      "height": 178,
      "kind": "chip",
      "ref": "4D",
      "by": "tool",
      "score": 0.358
    },
    {
      "source": 1,
      "x": 324,
      "y": 955,
      "width": 85,
      "height": 180,
      "kind": "chip",
      "ref": "4D",
      "by": "tool",
      "score": 0.366
    },
    {
      "source": 1,
      "x": 239,
      "y": 162,
      "width": 86,
      "height": 298,
      "kind": "chip",
      "ref": "2E",
      "by": "tool",
      "score": 0.428
    },
    {
      "source": 1,
      "x": 2357,
      "y": 138,
      "width": 88,
      "height": 179,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0.304
    },
    {
      "source": 1,
      "x": 2917,
      "y": 1338,
      "width": 90,
      "height": 181,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0.434
    },
    {
      "source": 1,
      "x": 798,
      "y": 958,
      "width": 88,
      "height": 178,
      "kind": "chip",
      "ref": "14D",
      "by": "tool",
      "score": 0.397
    },
    {
      "source": 1,
      "x": 1151,
      "y": 960,
      "width": 88,
      "height": 178,
      "kind": "chip",
      "ref": "14D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1006,
      "y": 166,
      "width": 87,
      "height": 180,
      "kind": "chip",
      "ref": "2D",
      "by": "tool",
      "score": 0.337
    },
    {
      "source": 1,
      "x": 1005,
      "y": 401,
      "width": 87,
      "height": 180,
      "kind": "chip",
      "ref": "2D",
      "by": "tool",
      "score": 0.356
    },
    {
      "source": 1,
      "x": 620,
      "y": 503,
      "width": 57,
      "height": 324,
      "kind": "gate",
      "ref": "8D",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.777
    },
    {
      "source": 1,
      "x": 3092,
      "y": 1591,
      "width": 58,
      "height": 333,
      "kind": "gate",
      "ref": "16A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.83
    },
    {
      "source": 1,
      "x": 2625,
      "y": 468,
      "width": 57,
      "height": 120,
      "kind": "gate",
      "ref": "16D",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.5
    },
    {
      "source": 1,
      "x": 2859,
      "y": 705,
      "width": 60,
      "height": 121,
      "kind": "gate",
      "ref": "16D",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.33
    },
    {
      "source": 1,
      "x": 2505,
      "y": 614,
      "width": 28,
      "height": 62,
      "kind": "gate",
      "ref": "6C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.31
    },
    {
      "source": 1,
      "x": 1767,
      "y": 920,
      "width": 28,
      "height": 62,
      "kind": "gate",
      "ref": "6C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.361
    },
    {
      "source": 1,
      "x": 1708,
      "y": 1346,
      "width": 28,
      "height": 62,
      "kind": "gate",
      "ref": "6C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.354
    },
    {
      "source": 1,
      "x": 1681,
      "y": 698,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "ref": "6C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.621
    },
    {
      "source": 1,
      "x": 2891,
      "y": 368,
      "width": 59,
      "height": 60,
      "kind": "gate",
      "ref": "2A",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.469
    },
    {
      "source": 1,
      "x": 1819,
      "y": 2230,
      "width": 57,
      "height": 60,
      "kind": "gate",
      "ref": "2A",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.415
    },
    {
      "source": 1,
      "x": 1941,
      "y": 1572,
      "width": 58,
      "height": 64,
      "kind": "gate",
      "ref": "2A",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.377
    },
    {
      "source": 1,
      "x": 2060,
      "y": 1469,
      "width": 57,
      "height": 63,
      "kind": "gate",
      "ref": "2A",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.44
    },
    {
      "source": 1,
      "x": 2773,
      "y": 146,
      "width": 59,
      "height": 60,
      "kind": "gate",
      "ref": "14C",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.413
    },
    {
      "source": 1,
      "x": 2739,
      "y": 862,
      "width": 59,
      "height": 64,
      "kind": "gate",
      "ref": "14C",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.327
    },
    {
      "source": 1,
      "x": 2772,
      "y": 291,
      "width": 59,
      "height": 63,
      "kind": "gate",
      "ref": "14C",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.503
    },
    {
      "source": 1,
      "x": 703,
      "y": 1638,
      "width": 59,
      "height": 65,
      "kind": "gate",
      "ref": "16C",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.477
    },
    {
      "source": 1,
      "x": 468,
      "y": 1469,
      "width": 59,
      "height": 64,
      "kind": "gate",
      "ref": "16C",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.522
    },
    {
      "source": 1,
      "x": 2979,
      "y": 234,
      "width": 59,
      "height": 62,
      "kind": "gate",
      "ref": "16C",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.508
    },
    {
      "source": 1,
      "x": 588,
      "y": 1371,
      "width": 59,
      "height": 61,
      "kind": "gate",
      "ref": "16C",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.482
    },
    {
      "source": 1,
      "x": 1682,
      "y": 551,
      "width": 28,
      "height": 89,
      "kind": "gate",
      "ref": "6D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.31
    },
    {
      "source": 1,
      "x": 1682,
      "y": 406,
      "width": 31,
      "height": 90,
      "kind": "gate",
      "ref": "6D",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3128,
      "y": 484,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "ref": "18A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.363
    },
    {
      "source": 1,
      "x": 469,
      "y": 1296,
      "width": 29,
      "height": 60,
      "kind": "gate",
      "ref": "18A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.344
    },
    {
      "source": 1,
      "x": 3127,
      "y": 882,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "ref": "18A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.543
    },
    {
      "source": 1,
      "x": 2854,
      "y": 1727,
      "width": 30,
      "height": 63,
      "kind": "gate",
      "ref": "18A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.569
    },
    {
      "source": 1,
      "x": 2440,
      "y": 1858,
      "width": 59,
      "height": 64,
      "kind": "gate",
      "ref": "12C",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.331
    },
    {
      "source": 1,
      "x": 2441,
      "y": 1950,
      "width": 57,
      "height": 64,
      "kind": "gate",
      "ref": "12C",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.326
    },
    {
      "source": 1,
      "x": 2440,
      "y": 2040,
      "width": 59,
      "height": 61,
      "kind": "gate",
      "ref": "12C",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.308
    },
    {
      "source": 1,
      "x": 2387,
      "y": 1054,
      "width": 28,
      "height": 62,
      "kind": "gate",
      "ref": "6B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.328
    },
    {
      "source": 1,
      "x": 2385,
      "y": 1202,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "ref": "6B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.371
    },
    {
      "source": 1,
      "x": 2531,
      "y": 1069,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "ref": "6B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.366
    },
    {
      "source": 1,
      "x": 2531,
      "y": 1187,
      "width": 30,
      "height": 63,
      "kind": "gate",
      "ref": "6B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.45
    },
    {
      "source": 1,
      "x": 1236,
      "y": 1403,
      "width": 28,
      "height": 124,
      "kind": "gate",
      "ref": "8A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.489
    },
    {
      "source": 1,
      "x": 467,
      "y": 1786,
      "width": 29,
      "height": 124,
      "kind": "gate",
      "ref": "8A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.364
    },
    {
      "source": 1,
      "x": 501,
      "y": 838,
      "width": 27,
      "height": 60,
      "kind": "gate",
      "ref": "2B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.349
    },
    {
      "source": 1,
      "x": 1029,
      "y": 1282,
      "width": 28,
      "height": 62,
      "kind": "gate",
      "ref": "2B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.368
    },
    {
      "source": 1,
      "x": 3004,
      "y": 1028,
      "width": 31,
      "height": 63,
      "kind": "gate",
      "ref": "4B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.396
    },
    {
      "source": 1,
      "x": 2178,
      "y": 1218,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "ref": "4B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.342
    },
    {
      "source": 1,
      "x": 2179,
      "y": 1039,
      "width": 28,
      "height": 62,
      "kind": "gate",
      "ref": "4B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.328
    },
    {
      "source": 1,
      "x": 1000,
      "y": 1446,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "ref": "4B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.513
    },
    {
      "source": 1,
      "x": 737,
      "y": 1149,
      "width": 30,
      "height": 91,
      "kind": "gate",
      "ref": "8C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.338
    },
    {
      "source": 1,
      "x": 265,
      "y": 838,
      "width": 29,
      "height": 90,
      "kind": "gate",
      "ref": "8C",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2094,
      "y": 315,
      "width": 29,
      "height": 93,
      "kind": "gate",
      "ref": "8C",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1351,
      "y": 1614,
      "width": 30,
      "height": 93,
      "kind": "gate",
      "ref": "16B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.318
    },
    {
      "source": 1,
      "x": 3125,
      "y": 1088,
      "width": 29,
      "height": 90,
      "kind": "gate",
      "ref": "16B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.316
    },
    {
      "source": 1,
      "x": 1349,
      "y": 1764,
      "width": 30,
      "height": 91,
      "kind": "gate",
      "ref": "16B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.322
    },
    {
      "source": 1,
      "x": 1822,
      "y": 1364,
      "width": 30,
      "height": 242,
      "kind": "gate",
      "ref": "12B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.353
    },
    {
      "source": 1,
      "x": 2027,
      "y": 1977,
      "width": 55,
      "height": 60,
      "kind": "gate",
      "ref": "8E",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.578
    },
    {
      "source": 1,
      "x": 2027,
      "y": 1797,
      "width": 57,
      "height": 61,
      "kind": "gate",
      "ref": "8E",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.571
    },
    {
      "source": 1,
      "x": 1116,
      "y": 1299,
      "width": 49,
      "height": 59,
      "kind": "gate",
      "ref": "8E",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 767,
      "y": 325,
      "width": 58,
      "height": 62,
      "kind": "gate",
      "ref": "8E",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.602
    },
    {
      "source": 1,
      "x": 3129,
      "y": 292,
      "width": 30,
      "height": 122,
      "kind": "gate",
      "ref": "10E",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.302
    },
    {
      "source": 1,
      "x": 3126,
      "y": 602,
      "width": 30,
      "height": 120,
      "kind": "gate",
      "ref": "10E",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.346
    },
    {
      "source": 1,
      "x": 1909,
      "y": 1887,
      "width": 29,
      "height": 64,
      "kind": "gate",
      "ref": "10D",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.438
    },
    {
      "source": 1,
      "x": 1997,
      "y": 2110,
      "width": 28,
      "height": 64,
      "kind": "gate",
      "ref": "10D",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.643
    },
    {
      "source": 1,
      "x": 2738,
      "y": 1338,
      "width": 28,
      "height": 62,
      "kind": "gate",
      "ref": "10D",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.631
    },
    {
      "source": 1,
      "x": 1908,
      "y": 2051,
      "width": 28,
      "height": 61,
      "kind": "gate",
      "ref": "10D",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.576
    },
    {
      "source": 1,
      "x": 1300,
      "y": 471,
      "width": 27,
      "height": 67,
      "kind": "gate",
      "ref": "2C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.305
    },
    {
      "source": 1,
      "x": 2506,
      "y": 496,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "ref": "2C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.622
    },
    {
      "source": 1,
      "x": 1685,
      "y": 139,
      "width": 28,
      "height": 60,
      "kind": "gate",
      "ref": "2C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.776
    },
    {
      "source": 1,
      "x": 2270,
      "y": 482,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "10C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.474
    },
    {
      "source": 1,
      "x": 2268,
      "y": 713,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "ref": "10C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.309
    },
    {
      "source": 1,
      "x": 2269,
      "y": 598,
      "width": 30,
      "height": 63,
      "kind": "gate",
      "ref": "10C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.439
    },
    {
      "source": 1,
      "x": 2268,
      "y": 832,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "ref": "10C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.769
    },
    {
      "source": 1,
      "x": 3248,
      "y": 177,
      "width": 29,
      "height": 60,
      "kind": "gate",
      "ref": "12D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.37
    },
    {
      "source": 1,
      "x": 3005,
      "y": 1204,
      "width": 29,
      "height": 65,
      "kind": "gate",
      "ref": "12D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.634
    },
    {
      "source": 1,
      "x": 3129,
      "y": 159,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "ref": "12D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.507
    },
    {
      "source": 1,
      "x": 2384,
      "y": 1322,
      "width": 29,
      "height": 90,
      "kind": "gate",
      "ref": "18D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.33
    },
    {
      "source": 1,
      "x": 1702,
      "y": 2005,
      "width": 29,
      "height": 121,
      "kind": "gate",
      "ref": "4A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.465
    },
    {
      "source": 1,
      "x": 1702,
      "y": 2183,
      "width": 28,
      "height": 121,
      "kind": "gate",
      "ref": "4A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.348
    },
    {
      "source": 1,
      "x": 2502,
      "y": 1410,
      "width": 30,
      "height": 122,
      "kind": "gate",
      "ref": "18C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.453
    },
    {
      "source": 1,
      "x": 496,
      "y": 1622,
      "width": 30,
      "height": 124,
      "kind": "gate",
      "ref": "18C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.402
    },
    {
      "source": 1,
      "x": 206,
      "y": 1102,
      "width": 28,
      "height": 61,
      "kind": "gate",
      "ref": "4C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.394
    },
    {
      "source": 1,
      "x": 1801,
      "y": 140,
      "width": 28,
      "height": 60,
      "kind": "gate",
      "ref": "4C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.56
    },
    {
      "source": 1,
      "x": 1860,
      "y": 214,
      "width": 27,
      "height": 60,
      "kind": "gate",
      "ref": "4C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.593
    },
    {
      "source": 1,
      "x": 1910,
      "y": 1782,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "ref": "4C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.526
    },
    {
      "source": 1,
      "x": 1797,
      "y": 419,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "ref": "4C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.55
    },
    {
      "source": 1,
      "x": 1302,
      "y": 195,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "ref": "4E",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.52
    },
    {
      "source": 1,
      "x": 414,
      "y": 251,
      "width": 26,
      "height": 63,
      "kind": "gate",
      "ref": "4E",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.573
    },
    {
      "source": 1,
      "x": 1237,
      "y": 1221,
      "width": 29,
      "height": 67,
      "kind": "gate",
      "ref": "4E",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.477
    },
    {
      "source": 1,
      "x": 885,
      "y": 693,
      "width": 28,
      "height": 63,
      "kind": "gate",
      "ref": "4E",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.407
    },
    {
      "source": 1,
      "x": 621,
      "y": 311,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "ref": "4E",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.584
    },
    {
      "source": 1,
      "x": 1299,
      "y": 724,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "ref": "4E",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.604
    },
    {
      "source": 1,
      "x": 2890,
      "y": 587,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "ref": "18E",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.549
    },
    {
      "source": 1,
      "x": 3009,
      "y": 732,
      "width": 26,
      "height": 63,
      "kind": "gate",
      "ref": "18E",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.521
    },
    {
      "source": 1,
      "x": 2292,
      "y": 1427,
      "width": 31,
      "height": 67,
      "kind": "gate",
      "ref": "18E",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.518
    },
    {
      "source": 1,
      "x": 2381,
      "y": 1426,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "ref": "18E",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.618
    },
    {
      "source": 1,
      "x": 1236,
      "y": 1807,
      "width": 28,
      "height": 63,
      "kind": "gate",
      "ref": "6A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.497
    },
    {
      "source": 1,
      "x": 2500,
      "y": 1590,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "ref": "6A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.533
    },
    {
      "source": 1,
      "x": 1467,
      "y": 1989,
      "width": 29,
      "height": 63,
      "kind": "gate",
      "ref": "6A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.56
    },
    {
      "source": 1,
      "x": 1465,
      "y": 2168,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "ref": "6A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.616
    },
    {
      "source": 1,
      "x": 1652,
      "y": 1022,
      "width": 28,
      "height": 60,
      "kind": "gate",
      "ref": "6A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.536
    },
    {
      "source": 1,
      "x": 911,
      "y": 1522,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "6A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.556
    },
    {
      "source": 1,
      "x": 1437,
      "y": 1883,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "ref": "18B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.467
    },
    {
      "source": 1,
      "x": 2058,
      "y": 1661,
      "width": 31,
      "height": 64,
      "kind": "gate",
      "ref": "18B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.5
    },
    {
      "source": 1,
      "x": 3126,
      "y": 1235,
      "width": 27,
      "height": 63,
      "kind": "gate",
      "ref": "18B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.488
    },
    {
      "source": 1,
      "x": 2853,
      "y": 1877,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "ref": "18B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.516
    },
    {
      "source": 1,
      "x": 352,
      "y": 1221,
      "width": 28,
      "height": 61,
      "kind": "gate",
      "ref": "18B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.563
    },
    {
      "source": 1,
      "x": 1767,
      "y": 1036,
      "width": 29,
      "height": 90,
      "kind": "gate",
      "ref": "14B",
      "gate": 1,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1766,
      "y": 1185,
      "width": 29,
      "height": 91,
      "kind": "gate",
      "ref": "14B",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3006,
      "y": 882,
      "width": 31,
      "height": 90,
      "kind": "gate",
      "ref": "14B",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1652,
      "y": 816,
      "width": 59,
      "height": 90,
      "kind": "gate",
      "ref": "6E",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.365
    },
    {
      "source": 1,
      "x": 326,
      "y": 558,
      "width": 57,
      "height": 94,
      "kind": "gate",
      "ref": "6E",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.328
    },
    {
      "source": 1,
      "x": 1657,
      "y": 258,
      "width": 57,
      "height": 93,
      "kind": "gate",
      "ref": "6E",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2619,
      "y": 1635,
      "width": 57,
      "height": 93,
      "kind": "gate",
      "ref": "8B",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.389
    },
    {
      "source": 1,
      "x": 351,
      "y": 1518,
      "width": 57,
      "height": 93,
      "kind": "gate",
      "ref": "8B",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.46
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 142,
        "sheetNumber": "4A20",
        "revision": "1120.B,C",
        "title": "TIME CONTROL",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322385-5.jpg",
        "catalogueFile": "322385/322385-Component Side - PCB Version C old.jpg",
        "side": "component",
        "version": "C",
        "variant": "old",
        "caption": "Component side, PCB version C, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322385-6.jpg",
        "catalogueFile": "322385/322385-Solder Side - PCB Version C old.jpg",
        "side": "solder",
        "version": "C",
        "variant": "old",
        "caption": "Solder side, PCB version C, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322385-1.jpg",
        "catalogueFile": "322385/322385-Component Side - PCB Version C old, USA.jpg",
        "side": "component",
        "version": "C",
        "variant": "old, USA",
        "caption": "Component side, PCB version C, old, USA"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322385-2.jpg",
        "catalogueFile": "322385/322385-Solder Side - PCB Version C old, USA.jpg",
        "side": "solder",
        "version": "C",
        "variant": "old, USA",
        "caption": "Solder side, PCB version C, old, USA"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322385-3.jpg",
        "catalogueFile": "322385/322385-Component Side - PCB Version C new.jpg",
        "side": "component",
        "version": "C",
        "variant": "new",
        "caption": "Component side, PCB version C, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322385-4.jpg",
        "catalogueFile": "322385/322385-Solder Side - PCB Version C new.jpg",
        "side": "solder",
        "version": "C",
        "variant": "new",
        "caption": "Solder side, PCB version C, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322385.html",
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
      "x": 821,
      "y": 1759,
      "width": 88,
      "height": 510,
      "kind": "chip",
      "code": "11-12A",
      "type": "74154",
      "readBy": "a person, 2026-12-24",
      "score": 0.667,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "decoder, type written in the block; the code is written 11-12 A",
      "found": {
        "x": 821,
        "y": 1726,
        "width": 90,
        "height": 576
      }
    },
    {
      "source": 1,
      "x": 481,
      "y": 1938,
      "width": 88,
      "height": 357,
      "kind": "chip",
      "code": "14A",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.85,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "selector, type written in the block",
      "found": {
        "x": 484,
        "y": 1887,
        "width": 85,
        "height": 454
      }
    },
    {
      "source": 1,
      "x": 1004,
      "y": 636,
      "width": 87,
      "height": 178,
      "kind": "chip",
      "code": "4D",
      "type": "74S112",
      "score": 0.358,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual JK flip-flop, type written in the block",
      "found": {
        "x": 1009,
        "y": 581,
        "width": 84,
        "height": 314
      }
    },
    {
      "source": 1,
      "x": 239,
      "y": 162,
      "width": 86,
      "height": 298,
      "kind": "chip",
      "code": "2E",
      "type": "DC1035T",
      "readBy": "a person, 2026-12-24",
      "score": 0.428,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "delay line, written DC10-35T in the block",
      "found": {
        "x": 230,
        "y": 196,
        "width": 96,
        "height": 235
      }
    },
    {
      "source": 1,
      "x": 2357,
      "y": 138,
      "width": 88,
      "height": 179,
      "kind": "chip",
      "code": "10B",
      "type": "7474",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual D flip-flop, type written in the block",
      "found": {
        "x": 2356,
        "y": 120,
        "width": 94,
        "height": 236
      }
    },
    {
      "source": 1,
      "x": 2917,
      "y": 1338,
      "width": 90,
      "height": 181,
      "kind": "chip",
      "code": "10B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.434,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual D flip-flop, type written in the block",
      "found": {
        "x": 2919,
        "y": 1321,
        "width": 88,
        "height": 226
      }
    },
    {
      "source": 1,
      "x": 798,
      "y": 958,
      "width": 88,
      "height": 178,
      "kind": "chip",
      "code": "14D",
      "type": "74S112",
      "readBy": "a person, 2026-12-24",
      "score": 0.397,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual JK flip-flop, type written in the block",
      "found": {
        "x": 810,
        "y": 935,
        "width": 72,
        "height": 246
      }
    },
    {
      "source": 1,
      "x": 1006,
      "y": 166,
      "width": 87,
      "height": 180,
      "kind": "chip",
      "code": "2D",
      "type": "74S112",
      "readBy": "a person, 2026-12-24",
      "score": 0.337,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual JK flip-flop, type written in the block",
      "found": {
        "x": 1015,
        "y": 157,
        "width": 79,
        "height": 217
      }
    },
    {
      "source": 1,
      "x": 324,
      "y": 955,
      "width": 85,
      "height": 180,
      "kind": "chip",
      "code": "4D",
      "type": "74S112",
      "readBy": "a person, 2026-12-24",
      "score": 0.366,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual JK flip-flop, type written in the block",
      "found": {
        "x": 331,
        "y": 955,
        "width": 79,
        "height": 198
      }
    },
    {
      "source": 1,
      "x": 1005,
      "y": 401,
      "width": 87,
      "height": 180,
      "kind": "chip",
      "code": "2D",
      "type": "74S112",
      "readBy": "a person, 2026-12-24",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual JK flip-flop, type written in the block",
      "found": {
        "x": 1019,
        "y": 398,
        "width": 70,
        "height": 192
      }
    },
    {
      "source": 1,
      "x": 620,
      "y": 503,
      "width": 57,
      "height": 324,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "8D",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.777,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate marked S64",
      "found": {
        "x": 619,
        "y": 566,
        "width": 61,
        "height": 199
      }
    },
    {
      "source": 1,
      "x": 3092,
      "y": 1591,
      "width": 58,
      "height": 333,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "16A",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.83,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate marked S64",
      "found": {
        "x": 3093,
        "y": 1672,
        "width": 58,
        "height": 180
      }
    },
    {
      "source": 1,
      "x": 2625,
      "y": 468,
      "width": 57,
      "height": 120,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "16D",
      "type": "7451",
      "readBy": "a person, 2026-12-24",
      "score": 0.5,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate; no type at the symbol; the parts list has 1 pk 7451 and the pins 2, 3, 4, 5 to 6 and 1, 13, 9, 10 to 8 are those of the 7451",
      "found": {
        "x": 2622,
        "y": 478,
        "width": 47,
        "height": 112
      }
    },
    {
      "source": 1,
      "x": 2859,
      "y": 705,
      "width": 60,
      "height": 121,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "16D",
      "type": "7451",
      "readBy": "a person, 2026-12-24",
      "score": 0.33,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate; no type at the symbol; the parts list has 1 pk 7451 and the pins 2, 3, 4, 5 to 6 and 1, 13, 9, 10 to 8 are those of the 7451",
      "found": {
        "x": 2854,
        "y": 720,
        "width": 48,
        "height": 99
      }
    },
    {
      "source": 1,
      "x": 2505,
      "y": 614,
      "width": 28,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 2487,
        "y": 576,
        "width": 56,
        "height": 84
      }
    },
    {
      "source": 1,
      "x": 2891,
      "y": 368,
      "width": 59,
      "height": 60,
      "kind": "gate",
      "gate": "and",
      "code": "2A",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.469,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol; the parts list has 2 pk 7408 for the two AND packs 16C, 2A",
      "found": {
        "x": 2888,
        "y": 363,
        "width": 67,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1819,
      "y": 2230,
      "width": 57,
      "height": 60,
      "kind": "gate",
      "gate": "and",
      "code": "2A",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.415,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol; the parts list has 2 pk 7408 for the two AND packs 16C, 2A",
      "found": {
        "x": 1813,
        "y": 2228,
        "width": 67,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2773,
      "y": 146,
      "width": 59,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "14C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol; the parts list has 2 pk 7432 for the two OR packs 14C, 12C",
      "found": {
        "x": 2773,
        "y": 143,
        "width": 66,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2468,
      "y": 1568,
      "width": 44,
      "height": 100,
      "kind": "gate",
      "gate": "not",
      "score": 0.366,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "pin number 9, a signal diamond and the left edge of the inverter 6A; the inverter has its own box"
    },
    {
      "source": 1,
      "x": 703,
      "y": 1638,
      "width": 59,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "16C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.477,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol; the parts list has 2 pk 7408 for the two AND packs 16C, 2A",
      "found": {
        "x": 704,
        "y": 1633,
        "width": 60,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 1652,
      "y": 816,
      "width": 59,
      "height": 90,
      "kind": "gate",
      "gate": "and",
      "code": "6E",
      "readBy": "a person, 2026-12-24",
      "score": 0.365,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate marked S11 (S alone at one of the three); the catalogue has no 74S11 file, type left empty",
      "found": {
        "x": 1653,
        "y": 824,
        "width": 57,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 1682,
      "y": 551,
      "width": 28,
      "height": 89,
      "kind": "gate",
      "gate": "nand",
      "code": "6D",
      "type": "74S10",
      "readBy": "a person, 2026-12-24",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate marked S; no type at the symbol; the parts list has 1 pk 74S10, the only S three-input NAND pack",
      "found": {
        "x": 1659,
        "y": 564,
        "width": 53,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 3128,
      "y": 484,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.363,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 3116,
        "y": 446,
        "width": 45,
        "height": 89
      }
    },
    {
      "source": 1,
      "x": 2440,
      "y": 1858,
      "width": 59,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "12C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol; the parts list has 2 pk 7432 for the two OR packs 14C, 12C",
      "found": {
        "x": 2443,
        "y": 1858,
        "width": 61,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 326,
      "y": 558,
      "width": 57,
      "height": 94,
      "kind": "gate",
      "gate": "and",
      "code": "6E",
      "readBy": "a person, 2026-12-24",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate marked S11 (S alone at one of the three); the catalogue has no 74S11 file, type left empty",
      "found": {
        "x": 325,
        "y": 574,
        "width": 58,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1941,
      "y": 1572,
      "width": 58,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "2A",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.377,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol; the parts list has 2 pk 7408 for the two AND packs 16C, 2A",
      "found": {
        "x": 1939,
        "y": 1572,
        "width": 61,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2387,
      "y": 1054,
      "width": 28,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 2370,
        "y": 1022,
        "width": 49,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 1236,
      "y": 1403,
      "width": 28,
      "height": 124,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.489,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; no type at the symbol; the parts list has 4 pk 7420 for the four four-input NAND packs 10E, 4A, 8A, 18C",
      "found": {
        "x": 1234,
        "y": 1416,
        "width": 39,
        "height": 91
      }
    },
    {
      "source": 1,
      "x": 2385,
      "y": 1202,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.371,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 2366,
        "y": 1186,
        "width": 49,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 501,
      "y": 838,
      "width": 27,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "2B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.349,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate drawn with the symbol of the 74132 from ND-13.003.01 (top and bottom lines drawn past the box); the parts list has 1 pk 74132",
      "found": {
        "x": 488,
        "y": 804,
        "width": 45,
        "height": 77
      }
    },
    {
      "source": 1,
      "x": 3004,
      "y": 1028,
      "width": 31,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "4B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.396,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 3001,
        "y": 1015,
        "width": 41,
        "height": 84
      }
    },
    {
      "source": 1,
      "x": 2739,
      "y": 862,
      "width": 59,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "14C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol; the parts list has 2 pk 7432 for the two OR packs 14C, 12C",
      "found": {
        "x": 2742,
        "y": 864,
        "width": 57,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 737,
      "y": 1149,
      "width": 30,
      "height": 91,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.338,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; no type at the symbol; the parts list has 4 pk 7410 for the four plain three-input NAND packs 8C, 14B, 16B, 18D",
      "found": {
        "x": 722,
        "y": 1167,
        "width": 48,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 2178,
      "y": 1218,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "4B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.342,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 2153,
        "y": 1199,
        "width": 49,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2060,
      "y": 1469,
      "width": 57,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "2A",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.44,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol; the parts list has 2 pk 7408 for the two AND packs 16C, 2A",
      "found": {
        "x": 2062,
        "y": 1468,
        "width": 56,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1767,
      "y": 920,
      "width": 28,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.361,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 1748,
        "y": 904,
        "width": 44,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 460,
      "y": 215,
      "width": 52,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "empty space above the 47 ohm resistor, no symbol"
    },
    {
      "source": 1,
      "x": 2441,
      "y": 1950,
      "width": 57,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "12C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol; the parts list has 2 pk 7432 for the two OR packs 14C, 12C",
      "found": {
        "x": 2442,
        "y": 1957,
        "width": 57,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1351,
      "y": 1614,
      "width": 30,
      "height": 93,
      "kind": "gate",
      "gate": "nand",
      "code": "16B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.318,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; no type at the symbol; the parts list has 4 pk 7410 for the four plain three-input NAND packs 8C, 14B, 16B, 18D",
      "found": {
        "x": 1346,
        "y": 1605,
        "width": 48,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1822,
      "y": 1364,
      "width": 30,
      "height": 242,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.353,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "eight-input NAND gate (seven inputs drawn); no type at the symbol; the parts list has 1 pk 7430",
      "found": {
        "x": 1821,
        "y": 1431,
        "width": 34,
        "height": 94
      }
    },
    {
      "source": 1,
      "x": 2179,
      "y": 1039,
      "width": 28,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "4B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 2154,
        "y": 1029,
        "width": 49,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2027,
      "y": 1977,
      "width": 55,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "8E",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.578,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate drawn with the pointed box of the 7437 from ND-13.003.01; the parts list has 1 pk 7437",
      "found": {
        "x": 2024,
        "y": 1982,
        "width": 51,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2531,
      "y": 1069,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.366,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 2519,
        "y": 1039,
        "width": 40,
        "height": 78
      }
    },
    {
      "source": 1,
      "x": 2440,
      "y": 2040,
      "width": 59,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "12C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol; the parts list has 2 pk 7432 for the two OR packs 14C, 12C",
      "found": {
        "x": 2420,
        "y": 2040,
        "width": 60,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2619,
      "y": 1635,
      "width": 57,
      "height": 93,
      "kind": "gate",
      "gate": "and",
      "code": "8B",
      "readBy": "a person, 2026-12-24",
      "score": 0.389,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate marked S11; the catalogue has no 74S11 file, type left empty",
      "found": {
        "x": 2626,
        "y": 1640,
        "width": 46,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 3125,
      "y": 1088,
      "width": 29,
      "height": 90,
      "kind": "gate",
      "gate": "nand",
      "code": "16B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; no type at the symbol; the parts list has 4 pk 7410 for the four plain three-input NAND packs 8C, 14B, 16B, 18D",
      "found": {
        "x": 3120,
        "y": 1084,
        "width": 44,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 468,
      "y": 1469,
      "width": 59,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "16C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.522,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol; the parts list has 2 pk 7408 for the two AND packs 16C, 2A",
      "found": {
        "x": 472,
        "y": 1468,
        "width": 51,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 3129,
      "y": 292,
      "width": 30,
      "height": 122,
      "kind": "gate",
      "gate": "nand",
      "code": "10E",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; no type at the symbol; the parts list has 4 pk 7420 for the four four-input NAND packs 10E, 4A, 8A, 18C",
      "found": {
        "x": 3126,
        "y": 313,
        "width": 38,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 2027,
      "y": 1797,
      "width": 57,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "8E",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.571,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate drawn with the pointed box of the 7437 from ND-13.003.01; the parts list has 1 pk 7437",
      "found": {
        "x": 2028,
        "y": 1791,
        "width": 43,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1116,
      "y": 1299,
      "width": 49,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "8E",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate drawn with the pointed box of the 7437 from ND-13.003.01; the parts list has 1 pk 7437",
      "found": {
        "x": 1113,
        "y": 1300,
        "width": 49,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 767,
      "y": 325,
      "width": 58,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "8E",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.602,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate drawn with the pointed box of the 7437 from ND-13.003.01; the parts list has 1 pk 7437",
      "found": {
        "x": 767,
        "y": 331,
        "width": 54,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2979,
      "y": 234,
      "width": 59,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "16C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.508,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol; the parts list has 2 pk 7408 for the two AND packs 16C, 2A",
      "found": {
        "x": 2981,
        "y": 238,
        "width": 52,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1909,
      "y": 1887,
      "width": 29,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.438,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol; the parts list has 1 pk 7402, the only plain NOR pack",
      "found": {
        "x": 1910,
        "y": 1872,
        "width": 39,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 1300,
      "y": 471,
      "width": 27,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "2C",
      "type": "74S02",
      "readBy": "a person, 2026-12-24",
      "score": 0.305,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate marked S; no type at the symbol; the parts list has 1 pk 74S02",
      "found": {
        "x": 1284,
        "y": 467,
        "width": 45,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2270,
      "y": 482,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.474,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 2265,
        "y": 489,
        "width": 48,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 588,
      "y": 1371,
      "width": 59,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "16C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.482,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol; the parts list has 2 pk 7408 for the two AND packs 16C, 2A",
      "found": {
        "x": 591,
        "y": 1373,
        "width": 54,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1029,
      "y": 1282,
      "width": 28,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "2B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.368,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate drawn with the symbol of the 74132 from ND-13.003.01 (top and bottom lines drawn past the box); the parts list has 1 pk 74132",
      "found": {
        "x": 1018,
        "y": 1285,
        "width": 41,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2234,
      "y": 543,
      "width": 58,
      "height": 47,
      "kind": "gate",
      "gate": "buffer",
      "code": "1D",
      "score": 0.387,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the crossing wires between two NAND gates 10C, no symbol"
    },
    {
      "source": 1,
      "x": 2268,
      "y": 713,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 2254,
        "y": 705,
        "width": 41,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 469,
      "y": 1296,
      "width": 29,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.344,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 456,
        "y": 1281,
        "width": 36,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 3248,
      "y": 177,
      "width": 29,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "12D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.37,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 3237,
        "y": 152,
        "width": 44,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2269,
      "y": 598,
      "width": 30,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.439,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 2268,
        "y": 607,
        "width": 43,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2384,
      "y": 1322,
      "width": 29,
      "height": 90,
      "kind": "gate",
      "gate": "nand",
      "code": "18D",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.33,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; no type at the symbol; the parts list has 4 pk 7410 for the four plain three-input NAND packs 8C, 14B, 16B, 18D",
      "found": {
        "x": 2373,
        "y": 1347,
        "width": 42,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2772,
      "y": 291,
      "width": 59,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "14C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.503,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol; the parts list has 2 pk 7432 for the two OR packs 14C, 12C",
      "found": {
        "x": 2770,
        "y": 295,
        "width": 48,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1349,
      "y": 1764,
      "width": 30,
      "height": 91,
      "kind": "gate",
      "gate": "nand",
      "code": "16B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.322,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; no type at the symbol; the parts list has 4 pk 7410 for the four plain three-input NAND packs 8C, 14B, 16B, 18D",
      "found": {
        "x": 1339,
        "y": 1762,
        "width": 45,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1708,
      "y": 1346,
      "width": 28,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.354,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 1706,
        "y": 1349,
        "width": 39,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 351,
      "y": 1518,
      "width": 57,
      "height": 93,
      "kind": "gate",
      "gate": "and",
      "code": "8B",
      "readBy": "a person, 2026-12-24",
      "score": 0.46,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate marked S11; the catalogue has no 74S11 file, type left empty",
      "found": {
        "x": 359,
        "y": 1530,
        "width": 45,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 3005,
      "y": 1204,
      "width": 29,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "12D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.634,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 3004,
        "y": 1196,
        "width": 33,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 1702,
      "y": 2005,
      "width": 29,
      "height": 121,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.465,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; no type at the symbol; the parts list has 4 pk 7420 for the four four-input NAND packs 10E, 4A, 8A, 18C",
      "found": {
        "x": 1702,
        "y": 2023,
        "width": 32,
        "height": 78
      }
    },
    {
      "source": 1,
      "x": 2502,
      "y": 1410,
      "width": 30,
      "height": 122,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.453,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; no type at the symbol; the parts list has 4 pk 7420 for the four four-input NAND packs 10E, 4A, 8A, 18C",
      "found": {
        "x": 2501,
        "y": 1452,
        "width": 42,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1702,
      "y": 2183,
      "width": 28,
      "height": 121,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.348,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; no type at the symbol; the parts list has 4 pk 7420 for the four four-input NAND packs 10E, 4A, 8A, 18C",
      "found": {
        "x": 1701,
        "y": 2210,
        "width": 33,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 467,
      "y": 1786,
      "width": 29,
      "height": 124,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.364,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; no type at the symbol; the parts list has 4 pk 7420 for the four four-input NAND packs 10E, 4A, 8A, 18C",
      "found": {
        "x": 465,
        "y": 1816,
        "width": 35,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 1681,
      "y": 698,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.621,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 1676,
        "y": 707,
        "width": 43,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 3126,
      "y": 602,
      "width": 30,
      "height": 120,
      "kind": "gate",
      "gate": "nand",
      "code": "10E",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.346,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; no type at the symbol; the parts list has 4 pk 7420 for the four four-input NAND packs 10E, 4A, 8A, 18C",
      "found": {
        "x": 3125,
        "y": 627,
        "width": 34,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2506,
      "y": 496,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "2C",
      "type": "74S02",
      "readBy": "a person, 2026-12-24",
      "score": 0.622,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate marked S; no type at the symbol; the parts list has 1 pk 74S02",
      "found": {
        "x": 2506,
        "y": 491,
        "width": 33,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 206,
      "y": 1102,
      "width": 28,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "4C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.394,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol; the parts list has 4 pk 7404 for the four plain inverter packs 4C, 6A, 18B, 18E",
      "found": {
        "x": 204,
        "y": 1099,
        "width": 37,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1302,
      "y": 195,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "4E",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.52,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter marked S; no type at the symbol; the parts list has 1 pk 74S04, the only S inverter pack",
      "found": {
        "x": 1302,
        "y": 192,
        "width": 34,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2890,
      "y": 587,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "18E",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.549,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol; the parts list has 4 pk 7404 for the four plain inverter packs 4C, 6A, 18B, 18E",
      "found": {
        "x": 2893,
        "y": 586,
        "width": 35,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1236,
      "y": 1807,
      "width": 28,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.497,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol; the parts list has 4 pk 7404 for the four plain inverter packs 4C, 6A, 18B, 18E",
      "found": {
        "x": 1235,
        "y": 1808,
        "width": 38,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 414,
      "y": 251,
      "width": 26,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "4E",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.573,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter marked S; no type at the symbol; the parts list has 1 pk 74S04, the only S inverter pack",
      "found": {
        "x": 414,
        "y": 249,
        "width": 33,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 3129,
      "y": 159,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "12D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.507,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 3130,
        "y": 156,
        "width": 32,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 1276,
      "y": 185,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "4E",
      "score": 0.352,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "pin number 3 and the left edge of the inverter 4E; the inverter has its own box"
    },
    {
      "source": 1,
      "x": 1437,
      "y": 1883,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "18B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.467,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol; the parts list has 4 pk 7404 for the four plain inverter packs 4C, 6A, 18B, 18E",
      "found": {
        "x": 1438,
        "y": 1882,
        "width": 34,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 3009,
      "y": 732,
      "width": 26,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "18E",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.521,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol; the parts list has 4 pk 7404 for the four plain inverter packs 4C, 6A, 18B, 18E",
      "found": {
        "x": 3006,
        "y": 730,
        "width": 33,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1237,
      "y": 1221,
      "width": 29,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "4E",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.477,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter marked S; no type at the symbol; the parts list has 1 pk 74S04, the only S inverter pack",
      "found": {
        "x": 1236,
        "y": 1227,
        "width": 38,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 3127,
      "y": 882,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.543,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 3124,
        "y": 885,
        "width": 36,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2500,
      "y": 1590,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol; the parts list has 4 pk 7404 for the four plain inverter packs 4C, 6A, 18B, 18E",
      "found": {
        "x": 2501,
        "y": 1593,
        "width": 35,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 885,
      "y": 693,
      "width": 28,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "4E",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.407,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter marked S; no type at the symbol; the parts list has 1 pk 74S04, the only S inverter pack",
      "found": {
        "x": 884,
        "y": 694,
        "width": 36,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2292,
      "y": 1427,
      "width": 31,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "18E",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.518,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol; the parts list has 4 pk 7404 for the four plain inverter packs 4C, 6A, 18B, 18E",
      "found": {
        "x": 2292,
        "y": 1429,
        "width": 36,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2058,
      "y": 1661,
      "width": 31,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "18B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.5,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol; the parts list has 4 pk 7404 for the four plain inverter packs 4C, 6A, 18B, 18E",
      "found": {
        "x": 2059,
        "y": 1667,
        "width": 38,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 3126,
      "y": 1235,
      "width": 27,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "18B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.488,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol; the parts list has 4 pk 7404 for the four plain inverter packs 4C, 6A, 18B, 18E",
      "found": {
        "x": 3125,
        "y": 1237,
        "width": 35,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 621,
      "y": 311,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "4E",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.584,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter marked S; no type at the symbol; the parts list has 1 pk 74S04, the only S inverter pack",
      "found": {
        "x": 622,
        "y": 313,
        "width": 34,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 496,
      "y": 1622,
      "width": 30,
      "height": 124,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; no type at the symbol; the parts list has 4 pk 7420 for the four four-input NAND packs 10E, 4A, 8A, 18C",
      "found": {
        "x": 500,
        "y": 1650,
        "width": 28,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 1467,
      "y": 1989,
      "width": 29,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.56,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol; the parts list has 4 pk 7404 for the four plain inverter packs 4C, 6A, 18B, 18E",
      "found": {
        "x": 1467,
        "y": 1992,
        "width": 38,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1997,
      "y": 2110,
      "width": 28,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.643,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol; the parts list has 1 pk 7402, the only plain NOR pack",
      "found": {
        "x": 1998,
        "y": 2110,
        "width": 31,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1465,
      "y": 2168,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.616,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol; the parts list has 4 pk 7404 for the four plain inverter packs 4C, 6A, 18B, 18E",
      "found": {
        "x": 1465,
        "y": 2169,
        "width": 34,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2853,
      "y": 686,
      "width": 35,
      "height": 55,
      "kind": "gate",
      "gate": "nand",
      "score": 0.365,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the upper left corner of the AND-OR-INVERT gate 16D; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 2853,
      "y": 1877,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "18B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.516,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol; the parts list has 4 pk 7404 for the four plain inverter packs 4C, 6A, 18B, 18E",
      "found": {
        "x": 2853,
        "y": 1879,
        "width": 35,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2738,
      "y": 1338,
      "width": 28,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.631,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol; the parts list has 1 pk 7402, the only plain NOR pack",
      "found": {
        "x": 2738,
        "y": 1339,
        "width": 31,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1801,
      "y": 140,
      "width": 28,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "4C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.56,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol; the parts list has 4 pk 7404 for the four plain inverter packs 4C, 6A, 18B, 18E",
      "found": {
        "x": 1802,
        "y": 142,
        "width": 33,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1860,
      "y": 214,
      "width": 27,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "4C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.593,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol; the parts list has 4 pk 7404 for the four plain inverter packs 4C, 6A, 18B, 18E",
      "found": {
        "x": 1860,
        "y": 217,
        "width": 36,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1652,
      "y": 1022,
      "width": 28,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.536,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol; the parts list has 4 pk 7404 for the four plain inverter packs 4C, 6A, 18B, 18E",
      "found": {
        "x": 1652,
        "y": 1025,
        "width": 36,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1908,
      "y": 2051,
      "width": 28,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.576,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol; the parts list has 1 pk 7402, the only plain NOR pack",
      "found": {
        "x": 1910,
        "y": 2051,
        "width": 31,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2854,
      "y": 1727,
      "width": 30,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.569,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 2854,
        "y": 1729,
        "width": 32,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1299,
      "y": 724,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "4E",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.604,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter marked S; no type at the symbol; the parts list has 1 pk 74S04, the only S inverter pack",
      "found": {
        "x": 1300,
        "y": 729,
        "width": 35,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 352,
      "y": 1221,
      "width": 28,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "18B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.563,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol; the parts list has 4 pk 7404 for the four plain inverter packs 4C, 6A, 18B, 18E",
      "found": {
        "x": 351,
        "y": 1226,
        "width": 37,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 2531,
      "y": 1187,
      "width": 30,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.45,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 2530,
        "y": 1190,
        "width": 31,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1910,
      "y": 1782,
      "width": 30,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "4C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.526,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol; the parts list has 4 pk 7404 for the four plain inverter packs 4C, 6A, 18B, 18E",
      "found": {
        "x": 1910,
        "y": 1788,
        "width": 38,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 911,
      "y": 1522,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.556,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol; the parts list has 4 pk 7404 for the four plain inverter packs 4C, 6A, 18B, 18E",
      "found": {
        "x": 911,
        "y": 1526,
        "width": 36,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 2381,
      "y": 1426,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "18E",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.618,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol; the parts list has 4 pk 7404 for the four plain inverter packs 4C, 6A, 18B, 18E",
      "found": {
        "x": 2385,
        "y": 1432,
        "width": 33,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1797,
      "y": 419,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "4C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.55,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; no type at the symbol; the parts list has 4 pk 7404 for the four plain inverter packs 4C, 6A, 18B, 18E",
      "found": {
        "x": 1801,
        "y": 425,
        "width": 34,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1000,
      "y": 1446,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "4B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.513,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 1001,
        "y": 1449,
        "width": 29,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1685,
      "y": 139,
      "width": 28,
      "height": 60,
      "kind": "gate",
      "gate": "nor",
      "code": "2C",
      "type": "74S02",
      "readBy": "a person, 2026-12-24",
      "score": 0.776,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate marked S; no type at the symbol; the parts list has 1 pk 74S02",
      "found": {
        "x": 1684,
        "y": 141,
        "width": 29,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2268,
      "y": 832,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.769,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol; the parts list has 6 pk 7400 for the six plain NAND packs 6C, 10C, 4B, 6B, 18A, 12D",
      "found": {
        "x": 2271,
        "y": 838,
        "width": 30,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 3105,
      "y": 176,
      "width": 33,
      "height": 36,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "pin number 2 beside the NAND gate 12D, no symbol"
    },
    {
      "source": 1,
      "x": 567,
      "y": 1359,
      "width": 23,
      "height": 29,
      "kind": "gate",
      "gate": "nand",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "pin number 2 beside the AND gate 16C, no symbol"
    },
    {
      "source": 1,
      "x": 1151,
      "y": 960,
      "width": 88,
      "height": 178,
      "kind": "chip",
      "code": "14D",
      "type": "74S112",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual JK flip-flop, type written in the block"
    },
    {
      "source": 1,
      "x": 1657,
      "y": 258,
      "width": 57,
      "height": 93,
      "kind": "gate",
      "code": "6E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: and; three-input AND gate marked S11 (S alone at one of the three); the catalogue has no 74S11 file, type left empty"
    },
    {
      "source": 1,
      "x": 265,
      "y": 838,
      "width": 29,
      "height": 90,
      "kind": "gate",
      "code": "8C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; no type at the symbol; the parts list has 4 pk 7410 for the four plain three-input NAND packs 8C, 14B, 16B, 18D"
    },
    {
      "source": 1,
      "x": 2094,
      "y": 315,
      "width": 29,
      "height": 93,
      "kind": "gate",
      "code": "8C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; no type at the symbol; the parts list has 4 pk 7410 for the four plain three-input NAND packs 8C, 14B, 16B, 18D"
    },
    {
      "source": 1,
      "x": 1767,
      "y": 1036,
      "width": 29,
      "height": 90,
      "kind": "gate",
      "code": "14B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; no type at the symbol; the parts list has 4 pk 7410 for the four plain three-input NAND packs 8C, 14B, 16B, 18D"
    },
    {
      "source": 1,
      "x": 1766,
      "y": 1185,
      "width": 29,
      "height": 91,
      "kind": "gate",
      "code": "14B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; no type at the symbol; the parts list has 4 pk 7410 for the four plain three-input NAND packs 8C, 14B, 16B, 18D"
    },
    {
      "source": 1,
      "x": 3006,
      "y": 882,
      "width": 31,
      "height": 90,
      "kind": "gate",
      "code": "14B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; no type at the symbol; the parts list has 4 pk 7410 for the four plain three-input NAND packs 8C, 14B, 16B, 18D"
    },
    {
      "source": 1,
      "x": 1682,
      "y": 406,
      "width": 31,
      "height": 90,
      "kind": "gate",
      "code": "6D",
      "type": "74S10",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate marked S; no type at the symbol; the parts list has 1 pk 74S10, the only S three-input NAND pack"
    }
  ]
}
