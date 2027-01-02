{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 11,
    "modified": "2027-01-02T01:17:12Z"
  },
  "sheet": {
    "id": "2A75",
    "title": "MICROADDRESSING",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 90
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: 2B and 2A: the type print inside each box is blotted (2A reads like 8C99, 2B the same shape); the parts list prints \"2 pk DM8098\" and these two are the only chips of that drawn shape, so the type is written 8098 as the list prints it without the maker's letters. Each chip is drawn in two parts: 2B at 3086,437 (pins 1 to 7, 10, 9) and at 3086,937 (pins 15, 12, 11, 14, 13); 2A at 3082,1439 (pins 1 to 7, 10, 9) and at 3086,1056 (pins 12, 11, 14, 13, 15). The box on the part line is the larger part.\nsheet 1: Gate types are not printed at the symbols; each symbol prints only its position, and an S under it when it is a Schottky part. They are taken from the parts list: 15C three gates with three inputs each and an S = the one 74S10; 18C four gates with two inputs and an S = the one 74S00; 12D three gates with two inputs and no S = the one 7400; 18D three gates with three inputs drawn with the AND triangle and an S = the one 74S11; 10D and 15D two gates each with four inputs, a strobe pin at the bottom and no S = the two 7425; 5D, 8D, 8C, 18B, 18A, 15A one gate each with eleven inputs in four groups and an S = the six 74S64. The gate kinds (nand, and, nor, and-or-invert) follow from these types.\nsheet 1: Parts list as printed: 1 pk 7400, 1 pk 74S00, 1 pk 74S10, 1 pk 74S11, 2 pk 7425, 6 pk 74S64, 1 pk 74151, 5 pk 74S153, 3 pk 74161, 4 pk 74175, 2 pk DM8098; 27 pk, 75 Term. Margin text: \"Paafoert 1075/II (ingen rettelser) 9.12.75\". The 27 packs are the 27 parts above.\nsheet 1: Plug circles read with their printed names: 4 IB12~, 5 IB8~, 6 IB4~, 7 IB0~, 8 IB13~, 9 IB9~, 10 IB5~, 11 IB1~, 12 IB14~, 13 IB10~, 14 IB6~, 15 IB2~, 16 IB15~, 17 IB11~, 18 IB7~, 19 IB3~, 20 MIR1, 21 MIR0, 22 MIR2, 23 MIR4, 24 MIR3, 25 MIR6, 26 MIR5, 27 MIR7, 28 CIKL, 32 MPCRO~, 33 CJARG~, 34 SIR9, 35 MPC0, 36 OPINT~, 37 MPC1, 38 OPCOM~, 39 MPC2, 40 FETCH~, 41 MPC3, 42 DBL~, 43 MPC4, 44 FIND~, 45 MPC5, 46 MCL~, 47 MPC6, 48 INT~, 49 MPC7, 51 MPC8, 52 MPCKL, 53 MPC9, 55 MPC10, 57 MPC11, 61 IR0, 63 IR1, 65 IR2, 66 MPCLD~, 67 IR3, 68 STSQ, 69 IR0~, 71 IR1~, 73 IR2~, 74 \"GND (SM\" with level digit 1, 77 IR4, 79 IR5, 81 IR6, 82 IR10, 83 IR8, 84 MIR10, 85 IR9, 86 PTSEL, 87 MIR11, 88 MIR9~, 89 MIR9~, 90 MIR29~, 91 MIR31, 92 BREN~, 93 MIR29, 94 REL~, 95 MIR31~.\nsheet 1: R-15C-1 is the 1K resistor drawn upright at x 993, y 500 to 548, left of gate 15C (pins 3, 4, 5): its top end goes to the text +5V, its bottom end to the dot on the STSQ line from plug circle 68. R-15C-2 is the 1K resistor drawn upright at x 1050, y 780 to 840, below gate 15C: its top end goes to the text +5V, its bottom end to a diamond with the name 1, level digit 1. No pin numbers are printed at a resistor: pin 1 is the +5V end.\nsheet 1: The strobe pin of each 7425 gate is drawn at the bottom of the symbol and is in a net below, not on the gate line: 10D pin 11 and pin 3, 15D pin 3 and pin 11.\nsheet 1: Each driver output of 2B and 2A goes to its plug circle (IB0~ to IB11~) and has a dot with a diamond that carries no name; the register inputs of 2D, 2C and 5C print the names IB0~ to IB11~ and are joined to those wires by name. IB12~ to IB15~ come from circles 4, 8, 12 and 16 straight to 5A.\nsheet 1: CAR0 to CAR5 and CAR10: the register pin's line ends in a diamond with the name CARn level 1; a line starts at the end of that name and runs to the plug circle, where the name IRn level 1 is printed (61 IR0, 63 IR1, 65 IR2, 67 IR3, 77 IR4, 79 IR5, 82 IR10). The line from the name to the circle is taken as the same wire as the diamond's. Two names on one wire: the net takes the name at the driver (CARn), IRn is the name at the circle.\nsheet 1: 2D pin 6 (CAR1): the print is a blot shaped like 5 or 6; 5 is printed clearly at the IB1~ input of 2D, so it is 6.\nsheet 1: 2D, the output line to the diamond CAR3 (on to circle 67): its pin number is an unreadable blot. Pins 10 and 11 are the two pins of 2D with no number printed elsewhere, so the print does not settle it: the pin is left out and net CAR3 has no register pin.\nsheet 1: 2C pin 6 (CAR5): blot shaped like 5 or 6; 5 is printed clearly at the IB5~ input of 2C, so it is 6. Pins 2 and 7 of 2C are not drawn.\nsheet 1: 2C pin 14 has a dot and two diamonds, IR6 and CAR6 (both level 1); a line from the name IR6 runs to circle 81 (IR6). Net IR6; 15B pin 4 prints CAR6. 2C pin 11 has two diamonds, IR7 and CAR7; net IR7; 15B pin 12 prints CAR7.\nsheet 1: 5C pin 6 (CAR10): blot shaped like 5 or 6; 5 is printed clearly at the IB10~ input of 5C, so it is 6.\nsheet 1: 5C pin 2 has two diamonds, CAR8~ and IR8~ (both level 0); net IR8~; 18B pin 13 prints CAR8~. 5C pin 10 has two diamonds, CAR9~ and IR9~; net IR9~; 18A pin 13 prints CAR9~. 5C pin 14 has two diamonds, IR11 and CAR11; net IR11; 12A pin 12 prints CAR11. 5C pins 3 and 11 each have a dot with a diamond that carries no name and go on to circles 83 (IR8) and 85 (IR9).\nsheet 1: The name IR10 level 1 is printed only at circle 82, on the CAR10 wire; the inputs that print IR10 (15D pin 5, 10C pin 9) are in net CAR10.\nsheet 1: 5A pin 6 (IR13): blot shaped like 5 or 6; 5 is printed clearly at the IB13~ input of 5A, so it is 6.\nsheet 1: 10C pin 10 (IR9): the print between the clear 9 and 11 on top of the box is a 1 and a blot; read as 10.\nsheet 1: Plug circle at PTSEL: the second digit reads 5 or 6. Circle 85 is printed clearly at IR9 (5C pin 11), a different wire driven by another output, so this circle is 86.\nsheet 1: The FIND~ line into 10C pin 13 crosses the upright FETCH~ line at about 1172,415 with a small blob, smaller than the joint dots on this page: taken as a crossing, not a joint (a joint would tie plug circles 40 and 44 together).\nsheet 1: 15C gate at 1729,168: the middle input and the output print as blots (the input like 10 or 13, the output like 8 or 9). The other pins printed at 15C are 1, 2, 3, 4, 5, 6, 9, 11, 12, 13, which leaves 10 for the input and 8 for the output.\nsheet 1: 18C gate at 1846,242: the lower input and the output print as blots. The other pins printed at 18C are 1, 2, 3, 4, 5, 6, 9, 11, 12, 13, which leaves 10 for the input and 8 for the output.\nsheet 1: The line from 18C pin 6 to 8D pin 3 and 8C pin 2 crosses the upright line from 18D pin 6 at about 1197,1210 with no dot: not joined.\nsheet 1: 10D gate at 805,1485: the second input prints as 1 and a blot (10), the output as a blot shaped like 8 or 9. The other pins printed at this half are 9, 12, 13 and the strobe 11, which leaves 10 and 8.\nsheet 1: 15D gate at 891,2107: the second input (RIR9) prints as 1 and a blot. The other pins printed at this half are 9, 12, 13, 11 and 8, which leaves 10.\nsheet 1: 12D pin 6 goes to circle 33 (CJARG~) and has a dot with a diamond that carries no name; the same wire goes on to 12D pin 9. 12D pin 12 prints the name CJARG~ and is joined by name.\nsheet 1: Plug circle 74: the text at the circle reads \"GND (SM\" with level digit 1. The wire from the circle has a dot with a diamond that carries no name and goes to 12A pin 10. The net is named SM, and the two 15D inputs that print SM level 1 are joined by name. The word GND at this circle is not joined to the net GND: what the text means is not printed.\nsheet 1: 5D: the fourth input (IR12~) prints like 12 or 13; 12 is printed clearly at the input above it, so it is 13. The fifth input prints as a blot that reads 9. The input IR11 prints as a blot that reads 4. The output prints as a blot shaped like 8.\nsheet 1: 5D, the sixth input: a small box round a number joins it to the line of pin 9 and to GND, but the number in the box cannot be read. It is left out of the gate line and of the net GND (it would be pin 10 if the number were readable).\nsheet 1: 8D and 8C: the output number prints as a blot shaped like 8; the eleven inputs print 1, 11, 12, 13, 9, 10, 4, 5, 6, 2, 3, which leaves 8.\nsheet 1: Tied inputs (a small box round the lower number joins it to the line above): 5D pins 2 and 3 (IR8~), 8D pins 5 and 6 (IR12~), 8C pins 5 and 6 (IR12~).\nsheet 1: 18B, 18A, 15A: the output number prints as a blot (15A like 3 or 8, 18B and 18A like 8); the eleven inputs of each print 1, 11, 12, 13, 9, 10, 4, 5, 6, 2, 3, which leaves 8. 15A pin 5 (IR12~): a small blot between the printed 4 and 6; 5 is the only input number not printed elsewhere at 15A.\nsheet 1: 15A pin 13: the name reads MIR31 but its level digit is blotted (a 1 with a curved mark that could be part of a 0). The end is not joined by name: 15A pin 13 is open.\nsheet 1: Plug circles 88 and 89 both print the name MIR9~. Circle 88 goes only to 18A pin 6, circle 89 only to 18B pin 6; the drawing does not join the two wires, so they are kept apart as 18A_6 and 18B_6 and neither is named MIR9~.\nsheet 1: Plug circle 90: the level digit of MIR29 is blotted, shaped like a 0; circle 93 prints MIR29 with a clear 1, so circle 90 is MIR29~.\nsheet 1: Plug circles 36 (OPINT~), 48 (INT~), 90, 91, 93 and 95 each have a dot with a diamond that carries no name; the other inputs that print those names are joined by name.\nsheet 1: 12A, third and fourth input on the left side (CAR10 and MIR10): both numbers print as blots, the upper one shaped like 4, the lower one like 3. The other pins printed at 12A are 1, 2, 5, 6, 7, 9, 10, 11, 12, 13, 14, 15, which leaves 3 and 4.\nsheet 1: 5B, the middle pin on top of the box (between the printed 1 and 7): its number is an unreadable blot, so the pin is left out. Its line comes from the name 1 level 1 and has a dot from which a small box goes to pin 7: 5B pin 7 is in net 1.\nsheet 1: Above 5B the upright lines of the name 1 and of MPCKL cross the level lines of MCL~ and MPCLD~ with small blobs (3 to 5 px wide; the joint dots on this page are about 8 px): taken as crossings, not joints.\nsheet 1: 8A: the clock pin on top prints like 2 or 7; 7 is printed beside it, so it is 2. On the left side the first input (MAR8) prints as a blotted 3, the second (MAR9) like 4 or 6, the fourth like 5 or 6; 5 is printed clearly at the third, so the fourth is 6 and the second is 4. 8A pin 15 is not drawn.\nsheet 1: 2B, third driver of the larger part (MPC2 to circle 15): the input prints as 1 and a blot, the output as a blot. 12 is printed at the smaller part of 2B, and the other pins printed at 2B are 1 to 7, 11, 13, 14, 15, which leaves 10 for the input and 9 for the output.\nsheet 1: 2A, smaller part: the output of the driver with input 12 prints as a blot shaped like 11 or 17 (11); the second driver prints its input as a blot shaped like K and its output as a blotted 13. The other pins printed at 2A are 1 to 7, 9, 10, 12, 15, which leaves 11, 13 and 14.\nsheet 1: Circle 32: the name at the circle is partly blotted (MPCRQ or MPCRO, level 0); the three other ends (2B pin 15, 2A pin 15, 2A pin 1) print MPCRO~ and are joined by name. The wire from circle 32 to 2B pin 1 has a dot with a diamond that carries no name.\nsheet 1: No supply pin (+5V, GND) of any chip is drawn on this page.\nOPEN, pins not settled from the drawing (left out of every net): 15A.13"
  },
  "parts": [
    {
      "ref": "2D",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5A",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "74151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "8098",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "8098",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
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
      "ref": "18B",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15D",
      "type": "7425",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10D",
      "type": "7425",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15C",
      "type": "74S10",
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
      "ref": "18C",
      "type": "74S00",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15B",
      "type": "74S153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "74S153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "74S153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "74S153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "74S153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18D",
      "type": "74S11",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "R-15C-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-15C-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "15C/6",
      "part": "15C",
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
      "id": "15C/8",
      "part": "15C",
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
      "id": "15C/12",
      "part": "15C",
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
      "id": "18C/6",
      "part": "18C",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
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
      "id": "18D/6",
      "part": "18D",
      "kind": "and",
      "inputs": [
        4,
        3,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "18D/8",
      "part": "18D",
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
      "id": "18D/12",
      "part": "18D",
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
      "id": "10D/8",
      "part": "10D",
      "kind": "nor",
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
      "id": "10D/6",
      "part": "10D",
      "kind": "nor",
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
      "id": "15D/6",
      "part": "15D",
      "kind": "nor",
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
      "id": "15D/8",
      "part": "15D",
      "kind": "nor",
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
      "id": "12D/8",
      "part": "12D",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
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
      "id": "5D/8",
      "part": "5D",
      "kind": "and-or-invert",
      "inputs": [
        1,
        11,
        12,
        13,
        9,
        4,
        5,
        6,
        2,
        3
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8D/8",
      "part": "8D",
      "kind": "and-or-invert",
      "inputs": [
        1,
        11,
        12,
        13,
        9,
        10,
        4,
        5,
        6,
        2,
        3
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8C/8",
      "part": "8C",
      "kind": "and-or-invert",
      "inputs": [
        1,
        11,
        12,
        13,
        9,
        10,
        4,
        5,
        6,
        2,
        3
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
        11,
        12,
        13,
        9,
        10,
        4,
        5,
        6,
        2,
        3
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "18A/8",
      "part": "18A",
      "kind": "and-or-invert",
      "inputs": [
        1,
        11,
        12,
        13,
        9,
        10,
        4,
        5,
        6,
        2,
        3
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "15A/8",
      "part": "15A",
      "kind": "and-or-invert",
      "inputs": [
        1,
        11,
        12,
        13,
        9,
        10,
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
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-15C-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-15C-2.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "R-15C-2.2",
          "confidence": "inferred"
        },
        {
          "at": "2D.1",
          "confidence": "read"
        },
        {
          "at": "2C.1",
          "confidence": "read"
        },
        {
          "at": "5C.1",
          "confidence": "read"
        },
        {
          "at": "5A.1",
          "confidence": "read"
        },
        {
          "at": "10D.11",
          "confidence": "read"
        },
        {
          "at": "10D.3",
          "confidence": "read"
        },
        {
          "at": "15B.6",
          "confidence": "read"
        },
        {
          "at": "15B.11",
          "confidence": "read"
        },
        {
          "at": "5B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CIKL",
      "active": "high",
      "pins": [
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "2D.9",
          "confidence": "read"
        },
        {
          "at": "2C.9",
          "confidence": "read"
        },
        {
          "at": "5C.9",
          "confidence": "read"
        },
        {
          "at": "5A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB0",
      "active": "low",
      "printed": "IB0~",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "2B.3",
          "confidence": "read"
        },
        {
          "at": "2D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB1",
      "active": "low",
      "printed": "IB1~",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "2B.5",
          "confidence": "read"
        },
        {
          "at": "2D.5",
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
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "2B.9",
          "confidence": "inferred"
        },
        {
          "at": "2D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB3",
      "active": "low",
      "printed": "IB3~",
      "pins": [
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "2B.7",
          "confidence": "read"
        },
        {
          "at": "2D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB4",
      "active": "low",
      "printed": "IB4~",
      "pins": [
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "2B.11",
          "confidence": "read"
        },
        {
          "at": "2C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB5",
      "active": "low",
      "printed": "IB5~",
      "pins": [
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "2B.13",
          "confidence": "read"
        },
        {
          "at": "2C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB6",
      "active": "low",
      "printed": "IB6~",
      "pins": [
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "2A.11",
          "confidence": "inferred"
        },
        {
          "at": "2C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB7",
      "active": "low",
      "printed": "IB7~",
      "pins": [
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "2A.13",
          "confidence": "inferred"
        },
        {
          "at": "2C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB8",
      "active": "low",
      "printed": "IB8~",
      "pins": [
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "2A.3",
          "confidence": "read"
        },
        {
          "at": "5C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB9",
      "active": "low",
      "printed": "IB9~",
      "pins": [
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "2A.7",
          "confidence": "read"
        },
        {
          "at": "5C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB10",
      "active": "low",
      "printed": "IB10~",
      "pins": [
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "2A.5",
          "confidence": "read"
        },
        {
          "at": "5C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB11",
      "active": "low",
      "printed": "IB11~",
      "pins": [
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "2A.9",
          "confidence": "read"
        },
        {
          "at": "5C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB12",
      "active": "low",
      "printed": "IB12~",
      "pins": [
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "5A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB13",
      "active": "low",
      "printed": "IB13~",
      "pins": [
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "5A.5",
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
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "5A.13",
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
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "5A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CAR0",
      "active": "high",
      "pins": [
        {
          "at": "2D.3",
          "confidence": "read"
        },
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "10B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR0",
      "active": "low",
      "printed": "IR0~",
      "pins": [
        {
          "at": "2D.2",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CAR1",
      "active": "high",
      "pins": [
        {
          "at": "2D.6",
          "confidence": "inferred"
        },
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "10B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR1",
      "active": "low",
      "printed": "IR1~",
      "pins": [
        {
          "at": "2D.7",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CAR2",
      "active": "high",
      "pins": [
        {
          "at": "2D.14",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR2",
      "active": "low",
      "printed": "IR2~",
      "pins": [
        {
          "at": "2D.15",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CAR3",
      "active": "high",
      "pins": [
        {
          "at": "P.67",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CAR4",
      "active": "high",
      "pins": [
        {
          "at": "2C.3",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "12C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CAR5",
      "active": "high",
      "pins": [
        {
          "at": "2C.6",
          "confidence": "inferred"
        },
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "12C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR6",
      "active": "high",
      "pins": [
        {
          "at": "2C.14",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "18D.1",
          "confidence": "read"
        },
        {
          "at": "15B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR6",
      "active": "low",
      "printed": "IR6~",
      "pins": [
        {
          "at": "2C.15",
          "confidence": "read"
        },
        {
          "at": "5D.1",
          "confidence": "read"
        },
        {
          "at": "18D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR7",
      "active": "high",
      "pins": [
        {
          "at": "2C.11",
          "confidence": "read"
        },
        {
          "at": "15C.11",
          "confidence": "read"
        },
        {
          "at": "18C.12",
          "confidence": "read"
        },
        {
          "at": "15B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR7",
      "active": "low",
      "printed": "IR7~",
      "pins": [
        {
          "at": "2C.10",
          "confidence": "read"
        },
        {
          "at": "5D.11",
          "confidence": "read"
        },
        {
          "at": "8D.13",
          "confidence": "read"
        },
        {
          "at": "18D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR8",
      "active": "high",
      "pins": [
        {
          "at": "5C.3",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "10C.11",
          "confidence": "read"
        },
        {
          "at": "12D.13",
          "confidence": "read"
        },
        {
          "at": "15D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR8",
      "active": "low",
      "printed": "IR8~",
      "pins": [
        {
          "at": "5C.2",
          "confidence": "read"
        },
        {
          "at": "5D.2",
          "confidence": "read"
        },
        {
          "at": "5D.3",
          "confidence": "read"
        },
        {
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "18B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR9",
      "active": "high",
      "pins": [
        {
          "at": "5C.11",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "10C.10",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "IR9",
      "active": "low",
      "printed": "IR9~",
      "pins": [
        {
          "at": "5C.10",
          "confidence": "read"
        },
        {
          "at": "10D.5",
          "confidence": "read"
        },
        {
          "at": "12D.10",
          "confidence": "read"
        },
        {
          "at": "8D.9",
          "confidence": "read"
        },
        {
          "at": "8D.2",
          "confidence": "read"
        },
        {
          "at": "18A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CAR10",
      "active": "high",
      "pins": [
        {
          "at": "5C.6",
          "confidence": "inferred"
        },
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "12A.4",
          "confidence": "inferred"
        },
        {
          "at": "15D.5",
          "confidence": "read"
        },
        {
          "at": "10C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR10",
      "active": "low",
      "printed": "IR10~",
      "pins": [
        {
          "at": "5C.7",
          "confidence": "read"
        },
        {
          "at": "15D.12",
          "confidence": "read"
        },
        {
          "at": "8C.9",
          "confidence": "read"
        },
        {
          "at": "8C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR11",
      "active": "high",
      "pins": [
        {
          "at": "5C.14",
          "confidence": "read"
        },
        {
          "at": "12A.12",
          "confidence": "read"
        },
        {
          "at": "15C.10",
          "confidence": "inferred"
        },
        {
          "at": "18C.5",
          "confidence": "read"
        },
        {
          "at": "10D.13",
          "confidence": "read"
        },
        {
          "at": "5D.4",
          "confidence": "inferred"
        },
        {
          "at": "8D.1",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        },
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "12C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR11",
      "active": "low",
      "printed": "IR11~",
      "pins": [
        {
          "at": "5C.15",
          "confidence": "read"
        },
        {
          "at": "18C.1",
          "confidence": "read"
        },
        {
          "at": "18D.3",
          "confidence": "read"
        },
        {
          "at": "18D.2",
          "confidence": "read"
        },
        {
          "at": "5D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR12",
      "active": "high",
      "pins": [
        {
          "at": "5A.3",
          "confidence": "read"
        },
        {
          "at": "18C.4",
          "confidence": "read"
        },
        {
          "at": "18D.9",
          "confidence": "read"
        },
        {
          "at": "5D.5",
          "confidence": "read"
        },
        {
          "at": "8D.11",
          "confidence": "read"
        },
        {
          "at": "8C.11",
          "confidence": "read"
        },
        {
          "at": "12B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR12",
      "active": "low",
      "printed": "IR12~",
      "pins": [
        {
          "at": "5A.2",
          "confidence": "read"
        },
        {
          "at": "18C.13",
          "confidence": "read"
        },
        {
          "at": "18D.13",
          "confidence": "read"
        },
        {
          "at": "10D.12",
          "confidence": "read"
        },
        {
          "at": "5D.13",
          "confidence": "inferred"
        },
        {
          "at": "8D.5",
          "confidence": "read"
        },
        {
          "at": "8D.6",
          "confidence": "read"
        },
        {
          "at": "8C.5",
          "confidence": "read"
        },
        {
          "at": "8C.6",
          "confidence": "read"
        },
        {
          "at": "15A.5",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "IR13",
      "active": "high",
      "pins": [
        {
          "at": "5A.6",
          "confidence": "inferred"
        },
        {
          "at": "15C.9",
          "confidence": "read"
        },
        {
          "at": "18C.2",
          "confidence": "read"
        },
        {
          "at": "8D.10",
          "confidence": "read"
        },
        {
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "15A.6",
          "confidence": "read"
        },
        {
          "at": "12B.10",
          "confidence": "read"
        },
        {
          "at": "15B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR13",
      "active": "low",
      "printed": "IR13~",
      "pins": [
        {
          "at": "5A.7",
          "confidence": "read"
        },
        {
          "at": "10D.10",
          "confidence": "inferred"
        },
        {
          "at": "5D.6",
          "confidence": "read"
        },
        {
          "at": "8D.12",
          "confidence": "read"
        },
        {
          "at": "8C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR14",
      "active": "high",
      "pins": [
        {
          "at": "5A.14",
          "confidence": "read"
        },
        {
          "at": "18D.10",
          "confidence": "read"
        },
        {
          "at": "18D.11",
          "confidence": "read"
        },
        {
          "at": "12C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR14",
      "active": "low",
      "printed": "IR14~",
      "pins": [
        {
          "at": "5A.15",
          "confidence": "read"
        },
        {
          "at": "15A.1",
          "confidence": "read"
        },
        {
          "at": "15A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR15",
      "active": "high",
      "pins": [
        {
          "at": "5A.11",
          "confidence": "read"
        },
        {
          "at": "12C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR15",
      "active": "low",
      "printed": "IR15~",
      "pins": [
        {
          "at": "5A.10",
          "confidence": "read"
        },
        {
          "at": "10D.9",
          "confidence": "read"
        },
        {
          "at": "15A.9",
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
          "at": "10C.3",
          "confidence": "read"
        },
        {
          "at": "10C.1",
          "confidence": "read"
        },
        {
          "at": "10C.14",
          "confidence": "read"
        },
        {
          "at": "10C.12",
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
          "at": "10C.2",
          "confidence": "read"
        },
        {
          "at": "10C.15",
          "confidence": "read"
        },
        {
          "at": "10C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "10C.4",
          "confidence": "read"
        },
        {
          "at": "15D.13",
          "confidence": "read"
        },
        {
          "at": "5D.9",
          "confidence": "inferred"
        },
        {
          "at": "18B.2",
          "confidence": "read"
        },
        {
          "at": "18B.3",
          "confidence": "read"
        },
        {
          "at": "18A.2",
          "confidence": "read"
        },
        {
          "at": "18A.3",
          "confidence": "read"
        },
        {
          "at": "10B.6",
          "confidence": "read"
        },
        {
          "at": "15B.10",
          "confidence": "read"
        },
        {
          "at": "12A.6",
          "confidence": "read"
        },
        {
          "at": "12A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PTSEL",
      "active": "high",
      "pins": [
        {
          "at": "10C.5",
          "confidence": "read"
        },
        {
          "at": "P.86",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "STSQ",
      "active": "high",
      "pins": [
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "R-15C-1.2",
          "confidence": "inferred"
        },
        {
          "at": "15C.3",
          "confidence": "read"
        },
        {
          "at": "15C.4",
          "confidence": "read"
        },
        {
          "at": "15C.5",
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
          "at": "10C.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15C_8",
      "active": "none",
      "pins": [
        {
          "at": "15C.8",
          "confidence": "inferred"
        },
        {
          "at": "18C.9",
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
          "at": "18C.10",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "XEP0",
      "active": "high",
      "pins": [
        {
          "at": "18C.8",
          "confidence": "inferred"
        },
        {
          "at": "10B.5",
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
          "at": "8D.3",
          "confidence": "read"
        },
        {
          "at": "8C.2",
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
          "at": "15A.12",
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
        },
        {
          "at": "8C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XEP5",
      "active": "high",
      "pins": [
        {
          "at": "18D.8",
          "confidence": "read"
        },
        {
          "at": "12C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XEP10",
      "active": "high",
      "pins": [
        {
          "at": "18D.12",
          "confidence": "read"
        },
        {
          "at": "12A.5",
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
          "at": "18B.1",
          "confidence": "read"
        },
        {
          "at": "18B.11",
          "confidence": "read"
        },
        {
          "at": "18B.10",
          "confidence": "read"
        },
        {
          "at": "18B.4",
          "confidence": "read"
        },
        {
          "at": "15C.2",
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
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "18A.1",
          "confidence": "read"
        },
        {
          "at": "18A.11",
          "confidence": "read"
        },
        {
          "at": "18A.10",
          "confidence": "read"
        },
        {
          "at": "18A.4",
          "confidence": "read"
        },
        {
          "at": "15C.13",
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
          "at": "15C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SPEC",
      "active": "high",
      "pins": [
        {
          "at": "15C.12",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        },
        {
          "at": "10B.15",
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
          "at": "15B.1",
          "confidence": "read"
        },
        {
          "at": "15B.15",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        },
        {
          "at": "12A.15",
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
          "confidence": "inferred"
        },
        {
          "at": "10D.1",
          "confidence": "read"
        },
        {
          "at": "10D.2",
          "confidence": "read"
        },
        {
          "at": "10D.4",
          "confidence": "read"
        },
        {
          "at": "12D.4",
          "confidence": "read"
        },
        {
          "at": "12D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SIR9",
      "active": "high",
      "pins": [
        {
          "at": "10D.6",
          "confidence": "read"
        },
        {
          "at": "P.34",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CJARG",
      "active": "low",
      "printed": "CJARG~",
      "pins": [
        {
          "at": "12D.6",
          "confidence": "read"
        },
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "12D.9",
          "confidence": "read"
        },
        {
          "at": "12D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RIR9",
      "active": "high",
      "pins": [
        {
          "at": "12D.8",
          "confidence": "read"
        },
        {
          "at": "15D.4",
          "confidence": "read"
        },
        {
          "at": "15D.10",
          "confidence": "inferred"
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
          "at": "15D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SM",
      "active": "high",
      "pins": [
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "12A.10",
          "confidence": "read"
        },
        {
          "at": "15D.1",
          "confidence": "read"
        },
        {
          "at": "15D.9",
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
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "15D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BREN",
      "active": "low",
      "printed": "BREN~",
      "pins": [
        {
          "at": "15D.6",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REL",
      "active": "low",
      "printed": "REL~",
      "pins": [
        {
          "at": "15D.8",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XEP1",
      "active": "high",
      "pins": [
        {
          "at": "5D.8",
          "confidence": "inferred"
        },
        {
          "at": "10B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XEP2",
      "active": "high",
      "pins": [
        {
          "at": "8D.8",
          "confidence": "inferred"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XEP3",
      "active": "high",
      "pins": [
        {
          "at": "8C.8",
          "confidence": "inferred"
        },
        {
          "at": "12B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR29",
      "active": "high",
      "pins": [
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "18A.12",
          "confidence": "read"
        },
        {
          "at": "18B.12",
          "confidence": "read"
        },
        {
          "at": "15A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR29",
      "active": "low",
      "printed": "MIR29~",
      "pins": [
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "18A.5",
          "confidence": "read"
        },
        {
          "at": "18B.5",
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
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "18A.9",
          "confidence": "read"
        },
        {
          "at": "18B.9",
          "confidence": "read"
        },
        {
          "at": "15A.10",
          "confidence": "read"
        },
        {
          "at": "15A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR31",
      "active": "high",
      "pins": [
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "15A.3",
          "confidence": "read"
        },
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        },
        {
          "at": "12C.2",
          "confidence": "read"
        },
        {
          "at": "15B.2",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_6",
      "active": "none",
      "pins": [
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "18A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_6",
      "active": "none",
      "pins": [
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "18B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MAR8",
      "active": "high",
      "pins": [
        {
          "at": "18B.8",
          "confidence": "inferred"
        },
        {
          "at": "8A.3",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "MAR9",
      "active": "high",
      "pins": [
        {
          "at": "18A.8",
          "confidence": "inferred"
        },
        {
          "at": "8A.4",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "MPAS0",
      "active": "high",
      "pins": [
        {
          "at": "15A.8",
          "confidence": "inferred"
        },
        {
          "at": "10B.14",
          "confidence": "read"
        },
        {
          "at": "12B.14",
          "confidence": "read"
        },
        {
          "at": "12C.14",
          "confidence": "read"
        },
        {
          "at": "15B.14",
          "confidence": "read"
        },
        {
          "at": "12A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR0",
      "active": "high",
      "pins": [
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "10B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR1",
      "active": "high",
      "pins": [
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "10B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_7",
      "active": "none",
      "pins": [
        {
          "at": "10B.7",
          "confidence": "read"
        },
        {
          "at": "5B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_9",
      "active": "none",
      "pins": [
        {
          "at": "10B.9",
          "confidence": "read"
        },
        {
          "at": "5B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR2",
      "active": "high",
      "pins": [
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "12B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR3",
      "active": "high",
      "pins": [
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_7",
      "active": "none",
      "pins": [
        {
          "at": "12B.7",
          "confidence": "read"
        },
        {
          "at": "5B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_9",
      "active": "none",
      "pins": [
        {
          "at": "12B.9",
          "confidence": "read"
        },
        {
          "at": "5B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR4",
      "active": "high",
      "pins": [
        {
          "at": "P.23",
          "confidence": "read"
        },
        {
          "at": "12C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR5",
      "active": "high",
      "pins": [
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "12C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_7",
      "active": "none",
      "pins": [
        {
          "at": "12C.7",
          "confidence": "read"
        },
        {
          "at": "8B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_9",
      "active": "none",
      "pins": [
        {
          "at": "12C.9",
          "confidence": "read"
        },
        {
          "at": "8B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR6",
      "active": "high",
      "pins": [
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "15B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR7",
      "active": "high",
      "pins": [
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "15B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_7",
      "active": "none",
      "pins": [
        {
          "at": "15B.7",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_9",
      "active": "none",
      "pins": [
        {
          "at": "15B.9",
          "confidence": "read"
        },
        {
          "at": "8B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR10",
      "active": "high",
      "pins": [
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "12A.3",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "MIR11",
      "active": "high",
      "pins": [
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_7",
      "active": "none",
      "pins": [
        {
          "at": "12A.7",
          "confidence": "read"
        },
        {
          "at": "8A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_9",
      "active": "none",
      "pins": [
        {
          "at": "12A.9",
          "confidence": "read"
        },
        {
          "at": "8A.6",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "MPCLD",
      "active": "low",
      "printed": "MPCLD~",
      "pins": [
        {
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "5B.9",
          "confidence": "read"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        },
        {
          "at": "8A.9",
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
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "5B.1",
          "confidence": "read"
        },
        {
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPCKL",
      "active": "high",
      "pins": [
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "5B.2",
          "confidence": "read"
        },
        {
          "at": "8B.2",
          "confidence": "read"
        },
        {
          "at": "8A.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "5B_15",
      "active": "none",
      "pins": [
        {
          "at": "5B.15",
          "confidence": "read"
        },
        {
          "at": "8B.10",
          "confidence": "read"
        },
        {
          "at": "8B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_15",
      "active": "none",
      "pins": [
        {
          "at": "8B.15",
          "confidence": "read"
        },
        {
          "at": "8A.10",
          "confidence": "read"
        },
        {
          "at": "8A.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC0",
      "active": "high",
      "pins": [
        {
          "at": "5B.14",
          "confidence": "read"
        },
        {
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "2B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC1",
      "active": "high",
      "pins": [
        {
          "at": "5B.13",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "2B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC2",
      "active": "high",
      "pins": [
        {
          "at": "5B.12",
          "confidence": "read"
        },
        {
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "2B.10",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "MPC3",
      "active": "high",
      "pins": [
        {
          "at": "5B.11",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "2B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC4",
      "active": "high",
      "pins": [
        {
          "at": "8B.14",
          "confidence": "read"
        },
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "2B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC5",
      "active": "high",
      "pins": [
        {
          "at": "8B.13",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "2B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC6",
      "active": "high",
      "pins": [
        {
          "at": "8B.12",
          "confidence": "read"
        },
        {
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "2A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC7",
      "active": "high",
      "pins": [
        {
          "at": "8B.11",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "2A.14",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "MPC8",
      "active": "high",
      "pins": [
        {
          "at": "8A.14",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "2A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC9",
      "active": "high",
      "pins": [
        {
          "at": "8A.13",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "2A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC10",
      "active": "high",
      "pins": [
        {
          "at": "8A.12",
          "confidence": "read"
        },
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "2A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC11",
      "active": "high",
      "pins": [
        {
          "at": "8A.11",
          "confidence": "read"
        },
        {
          "at": "P.57",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPCRO",
      "active": "low",
      "printed": "MPCRO~",
      "pins": [
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "2B.1",
          "confidence": "read"
        },
        {
          "at": "2B.15",
          "confidence": "read"
        },
        {
          "at": "2A.15",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1075",
    "partNumber": "322156",
    "title": "Micro Addressing",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Micro code addressing.",
    "printVersion": "II",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "II",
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322156.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322156.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322156.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322156.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322156.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322156.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322156.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322156.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322156.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322156.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322156.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322156.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1075-microaddressing-files/sources/2A75-p90.png",
      "title": "2A75 MICROADDRESSING (book page 90)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 90,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "MICROADDRESSING",
      "source": 1,
      "sheetNumber": "2A75"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 429,
      "y": 188,
      "width": 92,
      "height": 359,
      "kind": "chip",
      "ref": "2D",
      "by": "tool",
      "score": 0.36
    },
    {
      "source": 1,
      "x": 421,
      "y": 1133,
      "width": 94,
      "height": 357,
      "kind": "chip",
      "ref": "5C",
      "by": "tool",
      "score": 0.445
    },
    {
      "source": 1,
      "x": 418,
      "y": 1602,
      "width": 93,
      "height": 358,
      "kind": "chip",
      "ref": "5A",
      "by": "tool",
      "score": 0.524
    },
    {
      "source": 1,
      "x": 1200,
      "y": 208,
      "width": 122,
      "height": 270,
      "kind": "chip",
      "ref": "10C",
      "by": "tool",
      "score": 0.816
    },
    {
      "source": 1,
      "x": 2581,
      "y": 435,
      "width": 185,
      "height": 241,
      "kind": "chip",
      "ref": "5B",
      "by": "tool",
      "score": 0.331
    },
    {
      "source": 1,
      "x": 425,
      "y": 661,
      "width": 94,
      "height": 359,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0.734
    },
    {
      "source": 1,
      "x": 3082,
      "y": 1439,
      "width": 64,
      "height": 238,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.783
    },
    {
      "source": 1,
      "x": 3086,
      "y": 1056,
      "width": 61,
      "height": 122,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3086,
      "y": 437,
      "width": 66,
      "height": 240,
      "kind": "chip",
      "ref": "2B",
      "by": "tool",
      "score": 0.837
    },
    {
      "source": 1,
      "x": 3086,
      "y": 937,
      "width": 61,
      "height": 123,
      "kind": "chip",
      "ref": "2B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1716,
      "y": 1931,
      "width": 62,
      "height": 333,
      "kind": "gate",
      "ref": "18A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.668
    },
    {
      "source": 1,
      "x": 2303,
      "y": 1937,
      "width": 63,
      "height": 331,
      "kind": "gate",
      "ref": "15A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.763
    },
    {
      "source": 1,
      "x": 1344,
      "y": 517,
      "width": 63,
      "height": 329,
      "kind": "gate",
      "ref": "5D",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.828
    },
    {
      "source": 1,
      "x": 1340,
      "y": 1282,
      "width": 59,
      "height": 328,
      "kind": "gate",
      "ref": "8C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.866
    },
    {
      "source": 1,
      "x": 1342,
      "y": 900,
      "width": 61,
      "height": 328,
      "kind": "gate",
      "ref": "8D",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.898
    },
    {
      "source": 1,
      "x": 1337,
      "y": 1668,
      "width": 61,
      "height": 329,
      "kind": "gate",
      "ref": "18B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.909
    },
    {
      "source": 1,
      "x": 891,
      "y": 2107,
      "width": 32,
      "height": 124,
      "kind": "gate",
      "ref": "15D",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.423
    },
    {
      "source": 1,
      "x": 416,
      "y": 2102,
      "width": 33,
      "height": 120,
      "kind": "gate",
      "ref": "15D",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.421
    },
    {
      "source": 1,
      "x": 803,
      "y": 1717,
      "width": 34,
      "height": 134,
      "kind": "gate",
      "ref": "10D",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.414
    },
    {
      "source": 1,
      "x": 805,
      "y": 1485,
      "width": 35,
      "height": 127,
      "kind": "gate",
      "ref": "10D",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.612
    },
    {
      "source": 1,
      "x": 1690,
      "y": 1580,
      "width": 33,
      "height": 94,
      "kind": "gate",
      "ref": "15C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.588
    },
    {
      "source": 1,
      "x": 1729,
      "y": 168,
      "width": 34,
      "height": 94,
      "kind": "gate",
      "ref": "15C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.482
    },
    {
      "source": 1,
      "x": 1078,
      "y": 530,
      "width": 35,
      "height": 94,
      "kind": "gate",
      "ref": "15C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.563
    },
    {
      "source": 1,
      "x": 744,
      "y": 1929,
      "width": 32,
      "height": 67,
      "kind": "gate",
      "ref": "12D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.463
    },
    {
      "source": 1,
      "x": 830,
      "y": 2225,
      "width": 32,
      "height": 65,
      "kind": "gate",
      "ref": "12D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.703
    },
    {
      "source": 1,
      "x": 859,
      "y": 2005,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "12D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.796
    },
    {
      "source": 1,
      "x": 2128,
      "y": 1977,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "18C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.73
    },
    {
      "source": 1,
      "x": 1731,
      "y": 317,
      "width": 30,
      "height": 56,
      "kind": "gate",
      "ref": "18C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.838
    },
    {
      "source": 1,
      "x": 1846,
      "y": 242,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "18C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.431
    },
    {
      "source": 1,
      "x": 1107,
      "y": 1178,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "ref": "18C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.747
    },
    {
      "source": 1,
      "x": 2580,
      "y": 935,
      "width": 183,
      "height": 242,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2574,
      "y": 1436,
      "width": 185,
      "height": 241,
      "kind": "chip",
      "ref": "8A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1811,
      "y": 1021,
      "width": 91,
      "height": 300,
      "kind": "chip",
      "ref": "15B",
      "by": "tool",
      "score": 0.531
    },
    {
      "source": 1,
      "x": 2248,
      "y": 1464,
      "width": 93,
      "height": 299,
      "kind": "chip",
      "ref": "12A",
      "by": "tool",
      "score": 0.533
    },
    {
      "source": 1,
      "x": 1813,
      "y": 520,
      "width": 93,
      "height": 298,
      "kind": "chip",
      "ref": "12B",
      "by": "tool",
      "score": 0.618
    },
    {
      "source": 1,
      "x": 2256,
      "y": 346,
      "width": 94,
      "height": 298,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0.396
    },
    {
      "source": 1,
      "x": 2253,
      "y": 846,
      "width": 90,
      "height": 299,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0.625
    },
    {
      "source": 1,
      "x": 1809,
      "y": 1433,
      "width": 63,
      "height": 93,
      "kind": "gate",
      "ref": "18D",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.437
    },
    {
      "source": 1,
      "x": 1777,
      "y": 1756,
      "width": 61,
      "height": 94,
      "kind": "gate",
      "ref": "18D",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.325
    },
    {
      "source": 1,
      "x": 1077,
      "y": 1045,
      "width": 63,
      "height": 94,
      "kind": "gate",
      "ref": "18D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.454
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 90,
        "sheetNumber": "2A75",
        "revision": "1075, 1075/II",
        "title": "MICROADDRESSING",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322156-1.jpg",
        "catalogueFile": "322156/322156-Component Side - PCB Version II old.jpg",
        "side": "component",
        "version": "II",
        "variant": "old",
        "caption": "Component side, PCB version II, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322156-2.jpg",
        "catalogueFile": "322156/322156-Solder Side - PCB Version II old.jpg",
        "side": "solder",
        "version": "II",
        "variant": "old",
        "caption": "Solder side, PCB version II, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322156-3.jpg",
        "catalogueFile": "322156/322156-Component Side - PCB Version II new.jpg",
        "side": "component",
        "version": "II",
        "variant": "new",
        "caption": "Component side, PCB version II, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322156-4.jpg",
        "catalogueFile": "322156/322156-Solder Side - PCB Version II new.jpg",
        "side": "solder",
        "version": "II",
        "variant": "new",
        "caption": "Solder side, PCB version II, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322156.html",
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
      "x": 1811,
      "y": 1021,
      "width": 91,
      "height": 300,
      "kind": "chip",
      "code": "15B",
      "readBy": "a person, 2026-12-24",
      "score": 0.531,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S153 written in the box; the catalogue has no 74S153 file, type left empty",
      "found": {
        "x": 1810,
        "y": 955,
        "width": 88,
        "height": 422
      }
    },
    {
      "source": 1,
      "x": 429,
      "y": 188,
      "width": 92,
      "height": 359,
      "kind": "chip",
      "code": "2D",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.36,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74175 written in the box",
      "found": {
        "x": 416,
        "y": 188,
        "width": 101,
        "height": 365
      }
    },
    {
      "source": 1,
      "x": 421,
      "y": 1133,
      "width": 94,
      "height": 357,
      "kind": "chip",
      "code": "5C",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.445,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74175 written in the box",
      "found": {
        "x": 424,
        "y": 1115,
        "width": 100,
        "height": 357
      }
    },
    {
      "source": 1,
      "x": 2248,
      "y": 1464,
      "width": 93,
      "height": 299,
      "kind": "chip",
      "code": "12A",
      "readBy": "a person, 2026-12-24",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S153 written in the box; the catalogue has no 74S153 file, type left empty",
      "found": {
        "x": 2249,
        "y": 1399,
        "width": 83,
        "height": 430
      }
    },
    {
      "source": 1,
      "x": 418,
      "y": 1602,
      "width": 93,
      "height": 358,
      "kind": "chip",
      "code": "5A",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.524,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74175 written in the box",
      "found": {
        "x": 420,
        "y": 1606,
        "width": 93,
        "height": 367
      }
    },
    {
      "source": 1,
      "x": 1813,
      "y": 520,
      "width": 93,
      "height": 298,
      "kind": "chip",
      "code": "12B",
      "score": 0.618,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S153 written in the box; the catalogue has no 74S153 file, type left empty",
      "found": {
        "x": 1814,
        "y": 451,
        "width": 88,
        "height": 373
      }
    },
    {
      "source": 1,
      "x": 1200,
      "y": 208,
      "width": 122,
      "height": 270,
      "kind": "chip",
      "code": "10C",
      "type": "74151",
      "readBy": "a person, 2026-12-24",
      "score": 0.816,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74151 written in the box",
      "found": {
        "x": 1201,
        "y": 193,
        "width": 123,
        "height": 249
      }
    },
    {
      "source": 1,
      "x": 2581,
      "y": 435,
      "width": 185,
      "height": 241,
      "kind": "chip",
      "code": "5B",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74161 written in the box",
      "found": {
        "x": 2613,
        "y": 429,
        "width": 122,
        "height": 251
      }
    },
    {
      "source": 1,
      "x": 2256,
      "y": 346,
      "width": 94,
      "height": 298,
      "kind": "chip",
      "code": "10B",
      "readBy": "a person, 2026-12-24",
      "score": 0.396,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S153 written in the box; the catalogue has no 74S153 file, type left empty",
      "found": {
        "x": 2262,
        "y": 323,
        "width": 90,
        "height": 333
      }
    },
    {
      "source": 1,
      "x": 425,
      "y": 661,
      "width": 94,
      "height": 359,
      "kind": "chip",
      "code": "2C",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.734,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74175 written in the box",
      "found": {
        "x": 429,
        "y": 659,
        "width": 83,
        "height": 334
      }
    },
    {
      "source": 1,
      "x": 2253,
      "y": 846,
      "width": 90,
      "height": 299,
      "kind": "chip",
      "code": "12C",
      "readBy": "a person, 2026-12-24",
      "score": 0.625,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S153 written in the box; the catalogue has no 74S153 file, type left empty",
      "found": {
        "x": 2257,
        "y": 814,
        "width": 82,
        "height": 329
      }
    },
    {
      "source": 1,
      "x": 3082,
      "y": 1439,
      "width": 64,
      "height": 238,
      "kind": "chip",
      "code": "2A",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.783,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8098 written in the box (DM8098 in the parts list)",
      "found": {
        "x": 3076,
        "y": 1454,
        "width": 74,
        "height": 216
      }
    },
    {
      "source": 1,
      "x": 3086,
      "y": 437,
      "width": 66,
      "height": 240,
      "kind": "chip",
      "code": "2B",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.837,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8098 written in the box (DM8098 in the parts list)",
      "found": {
        "x": 3082,
        "y": 460,
        "width": 72,
        "height": 196
      }
    },
    {
      "source": 1,
      "x": 1716,
      "y": 1931,
      "width": 62,
      "height": 333,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "18A",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.668,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate, one in the pack, with an S for Schottky at the foot; type from the parts list (6 pk 74S64: 5D, 8D, 8C, 18B, 18A, 15A)",
      "found": {
        "x": 1715,
        "y": 2011,
        "width": 62,
        "height": 181
      }
    },
    {
      "source": 1,
      "x": 2303,
      "y": 1937,
      "width": 63,
      "height": 331,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "15A",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.763,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate, one in the pack, with an S for Schottky at the foot; type from the parts list (6 pk 74S64: 5D, 8D, 8C, 18B, 18A, 15A)",
      "found": {
        "x": 2303,
        "y": 2021,
        "width": 62,
        "height": 170
      }
    },
    {
      "source": 1,
      "x": 1344,
      "y": 517,
      "width": 63,
      "height": 329,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "5D",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.828,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate, one in the pack, with an S for Schottky at the foot; type from the parts list (6 pk 74S64: 5D, 8D, 8C, 18B, 18A, 15A)",
      "found": {
        "x": 1343,
        "y": 602,
        "width": 62,
        "height": 167
      }
    },
    {
      "source": 1,
      "x": 1340,
      "y": 1282,
      "width": 59,
      "height": 328,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "8C",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.866,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate, one in the pack, with an S for Schottky at the foot; type from the parts list (6 pk 74S64: 5D, 8D, 8C, 18B, 18A, 15A)",
      "found": {
        "x": 1337,
        "y": 1369,
        "width": 65,
        "height": 156
      }
    },
    {
      "source": 1,
      "x": 1342,
      "y": 900,
      "width": 61,
      "height": 328,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "8D",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.898,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate, one in the pack, with an S for Schottky at the foot; type from the parts list (6 pk 74S64: 5D, 8D, 8C, 18B, 18A, 15A)",
      "found": {
        "x": 1339,
        "y": 985,
        "width": 62,
        "height": 163
      }
    },
    {
      "source": 1,
      "x": 1337,
      "y": 1668,
      "width": 61,
      "height": 329,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "18B",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.909,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT gate, one in the pack, with an S for Schottky at the foot; type from the parts list (6 pk 74S64: 5D, 8D, 8C, 18B, 18A, 15A)",
      "found": {
        "x": 1335,
        "y": 1755,
        "width": 62,
        "height": 159
      }
    },
    {
      "source": 1,
      "x": 891,
      "y": 2107,
      "width": 32,
      "height": 124,
      "kind": "gate",
      "gate": "nor",
      "code": "15D",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.423,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NOR gate with a strobe input; type from the parts list (2 pk 7425: 10D, 15D)",
      "found": {
        "x": 887,
        "y": 2120,
        "width": 43,
        "height": 100
      }
    },
    {
      "source": 1,
      "x": 803,
      "y": 1717,
      "width": 34,
      "height": 134,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.414,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NOR gate with a strobe input; type from the parts list (2 pk 7425: 10D, 15D)",
      "found": {
        "x": 801,
        "y": 1730,
        "width": 40,
        "height": 105
      }
    },
    {
      "source": 1,
      "x": 1809,
      "y": 1433,
      "width": 63,
      "height": 93,
      "kind": "gate",
      "gate": "and",
      "code": "18D",
      "readBy": "a person, 2026-12-24",
      "score": 0.437,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate with an S for Schottky below it; type from the parts list (1 pk 74S11); the catalogue has no 74S11 file, type left empty",
      "found": {
        "x": 1813,
        "y": 1442,
        "width": 56,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 1777,
      "y": 1756,
      "width": 61,
      "height": 94,
      "kind": "gate",
      "gate": "nor",
      "code": "18D",
      "readBy": "a person, 2026-12-24",
      "score": 0.325,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate with an S for Schottky below it; type from the parts list (1 pk 74S11); the catalogue has no 74S11 file, type left empty",
      "found": {
        "x": 1768,
        "y": 1785,
        "width": 51,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 3087,
      "y": 937,
      "width": 61,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "8098",
      "readBy": "carried from chip box 13 at 2B, settled by a person",
      "score": 0.5,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "one driver of the second part of bus driver 2B, found as a gate; that part has its own chip box"
    },
    {
      "source": 1,
      "x": 805,
      "y": 1485,
      "width": 35,
      "height": 127,
      "kind": "gate",
      "gate": "nor",
      "code": "10D",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.612,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NOR gate with a strobe input; type from the parts list (2 pk 7425: 10D, 15D)",
      "found": {
        "x": 804,
        "y": 1510,
        "width": 36,
        "height": 81
      }
    },
    {
      "source": 1,
      "x": 3089,
      "y": 1058,
      "width": 49,
      "height": 55,
      "kind": "gate",
      "gate": "buffer",
      "code": "2A",
      "type": "8098",
      "readBy": "carried from chip box 12 at 2A, settled by a person",
      "score": 0.44,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "one driver of the second part of bus driver 2A, found as a gate; that part has its own chip box"
    },
    {
      "source": 1,
      "x": 416,
      "y": 2102,
      "width": 33,
      "height": 120,
      "kind": "gate",
      "gate": "nand",
      "code": "15D",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.421,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NOR gate with a strobe input; type from the parts list (2 pk 7425: 10D, 15D)",
      "found": {
        "x": 412,
        "y": 2127,
        "width": 36,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1077,
      "y": 1045,
      "width": 63,
      "height": 94,
      "kind": "gate",
      "gate": "nand",
      "code": "18D",
      "readBy": "a person, 2026-12-24",
      "score": 0.454,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input AND gate with an S for Schottky below it; type from the parts list (1 pk 74S11); the catalogue has no 74S11 file, type left empty",
      "found": {
        "x": 1082,
        "y": 1068,
        "width": 47,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1690,
      "y": 1580,
      "width": 33,
      "height": 94,
      "kind": "gate",
      "gate": "nand",
      "code": "15C",
      "type": "74S10",
      "readBy": "a person, 2026-12-24",
      "score": 0.588,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate with an S for Schottky below it; type from the parts list (1 pk 74S10)",
      "found": {
        "x": 1688,
        "y": 1595,
        "width": 36,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 3110,
      "y": 1114,
      "width": 39,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "type": "8098",
      "readBy": "carried from chip box 12 at 2A, settled by a person",
      "score": 0.621,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "one driver of the second part of bus driver 2A, found as a gate; that part has its own chip box"
    },
    {
      "source": 1,
      "x": 744,
      "y": 1929,
      "width": 32,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "12D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.463,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate without an S below it; type from the parts list (1 pk 7400)",
      "found": {
        "x": 740,
        "y": 1932,
        "width": 36,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1729,
      "y": 168,
      "width": 34,
      "height": 94,
      "kind": "gate",
      "gate": "nand",
      "code": "15C",
      "type": "74S10",
      "readBy": "a person, 2026-12-24",
      "score": 0.482,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate with an S for Schottky below it; type from the parts list (1 pk 74S10)",
      "found": {
        "x": 1729,
        "y": 188,
        "width": 34,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1078,
      "y": 530,
      "width": 35,
      "height": 94,
      "kind": "gate",
      "gate": "nand",
      "code": "15C",
      "type": "74S10",
      "readBy": "a person, 2026-12-24",
      "score": 0.563,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate with an S for Schottky below it; type from the parts list (1 pk 74S10)",
      "found": {
        "x": 1080,
        "y": 548,
        "width": 34,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 2128,
      "y": 1977,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.73,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate with an S for Schottky below it; type from the parts list (1 pk 74S00)",
      "found": {
        "x": 2128,
        "y": 1982,
        "width": 35,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 830,
      "y": 2225,
      "width": 32,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "12D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.703,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate without an S below it; type from the parts list (1 pk 7400)",
      "found": {
        "x": 831,
        "y": 2227,
        "width": 30,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1731,
      "y": 317,
      "width": 30,
      "height": 56,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.838,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate with an S for Schottky below it; type from the parts list (1 pk 74S00)",
      "found": {
        "x": 1729,
        "y": 323,
        "width": 34,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 1846,
      "y": 242,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.431,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate with an S for Schottky below it; type from the parts list (1 pk 74S00)",
      "found": {
        "x": 1847,
        "y": 245,
        "width": 30,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 859,
      "y": 2005,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "12D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.796,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate without an S below it; type from the parts list (1 pk 7400)",
      "found": {
        "x": 863,
        "y": 2012,
        "width": 29,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1107,
      "y": 1178,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.747,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate with an S for Schottky below it; type from the parts list (1 pk 74S00)",
      "found": {
        "x": 1106,
        "y": 1187,
        "width": 33,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 2580,
      "y": 935,
      "width": 183,
      "height": 242,
      "kind": "chip",
      "code": "8B",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "74161 written in the box"
    },
    {
      "source": 1,
      "x": 2574,
      "y": 1436,
      "width": 185,
      "height": 241,
      "kind": "chip",
      "code": "8A",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "74161 written in the box"
    },
    {
      "source": 1,
      "x": 3086,
      "y": 937,
      "width": 61,
      "height": 123,
      "kind": "chip",
      "code": "2B",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "second part of bus driver 2B (two drivers, pins 12 to 11 and 14 to 13), 8098 written at its foot; the upper half of one outline that holds the second parts of 2B and 2A, split by a line"
    },
    {
      "source": 1,
      "x": 3086,
      "y": 1056,
      "width": 61,
      "height": 122,
      "kind": "chip",
      "code": "2A",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "second part of bus driver 2A (two drivers, pins 12 to 11 and 14 to 13), 8098 written at its foot; the lower half of one outline that holds the second parts of 2B and 2A, split by a line"
    }
  ]
}
