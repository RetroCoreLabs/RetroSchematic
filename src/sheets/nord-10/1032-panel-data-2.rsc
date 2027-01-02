{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 10,
    "modified": "2027-01-02T01:16:55Z"
  },
  "sheet": {
    "id": "2A32",
    "title": "PANEL DATA 2",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 39
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Types printed at the symbol: 8097 (10A and 12A, at both drawn parts of each), 74175 (16A 18A), 74157 (16B 18B 6A 8B), 7417 (10B 12B), 9318 (14A), 7475 (14B), 7445 (10C), 74161 (4A 4B), 7485 (6B), 7442 (12C).\nsheet 1: Types NOT printed at the symbol, taken from the printed parts list together with the symbol shape and the pin numbers: 8C 6C 18C 16C (eight one-shot boxes, two per position, pins 6 7 9 10 12 and 14 15 1 2 4; the list has 4 pk 74123 and no other one-shot), 2A 2B (plain boxes with three inputs, pins 1 2 13 to 12, 3 4 5 to 6, 9 10 11 to 8; 2 pk 7410), 2C (boxes with X, pins 5 6 to 4, 2 3 to 1, 8 9 to 10; 1 pk 7402), 8A (plain boxes with four inputs, pins 1 2 4 5 to 6 and 9 10 12 13 to 8; 1 pk 7420).\nsheet 1: Parts list on the page: 8 stk 1N4151, 8 stk 15 uF, 8 stk 27 Kohm, 17 stk 2.2 Kohm, 8 stk 1 Kohm; 1 pk 7402, 2 pk 7410, 2 pk 7417 (7407), 1 pk 7442, 1 pk 7445, 1 pk 7475, 1 pk 7485, 4 pk 74123, 4 pk 74157, 2 pk 74161, 2 pk 74175, 2 pk 8097, 1 pk 9318, 1 pk 7420; 25 pk. The 25 positions written here give the same counts.\nsheet 1: 10A and 12A are each drawn in two places: the part with pins 2 4 6 10 to 3 5 7 9 and enable pin 1 (top left), and the part with pins 14 12 to 13 11 (10A) or 14 to 13 (12A) and enable pin 15 (bottom right).\nsheet 1: 10B and 12B (7417) are each drawn as one tall box with the inputs on the left and the outputs on the right, no gate symbols. 10B has two more stubs on each side under pins 5 and 6, 12B one more on each side under pins 3 and 4; they carry no pin number and end in nothing.\nsheet 1: The names at circles 5-55 (LE, T9, EXM, OSC, TC0, TC1, CSB, LC0-LC3, CE, CPUR, DECODE, NOOP, PL0-PL3, IDLE, ADREN, DW8-DW15, W8, W9) are the card's own, not the I/O bus names of nord10-io-card-backplane, and no supply circle with a +5V text is drawn: no connector line.\nsheet 1: Resistor pins: pin 1 is the end on the signal line, pin 2 the end on the supply bar. Diode pins: 1 anode, 2 cathode. No reference is printed at any of these parts; they are named after the chip position they stand at. R-8A-1 and R-8A-2 stand in free space right of the 8A gates (the 1k resistors that make ALPHA1 and BETA1).\nsheet 1: Supply bars: +5V is printed at the bar of R-10A-1 (W8) and of R-12A-1 (W12) only. Every other resistor ends on a short bar with no text (R-16A-1, R-18A-1, R-14A-1, R-8A-1, R-8A-2 and the eight 27 K resistors): those ends are open, not put on +5V.\nsheet 1: R-18A-1 (at PB12, circle 89) is drawn as a resistor with no value printed; the one in the same place of the row above (R-16A-1 at PB8) is printed 1K.\nsheet 1: R-12B-1 is the fork mark on the EXMP wire at 12B pin 4: a small U on a stem, printed 2.2K beside it. Its upper end is the open fork, with no supply text: open.\nsheet 1: The same fork mark with NO value stands on 19 more wires, and no part is written for those: W9 W10 W11 (circles 55 56 57), W13 W14 W15 (59 60 61), the wires to 16A pins 5 12 13 (circles 83 85 87), the wires to 18A pins 5 12 13 (circles 91 93 95), and the wires to 14A pins 11 12 13 1 2 3 4 (circles 75 76 77 70 72 73 71). The parts list has 17 stk 2.2 Kohm: the three drawn 2.2K resistors, the EXMP fork and the 13 forks under a 2.2K resistor (3 + 3 + 7) are 17. The list has 8 stk 1 Kohm: in the two PB rows there are R-16A-1 (1K), R-18A-1 (no value) and six forks, 8 in all; R-8A-1 and R-8A-2 (1k) are two more than the list.\nsheet 1: C-14A-1 (on the wire from 14A pin 9) is printed 4700pF. C-14A-2 and C-14A-3 (on the wires from 14A pins 7 and 6) are drawn the same with no value printed. C-14A-1 and C-14A-2 end in a ground symbol; C-14A-3 ends in a filled mark pointing down that is not the same symbol: its far end is open. The parts list has no 4700 pF line.\nsheet 1: Each one-shot half has the same timing parts: the 15 uF capacitor from the first timing pin (6 or 14) to a dot, the 1N4151 diode from that dot (anode) down to the second timing pin (7 or 15, cathode), and the 27 K resistor from the dot to a bar with no text. 15uF and 27K are printed at all eight; the diode type comes from the parts list (8 stk 1N4151, the only diode line).\nsheet 1: T9~ is printed T9 0 with (T5 0) under it, at circle 6 and again at 12A pin 1. The page note says: ( ) follows ECO for 1033/III, 15.11.74.\nsheet 1: ALPHA1 is printed as the Greek letter alpha followed by 1 and the level digit 1; BETA1 is the Greek letter beta followed by 1 and the level digit 1. Written in Latin letters here.\nsheet 1: The wires from 12A pins 5, 7 and 9 (circles 91, 93, 95) are printed 13 0, 14 0 and 15 0 with no letters, where the wire above them is printed PB12 0 and the row above PB8 0 to PB11 0. Each of the three has a flag (at pin 5 and pin 7 the flag stands beside the name, at pin 9 the flag hangs under the wire with no text). The flags PB13 0, PB14 0 and PB15 0 are at 10A pins 13 and 11 and 12A pin 13. The names are not the same as printed, so the nets are kept apart here: 13~ 14~ 15~ and PB13~ PB14~ PB15~. OPEN: whether 13 0 is PB13 0 with the letters left out.\nsheet 1: 12B pin 3 (the input of the buffer that drives EXMP 0) is a short stub with its number and nothing on it.\nsheet 1: The eight inputs of 14A come from circles 74 75 76 77 70 72 73 71 (pins 10 11 12 13 1 2 3 4); no name is printed at any of them. The wire of circle 71 (14A pin 4) also has a flag with no text; nothing on the page can be matched to it. OPEN.\nsheet 1: 14B (7475) outputs: the wires to 10C pins 15, 14, 13 (flags RC0 0, RC1 0, RC2 0) leave the box at pins 9, 15 and 10. Above each, the pin of the other output of the same latch (8, 14, 11) has a short line that runs right, bends down and ends in a dot on that wire. Read as drawn, that ties the two outputs of one latch (Q and not-Q on the 7475) together. ND's own symbol of the 7475 (ND-13.003.01) draws each latch's two outputs as two stacked numbered lines, 0 over 1. What the bend and dot mean here is not settled from the page: pins 8, 14 and 11 are left open, pins 9, 15 and 10 are on the nets.\nsheet 1: 4A and 4B: GND is printed at pin 9; from the dot there a line runs down the left side of the pin 2 field to the joined fields 7 and 10 under the box. The wire to pin 2 crosses that line with no dot.\nsheet 1: 6B pin 13: the number at the wire from 4B pin 13 is a blot in which 1 and 3 can be made out. The other inputs of 6B are printed 15 1 14 12 11 10 9 and 3; of the data inputs of the 7485 only 13 is left.\nsheet 1: 2B pin 13: the number at the wire from circle 12 (TC1) is heavy with ink and reads 13; the other pins of this gate are printed 1, 2 and 12, and on the 7410 the third input of that gate is 13.\nsheet 1: CPUR is on the page with both levels: CPUR 0 at circle 21 (to 2A pins 3 and 1 and 8A pin 12) and CPUR 1 at circle 23 (to 10C pin 12). They are two wires.\nsheet 1: 12C has two more output stubs under pin 9 with no number and nothing on them.\nsheet 1: One-shots: the half with pins 6 7 12 has CSA on pin 10 and the C wire on pin 9; the half with pins 14 15 4 has CSA on pin 2 and the C wire on pin 1. The clear pins (3 and 11) and the other outputs (13 and 5) are not drawn. Row 1 left to right: 8C (C8, D8), 6C (C9, D9), 6C (C10, D10), 8C (C11, D11). Row 2: 18C (C12, D12), 16C (C13, D13), 16C (C14, D14), 18C (C15, D15).\nsheet 1: 8B pins 14 and 13 are two short stubs with their numbers and nothing on them; the output of that part (pin 12) is not drawn.\nsheet 1: 8B pin 9: the number at the lowest output (the wire to 12A pin 14) reads 3 or 9. Pin 3 is printed at the RC0 input of the same box, and the output of the part with inputs 11 and 10 is 9 on the 74157.\nsheet 1: Circles 80 82 84 86 88 90 92 94 stand in a column on one line that ends in the ground symbol.\nPins drawn as unconnected stubs: 12B.3 8B.13 8B.14\nOPEN, pins not settled from the drawing (left out of every net): 14B.11 14B.14 14B.8 C-14A-3.2 R-12B-1.2 R-14A-1.2 R-16A-1.2 R-16C-1.2 R-16C-2.2 R-18A-1.2 R-18C-1.2 R-18C-2.2 R-6C-1.2 R-6C-2.2 R-8A-1.2 R-8A-2.2 R-8C-1.2 R-8C-2.2"
  },
  "parts": [
    {
      "ref": "6B",
      "type": "7485",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "7442",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "7445",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "7475",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "7417",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "7417",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "74123",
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
      "ref": "2A",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "9318",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "C-14A-1",
      "type": "C",
      "confidence": "read",
      "value": "4700PF",
      "page": "1"
    },
    {
      "ref": "C-14A-2",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-14A-3",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-16C-1",
      "type": "C",
      "confidence": "read",
      "value": "15UF",
      "page": "1"
    },
    {
      "ref": "C-16C-2",
      "type": "C",
      "confidence": "read",
      "value": "15UF",
      "page": "1"
    },
    {
      "ref": "C-18C-1",
      "type": "C",
      "confidence": "read",
      "value": "15UF",
      "page": "1"
    },
    {
      "ref": "C-18C-2",
      "type": "C",
      "confidence": "read",
      "value": "15UF",
      "page": "1"
    },
    {
      "ref": "C-6C-1",
      "type": "C",
      "confidence": "read",
      "value": "15UF",
      "page": "1"
    },
    {
      "ref": "C-6C-2",
      "type": "C",
      "confidence": "read",
      "value": "15UF",
      "page": "1"
    },
    {
      "ref": "C-8C-1",
      "type": "C",
      "confidence": "read",
      "value": "15UF",
      "page": "1"
    },
    {
      "ref": "C-8C-2",
      "type": "C",
      "confidence": "read",
      "value": "15UF",
      "page": "1"
    },
    {
      "ref": "D-16C-1",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "D-16C-2",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "D-18C-1",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "D-18C-2",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "D-6C-1",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "D-6C-2",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "D-8C-1",
      "type": "1N4151",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "D-8C-2",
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
      "ref": "R-12B-1",
      "type": "R",
      "confidence": "read",
      "value": "2.2KOHM",
      "page": "1"
    },
    {
      "ref": "R-14A-1",
      "type": "R",
      "confidence": "read",
      "value": "2.2KOHM",
      "page": "1"
    },
    {
      "ref": "R-16A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-16C-1",
      "type": "R",
      "confidence": "read",
      "value": "27KOHM",
      "page": "1"
    },
    {
      "ref": "R-16C-2",
      "type": "R",
      "confidence": "read",
      "value": "27KOHM",
      "page": "1"
    },
    {
      "ref": "R-18A-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18C-1",
      "type": "R",
      "confidence": "read",
      "value": "27KOHM",
      "page": "1"
    },
    {
      "ref": "R-18C-2",
      "type": "R",
      "confidence": "read",
      "value": "27KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-1",
      "type": "R",
      "confidence": "read",
      "value": "27KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-2",
      "type": "R",
      "confidence": "read",
      "value": "27KOHM",
      "page": "1"
    },
    {
      "ref": "R-8A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-8A-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-8C-1",
      "type": "R",
      "confidence": "read",
      "value": "27KOHM",
      "page": "1"
    },
    {
      "ref": "R-8C-2",
      "type": "R",
      "confidence": "read",
      "value": "27KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "2B/6",
      "part": "2B",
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
      "id": "2B/8",
      "part": "2B",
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
      "id": "2B/12",
      "part": "2B",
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
      "id": "2A/6",
      "part": "2A",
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
      "id": "2A/12",
      "part": "2A",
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
      "id": "2A/8",
      "part": "2A",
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
      "id": "2C/4",
      "part": "2C",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "2C/1",
      "part": "2C",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "2C/10",
      "part": "2C",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "8A/6",
      "part": "8A",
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
      "id": "8A/8",
      "part": "8A",
      "kind": "nand",
      "inputs": [
        9,
        10,
        12,
        13
      ],
      "output": 8,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "W8",
      "active": "low",
      "printed": "W8~",
      "pins": [
        {
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        },
        {
          "at": "R-10A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-10A-1.2",
          "confidence": "read"
        },
        {
          "at": "R-12A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "W9",
      "active": "low",
      "printed": "W9~",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "10A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "W10",
      "active": "low",
      "printed": "W10~",
      "pins": [
        {
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "10A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "W11",
      "active": "low",
      "printed": "W11~",
      "pins": [
        {
          "at": "P.57",
          "confidence": "read"
        },
        {
          "at": "10A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T9",
      "active": "low",
      "printed": "T9~",
      "pins": [
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "10A.1",
          "confidence": "read"
        },
        {
          "at": "12A.1",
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
          "at": "10A.3",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "16A.4",
          "confidence": "read"
        },
        {
          "at": "R-16A-1.1",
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
          "at": "10A.5",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "16A.5",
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
          "at": "10A.7",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "16A.12",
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
          "at": "10A.9",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "16A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALPHA1",
      "active": "high",
      "pins": [
        {
          "at": "16A.1",
          "confidence": "read"
        },
        {
          "at": "18A.1",
          "confidence": "read"
        },
        {
          "at": "R-8A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LS",
      "active": "high",
      "pins": [
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "16A.9",
          "confidence": "read"
        },
        {
          "at": "18A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "L8",
      "active": "low",
      "printed": "L8~",
      "pins": [
        {
          "at": "16A.2",
          "confidence": "read"
        },
        {
          "at": "16B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "L9",
      "active": "low",
      "printed": "L9~",
      "pins": [
        {
          "at": "16A.7",
          "confidence": "read"
        },
        {
          "at": "16B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "L10",
      "active": "low",
      "printed": "L10~",
      "pins": [
        {
          "at": "16A.10",
          "confidence": "read"
        },
        {
          "at": "16B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "L11",
      "active": "low",
      "printed": "L11~",
      "pins": [
        {
          "at": "16A.15",
          "confidence": "read"
        },
        {
          "at": "16B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D8",
      "active": "low",
      "printed": "D8~",
      "pins": [
        {
          "at": "8C.12",
          "confidence": "read"
        },
        {
          "at": "16B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D9",
      "active": "low",
      "printed": "D9~",
      "pins": [
        {
          "at": "6C.12",
          "confidence": "read"
        },
        {
          "at": "16B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D10",
      "active": "low",
      "printed": "D10~",
      "pins": [
        {
          "at": "6C.4",
          "confidence": "read"
        },
        {
          "at": "16B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D11",
      "active": "low",
      "printed": "D11~",
      "pins": [
        {
          "at": "8C.4",
          "confidence": "read"
        },
        {
          "at": "16B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LE",
      "active": "high",
      "pins": [
        {
          "at": "2A.12",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        },
        {
          "at": "18B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "16B.15",
          "confidence": "read"
        },
        {
          "at": "18B.15",
          "confidence": "read"
        },
        {
          "at": "14A.5",
          "confidence": "read"
        },
        {
          "at": "C-14A-1.2",
          "confidence": "read"
        },
        {
          "at": "C-14A-2.2",
          "confidence": "read"
        },
        {
          "at": "6A.15",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "4A.7",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "4B.9",
          "confidence": "read"
        },
        {
          "at": "4B.7",
          "confidence": "read"
        },
        {
          "at": "4B.10",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        },
        {
          "at": "8B.11",
          "confidence": "read"
        },
        {
          "at": "8B.15",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "P.84",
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
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "P.94",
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
          "at": "10B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_7",
      "active": "none",
      "pins": [
        {
          "at": "16B.7",
          "confidence": "read"
        },
        {
          "at": "10B.9",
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
          "at": "10B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_9",
      "active": "none",
      "pins": [
        {
          "at": "16B.9",
          "confidence": "read"
        },
        {
          "at": "10B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL8",
      "active": "low",
      "printed": "WL8~",
      "pins": [
        {
          "at": "10B.12",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL9",
      "active": "low",
      "printed": "WL9~",
      "pins": [
        {
          "at": "10B.8",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL10",
      "active": "low",
      "printed": "WL10~",
      "pins": [
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL11",
      "active": "low",
      "printed": "WL11~",
      "pins": [
        {
          "at": "10B.6",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "W12",
      "active": "low",
      "printed": "W12~",
      "pins": [
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        },
        {
          "at": "R-12A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "W13",
      "active": "low",
      "printed": "W13~",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "12A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "W14",
      "active": "low",
      "printed": "W14~",
      "pins": [
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "12A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "W15",
      "active": "low",
      "printed": "W15~",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "12A.10",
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
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "18A.4",
          "confidence": "read"
        },
        {
          "at": "R-18A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13",
      "active": "low",
      "printed": "13~",
      "pins": [
        {
          "at": "12A.5",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "18A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14",
      "active": "low",
      "printed": "14~",
      "pins": [
        {
          "at": "12A.7",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "18A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15",
      "active": "low",
      "printed": "15~",
      "pins": [
        {
          "at": "12A.9",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "18A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "L12",
      "active": "low",
      "printed": "L12~",
      "pins": [
        {
          "at": "18A.2",
          "confidence": "read"
        },
        {
          "at": "18B.3",
          "confidence": "read"
        },
        {
          "at": "6A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "L13",
      "active": "low",
      "printed": "L13~",
      "pins": [
        {
          "at": "18A.7",
          "confidence": "read"
        },
        {
          "at": "18B.6",
          "confidence": "read"
        },
        {
          "at": "6A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "L14",
      "active": "low",
      "printed": "L14~",
      "pins": [
        {
          "at": "18A.10",
          "confidence": "read"
        },
        {
          "at": "18B.13",
          "confidence": "read"
        },
        {
          "at": "6A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "L15",
      "active": "low",
      "printed": "L15~",
      "pins": [
        {
          "at": "18A.15",
          "confidence": "read"
        },
        {
          "at": "18B.10",
          "confidence": "read"
        },
        {
          "at": "6A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D12",
      "active": "low",
      "printed": "D12~",
      "pins": [
        {
          "at": "18C.12",
          "confidence": "read"
        },
        {
          "at": "18B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D13",
      "active": "low",
      "printed": "D13~",
      "pins": [
        {
          "at": "16C.12",
          "confidence": "read"
        },
        {
          "at": "18B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D14",
      "active": "low",
      "printed": "D14~",
      "pins": [
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "18B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D15",
      "active": "low",
      "printed": "D15~",
      "pins": [
        {
          "at": "18C.4",
          "confidence": "read"
        },
        {
          "at": "18B.11",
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
          "at": "12B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_7",
      "active": "none",
      "pins": [
        {
          "at": "18B.7",
          "confidence": "read"
        },
        {
          "at": "12B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_12",
      "active": "none",
      "pins": [
        {
          "at": "18B.12",
          "confidence": "read"
        },
        {
          "at": "12B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_9",
      "active": "none",
      "pins": [
        {
          "at": "18B.9",
          "confidence": "read"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL12",
      "active": "low",
      "printed": "WL12~",
      "pins": [
        {
          "at": "12B.12",
          "confidence": "read"
        },
        {
          "at": "P.66",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL13",
      "active": "low",
      "printed": "WL13~",
      "pins": [
        {
          "at": "12B.8",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL14",
      "active": "low",
      "printed": "WL14~",
      "pins": [
        {
          "at": "12B.10",
          "confidence": "read"
        },
        {
          "at": "P.68",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WL15",
      "active": "low",
      "printed": "WL15~",
      "pins": [
        {
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EXMP",
      "active": "low",
      "printed": "EXMP~",
      "pins": [
        {
          "at": "12B.4",
          "confidence": "read"
        },
        {
          "at": "R-12B-1.1",
          "confidence": "read"
        },
        {
          "at": "14B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_10",
      "active": "none",
      "pins": [
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "14A.10",
          "confidence": "read"
        },
        {
          "at": "R-14A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_11",
      "active": "none",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "14A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_12",
      "active": "none",
      "pins": [
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "14A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_13",
      "active": "none",
      "pins": [
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "14A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_1",
      "active": "none",
      "pins": [
        {
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "14A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_2",
      "active": "none",
      "pins": [
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "14A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_3",
      "active": "none",
      "pins": [
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "14A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_4",
      "active": "none",
      "pins": [
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "14A.4",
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
          "at": "C-14A-1.1",
          "confidence": "read"
        },
        {
          "at": "14B.7",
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
          "at": "C-14A-2.1",
          "confidence": "read"
        },
        {
          "at": "14B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_6",
      "active": "none",
      "pins": [
        {
          "at": "14A.6",
          "confidence": "read"
        },
        {
          "at": "C-14A-3.1",
          "confidence": "read"
        },
        {
          "at": "14B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R8/15",
      "active": "low",
      "printed": "R8/15~",
      "pins": [
        {
          "at": "14A.14",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_15",
      "active": "none",
      "pins": [
        {
          "at": "14A.15",
          "confidence": "read"
        },
        {
          "at": "14B.4",
          "confidence": "read"
        },
        {
          "at": "14B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RC0",
      "active": "low",
      "printed": "RC0~",
      "pins": [
        {
          "at": "14B.9",
          "confidence": "read"
        },
        {
          "at": "10C.15",
          "confidence": "read"
        },
        {
          "at": "2B.1",
          "confidence": "read"
        },
        {
          "at": "2B.3",
          "confidence": "read"
        },
        {
          "at": "8B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RC1",
      "active": "low",
      "printed": "RC1~",
      "pins": [
        {
          "at": "14B.15",
          "confidence": "read"
        },
        {
          "at": "10C.14",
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
          "at": "8B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RC2",
      "active": "low",
      "printed": "RC2~",
      "pins": [
        {
          "at": "14B.10",
          "confidence": "read"
        },
        {
          "at": "10C.13",
          "confidence": "read"
        },
        {
          "at": "2B.5",
          "confidence": "read"
        },
        {
          "at": "2A.4",
          "confidence": "read"
        },
        {
          "at": "2A.2",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "8B.10",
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
          "at": "14B.16",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPUR",
      "active": "high",
      "pins": [
        {
          "at": "P.23",
          "confidence": "read"
        },
        {
          "at": "10C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW12",
      "active": "low",
      "printed": "DW12~",
      "pins": [
        {
          "at": "10C.1",
          "confidence": "read"
        },
        {
          "at": "P.50",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW13",
      "active": "low",
      "printed": "DW13~",
      "pins": [
        {
          "at": "10C.2",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW14",
      "active": "low",
      "printed": "DW14~",
      "pins": [
        {
          "at": "10C.3",
          "confidence": "read"
        },
        {
          "at": "P.52",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW15",
      "active": "low",
      "printed": "DW15~",
      "pins": [
        {
          "at": "10C.4",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW8",
      "active": "low",
      "printed": "DW8~",
      "pins": [
        {
          "at": "10C.5",
          "confidence": "read"
        },
        {
          "at": "P.46",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW10",
      "active": "low",
      "printed": "DW10~",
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
      "name": "DW11",
      "active": "low",
      "printed": "DW11~",
      "pins": [
        {
          "at": "10C.7",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW9",
      "active": "low",
      "printed": "DW9~",
      "pins": [
        {
          "at": "10C.9",
          "confidence": "read"
        },
        {
          "at": "P.47",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ACTLEV",
      "active": "low",
      "printed": "ACTLEV~",
      "pins": [
        {
          "at": "2B.6",
          "confidence": "read"
        },
        {
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "read"
        },
        {
          "at": "2A.9",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PL0",
      "active": "low",
      "printed": "PL0~",
      "pins": [
        {
          "at": "P.26",
          "confidence": "read"
        },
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
      "name": "PL1",
      "active": "low",
      "printed": "PL1~",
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
          "at": "8A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PL2",
      "active": "low",
      "printed": "PL2~",
      "pins": [
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "6A.14",
          "confidence": "read"
        },
        {
          "at": "8A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PL3",
      "active": "low",
      "printed": "PL3~",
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
          "at": "8A.5",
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
          "at": "4A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_7",
      "active": "none",
      "pins": [
        {
          "at": "6A.7",
          "confidence": "read"
        },
        {
          "at": "4A.4",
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
          "at": "4A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_9",
      "active": "none",
      "pins": [
        {
          "at": "6A.9",
          "confidence": "read"
        },
        {
          "at": "4A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BETA1",
      "active": "high",
      "pins": [
        {
          "at": "4A.1",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        },
        {
          "at": "6B.3",
          "confidence": "read"
        },
        {
          "at": "8B.2",
          "confidence": "read"
        },
        {
          "at": "R-8A-2.1",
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
          "at": "2C.6",
          "confidence": "read"
        },
        {
          "at": "2C.3",
          "confidence": "read"
        },
        {
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "4B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LC0",
      "active": "low",
      "printed": "LC0~",
      "pins": [
        {
          "at": "4A.14",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        },
        {
          "at": "12C.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LC1",
      "active": "low",
      "printed": "LC1~",
      "pins": [
        {
          "at": "4A.13",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "6B.14",
          "confidence": "read"
        },
        {
          "at": "12C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LC2",
      "active": "low",
      "printed": "LC2~",
      "pins": [
        {
          "at": "4A.12",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "4B.5",
          "confidence": "read"
        },
        {
          "at": "6B.11",
          "confidence": "read"
        },
        {
          "at": "12C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LC3",
      "active": "low",
      "printed": "LC3~",
      "pins": [
        {
          "at": "4A.11",
          "confidence": "read"
        },
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "12C.12",
          "confidence": "read"
        },
        {
          "at": "2C.8",
          "confidence": "read"
        },
        {
          "at": "2C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_14",
      "active": "none",
      "pins": [
        {
          "at": "4B.14",
          "confidence": "read"
        },
        {
          "at": "6B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_13",
      "active": "none",
      "pins": [
        {
          "at": "4B.13",
          "confidence": "read"
        },
        {
          "at": "6B.13",
          "confidence": "inferred"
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
          "at": "6B.12",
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
          "at": "6B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EQUAL",
      "active": "high",
      "pins": [
        {
          "at": "6B.6",
          "confidence": "read"
        },
        {
          "at": "2A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LC3",
      "active": "high",
      "pins": [
        {
          "at": "2C.10",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OSC",
      "active": "high",
      "pins": [
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "2B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TC0",
      "active": "high",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "2B.10",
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
          "at": "2B.13",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "2B_12",
      "active": "none",
      "pins": [
        {
          "at": "2B.12",
          "confidence": "read"
        },
        {
          "at": "2B.11",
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
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "2A.3",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        },
        {
          "at": "8A.12",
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
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "2A.11",
          "confidence": "read"
        },
        {
          "at": "8A.10",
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
          "at": "2A.13",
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
          "at": "2C.5",
          "confidence": "read"
        },
        {
          "at": "2C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CSA",
      "active": "high",
      "pins": [
        {
          "at": "2C.4",
          "confidence": "read"
        },
        {
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "6C.10",
          "confidence": "read"
        },
        {
          "at": "6C.2",
          "confidence": "read"
        },
        {
          "at": "8C.2",
          "confidence": "read"
        },
        {
          "at": "18C.10",
          "confidence": "read"
        },
        {
          "at": "16C.10",
          "confidence": "read"
        },
        {
          "at": "16C.2",
          "confidence": "read"
        },
        {
          "at": "18C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CSB",
      "active": "high",
      "pins": [
        {
          "at": "2C.1",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C15",
      "active": "low",
      "printed": "C15~",
      "pins": [
        {
          "at": "12C.1",
          "confidence": "read"
        },
        {
          "at": "18C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C14",
      "active": "low",
      "printed": "C14~",
      "pins": [
        {
          "at": "12C.2",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C13",
      "active": "low",
      "printed": "C13~",
      "pins": [
        {
          "at": "12C.3",
          "confidence": "read"
        },
        {
          "at": "16C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C12",
      "active": "low",
      "printed": "C12~",
      "pins": [
        {
          "at": "12C.4",
          "confidence": "read"
        },
        {
          "at": "18C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C11",
      "active": "low",
      "printed": "C11~",
      "pins": [
        {
          "at": "12C.5",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C10",
      "active": "low",
      "printed": "C10~",
      "pins": [
        {
          "at": "12C.6",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C9",
      "active": "low",
      "printed": "C9~",
      "pins": [
        {
          "at": "12C.7",
          "confidence": "read"
        },
        {
          "at": "6C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C8",
      "active": "low",
      "printed": "C8~",
      "pins": [
        {
          "at": "12C.9",
          "confidence": "read"
        },
        {
          "at": "8C.9",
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
          "at": "C-8C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-8C-1_2",
      "active": "none",
      "pins": [
        {
          "at": "C-8C-1.2",
          "confidence": "read"
        },
        {
          "at": "D-8C-1.1",
          "confidence": "read"
        },
        {
          "at": "R-8C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_7",
      "active": "none",
      "pins": [
        {
          "at": "8C.7",
          "confidence": "read"
        },
        {
          "at": "D-8C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_14",
      "active": "none",
      "pins": [
        {
          "at": "8C.14",
          "confidence": "read"
        },
        {
          "at": "C-8C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-8C-2_2",
      "active": "none",
      "pins": [
        {
          "at": "C-8C-2.2",
          "confidence": "read"
        },
        {
          "at": "D-8C-2.1",
          "confidence": "read"
        },
        {
          "at": "R-8C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_15",
      "active": "none",
      "pins": [
        {
          "at": "8C.15",
          "confidence": "read"
        },
        {
          "at": "D-8C-2.2",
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
          "at": "C-6C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-6C-1_2",
      "active": "none",
      "pins": [
        {
          "at": "C-6C-1.2",
          "confidence": "read"
        },
        {
          "at": "D-6C-1.1",
          "confidence": "read"
        },
        {
          "at": "R-6C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_7",
      "active": "none",
      "pins": [
        {
          "at": "6C.7",
          "confidence": "read"
        },
        {
          "at": "D-6C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_14",
      "active": "none",
      "pins": [
        {
          "at": "6C.14",
          "confidence": "read"
        },
        {
          "at": "C-6C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-6C-2_2",
      "active": "none",
      "pins": [
        {
          "at": "C-6C-2.2",
          "confidence": "read"
        },
        {
          "at": "D-6C-2.1",
          "confidence": "read"
        },
        {
          "at": "R-6C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_15",
      "active": "none",
      "pins": [
        {
          "at": "6C.15",
          "confidence": "read"
        },
        {
          "at": "D-6C-2.2",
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
          "at": "C-18C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-18C-1_2",
      "active": "none",
      "pins": [
        {
          "at": "C-18C-1.2",
          "confidence": "read"
        },
        {
          "at": "D-18C-1.1",
          "confidence": "read"
        },
        {
          "at": "R-18C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_7",
      "active": "none",
      "pins": [
        {
          "at": "18C.7",
          "confidence": "read"
        },
        {
          "at": "D-18C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_14",
      "active": "none",
      "pins": [
        {
          "at": "18C.14",
          "confidence": "read"
        },
        {
          "at": "C-18C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-18C-2_2",
      "active": "none",
      "pins": [
        {
          "at": "C-18C-2.2",
          "confidence": "read"
        },
        {
          "at": "D-18C-2.1",
          "confidence": "read"
        },
        {
          "at": "R-18C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_15",
      "active": "none",
      "pins": [
        {
          "at": "18C.15",
          "confidence": "read"
        },
        {
          "at": "D-18C-2.2",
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
          "at": "C-16C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-16C-1_2",
      "active": "none",
      "pins": [
        {
          "at": "C-16C-1.2",
          "confidence": "read"
        },
        {
          "at": "D-16C-1.1",
          "confidence": "read"
        },
        {
          "at": "R-16C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_7",
      "active": "none",
      "pins": [
        {
          "at": "16C.7",
          "confidence": "read"
        },
        {
          "at": "D-16C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_14",
      "active": "none",
      "pins": [
        {
          "at": "16C.14",
          "confidence": "read"
        },
        {
          "at": "C-16C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C-16C-2_2",
      "active": "none",
      "pins": [
        {
          "at": "C-16C-2.2",
          "confidence": "read"
        },
        {
          "at": "D-16C-2.1",
          "confidence": "read"
        },
        {
          "at": "R-16C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_15",
      "active": "none",
      "pins": [
        {
          "at": "16C.15",
          "confidence": "read"
        },
        {
          "at": "D-16C-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDLE",
      "active": "low",
      "printed": "IDLE~",
      "pins": [
        {
          "at": "8A.6",
          "confidence": "read"
        },
        {
          "at": "P.30",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ADREN",
      "active": "low",
      "printed": "ADREN~",
      "pins": [
        {
          "at": "8A.8",
          "confidence": "read"
        },
        {
          "at": "P.31",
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
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "8B.1",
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
          "at": "10A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_7",
      "active": "none",
      "pins": [
        {
          "at": "8B.7",
          "confidence": "read"
        },
        {
          "at": "10A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_9",
      "active": "none",
      "pins": [
        {
          "at": "8B.9",
          "confidence": "inferred"
        },
        {
          "at": "12A.14",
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
          "at": "10A.15",
          "confidence": "read"
        },
        {
          "at": "12A.15",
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
          "at": "10A.13",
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
          "at": "10A.11",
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
          "at": "12A.13",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1032",
    "partNumber": "322031",
    "title": "Panel Data 2",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Front panel data 2.",
    "printVersion": "V",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "II",
        "eco": "0"
      },
      {
        "print": "V",
        "eco": "0"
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322031.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322031.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322031.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322031.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322031.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322031.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322031.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322031.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322031.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322031.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322031.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322031.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1032-panel-data-2-files/sources/2A32-p39.png",
      "title": "2A32 PANEL DATA 2 (book page 39)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 39,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "PANEL DATA 2",
      "source": 1,
      "sheetNumber": "2A32"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1428,
      "y": 1586,
      "width": 125,
      "height": 366,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.841
    },
    {
      "source": 1,
      "x": 801,
      "y": 1590,
      "width": 95,
      "height": 363,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.386
    },
    {
      "source": 1,
      "x": 2053,
      "y": 995,
      "width": 94,
      "height": 333,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0.902
    },
    {
      "source": 1,
      "x": 1160,
      "y": 1589,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.876
    },
    {
      "source": 1,
      "x": 1160,
      "y": 1146,
      "width": 94,
      "height": 332,
      "kind": "chip",
      "ref": "10C",
      "by": "tool",
      "score": 0.9
    },
    {
      "source": 1,
      "x": 1160,
      "y": 167,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0.922
    },
    {
      "source": 1,
      "x": 800,
      "y": 1117,
      "width": 96,
      "height": 361,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0.452
    },
    {
      "source": 1,
      "x": 1160,
      "y": 642,
      "width": 93,
      "height": 364,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0.643
    },
    {
      "source": 1,
      "x": 2054,
      "y": 1586,
      "width": 92,
      "height": 364,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0.933
    },
    {
      "source": 1,
      "x": 801,
      "y": 643,
      "width": 95,
      "height": 363,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0.868
    },
    {
      "source": 1,
      "x": 800,
      "y": 169,
      "width": 96,
      "height": 362,
      "kind": "chip",
      "ref": "16A",
      "by": "tool",
      "score": 0.808
    },
    {
      "source": 1,
      "x": 501,
      "y": 673,
      "width": 65,
      "height": 243,
      "kind": "chip",
      "ref": "12A",
      "by": "tool",
      "score": 0.857
    },
    {
      "source": 1,
      "x": 2321,
      "y": 1867,
      "width": 65,
      "height": 127,
      "kind": "chip",
      "ref": "12A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1428,
      "y": 655,
      "width": 64,
      "height": 364,
      "kind": "chip",
      "ref": "12B",
      "by": "tool",
      "score": 0.773
    },
    {
      "source": 1,
      "x": 471,
      "y": 1575,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "ref": "6A",
      "by": "tool",
      "score": 0.853
    },
    {
      "source": 1,
      "x": 1428,
      "y": 181,
      "width": 64,
      "height": 365,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0.648
    },
    {
      "source": 1,
      "x": 501,
      "y": 198,
      "width": 66,
      "height": 245,
      "kind": "chip",
      "ref": "10A",
      "by": "tool",
      "score": 0.886
    },
    {
      "source": 1,
      "x": 2321,
      "y": 1599,
      "width": 64,
      "height": 127,
      "kind": "chip",
      "ref": "10A",
      "by": "tool",
      "score": 0.344
    },
    {
      "source": 1,
      "x": 2953,
      "y": 577,
      "width": 96,
      "height": 185,
      "kind": "chip",
      "ref": "18C",
      "by": "tool",
      "score": 0.312
    },
    {
      "source": 1,
      "x": 2050,
      "y": 579,
      "width": 93,
      "height": 181,
      "kind": "chip",
      "ref": "18C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2350,
      "y": 578,
      "width": 92,
      "height": 181,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.356
    },
    {
      "source": 1,
      "x": 2650,
      "y": 579,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.373
    },
    {
      "source": 1,
      "x": 2620,
      "y": 1169,
      "width": 35,
      "height": 127,
      "kind": "gate",
      "ref": "8A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.51
    },
    {
      "source": 1,
      "x": 2620,
      "y": 993,
      "width": 36,
      "height": 127,
      "kind": "gate",
      "ref": "8A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.568
    },
    {
      "source": 1,
      "x": 233,
      "y": 2287,
      "width": 35,
      "height": 95,
      "kind": "gate",
      "ref": "2A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.366
    },
    {
      "source": 1,
      "x": 504,
      "y": 2171,
      "width": 34,
      "height": 95,
      "kind": "gate",
      "ref": "2A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.367
    },
    {
      "source": 1,
      "x": 503,
      "y": 2290,
      "width": 35,
      "height": 94,
      "kind": "gate",
      "ref": "2A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.38
    },
    {
      "source": 1,
      "x": 2052,
      "y": 1379,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "2C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.332
    },
    {
      "source": 1,
      "x": 654,
      "y": 2154,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "2C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.585
    },
    {
      "source": 1,
      "x": 652,
      "y": 2065,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "2C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.641
    },
    {
      "source": 1,
      "x": 503,
      "y": 2006,
      "width": 35,
      "height": 97,
      "kind": "gate",
      "ref": "2B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.318
    },
    {
      "source": 1,
      "x": 351,
      "y": 1489,
      "width": 35,
      "height": 96,
      "kind": "gate",
      "ref": "2B",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 383,
      "y": 2082,
      "width": 35,
      "height": 94,
      "kind": "gate",
      "ref": "2B",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2051,
      "y": 224,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2954,
      "y": 221,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2350,
      "y": 219,
      "width": 95,
      "height": 190,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2650,
      "y": 222,
      "width": 95,
      "height": 186,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 471,
      "y": 1148,
      "width": 95,
      "height": 272,
      "kind": "chip",
      "ref": "14A",
      "by": "tool",
      "score": 0.805
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 39,
        "sheetNumber": "2A32",
        "revision": "1032/IV",
        "title": "PANEL DATA 2",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "NORD-10 Operator's Panel Hardware Description (PDF kept outside the repository)",
        "pdfPage": 27,
        "sheetNumber": "2A32",
        "revision": "PANEL DATA 2 1032/IV, 1032/V",
        "confidence": "proven",
        "note": "a copy of the drawing in another document; /V is newer than the book (/IV)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322031-1.jpg",
        "catalogueFile": "322031/322031-Component Side - PCB Version II.jpg",
        "side": "component",
        "version": "II",
        "caption": "Component side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322031-2.jpg",
        "catalogueFile": "322031/322031-Solder Side - PCB Version II.jpg",
        "side": "solder",
        "version": "II",
        "caption": "Solder side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322031-3.jpg",
        "catalogueFile": "322031/322031-Component Side - PCB Version V.jpg",
        "side": "component",
        "version": "V",
        "caption": "Component side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322031-4.jpg",
        "catalogueFile": "322031/322031-Solder Side - PCB Version V.jpg",
        "side": "solder",
        "version": "V",
        "caption": "Solder side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322031-5.jpg",
        "catalogueFile": "322031/322031-Component Side - PCB Version V (nd-322031-5).jpg",
        "side": "component",
        "version": "V",
        "caption": "Component side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322031-6.jpg",
        "catalogueFile": "322031/322031-Solder Side - PCB Version V (nd-322031-6).jpg",
        "side": "solder",
        "version": "V",
        "caption": "Solder side, PCB version V"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322031.html",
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
      "x": 1428,
      "y": 1586,
      "width": 125,
      "height": 366,
      "kind": "chip",
      "code": "6B",
      "type": "7485",
      "readBy": "a person, 2026-12-24",
      "score": 0.841,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7485",
      "found": {
        "x": 1429,
        "y": 1563,
        "width": 123,
        "height": 423
      }
    },
    {
      "source": 1,
      "x": 801,
      "y": 1590,
      "width": 95,
      "height": 363,
      "kind": "chip",
      "code": "4A",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74161; the parts list has 2 pk 74161: 4A, 4B",
      "found": {
        "x": 787,
        "y": 1574,
        "width": 128,
        "height": 353
      }
    },
    {
      "source": 1,
      "x": 2053,
      "y": 995,
      "width": 94,
      "height": 333,
      "kind": "chip",
      "code": "12C",
      "type": "7442",
      "score": 0.902,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7442",
      "found": {
        "x": 2053,
        "y": 932,
        "width": 96,
        "height": 436
      }
    },
    {
      "source": 1,
      "x": 1160,
      "y": 1589,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "code": "4B",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.876,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74161; the parts list has 2 pk 74161: 4A, 4B",
      "found": {
        "x": 1161,
        "y": 1562,
        "width": 92,
        "height": 425
      }
    },
    {
      "source": 1,
      "x": 1160,
      "y": 1146,
      "width": 94,
      "height": 332,
      "kind": "chip",
      "code": "10C",
      "type": "7445",
      "score": 0.9,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7445",
      "found": {
        "x": 1164,
        "y": 1087,
        "width": 84,
        "height": 447
      }
    },
    {
      "source": 1,
      "x": 1160,
      "y": 167,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "code": "16B",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.922,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74157; the parts list has 4 pk 74157: 16B, 18B, 6A, 8B",
      "found": {
        "x": 1162,
        "y": 150,
        "width": 87,
        "height": 424
      }
    },
    {
      "source": 1,
      "x": 800,
      "y": 1117,
      "width": 96,
      "height": 361,
      "kind": "chip",
      "code": "14B",
      "type": "7475",
      "readBy": "a person, 2026-12-24",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7475",
      "found": {
        "x": 800,
        "y": 1112,
        "width": 109,
        "height": 334
      }
    },
    {
      "source": 1,
      "x": 1160,
      "y": 642,
      "width": 93,
      "height": 364,
      "kind": "chip",
      "code": "18B",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.643,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74157; the parts list has 4 pk 74157: 16B, 18B, 6A, 8B",
      "found": {
        "x": 1153,
        "y": 636,
        "width": 107,
        "height": 331
      }
    },
    {
      "source": 1,
      "x": 2054,
      "y": 1586,
      "width": 92,
      "height": 364,
      "kind": "chip",
      "code": "8B",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.933,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74157; the parts list has 4 pk 74157: 16B, 18B, 6A, 8B",
      "found": {
        "x": 2059,
        "y": 1568,
        "width": 79,
        "height": 428
      }
    },
    {
      "source": 1,
      "x": 801,
      "y": 643,
      "width": 95,
      "height": 363,
      "kind": "chip",
      "code": "18A",
      "type": "74175",
      "score": 0.868,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74175; the parts list has 2 pk 74175: 16A, 18A",
      "found": {
        "x": 810,
        "y": 630,
        "width": 81,
        "height": 417
      }
    },
    {
      "source": 1,
      "x": 800,
      "y": 169,
      "width": 96,
      "height": 362,
      "kind": "chip",
      "code": "16A",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.808,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74175; the parts list has 2 pk 74175: 16A, 18A",
      "found": {
        "x": 805,
        "y": 160,
        "width": 82,
        "height": 404
      }
    },
    {
      "source": 1,
      "x": 501,
      "y": 673,
      "width": 65,
      "height": 243,
      "kind": "chip",
      "code": "12A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.857,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of the buffer package 12A, written 8097; the parts list has 2 pk 8097: 10A, 12A",
      "found": {
        "x": 501,
        "y": 551,
        "width": 67,
        "height": 487
      }
    },
    {
      "source": 1,
      "x": 1428,
      "y": 655,
      "width": 64,
      "height": 364,
      "kind": "chip",
      "code": "12B",
      "type": "7417",
      "readBy": "a person, 2026-12-24",
      "score": 0.773,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four open-collector buffers drawn as one box, written 7417; the parts list has 2 pk 7417 (7407): 10B, 12B",
      "found": {
        "x": 1425,
        "y": 608,
        "width": 74,
        "height": 436
      }
    },
    {
      "source": 1,
      "x": 471,
      "y": 1575,
      "width": 94,
      "height": 363,
      "kind": "chip",
      "code": "6A",
      "type": "74157",
      "score": 0.853,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74157; the parts list has 4 pk 74157: 16B, 18B, 6A, 8B",
      "found": {
        "x": 475,
        "y": 1568,
        "width": 80,
        "height": 372
      }
    },
    {
      "source": 1,
      "x": 471,
      "y": 1148,
      "width": 95,
      "height": 272,
      "kind": "chip",
      "code": "14A",
      "readBy": "a person, 2026-12-24",
      "score": 0.805,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 9318; no catalogue file for 9318, type left empty",
      "found": {
        "x": 477,
        "y": 1104,
        "width": 82,
        "height": 356
      }
    },
    {
      "source": 1,
      "x": 1428,
      "y": 181,
      "width": 64,
      "height": 365,
      "kind": "chip",
      "code": "10B",
      "type": "7417",
      "readBy": "a person, 2026-12-24",
      "score": 0.648,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four open-collector buffers drawn as one box, written 7417; the parts list has 2 pk 7417 (7407): 10B, 12B",
      "found": {
        "x": 1427,
        "y": 147,
        "width": 71,
        "height": 406
      }
    },
    {
      "source": 1,
      "x": 501,
      "y": 198,
      "width": 66,
      "height": 245,
      "kind": "chip",
      "code": "10A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.886,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of the buffer package 10A, written 8097; the parts list has 2 pk 8097: 10A, 12A",
      "found": {
        "x": 500,
        "y": 126,
        "width": 69,
        "height": 391
      }
    },
    {
      "source": 1,
      "x": 2187,
      "y": 564,
      "width": 134,
      "height": 187,
      "kind": "chip",
      "score": 0.407,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the wires and signal names between two one-shot halves found as a chip"
    },
    {
      "source": 1,
      "x": 2189,
      "y": 221,
      "width": 130,
      "height": 177,
      "kind": "chip",
      "score": 0.455,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the wires and signal names between two one-shot halves found as a chip"
    },
    {
      "source": 1,
      "x": 2953,
      "y": 577,
      "width": 96,
      "height": 185,
      "kind": "chip",
      "code": "18C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the one-shot 18C; no type in the box; the parts list has 4 pk 74123: 8C, 6C, 18C, 16C",
      "found": {
        "x": 2957,
        "y": 557,
        "width": 91,
        "height": 250
      }
    },
    {
      "source": 1,
      "x": 2492,
      "y": 568,
      "width": 124,
      "height": 181,
      "kind": "chip",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the wires and signal names between two one-shot halves found as a chip"
    },
    {
      "source": 1,
      "x": 2795,
      "y": 221,
      "width": 134,
      "height": 162,
      "kind": "chip",
      "score": 0.35,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the wires and signal names between two one-shot halves found as a chip"
    },
    {
      "source": 1,
      "x": 2350,
      "y": 578,
      "width": 92,
      "height": 181,
      "kind": "chip",
      "code": "16C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the one-shot 16C; no type in the box; the parts list has 4 pk 74123: 8C, 6C, 18C, 16C",
      "found": {
        "x": 2355,
        "y": 559,
        "width": 87,
        "height": 246
      }
    },
    {
      "source": 1,
      "x": 2650,
      "y": 579,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "code": "16C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.373,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the one-shot 16C; no type in the box; the parts list has 4 pk 74123: 8C, 6C, 18C, 16C",
      "found": {
        "x": 2655,
        "y": 561,
        "width": 86,
        "height": 241
      }
    },
    {
      "source": 1,
      "x": 2321,
      "y": 1599,
      "width": 64,
      "height": 127,
      "kind": "chip",
      "code": "10A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.344,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one part of the buffer package 10A, written 8097; the parts list has 2 pk 8097: 10A, 12A",
      "found": {
        "x": 2316,
        "y": 1607,
        "width": 75,
        "height": 116
      }
    },
    {
      "source": 1,
      "x": 2620,
      "y": 1169,
      "width": 35,
      "height": 127,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.51,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input plain box (NAND); the parts list has 1 pk 7420",
      "found": {
        "x": 2623,
        "y": 1190,
        "width": 37,
        "height": 87
      }
    },
    {
      "source": 1,
      "x": 2620,
      "y": 993,
      "width": 36,
      "height": 127,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.568,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input plain box (NAND); the parts list has 1 pk 7420",
      "found": {
        "x": 2623,
        "y": 1013,
        "width": 36,
        "height": 89
      }
    },
    {
      "source": 1,
      "x": 233,
      "y": 2287,
      "width": 35,
      "height": 95,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.366,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input plain box (NAND); the parts list has 2 pk 7410: 2B, 2A",
      "found": {
        "x": 225,
        "y": 2307,
        "width": 50,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2052,
      "y": 1379,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "2C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.332,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 1 pk 7402; three of its four gates are drawn",
      "found": {
        "x": 2037,
        "y": 1373,
        "width": 42,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 504,
      "y": 2171,
      "width": 34,
      "height": 95,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.367,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input plain box (NAND); the parts list has 2 pk 7410: 2B, 2A",
      "found": {
        "x": 500,
        "y": 2189,
        "width": 42,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 503,
      "y": 2290,
      "width": 35,
      "height": 94,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.38,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input plain box (NAND); the parts list has 2 pk 7410: 2B, 2A",
      "found": {
        "x": 502,
        "y": 2299,
        "width": 39,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 654,
      "y": 2154,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "2C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.585,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 1 pk 7402; three of its four gates are drawn",
      "found": {
        "x": 654,
        "y": 2154,
        "width": 32,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 652,
      "y": 2065,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "2C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.641,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 1 pk 7402; three of its four gates are drawn",
      "found": {
        "x": 656,
        "y": 2066,
        "width": 28,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 503,
      "y": 2006,
      "width": 35,
      "height": 97,
      "kind": "gate",
      "gate": "nand",
      "code": "2B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.318,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input plain box (NAND); the parts list has 2 pk 7410: 2B, 2A",
      "found": {
        "x": 502,
        "y": 2012,
        "width": 32,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 2321,
      "y": 1867,
      "width": 65,
      "height": 127,
      "kind": "chip",
      "code": "12A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one part of the buffer package 12A, written 8097; the parts list has 2 pk 8097: 10A, 12A"
    },
    {
      "source": 1,
      "x": 2051,
      "y": 224,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "8C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 8C; no type in the box; the parts list has 4 pk 74123: 8C, 6C, 18C, 16C"
    },
    {
      "source": 1,
      "x": 2954,
      "y": 221,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "8C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 8C; no type in the box; the parts list has 4 pk 74123: 8C, 6C, 18C, 16C"
    },
    {
      "source": 1,
      "x": 2350,
      "y": 219,
      "width": 95,
      "height": 190,
      "kind": "chip",
      "code": "6C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 6C; no type in the box; the parts list has 4 pk 74123: 8C, 6C, 18C, 16C"
    },
    {
      "source": 1,
      "x": 2650,
      "y": 222,
      "width": 95,
      "height": 186,
      "kind": "chip",
      "code": "6C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 6C; no type in the box; the parts list has 4 pk 74123: 8C, 6C, 18C, 16C"
    },
    {
      "source": 1,
      "x": 2050,
      "y": 579,
      "width": 93,
      "height": 181,
      "kind": "chip",
      "code": "18C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 18C; no type in the box; the parts list has 4 pk 74123: 8C, 6C, 18C, 16C"
    },
    {
      "source": 1,
      "x": 351,
      "y": 1489,
      "width": 35,
      "height": 96,
      "kind": "gate",
      "code": "2B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input plain box (NAND); the parts list has 2 pk 7410: 2B, 2A"
    },
    {
      "source": 1,
      "x": 383,
      "y": 2082,
      "width": 35,
      "height": 94,
      "kind": "gate",
      "code": "2B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input plain box (NAND); the parts list has 2 pk 7410: 2B, 2A"
    }
  ]
}
