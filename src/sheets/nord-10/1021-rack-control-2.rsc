{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 9,
    "modified": "2027-01-02T01:16:47Z"
  },
  "sheet": {
    "id": "2A21",
    "title": "RACK CONTROL 2",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 25
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list as printed on the page: 1 pk 74S74, 1 pk 7400, 2 7402, 4 7404, 1 7413, 1 7425, 1 7430, 1 7437, 1 7442, 1 7474, 2 74123, 2 74161, 3 DM8820, 4 DM8831, 1 X-TAL, sum 26 pk. The positions on the page add up to the same 26.\nsheet 1: Types printed in the box: 74161 (3C, 3B), 7442 (5A), 74S74 (19D), and 123 in both boxes of 12D (written 74123, the list's line). No type is printed at any other symbol; those types come from the parts list, where each symbol kind fits one line only, and the drawn pin numbers fit the catalogue pins: 15D same one-shot symbol as 12D with pins 15, 4, 13, 2, 1, 3 (74123, 2 in the list); 8D two flip-flop boxes with pins 1, 2, 3, 4, 5, 6 and 13, 12, 11, 10, 9, 8 (7474); 17A, 17B, 17C line receiver halves with two inputs, strobe and one output, pins 1, 2, 3, 4, 6 and 13, 12, 11, 10, 8 (DM8820, 3 in the list); 15A, 15B, 15C, 17D line driver halves with one input pair and two outputs, pins 4, 6, 3, 5 and 10, 12, 11, 13 (DM8831, 4 in the list); 8A plain two-input boxes (7400); 8B, 12C two-input boxes with a cross (7402, 2 in the list); 5B, 5C, 12A, 12B inverters, 24 drawn (7404, 4 in the list); 10C box with four inputs and the two short edge strokes (7413); 5D tall boxes with a cross, four inputs and a pin under the box (7425); 8C tall box with eight inputs (7430); 3A two-input boxes with a pointed end (7437). These refs are on the inferred line.\nsheet 1: 3D: a box with the texts 3D, X-TAL and a frequency in KHz of which the digits are blotted (reads 4815,2 or 4915,2 KHz). One wire leaves it, with the pin number 8 printed. The type is written X-TAL as the box and the parts list print it; the frequency is left out because it reads two ways.\nsheet 1: LED1 and LED2: each is drawn as a circle with a cross (the lamp symbol) with the name LED1, LED2 above it, between an inverter output and a ground symbol. No type, colour or pin numbers are printed. Written as LAMP (the symbol drawn); pin 1 = the inverter end, pin 2 = the ground end. Both refs are on the inferred line.\nsheet 1: Circled pins: the names the drawing prints at circles 4 to 55 are the card's own (LA1 at 4, LA0 at 5, BFQ1 at 6, UGA16 at 10, BIOXE at 22, BMPX at 24 ...), not the I/O bus names of nord10-io-card-backplane, so the plug is written as NORD10-CARD-EDGE with no connector line. No supply pin of the plug is drawn.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nsheet 1: Resistor pins: pin 1 = the supply end (the bar), pin 2 = the signal end. R-10C-1: pin 1 = the 12B pin 2 end, pin 2 = the 10C pin 5 end.\nsheet 1: A diamond with no name on a wire that also has a circle (at 17B pin 6, 17B pin 8, 17C pin 8, circle 22, circle 41, 19D pin 6) is the mark that the circle's name is used elsewhere on the page.\nsheet 1: 15A, 15B, 15C, 17D: each half is one box with one wire in that forks to two input pins and two outputs. The drawing does not show which input belongs to which output, so the two inputs of a half are joined and a gate is written for each output with the input drawn at the same height. 15C is drawn with the minus side on top (inputs 4, 6 to outputs 5, 3; inputs 10, 12 to outputs 11, 13).\nsheet 1: 5D: the pin under each box (11 and 3) is the fifth input of the half, written into the gate with kind other.\nsheet 1: 1: one 1k resistor from a bar with the text +5V to a diamond with the digit 1; the same 1 is at pin 4 of 17B, 17A and 17C (first half). The page text says pin 4 of 17B, 17A and 17C was changed from DGR to 1 (29.11.74).\nsheet 1: GAMMA: two 1k resistors, each from a bar with the text +5V, joined to one diamond. The name at the diamond is a hooked sign like the Greek letter gamma, clearly drawn differently from the 1 of the other pull-up; it is written GAMMA. Under the two resistors the text L42/B35 is printed. The same sign is at 12D pins 3 and 11, 8D pins 2, 4, 12, 10, 5D pins 11 and 3, and the left rails of 3C and 3B.\nsheet 1: R-5C-1: 1K from the wire of circle 24 (dot) up to a bare bar with no text. The bar end is open.\nsheet 1: BMPX with level digit 0 is printed at TWO different wires: at circle 24 (the input of inverter 5C pin 13, with the 1K resistor), and at a diamond on the output of 8A pin 8 (the gate of BMPX level 1 and BBLOCK). The two are kept apart: the circle's wire is BMPX~, the gate's wire is named 8A_8 after its pin. The two inputs that only carry the name BMPX level 0 (12D pin 1 and 5D pin 4) are on the open line. Seen on the page: circle 24 has no diamond, and every other circle whose name is used elsewhere has one; the diamond with this name is the one at 8A pin 8. Which wire the two inputs are on is for the owner to settle.\nsheet 1: 12D: two boxes, both marked 12D, 123 printed in each. First box: pin 15 on top to a 10K resistor to a bare bar, pin 4 (upper right) to pin 10 of the second box, pins 2 and 1 on the left, pin 3 under the box. Second box: pin 7 on top to a 10K resistor to a bare bar, pin 10 and pin 9 (to a ground symbol) on the left, pin 11 under the box, pin 5 on the right beside the digit 1 printed in the box (a 0 is printed at the upper right, with no wire). No capacitor is drawn at either box and pins 14, 6, 13, 12 are not on the drawing. The bar ends of the two 10K resistors carry no text and are open.\nsheet 1: 8D: two boxes, both marked 8D, with APV1 and APV2 printed inside. First: pin 1 on top from the MCL level 0 wire (dot), 3 from circle 10, 2 and 4 joined to GAMMA, 6 to 12B pin 11, 5 to a diamond APV1 level 1. Second: pin 13 on top from the name MCL level 0, 11 from circle 12, 12 and 10 joined to GAMMA, 8 to 12B pin 9, 9 to 12C pin 8.\nsheet 1: UGA16: the name at circle 10. Its second letter is blotted: it reads G or 6 and may be an L written over (the name at circle 12 is LLA16, with two clear L). Written UGA16. OPEN: the second letter.\nsheet 1: APV: the name at 12C pin 9 is printed APV with level digit 1. The output of 8D pin 5 carries the name APV1 with level digit 1 (and APV1 is printed in that box). The two names are not the same text, so they are not joined: 12C pin 9 is alone on APV, and 8D pin 5 alone on APV1. OPEN: whether APV at 12C pin 9 is the APV1 output.\nsheet 1: The line of circle 19 (LA7), inverter 5B pins 1 and 2 and the name A7 is drawn over a rubbed-out patch; the numbers read 19, 1, 2 and A7.\nsheet 1: A3 to A9 are printed with level digit 1 at the inverter outputs (inputs LA3 to LA9 also level 1), and written as printed.\nsheet 1: 19D: one box (74S74 printed in it) with pin 3 (DR), pin 2 to a ground symbol, pin 4 under the box (GRANT level 1) and pin 6 to circle 50 (DRY level 1) and a diamond. Pins 1 and 5 are not on the drawing.\nsheet 1: 5A: pins 15, 14, 13, 12 on the left and 2, 3, 4 on the right; pin 3 goes to circle 20 and, from a dot, to a diamond PSEL level 0. No name is printed at circle 20 itself.\nsheet 1: CON: the letter N of this hand looks like an H (the same shape as the N of LGRANT beside it); the name at 12A pin 3 and at 10C pins 1, 2 is read CON level 1, the name at circle 41.\nsheet 1: D-10C-1 (1N4151 printed above it) is drawn over the 220 resistor, bar on the left and triangle pointing left: cathode (pin 2) on the 12B pin 2 side, anode (pin 1) on the 10C pin 5 side. The 1000pF capacitor goes from the 10C pin 5 side to a ground symbol (pin 1 = the signal end, pin 2 = ground).\nsheet 1: 10C: one half drawn, pins 1 and 2 joined (dot) to the name CON, pin 5, pin 4, output 6. The output goes to a dot; from it one wire goes up to 8A pin 13 and one goes right, round the 15D box, to 12A pin 9. That wire passes the short stub of 15D pin 4 without touching it.\nsheet 1: W-12B-1: two small circles with a gap between them, the text Strap at them and Disable protect control with an arrow to the gap. Left circle to a ground symbol (pin 1), right circle to a dot on the wire of 12B pin 13 (pin 2), where a 1K resistor goes up to a bare bar with no text (that end is open). The strap is drawn open.\nsheet 1: 3C and 3B: pin 1 on top and pins 3, 4, 5, 6, 9 on the left are on one rail that starts at the GAMMA sign. Pin 2 of 3C comes from 3D pin 8; from a dot at 3D pin 8 the same wire goes down, right and up to pin 2 of 3B. Pin 15 of 3C goes right, down and right to pins 7 and 10 of 3B (drawn under the box, joined with a dot).\nsheet 1: The wire from 3C pin 15 to 3B pins 7 and 10 crosses the wire from 3D pin 8 to 3B pin 2. That piece is drawn over a rubbed-out patch; no dot like the ones at the pins is seen at the crossing, so the two are not joined.\nsheet 1: 3C pins 7 and 10 (under the box, joined with a dot) go left to a sign that is blotted: it looks like the GAMMA sign with a stroke over it. The name cannot be read for sure, so the two pins are written as their own line 3C_7 and are not put on GAMMA. OPEN: the name at 3C pins 7 and 10.\nsheet 1: 15D: one box, no type in it; pin 15 on top to a 22K resistor to a bare bar with no text (that end is open), pin 2 (ME level 1), pin 1 to a ground symbol, pin 3 under the box to the GRANT level 1 wire (dot), pins 4 and 13 on the right as short stubs with nothing on them (a 0 and a 1 printed in the box beside them). No capacitor is drawn.\nPins drawn as unconnected stubs: 15D.13 15D.4\nOPEN, pins not settled from the drawing (left out of every net): 12D.1 5D.4 R-12B-1.1 R-12D-1.1 R-12D-2.1 R-15D-1.1 R-5C-1.1"
  },
  "parts": [
    {
      "ref": "5A",
      "type": "7442",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3C",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12D",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19D",
      "type": "74S74",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17B",
      "type": "8820",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17A",
      "type": "8820",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15B",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "7437",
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
      "ref": "17D",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17C",
      "type": "8820",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "7425",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "7413",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15C",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12A",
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
      "ref": "12B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15D",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3D",
      "type": "X-TAL",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-10C-1",
      "type": "C",
      "confidence": "read",
      "value": "1000PF",
      "page": "1"
    },
    {
      "ref": "D-10C-1",
      "type": "1N4151",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "LED1",
      "type": "LAMP",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "LED2",
      "type": "LAMP",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "R-10C-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-12B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-12D-1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-12D-2",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-15D-1",
      "type": "R",
      "confidence": "read",
      "value": "22KOHM",
      "page": "1"
    },
    {
      "ref": "R-17B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-3C-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-3C-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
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
      "ref": "W-12B-1",
      "type": "STRAP",
      "confidence": "read",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "17B/6",
      "part": "17B",
      "kind": "other",
      "inputs": [
        1,
        2,
        3,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "17B/8",
      "part": "17B",
      "kind": "other",
      "inputs": [
        13,
        12,
        11,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "17A/6",
      "part": "17A",
      "kind": "other",
      "inputs": [
        1,
        2,
        3,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "17C/6",
      "part": "17C",
      "kind": "other",
      "inputs": [
        3,
        2,
        1,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "17C/8",
      "part": "17C",
      "kind": "other",
      "inputs": [
        11,
        12,
        13,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "15B/3",
      "part": "15B",
      "kind": "other",
      "inputs": [
        4
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "15B/5",
      "part": "15B",
      "kind": "other",
      "inputs": [
        6
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "15B/13",
      "part": "15B",
      "kind": "other",
      "inputs": [
        10
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "15B/11",
      "part": "15B",
      "kind": "other",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "17D/3",
      "part": "17D",
      "kind": "other",
      "inputs": [
        4
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "17D/5",
      "part": "17D",
      "kind": "other",
      "inputs": [
        6
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "17D/13",
      "part": "17D",
      "kind": "other",
      "inputs": [
        10
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "17D/11",
      "part": "17D",
      "kind": "other",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "15A/3",
      "part": "15A",
      "kind": "other",
      "inputs": [
        4
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "15A/5",
      "part": "15A",
      "kind": "other",
      "inputs": [
        6
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "15A/13",
      "part": "15A",
      "kind": "other",
      "inputs": [
        10
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "15A/11",
      "part": "15A",
      "kind": "other",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "15C/5",
      "part": "15C",
      "kind": "other",
      "inputs": [
        4
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "15C/3",
      "part": "15C",
      "kind": "other",
      "inputs": [
        6
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "15C/11",
      "part": "15C",
      "kind": "other",
      "inputs": [
        10
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "15C/13",
      "part": "15C",
      "kind": "other",
      "inputs": [
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "8A/8",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8A/3",
      "part": "8A",
      "kind": "nand",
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
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "8A/6",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8B/4",
      "part": "8B",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "8B/10",
      "part": "8B",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "8B/13",
      "part": "8B",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "8B/1",
      "part": "8B",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "12C/4",
      "part": "12C",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "12C/10",
      "part": "12C",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "12C/1",
      "part": "12C",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "12C/13",
      "part": "12C",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "5B/6",
      "part": "5B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5B/10",
      "part": "5B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "5B/2",
      "part": "5B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "5B/4",
      "part": "5B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "5B/12",
      "part": "5B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "5B/8",
      "part": "5B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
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
      "id": "12A/2",
      "part": "12A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "12A/4",
      "part": "12A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "12A/10",
      "part": "12A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "12A/6",
      "part": "12A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12A/8",
      "part": "12A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12A/12",
      "part": "12A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "12B/4",
      "part": "12B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "12B/10",
      "part": "12B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "12B/8",
      "part": "12B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12B/2",
      "part": "12B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "12B/6",
      "part": "12B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12B/12",
      "part": "12B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "10C/6",
      "part": "10C",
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
      "id": "5D/8",
      "part": "5D",
      "kind": "other",
      "inputs": [
        12,
        13,
        9,
        10,
        11
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5D/6",
      "part": "5D",
      "kind": "other",
      "inputs": [
        5,
        4,
        2,
        1,
        3
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8C/8",
      "part": "8C",
      "kind": "nand",
      "inputs": [
        11,
        2,
        12,
        5,
        3,
        6,
        1,
        4
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3A/6",
      "part": "3A",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "3A/8",
      "part": "3A",
      "kind": "nand",
      "inputs": [
        10,
        9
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
      "id": "3A/11",
      "part": "3A",
      "kind": "nand",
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
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-17B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-3C-1.1",
          "confidence": "read"
        },
        {
          "at": "R-3C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "R-17B-1.2",
          "confidence": "read"
        },
        {
          "at": "17B.4",
          "confidence": "read"
        },
        {
          "at": "17A.4",
          "confidence": "read"
        },
        {
          "at": "17C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GAMMA",
      "active": "high",
      "pins": [
        {
          "at": "R-3C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-3C-2.2",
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
          "at": "8D.2",
          "confidence": "read"
        },
        {
          "at": "8D.4",
          "confidence": "read"
        },
        {
          "at": "8D.12",
          "confidence": "read"
        },
        {
          "at": "8D.10",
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
          "at": "3C.1",
          "confidence": "read"
        },
        {
          "at": "3C.3",
          "confidence": "read"
        },
        {
          "at": "3C.4",
          "confidence": "read"
        },
        {
          "at": "3C.5",
          "confidence": "read"
        },
        {
          "at": "3C.6",
          "confidence": "read"
        },
        {
          "at": "3C.9",
          "confidence": "read"
        },
        {
          "at": "3B.1",
          "confidence": "read"
        },
        {
          "at": "3B.3",
          "confidence": "read"
        },
        {
          "at": "3B.4",
          "confidence": "read"
        },
        {
          "at": "3B.5",
          "confidence": "read"
        },
        {
          "at": "3B.6",
          "confidence": "read"
        },
        {
          "at": "3B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IOXEL",
      "active": "high",
      "pins": [
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "17B.1",
          "confidence": "read"
        },
        {
          "at": "17B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IOXEL",
      "active": "low",
      "printed": "IOXEL~",
      "pins": [
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "17B.3",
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
          "at": "17B.6",
          "confidence": "read"
        },
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "5D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GRANTL",
      "active": "high",
      "pins": [
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "17B.13",
          "confidence": "read"
        },
        {
          "at": "17B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GRANTL",
      "active": "low",
      "printed": "GRANTL~",
      "pins": [
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "17B.11",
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
          "at": "17B.8",
          "confidence": "read"
        },
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DGR",
      "active": "low",
      "printed": "DGR~",
      "pins": [
        {
          "at": "17B.10",
          "confidence": "read"
        },
        {
          "at": "17C.10",
          "confidence": "read"
        },
        {
          "at": "12C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENTL",
      "active": "high",
      "pins": [
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "17A.1",
          "confidence": "read"
        },
        {
          "at": "17A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDENTL",
      "active": "low",
      "printed": "IDENTL~",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "17A.3",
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
          "at": "17A.6",
          "confidence": "read"
        },
        {
          "at": "P.32",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRYL",
      "active": "high",
      "pins": [
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "17C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRYL",
      "active": "low",
      "printed": "DRYL~",
      "pins": [
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "17C.2",
          "confidence": "read"
        },
        {
          "at": "17C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DR",
      "active": "high",
      "pins": [
        {
          "at": "17C.6",
          "confidence": "read"
        },
        {
          "at": "19D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCLL",
      "active": "high",
      "pins": [
        {
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "17C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCLL",
      "active": "low",
      "printed": "MCLL~",
      "pins": [
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "17C.12",
          "confidence": "read"
        },
        {
          "at": "17C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCL",
      "active": "high",
      "pins": [
        {
          "at": "17C.8",
          "confidence": "read"
        },
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "8B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REQ",
      "active": "high",
      "pins": [
        {
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "15B.4",
          "confidence": "read"
        },
        {
          "at": "15B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MREQL",
      "active": "high",
      "pins": [
        {
          "at": "15B.3",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MREQL",
      "active": "low",
      "printed": "MREQL~",
      "pins": [
        {
          "at": "15B.5",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT10",
      "active": "high",
      "pins": [
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "17D.4",
          "confidence": "read"
        },
        {
          "at": "17D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MINT10L",
      "active": "high",
      "pins": [
        {
          "at": "17D.3",
          "confidence": "read"
        },
        {
          "at": "P.72",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MINT10L",
      "active": "low",
      "printed": "MINT10L~",
      "pins": [
        {
          "at": "17D.5",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT11",
      "active": "high",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "17D.10",
          "confidence": "read"
        },
        {
          "at": "17D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MINT11L",
      "active": "high",
      "pins": [
        {
          "at": "17D.13",
          "confidence": "read"
        },
        {
          "at": "P.70",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MINT11L",
      "active": "low",
      "printed": "MINT11L~",
      "pins": [
        {
          "at": "17D.11",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT12",
      "active": "high",
      "pins": [
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "15A.4",
          "confidence": "read"
        },
        {
          "at": "15A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MINT12L",
      "active": "high",
      "pins": [
        {
          "at": "15A.3",
          "confidence": "read"
        },
        {
          "at": "P.68",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MINT12L",
      "active": "low",
      "printed": "MINT12L~",
      "pins": [
        {
          "at": "15A.5",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT13",
      "active": "high",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "15A.10",
          "confidence": "read"
        },
        {
          "at": "15A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MINT13L",
      "active": "high",
      "pins": [
        {
          "at": "15A.13",
          "confidence": "read"
        },
        {
          "at": "P.66",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MINT13L",
      "active": "low",
      "printed": "MINT13L~",
      "pins": [
        {
          "at": "15A.11",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT15",
      "active": "high",
      "pins": [
        {
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "15B.10",
          "confidence": "read"
        },
        {
          "at": "15B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MINT15L",
      "active": "high",
      "pins": [
        {
          "at": "15B.13",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MINT15L",
      "active": "low",
      "printed": "MINT15L~",
      "pins": [
        {
          "at": "15B.11",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CN",
      "active": "low",
      "printed": "CN~",
      "pins": [
        {
          "at": "15C.4",
          "confidence": "read"
        },
        {
          "at": "15C.6",
          "confidence": "read"
        },
        {
          "at": "5D.1",
          "confidence": "read"
        },
        {
          "at": "12C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCONL",
      "active": "high",
      "pins": [
        {
          "at": "15C.5",
          "confidence": "read"
        },
        {
          "at": "P.60",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCONL",
      "active": "low",
      "printed": "MCONL~",
      "pins": [
        {
          "at": "15C.3",
          "confidence": "read"
        },
        {
          "at": "P.61",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INP",
      "active": "low",
      "printed": "INP~",
      "pins": [
        {
          "at": "15C.10",
          "confidence": "read"
        },
        {
          "at": "15C.12",
          "confidence": "read"
        },
        {
          "at": "12C.1",
          "confidence": "read"
        },
        {
          "at": "5D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INL",
      "active": "high",
      "pins": [
        {
          "at": "15C.11",
          "confidence": "read"
        },
        {
          "at": "P.58",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INL",
      "active": "low",
      "printed": "INL~",
      "pins": [
        {
          "at": "15C.13",
          "confidence": "read"
        },
        {
          "at": "P.59",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BMPX",
      "active": "low",
      "printed": "BMPX~",
      "pins": [
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "R-5C-1.2",
          "confidence": "read"
        },
        {
          "at": "5C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BMPX",
      "active": "high",
      "pins": [
        {
          "at": "5C.12",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "3A.9",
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
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "8B.6",
          "confidence": "read"
        },
        {
          "at": "8B.8",
          "confidence": "read"
        },
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "12A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_4",
      "active": "none",
      "pins": [
        {
          "at": "8B.4",
          "confidence": "read"
        },
        {
          "at": "12B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BAE",
      "active": "low",
      "printed": "BAE~",
      "pins": [
        {
          "at": "12B.4",
          "confidence": "read"
        },
        {
          "at": "P.49",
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
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "8A.10",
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
          "at": "8B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ME",
      "active": "high",
      "pins": [
        {
          "at": "8B.10",
          "confidence": "read"
        },
        {
          "at": "5B.9",
          "confidence": "read"
        },
        {
          "at": "3A.5",
          "confidence": "read"
        },
        {
          "at": "15D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ME",
      "active": "low",
      "printed": "ME~",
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
      "name": "BA15",
      "active": "low",
      "printed": "BA15~",
      "pins": [
        {
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "12C.5",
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
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "12C.6",
          "confidence": "read"
        },
        {
          "at": "5D.2",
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
          "at": "12D.2",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SD",
      "active": "low",
      "printed": "SD~",
      "pins": [
        {
          "at": "12A.2",
          "confidence": "read"
        },
        {
          "at": "P.29",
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
          "at": "R-12D-1.2",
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
          "at": "12D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "12D.9",
          "confidence": "read"
        },
        {
          "at": "LED1.2",
          "confidence": "read"
        },
        {
          "at": "LED2.2",
          "confidence": "read"
        },
        {
          "at": "19D.2",
          "confidence": "read"
        },
        {
          "at": "C-10C-1.2",
          "confidence": "read"
        },
        {
          "at": "W-12B-1.1",
          "confidence": "read"
        },
        {
          "at": "15D.1",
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
          "at": "R-12D-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SMPX",
      "active": "high",
      "pins": [
        {
          "at": "12D.5",
          "confidence": "read"
        },
        {
          "at": "8B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRY",
      "active": "high",
      "pins": [
        {
          "at": "3A.4",
          "confidence": "read"
        },
        {
          "at": "19D.6",
          "confidence": "read"
        },
        {
          "at": "P.50",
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
          "at": "5C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_10",
      "active": "none",
      "pins": [
        {
          "at": "5C.10",
          "confidence": "read"
        },
        {
          "at": "8B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WE",
      "active": "low",
      "printed": "WE~",
      "pins": [
        {
          "at": "8B.13",
          "confidence": "read"
        },
        {
          "at": "P.25",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DPR",
      "active": "high",
      "pins": [
        {
          "at": "8B.3",
          "confidence": "read"
        },
        {
          "at": "5D.10",
          "confidence": "read"
        },
        {
          "at": "5A.13",
          "confidence": "read"
        },
        {
          "at": "12B.12",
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
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "8D.1",
          "confidence": "read"
        },
        {
          "at": "8D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UGA16",
      "active": "high",
      "pins": [
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "8D.3",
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
          "at": "12B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_10",
      "active": "none",
      "pins": [
        {
          "at": "12B.10",
          "confidence": "read"
        },
        {
          "at": "LED1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "APV1",
      "active": "high",
      "pins": [
        {
          "at": "8D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LLA16",
      "active": "high",
      "pins": [
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "8D.11",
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
          "at": "12B.9",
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
          "at": "LED2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_9",
      "active": "none",
      "pins": [
        {
          "at": "8D.9",
          "confidence": "read"
        },
        {
          "at": "12C.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "APV",
      "active": "high",
      "pins": [
        {
          "at": "12C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA3",
      "active": "high",
      "pins": [
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "5B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A3",
      "active": "high",
      "pins": [
        {
          "at": "5B.6",
          "confidence": "read"
        },
        {
          "at": "8C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA4",
      "active": "high",
      "pins": [
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "5C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A4",
      "active": "high",
      "pins": [
        {
          "at": "5C.4",
          "confidence": "read"
        },
        {
          "at": "8C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA5",
      "active": "high",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "5C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A5",
      "active": "high",
      "pins": [
        {
          "at": "5C.6",
          "confidence": "read"
        },
        {
          "at": "8C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA6",
      "active": "high",
      "pins": [
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "5B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A6",
      "active": "high",
      "pins": [
        {
          "at": "5B.10",
          "confidence": "read"
        },
        {
          "at": "8C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA7",
      "active": "high",
      "pins": [
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "5B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A7",
      "active": "high",
      "pins": [
        {
          "at": "5B.2",
          "confidence": "read"
        },
        {
          "at": "8C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA8",
      "active": "high",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "5C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A8",
      "active": "high",
      "pins": [
        {
          "at": "5C.2",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA9",
      "active": "high",
      "pins": [
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "5B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A9",
      "active": "high",
      "pins": [
        {
          "at": "5B.4",
          "confidence": "read"
        },
        {
          "at": "8C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA2",
      "active": "high",
      "pins": [
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "5B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_12",
      "active": "none",
      "pins": [
        {
          "at": "5B.12",
          "confidence": "read"
        },
        {
          "at": "8C.11",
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
          "at": "5D.13",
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
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "5D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEQL",
      "active": "high",
      "pins": [
        {
          "at": "5D.8",
          "confidence": "read"
        },
        {
          "at": "5C.9",
          "confidence": "read"
        },
        {
          "at": "12C.11",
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
          "at": "5C.8",
          "confidence": "read"
        },
        {
          "at": "5A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GRANT",
      "active": "high",
      "pins": [
        {
          "at": "19D.4",
          "confidence": "read"
        },
        {
          "at": "12A.12",
          "confidence": "read"
        },
        {
          "at": "15D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PSEL",
      "active": "low",
      "printed": "PSEL~",
      "pins": [
        {
          "at": "5A.3",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        },
        {
          "at": "8A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_6",
      "active": "none",
      "pins": [
        {
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "12C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN",
      "active": "high",
      "pins": [
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "12C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA0",
      "active": "high",
      "pins": [
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "5A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LA1",
      "active": "high",
      "pins": [
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "5A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LPW",
      "active": "low",
      "printed": "LPW~",
      "pins": [
        {
          "at": "5A.2",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UPW",
      "active": "low",
      "printed": "UPW~",
      "pins": [
        {
          "at": "5A.4",
          "confidence": "read"
        },
        {
          "at": "P.16",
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
          "at": "3A.10",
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
          "at": "8A.5",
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
          "at": "12A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBR",
      "active": "low",
      "printed": "RBR~",
      "pins": [
        {
          "at": "12A.6",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CON",
      "active": "high",
      "pins": [
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        },
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "10C.1",
          "confidence": "read"
        },
        {
          "at": "10C.2",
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
          "at": "8A.12",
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
          "at": "8A.13",
          "confidence": "read"
        },
        {
          "at": "12A.9",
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
          "at": "12C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SH",
      "active": "low",
      "printed": "SH~",
      "pins": [
        {
          "at": "12A.8",
          "confidence": "read"
        },
        {
          "at": "P.27",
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
          "at": "12B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_2",
      "active": "none",
      "pins": [
        {
          "at": "12B.2",
          "confidence": "read"
        },
        {
          "at": "R-10C-1.1",
          "confidence": "read"
        },
        {
          "at": "D-10C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_5",
      "active": "none",
      "pins": [
        {
          "at": "R-10C-1.2",
          "confidence": "read"
        },
        {
          "at": "D-10C-1.1",
          "confidence": "read"
        },
        {
          "at": "C-10C-1.1",
          "confidence": "read"
        },
        {
          "at": "10C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_10",
      "active": "none",
      "pins": [
        {
          "at": "12A.10",
          "confidence": "read"
        },
        {
          "at": "10C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_13",
      "active": "none",
      "pins": [
        {
          "at": "W-12B-1.2",
          "confidence": "read"
        },
        {
          "at": "R-12B-1.2",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_2",
      "active": "none",
      "pins": [
        {
          "at": "3D.8",
          "confidence": "read"
        },
        {
          "at": "3C.2",
          "confidence": "read"
        },
        {
          "at": "3B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_7",
      "active": "none",
      "pins": [
        {
          "at": "3C.7",
          "confidence": "read"
        },
        {
          "at": "3C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_15",
      "active": "none",
      "pins": [
        {
          "at": "3C.15",
          "confidence": "read"
        },
        {
          "at": "3B.7",
          "confidence": "read"
        },
        {
          "at": "3B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FQ2",
      "active": "low",
      "printed": "FQ2~",
      "pins": [
        {
          "at": "3C.11",
          "confidence": "read"
        },
        {
          "at": "3A.12",
          "confidence": "read"
        },
        {
          "at": "3A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FQ1",
      "active": "low",
      "printed": "FQ1~",
      "pins": [
        {
          "at": "3B.11",
          "confidence": "read"
        },
        {
          "at": "3A.1",
          "confidence": "read"
        },
        {
          "at": "3A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BFQ1",
      "active": "low",
      "printed": "BFQ1~",
      "pins": [
        {
          "at": "3A.3",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BFQ2",
      "active": "low",
      "printed": "BFQ2~",
      "pins": [
        {
          "at": "3A.11",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15D_15",
      "active": "none",
      "pins": [
        {
          "at": "15D.15",
          "confidence": "read"
        },
        {
          "at": "R-15D-1.2",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1021",
    "partNumber": "322020",
    "title": "Rack Control 2",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Rack control 2. There have been a short circuit on PCB II.",
    "printVersion": "IV",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "I",
        "eco": "3"
      },
      {
        "print": "II",
        "eco": "_"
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
        "id": "LD1",
        "color": "red",
        "text": "LD1 (red) -"
      },
      {
        "id": "LD2",
        "color": "red",
        "text": "LD2 (red) -"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "chipset": [
      {
        "name": "K1091A",
        "description": "Crystal 4.9152 MHz or K1114A - Crystal 4.9152 MHz"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322020.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322020.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322020.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322020.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322020.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322020.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322020.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322020.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322020.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322020.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322020.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322020.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322020.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322020.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1021-rack-control-2-files/sources/2A21-p25.png",
      "title": "2A21 RACK CONTROL 2 (book page 25)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 25,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "RACK CONTROL 2",
      "source": 1,
      "sheetNumber": "2A21"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 3062,
      "y": 798,
      "width": 90,
      "height": 324,
      "kind": "chip",
      "ref": "5A",
      "by": "tool",
      "score": 0.903
    },
    {
      "source": 1,
      "x": 3057,
      "y": 213,
      "width": 91,
      "height": 367,
      "kind": "chip",
      "ref": "3B",
      "by": "tool",
      "score": 0.807
    },
    {
      "source": 1,
      "x": 2788,
      "y": 215,
      "width": 91,
      "height": 366,
      "kind": "chip",
      "ref": "3C",
      "by": "tool",
      "score": 0.777
    },
    {
      "source": 1,
      "x": 1180,
      "y": 688,
      "width": 92,
      "height": 182,
      "kind": "chip",
      "ref": "12D",
      "by": "tool",
      "score": 0.394
    },
    {
      "source": 1,
      "x": 1447,
      "y": 686,
      "width": 93,
      "height": 183,
      "kind": "chip",
      "ref": "12D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1747,
      "y": 883,
      "width": 92,
      "height": 180,
      "kind": "chip",
      "ref": "19D",
      "by": "tool",
      "score": 0.302
    },
    {
      "source": 1,
      "x": 411,
      "y": 2080,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "ref": "15A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.45
    },
    {
      "source": 1,
      "x": 409,
      "y": 1875,
      "width": 61,
      "height": 118,
      "kind": "gate",
      "ref": "15A",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.352
    },
    {
      "source": 1,
      "x": 402,
      "y": 417,
      "width": 60,
      "height": 121,
      "kind": "gate",
      "ref": "17B",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.331
    },
    {
      "source": 1,
      "x": 402,
      "y": 200,
      "width": 60,
      "height": 123,
      "kind": "gate",
      "ref": "17B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 402,
      "y": 632,
      "width": 61,
      "height": 123,
      "kind": "gate",
      "ref": "17A",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.381
    },
    {
      "source": 1,
      "x": 405,
      "y": 1255,
      "width": 60,
      "height": 118,
      "kind": "gate",
      "ref": "15B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.538
    },
    {
      "source": 1,
      "x": 1099,
      "y": 1660,
      "width": 59,
      "height": 120,
      "kind": "gate",
      "ref": "15B",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 1032,
      "y": 1077,
      "width": 50,
      "height": 60,
      "kind": "gate",
      "ref": "3A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.744
    },
    {
      "source": 1,
      "x": 2229,
      "y": 1829,
      "width": 48,
      "height": 61,
      "kind": "gate",
      "ref": "3A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.565
    },
    {
      "source": 1,
      "x": 2230,
      "y": 1920,
      "width": 48,
      "height": 60,
      "kind": "gate",
      "ref": "3A",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.358
    },
    {
      "source": 1,
      "x": 2612,
      "y": 1370,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "ref": "3A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.558
    },
    {
      "source": 1,
      "x": 2762,
      "y": 1357,
      "width": 31,
      "height": 57,
      "kind": "gate",
      "ref": "8A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.366
    },
    {
      "source": 1,
      "x": 1930,
      "y": 1655,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "ref": "8A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.336
    },
    {
      "source": 1,
      "x": 1179,
      "y": 378,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "ref": "8A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.347
    },
    {
      "source": 1,
      "x": 2079,
      "y": 1668,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "ref": "8A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.567
    },
    {
      "source": 1,
      "x": 407,
      "y": 1667,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "ref": "17D",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.36
    },
    {
      "source": 1,
      "x": 405,
      "y": 1460,
      "width": 61,
      "height": 119,
      "kind": "gate",
      "ref": "17D",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.474
    },
    {
      "source": 1,
      "x": 403,
      "y": 1053,
      "width": 62,
      "height": 116,
      "kind": "gate",
      "ref": "17C",
      "gateKind": "not",
      "by": "tool",
      "score": 0.356
    },
    {
      "source": 1,
      "x": 403,
      "y": 845,
      "width": 60,
      "height": 118,
      "kind": "gate",
      "ref": "17C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1302,
      "y": 1085,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "ref": "8B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.308
    },
    {
      "source": 1,
      "x": 1178,
      "y": 235,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "ref": "8B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.478
    },
    {
      "source": 1,
      "x": 1387,
      "y": 352,
      "width": 30,
      "height": 69,
      "kind": "gate",
      "ref": "8B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.307
    },
    {
      "source": 1,
      "x": 1035,
      "y": 1220,
      "width": 30,
      "height": 59,
      "kind": "gate",
      "ref": "8B",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.679
    },
    {
      "source": 1,
      "x": 1930,
      "y": 1432,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "12C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.364
    },
    {
      "source": 1,
      "x": 2227,
      "y": 1652,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "ref": "12C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 2612,
      "y": 845,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "ref": "12C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.675
    },
    {
      "source": 1,
      "x": 1031,
      "y": 780,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "ref": "12C",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.557
    },
    {
      "source": 1,
      "x": 2283,
      "y": 952,
      "width": 34,
      "height": 231,
      "kind": "gate",
      "ref": "8C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.491
    },
    {
      "source": 1,
      "x": 2494,
      "y": 1327,
      "width": 32,
      "height": 118,
      "kind": "gate",
      "ref": "5D",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.415
    },
    {
      "source": 1,
      "x": 2492,
      "y": 1022,
      "width": 33,
      "height": 117,
      "kind": "gate",
      "ref": "5D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2072,
      "y": 590,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "5B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.423
    },
    {
      "source": 1,
      "x": 2072,
      "y": 495,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "ref": "5B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.602
    },
    {
      "source": 1,
      "x": 2071,
      "y": 220,
      "width": 32,
      "height": 59,
      "kind": "gate",
      "ref": "5B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.678
    },
    {
      "source": 1,
      "x": 1507,
      "y": 360,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "ref": "5B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.556
    },
    {
      "source": 1,
      "x": 2074,
      "y": 775,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "ref": "5B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.488
    },
    {
      "source": 1,
      "x": 2135,
      "y": 937,
      "width": 35,
      "height": 57,
      "kind": "gate",
      "ref": "5B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.512
    },
    {
      "source": 1,
      "x": 1931,
      "y": 1953,
      "width": 34,
      "height": 119,
      "kind": "gate",
      "ref": "10C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.454
    },
    {
      "source": 1,
      "x": 1100,
      "y": 2075,
      "width": 62,
      "height": 120,
      "kind": "gate",
      "ref": "15C",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.488
    },
    {
      "source": 1,
      "x": 1099,
      "y": 1868,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "ref": "15C",
      "gateKind": "not",
      "by": "tool",
      "score": 0.461
    },
    {
      "source": 1,
      "x": 2154,
      "y": 2336,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "12A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.52
    },
    {
      "source": 1,
      "x": 1179,
      "y": 530,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "12A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.504
    },
    {
      "source": 1,
      "x": 1545,
      "y": 1999,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "ref": "12A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.494
    },
    {
      "source": 1,
      "x": 2882,
      "y": 1355,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "ref": "12A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.585
    },
    {
      "source": 1,
      "x": 2410,
      "y": 2245,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "ref": "12A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.498
    },
    {
      "source": 1,
      "x": 1665,
      "y": 2102,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "ref": "12A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.531
    },
    {
      "source": 1,
      "x": 1029,
      "y": 255,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "5C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.452
    },
    {
      "source": 1,
      "x": 2612,
      "y": 1122,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "ref": "5C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.523
    },
    {
      "source": 1,
      "x": 2073,
      "y": 683,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "ref": "5C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.609
    },
    {
      "source": 1,
      "x": 2072,
      "y": 311,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "ref": "5C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.566
    },
    {
      "source": 1,
      "x": 2072,
      "y": 403,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "ref": "5C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.648
    },
    {
      "source": 1,
      "x": 1182,
      "y": 1077,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "ref": "5C",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.6
    },
    {
      "source": 1,
      "x": 2763,
      "y": 1708,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "ref": "12B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.51
    },
    {
      "source": 1,
      "x": 1297,
      "y": 238,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "ref": "12B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.56
    },
    {
      "source": 1,
      "x": 1929,
      "y": 1305,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "ref": "12B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.577
    },
    {
      "source": 1,
      "x": 1301,
      "y": 1305,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "ref": "12B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.556
    },
    {
      "source": 1,
      "x": 2490,
      "y": 773,
      "width": 33,
      "height": 57,
      "kind": "gate",
      "ref": "12B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.629
    },
    {
      "source": 1,
      "x": 1663,
      "y": 1999,
      "width": 34,
      "height": 58,
      "kind": "gate",
      "ref": "12B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.599
    },
    {
      "source": 1,
      "x": 2231,
      "y": 2127,
      "width": 91,
      "height": 178,
      "kind": "chip",
      "ref": "15D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1125,
      "y": 1307,
      "width": 90,
      "height": 176,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1748,
      "y": 1304,
      "width": 93,
      "height": 176,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 25,
        "sheetNumber": "2A21",
        "revision": "1021/IV",
        "title": "RACK CONTROL 2",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322020-1.jpg",
        "catalogueFile": "322020/322020-Component Side - PCB Version I.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322020-2.jpg",
        "catalogueFile": "322020/322020-Solder Side - PCB Version I.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322020-3.jpg",
        "catalogueFile": "322020/322020-Component Side - PCB Version II.jpg",
        "side": "component",
        "version": "II",
        "caption": "Component side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322020-4.jpg",
        "catalogueFile": "322020/322020-Solder Side - PCB Version II.jpg",
        "side": "solder",
        "version": "II",
        "caption": "Solder side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322020-5.jpg",
        "catalogueFile": "322020/322020-Component Side - PCB Version IV.jpg",
        "side": "component",
        "version": "IV",
        "caption": "Component side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322020-6.jpg",
        "catalogueFile": "322020/322020-Solder Side - PCB Version IV.jpg",
        "side": "solder",
        "version": "IV",
        "caption": "Solder side, PCB version IV"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322020.html",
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
      "x": 3062,
      "y": 798,
      "width": 90,
      "height": 324,
      "kind": "chip",
      "code": "5A",
      "type": "7442",
      "score": 0.903,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7442 (1 pk in the parts list)",
      "found": {
        "x": 3067,
        "y": 766,
        "width": 78,
        "height": 385
      }
    },
    {
      "source": 1,
      "x": 3057,
      "y": 213,
      "width": 91,
      "height": 367,
      "kind": "chip",
      "code": "3B",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.807,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74161 (2 pk in the parts list: 3C, 3B)",
      "found": {
        "x": 3059,
        "y": 235,
        "width": 86,
        "height": 327
      }
    },
    {
      "source": 1,
      "x": 2788,
      "y": 215,
      "width": 91,
      "height": 366,
      "kind": "chip",
      "code": "3C",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.777,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74161 (2 pk in the parts list: 3C, 3B)",
      "found": {
        "x": 2790,
        "y": 255,
        "width": 88,
        "height": 295
      }
    },
    {
      "source": 1,
      "x": 1180,
      "y": 688,
      "width": 92,
      "height": 182,
      "kind": "chip",
      "code": "12D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.394,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74123 one-shot, written 123 (2 pk in the parts list: 12D, 15D)",
      "found": {
        "x": 1182,
        "y": 662,
        "width": 90,
        "height": 264
      }
    },
    {
      "source": 1,
      "x": 1307,
      "y": 681,
      "width": 110,
      "height": 202,
      "kind": "chip",
      "score": 0.378,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the wire loop between the two 12D one-shots, no chip here"
    },
    {
      "source": 1,
      "x": 1747,
      "y": 883,
      "width": 92,
      "height": 180,
      "kind": "chip",
      "code": "19D",
      "type": "74S74",
      "readBy": "a person, 2026-12-24",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74S74, written 74S74 (1 pk in the parts list)",
      "found": {
        "x": 1749,
        "y": 875,
        "width": 82,
        "height": 231
      }
    },
    {
      "source": 1,
      "x": 411,
      "y": 2080,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "gate": "not",
      "code": "15A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.45,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, one input and both outputs (4 pk in the parts list: 15A, 15B, 15C, 17D)",
      "found": {
        "x": 398,
        "y": 2135,
        "width": 77,
        "height": 78
      }
    },
    {
      "source": 1,
      "x": 402,
      "y": 417,
      "width": 60,
      "height": 121,
      "kind": "gate",
      "gate": "buffer",
      "code": "17B",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8820 line receiver (3 pk in the parts list: 17A, 17B, 17C)",
      "found": {
        "x": 402,
        "y": 434,
        "width": 63,
        "height": 88
      }
    },
    {
      "source": 1,
      "x": 402,
      "y": 632,
      "width": 61,
      "height": 123,
      "kind": "gate",
      "gate": "buffer",
      "code": "17A",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.381,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8820 line receiver (3 pk in the parts list: 17A, 17B, 17C)",
      "found": {
        "x": 401,
        "y": 651,
        "width": 65,
        "height": 85
      }
    },
    {
      "source": 1,
      "x": 405,
      "y": 1255,
      "width": 60,
      "height": 118,
      "kind": "gate",
      "gate": "not",
      "code": "15B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.538,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, one input and both outputs (4 pk in the parts list: 15A, 15B, 15C, 17D)",
      "found": {
        "x": 394,
        "y": 1314,
        "width": 71,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 1032,
      "y": 1077,
      "width": 50,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.744,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input box with a pointed end: 7437 NAND buffer (1 pk in the parts list: 3A)",
      "found": {
        "x": 1025,
        "y": 1068,
        "width": 57,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 2762,
      "y": 1357,
      "width": 31,
      "height": 57,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.366,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (1 pk in the parts list: 8A)",
      "found": {
        "x": 2747,
        "y": 1322,
        "width": 47,
        "height": 79
      }
    },
    {
      "source": 1,
      "x": 2229,
      "y": 1829,
      "width": 48,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.565,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input box with a pointed end: 7437 NAND buffer (1 pk in the parts list: 3A)",
      "found": {
        "x": 2222,
        "y": 1828,
        "width": 55,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 407,
      "y": 1667,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "gate": "buffer",
      "code": "17D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.36,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, one input and both outputs (4 pk in the parts list: 15A, 15B, 15C, 17D)",
      "found": {
        "x": 396,
        "y": 1735,
        "width": 68,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 405,
      "y": 1460,
      "width": 61,
      "height": 119,
      "kind": "gate",
      "gate": "buffer",
      "code": "17D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.474,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, one input and both outputs (4 pk in the parts list: 15A, 15B, 15C, 17D)",
      "found": {
        "x": 398,
        "y": 1525,
        "width": 62,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 403,
      "y": 1053,
      "width": 62,
      "height": 116,
      "kind": "gate",
      "gate": "not",
      "code": "17C",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8820 line receiver (3 pk in the parts list: 17A, 17B, 17C)",
      "found": {
        "x": 427,
        "y": 1093,
        "width": 45,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 409,
      "y": 1875,
      "width": 61,
      "height": 118,
      "kind": "gate",
      "gate": "buffer",
      "code": "15A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.352,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, one input and both outputs (4 pk in the parts list: 15A, 15B, 15C, 17D)",
      "found": {
        "x": 399,
        "y": 1938,
        "width": 63,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1302,
      "y": 1085,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "gate": "nor",
      "code": "8B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (2 pk in the parts list: 8B, 12C)",
      "found": {
        "x": 1281,
        "y": 1076,
        "width": 51,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2181,
      "y": 2328,
      "width": 43,
      "height": 76,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "score": 0.419,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the label and pin numbers of the 12A inverter that already has its box"
    },
    {
      "source": 1,
      "x": 1930,
      "y": 1432,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "12C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.364,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (2 pk in the parts list: 8B, 12C)",
      "found": {
        "x": 1904,
        "y": 1422,
        "width": 51,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1930,
      "y": 1655,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (1 pk in the parts list: 8A)",
      "found": {
        "x": 1913,
        "y": 1627,
        "width": 51,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1179,
      "y": 378,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.347,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (1 pk in the parts list: 8A)",
      "found": {
        "x": 1162,
        "y": 350,
        "width": 50,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1099,
      "y": 1660,
      "width": 59,
      "height": 120,
      "kind": "gate",
      "gate": "buffer",
      "code": "15B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, one input and both outputs (4 pk in the parts list: 15A, 15B, 15C, 17D)",
      "found": {
        "x": 1086,
        "y": 1724,
        "width": 59,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1178,
      "y": 235,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "8B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.478,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (2 pk in the parts list: 8B, 12C)",
      "found": {
        "x": 1158,
        "y": 229,
        "width": 49,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1387,
      "y": 352,
      "width": 30,
      "height": 69,
      "kind": "gate",
      "gate": "nor",
      "code": "8B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (2 pk in the parts list: 8B, 12C)",
      "found": {
        "x": 1368,
        "y": 352,
        "width": 44,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2283,
      "y": 952,
      "width": 34,
      "height": 231,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.491,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "tall plain box, 8 inputs: 7430 NAND (1 pk in the parts list: 8C)",
      "found": {
        "x": 2282,
        "y": 1033,
        "width": 39,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 2494,
      "y": 1327,
      "width": 32,
      "height": 118,
      "kind": "gate",
      "gate": "nor",
      "code": "5D",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.415,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "tall box with a cross, 4 inputs and a strobe: half of a 7425 NOR (1 pk in the parts list: 5D)",
      "found": {
        "x": 2492,
        "y": 1346,
        "width": 36,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 2072,
      "y": 590,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.423,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 2065,
        "y": 566,
        "width": 42,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1931,
      "y": 1953,
      "width": 34,
      "height": 119,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0.454,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box with the Schmitt edges, 4 inputs: half of a 7413 (1 pk in the parts list: 10C)",
      "found": {
        "x": 1930,
        "y": 1980,
        "width": 39,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2227,
      "y": 1652,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "12C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (2 pk in the parts list: 8B, 12C)",
      "found": {
        "x": 2213,
        "y": 1649,
        "width": 44,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1100,
      "y": 2075,
      "width": 62,
      "height": 120,
      "kind": "gate",
      "gate": "buffer",
      "code": "15C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.488,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, one input and both outputs (4 pk in the parts list: 15A, 15B, 15C, 17D)",
      "found": {
        "x": 1098,
        "y": 2142,
        "width": 55,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 2230,
      "y": 1920,
      "width": 48,
      "height": 60,
      "kind": "gate",
      "gate": "and",
      "code": "3A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.358,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input box with a pointed end: 7437 NAND buffer (1 pk in the parts list: 3A)",
      "found": {
        "x": 2240,
        "y": 1925,
        "width": 51,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2612,
      "y": 1370,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.558,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input box with a pointed end: 7437 NAND buffer (1 pk in the parts list: 3A)",
      "found": {
        "x": 2611,
        "y": 1379,
        "width": 47,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2154,
      "y": 2336,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.52,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 2154,
        "y": 2336,
        "width": 41,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2578,
      "y": 793,
      "width": 47,
      "height": 49,
      "kind": "gate",
      "gate": "or",
      "score": 0.458,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "pin number 3 of the 12C gate, no symbol here"
    },
    {
      "source": 1,
      "x": 1101,
      "y": 1671,
      "width": 59,
      "height": 38,
      "kind": "gate",
      "gate": "buffer",
      "code": "15B",
      "score": 0.368,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "one triangle of a DM8831 driver half found on its own; the whole half has its box"
    },
    {
      "source": 1,
      "x": 1029,
      "y": 255,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 1029,
        "y": 255,
        "width": 36,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1105,
      "y": 2086,
      "width": 57,
      "height": 39,
      "kind": "gate",
      "gate": "buffer",
      "code": "15C",
      "score": 0.333,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "one triangle of a DM8831 driver half found on its own; the whole half has its box"
    },
    {
      "source": 1,
      "x": 2763,
      "y": 1708,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.51,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 2765,
        "y": 1707,
        "width": 35,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2612,
      "y": 1122,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.523,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 2613,
        "y": 1123,
        "width": 36,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 414,
      "y": 1884,
      "width": 59,
      "height": 37,
      "kind": "gate",
      "gate": "buffer",
      "code": "15A",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "one triangle of a DM8831 driver half found on its own; the whole half has its box"
    },
    {
      "source": 1,
      "x": 1179,
      "y": 530,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.504,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 1179,
        "y": 529,
        "width": 33,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1545,
      "y": 1999,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.494,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 1545,
        "y": 1998,
        "width": 35,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 405,
      "y": 1469,
      "width": 50,
      "height": 43,
      "kind": "gate",
      "gate": "buffer",
      "code": "17D",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "one triangle of a DM8831 driver half found on its own; the whole half has its box"
    },
    {
      "source": 1,
      "x": 2073,
      "y": 683,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.609,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 2074,
        "y": 683,
        "width": 34,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2079,
      "y": 1668,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.567,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND (1 pk in the parts list: 8A)",
      "found": {
        "x": 2079,
        "y": 1668,
        "width": 31,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 2072,
      "y": 495,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.602,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 2073,
        "y": 495,
        "width": 35,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2072,
      "y": 311,
      "width": 31,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.566,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 2072,
        "y": 314,
        "width": 37,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1297,
      "y": 238,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.56,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 1298,
        "y": 239,
        "width": 33,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2072,
      "y": 403,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.648,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 2072,
        "y": 404,
        "width": 35,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1929,
      "y": 1305,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.577,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 1929,
        "y": 1304,
        "width": 34,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2071,
      "y": 220,
      "width": 32,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.678,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 2071,
        "y": 223,
        "width": 37,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1301,
      "y": 1305,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.556,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 1304,
        "y": 1306,
        "width": 31,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1182,
      "y": 1077,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.6,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 1182,
        "y": 1076,
        "width": 33,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2490,
      "y": 773,
      "width": 33,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.629,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 2492,
        "y": 774,
        "width": 35,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2882,
      "y": 1355,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.585,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 2883,
        "y": 1355,
        "width": 32,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1507,
      "y": 360,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.556,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 1507,
        "y": 361,
        "width": 33,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2612,
      "y": 845,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "gate": "nor",
      "code": "12C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.675,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (2 pk in the parts list: 8B, 12C)",
      "found": {
        "x": 2612,
        "y": 846,
        "width": 34,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2049,
      "y": 763,
      "width": 42,
      "height": 46,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: pin number 3 and the corner of the 5B inverter that already has its box"
    },
    {
      "source": 1,
      "x": 2074,
      "y": 775,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.488,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 2074,
        "y": 778,
        "width": 38,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1099,
      "y": 1868,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "gate": "not",
      "code": "15C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.461,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a DM8831 line driver, one input and both outputs (4 pk in the parts list: 15A, 15B, 15C, 17D)",
      "found": {
        "x": 1122,
        "y": 1927,
        "width": 41,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 2410,
      "y": 2245,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.498,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 2412,
        "y": 2248,
        "width": 36,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1663,
      "y": 1999,
      "width": 34,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "12B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.599,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 1665,
        "y": 1999,
        "width": 34,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1035,
      "y": 1220,
      "width": 30,
      "height": 59,
      "kind": "gate",
      "gate": "nor",
      "code": "8B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.679,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (2 pk in the parts list: 8B, 12C)",
      "found": {
        "x": 1036,
        "y": 1219,
        "width": 29,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2135,
      "y": 937,
      "width": 35,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.512,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 2135,
        "y": 942,
        "width": 37,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 408,
      "y": 1674,
      "width": 43,
      "height": 42,
      "kind": "gate",
      "gate": "not",
      "code": "17D",
      "score": 0.371,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "one triangle of a DM8831 driver half found on its own; the whole half has its box"
    },
    {
      "source": 1,
      "x": 1665,
      "y": 2102,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "12A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.531,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (4 pk in the parts list: 5B, 5C, 12A, 12B)",
      "found": {
        "x": 1667,
        "y": 2103,
        "width": 32,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 404,
      "y": 1267,
      "width": 43,
      "height": 38,
      "kind": "gate",
      "gate": "buffer",
      "code": "15B",
      "score": 0.439,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "one triangle of a DM8831 driver half found on its own; the whole half has its box"
    },
    {
      "source": 1,
      "x": 1031,
      "y": 780,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "gate": "nor",
      "code": "12C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.557,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (2 pk in the parts list: 8B, 12C)",
      "found": {
        "x": 1034,
        "y": 784,
        "width": 30,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 408,
      "y": 2089,
      "width": 43,
      "height": 35,
      "kind": "gate",
      "gate": "not",
      "code": "15A",
      "score": 0.426,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "one triangle of a DM8831 driver half found on its own; the whole half has its box"
    },
    {
      "source": 1,
      "x": 1108,
      "y": 1883,
      "width": 50,
      "height": 30,
      "kind": "gate",
      "gate": "buffer",
      "code": "15C",
      "score": 0.357,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "one triangle of a DM8831 driver half found on its own; the whole half has its box"
    },
    {
      "source": 1,
      "x": 1447,
      "y": 686,
      "width": 93,
      "height": 183,
      "kind": "chip",
      "code": "12D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123 one-shot, written 123 (2 pk in the parts list: 12D, 15D)"
    },
    {
      "source": 1,
      "x": 2231,
      "y": 2127,
      "width": 91,
      "height": 178,
      "kind": "chip",
      "code": "15D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123 one-shot, no type written in the box; same symbol as 12D (2 pk 74123 in the parts list: 12D, 15D)"
    },
    {
      "source": 1,
      "x": 1125,
      "y": 1307,
      "width": 90,
      "height": 176,
      "kind": "chip",
      "code": "8D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "flip-flop half with 7474 pin numbers, no type written in the box; the parts list has 1 pk 7474 and 8D is the only place left for it"
    },
    {
      "source": 1,
      "x": 1748,
      "y": 1304,
      "width": 93,
      "height": 176,
      "kind": "chip",
      "code": "8D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "flip-flop half with 7474 pin numbers, no type written in the box; the parts list has 1 pk 7474 and 8D is the only place left for it"
    },
    {
      "source": 1,
      "x": 2520,
      "y": 475,
      "width": 150,
      "height": 160,
      "kind": "chip",
      "code": "3D",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "crystal oscillator, written X-TAL (1 pk in the parts list); the frequency text is smudged; not a chip, no type"
    },
    {
      "source": 1,
      "x": 402,
      "y": 200,
      "width": 60,
      "height": 123,
      "kind": "gate",
      "code": "17B",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a DM8820 line receiver (3 pk in the parts list: 17A, 17B, 17C)"
    },
    {
      "source": 1,
      "x": 403,
      "y": 845,
      "width": 60,
      "height": 118,
      "kind": "gate",
      "code": "17C",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a DM8820 line receiver (3 pk in the parts list: 17A, 17B, 17C)"
    },
    {
      "source": 1,
      "x": 2492,
      "y": 1022,
      "width": 33,
      "height": 117,
      "kind": "gate",
      "code": "5D",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nor; tall box with a cross, 4 inputs and a strobe: half of a 7425 NOR (1 pk in the parts list: 5D)"
    }
  ]
}
