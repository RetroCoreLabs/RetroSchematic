{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 9,
    "modified": "2027-01-02T01:16:53Z"
  },
  "sheet": {
    "id": "2A30",
    "title": "PANEL CONTROL 2",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 37
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: 16B: the type in the box reads 7411 and a last digit that is blotted (4, 8 or 9). The printed parts list has one 74118 and no other 7411x; the drawn pins (inputs 1, 4, 6, 10, 12, 15, the common input 9 at the bottom, outputs 2, 3, 5, 11, 13, 14) fit the 74118 catalogue file. Type from the list.\nsheet 1: 2A and 2B: the boxes print only 123; the parts list has 2 pk 74123 and the drawn pins fit the 74123 catalogue file. Type from the list.\nsheet 1: Gate symbols carry a position code and no type. Types from the printed parts list, each symbol kind fits one list line and the drawn pin numbers fit the chip: 7 pk 7400 = the seven positions with plain two-input boxes (18B, 18C, 8B, 4C, 6B, 6A, 4A); 1 pk 7420 = 8C (plain boxes with four inputs); 1 pk 7432 = 8A (boxes with a cross and a triangle, two inputs); 1 pk 7450 = 6C (two input pairs and a crossed field); 1 pk 7416 = 16C (boxes with a second bar and a pointed end, one input).\nsheet 1: Printed parts list: 7 pk 7400, 1 7416, 1 7420, 1 7432, 1 7450, 2 74107, 1 74118, 6 74120, 2 74123, 1 8097, 1 8098, 2 2,2K BECKMAN, sum 26 pk; and 2 stk 0,47 uF, 4 10K ohm, 2 1N4151.\nsheet 1: The names printed at the circles are the card's own (SW1 ... SW10, PB8 ... PB15, SWL1 ...), not the I/O bus names of nord10-io-card-backplane, so no connector line is written.\nsheet 1: D-2A-1 and D-2A-2: two diode symbols with no type printed; the parts list has 2 1N4151 and no other diode. Pin 1 = anode (the end on the capacitor and resistor), pin 2 = cathode (the end on 2A pin 15 and pin 7).\nsheet 1: R-14C-1 and R-12A-1: two resistor symbols printed 14C 2,2K and 12A 2,2K, each from a bare bar down to one wire that ends in a diamond named 1 (level 1). 14C and 12A are the positions of the two 2,2K BECKMAN packs of the parts list; one resistor of each is drawn and no pack pin number is printed. Pin 1 = the bar end, pin 2 = the end on the wire named 1.\nsheet 1: R-10A-1 (on SW1 level 1 at circle 54), R-18C-1 (on SWR level 0 at circle 75) and R-18A-1 (on W16 level 0 at circle 15): single resistor symbols printed 2,2K from the line up to a bare bar. The parts list has no single 2,2K resistor; OPEN whether they are resistors of the packs 14C and 12A. Pin 1 = the bar end, pin 2 = the line end.\nsheet 1: Fork marks: a small fork (a U on a short stem) stands on a dot on these lines, with no value, no position and no pin number: circles 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72 (not 73), 16 (W17) and 95 (SSTOP, where 470 is printed under the fork). No part and no pin is written for them. OPEN: what the fork stands for; the drawing does not say.\nsheet 1: The supply ends of all nine resistors are bare bars with no text: they are on the open line.\nsheet 1: Not drawn on the page: the sixth gate of 16C (pins 9, 8) and the fourth gate of 6A (pins 12, 13, 11).\nsheet 1: The signal printed as the digit 1 with level digit 1 is written as the net 1. Its diamond is on the wire under the resistors 14C and 12A; the name alone is printed at the pins.\nsheet 1: 4B upper half: the wire named 1 goes to pin 1; from a dot on it a wire goes up to a dot on the pin 4 wire and on round the corner to pin 13 on top of the box. It crosses the DECP wire to pin 12 with no dot: not joined.\nsheet 1: 2C lower half: the number at the SW2 level 0 input is blotted and reads 19; the other pins of this half are printed 12, 11, 14, 15 and 9, so the input left over is 13 (inferred). The 11 is faint. The name at pin 14 is smudged and reads RUN with an open ring (level 0).\nsheet 1: Lines of circles 12 (TC1), 56 (SW2 level 1) and 57 (SW2 level 0) have a dot with a branch to a diamond with no name: the names are used at other pins of the page. CONTS level 1 (10A pin 10) ends in a diamond and is printed nowhere else on the page.\nsheet 1: The S inputs of each 74120 half that are joined (pins 3 and 2, or 14 and 13) are drawn as a small loop from a dot on the level 0 switch line.\nsheet 1: 14A lower half: pin 15 carries the text GND (the other halves have the 1 signal there); SW10 level 0 goes to pin 13 alone and RESTART level 0 to pin 14. Circle 34 is on the MCL level 0 output from a dot, with no name of its own.\nsheet 1: ALPHA: the drawing prints the Greek letter alpha, with no level digit, at the diamond on 16B pin 13 and at 16A pin 12.\nsheet 1: SWR level 0 is printed at circle 75 (with the 2,2K resistor, into 18C pin 12), at 16B pin 9 and at the diamond on 2B pin 4. One net: 2B pin 4 is the only output on it.\nsheet 1: The RESTART level 0 wire into 18C pin 13 passes under circle 75 without touching its line.\nsheet 1: 16A second box (pins 12, 11, 14, 13, 15): the type field in its corner is smudged; the first 16A box prints 8098.\nsheet 1: Each of the lines to circles 88, 89, 91, 92, 90 and of T13 (circle 11) has a dot with a branch to a diamond with no name.\nsheet 1: PB9, PB10, PB11 and PB12 (level 0) are each driven by 16A and by 18A (three-state drivers, enables T13 level 0 and CE level 0); the 18A outputs end in diamonds with the names.\nsheet 1: LOADIND: the diamond on 8B pin 11 prints LOADIND with no level digit; 16C pin 5 prints LOAD IND with level digit 1. Taken as one signal, named as at the driver.\nsheet 1: 2A: each half has 0,47 uF from its C pin (14, 6) to a dot; from the dot a 10K resistor goes to a bare bar and a diode goes down to the R/C pin (15, 7). The capacitor plate on the dot side is drawn as an open box (a polarity mark); no + is printed.\nsheet 1: 2A pins 12 and 5 cross as an X with no dot before 2C: pin 12 comes down to the dot on the line into 2C pins 2 and 3; from that dot a wire goes down, left under both 2A boxes and up to 2A pin 2. Pin 5 goes up to 2C pin 4.\nsheet 1: 2A pins 1 and 9 and 2B pins 1 and 9 go to ground symbols.\nsheet 1: 8B pin 4: its wire goes left and down and ends at the printed name CONTS with an open ring (level 0). 8A pin 5 comes down to the dot on the RUN level 1 output of 8B pin 6.\nsheet 1: Cross-coupled pairs drawn as an X with no dot: 8B pin 6 to 8C pin 1 and 8C pin 6 to 8B pin 5; 6B pin 11 to 6B pin 10 and 6B pin 8 to 6B pin 12; 8B pin 8 to 8B pin 12 and 8B pin 11 to 8B pin 10; 18C pin 3 to 18C pin 4 and 18C pin 6 to 18C pin 2; 4C pin 3 to 4C pin 4 and 4C pin 6 to 4C pin 2; 4A pin 6 to 4A pin 2 and 4A pin 3 to 4A pin 4.\nsheet 1: Circle 28 is printed TEST level 1 and its wire goes to a ground symbol; it is written on GND.\nsheet 1: Circle 95 (SSTOP level 0) has a dot with a branch to a diamond with no name, as has circle 13 (TP1 level 1).\nsheet 1: 4B lower half: pin 5 is not on the drawing. 10C: only pins 11, 9, 8, 5 and 10 are drawn (one half).\nsheet 1: 2B: each half has only a 10K resistor from its R/C pin (15, 7) to a bare bar; no capacitor is drawn and pins 14 and 6 are not on the drawing.\nsheet 1: Circle 94: a wire goes right and then down as a DASHED line to a ground symbol. OPEN whether pin 94 is ground; it is on the open line.\nsheet 1: 4A_5 (circle 9) and 4A_1 (circle 10): the printed names are partly blotted. At circle 9 it reads R, a blotted sign (8, S or 5), /15 with level digit 0; at circle 10 it reads K or R, O or 0, /7 with level digit 0. The names are not settled, so the nets are named after their pins.\nsheet 1: Circles 21 and 23 (CPUR level 0 and level 1) each have a dot with a branch to a diamond with no name.\nsheet 1: The dashed frame printed SPARE (lower right) holds the 4C gate with pins 9, 10 and 8, whose three wires end in small open rings (not connected), and also the gates 6A (9, 10 to 8) and 6B (1, 2 to 3) that make RR level 1 from PCON level 0 and TP1 level 1. Those two are wired with named signals and are written as drawn.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nPins drawn as unconnected stubs: 10A.6 12B.6 14B.10 16B.14 16B.15 4C.10 4C.8 4C.9\nOPEN, pins not settled from the drawing (left out of every net): P.94 R-10A-1.1 R-12A-1.1 R-14C-1.1 R-18A-1.1 R-18C-1.1 R-2A-1.1 R-2A-2.1 R-2B-1.1 R-2B-2.1"
  },
  "parts": [
    {
      "ref": "14B",
      "type": "74120",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "74118",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "74107",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "74120",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "74120",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "74120",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "74107",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "74120",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "74120",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "7450",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8B",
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
      "ref": "4C",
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
      "ref": "8C",
      "type": "7420",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "7400",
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
      "ref": "16C",
      "type": "7416",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "7400",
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
      "ref": "2B",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-2A-1",
      "type": "C",
      "confidence": "read",
      "value": "0.47UF",
      "page": "1"
    },
    {
      "ref": "C-2A-2",
      "type": "C",
      "confidence": "read",
      "value": "0.47UF",
      "page": "1"
    },
    {
      "ref": "D-2A-1",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "D-2A-2",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "R-10A-1",
      "type": "R",
      "confidence": "read",
      "value": "2.2KOHM",
      "page": "1"
    },
    {
      "ref": "R-12A-1",
      "type": "R",
      "confidence": "read",
      "value": "2.2KOHM",
      "page": "1"
    },
    {
      "ref": "R-14C-1",
      "type": "R",
      "confidence": "read",
      "value": "2.2KOHM",
      "page": "1"
    },
    {
      "ref": "R-18A-1",
      "type": "R",
      "confidence": "read",
      "value": "2.2KOHM",
      "page": "1"
    },
    {
      "ref": "R-18C-1",
      "type": "R",
      "confidence": "read",
      "value": "2.2KOHM",
      "page": "1"
    },
    {
      "ref": "R-2A-1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-2A-2",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-2B-1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-2B-2",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "18B/8",
      "part": "18B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "18B/11",
      "part": "18B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "18B/3",
      "part": "18B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "18B/6",
      "part": "18B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "18C/11",
      "part": "18C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "18C/8",
      "part": "18C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "18C/3",
      "part": "18C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "18C/6",
      "part": "18C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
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
        4,
        5
      ],
      "output": 6,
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
      "id": "8B/11",
      "part": "8B",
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
        9,
        10,
        12,
        13
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8C/6",
      "part": "8C",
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
      "id": "8A/3",
      "part": "8A",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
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
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6C/8",
      "part": "6C",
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
      "id": "6C/6",
      "part": "6C",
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
        1,
        2
      ],
      "output": 3,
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
      "id": "4C/11",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "4C/8",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        9,
        10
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
        5
      ],
      "output": 6,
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
      "id": "16C/4",
      "part": "16C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "16C/2",
      "part": "16C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "16C/6",
      "part": "16C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16C/10",
      "part": "16C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "16C/12",
      "part": "16C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "R-14C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-12A-1.2",
          "confidence": "read"
        },
        {
          "at": "10A.1",
          "confidence": "read"
        },
        {
          "at": "10A.15",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "12B.15",
          "confidence": "read"
        },
        {
          "at": "12C.1",
          "confidence": "read"
        },
        {
          "at": "12C.15",
          "confidence": "read"
        },
        {
          "at": "14A.1",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        },
        {
          "at": "14B.15",
          "confidence": "read"
        },
        {
          "at": "2C.1",
          "confidence": "read"
        },
        {
          "at": "2C.15",
          "confidence": "read"
        },
        {
          "at": "2A.3",
          "confidence": "read"
        },
        {
          "at": "2A.11",
          "confidence": "read"
        },
        {
          "at": "2B.3",
          "confidence": "read"
        },
        {
          "at": "2B.11",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        },
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "4B.13",
          "confidence": "read"
        },
        {
          "at": "4B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SW1",
      "active": "high",
      "pins": [
        {
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "R-10A-1.2",
          "confidence": "read"
        },
        {
          "at": "10A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TC1",
      "active": "high",
      "pins": [
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "10A.5",
          "confidence": "read"
        },
        {
          "at": "14A.5",
          "confidence": "read"
        },
        {
          "at": "14B.11",
          "confidence": "read"
        },
        {
          "at": "14A.11",
          "confidence": "read"
        },
        {
          "at": "2C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SW1",
      "active": "low",
      "printed": "SW1~",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "10A.3",
          "confidence": "read"
        },
        {
          "at": "10A.2",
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
          "at": "10A.7",
          "confidence": "read"
        },
        {
          "at": "8C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SW2",
      "active": "high",
      "pins": [
        {
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "10A.12",
          "confidence": "read"
        },
        {
          "at": "2C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SWE",
      "active": "high",
      "pins": [
        {
          "at": "10A.11",
          "confidence": "read"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        },
        {
          "at": "12C.5",
          "confidence": "read"
        },
        {
          "at": "12B.11",
          "confidence": "read"
        },
        {
          "at": "2C.11",
          "confidence": "read"
        },
        {
          "at": "12C.11",
          "confidence": "read"
        },
        {
          "at": "14B.5",
          "confidence": "read"
        },
        {
          "at": "2B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "START",
      "active": "low",
      "printed": "START~",
      "pins": [
        {
          "at": "10A.13",
          "confidence": "read"
        },
        {
          "at": "6C.8",
          "confidence": "read"
        },
        {
          "at": "8A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SW2",
      "active": "low",
      "printed": "SW2~",
      "pins": [
        {
          "at": "P.57",
          "confidence": "read"
        },
        {
          "at": "10A.14",
          "confidence": "read"
        },
        {
          "at": "2C.13",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "CONTS",
      "active": "low",
      "printed": "CONTS~",
      "pins": [
        {
          "at": "10A.9",
          "confidence": "read"
        },
        {
          "at": "8B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CONTS",
      "active": "high",
      "pins": [
        {
          "at": "10A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SW3",
      "active": "high",
      "pins": [
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SW3",
      "active": "low",
      "printed": "SW3~",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "12B.3",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SINST",
      "active": "low",
      "printed": "SINST~",
      "pins": [
        {
          "at": "12B.7",
          "confidence": "read"
        },
        {
          "at": "18B.9",
          "confidence": "read"
        },
        {
          "at": "6B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SW5",
      "active": "high",
      "pins": [
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "12C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SW5",
      "active": "low",
      "printed": "SW5~",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "12C.3",
          "confidence": "read"
        },
        {
          "at": "12C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEP",
      "active": "high",
      "pins": [
        {
          "at": "12C.6",
          "confidence": "read"
        },
        {
          "at": "6C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SW4",
      "active": "high",
      "pins": [
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SW4",
      "active": "low",
      "printed": "SW4~",
      "pins": [
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "12B.14",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENT",
      "active": "high",
      "pins": [
        {
          "at": "12B.10",
          "confidence": "read"
        },
        {
          "at": "6C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RUN",
      "active": "low",
      "printed": "RUN~",
      "pins": [
        {
          "at": "2C.14",
          "confidence": "read"
        },
        {
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "16C.3",
          "confidence": "read"
        },
        {
          "at": "8C.6",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CONT",
      "active": "low",
      "printed": "CONT~",
      "pins": [
        {
          "at": "2C.9",
          "confidence": "read"
        },
        {
          "at": "18B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SW6",
      "active": "high",
      "pins": [
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "12C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SW6",
      "active": "low",
      "printed": "SW6~",
      "pins": [
        {
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "12C.14",
          "confidence": "read"
        },
        {
          "at": "12C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SETADR",
      "active": "low",
      "printed": "SETADR~",
      "pins": [
        {
          "at": "12C.9",
          "confidence": "read"
        },
        {
          "at": "16B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SW8",
      "active": "high",
      "pins": [
        {
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "14B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SW8",
      "active": "low",
      "printed": "SW8~",
      "pins": [
        {
          "at": "P.67",
          "confidence": "read"
        },
        {
          "at": "14B.3",
          "confidence": "read"
        },
        {
          "at": "14B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LOAD",
      "active": "low",
      "printed": "LOAD~",
      "pins": [
        {
          "at": "14B.7",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SW7",
      "active": "high",
      "pins": [
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "14A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SW7",
      "active": "low",
      "printed": "SW7~",
      "pins": [
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "14A.3",
          "confidence": "read"
        },
        {
          "at": "14A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DECP",
      "active": "high",
      "pins": [
        {
          "at": "14A.6",
          "confidence": "read"
        },
        {
          "at": "4B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SW9",
      "active": "high",
      "pins": [
        {
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "14B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SW9",
      "active": "low",
      "printed": "SW9~",
      "pins": [
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "14B.14",
          "confidence": "read"
        },
        {
          "at": "14B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RESTART",
      "active": "low",
      "printed": "RESTART~",
      "pins": [
        {
          "at": "14B.9",
          "confidence": "read"
        },
        {
          "at": "14A.14",
          "confidence": "read"
        },
        {
          "at": "18C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SW10",
      "active": "high",
      "pins": [
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "14A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SW10",
      "active": "low",
      "printed": "SW10~",
      "pins": [
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "14A.13",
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
          "at": "14A.9",
          "confidence": "read"
        },
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "6C.10",
          "confidence": "read"
        },
        {
          "at": "8C.4",
          "confidence": "read"
        },
        {
          "at": "18C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCL",
      "active": "high",
      "pins": [
        {
          "at": "14A.10",
          "confidence": "read"
        },
        {
          "at": "18A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "14A.15",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        },
        {
          "at": "2A.9",
          "confidence": "read"
        },
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "2B.1",
          "confidence": "read"
        },
        {
          "at": "2B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_8",
      "active": "none",
      "pins": [
        {
          "at": "18B.8",
          "confidence": "read"
        },
        {
          "at": "18B.12",
          "confidence": "read"
        },
        {
          "at": "18B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_11",
      "active": "none",
      "pins": [
        {
          "at": "18B.11",
          "confidence": "read"
        },
        {
          "at": "16B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SWR",
      "active": "low",
      "printed": "SWR~",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "R-18C-1.2",
          "confidence": "read"
        },
        {
          "at": "18C.12",
          "confidence": "read"
        },
        {
          "at": "16B.9",
          "confidence": "read"
        },
        {
          "at": "2B.4",
          "confidence": "read"
        },
        {
          "at": "2B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_11",
      "active": "none",
      "pins": [
        {
          "at": "18C.11",
          "confidence": "read"
        },
        {
          "at": "18C.9",
          "confidence": "read"
        },
        {
          "at": "18C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_8",
      "active": "none",
      "pins": [
        {
          "at": "18C.8",
          "confidence": "read"
        },
        {
          "at": "16B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEPOSIT",
      "active": "low",
      "printed": "DEPOSIT~",
      "pins": [
        {
          "at": "16B.6",
          "confidence": "read"
        },
        {
          "at": "6C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_2",
      "active": "none",
      "pins": [
        {
          "at": "16B.2",
          "confidence": "read"
        },
        {
          "at": "16A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_3",
      "active": "none",
      "pins": [
        {
          "at": "16B.3",
          "confidence": "read"
        },
        {
          "at": "16A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_5",
      "active": "none",
      "pins": [
        {
          "at": "16B.5",
          "confidence": "read"
        },
        {
          "at": "16A.2",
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
          "at": "16A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALPHA",
      "active": "high",
      "pins": [
        {
          "at": "16B.13",
          "confidence": "read"
        },
        {
          "at": "16A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T13",
      "active": "low",
      "printed": "T13~",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "16A.1",
          "confidence": "read"
        },
        {
          "at": "16A.15",
          "confidence": "read"
        },
        {
          "at": "18A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PB8",
      "active": "low",
      "printed": "PB8~",
      "pins": [
        {
          "at": "16A.7",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "4C.12",
          "confidence": "read"
        },
        {
          "at": "4C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PB9",
      "active": "low",
      "printed": "PB9~",
      "pins": [
        {
          "at": "16A.5",
          "confidence": "read"
        },
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "18A.5",
          "confidence": "read"
        },
        {
          "at": "18B.4",
          "confidence": "read"
        },
        {
          "at": "18B.5",
          "confidence": "read"
        },
        {
          "at": "10C.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PB11",
      "active": "low",
      "printed": "PB11~",
      "pins": [
        {
          "at": "16A.3",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "18A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PB12",
      "active": "low",
      "printed": "PB12~",
      "pins": [
        {
          "at": "16A.9",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "18A.9",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PB10",
      "active": "low",
      "printed": "PB10~",
      "pins": [
        {
          "at": "16A.11",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "18A.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "W17",
      "active": "low",
      "printed": "W17~",
      "pins": [
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "18B.1",
          "confidence": "read"
        },
        {
          "at": "18B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_3",
      "active": "none",
      "pins": [
        {
          "at": "18B.3",
          "confidence": "read"
        },
        {
          "at": "16A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PB15",
      "active": "low",
      "printed": "PB15~",
      "pins": [
        {
          "at": "16A.13",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SING",
      "active": "low",
      "printed": "SING~",
      "pins": [
        {
          "at": "8B.2",
          "confidence": "read"
        },
        {
          "at": "6B.8",
          "confidence": "read"
        },
        {
          "at": "6B.12",
          "confidence": "read"
        },
        {
          "at": "10C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_3",
      "active": "none",
      "pins": [
        {
          "at": "8B.3",
          "confidence": "read"
        },
        {
          "at": "18A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SING",
      "active": "high",
      "pins": [
        {
          "at": "18A.6",
          "confidence": "read"
        },
        {
          "at": "6B.11",
          "confidence": "read"
        },
        {
          "at": "6B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RUN",
      "active": "high",
      "pins": [
        {
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "8B.6",
          "confidence": "read"
        },
        {
          "at": "8A.5",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PINT",
      "active": "high",
      "pins": [
        {
          "at": "8C.9",
          "confidence": "read"
        },
        {
          "at": "4C.6",
          "confidence": "read"
        },
        {
          "at": "4C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "NOOP",
      "active": "low",
      "printed": "NOOP~",
      "pins": [
        {
          "at": "8C.12",
          "confidence": "read"
        },
        {
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "18A.14",
          "confidence": "read"
        },
        {
          "at": "4A.11",
          "confidence": "read"
        },
        {
          "at": "6A.4",
          "confidence": "read"
        },
        {
          "at": "6A.5",
          "confidence": "read"
        },
        {
          "at": "4A.10",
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
          "at": "18A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CE",
      "active": "low",
      "printed": "CE~",
      "pins": [
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "18A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PB13",
      "active": "low",
      "printed": "PB13~",
      "pins": [
        {
          "at": "18A.13",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "W16",
      "active": "low",
      "printed": "W16~",
      "pins": [
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "R-18A-1.2",
          "confidence": "read"
        },
        {
          "at": "18A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PB14",
      "active": "low",
      "printed": "PB14~",
      "pins": [
        {
          "at": "18A.11",
          "confidence": "read"
        },
        {
          "at": "P.86",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SWL1",
      "active": "low",
      "printed": "SWL1~",
      "pins": [
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SWL2",
      "active": "low",
      "printed": "SWL2~",
      "pins": [
        {
          "at": "16C.2",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LOADIND",
      "active": "high",
      "pins": [
        {
          "at": "16C.5",
          "confidence": "read"
        },
        {
          "at": "8B.11",
          "confidence": "read"
        },
        {
          "at": "8B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SWL8",
      "active": "low",
      "printed": "SWL8~",
      "pins": [
        {
          "at": "16C.6",
          "confidence": "read"
        },
        {
          "at": "P.82",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DECODE",
      "active": "high",
      "pins": [
        {
          "at": "16C.11",
          "confidence": "read"
        },
        {
          "at": "4B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SWL7",
      "active": "low",
      "printed": "SWL7~",
      "pins": [
        {
          "at": "16C.10",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_14",
      "active": "none",
      "pins": [
        {
          "at": "2A.14",
          "confidence": "read"
        },
        {
          "at": "C-2A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-2A-1_2",
      "active": "none",
      "pins": [
        {
          "at": "C-2A-1.2",
          "confidence": "read"
        },
        {
          "at": "R-2A-1.2",
          "confidence": "read"
        },
        {
          "at": "D-2A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_15",
      "active": "none",
      "pins": [
        {
          "at": "D-2A-1.2",
          "confidence": "read"
        },
        {
          "at": "2A.15",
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
          "at": "C-2A-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-2A-2_2",
      "active": "none",
      "pins": [
        {
          "at": "C-2A-2.2",
          "confidence": "read"
        },
        {
          "at": "R-2A-2.2",
          "confidence": "read"
        },
        {
          "at": "D-2A-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_7",
      "active": "none",
      "pins": [
        {
          "at": "D-2A-2.2",
          "confidence": "read"
        },
        {
          "at": "2A.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_4",
      "active": "none",
      "pins": [
        {
          "at": "2A.4",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_12",
      "active": "none",
      "pins": [
        {
          "at": "2A.12",
          "confidence": "read"
        },
        {
          "at": "2A.2",
          "confidence": "read"
        },
        {
          "at": "2C.2",
          "confidence": "read"
        },
        {
          "at": "2C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_5",
      "active": "none",
      "pins": [
        {
          "at": "2A.5",
          "confidence": "read"
        },
        {
          "at": "2C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_7",
      "active": "none",
      "pins": [
        {
          "at": "2C.7",
          "confidence": "read"
        },
        {
          "at": "4C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRAPAS",
      "active": "low",
      "printed": "TRAPAS~",
      "pins": [
        {
          "at": "4C.1",
          "confidence": "read"
        },
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "2B.2",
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
          "at": "4C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "START",
      "active": "high",
      "pins": [
        {
          "at": "6C.9",
          "confidence": "read"
        },
        {
          "at": "6B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RR",
      "active": "high",
      "pins": [
        {
          "at": "6C.1",
          "confidence": "read"
        },
        {
          "at": "6B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PB9",
      "active": "high",
      "pins": [
        {
          "at": "18B.6",
          "confidence": "read"
        },
        {
          "at": "6C.13",
          "confidence": "read"
        },
        {
          "at": "10C.11",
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
          "at": "6B.4",
          "confidence": "read"
        },
        {
          "at": "6B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SSTOP",
      "active": "low",
      "printed": "SSTOP~",
      "pins": [
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "8C.5",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TP1",
      "active": "high",
      "pins": [
        {
          "at": "P.13",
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
          "at": "10C.9",
          "confidence": "read"
        },
        {
          "at": "6A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TP1",
      "active": "low",
      "printed": "TP1~",
      "pins": [
        {
          "at": "6A.3",
          "confidence": "read"
        },
        {
          "at": "8A.12",
          "confidence": "read"
        },
        {
          "at": "8A.10",
          "confidence": "read"
        },
        {
          "at": "8A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_11",
      "active": "none",
      "pins": [
        {
          "at": "8A.11",
          "confidence": "read"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_8",
      "active": "none",
      "pins": [
        {
          "at": "8B.8",
          "confidence": "read"
        },
        {
          "at": "8B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_8",
      "active": "none",
      "pins": [
        {
          "at": "8A.8",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_3",
      "active": "none",
      "pins": [
        {
          "at": "18C.3",
          "confidence": "read"
        },
        {
          "at": "18C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_3",
      "active": "none",
      "pins": [
        {
          "at": "8A.3",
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
          "at": "18C.2",
          "confidence": "read"
        },
        {
          "at": "16C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SWL10",
      "active": "low",
      "printed": "SWL10~",
      "pins": [
        {
          "at": "16C.12",
          "confidence": "read"
        },
        {
          "at": "P.84",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DECODE",
      "active": "low",
      "printed": "DECODE~",
      "pins": [
        {
          "at": "4B.2",
          "confidence": "read"
        },
        {
          "at": "P.22",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PLS",
      "active": "high",
      "pins": [
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "4B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_11",
      "active": "none",
      "pins": [
        {
          "at": "4C.11",
          "confidence": "read"
        },
        {
          "at": "4B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PCON",
      "active": "low",
      "printed": "PCON~",
      "pins": [
        {
          "at": "10C.5",
          "confidence": "read"
        },
        {
          "at": "6A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2B_15",
      "active": "none",
      "pins": [
        {
          "at": "2B.15",
          "confidence": "read"
        },
        {
          "at": "R-2B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2B_7",
      "active": "none",
      "pins": [
        {
          "at": "2B.7",
          "confidence": "read"
        },
        {
          "at": "R-2B-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPUR",
      "active": "high",
      "pins": [
        {
          "at": "6C.3",
          "confidence": "read"
        },
        {
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "4A.4",
          "confidence": "read"
        },
        {
          "at": "P.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPUR",
      "active": "low",
      "printed": "CPUR~",
      "pins": [
        {
          "at": "6C.5",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "P.21",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EXM",
      "active": "low",
      "printed": "EXM~",
      "pins": [
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "4A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "NOOP",
      "active": "high",
      "pins": [
        {
          "at": "6A.6",
          "confidence": "read"
        },
        {
          "at": "P.24",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EXAM",
      "active": "low",
      "printed": "EXAM~",
      "pins": [
        {
          "at": "4A.8",
          "confidence": "read"
        },
        {
          "at": "P.30",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_5",
      "active": "none",
      "pins": [
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "4A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_1",
      "active": "none",
      "pins": [
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "4A.1",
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
          "at": "6B.1",
          "confidence": "read"
        },
        {
          "at": "6B.2",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1030",
    "partNumber": "322029",
    "title": "Panel Control 2",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Front panel control 2.",
    "printVersion": "I",
    "ecoVersion": "6",
    "printVersions": [
      {
        "print": "I",
        "eco": "6"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 114
      },
      "layers": 2
    },
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1030-panel-control-2-files/sources/2A30-p37.png",
      "title": "2A30 PANEL CONTROL 2 (book page 37)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 37,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "PANEL CONTROL 2",
      "source": 1,
      "sheetNumber": "2A30"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 957,
      "y": 486,
      "width": 95,
      "height": 186,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0.307
    },
    {
      "source": 1,
      "x": 957,
      "y": 1019,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1822,
      "y": 215,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0.864
    },
    {
      "source": 1,
      "x": 2244,
      "y": 1511,
      "width": 95,
      "height": 187,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.447
    },
    {
      "source": 1,
      "x": 2247,
      "y": 1246,
      "width": 92,
      "height": 185,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 957,
      "y": 1283,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "ref": "14A",
      "by": "tool",
      "score": 0.334
    },
    {
      "source": 1,
      "x": 957,
      "y": 753,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "ref": "14A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 419,
      "y": 488,
      "width": 95,
      "height": 186,
      "kind": "chip",
      "ref": "10A",
      "by": "tool",
      "score": 0.353
    },
    {
      "source": 1,
      "x": 419,
      "y": 221,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "10A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 420,
      "y": 1551,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0.343
    },
    {
      "source": 1,
      "x": 3052,
      "y": 358,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0.452
    },
    {
      "source": 1,
      "x": 2425,
      "y": 1691,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "10C",
      "by": "tool",
      "score": 0.619
    },
    {
      "source": 1,
      "x": 1823,
      "y": 749,
      "width": 65,
      "height": 245,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0.558
    },
    {
      "source": 1,
      "x": 1823,
      "y": 1106,
      "width": 65,
      "height": 122,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2483,
      "y": 359,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.31
    },
    {
      "source": 1,
      "x": 2724,
      "y": 359,
      "width": 92,
      "height": 185,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.425
    },
    {
      "source": 1,
      "x": 2032,
      "y": 215,
      "width": 64,
      "height": 244,
      "kind": "chip",
      "ref": "16A",
      "by": "tool",
      "score": 0.428
    },
    {
      "source": 1,
      "x": 3082,
      "y": 741,
      "width": 63,
      "height": 125,
      "kind": "chip",
      "ref": "16A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 419,
      "y": 755,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "ref": "12B",
      "by": "tool",
      "score": 0.579
    },
    {
      "source": 1,
      "x": 419,
      "y": 1284,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "ref": "12B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 419,
      "y": 1020,
      "width": 95,
      "height": 184,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0.746
    },
    {
      "source": 1,
      "x": 957,
      "y": 219,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0.509
    },
    {
      "source": 1,
      "x": 1464,
      "y": 1323,
      "width": 65,
      "height": 125,
      "kind": "gate",
      "ref": "6C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.515
    },
    {
      "source": 1,
      "x": 1195,
      "y": 1961,
      "width": 64,
      "height": 126,
      "kind": "gate",
      "ref": "6C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.348
    },
    {
      "source": 1,
      "x": 1644,
      "y": 1368,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "8B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.411
    },
    {
      "source": 1,
      "x": 1643,
      "y": 1841,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "8B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.311
    },
    {
      "source": 1,
      "x": 1643,
      "y": 1722,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "8B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.489
    },
    {
      "source": 1,
      "x": 1644,
      "y": 750,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "8B",
      "gate": 4,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1464,
      "y": 1707,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "ref": "8A",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.35
    },
    {
      "source": 1,
      "x": 2783,
      "y": 1407,
      "width": 65,
      "height": 67,
      "kind": "gate",
      "ref": "8A",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.419
    },
    {
      "source": 1,
      "x": 1464,
      "y": 1855,
      "width": 64,
      "height": 68,
      "kind": "gate",
      "ref": "8A",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.383
    },
    {
      "source": 1,
      "x": 1739,
      "y": 1308,
      "width": 61,
      "height": 66,
      "kind": "gate",
      "ref": "8A",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.505
    },
    {
      "source": 1,
      "x": 2484,
      "y": 1957,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "4C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.395
    },
    {
      "source": 1,
      "x": 3229,
      "y": 343,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "4C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.316
    },
    {
      "source": 1,
      "x": 2094,
      "y": 1631,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "4C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.425
    },
    {
      "source": 1,
      "x": 3229,
      "y": 224,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "4C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.329
    },
    {
      "source": 1,
      "x": 1196,
      "y": 2259,
      "width": 35,
      "height": 69,
      "kind": "gate",
      "ref": "4A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.593
    },
    {
      "source": 1,
      "x": 1195,
      "y": 2141,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "4A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.618
    },
    {
      "source": 1,
      "x": 1645,
      "y": 2138,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "4A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.536
    },
    {
      "source": 1,
      "x": 1644,
      "y": 2019,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "4A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.418
    },
    {
      "source": 1,
      "x": 1643,
      "y": 1484,
      "width": 35,
      "height": 126,
      "kind": "gate",
      "ref": "8C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.705
    },
    {
      "source": 1,
      "x": 1644,
      "y": 840,
      "width": 34,
      "height": 124,
      "kind": "gate",
      "ref": "8C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.303
    },
    {
      "source": 1,
      "x": 1493,
      "y": 439,
      "width": 36,
      "height": 68,
      "kind": "gate",
      "ref": "18C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.468
    },
    {
      "source": 1,
      "x": 2933,
      "y": 1392,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "18C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.316
    },
    {
      "source": 1,
      "x": 1643,
      "y": 455,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "18C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.435
    },
    {
      "source": 1,
      "x": 2932,
      "y": 1273,
      "width": 36,
      "height": 68,
      "kind": "gate",
      "ref": "18C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.373
    },
    {
      "source": 1,
      "x": 1315,
      "y": 2125,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "6A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.306
    },
    {
      "source": 1,
      "x": 2185,
      "y": 2078,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "6A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.75
    },
    {
      "source": 1,
      "x": 1313,
      "y": 1813,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "6A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.489
    },
    {
      "source": 1,
      "x": 2393,
      "y": 745,
      "width": 57,
      "height": 66,
      "kind": "gate",
      "ref": "16C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.401
    },
    {
      "source": 1,
      "x": 3052,
      "y": 1390,
      "width": 57,
      "height": 65,
      "kind": "gate",
      "ref": "16C",
      "gate": 2,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.359
    },
    {
      "source": 1,
      "x": 2393,
      "y": 835,
      "width": 52,
      "height": 64,
      "kind": "gate",
      "ref": "16C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.442
    },
    {
      "source": 1,
      "x": 2393,
      "y": 1012,
      "width": 54,
      "height": 66,
      "kind": "gate",
      "ref": "16C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.404
    },
    {
      "source": 1,
      "x": 2393,
      "y": 924,
      "width": 53,
      "height": 65,
      "kind": "gate",
      "ref": "16C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.392
    },
    {
      "source": 1,
      "x": 1344,
      "y": 1455,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "18B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.327
    },
    {
      "source": 1,
      "x": 1643,
      "y": 277,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "18B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.334
    },
    {
      "source": 1,
      "x": 2932,
      "y": 804,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "18B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.722
    },
    {
      "source": 1,
      "x": 1493,
      "y": 262,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "18B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.692
    },
    {
      "source": 1,
      "x": 1892,
      "y": 1324,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "6B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.382
    },
    {
      "source": 1,
      "x": 2932,
      "y": 981,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "6B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.462
    },
    {
      "source": 1,
      "x": 2485,
      "y": 2077,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "6B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.386
    },
    {
      "source": 1,
      "x": 2932,
      "y": 1101,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "6B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.529
    },
    {
      "source": 1,
      "x": 420,
      "y": 1937,
      "width": 95,
      "height": 184,
      "kind": "chip",
      "ref": "2B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 690,
      "y": 1935,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "ref": "2B",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 37,
        "sheetNumber": "2A30",
        "revision": "1030/II",
        "title": "PANEL CONTROL 2",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322029-1.jpg",
        "catalogueFile": "322029/322029-Component Side - PCB Version I.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322029-2.jpg",
        "catalogueFile": "322029/322029-Solder Side - PCB Version I.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322029.html",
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
      "x": 957,
      "y": 486,
      "width": 95,
      "height": 186,
      "kind": "chip",
      "code": "14B",
      "type": "74120",
      "readBy": "a person, 2026-12-24",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of 14B, written 74120; the parts list has 6 pk 74120: 10A, 12C, 14B, 12B, 14A, 2C",
      "found": {
        "x": 959,
        "y": 457,
        "width": 111,
        "height": 521
      }
    },
    {
      "source": 1,
      "x": 1822,
      "y": 215,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "code": "16B",
      "type": "74118",
      "readBy": "a person, 2026-12-24",
      "score": 0.864,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74118",
      "found": {
        "x": 1811,
        "y": 160,
        "width": 119,
        "height": 483
      }
    },
    {
      "source": 1,
      "x": 2244,
      "y": 1511,
      "width": 95,
      "height": 187,
      "kind": "chip",
      "code": "4B",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0.447,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 4B, written 74107; the parts list has 2 pk 74107: 4B, 10C",
      "found": {
        "x": 2247,
        "y": 1162,
        "width": 93,
        "height": 608
      }
    },
    {
      "source": 1,
      "x": 957,
      "y": 1283,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "code": "14A",
      "type": "74120",
      "score": 0.334,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of 14A, written 74120; the parts list has 6 pk 74120: 10A, 12C, 14B, 12B, 14A, 2C",
      "found": {
        "x": 970,
        "y": 948,
        "width": 88,
        "height": 628
      }
    },
    {
      "source": 1,
      "x": 419,
      "y": 488,
      "width": 95,
      "height": 186,
      "kind": "chip",
      "code": "10A",
      "type": "74120",
      "readBy": "a person, 2026-12-24",
      "score": 0.353,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of 10A, written 74120; the parts list has 6 pk 74120: 10A, 12C, 14B, 12B, 14A, 2C",
      "found": {
        "x": 436,
        "y": 147,
        "width": 84,
        "height": 630
      }
    },
    {
      "source": 1,
      "x": 420,
      "y": 1551,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "2C",
      "type": "74120",
      "readBy": "a person, 2026-12-24",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of 2C, written 74120; the parts list has 6 pk 74120: 10A, 12C, 14B, 12B, 14A, 2C",
      "found": {
        "x": 438,
        "y": 1269,
        "width": 88,
        "height": 497
      }
    },
    {
      "source": 1,
      "x": 2589,
      "y": 349,
      "width": 123,
      "height": 202,
      "kind": "chip",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the wires between two one-shot halves found as a chip"
    },
    {
      "source": 1,
      "x": 566,
      "y": 1932,
      "width": 128,
      "height": 180,
      "kind": "chip",
      "type": "7410",
      "score": 0.42,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the wires between two one-shot halves found as a chip"
    },
    {
      "source": 1,
      "x": 2425,
      "y": 1691,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "10C",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0.619,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 10C, written 74107; the other half is not drawn",
      "found": {
        "x": 2428,
        "y": 1668,
        "width": 92,
        "height": 244
      }
    },
    {
      "source": 1,
      "x": 1823,
      "y": 749,
      "width": 65,
      "height": 245,
      "kind": "chip",
      "code": "18A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.558,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of the buffer package 18A, written 8097",
      "found": {
        "x": 1826,
        "y": 714,
        "width": 63,
        "height": 319
      }
    },
    {
      "source": 1,
      "x": 2483,
      "y": 359,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "code": "2A",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the one-shot 2A, written 123; the parts list has 2 pk 74123: 2A, 2B",
      "found": {
        "x": 2491,
        "y": 344,
        "width": 80,
        "height": 237
      }
    },
    {
      "source": 1,
      "x": 2032,
      "y": 215,
      "width": 64,
      "height": 244,
      "kind": "chip",
      "code": "16A",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.428,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of the buffer package 16A, written 8098",
      "found": {
        "x": 2029,
        "y": 197,
        "width": 73,
        "height": 259
      }
    },
    {
      "source": 1,
      "x": 3052,
      "y": 358,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "code": "2C",
      "type": "74120",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of 2C, written 74120; the parts list has 6 pk 74120: 10A, 12C, 14B, 12B, 14A, 2C",
      "found": {
        "x": 3054,
        "y": 338,
        "width": 81,
        "height": 233
      }
    },
    {
      "source": 1,
      "x": 419,
      "y": 755,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "code": "12B",
      "type": "74120",
      "readBy": "a person, 2026-12-24",
      "score": 0.579,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of 12B, written 74120; the parts list has 6 pk 74120: 10A, 12C, 14B, 12B, 14A, 2C",
      "found": {
        "x": 424,
        "y": 757,
        "width": 85,
        "height": 209
      }
    },
    {
      "source": 1,
      "x": 419,
      "y": 1020,
      "width": 95,
      "height": 184,
      "kind": "chip",
      "code": "12C",
      "type": "74120",
      "readBy": "a person, 2026-12-24",
      "score": 0.746,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of 12C, written 74120; the parts list has 6 pk 74120: 10A, 12C, 14B, 12B, 14A, 2C",
      "found": {
        "x": 424,
        "y": 1017,
        "width": 86,
        "height": 203
      }
    },
    {
      "source": 1,
      "x": 2724,
      "y": 359,
      "width": 92,
      "height": 185,
      "kind": "chip",
      "code": "2A",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.425,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the one-shot 2A, written 123; the parts list has 2 pk 74123: 2A, 2B",
      "found": {
        "x": 2727,
        "y": 366,
        "width": 79,
        "height": 193
      }
    },
    {
      "source": 1,
      "x": 957,
      "y": 219,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "code": "12C",
      "type": "74120",
      "readBy": "a person, 2026-12-24",
      "score": 0.509,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of 12C, written 74120; the parts list has 6 pk 74120: 10A, 12C, 14B, 12B, 14A, 2C",
      "found": {
        "x": 961,
        "y": 240,
        "width": 84,
        "height": 164
      }
    },
    {
      "source": 1,
      "x": 1464,
      "y": 1323,
      "width": 65,
      "height": 125,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "6C",
      "type": "7450",
      "readBy": "a person, 2026-12-24",
      "score": 0.515,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "and-or-invert gate with two two-input AND groups; the parts list has 1 pk 7450",
      "found": {
        "x": 1462,
        "y": 1335,
        "width": 48,
        "height": 108
      }
    },
    {
      "source": 1,
      "x": 1644,
      "y": 1368,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.411,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A",
      "found": {
        "x": 1631,
        "y": 1332,
        "width": 48,
        "height": 83
      }
    },
    {
      "source": 1,
      "x": 1604,
      "y": 2089,
      "width": 83,
      "height": 48,
      "kind": "gate",
      "gate": "buffer",
      "code": "4B",
      "type": "74107",
      "readBy": "carried from chip box 3 at 4B, settled by a person",
      "score": 0.449,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "two crossing wires of a latch found as a gate"
    },
    {
      "source": 1,
      "x": 1464,
      "y": 1707,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "8A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.35,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 1 pk 7432",
      "found": {
        "x": 1468,
        "y": 1706,
        "width": 59,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2783,
      "y": 1407,
      "width": 65,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "8A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.419,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 1 pk 7432",
      "found": {
        "x": 2788,
        "y": 1407,
        "width": 60,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1195,
      "y": 1961,
      "width": 64,
      "height": 126,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "6C",
      "type": "7450",
      "readBy": "a person, 2026-12-24",
      "score": 0.348,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "and-or-invert gate with two two-input AND groups; the parts list has 1 pk 7450",
      "found": {
        "x": 1198,
        "y": 1979,
        "width": 41,
        "height": 92
      }
    },
    {
      "source": 1,
      "x": 2484,
      "y": 1957,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.395,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A; the gate in the dashed frame is marked SPARE",
      "found": {
        "x": 2470,
        "y": 1926,
        "width": 51,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 1464,
      "y": 1855,
      "width": 64,
      "height": 68,
      "kind": "gate",
      "gate": "or",
      "code": "8A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.383,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 1 pk 7432",
      "found": {
        "x": 1468,
        "y": 1855,
        "width": 59,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1196,
      "y": 2259,
      "width": 35,
      "height": 69,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.593,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A",
      "found": {
        "x": 1192,
        "y": 2247,
        "width": 42,
        "height": 86
      }
    },
    {
      "source": 1,
      "x": 3229,
      "y": 343,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A; the gate in the dashed frame is marked SPARE",
      "found": {
        "x": 3208,
        "y": 332,
        "width": 52,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 1739,
      "y": 1308,
      "width": 61,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "8A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.505,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 1 pk 7432",
      "found": {
        "x": 1742,
        "y": 1313,
        "width": 57,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1643,
      "y": 1484,
      "width": 35,
      "height": 126,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.705,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input plain box (NAND); the parts list has 1 pk 7420",
      "found": {
        "x": 1646,
        "y": 1512,
        "width": 39,
        "height": 83
      }
    },
    {
      "source": 1,
      "x": 1493,
      "y": 439,
      "width": 36,
      "height": 68,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.468,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A",
      "found": {
        "x": 1489,
        "y": 447,
        "width": 49,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 3088,
      "y": 746,
      "width": 52,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.504,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "one buffer of the package 16A found as a gate; the part has its own chip box"
    },
    {
      "source": 1,
      "x": 1315,
      "y": 2125,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A; three of the four gates of 6A are drawn",
      "found": {
        "x": 1301,
        "y": 2102,
        "width": 51,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1643,
      "y": 1841,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A",
      "found": {
        "x": 1628,
        "y": 1841,
        "width": 44,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2898,
      "y": 1049,
      "width": 56,
      "height": 51,
      "kind": "gate",
      "gate": "buffer",
      "code": "6B",
      "score": 0.416,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "two crossing wires of a latch found as a gate"
    },
    {
      "source": 1,
      "x": 1608,
      "y": 1435,
      "width": 60,
      "height": 47,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.634,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "two crossing wires of a latch found as a gate"
    },
    {
      "source": 1,
      "x": 3103,
      "y": 800,
      "width": 46,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.46,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "one buffer of the package 16A found as a gate; the part has its own chip box"
    },
    {
      "source": 1,
      "x": 1195,
      "y": 2141,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.618,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A",
      "found": {
        "x": 1196,
        "y": 2135,
        "width": 35,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 2393,
      "y": 745,
      "width": 57,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.401,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, one input; the parts list has 1 pk 7416; five of the six gates of 16C are drawn",
      "found": {
        "x": 2401,
        "y": 735,
        "width": 42,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1611,
      "y": 1790,
      "width": 55,
      "height": 48,
      "kind": "gate",
      "gate": "buffer",
      "code": "8B",
      "score": 0.464,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "two crossing wires of a latch found as a gate"
    },
    {
      "source": 1,
      "x": 2933,
      "y": 1392,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A",
      "found": {
        "x": 2918,
        "y": 1381,
        "width": 40,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2898,
      "y": 1344,
      "width": 57,
      "height": 44,
      "kind": "gate",
      "gate": "buffer",
      "code": "18B",
      "score": 0.465,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "two crossing wires of a latch found as a gate"
    },
    {
      "source": 1,
      "x": 1344,
      "y": 1455,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A",
      "found": {
        "x": 1333,
        "y": 1434,
        "width": 44,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1645,
      "y": 2138,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.536,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A",
      "found": {
        "x": 1645,
        "y": 2133,
        "width": 33,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 3194,
      "y": 295,
      "width": 55,
      "height": 44,
      "kind": "gate",
      "gate": "buffer",
      "code": "14C",
      "score": 0.354,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "two crossing wires of a latch found as a gate"
    },
    {
      "source": 1,
      "x": 1644,
      "y": 2019,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.418,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A",
      "found": {
        "x": 1645,
        "y": 2018,
        "width": 34,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 1892,
      "y": 1324,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.382,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A",
      "found": {
        "x": 1882,
        "y": 1309,
        "width": 40,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 3052,
      "y": 1390,
      "width": 57,
      "height": 65,
      "kind": "gate",
      "gate": "buffer",
      "code": "16C",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.359,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, one input; the parts list has 1 pk 7416; five of the six gates of 16C are drawn",
      "found": {
        "x": 3054,
        "y": 1386,
        "width": 38,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2393,
      "y": 835,
      "width": 52,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "16C",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.442,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, one input; the parts list has 1 pk 7416; five of the six gates of 16C are drawn",
      "found": {
        "x": 2397,
        "y": 838,
        "width": 49,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 2094,
      "y": 1631,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.425,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A; the gate in the dashed frame is marked SPARE",
      "found": {
        "x": 2095,
        "y": 1626,
        "width": 32,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 1643,
      "y": 277,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.334,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A",
      "found": {
        "x": 1636,
        "y": 252,
        "width": 38,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1643,
      "y": 455,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.435,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A",
      "found": {
        "x": 1641,
        "y": 459,
        "width": 37,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2185,
      "y": 2078,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.75,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A; three of the four gates of 6A are drawn",
      "found": {
        "x": 2186,
        "y": 2076,
        "width": 32,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2393,
      "y": 1012,
      "width": 54,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "16C",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.404,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, one input; the parts list has 1 pk 7416; five of the six gates of 16C are drawn",
      "found": {
        "x": 2400,
        "y": 1013,
        "width": 43,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 3229,
      "y": 224,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A; the gate in the dashed frame is marked SPARE",
      "found": {
        "x": 3230,
        "y": 228,
        "width": 33,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1643,
      "y": 1722,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.489,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A",
      "found": {
        "x": 1645,
        "y": 1729,
        "width": 34,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2932,
      "y": 981,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.462,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A",
      "found": {
        "x": 2935,
        "y": 992,
        "width": 37,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2485,
      "y": 2077,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A",
      "found": {
        "x": 2488,
        "y": 2076,
        "width": 29,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2393,
      "y": 924,
      "width": 53,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "16C",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.392,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end, one input; the parts list has 1 pk 7416; five of the six gates of 16C are drawn",
      "found": {
        "x": 2397,
        "y": 925,
        "width": 28,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2932,
      "y": 1101,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.529,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A",
      "found": {
        "x": 2933,
        "y": 1107,
        "width": 33,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1313,
      "y": 1813,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.489,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A; three of the four gates of 6A are drawn",
      "found": {
        "x": 1315,
        "y": 1816,
        "width": 30,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2932,
      "y": 1273,
      "width": 36,
      "height": 68,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.373,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A",
      "found": {
        "x": 2933,
        "y": 1280,
        "width": 33,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2932,
      "y": 804,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.722,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A",
      "found": {
        "x": 2935,
        "y": 808,
        "width": 28,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1644,
      "y": 840,
      "width": 34,
      "height": 124,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input plain box (NAND); the parts list has 1 pk 7420",
      "found": {
        "x": 1645,
        "y": 886,
        "width": 33,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 1493,
      "y": 262,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.692,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A",
      "found": {
        "x": 1497,
        "y": 265,
        "width": 27,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 419,
      "y": 221,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "10A",
      "type": "74120",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one part of 10A, written 74120; the parts list has 6 pk 74120: 10A, 12C, 14B, 12B, 14A, 2C"
    },
    {
      "source": 1,
      "x": 957,
      "y": 1019,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "code": "14B",
      "type": "74120",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one part of 14B, written 74120; the parts list has 6 pk 74120: 10A, 12C, 14B, 12B, 14A, 2C"
    },
    {
      "source": 1,
      "x": 419,
      "y": 1284,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "code": "12B",
      "type": "74120",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one part of 12B, written 74120; the parts list has 6 pk 74120: 10A, 12C, 14B, 12B, 14A, 2C"
    },
    {
      "source": 1,
      "x": 957,
      "y": 753,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "code": "14A",
      "type": "74120",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one part of 14A, written 74120; the parts list has 6 pk 74120: 10A, 12C, 14B, 12B, 14A, 2C"
    },
    {
      "source": 1,
      "x": 3082,
      "y": 741,
      "width": 63,
      "height": 125,
      "kind": "chip",
      "code": "16A",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one part of the buffer package 16A, written 8098"
    },
    {
      "source": 1,
      "x": 1823,
      "y": 1106,
      "width": 65,
      "height": 122,
      "kind": "chip",
      "code": "18A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one part of the buffer package 18A, written 8097"
    },
    {
      "source": 1,
      "x": 2247,
      "y": 1246,
      "width": 92,
      "height": 185,
      "kind": "chip",
      "code": "4B",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 4B, written 74107; the parts list has 2 pk 74107: 4B, 10C"
    },
    {
      "source": 1,
      "x": 420,
      "y": 1937,
      "width": 95,
      "height": 184,
      "kind": "chip",
      "code": "2B",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 2B, written 123; the parts list has 2 pk 74123: 2A, 2B"
    },
    {
      "source": 1,
      "x": 690,
      "y": 1935,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "code": "2B",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 2B, written 123; the parts list has 2 pk 74123: 2A, 2B"
    },
    {
      "source": 1,
      "x": 1644,
      "y": 750,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "code": "8B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; plain box (NAND); the parts list has 7 pk 7400: 18B, 18C, 8B, 4C, 6B, 6A, 4A"
    }
  ]
}
