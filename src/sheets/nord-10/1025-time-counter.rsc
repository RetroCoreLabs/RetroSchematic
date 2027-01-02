{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 16,
    "modified": "2027-01-02T01:16:49Z"
  },
  "sheet": {
    "id": "2A25",
    "title": "TIME COUNTER",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 32
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list on the page: 1 pk 7425, 3 pk 7400, 3 pk 74S00, 1 pk 7402, 3 pk 7404, 2 pk 74S04, 2 pk 7410, 2 pk 74S10, 3 pk 74S11, 1 pk 7413, 1 pk 7420, 1 pk 7432, 1 pk 7438, 2 pk 74H51, 4 pk 74S64, 1 pk 74S112, 1 pk 74123, 1 pk 74S175, sum 33 pk; 2 stk 2N3904; 52 term.\nsheet 1: Types worked out (the refs on the inferred line): each symbol kind fits one line of the parts list and the drawn pin numbers fit that chip. Plain 2-input box with S = 74S00 (10B, 18B, 10A), without S = 7400 (10C, 8C, 18D); 3-input box with S = 74S10 (8A, 16A), without = 7410 (6C, 14D); 4-input box = 7420 (10D); box with X = 7402 (12A); inverter with S = 74S04 (4A, 18C), without = 7404 (6D, 16B); 3-input AND with S = 74S11 (6B; 4B and 12B have it printed); and-or-invert block with S = 74S64 (16C, 8B; 4C has S64 printed); and-or-invert with H = 74H51 (14B, 18A); 4-input NOR with a strobe pin 3 = 7425 (16D); the gate with a second bar and pointed end = 7438 (14A).\nsheet 1: 6A prints S54 under the symbol. The parts list has no 74S54 and four 74S64; the pins of 6A (11,1,12,13 / 2,3 / 4,6,5 / 9,10 to 8) are the 74S64 pins, so it is written 74S64 as worked out.\nsheet 1: The parts list has 3 pk 7404; the page draws two positions (6D and 16B). The third is not on the drawing and is not written.\nsheet 1: 4D prints 123 in both boxes (no 74); the parts list has 1 pk 74123.\nsheet 1: 8D is drawn as two boxes, each printed 74S112; 4D as two boxes; 2A as one box.\nsheet 1: The names at the circles are the card's own (MCL, RKL, TC0, T3, AAKL ...), not the I/O bus names of nord10-io-card-backplane, so no connector line is written: the pins are P.<n> of a connector not known yet. 50 circles are drawn; the page prints \"52 term.\".\nsheet 1: Resistor values printed without a unit are written as ohms: 220 (R-16B-1, R-12D-1, R-16B-3), 100 (R-6D-1, R-16B-2), 470 (R-10B-1), 560 (R-14B-1), 15K (R-12A-1, R-4D-1), 2,7K (R-12A-2), 5,6k (R-4D-2). Printed with the ohm sign: 270, 2,7K (R-12A-4), 500, 150.\nsheet 1: R-2B-1 500 ohm is drawn as a variable resistor (an arrow through it), two ends only.\nsheet 1: C-18D-1 and C-16A-1: the drawing prints 100 beside each with no unit, so they are written C.\nsheet 1: C-12A-1 22uF is drawn with one straight plate (the 15K side, pin 1) and one bracket plate (the transistor side, pin 2); no plus sign printed.\nsheet 1: Transistor pins: 1 emitter, 2 base, 3 collector (no pin numbers on the drawing). Diode D-12A-1: 1 anode (the ground end), 2 cathode (the bar, at the base line). The type 2N3904 is printed at both transistors (the second cut by a wire: 2N390.), 1N4151 under the diode.\nsheet 1: 16D: the fifth input, pin 3, is the strobe of the 7425, drawn at the bottom of the symbol and tied to the line 1.\nsheet 1: 8A pin 13 (gate TC0~, T3, TC2~ to pin 12): the number at the middle input is blotted and looks like 11. Pin 11 is drawn at the other 8A gate (9, 10, 11 to 8, all on DBL~); pins 1, 2 and 12 are printed here, and the third input of that 7410 gate is 13. Written as 13, on the inferred line.\nsheet 1: 18D pin 4 (gate to pin 6): the number at the upper input reads 9 (or a 4 drawn closed). Pins 5 and 6 are printed; the 7400 gate with inputs 5 and output 6 has 4 as its other input. Written as 4, on the inferred line.\nsheet 1: +5V rail at the top left: the text +5V at the rail and again at the top of each of the three resistors.\nsheet 1: The two outputs of 14A (pins 3 and 11) are joined by a wire with a dot at each: one line MCL~ to circle 47 and to a diamond MCL~.\nsheet 1: 2A: pin 1 TCLR~ at the top, pin 9 OSC at the bottom; D inputs 4, 5, 12 on the left; outputs 3, 2, 6, 7, 11, 10 on the right. Pins 13, 14, 15 (the fourth flip-flop) are not on the drawing.\nsheet 1: 4A outputs as printed: pin 12 = diamond TC0 (level 1); pin 2 = circle 9 TC0 level 0 and a diamond; pin 6 = diamond TC1 level 0 (typed text) and a small diamond; pin 4 = circle 14 TC1 level 1 (typed text) and a diamond; pin 8 = circle 13 TC2 level 0 and a diamond; pin 10 = diamond TC2 level 1.\nsheet 1: The names TC1 level 0 (at 4A pin 6) and TC1 level 1 (at circle 14, 4A pin 4) are in another typeface than the rest of the page (put in later). They are written as printed. What the drawing shows for the three bits: bit 0: 2A pin 2 to 4A pin 1, output named TC0 level 0, and 2A pin 3 to 4A pin 13, output named level 1; bit 1: 2A pin 6 to 4A pin 5, output named level 0, and 2A pin 7 to 4A pin 3, output named level 1; bit 2: 2A pin 11 to 4A pin 9, output named level 0, and 2A pin 10 to 4A pin 11, output named level 1. So bit 0 takes its level 0 name from the other one of the two outputs of its flip-flop than bits 1 and 2 do. Nothing is changed for that.\nsheet 1: The wire from 4A pin 6 to the TC1 level 0 diamond is faint (partly rubbed out) between the gate and the first corner; it is read as one wire.\nsheet 1: 6A pins 3 and 4 are joined at a dot on the WT~ line (pin 4 is in the next group of the block). 4C: pin 5 is joined to pin 6 (RET5~) by a wire round pin 4; the T5 line crosses that wire with no dot and goes to pin 4.\nsheet 1: Circle 12 is on the output of 6B pin 12 together with the diamond T3.\nsheet 1: The wire from 2B pin 8 to 10B pin 1 crosses the wire from the 470 ohm resistor down to 10B pin 2 with no dot: not joined. The OSC line to 8D pin 13 crosses the wire from 16C pin 8 down to 8D pin 11 with no dot: not joined.\nsheet 1: T3B: printed T3 with level digit 1 and then the letter B (T3,B); written T3B.\nsheet 1: BMIR31~ at circle 94: the level digit is small and touches the circle; it is read as 0.\nsheet 1: The line 1: 560 ohm from +5V to a diamond printed 1 with level digit 1. The same text stands at 4D pin 3, 8D pins 14 and 10 (with the level digit) and at 4D pin 11 and 16D pin 3 (a plain 1).\nsheet 1: MIRDRY / WT5~: the line of circle 66 (MIRDRY, level 1) to 8B pin 13 has a dot; a thin wire goes down from it, past pins 9 and 10, to a dot on the wire of 8B pin 2 and on to a diamond printed WT5 with level digit 0. So one wire carries two names; the net has the name at the circle, and 14B pin 2 (printed WT5 level 0) is on it by that name. Two things are not plain on the scan, so 8B pin 2 and 14B pin 2 are on the inferred line: (1) right under the dot the thin wire has a gap of about 3 pixels; (2) where it meets the wire of 8B pin 9 (IND~) that wire makes a small hump over it with a blot on its left side; it is read as a hump over the wire (not joined), not as a dot. It crosses the wires of 8B pins 10, 5 and 4 with no dot.\nsheet 1: 4D first half: pin 2 = T0, pin 1 = IND~, pin 3 = the line 1, pin 15 through 15K to +5V, pin 4 to 14B pin 4. No capacitor and no pin 14 or 13 are drawn at this half.\nsheet 1: IND~: circle 32 and circle 36 are joined at a dot; circle 36 has no name of its own.\nsheet 1: 16C: the wire from 14B pin 6 has a dot at pin 5 and goes on down to pin 4; the wire from 18B pin 8 to pin 6 crosses it with no dot. 8B: the output of 10B pin 6 has a dot and goes to pins 6 and 5; IDRY (circle 82) goes to pins 4 and 3 and to a diamond with no name.\nsheet 1: 8D second half: pin 14 and pin 10 on the line 1, pin 12 from 18C pin 8, pin 13 OSC, pin 11 from 16C pin 8; pin 7 is printed WT level 1 and pin 9 WT level 0 (as printed).\nsheet 1: 16D pin 5 and 16C pin 10 carry the text GND.\nsheet 1: R-4D-2 (5,6k) goes from 4D pin 7 to a bare bar with no text: left open, not put on +5V.\nsheet 1: 4D second half is printed 200ns and 123; 68 pF between pins 6 and 7.\nsheet 1: 18A_8: circle 67 is printed MPCLD with a filled blot where the level digit stands; the level cannot be read, so the net is named after its driver.\nsheet 1: 8D first half: only pin 15 (TCLR~), pin 6 (to 12A pin 6) and pin 4 (from 18D pin 6) are drawn; pins 1, 2, 3 and 5 are not on the drawing.\nsheet 1: PRIVINT~ at circle 30 is in the typed typeface; at 4D pin 9 it is hand-lettered.\nsheet 1: MIRKL: besides circle 41 the output of 14B pin 8 goes to a small circle with a slash through it and no number or name (drawn like a test point). No part is written for it.\nsheet 1: Diamonds with no name stand on the wires of circles 30 (PRIVINT~), 43 (DBL~), 64 (TRRIR~), 5 (WREN), 25 (MIR24~), 27 (MIR24), 92 (MIR31), 82 (IDRY), on the outputs to circles 9, 14, 13, 75, 39 and 53, and on 4A pin 6.\nsheet 1: Circle 21 is on the ACTLOOP line (16B pin 8) with no name of its own beside it.\nsheet 1: No supply pins of the TTL chips are drawn on this page; none are written.\nOPEN, pins not settled from the drawing (left out of every net): R-4D-2.2"
  },
  "parts": [
    {
      "ref": "2A",
      "type": "74S175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "74S64",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "7413",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12D",
      "type": "7432",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14D",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16D",
      "type": "7425",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "7438",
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
      "ref": "8C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "7410",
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
      "ref": "18B",
      "type": "74S00",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10D",
      "type": "7420",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "74S10",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "74S04",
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
      "ref": "18C",
      "type": "74S04",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "74S10",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6D",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "74S00",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18D",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "74S112",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4D",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "74H51",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "74H51",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "74S11",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "74S11",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "74S11",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "C-10B-1",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-12A-1",
      "type": "C",
      "confidence": "read",
      "value": "22UF",
      "page": "1"
    },
    {
      "ref": "C-12D-1",
      "type": "C",
      "confidence": "read",
      "value": "150PF",
      "page": "1"
    },
    {
      "ref": "C-16A-1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-16B-1",
      "type": "C",
      "confidence": "read",
      "value": "150PF",
      "page": "1"
    },
    {
      "ref": "C-18D-1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-2B-1",
      "type": "C",
      "confidence": "read",
      "value": "68PF",
      "page": "1"
    },
    {
      "ref": "C-4D-1",
      "type": "C",
      "confidence": "read",
      "value": "68PF",
      "page": "1"
    },
    {
      "ref": "D-12A-1",
      "type": "1N4151",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "Q-12A-1",
      "type": "2N3904",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "Q-12A-2",
      "type": "2N3904",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-10B-1",
      "type": "R",
      "confidence": "read",
      "value": "470OHM",
      "page": "1"
    },
    {
      "ref": "R-12A-1",
      "type": "R",
      "confidence": "read",
      "value": "15KOHM",
      "page": "1"
    },
    {
      "ref": "R-12A-2",
      "type": "R",
      "confidence": "read",
      "value": "2.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-12A-3",
      "type": "R",
      "confidence": "read",
      "value": "270OHM",
      "page": "1"
    },
    {
      "ref": "R-12A-4",
      "type": "R",
      "confidence": "read",
      "value": "2.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-12D-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-14B-1",
      "type": "R",
      "confidence": "read",
      "value": "560OHM",
      "page": "1"
    },
    {
      "ref": "R-16B-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-16B-2",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-16B-3",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-18A-1",
      "type": "R",
      "confidence": "read",
      "value": "150OHM",
      "page": "1"
    },
    {
      "ref": "R-2B-1",
      "type": "R",
      "confidence": "read",
      "value": "500OHM",
      "page": "1"
    },
    {
      "ref": "R-4D-1",
      "type": "R",
      "confidence": "read",
      "value": "15KOHM",
      "page": "1"
    },
    {
      "ref": "R-4D-2",
      "type": "R",
      "confidence": "read",
      "value": "5.6KOHM",
      "page": "1"
    },
    {
      "ref": "R-6D-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "12A/13",
      "part": "12A",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "12A/10",
      "part": "12A",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "12A/1",
      "part": "12A",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "12A/4",
      "part": "12A",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "14A/3",
      "part": "14A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "14A/11",
      "part": "14A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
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
      "id": "6D/2",
      "part": "6D",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "6D/6",
      "part": "6D",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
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
      "id": "10B/8",
      "part": "10B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10B/11",
      "part": "10B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "10B/3",
      "part": "10B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "10B/6",
      "part": "10B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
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
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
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
        5,
        4
      ],
      "output": 6,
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
      "id": "10C/6",
      "part": "10C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8C/3",
      "part": "8C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "8C/6",
      "part": "8C",
      "kind": "nand",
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
      "id": "18D/6",
      "part": "18D",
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
        3,
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8A/12",
      "part": "8A",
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
      "id": "8A/8",
      "part": "8A",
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
      "id": "16A/12",
      "part": "16A",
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
      "id": "16A/6",
      "part": "16A",
      "kind": "nand",
      "inputs": [
        4,
        3,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "6C/6",
      "part": "6C",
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
      "id": "6C/8",
      "part": "6C",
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
      "id": "14D/6",
      "part": "14D",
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
      "id": "14D/12",
      "part": "14D",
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
      "id": "14D/8",
      "part": "14D",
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
      "id": "10D/8",
      "part": "10D",
      "kind": "nand",
      "inputs": [
        10,
        9,
        13,
        12
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10D/6",
      "part": "10D",
      "kind": "nand",
      "inputs": [
        4,
        5,
        2,
        1
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "2B/6",
      "part": "2B",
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
      "id": "2B/8",
      "part": "2B",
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
      "id": "16D/6",
      "part": "16D",
      "kind": "nor",
      "inputs": [
        1,
        2,
        4,
        5,
        3
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12D/8",
      "part": "12D",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12D/6",
      "part": "12D",
      "kind": "or",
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
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "12D/3",
      "part": "12D",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "4B/12",
      "part": "4B",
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
      "id": "4B/6",
      "part": "4B",
      "kind": "and",
      "inputs": [
        5,
        3,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4B/8",
      "part": "4B",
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
      "id": "6B/6",
      "part": "6B",
      "kind": "and",
      "inputs": [
        5,
        3,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "6B/12",
      "part": "6B",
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
      "id": "6B/8",
      "part": "6B",
      "kind": "and",
      "inputs": [
        10,
        11,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12B/6",
      "part": "12B",
      "kind": "and",
      "inputs": [
        5,
        3,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12B/12",
      "part": "12B",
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
      "id": "12B/8",
      "part": "12B",
      "kind": "and",
      "inputs": [
        10,
        9,
        11
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6A/8",
      "part": "6A",
      "kind": "and-or-invert",
      "inputs": [
        11,
        1,
        12,
        13,
        2,
        3,
        4,
        6,
        5,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4C/8",
      "part": "4C",
      "kind": "and-or-invert",
      "inputs": [
        11,
        13,
        12,
        1,
        3,
        2,
        5,
        4,
        6,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "16C/8",
      "part": "16C",
      "kind": "and-or-invert",
      "inputs": [
        5,
        6,
        4,
        3,
        2,
        12,
        1,
        13,
        11,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8B/8",
      "part": "8B",
      "kind": "and-or-invert",
      "inputs": [
        12,
        1,
        11,
        13,
        9,
        10,
        6,
        5,
        4,
        2,
        3
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14B/6",
      "part": "14B",
      "kind": "and-or-invert",
      "inputs": [
        4,
        5,
        3,
        2
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "14B/8",
      "part": "14B",
      "kind": "and-or-invert",
      "inputs": [
        10,
        9,
        1,
        13
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "18A/8",
      "part": "18A",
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
      "id": "18A/6",
      "part": "18A",
      "kind": "and-or-invert",
      "inputs": [
        3,
        2,
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-12A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-12A-2.1",
          "confidence": "read"
        },
        {
          "at": "R-12A-3.1",
          "confidence": "read"
        },
        {
          "at": "R-10B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-14B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-4D-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-12A-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-12A-1.2",
          "confidence": "read"
        },
        {
          "at": "C-12A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "Q-12A-1_2",
      "active": "none",
      "pins": [
        {
          "at": "C-12A-1.2",
          "confidence": "read"
        },
        {
          "at": "D-12A-1.2",
          "confidence": "read"
        },
        {
          "at": "Q-12A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "D-12A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-12A-4.2",
          "confidence": "read"
        },
        {
          "at": "Q-12A-2.1",
          "confidence": "read"
        },
        {
          "at": "C-16B-1.2",
          "confidence": "read"
        },
        {
          "at": "C-2B-1.2",
          "confidence": "read"
        },
        {
          "at": "C-10B-1.2",
          "confidence": "read"
        },
        {
          "at": "C-12D-1.2",
          "confidence": "read"
        },
        {
          "at": "16D.5",
          "confidence": "read"
        },
        {
          "at": "16C.10",
          "confidence": "read"
        },
        {
          "at": "C-18D-1.2",
          "confidence": "read"
        },
        {
          "at": "C-16A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "Q-12A-1_3",
      "active": "none",
      "pins": [
        {
          "at": "Q-12A-1.3",
          "confidence": "read"
        },
        {
          "at": "R-12A-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "Q-12A-1_1",
      "active": "none",
      "pins": [
        {
          "at": "Q-12A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-12A-4.1",
          "confidence": "read"
        },
        {
          "at": "Q-12A-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "Q-12A-2_3",
      "active": "none",
      "pins": [
        {
          "at": "Q-12A-2.3",
          "confidence": "read"
        },
        {
          "at": "R-12A-3.2",
          "confidence": "read"
        },
        {
          "at": "12A.11",
          "confidence": "read"
        },
        {
          "at": "12A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_13",
      "active": "none",
      "pins": [
        {
          "at": "12A.13",
          "confidence": "read"
        },
        {
          "at": "14A.1",
          "confidence": "read"
        },
        {
          "at": "14A.2",
          "confidence": "read"
        },
        {
          "at": "14A.12",
          "confidence": "read"
        },
        {
          "at": "14A.13",
          "confidence": "read"
        },
        {
          "at": "12A.9",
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
          "at": "14A.3",
          "confidence": "read"
        },
        {
          "at": "14A.11",
          "confidence": "read"
        },
        {
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "16B.1",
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
          "at": "R-16B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_8",
      "active": "none",
      "pins": [
        {
          "at": "R-16B-1.2",
          "confidence": "read"
        },
        {
          "at": "C-16B-1.1",
          "confidence": "read"
        },
        {
          "at": "12A.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TCLR",
      "active": "low",
      "printed": "TCLR~",
      "pins": [
        {
          "at": "12A.10",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        },
        {
          "at": "8D.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WT",
      "active": "high",
      "pins": [
        {
          "at": "10B.9",
          "confidence": "read"
        },
        {
          "at": "6A.9",
          "confidence": "read"
        },
        {
          "at": "4C.3",
          "confidence": "read"
        },
        {
          "at": "8D.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WT",
      "active": "low",
      "printed": "WT~",
      "pins": [
        {
          "at": "8A.3",
          "confidence": "read"
        },
        {
          "at": "6A.3",
          "confidence": "read"
        },
        {
          "at": "6A.4",
          "confidence": "read"
        },
        {
          "at": "4C.1",
          "confidence": "read"
        },
        {
          "at": "8D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TC0",
      "active": "high",
      "pins": [
        {
          "at": "4A.12",
          "confidence": "read"
        },
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "4B.5",
          "confidence": "read"
        },
        {
          "at": "6B.5",
          "confidence": "read"
        },
        {
          "at": "18B.2",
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
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TC1",
      "active": "high",
      "pins": [
        {
          "at": "4A.4",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "6A.10",
          "confidence": "read"
        },
        {
          "at": "6B.3",
          "confidence": "read"
        },
        {
          "at": "6B.4",
          "confidence": "read"
        },
        {
          "at": "6B.2",
          "confidence": "read"
        },
        {
          "at": "6B.10",
          "confidence": "read"
        },
        {
          "at": "6B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TC1",
      "active": "low",
      "printed": "TC1~",
      "pins": [
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "8A.5",
          "confidence": "read"
        },
        {
          "at": "4B.2",
          "confidence": "read"
        },
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "4B.10",
          "confidence": "read"
        },
        {
          "at": "18B.1",
          "confidence": "read"
        },
        {
          "at": "10A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TC2",
      "active": "high",
      "pins": [
        {
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "4C.2",
          "confidence": "read"
        },
        {
          "at": "14B.3",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "4B.9",
          "confidence": "read"
        },
        {
          "at": "10A.4",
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
          "at": "4A.8",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "8A.4",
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
          "at": "14B.5",
          "confidence": "read"
        },
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "12A.5",
          "confidence": "read"
        },
        {
          "at": "16A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_8",
      "active": "none",
      "pins": [
        {
          "at": "10B.8",
          "confidence": "read"
        },
        {
          "at": "10B.12",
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
          "at": "10B.13",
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
          "at": "2A.4",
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
          "at": "2A.5",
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
          "at": "2A.12",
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
          "at": "4A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_2",
      "active": "none",
      "pins": [
        {
          "at": "2A.2",
          "confidence": "read"
        },
        {
          "at": "4A.1",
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
          "at": "4A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_7",
      "active": "none",
      "pins": [
        {
          "at": "2A.7",
          "confidence": "read"
        },
        {
          "at": "4A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_11",
      "active": "none",
      "pins": [
        {
          "at": "2A.11",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_10",
      "active": "none",
      "pins": [
        {
          "at": "2A.10",
          "confidence": "read"
        },
        {
          "at": "4A.11",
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
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "6A.12",
          "confidence": "read"
        },
        {
          "at": "6A.13",
          "confidence": "read"
        },
        {
          "at": "4C.13",
          "confidence": "read"
        },
        {
          "at": "4C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RET5",
      "active": "low",
      "printed": "RET5~",
      "pins": [
        {
          "at": "18B.6",
          "confidence": "read"
        },
        {
          "at": "6A.5",
          "confidence": "read"
        },
        {
          "at": "4C.5",
          "confidence": "read"
        },
        {
          "at": "4C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T3",
      "active": "high",
      "pins": [
        {
          "at": "6B.12",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "6A.11",
          "confidence": "read"
        },
        {
          "at": "4C.11",
          "confidence": "read"
        },
        {
          "at": "6D.1",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "T5",
      "active": "high",
      "pins": [
        {
          "at": "4B.8",
          "confidence": "read"
        },
        {
          "at": "6A.6",
          "confidence": "read"
        },
        {
          "at": "4C.4",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        },
        {
          "at": "14B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T4",
      "active": "high",
      "pins": [
        {
          "at": "6B.8",
          "confidence": "read"
        },
        {
          "at": "4C.9",
          "confidence": "read"
        },
        {
          "at": "4C.10",
          "confidence": "read"
        },
        {
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "18A.4",
          "confidence": "read"
        },
        {
          "at": "18A.5",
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
          "at": "2B.2",
          "confidence": "read"
        },
        {
          "at": "2B.4",
          "confidence": "read"
        },
        {
          "at": "2B.5",
          "confidence": "read"
        },
        {
          "at": "R-2B-1.1",
          "confidence": "read"
        },
        {
          "at": "C-2B-1.1",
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
          "at": "R-2B-1.2",
          "confidence": "read"
        },
        {
          "at": "2B.9",
          "confidence": "read"
        },
        {
          "at": "2B.10",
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
      "name": "2B_8",
      "active": "none",
      "pins": [
        {
          "at": "2B.8",
          "confidence": "read"
        },
        {
          "at": "6D.5",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6D_6",
      "active": "none",
      "pins": [
        {
          "at": "6D.6",
          "confidence": "read"
        },
        {
          "at": "R-6D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_2",
      "active": "none",
      "pins": [
        {
          "at": "R-6D-1.2",
          "confidence": "read"
        },
        {
          "at": "C-10B-1.1",
          "confidence": "read"
        },
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "R-10B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OSC",
      "active": "high",
      "pins": [
        {
          "at": "10B.3",
          "confidence": "read"
        },
        {
          "at": "2A.9",
          "confidence": "read"
        },
        {
          "at": "8D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T0",
      "active": "high",
      "pins": [
        {
          "at": "4B.12",
          "confidence": "read"
        },
        {
          "at": "4D.2",
          "confidence": "read"
        },
        {
          "at": "12D.12",
          "confidence": "read"
        },
        {
          "at": "12D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T1",
      "active": "high",
      "pins": [
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "10C.12",
          "confidence": "read"
        },
        {
          "at": "12D.9",
          "confidence": "read"
        },
        {
          "at": "12D.10",
          "confidence": "read"
        },
        {
          "at": "6C.4",
          "confidence": "read"
        },
        {
          "at": "6C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T2",
      "active": "high",
      "pins": [
        {
          "at": "6B.6",
          "confidence": "read"
        },
        {
          "at": "16C.3",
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
          "at": "18B.3",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "18B.9",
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
          "at": "10A.6",
          "confidence": "read"
        },
        {
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "18B.10",
          "confidence": "read"
        },
        {
          "at": "4D.10",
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
          "at": "10A.1",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T3B",
      "active": "high",
      "pins": [
        {
          "at": "10A.3",
          "confidence": "read"
        },
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "16C.12",
          "confidence": "read"
        },
        {
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "14D.10",
          "confidence": "read"
        },
        {
          "at": "14D.11",
          "confidence": "read"
        },
        {
          "at": "14D.13",
          "confidence": "read"
        },
        {
          "at": "14B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_8",
      "active": "none",
      "pins": [
        {
          "at": "12D.8",
          "confidence": "read"
        },
        {
          "at": "R-12D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_13",
      "active": "none",
      "pins": [
        {
          "at": "R-12D-1.2",
          "confidence": "read"
        },
        {
          "at": "C-12D-1.1",
          "confidence": "read"
        },
        {
          "at": "10C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RKL",
      "active": "high",
      "pins": [
        {
          "at": "10C.11",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SHKL",
      "active": "high",
      "pins": [
        {
          "at": "6D.2",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPKL",
      "active": "high",
      "pins": [
        {
          "at": "12A.1",
          "confidence": "read"
        },
        {
          "at": "P.57",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR24",
      "active": "low",
      "printed": "MIR24~",
      "pins": [
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "6C.3",
          "confidence": "read"
        },
        {
          "at": "8C.2",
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
          "at": "6C.9",
          "confidence": "read"
        },
        {
          "at": "8C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BMIR31",
      "active": "low",
      "printed": "BMIR31~",
      "pins": [
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "6C.5",
          "confidence": "read"
        },
        {
          "at": "6C.10",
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
          "at": "6C.6",
          "confidence": "read"
        },
        {
          "at": "P.69",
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
          "at": "6C.8",
          "confidence": "read"
        },
        {
          "at": "P.71",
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
          "at": "8C.1",
          "confidence": "read"
        },
        {
          "at": "8C.4",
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
          "at": "10C.2",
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
          "at": "10C.5",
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
          "at": "8C.12",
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
          "at": "8C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ACKL",
      "active": "high",
      "pins": [
        {
          "at": "8C.11",
          "confidence": "read"
        },
        {
          "at": "P.31",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BCKL",
      "active": "high",
      "pins": [
        {
          "at": "8C.8",
          "confidence": "read"
        },
        {
          "at": "P.29",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "R-14B-1.2",
          "confidence": "read"
        },
        {
          "at": "4D.3",
          "confidence": "read"
        },
        {
          "at": "4D.11",
          "confidence": "read"
        },
        {
          "at": "8D.14",
          "confidence": "read"
        },
        {
          "at": "8D.10",
          "confidence": "read"
        },
        {
          "at": "16D.3",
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
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "4D.1",
          "confidence": "read"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4D_15",
      "active": "none",
      "pins": [
        {
          "at": "4D.15",
          "confidence": "read"
        },
        {
          "at": "R-4D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4D_4",
      "active": "none",
      "pins": [
        {
          "at": "4D.4",
          "confidence": "read"
        },
        {
          "at": "14B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRDRY",
      "active": "high",
      "pins": [
        {
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        },
        {
          "at": "8B.2",
          "confidence": "inferred"
        },
        {
          "at": "14B.2",
          "confidence": "inferred"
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
          "at": "16C.5",
          "confidence": "read"
        },
        {
          "at": "16C.4",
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
          "at": "16C.6",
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
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "16D.1",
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
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "16D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BINT",
      "active": "high",
      "pins": [
        {
          "at": "10D.6",
          "confidence": "read"
        },
        {
          "at": "18C.3",
          "confidence": "read"
        },
        {
          "at": "16D.4",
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
          "at": "18C.4",
          "confidence": "read"
        },
        {
          "at": "16C.11",
          "confidence": "read"
        },
        {
          "at": "10D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_6",
      "active": "none",
      "pins": [
        {
          "at": "16D.6",
          "confidence": "read"
        },
        {
          "at": "16C.2",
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
          "at": "16C.1",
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
          "at": "18C.9",
          "confidence": "read"
        },
        {
          "at": "8D.11",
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
          "at": "8D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRAIO",
      "active": "low",
      "printed": "TRAIO~",
      "pins": [
        {
          "at": "12D.6",
          "confidence": "read"
        },
        {
          "at": "8B.12",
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
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "8B.1",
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
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "8B.11",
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
          "at": "12B.5",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "8A.10",
          "confidence": "read"
        },
        {
          "at": "8A.11",
          "confidence": "read"
        },
        {
          "at": "18A.2",
          "confidence": "read"
        },
        {
          "at": "12B.10",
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
          "at": "8B.10",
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
          "at": "P.44",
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
          "at": "8B.6",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDRY",
      "active": "high",
      "pins": [
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "8B.4",
          "confidence": "read"
        },
        {
          "at": "8B.3",
          "confidence": "read"
        },
        {
          "at": "16B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4D_6",
      "active": "none",
      "pins": [
        {
          "at": "4D.6",
          "confidence": "read"
        },
        {
          "at": "C-4D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4D_7",
      "active": "none",
      "pins": [
        {
          "at": "4D.7",
          "confidence": "read"
        },
        {
          "at": "C-4D-1.2",
          "confidence": "read"
        },
        {
          "at": "R-4D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4D_12",
      "active": "none",
      "pins": [
        {
          "at": "4D.12",
          "confidence": "read"
        },
        {
          "at": "10C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR31",
      "active": "high",
      "pins": [
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "16A.13",
          "confidence": "read"
        },
        {
          "at": "10C.9",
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
          "at": "18A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TCB",
      "active": "high",
      "pins": [
        {
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "18A.10",
          "confidence": "read"
        },
        {
          "at": "18A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRUE",
      "active": "high",
      "pins": [
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "18A.13",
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
          "at": "P.67",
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
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "18B.4",
          "confidence": "read"
        },
        {
          "at": "4D.9",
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
          "at": "12A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPCKL",
      "active": "high",
      "pins": [
        {
          "at": "16A.6",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "16B.5",
          "confidence": "read"
        },
        {
          "at": "18D.4",
          "confidence": "inferred"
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
          "at": "R-16B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_5",
      "active": "none",
      "pins": [
        {
          "at": "R-16B-2.2",
          "confidence": "read"
        },
        {
          "at": "C-18D-1.1",
          "confidence": "read"
        },
        {
          "at": "18D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_6",
      "active": "none",
      "pins": [
        {
          "at": "18D.6",
          "confidence": "read"
        },
        {
          "at": "8D.4",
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
          "at": "18C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_2",
      "active": "none",
      "pins": [
        {
          "at": "18C.2",
          "confidence": "read"
        },
        {
          "at": "18B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROM31",
      "active": "high",
      "pins": [
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "18B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "NJUMP",
      "active": "low",
      "printed": "NJUMP~",
      "pins": [
        {
          "at": "18B.11",
          "confidence": "read"
        },
        {
          "at": "18B.5",
          "confidence": "read"
        },
        {
          "at": "10D.13",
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
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "10D.9",
          "confidence": "read"
        },
        {
          "at": "14D.5",
          "confidence": "read"
        },
        {
          "at": "12B.13",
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
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "10D.12",
          "confidence": "read"
        },
        {
          "at": "14D.4",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10D_8",
      "active": "none",
      "pins": [
        {
          "at": "10D.8",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        },
        {
          "at": "12B.3",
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
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "12D.4",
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
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "12D.5",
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
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "10D.4",
          "confidence": "read"
        },
        {
          "at": "10D.5",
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
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "10D.2",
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
          "at": "10D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_11",
      "active": "none",
      "pins": [
        {
          "at": "12D.11",
          "confidence": "read"
        },
        {
          "at": "R-18A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_3",
      "active": "none",
      "pins": [
        {
          "at": "R-18A-1.2",
          "confidence": "read"
        },
        {
          "at": "18A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROMRQ",
      "active": "high",
      "pins": [
        {
          "at": "18A.6",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "16A.4",
          "confidence": "read"
        },
        {
          "at": "16B.13",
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
          "at": "R-16B-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16A_5",
      "active": "none",
      "pins": [
        {
          "at": "R-16B-3.2",
          "confidence": "read"
        },
        {
          "at": "C-16A-1.1",
          "confidence": "read"
        },
        {
          "at": "16A.5",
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
          "at": "16A.12",
          "confidence": "read"
        },
        {
          "at": "16B.9",
          "confidence": "read"
        },
        {
          "at": "16C.13",
          "confidence": "read"
        },
        {
          "at": "10C.1",
          "confidence": "read"
        },
        {
          "at": "10C.4",
          "confidence": "read"
        },
        {
          "at": "16A.3",
          "confidence": "read"
        },
        {
          "at": "12B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ACTLOOP",
      "active": "high",
      "pins": [
        {
          "at": "16B.8",
          "confidence": "read"
        },
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "14D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SHCKL",
      "active": "high",
      "pins": [
        {
          "at": "14D.8",
          "confidence": "read"
        },
        {
          "at": "P.65",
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
          "at": "16A.1",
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
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "12D.1",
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
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "12D.2",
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
          "at": "14D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14D_6",
      "active": "none",
      "pins": [
        {
          "at": "14D.6",
          "confidence": "read"
        },
        {
          "at": "14D.2",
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
          "at": "14D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CIKL",
      "active": "high",
      "pins": [
        {
          "at": "14D.12",
          "confidence": "read"
        },
        {
          "at": "P.28",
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
          "at": "12B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_8",
      "active": "none",
      "pins": [
        {
          "at": "12B.8",
          "confidence": "read"
        },
        {
          "at": "14B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRKL",
      "active": "high",
      "pins": [
        {
          "at": "14B.8",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1025",
    "partNumber": "322024",
    "title": "Time Counter",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Time counter",
    "printVersion": "V",
    "ecoVersion": "1",
    "printVersions": [
      {
        "print": "III",
        "eco": "12"
      },
      {
        "print": "IV",
        "eco": "_"
      },
      {
        "print": "V",
        "eco": "1"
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1025-time-counter-files/sources/2A25-p32.png",
      "title": "2A25 TIME COUNTER (book page 32)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 32,
        "dpi": 300
      }
    }
  ],
  "photos": [
    {
      "file": "1025-time-counter-files/photos/322024-component-side-III.jpg",
      "side": "component",
      "version": "III",
      "caption": "Component side, PCB version III",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read",
        "quote": "picture nd-322024-1.jpg on the board's page"
      },
      "chips": [
        {
          "x": 109,
          "y": 1561,
          "width": 958,
          "height": 966,
          "code": "4?",
          "state": "rejected",
          "comment": "one huge box over resistors, transistors and several chips - Claude, 2026-12-23"
        },
        {
          "x": 1068,
          "y": 194,
          "width": 135,
          "height": 118,
          "code": "8?",
          "state": "rejected",
          "comment": "bare board and a wire link near the edge connector - Claude, 2026-12-23"
        },
        {
          "x": 1100,
          "y": 550,
          "width": 100,
          "height": 330,
          "code": "8?",
          "print": "SN74S10N 7407",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1620,
          "y": 2060,
          "width": 100,
          "height": 320,
          "code": "12?",
          "print": "SN7432N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1589,
          "y": 2325,
          "width": 264,
          "height": 115,
          "code": "12?",
          "state": "rejected",
          "comment": "half-chip box, the same chip as box 4 - Claude, 2026-12-23"
        },
        {
          "x": 1870,
          "y": 550,
          "width": 110,
          "height": 330,
          "code": "14?",
          "print": "SN7438N 7502",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1880,
          "y": 2060,
          "width": 100,
          "height": 320,
          "code": "14?",
          "print": "SN7410N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2130,
          "y": 550,
          "width": 105,
          "height": 330,
          "code": "16?",
          "print": "SN74S10N 7407",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2130,
          "y": 1065,
          "width": 105,
          "height": 325,
          "code": "16?",
          "print": "SN7404N 7348",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2140,
          "y": 1625,
          "width": 100,
          "height": 325,
          "code": "16?",
          "print": "SN74S64N 7327",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2140,
          "y": 2060,
          "width": 100,
          "height": 330,
          "code": "16?",
          "print": "SN7422N 7307",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2400,
          "y": 550,
          "width": 100,
          "height": 330,
          "code": "19?",
          "print": "SN74H51N 7423",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2400,
          "y": 1065,
          "width": 100,
          "height": 325,
          "code": "19?",
          "print": "SN74S00N 7414",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2400,
          "y": 1625,
          "width": 105,
          "height": 325,
          "code": "19?",
          "print": "SN74S64N 7339",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box covered two chips; kept the upper one - Claude, 2026-12-23"
        },
        {
          "x": 1355,
          "y": 552,
          "width": 101,
          "height": 321,
          "code": "10?",
          "print": "SN74S00N 7414",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1615,
          "y": 550,
          "width": 100,
          "height": 330,
          "code": "12?",
          "print": "SN7402N 7423",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 837,
          "y": 1062,
          "width": 98,
          "height": 321,
          "code": "6?",
          "print": "SN74S11N 7406",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1102,
          "y": 1964,
          "width": 101,
          "height": 363,
          "code": "8?",
          "print": "SN74132N",
          "printBy": "AI reader (Claude), unsure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 132,
          "y": 2221,
          "width": 155,
          "height": 264,
          "code": "1?",
          "state": "rejected",
          "comment": "capacitors and a resistor pack - Claude, 2026-12-23"
        },
        {
          "x": 300,
          "y": 550,
          "width": 110,
          "height": 370,
          "print": "SN74S175N 7413",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 565,
          "y": 550,
          "width": 105,
          "height": 330,
          "print": "SN74S04N 7339",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 835,
          "y": 550,
          "width": 105,
          "height": 330,
          "print": "SN74S64N 7327",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 300,
          "y": 1065,
          "width": 110,
          "height": 325,
          "print": "SN7473N 7436",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 570,
          "y": 1065,
          "width": 110,
          "height": 325,
          "print": "SN74S11N 7406",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1100,
          "y": 1065,
          "width": 100,
          "height": 325,
          "print": "SN74S64N 7414",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1360,
          "y": 1065,
          "width": 100,
          "height": 325,
          "print": "SN74S00N 7414",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1620,
          "y": 1065,
          "width": 100,
          "height": 325,
          "print": "SN74S11N 7406",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1875,
          "y": 1065,
          "width": 110,
          "height": 325,
          "print": "SN74H51N 7423",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 575,
          "y": 1630,
          "width": 105,
          "height": 320,
          "print": "SN74S64N 7327",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 835,
          "y": 1635,
          "width": 105,
          "height": 315,
          "print": "SN7410N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1100,
          "y": 1630,
          "width": 100,
          "height": 320,
          "print": "SN7400N",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1360,
          "y": 1630,
          "width": 100,
          "height": 320,
          "print": "SN7400N 7423",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 570,
          "y": 2045,
          "width": 115,
          "height": 330,
          "print": "SN74123N 7421",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 840,
          "y": 2060,
          "width": 100,
          "height": 320,
          "print": "SN7404N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1360,
          "y": 2055,
          "width": 105,
          "height": 325,
          "print": "SN7420N 7416",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2400,
          "y": 2060,
          "width": 100,
          "height": 330,
          "print": "SN7400N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1025-time-counter-files/photos/322024-solder-side-III.jpg",
      "side": "solder",
      "version": "III",
      "caption": "Solder side, PCB version III",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read",
        "quote": "picture nd-322024-2.jpg on the board's page"
      }
    },
    {
      "file": "1025-time-counter-files/photos/322024-component-side-IV.jpg",
      "side": "component",
      "version": "IV",
      "caption": "Component side, PCB version IV",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read",
        "quote": "picture nd-322024-3.jpg on the board's page"
      },
      "chips": [
        {
          "x": 2080,
          "y": 1070,
          "width": 105,
          "height": 325,
          "code": "16?",
          "print": "S7511 N7404A",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2335,
          "y": 555,
          "width": 105,
          "height": 330,
          "code": "18?",
          "print": "SN74H51N 7433",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 547,
          "y": 544,
          "width": 106,
          "height": 298,
          "code": "4?",
          "print": "SN74S04N 7419",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 300,
          "y": 545,
          "width": 100,
          "height": 370,
          "code": "2?",
          "print": "SN74S175N 7439",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 300,
          "y": 1065,
          "width": 100,
          "height": 330,
          "code": "2?",
          "print": "S7448 N7413A",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 810,
          "y": 550,
          "width": 105,
          "height": 330,
          "code": "6?",
          "print": "SN74S64N 7414",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 818,
          "y": 887,
          "width": 131,
          "height": 120,
          "code": "6?",
          "state": "rejected",
          "comment": "bare board and a capacitor below a chip - Claude, 2026-12-23"
        },
        {
          "x": 1065,
          "y": 550,
          "width": 101,
          "height": 331,
          "code": "8?",
          "print": "SN74S10N 7407",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1320,
          "y": 555,
          "width": 105,
          "height": 330,
          "code": "10?",
          "print": "SN74S00N M7515",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1574,
          "y": 555,
          "width": 106,
          "height": 328,
          "code": "12?",
          "print": "SN7402N 7432",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1830,
          "y": 555,
          "width": 100,
          "height": 330,
          "code": "14?",
          "print": "SN7438N 7505",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 810,
          "y": 1065,
          "width": 105,
          "height": 330,
          "code": "6?",
          "print": "SN74S11N 7449",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 555,
          "y": 1065,
          "width": 105,
          "height": 330,
          "code": "4?",
          "print": "SN74S11N 7449",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1319,
          "y": 1067,
          "width": 101,
          "height": 323,
          "code": "10?",
          "print": "SN74S00N M7515",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1577,
          "y": 1067,
          "width": 98,
          "height": 323,
          "code": "12?",
          "print": "SN74S11N 7449",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1830,
          "y": 1070,
          "width": 105,
          "height": 325,
          "code": "14?",
          "print": "SN74H51N 7433",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2080,
          "y": 1635,
          "width": 105,
          "height": 325,
          "code": "17?",
          "print": "SN74S64N 7414",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box covered two chips; kept the left one - Claude, 2026-12-23"
        },
        {
          "x": 2080,
          "y": 2065,
          "width": 105,
          "height": 335,
          "code": "18?",
          "print": "SN7426N 7414",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "box covered two chips; kept the left one - Claude, 2026-12-23"
        },
        {
          "x": 555,
          "y": 1635,
          "width": 110,
          "height": 325,
          "code": "4?",
          "print": "SN74S64N 7414",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 555,
          "y": 2050,
          "width": 110,
          "height": 340,
          "code": "4?",
          "print": "SN74123N F 7523",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 810,
          "y": 1635,
          "width": 105,
          "height": 325,
          "code": "6?",
          "print": "S7409 N7410A",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1065,
          "y": 1635,
          "width": 105,
          "height": 320,
          "code": "8?",
          "print": "S7438 N7400A",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 810,
          "y": 2065,
          "width": 105,
          "height": 335,
          "code": "7?",
          "print": "S7511 N7404A",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1070,
          "y": 2025,
          "width": 105,
          "height": 370,
          "code": "8?",
          "print": "SN74S112N 7445",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1320,
          "y": 1635,
          "width": 105,
          "height": 320,
          "code": "10?",
          "print": "S7438 N7400A",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1325,
          "y": 2065,
          "width": 105,
          "height": 330,
          "code": "10?",
          "print": "S7416 N7420A",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1825,
          "y": 2065,
          "width": 105,
          "height": 330,
          "code": "14?",
          "print": "S7410 N7410A",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1570,
          "y": 2065,
          "width": 105,
          "height": 330,
          "code": "12?",
          "print": "S7517 N7432A",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2080,
          "y": 555,
          "width": 105,
          "height": 330,
          "print": "SN74S10N 7407",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1065,
          "y": 1065,
          "width": 105,
          "height": 330,
          "print": "SN74S64N 7414",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2335,
          "y": 1070,
          "width": 105,
          "height": 325,
          "print": "SN74S00N M7515",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2335,
          "y": 1640,
          "width": 105,
          "height": 320,
          "print": "SN74S04N 7419",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2335,
          "y": 2065,
          "width": 105,
          "height": 330,
          "print": "S7438 N7400A",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1025-time-counter-files/photos/322024-solder-side-IV.jpg",
      "side": "solder",
      "version": "IV",
      "caption": "Solder side, PCB version IV",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read",
        "quote": "picture nd-322024-4.jpg on the board's page"
      }
    },
    {
      "file": "1025-time-counter-files/photos/322024-component-side-V.jpg",
      "side": "component",
      "version": "V",
      "caption": "Component side, PCB version V",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read",
        "quote": "picture nd-322024-5.jpg on the board's page"
      },
      "chips": [
        {
          "x": 552,
          "y": 209,
          "width": 521,
          "height": 103,
          "code": "5?",
          "state": "rejected",
          "comment": "edge connector fingers - Claude, 2026-12-23"
        },
        {
          "x": 1073,
          "y": 209,
          "width": 256,
          "height": 103,
          "code": "8?",
          "state": "rejected",
          "comment": "edge connector fingers - Claude, 2026-12-23"
        },
        {
          "x": 1717,
          "y": 198,
          "width": 145,
          "height": 136,
          "code": "13?",
          "state": "rejected",
          "comment": "edge connector fingers - Claude, 2026-12-23"
        },
        {
          "x": 1862,
          "y": 198,
          "width": 172,
          "height": 136,
          "code": "14?",
          "state": "rejected",
          "comment": "edge connector fingers - Claude, 2026-12-23"
        },
        {
          "x": 2125,
          "y": 555,
          "width": 110,
          "height": 330,
          "code": "16?",
          "print": "SN74S10N 7447",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2125,
          "y": 1070,
          "width": 110,
          "height": 320,
          "code": "16?",
          "print": "SN7404N 7207",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2385,
          "y": 555,
          "width": 110,
          "height": 330,
          "code": "18?",
          "print": "SN74H51N 7433",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2385,
          "y": 1070,
          "width": 110,
          "height": 330,
          "code": "18?",
          "print": "SN74S00N 7414",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 305,
          "y": 550,
          "width": 110,
          "height": 360,
          "code": "3?",
          "print": "SN74S175N 7403",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box covered two chips; kept the left one - Claude, 2026-12-23"
        },
        {
          "x": 305,
          "y": 1070,
          "width": 120,
          "height": 330,
          "code": "2?",
          "print": "7436 SN7413N",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 580,
          "y": 1070,
          "width": 110,
          "height": 330,
          "code": "4?",
          "print": "74S11/9S11PC F 7504",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 833,
          "y": 1068,
          "width": 108,
          "height": 331,
          "code": "6?",
          "print": "74S11/9S11PC F 7504",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 262,
          "y": 1932,
          "width": 164,
          "height": 158,
          "code": "2?",
          "state": "rejected",
          "comment": "transistors, not a chip - Claude, 2026-12-23"
        },
        {
          "x": 426,
          "y": 2242,
          "width": 147,
          "height": 231,
          "code": "3?",
          "state": "rejected",
          "comment": "resistor pack and capacitor - Claude, 2026-12-23"
        },
        {
          "x": 580,
          "y": 1600,
          "width": 115,
          "height": 320,
          "code": "4?",
          "print": "74S64/9S64 PCF7528",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 580,
          "y": 2010,
          "width": 110,
          "height": 340,
          "code": "4?",
          "print": "9N123/74123 PCF7526",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 574,
          "y": 2345,
          "width": 153,
          "height": 94,
          "code": "4?",
          "state": "rejected",
          "comment": "bare board below a chip - Claude, 2026-12-23"
        },
        {
          "x": 1100,
          "y": 555,
          "width": 100,
          "height": 330,
          "code": "8?",
          "print": "SN74S10N 7447",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1360,
          "y": 555,
          "width": 105,
          "height": 330,
          "code": "10?",
          "print": "SN74S00N 7414",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1611,
          "y": 552,
          "width": 108,
          "height": 334,
          "code": "12?",
          "print": "7432 SN7402N",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1870,
          "y": 555,
          "width": 110,
          "height": 330,
          "code": "14?",
          "print": "9N38/7438 PCF7508",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1865,
          "y": 1070,
          "width": 115,
          "height": 330,
          "code": "14?",
          "print": "SN74H51N 7433",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1358,
          "y": 1068,
          "width": 111,
          "height": 329,
          "code": "10?",
          "print": "SN74S00N 7414",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1617,
          "y": 1068,
          "width": 103,
          "height": 323,
          "code": "12?",
          "print": "SN74S11N",
          "printBy": "AI reader (Claude), unsure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1098,
          "y": 1070,
          "width": 105,
          "height": 329,
          "code": "8?",
          "print": "74S64/9S64 PCF7528",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 153,
          "y": 1611,
          "width": 262,
          "height": 119,
          "code": "1?",
          "state": "rejected",
          "comment": "resistors and a capacitor - Claude, 2026-12-23"
        },
        {
          "x": 1870,
          "y": 2020,
          "width": 110,
          "height": 330,
          "code": "15?",
          "print": "SN7410N",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "print faint - Claude, 2026-12-23"
        },
        {
          "x": 2125,
          "y": 1595,
          "width": 110,
          "height": 315,
          "code": "17?",
          "print": "74S64/9S64",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "box covered two chips; kept the left one - Claude, 2026-12-23"
        },
        {
          "x": 2130,
          "y": 2020,
          "width": 110,
          "height": 330,
          "code": "17?",
          "print": "9N25/7425 PCF7436",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box covered two chips; kept the left one - Claude, 2026-12-23"
        },
        {
          "x": 2378,
          "y": 2348,
          "width": 122,
          "height": 164,
          "code": "18?",
          "state": "rejected",
          "comment": "bare board below a chip - Claude, 2026-12-23"
        },
        {
          "x": 840,
          "y": 1595,
          "width": 110,
          "height": 320,
          "code": "6?",
          "print": "SN7410N",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1104,
          "y": 1581,
          "width": 105,
          "height": 334,
          "code": "8?",
          "print": "SN7400N F7506",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 840,
          "y": 2025,
          "width": 110,
          "height": 330,
          "code": "7?",
          "print": "SN7404N 7207",
          "printBy": "AI reader (Claude), sure",
          "state": "fixed",
          "comment": "box covered two chips; kept the left one - Claude, 2026-12-23"
        },
        {
          "x": 1352,
          "y": 1581,
          "width": 114,
          "height": 329,
          "code": "10?",
          "print": "SN7400N F7506",
          "printBy": "AI reader (Claude), sure",
          "state": "accepted",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1365,
          "y": 2020,
          "width": 110,
          "height": 330,
          "code": "11?",
          "print": "SN74S00N",
          "printBy": "AI reader (Claude), unsure",
          "state": "fixed",
          "comment": "print faint - Claude, 2026-12-23"
        },
        {
          "x": 145,
          "y": 2270,
          "width": 153,
          "height": 175,
          "code": "1?",
          "state": "rejected",
          "comment": "capacitor and resistor - Claude, 2026-12-23"
        },
        {
          "x": 570,
          "y": 550,
          "width": 115,
          "height": 335,
          "print": "SN74S00N 7414",
          "printBy": "AI reader (Claude), unsure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 825,
          "y": 550,
          "width": 115,
          "height": 330,
          "print": "74S64/9S64 PCF7528",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1100,
          "y": 1985,
          "width": 110,
          "height": 360,
          "print": "SN74S112N 7445",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 1620,
          "y": 2020,
          "width": 110,
          "height": 330,
          "print": "SN7432N F7506",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2385,
          "y": 1590,
          "width": 110,
          "height": 320,
          "print": "7502 SN74S04N",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        },
        {
          "x": 2390,
          "y": 2020,
          "width": 110,
          "height": 330,
          "print": "SN7400N F7506",
          "printBy": "AI reader (Claude), sure",
          "state": "added",
          "comment": "Claude, 2026-12-23"
        }
      ]
    },
    {
      "file": "1025-time-counter-files/photos/322024-solder-side-V.jpg",
      "side": "solder",
      "version": "V",
      "caption": "Solder side, PCB version V",
      "source": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
        "confidence": "read",
        "quote": "picture nd-322024-6.jpg on the board's page"
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "TIME COUNTER",
      "source": 1,
      "sheetNumber": "2A25"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 769,
      "y": 627,
      "width": 94,
      "height": 367,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.637
    },
    {
      "source": 1,
      "x": 2048,
      "y": 881,
      "width": 63,
      "height": 335,
      "kind": "gate",
      "ref": "8B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.805
    },
    {
      "source": 1,
      "x": 405,
      "y": 1108,
      "width": 64,
      "height": 332,
      "kind": "gate",
      "ref": "4C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.918
    },
    {
      "source": 1,
      "x": 407,
      "y": 717,
      "width": 65,
      "height": 337,
      "kind": "gate",
      "ref": "6A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.94
    },
    {
      "source": 1,
      "x": 2400,
      "y": 556,
      "width": 66,
      "height": 336,
      "kind": "gate",
      "ref": "16C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.397
    },
    {
      "source": 1,
      "x": 770,
      "y": 1044,
      "width": 32,
      "height": 124,
      "kind": "gate",
      "ref": "2B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.318
    },
    {
      "source": 1,
      "x": 918,
      "y": 1045,
      "width": 35,
      "height": 127,
      "kind": "gate",
      "ref": "2B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.453
    },
    {
      "source": 1,
      "x": 1850,
      "y": 1997,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "ref": "12D",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.343
    },
    {
      "source": 1,
      "x": 409,
      "y": 2035,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "ref": "12D",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.449
    },
    {
      "source": 1,
      "x": 941,
      "y": 2015,
      "width": 66,
      "height": 68,
      "kind": "gate",
      "ref": "12D",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.303
    },
    {
      "source": 1,
      "x": 1447,
      "y": 279,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "ref": "12D",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.364
    },
    {
      "source": 1,
      "x": 2177,
      "y": 2046,
      "width": 33,
      "height": 93,
      "kind": "gate",
      "ref": "14D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.753
    },
    {
      "source": 1,
      "x": 2029,
      "y": 2045,
      "width": 35,
      "height": 98,
      "kind": "gate",
      "ref": "14D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.307
    },
    {
      "source": 1,
      "x": 1076,
      "y": 2304,
      "width": 33,
      "height": 97,
      "kind": "gate",
      "ref": "14D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.302
    },
    {
      "source": 1,
      "x": 2133,
      "y": 629,
      "width": 33,
      "height": 131,
      "kind": "gate",
      "ref": "16D",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.605
    },
    {
      "source": 1,
      "x": 977,
      "y": 329,
      "width": 50,
      "height": 66,
      "kind": "gate",
      "ref": "14A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.494
    },
    {
      "source": 1,
      "x": 977,
      "y": 198,
      "width": 50,
      "height": 64,
      "kind": "gate",
      "ref": "14A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.774
    },
    {
      "source": 1,
      "x": 1447,
      "y": 1621,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "10A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.858
    },
    {
      "source": 1,
      "x": 1097,
      "y": 1309,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "10A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.703
    },
    {
      "source": 1,
      "x": 2015,
      "y": 1449,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "8C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.746
    },
    {
      "source": 1,
      "x": 2014,
      "y": 1599,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "8C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.752
    },
    {
      "source": 1,
      "x": 2340,
      "y": 1449,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "8C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.803
    },
    {
      "source": 1,
      "x": 2341,
      "y": 1599,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "8C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.751
    },
    {
      "source": 1,
      "x": 3094,
      "y": 494,
      "width": 36,
      "height": 96,
      "kind": "gate",
      "ref": "6C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.563
    },
    {
      "source": 1,
      "x": 3094,
      "y": 675,
      "width": 35,
      "height": 97,
      "kind": "gate",
      "ref": "6C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.466
    },
    {
      "source": 1,
      "x": 2194,
      "y": 1463,
      "width": 32,
      "height": 69,
      "kind": "gate",
      "ref": "10C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.832
    },
    {
      "source": 1,
      "x": 3236,
      "y": 851,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "ref": "10C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.536
    },
    {
      "source": 1,
      "x": 2193,
      "y": 1585,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "10C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.773
    },
    {
      "source": 1,
      "x": 1654,
      "y": 187,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "10C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.797
    },
    {
      "source": 1,
      "x": 557,
      "y": 1564,
      "width": 34,
      "height": 70,
      "kind": "gate",
      "ref": "18B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.611
    },
    {
      "source": 1,
      "x": 710,
      "y": 1475,
      "width": 34,
      "height": 68,
      "kind": "gate",
      "ref": "18B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.531
    },
    {
      "source": 1,
      "x": 1447,
      "y": 1501,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "18B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.847
    },
    {
      "source": 1,
      "x": 2251,
      "y": 540,
      "width": 34,
      "height": 68,
      "kind": "gate",
      "ref": "18B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.762
    },
    {
      "source": 1,
      "x": 3095,
      "y": 372,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "12A",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.855
    },
    {
      "source": 1,
      "x": 3030,
      "y": 1149,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "12A",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.833
    },
    {
      "source": 1,
      "x": 862,
      "y": 298,
      "width": 34,
      "height": 76,
      "kind": "gate",
      "ref": "12A",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.706
    },
    {
      "source": 1,
      "x": 981,
      "y": 472,
      "width": 37,
      "height": 65,
      "kind": "gate",
      "ref": "12A",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.667
    },
    {
      "source": 1,
      "x": 799,
      "y": 1775,
      "width": 34,
      "height": 127,
      "kind": "gate",
      "ref": "10D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.734
    },
    {
      "source": 1,
      "x": 405,
      "y": 2184,
      "width": 37,
      "height": 128,
      "kind": "gate",
      "ref": "10D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.539
    },
    {
      "source": 1,
      "x": 2222,
      "y": 1841,
      "width": 34,
      "height": 94,
      "kind": "gate",
      "ref": "16A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.712
    },
    {
      "source": 1,
      "x": 1478,
      "y": 2042,
      "width": 34,
      "height": 96,
      "kind": "gate",
      "ref": "16A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.533
    },
    {
      "source": 1,
      "x": 1017,
      "y": 746,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "4A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.506
    },
    {
      "source": 1,
      "x": 1008,
      "y": 657,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "ref": "4A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.722
    },
    {
      "source": 1,
      "x": 949,
      "y": 801,
      "width": 31,
      "height": 72,
      "kind": "gate",
      "ref": "4A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.637
    },
    {
      "source": 1,
      "x": 947,
      "y": 599,
      "width": 32,
      "height": 65,
      "kind": "gate",
      "ref": "4A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.706
    },
    {
      "source": 1,
      "x": 947,
      "y": 884,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "4A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.687
    },
    {
      "source": 1,
      "x": 966,
      "y": 706,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "4A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.533
    },
    {
      "source": 1,
      "x": 1331,
      "y": 2211,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "16B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.524
    },
    {
      "source": 1,
      "x": 2369,
      "y": 1927,
      "width": 37,
      "height": 71,
      "kind": "gate",
      "ref": "16B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.726
    },
    {
      "source": 1,
      "x": 2087,
      "y": 1965,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "ref": "16B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.7
    },
    {
      "source": 1,
      "x": 832,
      "y": 483,
      "width": 36,
      "height": 71,
      "kind": "gate",
      "ref": "16B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.655
    },
    {
      "source": 1,
      "x": 2552,
      "y": 1330,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "16B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.635
    },
    {
      "source": 1,
      "x": 496,
      "y": 2230,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "18C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.648
    },
    {
      "source": 1,
      "x": 2581,
      "y": 681,
      "width": 36,
      "height": 77,
      "kind": "gate",
      "ref": "18C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.665
    },
    {
      "source": 1,
      "x": 406,
      "y": 1551,
      "width": 32,
      "height": 65,
      "kind": "gate",
      "ref": "18C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.772
    },
    {
      "source": 1,
      "x": 1007,
      "y": 1292,
      "width": 35,
      "height": 97,
      "kind": "gate",
      "ref": "8A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.413
    },
    {
      "source": 1,
      "x": 408,
      "y": 567,
      "width": 34,
      "height": 96,
      "kind": "gate",
      "ref": "8A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.45
    },
    {
      "source": 1,
      "x": 1899,
      "y": 1029,
      "width": 34,
      "height": 103,
      "kind": "gate",
      "ref": "8A",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3096,
      "y": 248,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "6D",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.681
    },
    {
      "source": 1,
      "x": 1010,
      "y": 1143,
      "width": 33,
      "height": 86,
      "kind": "gate",
      "ref": "6D",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.624
    },
    {
      "source": 1,
      "x": 559,
      "y": 566,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "10B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.74
    },
    {
      "source": 1,
      "x": 408,
      "y": 446,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "ref": "10B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.736
    },
    {
      "source": 1,
      "x": 1186,
      "y": 1089,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "10B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.538
    },
    {
      "source": 1,
      "x": 1899,
      "y": 1135,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "10B",
      "gate": 4,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2732,
      "y": 1315,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "18D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.505
    },
    {
      "source": 1,
      "x": 2581,
      "y": 864,
      "width": 95,
      "height": 186,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2822,
      "y": 1134,
      "width": 94,
      "height": 186,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2014,
      "y": 328,
      "width": 93,
      "height": 188,
      "kind": "chip",
      "ref": "4D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2996,
      "y": 863,
      "width": 97,
      "height": 185,
      "kind": "chip",
      "ref": "4D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2283,
      "y": 343,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "ref": "14B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 2178,
      "y": 2259,
      "width": 64,
      "height": 127,
      "kind": "gate",
      "ref": "14B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.372
    },
    {
      "source": 1,
      "x": 3237,
      "y": 959,
      "width": 68,
      "height": 131,
      "kind": "gate",
      "ref": "18A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.391
    },
    {
      "source": 1,
      "x": 1154,
      "y": 2089,
      "width": 62,
      "height": 131,
      "kind": "gate",
      "ref": "18A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.302
    },
    {
      "source": 1,
      "x": 1605,
      "y": 2291,
      "width": 66,
      "height": 96,
      "kind": "gate",
      "ref": "12B",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.468
    },
    {
      "source": 1,
      "x": 1938,
      "y": 2257,
      "width": 64,
      "height": 97,
      "kind": "gate",
      "ref": "12B",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.358
    },
    {
      "source": 1,
      "x": 918,
      "y": 1670,
      "width": 64,
      "height": 97,
      "kind": "gate",
      "ref": "12B",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.386
    },
    {
      "source": 1,
      "x": 1448,
      "y": 1052,
      "width": 66,
      "height": 98,
      "kind": "gate",
      "ref": "6B",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.32
    },
    {
      "source": 1,
      "x": 1448,
      "y": 1201,
      "width": 65,
      "height": 98,
      "kind": "gate",
      "ref": "6B",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.303
    },
    {
      "source": 1,
      "x": 1450,
      "y": 903,
      "width": 65,
      "height": 96,
      "kind": "gate",
      "ref": "6B",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.321
    },
    {
      "source": 1,
      "x": 1452,
      "y": 602,
      "width": 64,
      "height": 97,
      "kind": "gate",
      "ref": "4B",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.308
    },
    {
      "source": 1,
      "x": 1447,
      "y": 1353,
      "width": 65,
      "height": 95,
      "kind": "gate",
      "ref": "4B",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.354
    },
    {
      "source": 1,
      "x": 1450,
      "y": 752,
      "width": 66,
      "height": 98,
      "kind": "gate",
      "ref": "4B",
      "gate": 3,
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 32,
        "sheetNumber": "2A25",
        "revision": "1025/V",
        "title": "TIME COUNTER",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322024-1.jpg",
        "catalogueFile": "322024/322024-Component Side - PCB Version III.jpg",
        "side": "component",
        "version": "III",
        "caption": "Component side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322024-2.jpg",
        "catalogueFile": "322024/322024-Solder Side - PCB Version III.jpg",
        "side": "solder",
        "version": "III",
        "caption": "Solder side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322024-3.jpg",
        "catalogueFile": "322024/322024-Component Side - PCB Version IV.jpg",
        "side": "component",
        "version": "IV",
        "caption": "Component side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322024-4.jpg",
        "catalogueFile": "322024/322024-Solder Side - PCB Version IV.jpg",
        "side": "solder",
        "version": "IV",
        "caption": "Solder side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322024-5.jpg",
        "catalogueFile": "322024/322024-Component Side - PCB Version V.jpg",
        "side": "component",
        "version": "V",
        "caption": "Component side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322024-6.jpg",
        "catalogueFile": "322024/322024-Solder Side - PCB Version V.jpg",
        "side": "solder",
        "version": "V",
        "caption": "Solder side, PCB version V"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322024.html",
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
      "x": 769,
      "y": 627,
      "width": 94,
      "height": 367,
      "kind": "chip",
      "code": "2A",
      "type": "74S175",
      "readBy": "a person, 2026-12-24",
      "score": 0.637,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S175",
      "found": {
        "x": 770,
        "y": 621,
        "width": 89,
        "height": 386
      }
    },
    {
      "source": 1,
      "x": 3095,
      "y": 885,
      "width": 117,
      "height": 146,
      "kind": "chip",
      "code": "15A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.315,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the wires between 4D and 10C found as a chip",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2016,
      "y": 321,
      "width": 92,
      "height": 194,
      "kind": "gate",
      "gate": "other",
      "code": "4D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.524,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "one-shot half 4D found as a gate; it has its own chip box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2826,
      "y": 1138,
      "width": 86,
      "height": 177,
      "kind": "gate",
      "gate": "other",
      "code": "8D",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.54,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "flip-flop half 8D found as a gate; it has its own chip box",
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2283,
      "y": 343,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "14B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "and-or-invert gate marked H; the parts list has 2 pk 74H51: 14B, 18A; no catalogue file for 74H51, type left empty",
      "found": {
        "x": 2280,
        "y": 311,
        "width": 68,
        "height": 180
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2048,
      "y": 881,
      "width": 63,
      "height": 335,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "8B",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.805,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "and-or-invert block, marked S / S64; the parts list has 4 pk 74S64: 6A, 4C, 16C, 8B",
      "found": {
        "x": 2047,
        "y": 960,
        "width": 61,
        "height": 188
      }
    },
    {
      "source": 1,
      "x": 405,
      "y": 1108,
      "width": 64,
      "height": 332,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "4C",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.918,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "and-or-invert block, marked S / S64; the parts list has 4 pk 74S64: 6A, 4C, 16C, 8B",
      "found": {
        "x": 408,
        "y": 1185,
        "width": 60,
        "height": 186
      }
    },
    {
      "source": 1,
      "x": 407,
      "y": 717,
      "width": 65,
      "height": 337,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "6A",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.94,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "and-or-invert block; written S54 under the symbol, the parts list has 4 pk 74S64 and no 74S54",
      "found": {
        "x": 408,
        "y": 800,
        "width": 61,
        "height": 180
      }
    },
    {
      "source": 1,
      "x": 3237,
      "y": 959,
      "width": 68,
      "height": 131,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "18A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.391,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "and-or-invert gate; the parts list has 2 pk 74H51: 14B, 18A; no catalogue file for 74H51, type left empty",
      "found": {
        "x": 3235,
        "y": 962,
        "width": 53,
        "height": 136
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1605,
      "y": 2291,
      "width": 66,
      "height": 96,
      "kind": "gate",
      "gate": "and",
      "code": "12B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.468,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND marked S (box with a triangle half); the parts list has 3 pk 74S11: 4B, 6B, 12B; no catalogue file for 74S11, type left empty",
      "found": {
        "x": 1603,
        "y": 2297,
        "width": 69,
        "height": 98
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2400,
      "y": 556,
      "width": 66,
      "height": 336,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "16C",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.397,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "and-or-invert block, marked S / S64; the parts list has 4 pk 74S64: 6A, 4C, 16C, 8B",
      "found": {
        "x": 2401,
        "y": 652,
        "width": 51,
        "height": 124
      }
    },
    {
      "source": 1,
      "x": 1938,
      "y": 2257,
      "width": 64,
      "height": 97,
      "kind": "gate",
      "gate": "and",
      "code": "12B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.358,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND marked S (box with a triangle half); the parts list has 3 pk 74S11: 4B, 6B, 12B; no catalogue file for 74S11, type left empty",
      "found": {
        "x": 1924,
        "y": 2282,
        "width": 83,
        "height": 71
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1154,
      "y": 2089,
      "width": 62,
      "height": 131,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "18A",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "and-or-invert gate; the parts list has 2 pk 74H51: 14B, 18A; no catalogue file for 74H51, type left empty",
      "found": {
        "x": 1169,
        "y": 2097,
        "width": 49,
        "height": 97
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1448,
      "y": 1052,
      "width": 66,
      "height": 98,
      "kind": "gate",
      "gate": "and",
      "code": "6B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.32,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND marked S (box with a triangle half); the parts list has 3 pk 74S11: 4B, 6B, 12B; no catalogue file for 74S11, type left empty",
      "found": {
        "x": 1456,
        "y": 1062,
        "width": 51,
        "height": 87
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1448,
      "y": 1201,
      "width": 65,
      "height": 98,
      "kind": "gate",
      "gate": "and",
      "code": "6B",
      "readBy": "a person, 2026-12-24",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND marked S (box with a triangle half); the parts list has 3 pk 74S11: 4B, 6B, 12B; no catalogue file for 74S11, type left empty",
      "found": {
        "x": 1457,
        "y": 1194,
        "width": 50,
        "height": 88
      }
    },
    {
      "source": 1,
      "x": 770,
      "y": 1044,
      "width": 32,
      "height": 124,
      "kind": "gate",
      "gate": "nand",
      "code": "2B",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0.318,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND, written 7413 under the symbol",
      "found": {
        "x": 767,
        "y": 1057,
        "width": 44,
        "height": 99
      }
    },
    {
      "source": 1,
      "x": 1850,
      "y": 1997,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "12D",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 1 pk 7432",
      "found": {
        "x": 1854,
        "y": 1998,
        "width": 62,
        "height": 64
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1452,
      "y": 602,
      "width": 64,
      "height": 97,
      "kind": "gate",
      "gate": "and",
      "code": "4B",
      "readBy": "a person, 2026-12-24",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND marked S (box with a triangle half); the parts list has 3 pk 74S11: 4B, 6B, 12B; no catalogue file for 74S11, type left empty",
      "found": {
        "x": 1453,
        "y": 630,
        "width": 58,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1447,
      "y": 1353,
      "width": 65,
      "height": 95,
      "kind": "gate",
      "gate": "and",
      "code": "4B",
      "readBy": "a person, 2026-12-24",
      "score": 0.354,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND marked S (box with a triangle half); the parts list has 3 pk 74S11: 4B, 6B, 12B; no catalogue file for 74S11, type left empty",
      "found": {
        "x": 1468,
        "y": 1368,
        "width": 60,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 409,
      "y": 2035,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "gate": "or",
      "code": "12D",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.449,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 1 pk 7432",
      "found": {
        "x": 413,
        "y": 2035,
        "width": 58,
        "height": 62
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2178,
      "y": 2259,
      "width": 64,
      "height": 127,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "14B",
      "readBy": "a person, 2026-12-24",
      "score": 0.372,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "and-or-invert gate marked H; the parts list has 2 pk 74H51: 14B, 18A; no catalogue file for 74H51, type left empty",
      "found": {
        "x": 2177,
        "y": 2285,
        "width": 43,
        "height": 81
      }
    },
    {
      "source": 1,
      "x": 2177,
      "y": 2046,
      "width": 33,
      "height": 93,
      "kind": "gate",
      "gate": "nand",
      "code": "14D",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.753,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input plain box (NAND); the parts list has 2 pk 7410: 6C, 14D",
      "found": {
        "x": 2177,
        "y": 2068,
        "width": 41,
        "height": 83
      }
    },
    {
      "source": 1,
      "x": 2029,
      "y": 2045,
      "width": 35,
      "height": 98,
      "kind": "gate",
      "gate": "nand",
      "code": "14D",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input plain box (NAND); the parts list has 2 pk 7410: 6C, 14D",
      "found": {
        "x": 2030,
        "y": 2067,
        "width": 40,
        "height": 85
      }
    },
    {
      "source": 1,
      "x": 2133,
      "y": 629,
      "width": 33,
      "height": 131,
      "kind": "gate",
      "gate": "nor",
      "code": "16D",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.605,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input box with X (NOR) and strobe pin 3; the parts list has 1 pk 7425; one of its two gates is drawn",
      "found": {
        "x": 2132,
        "y": 651,
        "width": 35,
        "height": 94
      }
    },
    {
      "source": 1,
      "x": 977,
      "y": 329,
      "width": 50,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "14A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.494,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end; the parts list has 1 pk 7438; two of its four gates are drawn",
      "found": {
        "x": 976,
        "y": 333,
        "width": 44,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 918,
      "y": 1670,
      "width": 64,
      "height": 97,
      "kind": "gate",
      "gate": "and",
      "code": "12B",
      "readBy": "a person, 2026-12-24",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND marked S (box with a triangle half); the parts list has 3 pk 74S11: 4B, 6B, 12B; no catalogue file for 74S11, type left empty",
      "found": {
        "x": 924,
        "y": 1687,
        "width": 52,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 941,
      "y": 2015,
      "width": 66,
      "height": 68,
      "kind": "gate",
      "gate": "or",
      "code": "12D",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.303,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 1 pk 7432",
      "found": {
        "x": 937,
        "y": 2024,
        "width": 59,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1447,
      "y": 1621,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.858,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box marked S (NAND); the parts list has 3 pk 74S00: 10B, 18B, 10A; two of the four gates of 10A are drawn, the S mark stands under the second one",
      "found": {
        "x": 1449,
        "y": 1613,
        "width": 35,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 2015,
      "y": 1449,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.746,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 3 pk 7400: 10C, 8C, 18D",
      "found": {
        "x": 2018,
        "y": 1452,
        "width": 39,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 977,
      "y": 198,
      "width": 50,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "14A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.774,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a second bar and a pointed right end; the parts list has 1 pk 7438; two of its four gates are drawn",
      "found": {
        "x": 977,
        "y": 204,
        "width": 42,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 3094,
      "y": 494,
      "width": 36,
      "height": 96,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.563,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input plain box (NAND); the parts list has 2 pk 7410: 6C, 14D; two of the three gates of 6C are drawn",
      "found": {
        "x": 3095,
        "y": 515,
        "width": 37,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 1450,
      "y": 903,
      "width": 65,
      "height": 96,
      "kind": "gate",
      "gate": "and",
      "code": "6B",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND marked S (box with a triangle half); the parts list has 3 pk 74S11: 4B, 6B, 12B; no catalogue file for 74S11, type left empty",
      "found": {
        "x": 1464,
        "y": 914,
        "width": 38,
        "height": 64
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2194,
      "y": 1463,
      "width": 32,
      "height": 69,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.832,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 3 pk 7400: 10C, 8C, 18D",
      "found": {
        "x": 2194,
        "y": 1470,
        "width": 39,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 557,
      "y": 1564,
      "width": 34,
      "height": 70,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.611,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box marked S (NAND); the parts list has 3 pk 74S00: 10B, 18B, 10A",
      "found": {
        "x": 559,
        "y": 1565,
        "width": 36,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 3095,
      "y": 372,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "12A",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.855,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 1 pk 7402",
      "found": {
        "x": 3097,
        "y": 371,
        "width": 33,
        "height": 71
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 1447,
      "y": 279,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "12D",
      "type": "7432",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.364,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an X half and a triangle half (OR); the parts list has 1 pk 7432",
      "found": {
        "x": 1444,
        "y": 287,
        "width": 52,
        "height": 45
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 799,
      "y": 1775,
      "width": 34,
      "height": 127,
      "kind": "gate",
      "gate": "nand",
      "code": "10D",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.734,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input plain box (NAND); the parts list has 1 pk 7420",
      "found": {
        "x": 802,
        "y": 1804,
        "width": 33,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 2222,
      "y": 1841,
      "width": 34,
      "height": 94,
      "kind": "gate",
      "gate": "nand",
      "code": "16A",
      "type": "74S10",
      "readBy": "a person, 2026-12-24",
      "score": 0.712,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input plain box marked S (NAND); the parts list has 2 pk 74S10: 8A, 16A; two of the three gates of 16A are drawn",
      "found": {
        "x": 2226,
        "y": 1837,
        "width": 31,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 405,
      "y": 2184,
      "width": 37,
      "height": 128,
      "kind": "gate",
      "gate": "nand",
      "code": "10D",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.539,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input plain box (NAND); the parts list has 1 pk 7420",
      "found": {
        "x": 410,
        "y": 2212,
        "width": 31,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1017,
      "y": 746,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.506,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle marked S (inverter); the parts list has 2 pk 74S04: 4A, 18C",
      "found": {
        "x": 1013,
        "y": 750,
        "width": 43,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1331,
      "y": 2211,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.524,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404, the drawing shows two positions: 16B, 6D",
      "found": {
        "x": 1334,
        "y": 2213,
        "width": 33,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 496,
      "y": 2230,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.648,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle marked S (inverter); the parts list has 2 pk 74S04: 4A, 18C; three of the six gates of 18C are drawn",
      "found": {
        "x": 498,
        "y": 2234,
        "width": 34,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 3030,
      "y": 1149,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "12A",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.833,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 1 pk 7402",
      "found": {
        "x": 3032,
        "y": 1152,
        "width": 35,
        "height": 61
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 3236,
      "y": 851,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.536,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 3 pk 7400: 10C, 8C, 18D",
      "found": {
        "x": 3236,
        "y": 857,
        "width": 36,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1007,
      "y": 1292,
      "width": 35,
      "height": 97,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "74S10",
      "readBy": "a person, 2026-12-24",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input plain box marked S (NAND); the parts list has 2 pk 74S10: 8A, 16A",
      "found": {
        "x": 1006,
        "y": 1317,
        "width": 34,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2014,
      "y": 1599,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.752,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 3 pk 7400: 10C, 8C, 18D",
      "found": {
        "x": 2016,
        "y": 1605,
        "width": 35,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1097,
      "y": 1309,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.703,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box marked S (NAND); the parts list has 3 pk 74S00: 10B, 18B, 10A; two of the four gates of 10A are drawn, the S mark stands under the second one",
      "found": {
        "x": 1098,
        "y": 1311,
        "width": 32,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 3096,
      "y": 248,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.681,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404, the drawing shows two positions: 16B, 6D",
      "found": {
        "x": 3098,
        "y": 256,
        "width": 38,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1010,
      "y": 1143,
      "width": 33,
      "height": 86,
      "kind": "gate",
      "gate": "not",
      "code": "6D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.624,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404, the drawing shows two positions: 16B, 6D",
      "found": {
        "x": 1009,
        "y": 1167,
        "width": 35,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 862,
      "y": 298,
      "width": 34,
      "height": 76,
      "kind": "gate",
      "gate": "nor",
      "code": "12A",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.706,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 1 pk 7402",
      "found": {
        "x": 865,
        "y": 312,
        "width": 32,
        "height": 60
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 2581,
      "y": 681,
      "width": 36,
      "height": 77,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.665,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle marked S (inverter); the parts list has 2 pk 74S04: 4A, 18C; three of the six gates of 18C are drawn",
      "found": {
        "x": 2582,
        "y": 698,
        "width": 38,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 408,
      "y": 567,
      "width": 34,
      "height": 96,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "74S10",
      "readBy": "a person, 2026-12-24",
      "score": 0.45,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input plain box marked S (NAND); the parts list has 2 pk 74S10: 8A, 16A",
      "found": {
        "x": 411,
        "y": 586,
        "width": 29,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 918,
      "y": 1045,
      "width": 35,
      "height": 127,
      "kind": "gate",
      "gate": "nand",
      "code": "2B",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0.453,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND, written 7413 under the symbol",
      "found": {
        "x": 918,
        "y": 1078,
        "width": 32,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2369,
      "y": 1927,
      "width": 37,
      "height": 71,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.726,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404, the drawing shows two positions: 16B, 6D",
      "found": {
        "x": 2371,
        "y": 1938,
        "width": 37,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1008,
      "y": 657,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.722,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle marked S (inverter); the parts list has 2 pk 74S04: 4A, 18C",
      "found": {
        "x": 1010,
        "y": 667,
        "width": 39,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 949,
      "y": 801,
      "width": 31,
      "height": 72,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.637,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle marked S (inverter); the parts list has 2 pk 74S04: 4A, 18C",
      "found": {
        "x": 949,
        "y": 812,
        "width": 35,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 981,
      "y": 472,
      "width": 37,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "12A",
      "type": "7402",
      "readBy": "page reader version 9, 2026-12-10",
      "score": 0.667,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 1 pk 7402",
      "found": {
        "x": 984,
        "y": 480,
        "width": 34,
        "height": 53
      },
      "ask": "read by the page reader: check code and type"
    },
    {
      "source": 1,
      "x": 947,
      "y": 599,
      "width": 32,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.706,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle marked S (inverter); the parts list has 2 pk 74S04: 4A, 18C",
      "found": {
        "x": 949,
        "y": 604,
        "width": 34,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 710,
      "y": 1475,
      "width": 34,
      "height": 68,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.531,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box marked S (NAND); the parts list has 3 pk 74S00: 10B, 18B, 10A",
      "found": {
        "x": 710,
        "y": 1478,
        "width": 32,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2087,
      "y": 1965,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.7,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404, the drawing shows two positions: 16B, 6D",
      "found": {
        "x": 2090,
        "y": 1972,
        "width": 33,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1076,
      "y": 2304,
      "width": 33,
      "height": 97,
      "kind": "gate",
      "gate": "nand",
      "code": "14D",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input plain box (NAND); the parts list has 2 pk 7410: 6C, 14D",
      "found": {
        "x": 1078,
        "y": 2327,
        "width": 33,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 559,
      "y": 566,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.74,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box marked S (NAND); the parts list has 3 pk 74S00: 10B, 18B, 10A",
      "found": {
        "x": 563,
        "y": 569,
        "width": 30,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2732,
      "y": 1315,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "18D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.505,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 3 pk 7400: 10C, 8C, 18D; one of the four gates of 18D is drawn",
      "found": {
        "x": 2735,
        "y": 1317,
        "width": 31,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1447,
      "y": 1501,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.847,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box marked S (NAND); the parts list has 3 pk 74S00: 10B, 18B, 10A",
      "found": {
        "x": 1450,
        "y": 1506,
        "width": 31,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 3094,
      "y": 675,
      "width": 35,
      "height": 97,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.466,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input plain box (NAND); the parts list has 2 pk 7410: 6C, 14D; two of the three gates of 6C are drawn",
      "found": {
        "x": 3096,
        "y": 702,
        "width": 35,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 406,
      "y": 1551,
      "width": 32,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.772,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle marked S (inverter); the parts list has 2 pk 74S04: 4A, 18C; three of the six gates of 18C are drawn",
      "found": {
        "x": 408,
        "y": 1557,
        "width": 35,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2193,
      "y": 1585,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.773,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 3 pk 7400: 10C, 8C, 18D",
      "found": {
        "x": 2192,
        "y": 1593,
        "width": 35,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 832,
      "y": 483,
      "width": 36,
      "height": 71,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.655,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404, the drawing shows two positions: 16B, 6D",
      "found": {
        "x": 834,
        "y": 496,
        "width": 38,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 408,
      "y": 446,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.736,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box marked S (NAND); the parts list has 3 pk 74S00: 10B, 18B, 10A",
      "found": {
        "x": 409,
        "y": 451,
        "width": 31,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2552,
      "y": 1330,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.635,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404, the drawing shows two positions: 16B, 6D",
      "found": {
        "x": 2554,
        "y": 1340,
        "width": 38,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 2340,
      "y": 1449,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.803,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 3 pk 7400: 10C, 8C, 18D",
      "found": {
        "x": 2345,
        "y": 1457,
        "width": 33,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1186,
      "y": 1089,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.538,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box marked S (NAND); the parts list has 3 pk 74S00: 10B, 18B, 10A",
      "found": {
        "x": 1185,
        "y": 1099,
        "width": 34,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 1478,
      "y": 2042,
      "width": 34,
      "height": 96,
      "kind": "gate",
      "gate": "nand",
      "code": "16A",
      "type": "74S10",
      "readBy": "a person, 2026-12-24",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input plain box marked S (NAND); the parts list has 2 pk 74S10: 8A, 16A; two of the three gates of 16A are drawn",
      "found": {
        "x": 1481,
        "y": 2062,
        "width": 28,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 947,
      "y": 884,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.687,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle marked S (inverter); the parts list has 2 pk 74S04: 4A, 18C",
      "found": {
        "x": 950,
        "y": 890,
        "width": 32,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2251,
      "y": 540,
      "width": 34,
      "height": 68,
      "kind": "gate",
      "gate": "nand",
      "code": "18B",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.762,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box marked S (NAND); the parts list has 3 pk 74S00: 10B, 18B, 10A",
      "found": {
        "x": 2254,
        "y": 546,
        "width": 32,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 2341,
      "y": 1599,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.751,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 3 pk 7400: 10C, 8C, 18D",
      "found": {
        "x": 2345,
        "y": 1602,
        "width": 28,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 966,
      "y": 706,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "74S04",
      "readBy": "a person, 2026-12-24",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle marked S (inverter); the parts list has 2 pk 74S04: 4A, 18C",
      "found": {
        "x": 968,
        "y": 716,
        "width": 34,
        "height": 44
      }
    },
    {
      "source": 1,
      "x": 1654,
      "y": 187,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.797,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box (NAND); the parts list has 3 pk 7400: 10C, 8C, 18D",
      "found": {
        "x": 1660,
        "y": 200,
        "width": 26,
        "height": 44
      }
    },
    {
      "source": 1,
      "x": 3434,
      "y": 504,
      "width": 32,
      "height": 28,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.414,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a mark at the page edge found as a gate"
    },
    {
      "source": 1,
      "x": 2581,
      "y": 864,
      "width": 95,
      "height": 186,
      "kind": "chip",
      "code": "8D",
      "type": "74S112",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 8D, written 74S112"
    },
    {
      "source": 1,
      "x": 2822,
      "y": 1134,
      "width": 94,
      "height": 186,
      "kind": "chip",
      "code": "8D",
      "type": "74S112",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 8D, written 74S112"
    },
    {
      "source": 1,
      "x": 2014,
      "y": 328,
      "width": 93,
      "height": 188,
      "kind": "chip",
      "code": "4D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 4D, written 123; the parts list has 1 pk 74123"
    },
    {
      "source": 1,
      "x": 2996,
      "y": 863,
      "width": 97,
      "height": 185,
      "kind": "chip",
      "code": "4D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 4D, written 123; the parts list has 1 pk 74123"
    },
    {
      "source": 1,
      "x": 1450,
      "y": 752,
      "width": 66,
      "height": 98,
      "kind": "gate",
      "code": "4B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: and; three-input AND marked S (box with a triangle half); the parts list has 3 pk 74S11: 4B, 6B, 12B; no catalogue file for 74S11, type left empty"
    },
    {
      "source": 1,
      "x": 1899,
      "y": 1029,
      "width": 34,
      "height": 103,
      "kind": "gate",
      "code": "8A",
      "type": "74S10",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input plain box marked S (NAND); the parts list has 2 pk 74S10: 8A, 16A"
    },
    {
      "source": 1,
      "x": 1899,
      "y": 1135,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "code": "10B",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; plain box marked S (NAND); the parts list has 3 pk 74S00: 10B, 18B, 10A"
    }
  ]
}
