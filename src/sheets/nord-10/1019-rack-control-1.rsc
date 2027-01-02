{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 9,
    "modified": "2027-01-02T01:16:45Z"
  },
  "sheet": {
    "id": "2A19",
    "title": "RACK CONTROL 1",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 23
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list on the page: 6 pk 7400, 1 pk 7402, 4 pk 7404, 2 pk 7414, 2 pk 7437, 1 pk 7450, 1 pk 74118, 2 pk 74153, 4 pk 74S157, 4 pk DM8820A, 3 pk DM8831; \"30 pk + 1 bryterpakke\" (one switch pack).\nsheet 1: Types from the parts list: plain 2-input box = 7400 (10A, 10B, 8A, 8B, 6C, 8C: six positions, 6 pk); box with a cross = 7402 (10D); inverter box = 7404 (2C, 4B, 12C, 12D); inverter box with the two Schmitt strokes = 7414 (6A, 6B); 2-input box with a pointed end = 7437 (4A, 10C); double AND box with a cross = 7450 (6D); line receiver box with three inputs and a strobe = DM8820A (14A, 14B, 12B, 12A); line driver box with two outputs = DM8831 (14C, 16A, 16B). The drawn pin numbers fit each chip file. These refs are on the inferred line.\nsheet 1: DM8820A is written 8820A and DM8831 is written 8831.\nsheet 1: Circled numbers 5 to 83. The names at the circles are the card's own (32 = EDE, 33 = IDENT, 35 = GRANT, 37 = IOXE, 58 to 83 = the line signals to the next rack), not the I/O bus names of nord10-io-card-backplane, so no connector file is named. No supply circle is drawn.\nsheet 1: The 16 resistors at the line receivers: the value is printed once, \"16x220 ohm\", at the first one (14A, EI10L); the other 15 are drawn with no value. All 16 are written 220OHM from that text. Each receiver half has two: one from a ground symbol to the L line with level digit 1 (-1, -3 of each chip), one from the text +5V to the L line with level digit 0 (-2, -4).\nsheet 1: No resistor, capacitor or lamp has a printed name; the names are made from the chip each one serves. Pin 1 of each resistor is the supply end (or the end towards the driver for R-19C-1 and R-12D-n), pin 2 the signal end. Lamp pin 1 = the resistor end, pin 2 = the +5V rail.\nsheet 1: Each receiver half: the L line with level digit 1 goes to the minus input and, by a dot, to the pin under it (13 and 12, or 1 and 2); the L line with level digit 0 goes to the plus input (11 or 3). Output 8 or 6 goes to a flag (EI10 ... EIN, level 0) and to a 7400 gate of 10A or 10B, whose other input carries the L name (LI10 ... LIN, level 0).\nsheet 1: EBLOCK (level 0): one wire with the name joins pin 10 of the upper half and pin 4 of the lower half of 14A, of 14B and of 12B. On 12A the name goes to pin 10 only; pin 4 of 12A carries the name ECON with level digit 1.\nsheet 1: 12B pin 8 (the EI15 receiver) goes to 10B pin 1 only; no flag and no name is drawn on it (the other seven outputs have a flag). It is named after its pin.\nsheet 1: Circle 66 at EI13L (level 1): the second digit is blotted and reads 5 or 6; 65 is the clearly printed circle of EI15L (level 0), 64 and 67 are its neighbours. Written 66; P.66 is on the inferred line.\nsheet 1: Circle 41 at INT10: the second digit is drawn like a J; the circles under it are 43, 44, 45, 47. Written 41; P.41 is on the inferred line.\nsheet 1: 12A lower half: pin number 1 is faint (a single stroke) above the wire; 2, 3, 4 and 6 are clear.\nsheet 1: 14C and both halves of 16A: two legs leave the bottom of the box, are joined and go to a ground symbol; no pin numbers are printed at them, so no pins are written (on 16B the same legs are numbered 1, 2 and 14, 15).\nsheet 1: 16A lower half: the number at the lower output is blotted (reads 7 or 11); the other pins of that half are 10, 12 and 13, so it is 11. 16A.11 is on the inferred line.\nsheet 1: Five single switches are drawn, each from a ground symbol to a line: EBLOCK (level 0), EPRIOR (level 0), the input of 6B pin 5 (flag CB, level 0), the input of 6B pin 11 (flag CE, level 0) and BBLOCK (level 0). All five are drawn open. No position, lever number or pin number is printed at any of them (the parts list says \"+ 1 bryterpakke\"), so no switch part is written.\nsheet 1: Each switch line has a 1k resistor up to a short supply bar with no text (at 6B pin 5 the resistor ends at the top of the page with no bar at all). The supply ends are on the open line: R-14A-5.1 (EBLOCK), R-2D-1.1 (EPRIOR), R-6B-1.1 (CB), R-6B-2.1 (CE), R-8A-1.1 (BBLOCK), R-6A-1.1 (BI10).\nsheet 1: A table on the page: CB=0 LOCAL IOXE FOR IR10=0, ADD IDENT8=0; CB=1 LOCAL IOXE FOR IR10=1, ADD IDENT8=1; CE=0 EXT IOXE FOR IR10=1, ADD IDENT8=1; CE=1 EXT IOXE FOR IR10=X, NO ADD OF IDENT8.\nsheet 1: BBLOCK (level 0): the switch line, circle 29 and the flag meet in one dot; from it one line runs down the page with a dot at the upper input of each of the eight gates (8A pins 13, 10, 2, 5 and 8B pins 13, 10, 2, 5). The inverter outputs cross that line with no dot.\nsheet 1: The BI10 gate: the number at the upper input of the 8A gate is blotted (reads 8); output 11 and the other input 12 are clear, so it is 13. The number at the 6A input is drawn like 11; output 12 is clear, and 11 is the clearly printed input of the BIN inverter of 6A, so it is 13. 8A.13 and 6A.13 are on the inferred line.\nsheet 1: At BI10 a 1k resistor to a supply bar is drawn on the inverter input. At the other seven inputs (BI11, BI12, BI13, BI15, BCON, BIN, BREQ) a short stub with a fork at its top stands on the input line at the same place, with no resistor drawn and no text. OPEN: whether each fork stands for a 1k resistor of its own. No part is written for them.\nsheet 1: 2B pin 12 goes to a flag printed LINT with no level digit; the same name with level digit 1 is printed at 2B pin 14. They are written as one signal LINT. 2B pin 9 goes to a flag EINT (level 1), the name at 2B pin 11.\nsheet 1: Between 2B and 2D: the line from 2B pin 9 has a dot on a vertical line that goes up to 2C pin 13 and down to the EINT flag, with a dot where the line to 2D pin 11 leaves it. The line from 2B pin 12 crosses that vertical with no dot and has a dot on a second vertical, which has a dot where the line to 2D pin 13 leaves it and goes on down to 2C pin 11; it crosses the line to 2D pin 11 with no dot.\nsheet 1: 2B, 2D, 4D, 4C: the two numbers under the box are 1 and 15, each printed left of its line. 2D and 4C: pin 1 = EPRIOR (level 0), pin 15 = the output of the second 4B inverter.\nsheet 1: 2D and 4C: only pins 14, 13, 11, 10 (inputs), 12, 9 (outputs), 1 and 15 are drawn. 2A pin 7: the digit is drawn like a 2 with a stroke; 2 is the clearly printed select pin on top of the box, so it is read as 7.\nsheet 1: 4B pin 5: the name at the wire is printed EREQ with no level digit. The receiver output flag is EREQ with level digit 0 (written EREQ~). OPEN: whether the two are one wire. The pin is written on a signal EREQ of its own, as printed.\nsheet 1: Between 4D and 4C the wires run as between 2B and 2D: 4D pin 9, 2C pin 3, 4C pin 11 and the flag ERQ (level 1) are one wire; 4D pin 12, 4C pin 13, 2C pin 5 and the flag LRQ (level 1) are one wire.\nsheet 1: Circle 32 EDE (level 0) is drawn twice. In the middle of the page a wire with the name EIN (level 0) goes straight to circle 32. At the right 19C pin 7 goes to circle 32. EIN (level 0) is the output of 12A pin 6, so the two drawings would tie two outputs together. The 19C part is in another lettering (typed) than the rest of the page. OPEN: which of the two is on the card of this revision. P.32 is on the open line and 19C pin 7 is alone on EDE~.\nsheet 1: 19C: a bracket joins pins 6, 4 and 3, with a dot where the EIN (level 0) wire meets it at pin 4. The wire from the ground symbol runs to pin 5 and crosses the bracket with no dot. The number at pin 4 is blotted; it stands between 5 and 3. 19C.4 is on the inferred line.\nsheet 1: 19C top: pin 14 = EGRANT (level 1); pin 2 = ECON (level 1) through 220 ohm, with 100 pF from pin 2 to a ground symbol.\nsheet 1: LA10 (level 1): from circle 15 a dot, one branch to 6A pin 3, the other down to a flag with no name printed.\nsheet 1: 10C pin 6: a dot on the wire to circle 52 (EAE, level 0), with a branch down to 10C pin 10.\nsheet 1: IOXE (level 0) comes down from circle 37 with a dot at the branch to 10D pin 2 and goes on to 10D pin 5; it crosses the wire from 6D pin 6 to 10D pin 3 with no dot.\nsheet 1: DRY (level 1, circle 51) and MCL (level 1, circle 53): each has a dot with a branch down to a flag with no name printed.\nsheet 1: The names at 8C pins 4, 5, 9 and 10 are printed LIDENT, EIDENT, LGRANT and EGRANT with no level digit; they are written on the signals of those names with level digit 1.\nsheet 1: The four lamps (circle with a cross) carry the texts IDENT ERROR (L-12D-1, from 8D pin 5), GRANT ERROR (L-12D-2, pin 11), CONNECT ERROR (L-12D-3, pin 13) and INPUT ERROR (L-12D-4, pin 14). Their far ends are on one rail that ends at the text +5V.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nOPEN, pins not settled from the drawing (left out of every net): P.32 R-14A-5.1 R-2D-1.1 R-6A-1.1 R-6B-1.1 R-6B-2.1 R-8A-1.1"
  },
  "parts": [
    {
      "ref": "4D",
      "type": "74S157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "74S157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "74S157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2D",
      "type": "74S157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19C",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "74153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6D",
      "type": "7450",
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
      "ref": "12C",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12D",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "8831",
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
      "ref": "8A",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10B",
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
      "ref": "10A",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "7437",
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
      "ref": "6A",
      "type": "7414",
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
      "ref": "6B",
      "type": "7414",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "74118",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "7437",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-19C-1",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "L-12D-1",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "L-12D-2",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "L-12D-3",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "L-12D-4",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12A-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-12A-2",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-12A-3",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-12A-4",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-12B-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-12B-2",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-12B-3",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-12B-4",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-12D-1",
      "type": "R",
      "confidence": "read",
      "value": "270OHM",
      "page": "1"
    },
    {
      "ref": "R-12D-2",
      "type": "R",
      "confidence": "read",
      "value": "270OHM",
      "page": "1"
    },
    {
      "ref": "R-12D-3",
      "type": "R",
      "confidence": "read",
      "value": "270OHM",
      "page": "1"
    },
    {
      "ref": "R-12D-4",
      "type": "R",
      "confidence": "read",
      "value": "270OHM",
      "page": "1"
    },
    {
      "ref": "R-14A-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-14A-2",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-14A-3",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-14A-4",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-14A-5",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-14B-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-14B-2",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-14B-3",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-14B-4",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-19C-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-2D-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-6A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-6B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-6B-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-8A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    }
  ],
  "gates": [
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
      "id": "10A/8",
      "part": "10A",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10A/3",
      "part": "10A",
      "kind": "nand",
      "inputs": [
        2,
        1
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
      "id": "10B/11",
      "part": "10B",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "10B/8",
      "part": "10B",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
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
      "id": "8A/11",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "8A/8",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8A/3",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "8A/6",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8B/11",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "8B/8",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8B/3",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "8B/6",
      "part": "8B",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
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
      "id": "6C/6",
      "part": "6C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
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
      "id": "6C/8",
      "part": "6C",
      "kind": "nand",
      "inputs": [
        9,
        10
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
      "id": "10D/1",
      "part": "10D",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "10D/4",
      "part": "10D",
      "kind": "nor",
      "inputs": [
        5,
        6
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
      "id": "2C/8",
      "part": "2C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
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
      "id": "4B/2",
      "part": "4B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "4B/4",
      "part": "4B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "4B/8",
      "part": "4B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4B/6",
      "part": "4B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4B/12",
      "part": "4B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "4B/10",
      "part": "4B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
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
      "id": "12D/8",
      "part": "12D",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12D/6",
      "part": "12D",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12D/4",
      "part": "12D",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "12D/12",
      "part": "12D",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "12D/10",
      "part": "12D",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "12D/2",
      "part": "12D",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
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
      "id": "6B/6",
      "part": "6B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "6B/10",
      "part": "6B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "6B/12",
      "part": "6B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "6B/8",
      "part": "6B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6B/2",
      "part": "6B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "6B/4",
      "part": "6B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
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
      "id": "4A/6",
      "part": "4A",
      "kind": "nand",
      "inputs": [
        5,
        4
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
      "id": "10C/8",
      "part": "10C",
      "kind": "nand",
      "inputs": [
        10,
        9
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
      "id": "10C/3",
      "part": "10C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "6D/6",
      "part": "6D",
      "kind": "and-or-invert",
      "inputs": [
        5,
        4,
        2,
        3
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "6D/8",
      "part": "6D",
      "kind": "and-or-invert",
      "inputs": [
        9,
        10,
        1,
        13
      ],
      "output": 8,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "EI10L",
      "active": "high",
      "pins": [
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "14A.13",
          "confidence": "read"
        },
        {
          "at": "14A.12",
          "confidence": "read"
        },
        {
          "at": "R-14A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EI10L",
      "active": "low",
      "printed": "EI10L~",
      "pins": [
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "14A.11",
          "confidence": "read"
        },
        {
          "at": "R-14A-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EI10",
      "active": "low",
      "printed": "EI10~",
      "pins": [
        {
          "at": "14A.8",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LI10",
      "active": "low",
      "printed": "LI10~",
      "pins": [
        {
          "at": "10A.12",
          "confidence": "read"
        },
        {
          "at": "8A.11",
          "confidence": "read"
        },
        {
          "at": "2A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT10",
      "active": "high",
      "pins": [
        {
          "at": "10A.11",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "EI11L",
      "active": "high",
      "pins": [
        {
          "at": "P.70",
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
          "at": "R-14A-3.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EI11L",
      "active": "low",
      "printed": "EI11L~",
      "pins": [
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "14A.3",
          "confidence": "read"
        },
        {
          "at": "R-14A-4.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EI11",
      "active": "low",
      "printed": "EI11~",
      "pins": [
        {
          "at": "14A.6",
          "confidence": "read"
        },
        {
          "at": "10A.10",
          "confidence": "read"
        },
        {
          "at": "2A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LI11",
      "active": "low",
      "printed": "LI11~",
      "pins": [
        {
          "at": "10A.9",
          "confidence": "read"
        },
        {
          "at": "8A.8",
          "confidence": "read"
        },
        {
          "at": "2A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT11",
      "active": "high",
      "pins": [
        {
          "at": "10A.8",
          "confidence": "read"
        },
        {
          "at": "P.43",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EI12L",
      "active": "high",
      "pins": [
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "14B.13",
          "confidence": "read"
        },
        {
          "at": "14B.12",
          "confidence": "read"
        },
        {
          "at": "R-14B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EI12L",
      "active": "low",
      "printed": "EI12L~",
      "pins": [
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "14B.11",
          "confidence": "read"
        },
        {
          "at": "R-14B-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EI12",
      "active": "low",
      "printed": "EI12~",
      "pins": [
        {
          "at": "14B.8",
          "confidence": "read"
        },
        {
          "at": "10B.13",
          "confidence": "read"
        },
        {
          "at": "2A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LI12",
      "active": "low",
      "printed": "LI12~",
      "pins": [
        {
          "at": "10B.12",
          "confidence": "read"
        },
        {
          "at": "8B.11",
          "confidence": "read"
        },
        {
          "at": "2A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT12",
      "active": "high",
      "pins": [
        {
          "at": "10B.11",
          "confidence": "read"
        },
        {
          "at": "P.44",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EI13L",
      "active": "high",
      "pins": [
        {
          "at": "P.66",
          "confidence": "inferred"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        },
        {
          "at": "14B.2",
          "confidence": "read"
        },
        {
          "at": "R-14B-3.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EI13L",
      "active": "low",
      "printed": "EI13L~",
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
          "at": "R-14B-4.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EI13",
      "active": "low",
      "printed": "EI13~",
      "pins": [
        {
          "at": "14B.6",
          "confidence": "read"
        },
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "2A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LI13",
      "active": "low",
      "printed": "LI13~",
      "pins": [
        {
          "at": "10B.9",
          "confidence": "read"
        },
        {
          "at": "8B.8",
          "confidence": "read"
        },
        {
          "at": "2A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT13",
      "active": "high",
      "pins": [
        {
          "at": "10B.8",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EI15L",
      "active": "high",
      "pins": [
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        },
        {
          "at": "R-12B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EI15L",
      "active": "low",
      "printed": "EI15L~",
      "pins": [
        {
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "12B.11",
          "confidence": "read"
        },
        {
          "at": "R-12B-2.2",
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
          "at": "10B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LI15",
      "active": "low",
      "printed": "LI15~",
      "pins": [
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "8B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT15",
      "active": "high",
      "pins": [
        {
          "at": "10B.3",
          "confidence": "read"
        },
        {
          "at": "P.47",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EREQL",
      "active": "high",
      "pins": [
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        },
        {
          "at": "R-12B-3.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EREQL",
      "active": "low",
      "printed": "EREQL~",
      "pins": [
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "12B.3",
          "confidence": "read"
        },
        {
          "at": "R-12B-4.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EREQ",
      "active": "low",
      "printed": "EREQ~",
      "pins": [
        {
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "10B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LREQ",
      "active": "low",
      "printed": "LREQ~",
      "pins": [
        {
          "at": "10B.5",
          "confidence": "read"
        },
        {
          "at": "8B.6",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        },
        {
          "at": "8C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REQ",
      "active": "high",
      "pins": [
        {
          "at": "10B.6",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ECONL",
      "active": "high",
      "pins": [
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        },
        {
          "at": "12A.12",
          "confidence": "read"
        },
        {
          "at": "R-12A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ECONL",
      "active": "low",
      "printed": "ECONL~",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "12A.11",
          "confidence": "read"
        },
        {
          "at": "R-12A-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ECON",
      "active": "low",
      "printed": "ECON~",
      "pins": [
        {
          "at": "12A.8",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        },
        {
          "at": "12C.11",
          "confidence": "read"
        },
        {
          "at": "10D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LCON",
      "active": "low",
      "printed": "LCON~",
      "pins": [
        {
          "at": "10A.1",
          "confidence": "read"
        },
        {
          "at": "8A.3",
          "confidence": "read"
        },
        {
          "at": "8C.12",
          "confidence": "read"
        },
        {
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "10D.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CON",
      "active": "high",
      "pins": [
        {
          "at": "10A.3",
          "confidence": "read"
        },
        {
          "at": "P.40",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EINL",
      "active": "high",
      "pins": [
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        },
        {
          "at": "R-12A-3.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EINL",
      "active": "low",
      "printed": "EINL~",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "R-12A-4.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ECON",
      "active": "high",
      "pins": [
        {
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "12C.10",
          "confidence": "read"
        },
        {
          "at": "10C.5",
          "confidence": "read"
        },
        {
          "at": "R-19C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EIN",
      "active": "low",
      "printed": "EIN~",
      "pins": [
        {
          "at": "12A.6",
          "confidence": "read"
        },
        {
          "at": "10A.4",
          "confidence": "read"
        },
        {
          "at": "19C.6",
          "confidence": "read"
        },
        {
          "at": "19C.4",
          "confidence": "inferred"
        },
        {
          "at": "19C.3",
          "confidence": "read"
        },
        {
          "at": "10D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LIN",
      "active": "low",
      "printed": "LIN~",
      "pins": [
        {
          "at": "10A.5",
          "confidence": "read"
        },
        {
          "at": "8A.6",
          "confidence": "read"
        },
        {
          "at": "10D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN",
      "active": "high",
      "pins": [
        {
          "at": "10A.6",
          "confidence": "read"
        },
        {
          "at": "P.39",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "R-14A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-14A-3.1",
          "confidence": "read"
        },
        {
          "at": "R-14B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-14B-3.1",
          "confidence": "read"
        },
        {
          "at": "R-12B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-12B-3.1",
          "confidence": "read"
        },
        {
          "at": "R-12A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-12A-3.1",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        },
        {
          "at": "16B.2",
          "confidence": "read"
        },
        {
          "at": "16B.14",
          "confidence": "read"
        },
        {
          "at": "16B.15",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        },
        {
          "at": "2A.15",
          "confidence": "read"
        },
        {
          "at": "2B.3",
          "confidence": "read"
        },
        {
          "at": "2B.6",
          "confidence": "read"
        },
        {
          "at": "2B.15",
          "confidence": "read"
        },
        {
          "at": "4D.3",
          "confidence": "read"
        },
        {
          "at": "4D.6",
          "confidence": "read"
        },
        {
          "at": "4D.15",
          "confidence": "read"
        },
        {
          "at": "C-19C-1.2",
          "confidence": "read"
        },
        {
          "at": "19C.5",
          "confidence": "read"
        },
        {
          "at": "19C.1",
          "confidence": "read"
        },
        {
          "at": "19C.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-14A-2.1",
          "confidence": "read"
        },
        {
          "at": "R-14A-4.1",
          "confidence": "read"
        },
        {
          "at": "R-14B-2.1",
          "confidence": "read"
        },
        {
          "at": "R-14B-4.1",
          "confidence": "read"
        },
        {
          "at": "R-12B-2.1",
          "confidence": "read"
        },
        {
          "at": "R-12B-4.1",
          "confidence": "read"
        },
        {
          "at": "R-12A-2.1",
          "confidence": "read"
        },
        {
          "at": "R-12A-4.1",
          "confidence": "read"
        },
        {
          "at": "L-12D-1.2",
          "confidence": "read"
        },
        {
          "at": "L-12D-2.2",
          "confidence": "read"
        },
        {
          "at": "L-12D-3.2",
          "confidence": "read"
        },
        {
          "at": "L-12D-4.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EBLOCK",
      "active": "low",
      "printed": "EBLOCK~",
      "pins": [
        {
          "at": "14A.10",
          "confidence": "read"
        },
        {
          "at": "14A.4",
          "confidence": "read"
        },
        {
          "at": "14B.10",
          "confidence": "read"
        },
        {
          "at": "14B.4",
          "confidence": "read"
        },
        {
          "at": "12B.10",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        },
        {
          "at": "12A.10",
          "confidence": "read"
        },
        {
          "at": "R-14A-5.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EIOXE",
      "active": "high",
      "pins": [
        {
          "at": "16B.4",
          "confidence": "read"
        },
        {
          "at": "16B.6",
          "confidence": "read"
        },
        {
          "at": "10D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EIOXEL",
      "active": "high",
      "pins": [
        {
          "at": "16B.3",
          "confidence": "read"
        },
        {
          "at": "P.76",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EIOXEL",
      "active": "low",
      "printed": "EIOXEL~",
      "pins": [
        {
          "at": "16B.5",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EGRANT",
      "active": "high",
      "pins": [
        {
          "at": "16B.10",
          "confidence": "read"
        },
        {
          "at": "16B.12",
          "confidence": "read"
        },
        {
          "at": "4D.7",
          "confidence": "read"
        },
        {
          "at": "10C.4",
          "confidence": "read"
        },
        {
          "at": "19C.14",
          "confidence": "read"
        },
        {
          "at": "8C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EGRANTL",
      "active": "high",
      "pins": [
        {
          "at": "16B.13",
          "confidence": "read"
        },
        {
          "at": "P.78",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EGRANTL",
      "active": "low",
      "printed": "EGRANTL~",
      "pins": [
        {
          "at": "16B.11",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EIDENT",
      "active": "high",
      "pins": [
        {
          "at": "14C.10",
          "confidence": "read"
        },
        {
          "at": "14C.12",
          "confidence": "read"
        },
        {
          "at": "6C.5",
          "confidence": "read"
        },
        {
          "at": "2B.7",
          "confidence": "read"
        },
        {
          "at": "8C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EIDENTL",
      "active": "high",
      "pins": [
        {
          "at": "14C.13",
          "confidence": "read"
        },
        {
          "at": "P.74",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EIDENTL",
      "active": "low",
      "printed": "EIDENTL~",
      "pins": [
        {
          "at": "14C.11",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRY",
      "active": "high",
      "pins": [
        {
          "at": "16A.4",
          "confidence": "read"
        },
        {
          "at": "16A.6",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "10C.12",
          "confidence": "read"
        },
        {
          "at": "10C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EDRYL",
      "active": "high",
      "pins": [
        {
          "at": "16A.3",
          "confidence": "read"
        },
        {
          "at": "P.82",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EDRYL",
      "active": "low",
      "printed": "EDRYL~",
      "pins": [
        {
          "at": "16A.5",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCL",
      "active": "high",
      "pins": [
        {
          "at": "16A.10",
          "confidence": "read"
        },
        {
          "at": "16A.12",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "10C.1",
          "confidence": "read"
        },
        {
          "at": "10C.2",
          "confidence": "read"
        },
        {
          "at": "12C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EMCL",
      "active": "high",
      "pins": [
        {
          "at": "16A.13",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EMCL",
      "active": "low",
      "printed": "EMCL~",
      "pins": [
        {
          "at": "16A.11",
          "confidence": "inferred"
        },
        {
          "at": "P.81",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EPRIOR",
      "active": "low",
      "printed": "EPRIOR~",
      "pins": [
        {
          "at": "R-2D-1.2",
          "confidence": "read"
        },
        {
          "at": "2D.1",
          "confidence": "read"
        },
        {
          "at": "4C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CB",
      "active": "low",
      "printed": "CB~",
      "pins": [
        {
          "at": "6B.5",
          "confidence": "read"
        },
        {
          "at": "R-6B-1.2",
          "confidence": "read"
        },
        {
          "at": "6D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CB",
      "active": "high",
      "pins": [
        {
          "at": "6B.6",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
        },
        {
          "at": "6D.5",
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
          "at": "6B.11",
          "confidence": "read"
        },
        {
          "at": "R-6B-2.2",
          "confidence": "read"
        },
        {
          "at": "6C.4",
          "confidence": "read"
        },
        {
          "at": "6D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CE",
      "active": "high",
      "pins": [
        {
          "at": "6B.10",
          "confidence": "read"
        },
        {
          "at": "6D.9",
          "confidence": "read"
        },
        {
          "at": "6D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BBLOCK",
      "active": "low",
      "printed": "BBLOCK~",
      "pins": [
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "R-8A-1.2",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "inferred"
        },
        {
          "at": "8A.10",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        },
        {
          "at": "8B.10",
          "confidence": "read"
        },
        {
          "at": "8B.2",
          "confidence": "read"
        },
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "8A.5",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        },
        {
          "at": "4A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BI10",
      "active": "low",
      "printed": "BI10~",
      "pins": [
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "6A.13",
          "confidence": "inferred"
        },
        {
          "at": "R-6A-1.2",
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
          "at": "8A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BI11",
      "active": "low",
      "printed": "BI11~",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "6A.9",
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
          "at": "8A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BI12",
      "active": "low",
      "printed": "BI12~",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "6B.13",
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
          "at": "8B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BI13",
      "active": "low",
      "printed": "BI13~",
      "pins": [
        {
          "at": "P.38",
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
          "at": "8B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BI15",
      "active": "low",
      "printed": "BI15~",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_2",
      "active": "none",
      "pins": [
        {
          "at": "6B.2",
          "confidence": "read"
        },
        {
          "at": "8B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BCON",
      "active": "low",
      "printed": "BCON~",
      "pins": [
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "6A.1",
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
          "at": "8A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BIN",
      "active": "low",
      "printed": "BIN~",
      "pins": [
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "6A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BIN",
      "active": "high",
      "pins": [
        {
          "at": "6A.10",
          "confidence": "read"
        },
        {
          "at": "8A.4",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BREQ",
      "active": "low",
      "printed": "BREQ~",
      "pins": [
        {
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "6B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_4",
      "active": "none",
      "pins": [
        {
          "at": "6B.4",
          "confidence": "read"
        },
        {
          "at": "8B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LIDENT",
      "active": "high",
      "pins": [
        {
          "at": "6C.2",
          "confidence": "read"
        },
        {
          "at": "2B.4",
          "confidence": "read"
        },
        {
          "at": "4A.5",
          "confidence": "read"
        },
        {
          "at": "4A.4",
          "confidence": "read"
        },
        {
          "at": "8C.4",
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
          "at": "6C.12",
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
          "at": "6C.13",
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
          "at": "12C.1",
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
          "at": "12C.2",
          "confidence": "read"
        },
        {
          "at": "P.55",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA0",
      "active": "high",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "2A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA1",
      "active": "high",
      "pins": [
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "2A.2",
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
          "at": "2C.1",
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
          "at": "2B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_9",
      "active": "none",
      "pins": [
        {
          "at": "2A.9",
          "confidence": "read"
        },
        {
          "at": "2C.9",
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
          "at": "2B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LID",
      "active": "high",
      "pins": [
        {
          "at": "2B.2",
          "confidence": "read"
        },
        {
          "at": "2D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EID",
      "active": "high",
      "pins": [
        {
          "at": "2B.5",
          "confidence": "read"
        },
        {
          "at": "2D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LINT",
      "active": "high",
      "pins": [
        {
          "at": "2B.14",
          "confidence": "read"
        },
        {
          "at": "2B.12",
          "confidence": "read"
        },
        {
          "at": "2D.13",
          "confidence": "read"
        },
        {
          "at": "2C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EINT",
      "active": "high",
      "pins": [
        {
          "at": "2B.11",
          "confidence": "read"
        },
        {
          "at": "2B.9",
          "confidence": "read"
        },
        {
          "at": "2C.13",
          "confidence": "read"
        },
        {
          "at": "2D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENT",
      "active": "low",
      "printed": "IDENT~",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "2B.1",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_2",
      "active": "none",
      "pins": [
        {
          "at": "4B.2",
          "confidence": "read"
        },
        {
          "at": "4B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_4",
      "active": "none",
      "pins": [
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "2D.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_12",
      "active": "none",
      "pins": [
        {
          "at": "2C.12",
          "confidence": "read"
        },
        {
          "at": "2D.14",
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
          "at": "2D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LGR",
      "active": "high",
      "pins": [
        {
          "at": "4D.2",
          "confidence": "read"
        },
        {
          "at": "4C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EGR",
      "active": "high",
      "pins": [
        {
          "at": "4D.5",
          "confidence": "read"
        },
        {
          "at": "4C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LRQ",
      "active": "high",
      "pins": [
        {
          "at": "4D.14",
          "confidence": "read"
        },
        {
          "at": "4D.12",
          "confidence": "read"
        },
        {
          "at": "4C.13",
          "confidence": "read"
        },
        {
          "at": "2C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ERQ",
      "active": "high",
      "pins": [
        {
          "at": "4D.11",
          "confidence": "read"
        },
        {
          "at": "4D.9",
          "confidence": "read"
        },
        {
          "at": "2C.3",
          "confidence": "read"
        },
        {
          "at": "4C.11",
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
          "at": "4D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EREQ",
      "active": "high",
      "pins": [
        {
          "at": "4B.5",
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
          "at": "4D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LGRANT",
      "active": "high",
      "pins": [
        {
          "at": "4D.4",
          "confidence": "read"
        },
        {
          "at": "4B.9",
          "confidence": "read"
        },
        {
          "at": "6C.9",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        },
        {
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "8C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LGRANT",
      "active": "low",
      "printed": "LGRANT~",
      "pins": [
        {
          "at": "4B.8",
          "confidence": "read"
        },
        {
          "at": "P.27",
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
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "4D.1",
          "confidence": "read"
        },
        {
          "at": "4B.13",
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
          "at": "4B.11",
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
          "at": "4C.15",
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
          "at": "4C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_6",
      "active": "none",
      "pins": [
        {
          "at": "2C.6",
          "confidence": "read"
        },
        {
          "at": "4C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA10",
      "active": "high",
      "pins": [
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "6A.3",
          "confidence": "read"
        },
        {
          "at": "6D.4",
          "confidence": "read"
        },
        {
          "at": "6D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA10",
      "active": "low",
      "printed": "LA10~",
      "pins": [
        {
          "at": "6A.4",
          "confidence": "read"
        },
        {
          "at": "6D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EAE",
      "active": "low",
      "printed": "EAE~",
      "pins": [
        {
          "at": "10C.6",
          "confidence": "read"
        },
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "10C.10",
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
          "at": "6C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_8",
      "active": "none",
      "pins": [
        {
          "at": "6C.8",
          "confidence": "read"
        },
        {
          "at": "10C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MAE",
      "active": "high",
      "pins": [
        {
          "at": "10C.8",
          "confidence": "read"
        },
        {
          "at": "P.48",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BDE",
      "active": "low",
      "printed": "BDE~",
      "pins": [
        {
          "at": "4A.11",
          "confidence": "read"
        },
        {
          "at": "P.36",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19C_2",
      "active": "none",
      "pins": [
        {
          "at": "R-19C-1.2",
          "confidence": "read"
        },
        {
          "at": "C-19C-1.1",
          "confidence": "read"
        },
        {
          "at": "19C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EDE",
      "active": "low",
      "printed": "EDE~",
      "pins": [
        {
          "at": "19C.7",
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
          "at": "10D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6D_8",
      "active": "none",
      "pins": [
        {
          "at": "6D.8",
          "confidence": "read"
        },
        {
          "at": "10D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IOXE",
      "active": "low",
      "printed": "IOXE~",
      "pins": [
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "10D.2",
          "confidence": "read"
        },
        {
          "at": "10D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LIOXE",
      "active": "high",
      "pins": [
        {
          "at": "10D.1",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BIDENT",
      "active": "low",
      "printed": "BIDENT~",
      "pins": [
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BGRANT",
      "active": "low",
      "printed": "BGRANT~",
      "pins": [
        {
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BIOXE",
      "active": "low",
      "printed": "BIOXE~",
      "pins": [
        {
          "at": "4A.8",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BDRY",
      "active": "low",
      "printed": "BDRY~",
      "pins": [
        {
          "at": "10C.11",
          "confidence": "read"
        },
        {
          "at": "P.50",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BMCL",
      "active": "low",
      "printed": "BMCL~",
      "pins": [
        {
          "at": "10C.3",
          "confidence": "read"
        },
        {
          "at": "P.54",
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
          "at": "8D.6",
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
          "at": "8D.10",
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
          "at": "12D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_10",
      "active": "none",
      "pins": [
        {
          "at": "12D.10",
          "confidence": "read"
        },
        {
          "at": "8D.12",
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
          "at": "12D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_2",
      "active": "none",
      "pins": [
        {
          "at": "12D.2",
          "confidence": "read"
        },
        {
          "at": "8D.15",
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
          "at": "8D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_5",
      "active": "none",
      "pins": [
        {
          "at": "8D.5",
          "confidence": "read"
        },
        {
          "at": "12D.9",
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
      "name": "R-12D-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-12D-1.2",
          "confidence": "read"
        },
        {
          "at": "L-12D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_11",
      "active": "none",
      "pins": [
        {
          "at": "8D.11",
          "confidence": "read"
        },
        {
          "at": "12D.5",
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
          "at": "R-12D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-12D-2_2",
      "active": "none",
      "pins": [
        {
          "at": "R-12D-2.2",
          "confidence": "read"
        },
        {
          "at": "L-12D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_13",
      "active": "none",
      "pins": [
        {
          "at": "8D.13",
          "confidence": "read"
        },
        {
          "at": "12D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_4",
      "active": "none",
      "pins": [
        {
          "at": "12D.4",
          "confidence": "read"
        },
        {
          "at": "R-12D-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-12D-3_2",
      "active": "none",
      "pins": [
        {
          "at": "R-12D-3.2",
          "confidence": "read"
        },
        {
          "at": "L-12D-3.1",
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
          "at": "12D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_12",
      "active": "none",
      "pins": [
        {
          "at": "12D.12",
          "confidence": "read"
        },
        {
          "at": "R-12D-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-12D-4_2",
      "active": "none",
      "pins": [
        {
          "at": "R-12D-4.2",
          "confidence": "read"
        },
        {
          "at": "L-12D-4.1",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1019",
    "partNumber": "322018",
    "title": "Rack Control 1",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Rack control 1. A lot of modifications are implemented on the PCB I. Started nicely but ends up with a mess.",
    "printVersion": "IV",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "I",
        "eco": "4"
      },
      {
        "print": "II",
        "eco": "3"
      },
      {
        "print": "IV",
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
    "leds": [
      {
        "id": "Input",
        "color": "red",
        "text": "Input (red) -"
      },
      {
        "id": "Ident",
        "color": "red",
        "text": "Ident (red) -"
      },
      {
        "id": "Grant",
        "color": "red",
        "text": "Grant (red) -"
      },
      {
        "id": "Connect",
        "color": "red",
        "text": "Connect (red) -"
      }
    ],
    "switches": [
      {
        "text": "Configuration (position D16), binary value (missing entries are illegal) SW1 SW2 SW3 SW4EBLCSW5BBLCSW6ERRSW7CBSW8CE"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322018.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322018.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322018.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322018.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322018.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322018.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322018.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322018.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322018.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322018.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322018.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322018.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322018.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322018.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1019-rack-control-1-files/sources/2A19-p23.png",
      "title": "2A19 RACK CONTROL 1 (book page 23)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 23,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "RACK CONTROL 1",
      "source": 1,
      "sheetNumber": "2A19"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2315,
      "y": 823,
      "width": 90,
      "height": 354,
      "kind": "chip",
      "ref": "4D",
      "by": "tool",
      "score": 0.813
    },
    {
      "source": 1,
      "x": 2732,
      "y": 810,
      "width": 90,
      "height": 355,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0.423
    },
    {
      "source": 1,
      "x": 2315,
      "y": 140,
      "width": 93,
      "height": 358,
      "kind": "chip",
      "ref": "2B",
      "by": "tool",
      "score": 0.685
    },
    {
      "source": 1,
      "x": 2733,
      "y": 127,
      "width": 89,
      "height": 353,
      "kind": "chip",
      "ref": "2D",
      "by": "tool",
      "score": 0.508
    },
    {
      "source": 1,
      "x": 3172,
      "y": 1122,
      "width": 95,
      "height": 291,
      "kind": "chip",
      "ref": "19C",
      "by": "tool",
      "score": 0.386
    },
    {
      "source": 1,
      "x": 2021,
      "y": 230,
      "width": 88,
      "height": 297,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.606
    },
    {
      "source": 1,
      "x": 2050,
      "y": 1470,
      "width": 60,
      "height": 121,
      "kind": "gate",
      "ref": "6D",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.444
    },
    {
      "source": 1,
      "x": 2050,
      "y": 1649,
      "width": 60,
      "height": 121,
      "kind": "gate",
      "ref": "6D",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.635
    },
    {
      "source": 1,
      "x": 2165,
      "y": 275,
      "width": 32,
      "height": 56,
      "kind": "gate",
      "ref": "2C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.327
    },
    {
      "source": 1,
      "x": 2642,
      "y": 985,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "ref": "2C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.652
    },
    {
      "source": 1,
      "x": 2165,
      "y": 427,
      "width": 33,
      "height": 53,
      "kind": "gate",
      "ref": "2C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.793
    },
    {
      "source": 1,
      "x": 2612,
      "y": 1120,
      "width": 31,
      "height": 55,
      "kind": "gate",
      "ref": "2C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.771
    },
    {
      "source": 1,
      "x": 2643,
      "y": 305,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "ref": "2C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.687
    },
    {
      "source": 1,
      "x": 2613,
      "y": 439,
      "width": 32,
      "height": 59,
      "kind": "gate",
      "ref": "2C",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.727
    },
    {
      "source": 1,
      "x": 2820,
      "y": 1883,
      "width": 35,
      "height": 57,
      "kind": "gate",
      "ref": "12C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 1811,
      "y": 779,
      "width": 30,
      "height": 63,
      "kind": "gate",
      "ref": "12C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.676
    },
    {
      "source": 1,
      "x": 1519,
      "y": 2150,
      "width": 31,
      "height": 47,
      "kind": "gate",
      "ref": "12C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.694
    },
    {
      "source": 1,
      "x": 3031,
      "y": 1701,
      "width": 32,
      "height": 57,
      "kind": "gate",
      "ref": "12D",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.346
    },
    {
      "source": 1,
      "x": 3031,
      "y": 1795,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "ref": "12D",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.708
    },
    {
      "source": 1,
      "x": 3031,
      "y": 1530,
      "width": 32,
      "height": 53,
      "kind": "gate",
      "ref": "12D",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.772
    },
    {
      "source": 1,
      "x": 2792,
      "y": 1799,
      "width": 33,
      "height": 53,
      "kind": "gate",
      "ref": "12D",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.766
    },
    {
      "source": 1,
      "x": 3031,
      "y": 1623,
      "width": 32,
      "height": 45,
      "kind": "gate",
      "ref": "12D",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.769
    },
    {
      "source": 1,
      "x": 2792,
      "y": 1710,
      "width": 33,
      "height": 50,
      "kind": "gate",
      "ref": "12D",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.693
    },
    {
      "source": 1,
      "x": 1337,
      "y": 470,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "ref": "16A",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.483
    },
    {
      "source": 1,
      "x": 1337,
      "y": 681,
      "width": 61,
      "height": 119,
      "kind": "gate",
      "ref": "16A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.37
    },
    {
      "source": 1,
      "x": 1429,
      "y": 2147,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "6C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.334
    },
    {
      "source": 1,
      "x": 1340,
      "y": 2105,
      "width": 31,
      "height": 56,
      "kind": "gate",
      "ref": "6C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.806
    },
    {
      "source": 1,
      "x": 1340,
      "y": 2193,
      "width": 31,
      "height": 57,
      "kind": "gate",
      "ref": "6C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.76
    },
    {
      "source": 1,
      "x": 1960,
      "y": 869,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "ref": "6C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.767
    },
    {
      "source": 1,
      "x": 1457,
      "y": 1697,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "ref": "8A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.508
    },
    {
      "source": 1,
      "x": 1455,
      "y": 1107,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "ref": "8A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.579
    },
    {
      "source": 1,
      "x": 1457,
      "y": 1817,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "ref": "8A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.678
    },
    {
      "source": 1,
      "x": 1456,
      "y": 1227,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "ref": "8A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.544
    },
    {
      "source": 1,
      "x": 1337,
      "y": 263,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "ref": "14C",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.42
    },
    {
      "source": 1,
      "x": 622,
      "y": 1957,
      "width": 61,
      "height": 118,
      "kind": "gate",
      "ref": "16B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.583
    },
    {
      "source": 1,
      "x": 626,
      "y": 2164,
      "width": 59,
      "height": 120,
      "kind": "gate",
      "ref": "16B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.538
    },
    {
      "source": 1,
      "x": 797,
      "y": 937,
      "width": 29,
      "height": 60,
      "kind": "gate",
      "ref": "10B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.311
    },
    {
      "source": 1,
      "x": 798,
      "y": 1348,
      "width": 29,
      "height": 56,
      "kind": "gate",
      "ref": "10B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.466
    },
    {
      "source": 1,
      "x": 797,
      "y": 1142,
      "width": 29,
      "height": 58,
      "kind": "gate",
      "ref": "10B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.588
    },
    {
      "source": 1,
      "x": 797,
      "y": 728,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "ref": "10B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.774
    },
    {
      "source": 1,
      "x": 2701,
      "y": 1792,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "10D",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.764
    },
    {
      "source": 1,
      "x": 2197,
      "y": 1488,
      "width": 30,
      "height": 57,
      "kind": "gate",
      "ref": "10D",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.778
    },
    {
      "source": 1,
      "x": 2701,
      "y": 1707,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "ref": "10D",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.824
    },
    {
      "source": 1,
      "x": 2197,
      "y": 1663,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "ref": "10D",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.782
    },
    {
      "source": 1,
      "x": 799,
      "y": 1762,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "ref": "10A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.499
    },
    {
      "source": 1,
      "x": 797,
      "y": 522,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "ref": "10A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.742
    },
    {
      "source": 1,
      "x": 797,
      "y": 314,
      "width": 28,
      "height": 60,
      "kind": "gate",
      "ref": "10A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.686
    },
    {
      "source": 1,
      "x": 798,
      "y": 1554,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "ref": "10A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.535
    },
    {
      "source": 1,
      "x": 2143,
      "y": 1980,
      "width": 43,
      "height": 60,
      "kind": "gate",
      "ref": "4A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.378
    },
    {
      "source": 1,
      "x": 2143,
      "y": 2068,
      "width": 43,
      "height": 59,
      "kind": "gate",
      "ref": "4A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.409
    },
    {
      "source": 1,
      "x": 2143,
      "y": 1890,
      "width": 43,
      "height": 59,
      "kind": "gate",
      "ref": "4A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.429
    },
    {
      "source": 1,
      "x": 1872,
      "y": 1324,
      "width": 43,
      "height": 61,
      "kind": "gate",
      "ref": "4A",
      "gate": 4,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1871,
      "y": 943,
      "width": 30,
      "height": 57,
      "kind": "gate",
      "ref": "8C",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.445
    },
    {
      "source": 1,
      "x": 2792,
      "y": 1619,
      "width": 33,
      "height": 53,
      "kind": "gate",
      "ref": "8C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.609
    },
    {
      "source": 1,
      "x": 2792,
      "y": 1530,
      "width": 33,
      "height": 50,
      "kind": "gate",
      "ref": "8C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.464
    },
    {
      "source": 1,
      "x": 2167,
      "y": 1032,
      "width": 30,
      "height": 57,
      "kind": "gate",
      "ref": "8C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.655
    },
    {
      "source": 1,
      "x": 1337,
      "y": 1713,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "ref": "6A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.651
    },
    {
      "source": 1,
      "x": 1337,
      "y": 1840,
      "width": 33,
      "height": 53,
      "kind": "gate",
      "ref": "6A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.648
    },
    {
      "source": 1,
      "x": 1337,
      "y": 1123,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "ref": "6A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.586
    },
    {
      "source": 1,
      "x": 1337,
      "y": 1242,
      "width": 32,
      "height": 55,
      "kind": "gate",
      "ref": "6A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.672
    },
    {
      "source": 1,
      "x": 2880,
      "y": 731,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "ref": "6A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.691
    },
    {
      "source": 1,
      "x": 1457,
      "y": 1580,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "ref": "8B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.587
    },
    {
      "source": 1,
      "x": 1456,
      "y": 1465,
      "width": 32,
      "height": 55,
      "kind": "gate",
      "ref": "8B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.615
    },
    {
      "source": 1,
      "x": 1456,
      "y": 1347,
      "width": 32,
      "height": 54,
      "kind": "gate",
      "ref": "8B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.729
    },
    {
      "source": 1,
      "x": 1457,
      "y": 1939,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "ref": "8B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.745
    },
    {
      "source": 1,
      "x": 1337,
      "y": 1597,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "ref": "6B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.642
    },
    {
      "source": 1,
      "x": 1333,
      "y": 145,
      "width": 31,
      "height": 57,
      "kind": "gate",
      "ref": "6B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.604
    },
    {
      "source": 1,
      "x": 1337,
      "y": 1475,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "ref": "6B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.651
    },
    {
      "source": 1,
      "x": 1693,
      "y": 143,
      "width": 32,
      "height": 55,
      "kind": "gate",
      "ref": "6B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.633
    },
    {
      "source": 1,
      "x": 1337,
      "y": 1360,
      "width": 32,
      "height": 53,
      "kind": "gate",
      "ref": "6B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.588
    },
    {
      "source": 1,
      "x": 1337,
      "y": 1960,
      "width": 33,
      "height": 57,
      "kind": "gate",
      "ref": "6B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.654
    },
    {
      "source": 1,
      "x": 2672,
      "y": 588,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "ref": "4B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.729
    },
    {
      "source": 1,
      "x": 2554,
      "y": 588,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "ref": "4B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.676
    },
    {
      "source": 1,
      "x": 2466,
      "y": 765,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "4B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.752
    },
    {
      "source": 1,
      "x": 2167,
      "y": 1119,
      "width": 30,
      "height": 57,
      "kind": "gate",
      "ref": "4B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.699
    },
    {
      "source": 1,
      "x": 2552,
      "y": 1264,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "ref": "4B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.699
    },
    {
      "source": 1,
      "x": 2672,
      "y": 1264,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "ref": "4B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.694
    },
    {
      "source": 1,
      "x": 2881,
      "y": 1352,
      "width": 90,
      "height": 533,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1989,
      "y": 764,
      "width": 42,
      "height": 61,
      "kind": "gate",
      "ref": "10C",
      "gate": 1,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2077,
      "y": 854,
      "width": 43,
      "height": 61,
      "kind": "gate",
      "ref": "10C",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2143,
      "y": 2157,
      "width": 43,
      "height": 60,
      "kind": "gate",
      "ref": "10C",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2143,
      "y": 2250,
      "width": 43,
      "height": 57,
      "kind": "gate",
      "ref": "10C",
      "gate": 4,
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 23,
        "sheetNumber": "2A19",
        "revision": "1019/IV",
        "title": "RACK CONTROL 1",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322018-1.jpg",
        "catalogueFile": "322018/322018-Component Side - PCB Version I.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322018-2.jpg",
        "catalogueFile": "322018/322018-Solder Side - PCB Version I.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322018-3.jpg",
        "catalogueFile": "322018/322018-Component Side - PCB Version II.jpg",
        "side": "component",
        "version": "II",
        "caption": "Component side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322018-4.jpg",
        "catalogueFile": "322018/322018-Solder Side - PCB Version II.jpg",
        "side": "solder",
        "version": "II",
        "caption": "Solder side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322018-5.jpg",
        "catalogueFile": "322018/322018-Component Side - PCB Version IV.jpg",
        "side": "component",
        "version": "IV",
        "caption": "Component side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322018-6.jpg",
        "catalogueFile": "322018/322018-Solder Side - PCB Version IV.jpg",
        "side": "solder",
        "version": "IV",
        "caption": "Solder side, PCB version IV"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322018.html",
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
      "x": 2315,
      "y": 823,
      "width": 90,
      "height": 354,
      "kind": "chip",
      "code": "4D",
      "type": "74S157",
      "readBy": "a person, 2026-12-24",
      "score": 0.813,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S157 (4 pk in the parts list: 2B, 2D, 4D, 4C)",
      "found": {
        "x": 2313,
        "y": 732,
        "width": 90,
        "height": 547
      }
    },
    {
      "source": 1,
      "x": 2732,
      "y": 810,
      "width": 90,
      "height": 355,
      "kind": "chip",
      "code": "4C",
      "type": "74S157",
      "score": 0.423,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S157 (4 pk in the parts list: 2B, 2D, 4D, 4C)",
      "found": {
        "x": 2732,
        "y": 750,
        "width": 85,
        "height": 481
      }
    },
    {
      "source": 1,
      "x": 2315,
      "y": 140,
      "width": 93,
      "height": 358,
      "kind": "chip",
      "code": "2B",
      "type": "74S157",
      "readBy": "a person, 2026-12-24",
      "score": 0.685,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S157 (4 pk in the parts list: 2B, 2D, 4D, 4C)",
      "found": {
        "x": 2315,
        "y": 103,
        "width": 93,
        "height": 430
      }
    },
    {
      "source": 1,
      "x": 2733,
      "y": 127,
      "width": 89,
      "height": 353,
      "kind": "chip",
      "code": "2D",
      "type": "74S157",
      "readBy": "a person, 2026-12-24",
      "score": 0.508,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S157 (4 pk in the parts list: 2B, 2D, 4D, 4C)",
      "found": {
        "x": 2734,
        "y": 85,
        "width": 88,
        "height": 394
      }
    },
    {
      "source": 1,
      "x": 3172,
      "y": 1122,
      "width": 95,
      "height": 291,
      "kind": "chip",
      "code": "19C",
      "type": "74153",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74153 (2 pk in the parts list: 2A, 19C)",
      "found": {
        "x": 3168,
        "y": 1099,
        "width": 101,
        "height": 327
      }
    },
    {
      "source": 1,
      "x": 2021,
      "y": 230,
      "width": 88,
      "height": 297,
      "kind": "chip",
      "code": "2A",
      "type": "74153",
      "readBy": "a person, 2026-12-24",
      "score": 0.606,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74153 (2 pk in the parts list: 2A, 19C)",
      "found": {
        "x": 2022,
        "y": 213,
        "width": 81,
        "height": 307
      }
    },
    {
      "source": 1,
      "x": 2731,
      "y": 127,
      "width": 93,
      "height": 207,
      "kind": "gate",
      "gate": "other",
      "code": "2D",
      "type": "74S157",
      "readBy": "carried from chip box 4 at 2D, settled by a person",
      "score": 0.377,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "not a gate: the upper part of the chip 2D (74S157), which has its own chip box"
    },
    {
      "source": 1,
      "x": 2724,
      "y": 811,
      "width": 92,
      "height": 190,
      "kind": "gate",
      "gate": "other",
      "code": "4C",
      "type": "74S157",
      "readBy": "carried from chip box 2 at 4C, settled by a person",
      "score": 0.423,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "not a gate: the upper part of the chip 4C (74S157), which has its own chip box"
    },
    {
      "source": 1,
      "x": 2882,
      "y": 1365,
      "width": 88,
      "height": 171,
      "kind": "gate",
      "gate": "other",
      "score": 0.706,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "not a gate: the upper part of the chip 8D (74118), which has its own chip box"
    },
    {
      "source": 1,
      "x": 2050,
      "y": 1470,
      "width": 60,
      "height": 121,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "6D",
      "type": "7450",
      "readBy": "a person, 2026-12-24",
      "score": 0.444,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR gate, two 2-input AND parts: 7450 (1 pk in the parts list: 6D)",
      "found": {
        "x": 2043,
        "y": 1444,
        "width": 70,
        "height": 156
      }
    },
    {
      "source": 1,
      "x": 617,
      "y": 478,
      "width": 60,
      "height": 119,
      "kind": "gate",
      "gate": "buffer",
      "code": "14A",
      "readBy": "a person, 2026-12-24",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8820A line receiver (4 pk in the parts list: 14A, 14B, 12B, 12A); the chip catalogue has 8820 but no 8820A file, so the type is left empty",
      "found": {
        "x": 620,
        "y": 495,
        "width": 60,
        "height": 93
      }
    },
    {
      "source": 1,
      "x": 617,
      "y": 685,
      "width": 60,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "14B",
      "score": 0.337,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8820A line receiver (4 pk in the parts list: 14A, 14B, 12B, 12A); the chip catalogue has 8820 but no 8820A file, so the type is left empty",
      "found": {
        "x": 621,
        "y": 700,
        "width": 63,
        "height": 83
      }
    },
    {
      "source": 1,
      "x": 619,
      "y": 1101,
      "width": 61,
      "height": 116,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "score": 0.358,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8820A line receiver (4 pk in the parts list: 14A, 14B, 12B, 12A); the chip catalogue has 8820 but no 8820A file, so the type is left empty",
      "found": {
        "x": 621,
        "y": 1113,
        "width": 64,
        "height": 81
      }
    },
    {
      "source": 1,
      "x": 619,
      "y": 1305,
      "width": 61,
      "height": 116,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "score": 0.363,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8820A line receiver (4 pk in the parts list: 14A, 14B, 12B, 12A); the chip catalogue has 8820 but no 8820A file, so the type is left empty",
      "found": {
        "x": 623,
        "y": 1324,
        "width": 61,
        "height": 84
      }
    },
    {
      "source": 1,
      "x": 620,
      "y": 1513,
      "width": 60,
      "height": 115,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "score": 0.319,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8820A line receiver (4 pk in the parts list: 14A, 14B, 12B, 12A); the chip catalogue has 8820 but no 8820A file, so the type is left empty",
      "found": {
        "x": 623,
        "y": 1529,
        "width": 60,
        "height": 81
      }
    },
    {
      "source": 1,
      "x": 619,
      "y": 893,
      "width": 61,
      "height": 119,
      "kind": "gate",
      "gate": "not",
      "code": "14B",
      "readBy": "a person, 2026-12-24",
      "score": 0.374,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8820A line receiver (4 pk in the parts list: 14A, 14B, 12B, 12A); the chip catalogue has 8820 but no 8820A file, so the type is left empty",
      "found": {
        "x": 623,
        "y": 913,
        "width": 60,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 620,
      "y": 1718,
      "width": 60,
      "height": 119,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "readBy": "a person, 2026-12-24",
      "score": 0.415,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8820A line receiver (4 pk in the parts list: 14A, 14B, 12B, 12A); the chip catalogue has 8820 but no 8820A file, so the type is left empty",
      "found": {
        "x": 624,
        "y": 1745,
        "width": 59,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2165,
      "y": 275,
      "width": 32,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "2C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 2159,
        "y": 250,
        "width": 45,
        "height": 81
      }
    },
    {
      "source": 1,
      "x": 2820,
      "y": 1883,
      "width": 35,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 2814,
        "y": 1860,
        "width": 46,
        "height": 77
      }
    },
    {
      "source": 1,
      "x": 3031,
      "y": 1701,
      "width": 32,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "12D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.346,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 3025,
        "y": 1687,
        "width": 48,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 1337,
      "y": 470,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "gate": "buffer",
      "code": "16A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.483,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, one input and both outputs (3 pk in the parts list: 14C, 16A, 16B)",
      "found": {
        "x": 1334,
        "y": 476,
        "width": 55,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1429,
      "y": 2147,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.334,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 1416,
        "y": 2133,
        "width": 38,
        "height": 83
      }
    },
    {
      "source": 1,
      "x": 1457,
      "y": 1697,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.508,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 1455,
        "y": 1691,
        "width": 38,
        "height": 78
      }
    },
    {
      "source": 1,
      "x": 623,
      "y": 1716,
      "width": 56,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "type": "74153",
      "readBy": "carried from chip box 6 at 2A, settled by a person",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the upper triangle of the line receiver 12A, which has its own box"
    },
    {
      "source": 1,
      "x": 1337,
      "y": 263,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "gate": "buffer",
      "code": "14C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.42,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, one input and both outputs (3 pk in the parts list: 14C, 16A, 16B)",
      "found": {
        "x": 1336,
        "y": 265,
        "width": 51,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2050,
      "y": 1649,
      "width": 60,
      "height": 121,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "6D",
      "type": "7450",
      "readBy": "a person, 2026-12-24",
      "score": 0.635,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR gate, two 2-input AND parts: 7450 (1 pk in the parts list: 6D)",
      "found": {
        "x": 2051,
        "y": 1682,
        "width": 38,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 622,
      "y": 1957,
      "width": 61,
      "height": 118,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.583,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, one input and both outputs (3 pk in the parts list: 14C, 16A, 16B)",
      "found": {
        "x": 623,
        "y": 1958,
        "width": 47,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 626,
      "y": 2164,
      "width": 59,
      "height": 120,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.538,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, one input and both outputs (3 pk in the parts list: 14C, 16A, 16B)",
      "found": {
        "x": 626,
        "y": 2167,
        "width": 47,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1355,
      "y": 320,
      "width": 45,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "score": 0.354,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the lower triangle of the line driver 14C, which has its own box"
    },
    {
      "source": 1,
      "x": 1455,
      "y": 1107,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.579,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 1455,
        "y": 1104,
        "width": 37,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 1337,
      "y": 681,
      "width": 61,
      "height": 119,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.37,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, one input and both outputs (3 pk in the parts list: 14C, 16A, 16B)",
      "found": {
        "x": 1338,
        "y": 684,
        "width": 48,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 797,
      "y": 937,
      "width": 29,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 782,
        "y": 936,
        "width": 40,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2701,
      "y": 1792,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.764,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 10D)",
      "found": {
        "x": 2701,
        "y": 1791,
        "width": 34,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 798,
      "y": 1348,
      "width": 29,
      "height": 56,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.466,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 794,
        "y": 1345,
        "width": 40,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2197,
      "y": 1488,
      "width": 30,
      "height": 57,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.778,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 10D)",
      "found": {
        "x": 2195,
        "y": 1482,
        "width": 35,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2701,
      "y": 1707,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.824,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 10D)",
      "found": {
        "x": 2700,
        "y": 1706,
        "width": 36,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 797,
      "y": 1142,
      "width": 29,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.588,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 794,
        "y": 1142,
        "width": 39,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2197,
      "y": 1663,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.782,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 10D)",
      "found": {
        "x": 2195,
        "y": 1663,
        "width": 36,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 799,
      "y": 1762,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.499,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 796,
        "y": 1765,
        "width": 38,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2143,
      "y": 1980,
      "width": 43,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.378,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input box with a pointed end: 7437 NAND buffer (2 pk in the parts list: 10C, 4A)",
      "found": {
        "x": 2137,
        "y": 1981,
        "width": 49,
        "height": 44
      }
    },
    {
      "source": 1,
      "x": 1871,
      "y": 943,
      "width": 30,
      "height": 57,
      "kind": "gate",
      "gate": "and",
      "code": "8C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.445,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7400 NAND with both inputs 12 and 13 tied, drawn with the inverter triangle (6 pk 7400 in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 1862,
        "y": 949,
        "width": 47,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 1337,
      "y": 1713,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.651,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter with the Schmitt edges: 7414 (2 pk in the parts list: 6A, 6B)",
      "found": {
        "x": 1338,
        "y": 1713,
        "width": 33,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 797,
      "y": 522,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.742,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 795,
        "y": 522,
        "width": 37,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1457,
      "y": 1580,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.587,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 1457,
        "y": 1578,
        "width": 33,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1457,
      "y": 1817,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.678,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 1457,
        "y": 1815,
        "width": 33,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 797,
      "y": 728,
      "width": 29,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.774,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 796,
        "y": 729,
        "width": 34,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1456,
      "y": 1227,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.544,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 1456,
        "y": 1228,
        "width": 34,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 3031,
      "y": 1795,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "12D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.708,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 3030,
        "y": 1795,
        "width": 33,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 797,
      "y": 314,
      "width": 28,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.686,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 796,
        "y": 313,
        "width": 34,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1337,
      "y": 1597,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.642,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter with the Schmitt edges: 7414 (2 pk in the parts list: 6A, 6B)",
      "found": {
        "x": 1338,
        "y": 1596,
        "width": 33,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1333,
      "y": 145,
      "width": 31,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.604,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter with the Schmitt edges: 7414 (2 pk in the parts list: 6A, 6B)",
      "found": {
        "x": 1333,
        "y": 145,
        "width": 34,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2672,
      "y": 588,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.729,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 2673,
        "y": 590,
        "width": 35,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2554,
      "y": 588,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.676,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 2555,
        "y": 587,
        "width": 32,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1337,
      "y": 1840,
      "width": 33,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.648,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter with the Schmitt edges: 7414 (2 pk in the parts list: 6A, 6B)",
      "found": {
        "x": 1336,
        "y": 1840,
        "width": 42,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 649,
      "y": 2223,
      "width": 42,
      "height": 46,
      "kind": "gate",
      "gate": "not",
      "score": 0.544,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the lower triangle of the line driver 16B, which has its own box"
    },
    {
      "source": 1,
      "x": 2143,
      "y": 2068,
      "width": 43,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.409,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input box with a pointed end: 7437 NAND buffer (2 pk in the parts list: 10C, 4A)",
      "found": {
        "x": 2139,
        "y": 2074,
        "width": 47,
        "height": 41
      }
    },
    {
      "source": 1,
      "x": 3031,
      "y": 1530,
      "width": 32,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "12D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.772,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 3031,
        "y": 1532,
        "width": 37,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1337,
      "y": 1123,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.586,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter with the Schmitt edges: 7414 (2 pk in the parts list: 6A, 6B)",
      "found": {
        "x": 1338,
        "y": 1125,
        "width": 33,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1337,
      "y": 1475,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.651,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter with the Schmitt edges: 7414 (2 pk in the parts list: 6A, 6B)",
      "found": {
        "x": 1337,
        "y": 1478,
        "width": 34,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1337,
      "y": 1242,
      "width": 32,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.672,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter with the Schmitt edges: 7414 (2 pk in the parts list: 6A, 6B)",
      "found": {
        "x": 1337,
        "y": 1243,
        "width": 35,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2792,
      "y": 1799,
      "width": 33,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "12D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.766,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 2792,
        "y": 1799,
        "width": 35,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2642,
      "y": 985,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "2C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.652,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 2641,
        "y": 992,
        "width": 41,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 2143,
      "y": 1890,
      "width": 43,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "4A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.429,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input box with a pointed end: 7437 NAND buffer (2 pk in the parts list: 10C, 4A)",
      "found": {
        "x": 2139,
        "y": 1898,
        "width": 41,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 1811,
      "y": 779,
      "width": 30,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.676,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 1811,
        "y": 784,
        "width": 36,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 2466,
      "y": 765,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.752,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 2463,
        "y": 770,
        "width": 38,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 3031,
      "y": 1623,
      "width": 32,
      "height": 45,
      "kind": "gate",
      "gate": "not",
      "code": "12D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.769,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 3029,
        "y": 1623,
        "width": 40,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 2792,
      "y": 1710,
      "width": 33,
      "height": 50,
      "kind": "gate",
      "gate": "not",
      "code": "12D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.693,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 2792,
        "y": 1710,
        "width": 36,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2165,
      "y": 427,
      "width": 33,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "2C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.793,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 2165,
        "y": 431,
        "width": 39,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 2167,
      "y": 1119,
      "width": 30,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.699,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 2166,
        "y": 1123,
        "width": 38,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 1693,
      "y": 143,
      "width": 32,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.633,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter with the Schmitt edges: 7414 (2 pk in the parts list: 6A, 6B)",
      "found": {
        "x": 1692,
        "y": 145,
        "width": 35,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 2792,
      "y": 1619,
      "width": 33,
      "height": 53,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.609,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 2792,
        "y": 1621,
        "width": 35,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 2612,
      "y": 1120,
      "width": 31,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "2C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.771,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 2612,
        "y": 1122,
        "width": 37,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 2880,
      "y": 731,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.691,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter with the Schmitt edges: 7414 (2 pk in the parts list: 6A, 6B)",
      "found": {
        "x": 2881,
        "y": 736,
        "width": 34,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1337,
      "y": 1360,
      "width": 32,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.588,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter with the Schmitt edges: 7414 (2 pk in the parts list: 6A, 6B)",
      "found": {
        "x": 1338,
        "y": 1361,
        "width": 34,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1456,
      "y": 1465,
      "width": 32,
      "height": 55,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.615,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 1456,
        "y": 1464,
        "width": 33,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2792,
      "y": 1530,
      "width": 33,
      "height": 50,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.464,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 2792,
        "y": 1529,
        "width": 34,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 2643,
      "y": 305,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "2C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.687,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 2643,
        "y": 310,
        "width": 36,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 2613,
      "y": 439,
      "width": 32,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "2C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.727,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 2613,
        "y": 442,
        "width": 35,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 1456,
      "y": 1347,
      "width": 32,
      "height": 54,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.729,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 1458,
        "y": 1347,
        "width": 31,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2552,
      "y": 1264,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.699,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 2553,
        "y": 1269,
        "width": 34,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1340,
      "y": 2105,
      "width": 31,
      "height": 56,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.806,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 1341,
        "y": 2107,
        "width": 32,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2672,
      "y": 1264,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.694,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 2672,
        "y": 1270,
        "width": 35,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 798,
      "y": 1554,
      "width": 29,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.535,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 796,
        "y": 1562,
        "width": 35,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 1519,
      "y": 2150,
      "width": 31,
      "height": 47,
      "kind": "gate",
      "gate": "not",
      "code": "12C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.694,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 2C, 4B, 12C, 12D)",
      "found": {
        "x": 1518,
        "y": 2153,
        "width": 39,
        "height": 43
      }
    },
    {
      "source": 1,
      "x": 1337,
      "y": 1960,
      "width": 33,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter with the Schmitt edges: 7414 (2 pk in the parts list: 6A, 6B)",
      "found": {
        "x": 1339,
        "y": 1960,
        "width": 37,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 1340,
      "y": 2193,
      "width": 31,
      "height": 57,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.76,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 1339,
        "y": 2194,
        "width": 30,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1457,
      "y": 1939,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "8B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.745,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 1458,
        "y": 1940,
        "width": 30,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1360,
      "y": 742,
      "width": 37,
      "height": 41,
      "kind": "gate",
      "gate": "not",
      "score": 0.462,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the lower triangle of the line driver 16A, which has its own box"
    },
    {
      "source": 1,
      "x": 2167,
      "y": 1032,
      "width": 30,
      "height": 57,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.655,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 2169,
        "y": 1039,
        "width": 31,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 648,
      "y": 2020,
      "width": 36,
      "height": 37,
      "kind": "gate",
      "gate": "not",
      "score": 0.537,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the lower triangle of the line driver 16B, which has its own box"
    },
    {
      "source": 1,
      "x": 1960,
      "y": 869,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.767,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (6 pk in the parts list: 10A, 10B, 8A, 8B, 6C, 8C)",
      "found": {
        "x": 1962,
        "y": 871,
        "width": 27,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 2881,
      "y": 1352,
      "width": 90,
      "height": 533,
      "kind": "chip",
      "code": "8D",
      "type": "74118",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "written 74118 (1 pk in the parts list)"
    },
    {
      "source": 1,
      "x": 617,
      "y": 270,
      "width": 60,
      "height": 120,
      "kind": "gate",
      "code": "14A",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a DM8820A line receiver (4 pk in the parts list: 14A, 14B, 12B, 12A); the chip catalogue has 8820 but no 8820A file, so the type is left empty"
    },
    {
      "source": 1,
      "x": 1989,
      "y": 764,
      "width": 42,
      "height": 61,
      "kind": "gate",
      "code": "10C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: buffer; 2-input box with a pointed end: 7437 NAND buffer (2 pk in the parts list: 10C, 4A)"
    },
    {
      "source": 1,
      "x": 2077,
      "y": 854,
      "width": 43,
      "height": 61,
      "kind": "gate",
      "code": "10C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: buffer; 2-input box with a pointed end: 7437 NAND buffer (2 pk in the parts list: 10C, 4A)"
    },
    {
      "source": 1,
      "x": 2143,
      "y": 2157,
      "width": 43,
      "height": 60,
      "kind": "gate",
      "code": "10C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: buffer; 2-input box with a pointed end: 7437 NAND buffer (2 pk in the parts list: 10C, 4A)"
    },
    {
      "source": 1,
      "x": 2143,
      "y": 2250,
      "width": 43,
      "height": 57,
      "kind": "gate",
      "code": "10C",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: buffer; 2-input box with a pointed end: 7437 NAND buffer (2 pk in the parts list: 10C, 4A)"
    },
    {
      "source": 1,
      "x": 1872,
      "y": 1324,
      "width": 43,
      "height": 61,
      "kind": "gate",
      "code": "4A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: buffer; 2-input box with a pointed end: 7437 NAND buffer (2 pk in the parts list: 10C, 4A)"
    }
  ]
}
