{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 9,
    "modified": "2027-01-02T01:16:56Z"
  },
  "sheet": {
    "id": "2A36",
    "title": "DISC TRANSCEIVER",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 45
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Types printed at the symbol: 74163 (2C), 7442 (6D), 7474 (4A), 123 (both halves of 4C, written here 74123), 75154 (at the 13A symbol after RRD), 75450N (once, between the two halves of 13D; the catalogue file is 75450).\nsheet 1: Types NOT printed at the symbol, taken from the printed parts list (1 pk 7400, 1 pk 7402, 3 pk 7404, 2 pk 74123, 2 pk 75154, 11 pk 75450N; 23 pk in all) together with the symbol shape and the pin numbers: 2A (one-shot box, pins 6 7 9 10 11 12 as 4C), 2B (boxes with X, pins of the 7402), 6C (plain boxes, pins of the 7400), 4B 9C 9D (boxes with a triangle, pins of the 7404), 6B (the same symbol as 13A), and the ten 75450 drawn as empty dashed outlines (13C 17C 17B 17A 9A 9B 11D 13B 17D 17E).\nsheet 1: 2D is the crystal oscillator (box with a cross, CRYSTAL OSC, 10MHZ printed under it; X-TAL OSC in the parts list). Small text inside the box and a mark at its output wire cannot be read on this scan, so no pin number of 2D is known and its output is written as net 2C_2 with the pin of 2C alone.\nsheet 1: The names at circles 6-55 (C1, WD, DA5-DA15, MB9, MB10, TAS, RTZ ...) are the card's own, not the I/O bus names of nord10-io-card-backplane, and no supply circle is drawn: no connector line.\nsheet 1: Each 75154 symbol (box with an open triangle) has a short line drawn on from its top edge to the right and one from its bottom edge to the left; they end in nothing and carry no number. The threshold pins (1 2 3 14) and pin 9 of 13A and 6B are not drawn.\nsheet 1: 75450: each half is a NAND gate (pin 1 with 2 to 3, pin 1 with 13 to 12) and a transistor (base 4, collector 5, emitter 6; base 11, collector 10, emitter 9). 13D is drawn in full: gate boxes with pins 2 1 3 and 13 12, transistor boxes with pins 4 5 and 11 10, and between gate and transistor two 180 ohm resistors with a 220 pF capacitor to ground from their middle. The other ten are empty dashed outlines of the same shape with only the pin numbers 2 1 3 4 5 and 13 12 11 10.\nsheet 1: Printed NOTE on the page: On all 75450N pin 6 and 9 should be connected to pin 7 (GND). So pins 6 and 9 of all eleven are on GND; at 13D the numbers 6 and 9 are printed at the stubs to circles 60 and 62, at the other chips of the left column the stubs to the circles are drawn without a number.\nsheet 1: 9B: only the half with pins 13 12 11 10 is drawn (and pin 1 on VB); its other half (2 3 4 5) is not drawn. The title block says: 3 Term. flyttet fra 9B til 17A.\nsheet 1: R-13D-6 (pull-up at TA1, circle 63) is drawn as a resistor to a supply bar with no value printed; the one above it at TA0 is printed 100 ohm.\nsheet 1: Only 13D draws its filter (two 180 ohm resistors and a 220 pF capacitor to ground between gate output and transistor base, in each half). The other ten 75450 (13C 17C 17B 17A 9A 9B 11D 13B 17D 17E) are empty dashed outlines with the pin numbers 3 4 and 12 11 printed and nothing drawn between them, so no filter parts, no pins 3 4 12 11 and no gates are written for them (11D pin 12 is kept: its wire to the flag WRITE GATE 1 is drawn, with its gate). The parts list count suggests the same filter is fitted at every driver half in use: 42 stk 180 ohm and 21 stk 220 pF are two and one for each of the 21 halves (ten chips with two halves, 9B with one).\nsheet 1: Transistor pins are written 1 = emitter, 2 = base, 3 = collector. Each 2N2221 is drawn the same way: base at the circled input with 100 ohm to +5V, collector to +5V, emitter to the 75154 input with 470 ohm to ground.\nsheet 1: R-4C-2 is drawn as a resistor with an arrow through it (adjustable), printed 0-50K; the parts list has 1 stk pot 40K. Written as two pins, the wiper is not drawn apart.\nsheet 1: TP1 TP2 TP3 are the circles with a stroke printed Testpunkt 1, Testpunkt 2, Testpunkt 3.\nsheet 1: Supply bars: a short bar across the end of a wire is printed +5V at the three bars of the RRD input and at R-2A-1; the same bar with no text is taken as +5V at every other resistor and transistor. Ground is the usual three-line symbol.\nsheet 1: VB is the far end of the 10 K resistor R-4A-1 from +5V (drawn top right with a flag VB); every pin printed VB is on it.\nsheet 1: The wire from 2C pin 14 turns down, has a dot at the wire to 2B pin 5 and runs on down across the wire from 2C pin 11 (to 2B pin 6) to 2B pin 3. At that crossing there is a small blob, smaller than the two dots beside it; joining there would tie outputs 14 and 11 of 2C together, so it is read as a crossing and 2B pin 3 is on 2C_14 (inferred).\nsheet 1: C1 (level 1): 2B pin 4 goes to circle 25 and to a flag C1; the flag C1 comes back at 2B pin 8.\nsheet 1: 6C pin 1: the number at the upper input of this gate is a blot; the lower input is printed 2 and the output 3, both inputs are on the wire from 2B pin 10.\nsheet 1: DA7: the circled number reads 36 (the second digit has a closed lower loop) but could be taken for 35; inferred.\nsheet 1: 9C at DA11: the output is printed 12; the number at the input is damaged (12 or 13). On a 7404 the gate with output 12 has input 13: inferred.\nsheet 1: DA12: the circled number reads 45, or 46 with the loop of the 6 not closed. Circle 45 is printed clearly at WRITE GATE 0, and the DA circles run 34 36 38 40 42 44 .. 48 50 52, so this one is most likely 46, but that is not what can be read: left open, DA12 has 9C pin 5 alone.\nsheet 1: TAS~ (circle 31) goes to 9B pin 13 and to a flag with no name beside it; TAS 0 is printed at the wire to 2A pin 9.\nsheet 1: DWG~: its circle reads 69, the same as the circle of DEG~ under it (clearly 69). The circles round it run 68 69 70 71, so it is most likely 68 with the lower loop of the 8 lost, but that cannot be read: left open, DWG~ has 11D pin 10 alone.\nsheet 1: WRITE_GATE (level 1) is the flag at 11D pin 12 (the output of the gate half), and it comes back at 6C pin 5.\nsheet 1: At every driver output except TA0, TA1 and DHS0 a small fork-shaped mark stands on the wire dot before the circle, where TA0 and DHS0 have their 100 ohm pull-up and TA1 a resistor with no value (18 marks: TA2-TA8, DRTZ, DHS1, DTAS, DWG, DEG, DRG, DWD, US1-US4). What the mark stands for is not printed; no part is written for it. The parts list has 22 stk 100 ohm; 9 are drawn with the value (7 at the transistors, TA0, DHS0).\nsheet 1: Circles 60 62 64 66 74 76 78 86 88 90 and 58 each end at a short bar inside the outline of their driver, beside the output above them; at 13D the bar carries the emitter pin number (6, 9). They are the ground returns of the lines and are on GND with the emitters.\nsheet 1: 4C pin 5: the number at the lower right output of the left half is a hook that reads as a 5 without its top bar; 5 is an output of the half that has pins 9 10 11 6 7 12. Inferred.\nsheet 1: 4C: the half with pins 1 2 3 15 4 has no capacitor drawn and its pin 14 is not drawn; pin 13 of that half is not drawn either. The output pin 4 has a small circle inside the box.\nsheet 1: RC~ is printed with (READ CLOCK) under it; ONCYL~ with (ON CYLINDER); DIERR~ with (DISC ERROR).\nsheet 1: CEYL~ is the name as it reads on the page (C E Y L).\nsheet 1: Circles 82 (FAULT 0) and 83 (SEEK ERROR 0) are joined on one wire at the base of the transistor; the net has the upper name.\nsheet 1: Circle 26 is printed DIERR 0 , SB7 0: two names on one wire, the first is used.\nsheet 1: Parts list against the drawing: 4 stk 10K (2 drawn: VB and 2A), 42 stk 180 ohm and 21 stk 220 pF (4 and 2 drawn, at 13D), 1 stk 1K (drawn at 2C pin 9), 22 stk 100 ohm (9 drawn with the value), 7 stk 2N2221 (7 drawn), 7 stk 470 ohm (7 drawn), 1 stk pot 40K (drawn 0-50K), 1 stk 22K (not found; a 33K is drawn at 4C pin 15), 1 kond 2.2 uF (drawn at 2A). Drawn but not in the list: 47 pF and 4.7K at 4C.\nOPEN, pins not settled from the drawing (left out of every net): P.46 P.68"
  },
  "parts": [
    {
      "ref": "6D",
      "type": "7442",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "74163",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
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
      "ref": "13A",
      "type": "75154",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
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
      "ref": "4B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9D",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9C",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "75154",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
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
      "ref": "13D",
      "type": "75450",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "75450",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "75450",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9B",
      "type": "75450",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "75450",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "75450",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17D",
      "type": "75450",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17E",
      "type": "75450",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17C",
      "type": "75450",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17B",
      "type": "75450",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17A",
      "type": "75450",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2D",
      "type": "10MHZ",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-13D-1",
      "type": "C",
      "confidence": "read",
      "value": "220PF",
      "page": "1"
    },
    {
      "ref": "C-13D-2",
      "type": "C",
      "confidence": "read",
      "value": "220PF",
      "page": "1"
    },
    {
      "ref": "C-2A-1",
      "type": "C",
      "confidence": "read",
      "value": "2.2UF",
      "page": "1"
    },
    {
      "ref": "C-4C-1",
      "type": "C",
      "confidence": "read",
      "value": "47PF",
      "page": "1"
    },
    {
      "ref": "Q-13A-1",
      "type": "2N2221",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "Q-13A-2",
      "type": "2N2221",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "Q-13A-3",
      "type": "2N2221",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "Q-13A-4",
      "type": "2N2221",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "Q-6B-1",
      "type": "2N2221",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "Q-6B-2",
      "type": "2N2221",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "Q-6B-3",
      "type": "2N2221",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-13A-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-13A-2",
      "type": "R",
      "confidence": "read",
      "value": "470OHM",
      "page": "1"
    },
    {
      "ref": "R-13A-3",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-13A-4",
      "type": "R",
      "confidence": "read",
      "value": "470OHM",
      "page": "1"
    },
    {
      "ref": "R-13A-5",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-13A-6",
      "type": "R",
      "confidence": "read",
      "value": "470OHM",
      "page": "1"
    },
    {
      "ref": "R-13A-7",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-13A-8",
      "type": "R",
      "confidence": "read",
      "value": "470OHM",
      "page": "1"
    },
    {
      "ref": "R-13D-1",
      "type": "R",
      "confidence": "read",
      "value": "180OHM",
      "page": "1"
    },
    {
      "ref": "R-13D-2",
      "type": "R",
      "confidence": "read",
      "value": "180OHM",
      "page": "1"
    },
    {
      "ref": "R-13D-3",
      "type": "R",
      "confidence": "read",
      "value": "180OHM",
      "page": "1"
    },
    {
      "ref": "R-13D-4",
      "type": "R",
      "confidence": "read",
      "value": "180OHM",
      "page": "1"
    },
    {
      "ref": "R-13D-5",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-13D-6",
      "type": "R",
      "confidence": "read",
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
      "ref": "R-2C-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-4A-1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-4C-1",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R-4C-2",
      "type": "R",
      "confidence": "read",
      "value": "50KOHM",
      "page": "1"
    },
    {
      "ref": "R-4C-3",
      "type": "R",
      "confidence": "read",
      "value": "33KOHM",
      "page": "1"
    },
    {
      "ref": "R-6B-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-6B-2",
      "type": "R",
      "confidence": "read",
      "value": "470OHM",
      "page": "1"
    },
    {
      "ref": "R-6B-3",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-6B-4",
      "type": "R",
      "confidence": "read",
      "value": "470OHM",
      "page": "1"
    },
    {
      "ref": "R-6B-5",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-6B-6",
      "type": "R",
      "confidence": "read",
      "value": "470OHM",
      "page": "1"
    },
    {
      "ref": "R-9A-5",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "TP1",
      "type": "TESTPOINT",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "TP2",
      "type": "TESTPOINT",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "TP3",
      "type": "TESTPOINT",
      "confidence": "read",
      "page": "1"
    }
  ],
  "gates": [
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
      "id": "2B/10",
      "part": "2B",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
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
      "id": "9C/2",
      "part": "9C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "9C/4",
      "part": "9C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "9C/10",
      "part": "9C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "9C/12",
      "part": "9C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "9C/6",
      "part": "9C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "9C/8",
      "part": "9C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "9D/2",
      "part": "9D",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "9D/4",
      "part": "9D",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "9D/12",
      "part": "9D",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "9D/8",
      "part": "9D",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13A/13",
      "part": "13A",
      "kind": "not",
      "inputs": [
        4
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "13A/12",
      "part": "13A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "13A/11",
      "part": "13A",
      "kind": "not",
      "inputs": [
        6
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "13A/10",
      "part": "13A",
      "kind": "not",
      "inputs": [
        7
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "6B/13",
      "part": "6B",
      "kind": "not",
      "inputs": [
        4
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "6B/12",
      "part": "6B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "6B/11",
      "part": "6B",
      "kind": "not",
      "inputs": [
        6
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "13D/3",
      "part": "13D",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "13D/12",
      "part": "13D",
      "kind": "nand",
      "inputs": [
        1,
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "11D/12",
      "part": "11D",
      "kind": "nand",
      "inputs": [
        1,
        13
      ],
      "output": 12,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "2C_2",
      "active": "none",
      "pins": [
        {
          "at": "2C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VB",
      "active": "high",
      "pins": [
        {
          "at": "R-4A-1.2",
          "confidence": "read"
        },
        {
          "at": "2C.7",
          "confidence": "read"
        },
        {
          "at": "2C.10",
          "confidence": "read"
        },
        {
          "at": "2C.1",
          "confidence": "read"
        },
        {
          "at": "13D.1",
          "confidence": "read"
        },
        {
          "at": "13C.1",
          "confidence": "read"
        },
        {
          "at": "17C.1",
          "confidence": "read"
        },
        {
          "at": "17B.1",
          "confidence": "read"
        },
        {
          "at": "17A.1",
          "confidence": "read"
        },
        {
          "at": "9A.1",
          "confidence": "read"
        },
        {
          "at": "9B.1",
          "confidence": "read"
        },
        {
          "at": "11D.1",
          "confidence": "read"
        },
        {
          "at": "13B.1",
          "confidence": "read"
        },
        {
          "at": "17D.1",
          "confidence": "read"
        },
        {
          "at": "17E.1",
          "confidence": "read"
        },
        {
          "at": "4A.13",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "4C.11",
          "confidence": "read"
        },
        {
          "at": "4C.3",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "read"
        },
        {
          "at": "2A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-4A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-2C-1.1",
          "confidence": "read"
        },
        {
          "at": "R-13D-5.1",
          "confidence": "read"
        },
        {
          "at": "R-13D-6.1",
          "confidence": "read"
        },
        {
          "at": "R-9A-5.1",
          "confidence": "read"
        },
        {
          "at": "R-13A-1.1",
          "confidence": "read"
        },
        {
          "at": "Q-13A-1.3",
          "confidence": "read"
        },
        {
          "at": "R-6B-1.1",
          "confidence": "read"
        },
        {
          "at": "Q-6B-1.3",
          "confidence": "read"
        },
        {
          "at": "R-4C-2.2",
          "confidence": "read"
        },
        {
          "at": "R-4C-3.1",
          "confidence": "read"
        },
        {
          "at": "R-6B-3.1",
          "confidence": "read"
        },
        {
          "at": "Q-6B-2.3",
          "confidence": "read"
        },
        {
          "at": "R-13A-3.1",
          "confidence": "read"
        },
        {
          "at": "Q-13A-2.3",
          "confidence": "read"
        },
        {
          "at": "R-2A-1.2",
          "confidence": "read"
        },
        {
          "at": "R-13A-5.1",
          "confidence": "read"
        },
        {
          "at": "Q-13A-3.3",
          "confidence": "read"
        },
        {
          "at": "R-13A-7.1",
          "confidence": "read"
        },
        {
          "at": "Q-13A-4.3",
          "confidence": "read"
        },
        {
          "at": "R-6B-5.1",
          "confidence": "read"
        },
        {
          "at": "Q-6B-3.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_9",
      "active": "none",
      "pins": [
        {
          "at": "R-2C-1.2",
          "confidence": "read"
        },
        {
          "at": "2C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_14",
      "active": "none",
      "pins": [
        {
          "at": "2C.14",
          "confidence": "read"
        },
        {
          "at": "2B.5",
          "confidence": "read"
        },
        {
          "at": "2B.3",
          "confidence": "inferred"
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
          "at": "2B.6",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C1",
      "active": "high",
      "pins": [
        {
          "at": "2B.4",
          "confidence": "read"
        },
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "2B.8",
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
          "at": "2B.2",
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
          "at": "2B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WD",
      "active": "low",
      "printed": "WD~",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "2B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2B_13",
      "active": "none",
      "pins": [
        {
          "at": "2B.13",
          "confidence": "read"
        },
        {
          "at": "2B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2B_10",
      "active": "none",
      "pins": [
        {
          "at": "2B.10",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "inferred"
        },
        {
          "at": "6C.2",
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
          "at": "6C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE_GATE",
      "active": "high",
      "pins": [
        {
          "at": "11D.12",
          "confidence": "read"
        },
        {
          "at": "6C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DATA_WRITE",
      "active": "low",
      "printed": "DATA_WRITE~",
      "pins": [
        {
          "at": "6C.6",
          "confidence": "read"
        },
        {
          "at": "13B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA6",
      "active": "high",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "9D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_2",
      "active": "none",
      "pins": [
        {
          "at": "9D.2",
          "confidence": "read"
        },
        {
          "at": "13D.2",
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
          "at": "R-13D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-13D-1_1",
      "active": "none",
      "pins": [
        {
          "at": "R-13D-1.2",
          "confidence": "read"
        },
        {
          "at": "C-13D-1.1",
          "confidence": "read"
        },
        {
          "at": "R-13D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13D_4",
      "active": "none",
      "pins": [
        {
          "at": "R-13D-2.2",
          "confidence": "read"
        },
        {
          "at": "13D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TA0",
      "active": "low",
      "printed": "TA0~",
      "pins": [
        {
          "at": "13D.5",
          "confidence": "read"
        },
        {
          "at": "R-13D-5.2",
          "confidence": "read"
        },
        {
          "at": "P.61",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA7",
      "active": "high",
      "pins": [
        {
          "at": "P.36",
          "confidence": "inferred"
        },
        {
          "at": "9D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_4",
      "active": "none",
      "pins": [
        {
          "at": "9D.4",
          "confidence": "read"
        },
        {
          "at": "13D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13D_12",
      "active": "none",
      "pins": [
        {
          "at": "13D.12",
          "confidence": "read"
        },
        {
          "at": "R-13D-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-13D-2_1",
      "active": "none",
      "pins": [
        {
          "at": "R-13D-3.2",
          "confidence": "read"
        },
        {
          "at": "C-13D-2.1",
          "confidence": "read"
        },
        {
          "at": "R-13D-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13D_11",
      "active": "none",
      "pins": [
        {
          "at": "R-13D-4.2",
          "confidence": "read"
        },
        {
          "at": "13D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TA1",
      "active": "low",
      "printed": "TA1~",
      "pins": [
        {
          "at": "13D.10",
          "confidence": "read"
        },
        {
          "at": "R-13D-6.2",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "C-13D-1.2",
          "confidence": "read"
        },
        {
          "at": "C-13D-2.2",
          "confidence": "read"
        },
        {
          "at": "13D.6",
          "confidence": "read"
        },
        {
          "at": "13D.9",
          "confidence": "read"
        },
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "13C.6",
          "confidence": "inferred"
        },
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "13C.9",
          "confidence": "inferred"
        },
        {
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "17C.6",
          "confidence": "inferred"
        },
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "17C.9",
          "confidence": "inferred"
        },
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "17B.6",
          "confidence": "inferred"
        },
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "17B.9",
          "confidence": "inferred"
        },
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "17A.9",
          "confidence": "inferred"
        },
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "17A.6",
          "confidence": "inferred"
        },
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "9A.6",
          "confidence": "inferred"
        },
        {
          "at": "9A.9",
          "confidence": "inferred"
        },
        {
          "at": "9B.9",
          "confidence": "inferred"
        },
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "9B.6",
          "confidence": "inferred"
        },
        {
          "at": "11D.9",
          "confidence": "inferred"
        },
        {
          "at": "11D.6",
          "confidence": "inferred"
        },
        {
          "at": "13B.6",
          "confidence": "inferred"
        },
        {
          "at": "13B.9",
          "confidence": "inferred"
        },
        {
          "at": "6D.13",
          "confidence": "read"
        },
        {
          "at": "6D.12",
          "confidence": "read"
        },
        {
          "at": "17D.9",
          "confidence": "inferred"
        },
        {
          "at": "17D.6",
          "confidence": "inferred"
        },
        {
          "at": "17E.9",
          "confidence": "inferred"
        },
        {
          "at": "17E.6",
          "confidence": "inferred"
        },
        {
          "at": "R-13A-2.2",
          "confidence": "read"
        },
        {
          "at": "R-6B-2.2",
          "confidence": "read"
        },
        {
          "at": "4C.9",
          "confidence": "read"
        },
        {
          "at": "4C.1",
          "confidence": "read"
        },
        {
          "at": "R-6B-4.2",
          "confidence": "read"
        },
        {
          "at": "R-13A-4.2",
          "confidence": "read"
        },
        {
          "at": "R-13A-6.2",
          "confidence": "read"
        },
        {
          "at": "R-13A-8.2",
          "confidence": "read"
        },
        {
          "at": "R-6B-6.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA8",
      "active": "high",
      "pins": [
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "9C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA9",
      "active": "high",
      "pins": [
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "9C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9C_2",
      "active": "none",
      "pins": [
        {
          "at": "9C.2",
          "confidence": "read"
        },
        {
          "at": "13C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TA2",
      "active": "low",
      "printed": "TA2~",
      "pins": [
        {
          "at": "13C.5",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9C_4",
      "active": "none",
      "pins": [
        {
          "at": "9C.4",
          "confidence": "read"
        },
        {
          "at": "13C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TA3",
      "active": "low",
      "printed": "TA3~",
      "pins": [
        {
          "at": "13C.10",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA10",
      "active": "high",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "9C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA11",
      "active": "high",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "9C.13",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "9C_10",
      "active": "none",
      "pins": [
        {
          "at": "9C.10",
          "confidence": "read"
        },
        {
          "at": "17C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TA4",
      "active": "low",
      "printed": "TA4~",
      "pins": [
        {
          "at": "17C.5",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9C_12",
      "active": "none",
      "pins": [
        {
          "at": "9C.12",
          "confidence": "read"
        },
        {
          "at": "17C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TA5",
      "active": "low",
      "printed": "TA5~",
      "pins": [
        {
          "at": "17C.10",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA12",
      "active": "high",
      "pins": [
        {
          "at": "9C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA13",
      "active": "high",
      "pins": [
        {
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "9D.13",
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
          "at": "17B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TA6",
      "active": "low",
      "printed": "TA6~",
      "pins": [
        {
          "at": "17B.5",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_12",
      "active": "none",
      "pins": [
        {
          "at": "9D.12",
          "confidence": "read"
        },
        {
          "at": "17B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TA7",
      "active": "low",
      "printed": "TA7~",
      "pins": [
        {
          "at": "17B.10",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA14",
      "active": "high",
      "pins": [
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "9D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_8",
      "active": "none",
      "pins": [
        {
          "at": "9D.8",
          "confidence": "read"
        },
        {
          "at": "17A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TA8",
      "active": "low",
      "printed": "TA8~",
      "pins": [
        {
          "at": "17A.10",
          "confidence": "read"
        },
        {
          "at": "P.89",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRTZ",
      "active": "low",
      "printed": "DRTZ~",
      "pins": [
        {
          "at": "17A.5",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RTZ",
      "active": "low",
      "printed": "RTZ~",
      "pins": [
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "17A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA5",
      "active": "high",
      "pins": [
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "4B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA15",
      "active": "high",
      "pins": [
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "9C.9",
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
          "at": "9A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DHS0",
      "active": "low",
      "printed": "DHS0~",
      "pins": [
        {
          "at": "9A.5",
          "confidence": "read"
        },
        {
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "R-9A-5.2",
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
          "at": "9A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DHS1",
      "active": "low",
      "printed": "DHS1~",
      "pins": [
        {
          "at": "9A.10",
          "confidence": "read"
        },
        {
          "at": "P.57",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TAS",
      "active": "low",
      "printed": "TAS~",
      "pins": [
        {
          "at": "P.31",
          "confidence": "read"
        },
        {
          "at": "9B.13",
          "confidence": "read"
        },
        {
          "at": "2A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DTAS",
      "active": "low",
      "printed": "DTAS~",
      "pins": [
        {
          "at": "9B.10",
          "confidence": "read"
        },
        {
          "at": "P.59",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE_GATE",
      "active": "low",
      "printed": "WRITE_GATE~",
      "pins": [
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "11D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ERASE_GATE",
      "active": "low",
      "printed": "ERASE_GATE~",
      "pins": [
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "11D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DWG",
      "active": "low",
      "printed": "DWG~",
      "pins": [
        {
          "at": "11D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEG",
      "active": "low",
      "printed": "DEG~",
      "pins": [
        {
          "at": "11D.5",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ_GATE",
      "active": "low",
      "printed": "READ_GATE~",
      "pins": [
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "13B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRG",
      "active": "low",
      "printed": "DRG~",
      "pins": [
        {
          "at": "13B.5",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DWD",
      "active": "low",
      "printed": "DWD~",
      "pins": [
        {
          "at": "13B.10",
          "confidence": "read"
        },
        {
          "at": "P.70",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB9",
      "active": "high",
      "pins": [
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "6D.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB10",
      "active": "high",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "6D.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6D_1",
      "active": "none",
      "pins": [
        {
          "at": "6D.1",
          "confidence": "read"
        },
        {
          "at": "17D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "US1",
      "active": "low",
      "printed": "US1~",
      "pins": [
        {
          "at": "17D.10",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6D_2",
      "active": "none",
      "pins": [
        {
          "at": "6D.2",
          "confidence": "read"
        },
        {
          "at": "17D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "US2",
      "active": "low",
      "printed": "US2~",
      "pins": [
        {
          "at": "17D.5",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6D_3",
      "active": "none",
      "pins": [
        {
          "at": "6D.3",
          "confidence": "read"
        },
        {
          "at": "17E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "US3",
      "active": "low",
      "printed": "US3~",
      "pins": [
        {
          "at": "17E.10",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6D_4",
      "active": "none",
      "pins": [
        {
          "at": "6D.4",
          "confidence": "read"
        },
        {
          "at": "17E.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "US4",
      "active": "low",
      "printed": "US4~",
      "pins": [
        {
          "at": "17E.5",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RRD",
      "active": "low",
      "printed": "RRD~",
      "pins": [
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "R-13A-1.2",
          "confidence": "read"
        },
        {
          "at": "Q-13A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_4",
      "active": "none",
      "pins": [
        {
          "at": "Q-13A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-13A-2.1",
          "confidence": "read"
        },
        {
          "at": "13A.4",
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
          "at": "4A.12",
          "confidence": "read"
        },
        {
          "at": "TP1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RS",
      "active": "low",
      "printed": "RS~",
      "pins": [
        {
          "at": "4C.12",
          "confidence": "read"
        },
        {
          "at": "4A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RD",
      "active": "high",
      "pins": [
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "TP3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CRC",
      "active": "low",
      "printed": "CRC~",
      "pins": [
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "R-6B-1.2",
          "confidence": "read"
        },
        {
          "at": "Q-6B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_6",
      "active": "none",
      "pins": [
        {
          "at": "Q-6B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-6B-2.1",
          "confidence": "read"
        },
        {
          "at": "6B.6",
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
          "at": "4C.10",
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
          "at": "C-4C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_7",
      "active": "none",
      "pins": [
        {
          "at": "4C.7",
          "confidence": "read"
        },
        {
          "at": "C-4C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-4C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-4C-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-4C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-4C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_15",
      "active": "none",
      "pins": [
        {
          "at": "R-4C-3.2",
          "confidence": "read"
        },
        {
          "at": "4C.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_5",
      "active": "none",
      "pins": [
        {
          "at": "4C.5",
          "confidence": "inferred"
        },
        {
          "at": "4C.2",
          "confidence": "read"
        },
        {
          "at": "TP2.1",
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
          "at": "4C.4",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CREADY",
      "active": "low",
      "printed": "CREADY~",
      "pins": [
        {
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "R-6B-3.2",
          "confidence": "read"
        },
        {
          "at": "Q-6B-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_5",
      "active": "none",
      "pins": [
        {
          "at": "Q-6B-2.1",
          "confidence": "read"
        },
        {
          "at": "R-6B-4.1",
          "confidence": "read"
        },
        {
          "at": "6B.5",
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
          "at": "4B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READY",
      "active": "low",
      "printed": "READY~",
      "pins": [
        {
          "at": "4B.8",
          "confidence": "read"
        },
        {
          "at": "P.47",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CEYL",
      "active": "low",
      "printed": "CEYL~",
      "pins": [
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "R-13A-3.2",
          "confidence": "read"
        },
        {
          "at": "Q-13A-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_6",
      "active": "none",
      "pins": [
        {
          "at": "Q-13A-2.1",
          "confidence": "read"
        },
        {
          "at": "R-13A-4.1",
          "confidence": "read"
        },
        {
          "at": "13A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_11",
      "active": "none",
      "pins": [
        {
          "at": "13A.11",
          "confidence": "read"
        },
        {
          "at": "6C.9",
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
          "at": "C-2A-1.1",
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
          "at": "C-2A-1.2",
          "confidence": "read"
        },
        {
          "at": "R-2A-1.1",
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
          "at": "6C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ONCYL",
      "active": "low",
      "printed": "ONCYL~",
      "pins": [
        {
          "at": "6C.8",
          "confidence": "read"
        },
        {
          "at": "P.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FAULT",
      "active": "low",
      "printed": "FAULT~",
      "pins": [
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "R-13A-5.2",
          "confidence": "read"
        },
        {
          "at": "Q-13A-3.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_7",
      "active": "none",
      "pins": [
        {
          "at": "Q-13A-3.1",
          "confidence": "read"
        },
        {
          "at": "R-13A-6.1",
          "confidence": "read"
        },
        {
          "at": "13A.7",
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
          "at": "6C.13",
          "confidence": "read"
        },
        {
          "at": "6C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DIERR",
      "active": "low",
      "printed": "DIERR~",
      "pins": [
        {
          "at": "6C.11",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SECTOR",
      "active": "low",
      "printed": "SECTOR~",
      "pins": [
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "R-13A-7.2",
          "confidence": "read"
        },
        {
          "at": "Q-13A-4.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_5",
      "active": "none",
      "pins": [
        {
          "at": "Q-13A-4.1",
          "confidence": "read"
        },
        {
          "at": "R-13A-8.1",
          "confidence": "read"
        },
        {
          "at": "13A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_12",
      "active": "none",
      "pins": [
        {
          "at": "13A.12",
          "confidence": "read"
        },
        {
          "at": "4B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SECTOR_CLOCK",
      "active": "low",
      "printed": "SECTOR_CLOCK~",
      "pins": [
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CART_INDEX",
      "active": "low",
      "printed": "CART_INDEX~",
      "pins": [
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "R-6B-5.2",
          "confidence": "read"
        },
        {
          "at": "Q-6B-3.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_4",
      "active": "none",
      "pins": [
        {
          "at": "Q-6B-3.1",
          "confidence": "read"
        },
        {
          "at": "R-6B-6.1",
          "confidence": "read"
        },
        {
          "at": "6B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_13",
      "active": "none",
      "pins": [
        {
          "at": "6B.13",
          "confidence": "read"
        },
        {
          "at": "4B.11",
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
          "at": "4B.10",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1036",
    "partNumber": "322035",
    "title": "Disc Transceiver",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Disc transceiver.",
    "printVersion": "IV",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "II",
        "eco": "2"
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322035.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322035.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322035.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322035.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322035.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322035.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322035.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322035.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322035.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322035.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322035.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322035.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1036-disc-transceiver-files/sources/2A36-p45.png",
      "title": "2A36 DISC TRANSCEIVER (book page 45)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 45,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "DISC TRANSCEIVER",
      "source": 1,
      "sheetNumber": "2A36"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1310,
      "y": 1458,
      "width": 93,
      "height": 335,
      "kind": "chip",
      "ref": "6D",
      "by": "tool",
      "score": 0.476
    },
    {
      "source": 1,
      "x": 381,
      "y": 227,
      "width": 124,
      "height": 335,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0.306
    },
    {
      "source": 1,
      "x": 2675,
      "y": 117,
      "width": 94,
      "height": 186,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.352
    },
    {
      "source": 1,
      "x": 2855,
      "y": 564,
      "width": 94,
      "height": 186,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0.346
    },
    {
      "source": 1,
      "x": 2647,
      "y": 563,
      "width": 93,
      "height": 187,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 978,
      "y": 371,
      "width": 35,
      "height": 69,
      "kind": "gate",
      "ref": "2B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.753
    },
    {
      "source": 1,
      "x": 709,
      "y": 372,
      "width": 34,
      "height": 68,
      "kind": "gate",
      "ref": "2B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.715
    },
    {
      "source": 1,
      "x": 620,
      "y": 268,
      "width": 36,
      "height": 68,
      "kind": "gate",
      "ref": "2B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.812
    },
    {
      "source": 1,
      "x": 889,
      "y": 386,
      "width": 36,
      "height": 69,
      "kind": "gate",
      "ref": "2B",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.847
    },
    {
      "source": 1,
      "x": 2526,
      "y": 355,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "ref": "13A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.728
    },
    {
      "source": 1,
      "x": 2530,
      "y": 1813,
      "width": 64,
      "height": 68,
      "kind": "gate",
      "ref": "13A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.658
    },
    {
      "source": 1,
      "x": 2528,
      "y": 1337,
      "width": 65,
      "height": 68,
      "kind": "gate",
      "ref": "13A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.764
    },
    {
      "source": 1,
      "x": 1372,
      "y": 2265,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "ref": "13A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.715
    },
    {
      "source": 1,
      "x": 1187,
      "y": 465,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "6C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.777
    },
    {
      "source": 1,
      "x": 1067,
      "y": 449,
      "width": 35,
      "height": 69,
      "kind": "gate",
      "ref": "6C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.669
    },
    {
      "source": 1,
      "x": 2856,
      "y": 1322,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "6C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.702
    },
    {
      "source": 1,
      "x": 2649,
      "y": 1799,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "6C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.76
    },
    {
      "source": 1,
      "x": 1490,
      "y": 2260,
      "width": 34,
      "height": 72,
      "kind": "gate",
      "ref": "4B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.648
    },
    {
      "source": 1,
      "x": 2443,
      "y": 2263,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "4B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.634
    },
    {
      "source": 1,
      "x": 1454,
      "y": 144,
      "width": 35,
      "height": 70,
      "kind": "gate",
      "ref": "4B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.689
    },
    {
      "source": 1,
      "x": 2646,
      "y": 952,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "4B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.753
    },
    {
      "source": 1,
      "x": 620,
      "y": 388,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "ref": "4B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.7
    },
    {
      "source": 1,
      "x": 798,
      "y": 370,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "ref": "4B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.768
    },
    {
      "source": 1,
      "x": 385,
      "y": 1820,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "9D",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.767
    },
    {
      "source": 1,
      "x": 387,
      "y": 2000,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "ref": "9D",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.694
    },
    {
      "source": 1,
      "x": 382,
      "y": 838,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "9D",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.865
    },
    {
      "source": 1,
      "x": 381,
      "y": 688,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "9D",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.714
    },
    {
      "source": 1,
      "x": 384,
      "y": 1492,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "9C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.655
    },
    {
      "source": 1,
      "x": 382,
      "y": 1017,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "9C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.837
    },
    {
      "source": 1,
      "x": 1454,
      "y": 292,
      "width": 36,
      "height": 72,
      "kind": "gate",
      "ref": "9C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.76
    },
    {
      "source": 1,
      "x": 382,
      "y": 1165,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "9C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.765
    },
    {
      "source": 1,
      "x": 383,
      "y": 1343,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "9C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.713
    },
    {
      "source": 1,
      "x": 385,
      "y": 1671,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "9C",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.689
    },
    {
      "source": 1,
      "x": 2528,
      "y": 952,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "ref": "6B",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.439
    },
    {
      "source": 1,
      "x": 2323,
      "y": 2262,
      "width": 65,
      "height": 68,
      "kind": "gate",
      "ref": "6B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.756
    },
    {
      "source": 1,
      "x": 2526,
      "y": 655,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "ref": "6B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.623
    },
    {
      "source": 1,
      "x": 2706,
      "y": 1100,
      "width": 96,
      "height": 184,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 442,
      "y": 688,
      "width": 421,
      "height": 257,
      "kind": "chip",
      "ref": "13D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 440,
      "y": 1016,
      "width": 424,
      "height": 255,
      "kind": "chip",
      "ref": "13C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1515,
      "y": 148,
      "width": 420,
      "height": 257,
      "kind": "chip",
      "ref": "9A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1515,
      "y": 477,
      "width": 421,
      "height": 257,
      "kind": "chip",
      "ref": "9B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1516,
      "y": 805,
      "width": 421,
      "height": 256,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1516,
      "y": 1132,
      "width": 421,
      "height": 256,
      "kind": "chip",
      "ref": "13B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1517,
      "y": 1458,
      "width": 421,
      "height": 257,
      "kind": "chip",
      "ref": "17D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1518,
      "y": 1786,
      "width": 421,
      "height": 257,
      "kind": "chip",
      "ref": "17E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 443,
      "y": 1342,
      "width": 422,
      "height": 257,
      "kind": "chip",
      "ref": "17C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 443,
      "y": 1670,
      "width": 425,
      "height": 258,
      "kind": "chip",
      "ref": "17B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 447,
      "y": 1999,
      "width": 420,
      "height": 260,
      "kind": "chip",
      "ref": "17A",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 45,
        "sheetNumber": "2A36",
        "revision": "1036/IV",
        "title": "DISC TRANSCEIVER",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322035-1.jpg",
        "catalogueFile": "322035/322035-Component Side - PCB Version II.jpg",
        "side": "component",
        "version": "II",
        "caption": "Component side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322035-2.jpg",
        "catalogueFile": "322035/322035-Solder Side - PCB Version II.jpg",
        "side": "solder",
        "version": "II",
        "caption": "Solder side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322035-3.jpg",
        "catalogueFile": "322035/322035-Component Side - PCB Version IV.jpg",
        "side": "component",
        "version": "IV",
        "caption": "Component side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322035-4.jpg",
        "catalogueFile": "322035/322035-Solder Side - PCB Version IV.jpg",
        "side": "solder",
        "version": "IV",
        "caption": "Solder side, PCB version IV"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322035.html",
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
      "x": 1310,
      "y": 1458,
      "width": 93,
      "height": 335,
      "kind": "chip",
      "code": "6D",
      "type": "7442",
      "score": 0.476,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7442",
      "found": {
        "x": 1312,
        "y": 1411,
        "width": 93,
        "height": 414
      }
    },
    {
      "source": 1,
      "x": 381,
      "y": 227,
      "width": 124,
      "height": 335,
      "kind": "chip",
      "code": "2C",
      "type": "74163",
      "readBy": "a person, 2026-12-24",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74163",
      "found": {
        "x": 390,
        "y": 222,
        "width": 111,
        "height": 232
      }
    },
    {
      "source": 1,
      "x": 2675,
      "y": 117,
      "width": 94,
      "height": 186,
      "kind": "chip",
      "code": "4A",
      "type": "7474",
      "score": 0.352,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7474; one half of the package is drawn",
      "found": {
        "x": 2679,
        "y": 115,
        "width": 87,
        "height": 222
      }
    },
    {
      "source": 1,
      "x": 2855,
      "y": 564,
      "width": 94,
      "height": 186,
      "kind": "chip",
      "code": "4C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.346,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the one-shot 4C, written 123; the parts list has 2 pk 74123: 4C, 2A",
      "found": {
        "x": 2854,
        "y": 564,
        "width": 88,
        "height": 212
      }
    },
    {
      "source": 1,
      "x": 2645,
      "y": 544,
      "width": 97,
      "height": 213,
      "kind": "gate",
      "gate": "other",
      "code": "4C",
      "type": "74123",
      "readBy": "carried from chip box 4 at 4C, settled by a person",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "one half of the one-shot 4C found as a gate; it has its own chip box"
    },
    {
      "source": 1,
      "x": 2677,
      "y": 101,
      "width": 91,
      "height": 187,
      "kind": "gate",
      "gate": "other",
      "code": "4A",
      "type": "7474",
      "readBy": "carried from chip box 3 at 4A, settled by a person",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the flip-flop 4A found as a gate; it has its own chip box"
    },
    {
      "source": 1,
      "x": 187,
      "y": 311,
      "width": 71,
      "height": 46,
      "kind": "gate",
      "gate": "or",
      "score": 0.414,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of the crystal oscillator 2D found as a gate; the oscillator has its own box"
    },
    {
      "source": 1,
      "x": 978,
      "y": 371,
      "width": 35,
      "height": 69,
      "kind": "gate",
      "gate": "nor",
      "code": "2B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.753,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 1 pk 7402",
      "found": {
        "x": 977,
        "y": 371,
        "width": 40,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 471,
      "y": 833,
      "width": 38,
      "height": 72,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.475,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a symbol drawn inside the dashed outline of the driver 13D (75450N) found as a gate; the outline has its own chip box"
    },
    {
      "source": 1,
      "x": 2526,
      "y": 355,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "13A",
      "type": "75154",
      "readBy": "a person, 2026-12-24",
      "score": 0.728,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an open triangle (line receiver); 75154 is written at the first 13A; the parts list has 2 pk 75154: 13A, 6B",
      "found": {
        "x": 2524,
        "y": 364,
        "width": 51,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 471,
      "y": 699,
      "width": 36,
      "height": 72,
      "kind": "gate",
      "gate": "nand",
      "score": 0.863,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a symbol drawn inside the dashed outline of the driver 13D (75450N) found as a gate; the outline has its own chip box"
    },
    {
      "source": 1,
      "x": 709,
      "y": 372,
      "width": 34,
      "height": 68,
      "kind": "gate",
      "gate": "nor",
      "code": "2B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.715,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 1 pk 7402",
      "found": {
        "x": 709,
        "y": 372,
        "width": 35,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 620,
      "y": 268,
      "width": 36,
      "height": 68,
      "kind": "gate",
      "gate": "nor",
      "code": "2B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.812,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 1 pk 7402",
      "found": {
        "x": 620,
        "y": 269,
        "width": 36,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1187,
      "y": 465,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.777,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 1 pk 7400",
      "found": {
        "x": 1185,
        "y": 472,
        "width": 40,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2530,
      "y": 1813,
      "width": 64,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "13A",
      "type": "75154",
      "readBy": "a person, 2026-12-24",
      "score": 0.658,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an open triangle (line receiver); 75154 is written at the first 13A; the parts list has 2 pk 75154: 13A, 6B",
      "found": {
        "x": 2528,
        "y": 1822,
        "width": 50,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 2528,
      "y": 1337,
      "width": 65,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "13A",
      "type": "75154",
      "readBy": "a person, 2026-12-24",
      "score": 0.764,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an open triangle (line receiver); 75154 is written at the first 13A; the parts list has 2 pk 75154: 13A, 6B",
      "found": {
        "x": 2527,
        "y": 1343,
        "width": 44,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 803,
      "y": 831,
      "width": 29,
      "height": 76,
      "kind": "gate",
      "gate": "not",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a symbol drawn inside the dashed outline of the driver 13D (75450N) found as a gate; the outline has its own chip box"
    },
    {
      "source": 1,
      "x": 1490,
      "y": 2260,
      "width": 34,
      "height": 72,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.648,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404: 4B, 9C, 9D",
      "found": {
        "x": 1492,
        "y": 2267,
        "width": 36,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 889,
      "y": 386,
      "width": 36,
      "height": 69,
      "kind": "gate",
      "gate": "nor",
      "code": "2B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.847,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 1 pk 7402",
      "found": {
        "x": 890,
        "y": 389,
        "width": 32,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 801,
      "y": 696,
      "width": 28,
      "height": 75,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a symbol drawn inside the dashed outline of the driver 13D (75450N) found as a gate; the outline has its own chip box"
    },
    {
      "source": 1,
      "x": 385,
      "y": 1820,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "9D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.767,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404: 4B, 9C, 9D",
      "found": {
        "x": 386,
        "y": 1824,
        "width": 40,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 387,
      "y": 2000,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "9D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.694,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404: 4B, 9C, 9D",
      "found": {
        "x": 386,
        "y": 2006,
        "width": 41,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 384,
      "y": 1492,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "9C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.655,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404: 4B, 9C, 9D",
      "found": {
        "x": 384,
        "y": 1499,
        "width": 42,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 2528,
      "y": 952,
      "width": 63,
      "height": 66,
      "kind": "gate",
      "gate": "buffer",
      "code": "6B",
      "type": "75154",
      "readBy": "a person, 2026-12-24",
      "score": 0.439,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an open triangle (line receiver); 75154 is written at the first 13A; the parts list has 2 pk 75154: 13A, 6B",
      "found": {
        "x": 2528,
        "y": 965,
        "width": 49,
        "height": 41
      }
    },
    {
      "source": 1,
      "x": 1067,
      "y": 449,
      "width": 35,
      "height": 69,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.669,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 1 pk 7400",
      "found": {
        "x": 1068,
        "y": 454,
        "width": 34,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 382,
      "y": 1017,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "9C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.837,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404: 4B, 9C, 9D",
      "found": {
        "x": 383,
        "y": 1024,
        "width": 37,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1454,
      "y": 292,
      "width": 36,
      "height": 72,
      "kind": "gate",
      "gate": "not",
      "code": "9C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.76,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404: 4B, 9C, 9D",
      "found": {
        "x": 1457,
        "y": 303,
        "width": 35,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 409,
      "y": 1832,
      "width": 42,
      "height": 45,
      "kind": "gate",
      "gate": "nand",
      "code": "9D",
      "score": 0.355,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the output wire and pin number of the inverter 9D found as a gate; the inverter has its own box"
    },
    {
      "source": 1,
      "x": 2323,
      "y": 2262,
      "width": 65,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "type": "75154",
      "readBy": "a person, 2026-12-24",
      "score": 0.756,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an open triangle (line receiver); 75154 is written at the first 13A; the parts list has 2 pk 75154: 13A, 6B",
      "found": {
        "x": 2325,
        "y": 2271,
        "width": 41,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 382,
      "y": 838,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "9D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.865,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404: 4B, 9C, 9D",
      "found": {
        "x": 382,
        "y": 846,
        "width": 39,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 382,
      "y": 1165,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "9C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.765,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404: 4B, 9C, 9D",
      "found": {
        "x": 384,
        "y": 1172,
        "width": 36,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2856,
      "y": 1322,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.702,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 1 pk 7400",
      "found": {
        "x": 2855,
        "y": 1334,
        "width": 38,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 381,
      "y": 688,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "9D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.714,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404: 4B, 9C, 9D",
      "found": {
        "x": 383,
        "y": 697,
        "width": 37,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2443,
      "y": 2263,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.634,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404: 4B, 9C, 9D",
      "found": {
        "x": 2446,
        "y": 2267,
        "width": 33,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1454,
      "y": 144,
      "width": 35,
      "height": 70,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.689,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404: 4B, 9C, 9D",
      "found": {
        "x": 1458,
        "y": 155,
        "width": 33,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 383,
      "y": 1343,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "9C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.713,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404: 4B, 9C, 9D",
      "found": {
        "x": 386,
        "y": 1349,
        "width": 34,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 2646,
      "y": 952,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.753,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404: 4B, 9C, 9D",
      "found": {
        "x": 2648,
        "y": 959,
        "width": 36,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 620,
      "y": 388,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.7,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404: 4B, 9C, 9D",
      "found": {
        "x": 622,
        "y": 400,
        "width": 39,
        "height": 44
      }
    },
    {
      "source": 1,
      "x": 385,
      "y": 1671,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "9C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.689,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404: 4B, 9C, 9D",
      "found": {
        "x": 387,
        "y": 1680,
        "width": 38,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 798,
      "y": 370,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "4B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.768,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 3 pk 7404: 4B, 9C, 9D",
      "found": {
        "x": 800,
        "y": 382,
        "width": 35,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 2526,
      "y": 655,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "type": "75154",
      "readBy": "a person, 2026-12-24",
      "score": 0.623,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an open triangle (line receiver); 75154 is written at the first 13A; the parts list has 2 pk 75154: 13A, 6B",
      "found": {
        "x": 2530,
        "y": 664,
        "width": 33,
        "height": 44
      }
    },
    {
      "source": 1,
      "x": 1372,
      "y": 2265,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "13A",
      "type": "75154",
      "readBy": "a person, 2026-12-24",
      "score": 0.715,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an open triangle (line receiver); 75154 is written at the first 13A; the parts list has 2 pk 75154: 13A, 6B",
      "found": {
        "x": 1376,
        "y": 2276,
        "width": 35,
        "height": 41
      }
    },
    {
      "source": 1,
      "x": 2649,
      "y": 1799,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.76,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 1 pk 7400",
      "found": {
        "x": 2652,
        "y": 1811,
        "width": 26,
        "height": 37
      }
    },
    {
      "source": 1,
      "x": 2647,
      "y": 563,
      "width": 93,
      "height": 187,
      "kind": "chip",
      "code": "4C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 4C, written 123; the parts list has 2 pk 74123: 4C, 2A"
    },
    {
      "source": 1,
      "x": 2706,
      "y": 1100,
      "width": 96,
      "height": 184,
      "kind": "chip",
      "code": "2A",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 2A; no type written in the box; the parts list has 2 pk 74123: 4C, 2A"
    },
    {
      "source": 1,
      "x": 174,
      "y": 271,
      "width": 122,
      "height": 125,
      "kind": "chip",
      "code": "2D",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "crystal oscillator 2D (X-TAL OSC of the parts list), not a chip with a catalogue type"
    },
    {
      "source": 1,
      "x": 442,
      "y": 688,
      "width": 421,
      "height": 257,
      "kind": "chip",
      "code": "13D",
      "type": "75450",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "dashed outline of the dual driver 13D, 75450N (written at 13D; the note on the drawing and the parts list say 11 pk 75450N); one box round the whole outline"
    },
    {
      "source": 1,
      "x": 440,
      "y": 1016,
      "width": 424,
      "height": 255,
      "kind": "chip",
      "code": "13C",
      "type": "75450",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "dashed outline of the dual driver 13C, 75450N (written at 13D; the note on the drawing and the parts list say 11 pk 75450N); one box round the whole outline"
    },
    {
      "source": 1,
      "x": 1515,
      "y": 148,
      "width": 420,
      "height": 257,
      "kind": "chip",
      "code": "9A",
      "type": "75450",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "dashed outline of the dual driver 9A, 75450N (written at 13D; the note on the drawing and the parts list say 11 pk 75450N); one box round the whole outline"
    },
    {
      "source": 1,
      "x": 1515,
      "y": 477,
      "width": 421,
      "height": 257,
      "kind": "chip",
      "code": "9B",
      "type": "75450",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "dashed outline of the dual driver 9B, 75450N (written at 13D; the note on the drawing and the parts list say 11 pk 75450N); one box round the whole outline"
    },
    {
      "source": 1,
      "x": 1516,
      "y": 805,
      "width": 421,
      "height": 256,
      "kind": "chip",
      "code": "11D",
      "type": "75450",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "dashed outline of the dual driver 11D, 75450N (written at 13D; the note on the drawing and the parts list say 11 pk 75450N); one box round the whole outline"
    },
    {
      "source": 1,
      "x": 1516,
      "y": 1132,
      "width": 421,
      "height": 256,
      "kind": "chip",
      "code": "13B",
      "type": "75450",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "dashed outline of the dual driver 13B, 75450N (written at 13D; the note on the drawing and the parts list say 11 pk 75450N); one box round the whole outline"
    },
    {
      "source": 1,
      "x": 1517,
      "y": 1458,
      "width": 421,
      "height": 257,
      "kind": "chip",
      "code": "17D",
      "type": "75450",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "dashed outline of the dual driver 17D, 75450N (written at 13D; the note on the drawing and the parts list say 11 pk 75450N); one box round the whole outline"
    },
    {
      "source": 1,
      "x": 1518,
      "y": 1786,
      "width": 421,
      "height": 257,
      "kind": "chip",
      "code": "17E",
      "type": "75450",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "dashed outline of the dual driver 17E, 75450N (written at 13D; the note on the drawing and the parts list say 11 pk 75450N); one box round the whole outline"
    },
    {
      "source": 1,
      "x": 443,
      "y": 1342,
      "width": 422,
      "height": 257,
      "kind": "chip",
      "code": "17C",
      "type": "75450",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "dashed outline of the dual driver 17C, 75450N (written at 13D; the note on the drawing and the parts list say 11 pk 75450N); one box round the whole outline"
    },
    {
      "source": 1,
      "x": 443,
      "y": 1670,
      "width": 425,
      "height": 258,
      "kind": "chip",
      "code": "17B",
      "type": "75450",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "dashed outline of the dual driver 17B, 75450N (written at 13D; the note on the drawing and the parts list say 11 pk 75450N); one box round the whole outline"
    },
    {
      "source": 1,
      "x": 447,
      "y": 1999,
      "width": 420,
      "height": 260,
      "kind": "chip",
      "code": "17A",
      "type": "75450",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "dashed outline of the dual driver 17A, 75450N (written at 13D; the note on the drawing and the parts list say 11 pk 75450N); one box round the whole outline"
    }
  ]
}
