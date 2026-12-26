{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 8,
    "modified": "2026-12-25T23:45:15Z"
  },
  "sheet": {
    "id": "2A80",
    "title": "SMD UNIT CONTROL",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 96
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list as printed: 2 pk VP5, 1 7400, 1 7402, 2 7403, 1 7404, 1 7410, 1 7445, 1 7451, 2 7485, 2 74123, 1 74191, 1 7474, 3 75107, 1 75108, 1 75110, 1 DC10-35T, 1 SWITCH, Total: 23 pk. The list has no 74174 line, but 8A is drawn with 74174 written in its box: 24 positions are drawn (the 23 of the list and 8A).\nsheet 1: Line receivers 18B, 16A, 16C, 18C: no type is written at any of them. The parts list has 3 pk 75107 and 1 pk 75108. 16A is the one pack drawn with a double line after the triangle (the open-collector mark of this drawing style, as on the 7403 gates) and its two outputs go straight to plug pins 22 and 20; the other three are drawn with a plain box round the code. From that 16A is written as the 75108 and 18B, 16C, 18C as 75107. This is worked out, not printed. The two types have the same pins.\nsheet 1: 18A: no type written; a box with a triangle and plus and minus outputs, pins 1, 2, 3 to 13, 12 and 5, 6, 4, 10 to 8, 9 fit the 75110 (1 pk in the parts list).\nsheet 1: 12C: DC10-35T is written in the box; the catalogue file is DC1035T.\nsheet 1: 4C and 14B: no type in the box; pins 1, 2, 3, 4, 13, 14, 15 and 9, 10, 11, 5, 6, 7 fit the 74123 (2 pk in the parts list). 14B has one half drawn.\nsheet 1: The plug: the card file's connector catalogue has one NORD-10 connector, nord10-io-card-backplane, and it is used here for the pin numbers only. The names printed at circles 4-55 on this page (ST0-ST7, M4, M5, M6, DA0-DA3, US0-US2, MC, TRANSFER, EQUAL, M6C, WRC, RDD, RC, SI, SB7, WD) are not the I/O bus names of that file.\nsheet 1: Every line receiver input pair is drawn the same way: the line from the circle has a dot where an 82 ohm resistor goes to a ground symbol, then a 470 ohm resistor in series to the receiver pin. Resistor pin 1 is the line end, pin 2 the ground, supply or receiver end. The drawing prints no names or pin numbers for the resistors.\nsheet 1: 18B pins 1 (plus) and 2 (minus): SERCL level 1 to pin 1, level 0 to pin 2. Pins 5 and 6 each on a line marked H.\nsheet 1: 18A pins 1 and 2 are joined by a bracket with a dot on the DSERC line; pin 3 on H.\nsheet 1: SERC is printed with level digit 1 at the diamond after 18B pin 4, at 12C pin 1 and at 14B pin 2; the wire from 18B pin 4 also runs down to 12B pin 2.\nsheet 1: USL: besides the 82 and 470 ohm, a 2,7k from the level 1 line up to a bar marked -5V and a 2,7k from the level 0 line down to a bar marked +5V. The same is drawn on the SEEKEL pair.\nsheet 1: 16A: here the level 1 line goes to the minus input (pin 2, pin 11) and the level 0 line to the plus input (pin 1, pin 12), the other way round from 18B pins 1, 2. Strobe pins 5 and 8 on US level 1, pin 6 on H.\nsheet 1: 16C pin 5 (the strobe of the half with pins 1, 2, 4) is not drawn at the SEEKE receiver: that half shows only pins 1, 2 and 4. Pin 6 is drawn at the SECT half, on H.\nsheet 1: 18C: pins 2 (minus, level 1 line), 1 (plus, level 0 line), 5 (H) and 4 are drawn. Pin 6, the strobe shared by both halves, is not drawn; the second half (pins 8, 9, 11, 12) is not on the page.\nsheet 1: 18A pins 5 and 6 are joined by a bracket on the WD line from circle 16.\nsheet 1: 10B: pin 15 to a ground symbol; pins 10 and 9 joined to a ground symbol; pins 4 and 5 are the two sides of a small bracket under the box that runs to a ground symbol (4 printed left of the left side, 5 inside the bracket left of the right side).\nsheet 1: The name at 4A pin 14 reads S1 with level digit 1; two small marks stand before the S (specks, not a letter that can be read).\nsheet 1: 1,5k pull-up: one full resistor from a bare bar down to a dot on the ST0 line. On each of the seven other ST lines (ST1-ST7) a short open-topped stub with a dot on the line is drawn at the same x. OPEN: whether each stub stands for a 1,5k pull-up of its own. No part is written for the stubs.\nsheet 1: The bar above the 1,5k has no text. The same bar is marked +5V at the 1k of the H line on this page, so R-4A-1 pin 1 is placed on +5V as inferred.\nsheet 1: 4B: pins 1 and 13 joined by a bracket on the wire from 6A pin 10; pin 10 from 14A pin 1; pin 9 from circle 53. One half of the pack is drawn.\nsheet 1: M5 level 0 is printed at circle 24 and again at 14A pin 3. At circle 24 the wire has a dot before 6A pin 5 and a branch down to a diamond with no name beside it; it is taken as the M5 level 0 label that 14A pin 3 picks up.\nsheet 1: The text (Initiate seek) is printed over M4 level 0 at circle 10.\nsheet 1: 8A: pins 1, 2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13 are drawn. Pins 14 and 15 (the sixth flip-flop in the 74174 catalogue file) are not on the drawing and are not written.\nsheet 1: 6B pin 13 is the lower side of a bracket from the dot on the M4 level 1 wire after 6A pin 4.\nsheet 1: 2A: one half of the 7474 drawn (pins 1, 2, 3, 4, 5). Pin 4 is joined to the H line of pin 2 by a wire round the corner of the box, with a dot.\nsheet 1: 4C lower half: 650 us is printed beside the 0,1 uF (pins 14-15) and the 22k from pin 15 to a bar marked +5V.\nsheet 1: 4C upper half: 100 pF between pins 6 and 7, 33k from pin 7 to a bar marked +5V; a 1000 pF from the dot on the CSEC line at pin 9 to a ground symbol.\nsheet 1: The name at 12B pin 9 reads CU with a small hooked mark after it, not the small circle used for level 0 on this page; read as level 1.\nsheet 1: 9C: a dashed box with three levers numbered 1, 2, 3. Left end of each lever on a ground symbol, right end on the line of 8B pin 9 (lever 1), pin 11 (lever 2), pin 14 (lever 3). All three levers are drawn the same, slanted off their right contact. The drawing prints lever numbers only; the pins are placed by the catalogue rule (lever k = pin k and pin 2n+1-k), pin k on the ground end; which end is which pin is NOT read, so every switch pin is on the inferred line. That the block has three levers and no more is what the drawing shows; the parts list says 1 SWITCH and no type.\nsheet 1: S0, S1, S2 with level digit 1 are printed left of the dashed box, each beside its lever row, with no line drawn to the text. The same names are printed at 4A pins 15, 14, 13. The lever lines (8B pins 9, 11, 14) are joined to 4A pins 15, 14, 13 on that reading of where the text belongs: 4A pins 15, 14, 13 are on the inferred line.\nsheet 1: US0, US1, US2 (circles 45, 47, 49) go to 8B pins 10, 12, 13; each has a dot and a branch up to a diamond with no name beside it.\nsheet 1: 1k pull-up: one full resistor from a bare bar down to a dot on the line of 8B pin 9; its lead crosses the US0 line with no dot (not joined). On the lines of 8B pins 11 and 14 a short stub with a dot is drawn at the same x. OPEN: whether each stub stands for a 1k pull-up of its own. No part is written for the stubs. The bar has no text; placed on +5V as inferred.\nsheet 1: 8B pins 15 and 1 are joined and go to a ground symbol; 12A pins 13 and 12 are joined by a bracket on the wire from 8B pin 6.\nsheet 1: The name at circle 26 is read SB7 with level digit 0; its third sign is shaped like the 7 of ST7 on this page, but a T cannot be ruled out.\nsheet 1: 14B: 150 ns is printed beside the 56 pF (pins 14-15); the 5,6k goes from pin 15 to a bare bar with no text, placed on +5V as inferred.\nsheet 1: H: a 1k from a bar marked +5V to the H diamond, and a 10 uF from H to a ground symbol. C-H-1 pin 1 is the flat plate (the H end), pin 2 the U-shaped plate (the ground end); which plate is plus is not printed.\nsheet 1: Circles 58 and 59 are joined and marked -5V, circles 56 and 57 are joined and marked GND, with a 10 uF between the two wires. C-P-1 pin 1 is the flat plate (the GND wire), pin 2 the U-shaped plate (the -5V wire).\nsheet 1: VP5 1-2C and 6-7C are drawn alike. Left side: pins 1 and 24 joined by a bracket on a wire marked 5V (no sign printed; written +5V); pins 12 and 13 joined by a bracket to a ground symbol. Right side: pins 11 and 14 joined by a bracket to a ground symbol; pins 10 and 15 joined by a bracket to a wire marked -5V. The catalogue file VP5 has only pins 1, 12, 11 and 10, so pins 24, 13, 14 and 15 cannot be written into the nets; they are read on the drawing (and are in pins.tsv).\nsheet 1: No supply pins of the TTL chips or of the line receivers and driver are drawn on this page; none are written.\nsheet 1: R-H-1, C-H-1 and C-P-1 serve no chip position; H stands for the H line, P for the plug.\nOPEN, pins not settled from the drawing (left out of every net): 16C.5 18C.6"
  },
  "parts": [
    {
      "ref": "10A",
      "type": "7485",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "7485",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "7445",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "DC1035T",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1-2C",
      "type": "VP5",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "7451",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "7403",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "7403",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "7402",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "7400",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "7404",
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
      "ref": "14B",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6-7C",
      "type": "VP5",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "7410",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "75110",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "75108",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "16C",
      "type": "75107",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "18B",
      "type": "75107",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "18C",
      "type": "75107",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "9C",
      "type": "SW-DIP-3",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-14B-1",
      "type": "C",
      "value": "56PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-4C-1",
      "type": "C",
      "value": "100PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-4C-2",
      "type": "C",
      "value": "1000PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-4C-3",
      "type": "C",
      "value": "0.1UF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-H-1",
      "type": "C",
      "value": "10UF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-P-1",
      "type": "C",
      "value": "10UF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-14B-1",
      "type": "R",
      "value": "5.6KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16A-1",
      "type": "R",
      "value": "82OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16A-2",
      "type": "R",
      "value": "82OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16A-3",
      "type": "R",
      "value": "470OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16A-4",
      "type": "R",
      "value": "470OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16A-5",
      "type": "R",
      "value": "82OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16A-6",
      "type": "R",
      "value": "82OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16A-7",
      "type": "R",
      "value": "470OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16A-8",
      "type": "R",
      "value": "470OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16C-1",
      "type": "R",
      "value": "2.7KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16C-10",
      "type": "R",
      "value": "470OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16C-2",
      "type": "R",
      "value": "2.7KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16C-3",
      "type": "R",
      "value": "82OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16C-4",
      "type": "R",
      "value": "82OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16C-5",
      "type": "R",
      "value": "470OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16C-6",
      "type": "R",
      "value": "470OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16C-7",
      "type": "R",
      "value": "82OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16C-8",
      "type": "R",
      "value": "82OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16C-9",
      "type": "R",
      "value": "470OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18B-1",
      "type": "R",
      "value": "82OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18B-10",
      "type": "R",
      "value": "470OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18B-2",
      "type": "R",
      "value": "82OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18B-3",
      "type": "R",
      "value": "470OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18B-4",
      "type": "R",
      "value": "470OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18B-5",
      "type": "R",
      "value": "2.7KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18B-6",
      "type": "R",
      "value": "2.7KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18B-7",
      "type": "R",
      "value": "82OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18B-8",
      "type": "R",
      "value": "82OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18B-9",
      "type": "R",
      "value": "470OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18C-1",
      "type": "R",
      "value": "82OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18C-2",
      "type": "R",
      "value": "82OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18C-3",
      "type": "R",
      "value": "470OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-18C-4",
      "type": "R",
      "value": "470OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-4A-1",
      "type": "R",
      "value": "1.5KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-4C-1",
      "type": "R",
      "value": "33KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-4C-2",
      "type": "R",
      "value": "22KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-8B-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-H-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    }
  ],
  "gates": [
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
      "id": "12B/6",
      "part": "12B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12B/8",
      "part": "12B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12B/11",
      "part": "12B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "2B/6",
      "part": "2B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12A/3",
      "part": "12A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "12A/11",
      "part": "12A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "14A/1",
      "part": "14A",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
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
      "id": "6B/12",
      "part": "6B",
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
      "id": "6B/6",
      "part": "6B",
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
      "id": "4B/8",
      "part": "4B",
      "kind": "and-or-invert",
      "inputs": [
        1,
        13,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "SERCL",
      "active": "high",
      "pins": [
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "R-18B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-18B-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SERCL",
      "active": "low",
      "printed": "SERCL~",
      "pins": [
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "R-18B-2.1",
          "confidence": "read"
        },
        {
          "at": "R-18B-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "R-18B-1.2",
          "confidence": "read"
        },
        {
          "at": "R-18B-2.2",
          "confidence": "read"
        },
        {
          "at": "12C.7",
          "confidence": "read"
        },
        {
          "at": "R-18B-7.2",
          "confidence": "read"
        },
        {
          "at": "R-18B-8.2",
          "confidence": "read"
        },
        {
          "at": "R-16A-1.2",
          "confidence": "read"
        },
        {
          "at": "R-16A-2.2",
          "confidence": "read"
        },
        {
          "at": "R-16A-5.2",
          "confidence": "read"
        },
        {
          "at": "R-16A-6.2",
          "confidence": "read"
        },
        {
          "at": "R-16C-3.2",
          "confidence": "read"
        },
        {
          "at": "R-16C-4.2",
          "confidence": "read"
        },
        {
          "at": "R-16C-7.2",
          "confidence": "read"
        },
        {
          "at": "R-16C-8.2",
          "confidence": "read"
        },
        {
          "at": "R-18C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-18C-2.2",
          "confidence": "read"
        },
        {
          "at": "10B.15",
          "confidence": "read"
        },
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "10B.9",
          "confidence": "read"
        },
        {
          "at": "10B.4",
          "confidence": "read"
        },
        {
          "at": "10B.5",
          "confidence": "read"
        },
        {
          "at": "C-4C-2.2",
          "confidence": "read"
        },
        {
          "at": "9C.1",
          "confidence": "inferred"
        },
        {
          "at": "9C.2",
          "confidence": "inferred"
        },
        {
          "at": "9C.3",
          "confidence": "inferred"
        },
        {
          "at": "8B.15",
          "confidence": "read"
        },
        {
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        },
        {
          "at": "C-H-1.2",
          "confidence": "read"
        },
        {
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "P.57",
          "confidence": "read"
        },
        {
          "at": "C-P-1.1",
          "confidence": "read"
        },
        {
          "at": "1-2C.12",
          "confidence": "read"
        },
        {
          "at": "1-2C.11",
          "confidence": "read"
        },
        {
          "at": "6-7C.12",
          "confidence": "read"
        },
        {
          "at": "6-7C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_1",
      "active": "none",
      "pins": [
        {
          "at": "R-18B-3.2",
          "confidence": "read"
        },
        {
          "at": "18B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_2",
      "active": "none",
      "pins": [
        {
          "at": "R-18B-4.2",
          "confidence": "read"
        },
        {
          "at": "18B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "18B.5",
          "confidence": "read"
        },
        {
          "at": "18B.6",
          "confidence": "read"
        },
        {
          "at": "18A.3",
          "confidence": "read"
        },
        {
          "at": "18B.8",
          "confidence": "read"
        },
        {
          "at": "16A.6",
          "confidence": "read"
        },
        {
          "at": "16C.8",
          "confidence": "read"
        },
        {
          "at": "16C.6",
          "confidence": "read"
        },
        {
          "at": "18C.5",
          "confidence": "read"
        },
        {
          "at": "18A.4",
          "confidence": "read"
        },
        {
          "at": "18A.10",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        },
        {
          "at": "10A.3",
          "confidence": "read"
        },
        {
          "at": "2A.2",
          "confidence": "read"
        },
        {
          "at": "2A.4",
          "confidence": "read"
        },
        {
          "at": "4C.2",
          "confidence": "read"
        },
        {
          "at": "4C.3",
          "confidence": "read"
        },
        {
          "at": "4C.10",
          "confidence": "read"
        },
        {
          "at": "4C.11",
          "confidence": "read"
        },
        {
          "at": "8B.3",
          "confidence": "read"
        },
        {
          "at": "14B.3",
          "confidence": "read"
        },
        {
          "at": "R-H-1.2",
          "confidence": "read"
        },
        {
          "at": "C-H-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SERC",
      "active": "high",
      "pins": [
        {
          "at": "18B.4",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        },
        {
          "at": "12C.1",
          "confidence": "read"
        },
        {
          "at": "14B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DSERC",
      "active": "high",
      "pins": [
        {
          "at": "12C.11",
          "confidence": "read"
        },
        {
          "at": "18A.1",
          "confidence": "read"
        },
        {
          "at": "18A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRCL",
      "active": "high",
      "pins": [
        {
          "at": "18A.13",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRCL",
      "active": "low",
      "printed": "WRCL~",
      "pins": [
        {
          "at": "18A.12",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "US",
      "active": "high",
      "pins": [
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "18B.9",
          "confidence": "read"
        },
        {
          "at": "16A.5",
          "confidence": "read"
        },
        {
          "at": "16A.8",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRC",
      "active": "low",
      "printed": "WRC~",
      "pins": [
        {
          "at": "12B.3",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "USL",
      "active": "high",
      "pins": [
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "R-18B-5.1",
          "confidence": "read"
        },
        {
          "at": "R-18B-7.1",
          "confidence": "read"
        },
        {
          "at": "R-18B-9.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "USL",
      "active": "low",
      "printed": "USL~",
      "pins": [
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "R-18B-6.1",
          "confidence": "read"
        },
        {
          "at": "R-18B-8.1",
          "confidence": "read"
        },
        {
          "at": "R-18B-10.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "-5V",
      "active": "none",
      "supply": true,
      "pins": [
        {
          "at": "R-18B-5.2",
          "confidence": "read"
        },
        {
          "at": "R-16C-1.2",
          "confidence": "read"
        },
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "C-P-1.2",
          "confidence": "read"
        },
        {
          "at": "1-2C.10",
          "confidence": "read"
        },
        {
          "at": "6-7C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-18B-6.2",
          "confidence": "read"
        },
        {
          "at": "R-16C-2.2",
          "confidence": "read"
        },
        {
          "at": "R-4A-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-4C-2.2",
          "confidence": "read"
        },
        {
          "at": "R-4C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-8B-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-14B-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-H-1.1",
          "confidence": "read"
        },
        {
          "at": "1-2C.1",
          "confidence": "read"
        },
        {
          "at": "6-7C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_12",
      "active": "none",
      "pins": [
        {
          "at": "R-18B-9.2",
          "confidence": "read"
        },
        {
          "at": "18B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_11",
      "active": "none",
      "pins": [
        {
          "at": "R-18B-10.2",
          "confidence": "read"
        },
        {
          "at": "18B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDDL",
      "active": "high",
      "pins": [
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "R-16A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-16A-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDDL",
      "active": "low",
      "printed": "RDDL~",
      "pins": [
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "R-16A-2.1",
          "confidence": "read"
        },
        {
          "at": "R-16A-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16A_2",
      "active": "none",
      "pins": [
        {
          "at": "R-16A-3.2",
          "confidence": "read"
        },
        {
          "at": "16A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16A_1",
      "active": "none",
      "pins": [
        {
          "at": "R-16A-4.2",
          "confidence": "read"
        },
        {
          "at": "16A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDD",
      "active": "low",
      "printed": "RDD~",
      "pins": [
        {
          "at": "16A.4",
          "confidence": "read"
        },
        {
          "at": "P.22",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RCL",
      "active": "high",
      "pins": [
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "R-16A-5.1",
          "confidence": "read"
        },
        {
          "at": "R-16A-7.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RCL",
      "active": "low",
      "printed": "RCL~",
      "pins": [
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "R-16A-6.1",
          "confidence": "read"
        },
        {
          "at": "R-16A-8.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16A_11",
      "active": "none",
      "pins": [
        {
          "at": "R-16A-7.2",
          "confidence": "read"
        },
        {
          "at": "16A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16A_12",
      "active": "none",
      "pins": [
        {
          "at": "R-16A-8.2",
          "confidence": "read"
        },
        {
          "at": "16A.12",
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
          "at": "16A.9",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SEEKEL",
      "active": "high",
      "pins": [
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "R-16C-1.1",
          "confidence": "read"
        },
        {
          "at": "R-16C-3.1",
          "confidence": "read"
        },
        {
          "at": "R-16C-5.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SEEKEL",
      "active": "low",
      "printed": "SEEKEL~",
      "pins": [
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "R-16C-2.1",
          "confidence": "read"
        },
        {
          "at": "R-16C-4.1",
          "confidence": "read"
        },
        {
          "at": "R-16C-6.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_1",
      "active": "none",
      "pins": [
        {
          "at": "R-16C-5.2",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_2",
      "active": "none",
      "pins": [
        {
          "at": "R-16C-6.2",
          "confidence": "read"
        },
        {
          "at": "16C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SEEKE",
      "active": "high",
      "pins": [
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "2A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SECTL",
      "active": "high",
      "pins": [
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "R-16C-7.1",
          "confidence": "read"
        },
        {
          "at": "R-16C-9.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SECTL",
      "active": "low",
      "printed": "SECTL~",
      "pins": [
        {
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "R-16C-8.1",
          "confidence": "read"
        },
        {
          "at": "R-16C-10.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_11",
      "active": "none",
      "pins": [
        {
          "at": "R-16C-9.2",
          "confidence": "read"
        },
        {
          "at": "16C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_12",
      "active": "none",
      "pins": [
        {
          "at": "R-16C-10.2",
          "confidence": "read"
        },
        {
          "at": "16C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SECT",
      "active": "low",
      "printed": "SECT~",
      "pins": [
        {
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INDEXL",
      "active": "high",
      "pins": [
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "R-18C-1.1",
          "confidence": "read"
        },
        {
          "at": "R-18C-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INDEXL",
      "active": "low",
      "printed": "INDEXL~",
      "pins": [
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "R-18C-2.1",
          "confidence": "read"
        },
        {
          "at": "R-18C-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_2",
      "active": "none",
      "pins": [
        {
          "at": "R-18C-3.2",
          "confidence": "read"
        },
        {
          "at": "18C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_1",
      "active": "none",
      "pins": [
        {
          "at": "R-18C-4.2",
          "confidence": "read"
        },
        {
          "at": "18C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INDEX",
      "active": "low",
      "printed": "INDEX~",
      "pins": [
        {
          "at": "18C.4",
          "confidence": "read"
        },
        {
          "at": "10B.11",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WD",
      "active": "high",
      "pins": [
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "18A.5",
          "confidence": "read"
        },
        {
          "at": "18A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WDL",
      "active": "high",
      "pins": [
        {
          "at": "18A.8",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WDL",
      "active": "low",
      "printed": "WDL~",
      "pins": [
        {
          "at": "18A.9",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SECT",
      "active": "high",
      "pins": [
        {
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "10B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SC0",
      "active": "high",
      "pins": [
        {
          "at": "10B.3",
          "confidence": "read"
        },
        {
          "at": "10A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SC1",
      "active": "high",
      "pins": [
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "10A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SC2",
      "active": "high",
      "pins": [
        {
          "at": "10B.6",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SC3",
      "active": "high",
      "pins": [
        {
          "at": "10B.7",
          "confidence": "read"
        },
        {
          "at": "10A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D0",
      "active": "high",
      "pins": [
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "10A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D1",
      "active": "high",
      "pins": [
        {
          "at": "8A.5",
          "confidence": "read"
        },
        {
          "at": "10A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D2",
      "active": "high",
      "pins": [
        {
          "at": "8A.7",
          "confidence": "read"
        },
        {
          "at": "10A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D3",
      "active": "high",
      "pins": [
        {
          "at": "8A.10",
          "confidence": "read"
        },
        {
          "at": "10A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CSEC",
      "active": "high",
      "pins": [
        {
          "at": "10A.6",
          "confidence": "read"
        },
        {
          "at": "6B.5",
          "confidence": "read"
        },
        {
          "at": "4C.9",
          "confidence": "read"
        },
        {
          "at": "C-4C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S0",
      "active": "high",
      "pins": [
        {
          "at": "4A.15",
          "confidence": "inferred"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        },
        {
          "at": "9C.6",
          "confidence": "inferred"
        },
        {
          "at": "R-8B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S1",
      "active": "high",
      "pins": [
        {
          "at": "4A.14",
          "confidence": "inferred"
        },
        {
          "at": "8B.11",
          "confidence": "read"
        },
        {
          "at": "9C.5",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "S2",
      "active": "high",
      "pins": [
        {
          "at": "4A.13",
          "confidence": "inferred"
        },
        {
          "at": "8B.14",
          "confidence": "read"
        },
        {
          "at": "9C.4",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "SEEKC",
      "active": "low",
      "printed": "SEEKC~",
      "pins": [
        {
          "at": "4C.4",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ST0",
      "active": "low",
      "printed": "ST0~",
      "pins": [
        {
          "at": "4A.1",
          "confidence": "read"
        },
        {
          "at": "R-4A-1.2",
          "confidence": "read"
        },
        {
          "at": "P.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ST1",
      "active": "low",
      "printed": "ST1~",
      "pins": [
        {
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ST2",
      "active": "low",
      "printed": "ST2~",
      "pins": [
        {
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ST3",
      "active": "low",
      "printed": "ST3~",
      "pins": [
        {
          "at": "4A.4",
          "confidence": "read"
        },
        {
          "at": "P.19",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ST4",
      "active": "low",
      "printed": "ST4~",
      "pins": [
        {
          "at": "4A.5",
          "confidence": "read"
        },
        {
          "at": "P.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ST5",
      "active": "low",
      "printed": "ST5~",
      "pins": [
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ST6",
      "active": "low",
      "printed": "ST6~",
      "pins": [
        {
          "at": "4A.7",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ST7",
      "active": "low",
      "printed": "ST7~",
      "pins": [
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        }
      ]
    },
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
          "at": "2B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SEEKC",
      "active": "high",
      "pins": [
        {
          "at": "4C.13",
          "confidence": "read"
        },
        {
          "at": "2B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M6C",
      "active": "low",
      "printed": "M6C~",
      "pins": [
        {
          "at": "2B.6",
          "confidence": "read"
        },
        {
          "at": "P.55",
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
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "6A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_10",
      "active": "none",
      "pins": [
        {
          "at": "6A.10",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        },
        {
          "at": "4B.13",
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
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "6A.5",
          "confidence": "read"
        },
        {
          "at": "14A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CU",
      "active": "low",
      "printed": "CU~",
      "pins": [
        {
          "at": "12A.11",
          "confidence": "read"
        },
        {
          "at": "14A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_1",
      "active": "none",
      "pins": [
        {
          "at": "14A.1",
          "confidence": "read"
        },
        {
          "at": "4B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRANSFER",
      "active": "high",
      "pins": [
        {
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "4B.9",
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
          "at": "8A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA0",
      "active": "high",
      "pins": [
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "8A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA1",
      "active": "high",
      "pins": [
        {
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "8A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA2",
      "active": "high",
      "pins": [
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "8A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA3",
      "active": "high",
      "pins": [
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "8A.11",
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
          "at": "6A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M4",
      "active": "high",
      "pins": [
        {
          "at": "6A.4",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "read"
        },
        {
          "at": "6B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CU",
      "active": "high",
      "pins": [
        {
          "at": "6B.1",
          "confidence": "read"
        },
        {
          "at": "12B.9",
          "confidence": "read"
        },
        {
          "at": "8B.6",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        },
        {
          "at": "12A.12",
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
          "at": "6B.2",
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
          "at": "6A.13",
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
          "at": "8A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ECOM",
      "active": "high",
      "pins": [
        {
          "at": "8A.12",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        },
        {
          "at": "6B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SEEKF",
      "active": "high",
      "pins": [
        {
          "at": "2A.5",
          "confidence": "read"
        },
        {
          "at": "6B.3",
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
          "at": "4C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_14",
      "active": "none",
      "pins": [
        {
          "at": "4C.14",
          "confidence": "read"
        },
        {
          "at": "C-4C-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_15",
      "active": "none",
      "pins": [
        {
          "at": "4C.15",
          "confidence": "read"
        },
        {
          "at": "C-4C-3.2",
          "confidence": "read"
        },
        {
          "at": "R-4C-2.1",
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
      "name": "4C_5",
      "active": "none",
      "pins": [
        {
          "at": "4C.5",
          "confidence": "read"
        },
        {
          "at": "12B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EQUAL",
      "active": "low",
      "printed": "EQUAL~",
      "pins": [
        {
          "at": "12B.8",
          "confidence": "read"
        },
        {
          "at": "P.52",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "US0",
      "active": "high",
      "pins": [
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "8B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "US1",
      "active": "high",
      "pins": [
        {
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "8B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "US2",
      "active": "high",
      "pins": [
        {
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SI",
      "active": "high",
      "pins": [
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "12B.12",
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
          "at": "12B.11",
          "confidence": "read"
        },
        {
          "at": "P.36",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14B_14",
      "active": "none",
      "pins": [
        {
          "at": "14B.14",
          "confidence": "read"
        },
        {
          "at": "C-14B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14B_15",
      "active": "none",
      "pins": [
        {
          "at": "14B.15",
          "confidence": "read"
        },
        {
          "at": "C-14B-1.2",
          "confidence": "read"
        },
        {
          "at": "R-14B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14B_4",
      "active": "none",
      "pins": [
        {
          "at": "14B.4",
          "confidence": "read"
        },
        {
          "at": "12B.5",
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
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1080",
    "title": "SMD UNIT CONTROL",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "1080-smd-unit-control-files/sources/2A80-p96.png",
      "title": "2A80 SMD UNIT CONTROL (book page 96)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 96,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "SMD UNIT CONTROL",
      "source": 1,
      "sheetNumber": "2A80"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1510,
      "y": 1044,
      "width": 121,
      "height": 357,
      "kind": "chip",
      "ref": "10A",
      "by": "tool",
      "score": 0.862
    },
    {
      "source": 1,
      "x": 2122,
      "y": 1899,
      "width": 120,
      "height": 357,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0.82
    },
    {
      "source": 1,
      "x": 1513,
      "y": 455,
      "width": 93,
      "height": 361,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0.826
    },
    {
      "source": 1,
      "x": 1507,
      "y": 1662,
      "width": 94,
      "height": 360,
      "kind": "chip",
      "ref": "8A",
      "by": "tool",
      "score": 0.787
    },
    {
      "source": 1,
      "x": 2129,
      "y": 191,
      "width": 93,
      "height": 332,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.835
    },
    {
      "source": 1,
      "x": 1072,
      "y": 482,
      "width": 94,
      "height": 300,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0.767
    },
    {
      "source": 1,
      "x": 1653,
      "y": 2135,
      "width": 92,
      "height": 182,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.555
    },
    {
      "source": 1,
      "x": 2597,
      "y": 1576,
      "width": 94,
      "height": 181,
      "kind": "chip",
      "ref": "1-2C",
      "by": "tool",
      "score": 0.329
    },
    {
      "source": 1,
      "x": 1391,
      "y": 1501,
      "width": 63,
      "height": 124,
      "kind": "gate",
      "ref": "4B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.301
    },
    {
      "source": 1,
      "x": 3137,
      "y": 1182,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "12B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.31
    },
    {
      "source": 1,
      "x": 3138,
      "y": 901,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "12B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.424
    },
    {
      "source": 1,
      "x": 2331,
      "y": 1268,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "12B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.5
    },
    {
      "source": 1,
      "x": 836,
      "y": 349,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "12B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.534
    },
    {
      "source": 1,
      "x": 2186,
      "y": 841,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "2B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.544
    },
    {
      "source": 1,
      "x": 1214,
      "y": 1588,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "14A",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.444
    },
    {
      "source": 1,
      "x": 2959,
      "y": 886,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "12A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.582
    },
    {
      "source": 1,
      "x": 2209,
      "y": 2331,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "12A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.507
    },
    {
      "source": 1,
      "x": 1182,
      "y": 2104,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "6A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.634
    },
    {
      "source": 1,
      "x": 1182,
      "y": 1986,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "6A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.559
    },
    {
      "source": 1,
      "x": 2010,
      "y": 825,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "6A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.643
    },
    {
      "source": 1,
      "x": 1214,
      "y": 1485,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "6A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.634
    },
    {
      "source": 1,
      "x": 1416,
      "y": 2046,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "6A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.625
    },
    {
      "source": 1,
      "x": 1334,
      "y": 808,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "6A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.618
    },
    {
      "source": 1,
      "x": 2126,
      "y": 1164,
      "width": 94,
      "height": 182,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2124,
      "y": 1548,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2928,
      "y": 1166,
      "width": 95,
      "height": 182,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2438,
      "y": 1897,
      "width": 93,
      "height": 180,
      "kind": "chip",
      "ref": "6-7C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1977,
      "y": 1651,
      "width": 34,
      "height": 93,
      "kind": "gate",
      "ref": "6B",
      "gate": 1,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1301,
      "y": 2031,
      "width": 34,
      "height": 95,
      "kind": "gate",
      "ref": "6B",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1513,
      "y": 187,
      "width": 93,
      "height": 93,
      "kind": "gate",
      "ref": "18A",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.452
    },
    {
      "source": 1,
      "x": 837,
      "y": 185,
      "width": 92,
      "height": 94,
      "kind": "gate",
      "ref": "18A",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.359
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 96,
        "sheetNumber": "2A80",
        "revision": "1080/V,F",
        "title": "SMD UNIT CONTROL",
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
      "x": 1510,
      "y": 1044,
      "width": 121,
      "height": 357,
      "kind": "chip",
      "code": "10A",
      "type": "7485",
      "readBy": "a person, 2026-12-24",
      "score": 0.862,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7485 written in the box",
      "found": {
        "x": 1517,
        "y": 931,
        "width": 122,
        "height": 542
      }
    },
    {
      "source": 1,
      "x": 2122,
      "y": 1899,
      "width": 120,
      "height": 357,
      "kind": "chip",
      "code": "8B",
      "type": "7485",
      "score": 0.82,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7485 written in the box",
      "found": {
        "x": 2117,
        "y": 1827,
        "width": 131,
        "height": 494
      }
    },
    {
      "source": 1,
      "x": 1513,
      "y": 455,
      "width": 93,
      "height": 361,
      "kind": "chip",
      "code": "10B",
      "type": "74191",
      "score": 0.826,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74191 written in the box",
      "found": {
        "x": 1518,
        "y": 386,
        "width": 82,
        "height": 448
      }
    },
    {
      "source": 1,
      "x": 1507,
      "y": 1662,
      "width": 94,
      "height": 360,
      "kind": "chip",
      "code": "8A",
      "type": "74174",
      "score": 0.787,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74174 written in the box; 74174 written in the box; the parts list has no 74174 line and its total of 23 pk is one short of the 24 positions drawn",
      "found": {
        "x": 1511,
        "y": 1652,
        "width": 87,
        "height": 381
      }
    },
    {
      "source": 1,
      "x": 2129,
      "y": 191,
      "width": 93,
      "height": 332,
      "kind": "chip",
      "code": "4A",
      "type": "7445",
      "readBy": "a person, 2026-12-24",
      "score": 0.835,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7445 written in the box",
      "found": {
        "x": 2139,
        "y": 138,
        "width": 78,
        "height": 416
      }
    },
    {
      "source": 1,
      "x": 1072,
      "y": 482,
      "width": 94,
      "height": 300,
      "kind": "chip",
      "code": "12C",
      "type": "DC1035T",
      "readBy": "a person, 2026-12-24",
      "score": 0.767,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "DC10-35T written in the box",
      "found": {
        "x": 1073,
        "y": 463,
        "width": 89,
        "height": 303
      }
    },
    {
      "source": 1,
      "x": 1653,
      "y": 2135,
      "width": 92,
      "height": 182,
      "kind": "chip",
      "code": "2A",
      "type": "7474",
      "score": 0.555,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "the one drawn half of a dual flip-flop, 7474 written in the box",
      "found": {
        "x": 1659,
        "y": 2124,
        "width": 79,
        "height": 228
      }
    },
    {
      "source": 1,
      "x": 2597,
      "y": 1576,
      "width": 94,
      "height": 181,
      "kind": "chip",
      "code": "1-2C",
      "type": "VP5",
      "readBy": "a person, 2026-12-24",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "VP5 written at the foot of the box; the code 1-2 C names the two positions the package covers",
      "found": {
        "x": 2584,
        "y": 1581,
        "width": 122,
        "height": 141
      }
    },
    {
      "source": 1,
      "x": 2129,
      "y": 1547,
      "width": 89,
      "height": 198,
      "kind": "gate",
      "gate": "other",
      "code": "4C",
      "score": 0.357,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "one-shot half 4C found as a gate; it has its own chip box"
    },
    {
      "source": 1,
      "x": 590,
      "y": 1513,
      "width": 95,
      "height": 90,
      "kind": "gate",
      "gate": "or",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (triangle with plus and minus inputs and a double box); the parts list has 3 pk 75107 and 1 pk 75108 for the receiver packs 18B, 16A, 18C, 16C and the drawing does not say which is which, type left empty; the code is read at close-up and fits the pins",
      "found": {
        "x": 577,
        "y": 1511,
        "width": 87,
        "height": 100
      }
    },
    {
      "source": 1,
      "x": 589,
      "y": 1777,
      "width": 95,
      "height": 91,
      "kind": "gate",
      "gate": "or",
      "code": "18C",
      "readBy": "a person, 2026-12-24",
      "score": 0.341,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (triangle with plus and minus inputs and a double box); the parts list has 3 pk 75107 and 1 pk 75108 for the receiver packs 18B, 16A, 18C, 16C and the drawing does not say which is which, type left empty; the code is read at close-up and fits the pins",
      "found": {
        "x": 575,
        "y": 1778,
        "width": 91,
        "height": 89
      }
    },
    {
      "source": 1,
      "x": 594,
      "y": 982,
      "width": 93,
      "height": 93,
      "kind": "gate",
      "gate": "or",
      "code": "16A",
      "readBy": "a person, 2026-12-24",
      "score": 0.656,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (triangle with plus and minus inputs and a double box); the parts list has 3 pk 75107 and 1 pk 75108 for the receiver packs 18B, 16A, 18C, 16C and the drawing does not say which is which, type left empty; 16A is drawn with a double line where the other receivers have a box round the code",
      "found": {
        "x": 580,
        "y": 988,
        "width": 89,
        "height": 82
      }
    },
    {
      "source": 1,
      "x": 1391,
      "y": 1501,
      "width": 63,
      "height": 124,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "4B",
      "type": "7451",
      "readBy": "a person, 2026-12-24",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "the one drawn half of an AND-OR-INVERT pack; type from the parts list (1 pk 7451)",
      "found": {
        "x": 1387,
        "y": 1512,
        "width": 52,
        "height": 107
      }
    },
    {
      "source": 1,
      "x": 597,
      "y": 451,
      "width": 92,
      "height": 92,
      "kind": "gate",
      "gate": "or",
      "code": "18B",
      "readBy": "a person, 2026-12-24",
      "score": 0.556,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (triangle with plus and minus inputs and a double box); the parts list has 3 pk 75107 and 1 pk 75108 for the receiver packs 18B, 16A, 18C, 16C and the drawing does not say which is which, type left empty",
      "found": {
        "x": 591,
        "y": 463,
        "width": 76,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 593,
      "y": 1248,
      "width": 94,
      "height": 92,
      "kind": "gate",
      "gate": "or",
      "code": "16C",
      "readBy": "a person, 2026-12-24",
      "score": 0.708,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (triangle with plus and minus inputs and a double box); the parts list has 3 pk 75107 and 1 pk 75108 for the receiver packs 18B, 16A, 18C, 16C and the drawing does not say which is which, type left empty; the code is read at close-up and fits the pins",
      "found": {
        "x": 586,
        "y": 1262,
        "width": 79,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 3137,
      "y": 1182,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "7403",
      "readBy": "a person, 2026-12-24",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate (box with a double line); type from the parts list (2 pk 7403: 12B, 2B)",
      "found": {
        "x": 3118,
        "y": 1163,
        "width": 48,
        "height": 86
      }
    },
    {
      "source": 1,
      "x": 595,
      "y": 716,
      "width": 92,
      "height": 93,
      "kind": "gate",
      "gate": "or",
      "code": "16A",
      "readBy": "a person, 2026-12-24",
      "score": 0.479,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (triangle with plus and minus inputs and a double box); the parts list has 3 pk 75107 and 1 pk 75108 for the receiver packs 18B, 16A, 18C, 16C and the drawing does not say which is which, type left empty; 16A is drawn with a double line where the other receivers have a box round the code",
      "found": {
        "x": 596,
        "y": 733,
        "width": 66,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 3138,
      "y": 901,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "12B",
      "type": "7403",
      "readBy": "a person, 2026-12-24",
      "score": 0.424,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate (box with a double line); type from the parts list (2 pk 7403: 12B, 2B)",
      "found": {
        "x": 3138,
        "y": 882,
        "width": 38,
        "height": 96
      }
    },
    {
      "source": 1,
      "x": 2331,
      "y": 1268,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "12B",
      "type": "7403",
      "readBy": "a person, 2026-12-24",
      "score": 0.5,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate (box with a double line); type from the parts list (2 pk 7403: 12B, 2B)",
      "found": {
        "x": 2329,
        "y": 1254,
        "width": 39,
        "height": 89
      }
    },
    {
      "source": 1,
      "x": 1513,
      "y": 187,
      "width": 93,
      "height": 93,
      "kind": "gate",
      "gate": "nor",
      "code": "18A",
      "readBy": "a person, 2026-12-24",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (1 pk 75110); the catalogue has no 75110 file, type left empty",
      "found": {
        "x": 1569,
        "y": 215,
        "width": 49,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1446,
      "y": 2047,
      "width": 41,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "6A",
      "score": 0.394,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin number 12 beside inverter 6A, not a symbol; the gate has its own box"
    },
    {
      "source": 1,
      "x": 2186,
      "y": 841,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "2B",
      "type": "7403",
      "readBy": "a person, 2026-12-24",
      "score": 0.544,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate (box with a double line); type from the parts list (2 pk 7403: 12B, 2B)",
      "found": {
        "x": 2184,
        "y": 837,
        "width": 37,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 599,
      "y": 184,
      "width": 93,
      "height": 93,
      "kind": "gate",
      "gate": "or",
      "code": "18B",
      "readBy": "a person, 2026-12-24",
      "score": 0.419,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (triangle with plus and minus inputs and a double box); the parts list has 3 pk 75107 and 1 pk 75108 for the receiver packs 18B, 16A, 18C, 16C and the drawing does not say which is which, type left empty",
      "found": {
        "x": 602,
        "y": 210,
        "width": 62,
        "height": 40
      }
    },
    {
      "source": 1,
      "x": 1214,
      "y": 1588,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "14A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.444,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (1 pk 7402)",
      "found": {
        "x": 1215,
        "y": 1584,
        "width": 35,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2959,
      "y": 886,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.582,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (1 pk 7400)",
      "found": {
        "x": 2960,
        "y": 881,
        "width": 36,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2209,
      "y": 2331,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.507,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (1 pk 7400)",
      "found": {
        "x": 2204,
        "y": 2313,
        "width": 37,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1182,
      "y": 2104,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.634,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 7404)",
      "found": {
        "x": 1182,
        "y": 2108,
        "width": 41,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 652,
      "y": 1531,
      "width": 36,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "score": 0.574,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the code part of line receiver 16C found as a gate; the whole receiver half has its own box"
    },
    {
      "source": 1,
      "x": 1182,
      "y": 1986,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.559,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 7404)",
      "found": {
        "x": 1184,
        "y": 1988,
        "width": 36,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2010,
      "y": 825,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.643,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 7404)",
      "found": {
        "x": 2012,
        "y": 828,
        "width": 36,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 837,
      "y": 185,
      "width": 92,
      "height": 94,
      "kind": "gate",
      "gate": "nor",
      "code": "18A",
      "readBy": "a person, 2026-12-24",
      "score": 0.359,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (1 pk 75110); the catalogue has no 75110 file, type left empty",
      "found": {
        "x": 894,
        "y": 223,
        "width": 39,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 650,
      "y": 1809,
      "width": 41,
      "height": 51,
      "kind": "gate",
      "gate": "nand",
      "score": 0.352,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the code part of line receiver 18C found as a gate; the whole receiver half has its own box"
    },
    {
      "source": 1,
      "x": 836,
      "y": 349,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "7403",
      "readBy": "a person, 2026-12-24",
      "score": 0.534,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate (box with a double line); type from the parts list (2 pk 7403: 12B, 2B)",
      "found": {
        "x": 832,
        "y": 349,
        "width": 36,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1214,
      "y": 1485,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.634,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 7404)",
      "found": {
        "x": 1215,
        "y": 1489,
        "width": 39,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1416,
      "y": 2046,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.625,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 7404)",
      "found": {
        "x": 1418,
        "y": 2050,
        "width": 39,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 657,
      "y": 1275,
      "width": 32,
      "height": 55,
      "kind": "gate",
      "gate": "nand",
      "score": 0.372,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the code part of line receiver 16C found as a gate; the whole receiver half has its own box"
    },
    {
      "source": 1,
      "x": 1334,
      "y": 808,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.618,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 7404)",
      "found": {
        "x": 1338,
        "y": 813,
        "width": 33,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 661,
      "y": 472,
      "width": 29,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "score": 0.424,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the code part of line receiver 18B found as a gate; the whole receiver half has its own box"
    },
    {
      "source": 1,
      "x": 2126,
      "y": 1164,
      "width": 94,
      "height": 182,
      "kind": "chip",
      "code": "4C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual one-shot; no type in the box; type from the parts list (2 pk 74123: 4C, 14B)"
    },
    {
      "source": 1,
      "x": 2124,
      "y": 1548,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "code": "4C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual one-shot; no type in the box; type from the parts list (2 pk 74123: 4C, 14B)"
    },
    {
      "source": 1,
      "x": 2928,
      "y": 1166,
      "width": 95,
      "height": 182,
      "kind": "chip",
      "code": "14B",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual one-shot; no type in the box; type from the parts list (2 pk 74123: 4C, 14B); the one drawn half"
    },
    {
      "source": 1,
      "x": 2438,
      "y": 1897,
      "width": 93,
      "height": 180,
      "kind": "chip",
      "code": "6-7C",
      "type": "VP5",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "VP5 written at the foot of the box; the code 6-7 C names the two positions the package covers"
    },
    {
      "source": 1,
      "x": 1977,
      "y": 1651,
      "width": 34,
      "height": 93,
      "kind": "gate",
      "code": "6B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list (1 pk 7410)"
    },
    {
      "source": 1,
      "x": 1301,
      "y": 2031,
      "width": 34,
      "height": 95,
      "kind": "gate",
      "code": "6B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list (1 pk 7410)"
    }
  ]
}
