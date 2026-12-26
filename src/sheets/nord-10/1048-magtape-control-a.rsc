{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 7,
    "modified": "2026-12-26T00:12:02Z"
  },
  "sheet": {
    "id": "2A48",
    "title": "MAGTAPE CONTROL A",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 62
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Types: 74175 (18A, 13C), 7474 (16B) and 74S64 (16C, 13B) are printed at the symbol. Every other type comes from the page's parts list (1 pk 7410, 1 pk 7400, 2 pk 7402, 1 pk 7408, 3 pk 7414, 1 pk 7427, 1 pk 7474, 2 pk 74S64, 2 pk 74123, 1 pk 74175, 5 pk 8098, 20 pk) and the pin numbers at each symbol, which fit that type's catalogue file.\nsheet 1: The parts list prints 1 pk 74175, but the drawing has 74175 printed in two boxes with two position codes, 18A and 13C. Not settled here.\nsheet 1: The five 8098 are drawn as four tall boxes. 9A, 7A and 11A are one box each. The box at the left under 9A holds four drivers marked 9B (pins 4-5, 2-3, 10-9, 6-7, enable pin 1 at the top) and, under a line across the box, two drivers marked 7B (pins 14-13, 12-11, enable pin 15 at the bottom). The box under 7A holds four drivers marked 7B (enable pin 1 at the top) and two marked 9B (pins 12-11, 14-13, enable pin 15 at the bottom).\nsheet 1: No connector line: the names printed at circles 10-55 are the card's own (DA0 at 37, DW0 at 29, WCZ at 44 ...), not the bus names of nord10-io-card-backplane.json, so this card does not sit in an I/O bus position. No supply circles are drawn.\nsheet 1: R-11A-1: a resistor with no value printed, drawn below 11A between a bar marked +5V and the label H. It is the pull-up of every input marked H on the page.\nsheet 1: The page's list of other parts prints: 4 1K, 4 Lamper, 1 15K, 2 10K, 1 33K, 330pF, 1000pF, 2200pF, 3 220 ohm, 3 330 ohm. Drawn on the page: one 1K, four lamps, one 15K, two 10K, one 33K, the three capacitors and a 10nF that is not on the list, two 220 ohm, one 330 ohm, and the resistor with no value. OPEN: where the other 1K, 220 ohm and 330 ohm resistors are.\nsheet 1: The supply end of R-2C-1, R-2C-2, R-2C-3, R-4C-1, R-4C-2 is a bare bar with no text. The same bar carries the text +5V at R-11A-1, so they are placed on +5V as inferred. The upper end of R-11B-1 is faded in the scan and is placed on +5V as inferred for the same reason (R-11B-2 below it goes to a ground symbol).\nsheet 1: 9A pins 14 and 13 are blurred on the scan (they read as \"14\" and \"13\" only with the pinout beside them); the other eight numbers of 9A are clear.\nsheet 1: Ground rail right of the FIS circles: circles 68, 70, 80, 82, 84, 72, 74, 76, a circle printed 77, 92 and 86, down to a ground symbol. The circle printed 77 on the rail is NOT written: 77 is also printed on the FIS04 line of 9B pin 9, and a plug pin cannot be both. OPEN: which number the rail circle between 76 and 92 really is.\nsheet 1: Each FIS line and each of DA2-DA5 carries an open diamond (the name goes on elsewhere on the page).\nsheet 1: 18A is drawn as three stacked parts. The wire from pin 2 goes right, down and back along the dividing line to the small box marked 5 on the left side; the wire from pin 7 goes the same way to the small box marked 12. Pins 3, 6, 11, 13, 14, 15 are not on the drawing.\nsheet 1: The name at circle 35 (7A pin 12) is written DW6: its last digit can be read as 5 or 6 on the scan, DW5 is printed clearly at circle 31, and the two are different wires.\nsheet 1: The FIS lines are driven by 9A/9B (enable ENCOM) and by 7A/7B (enable ENCOM~): two three-state drivers on each line, joined by name (open diamonds on both).\nsheet 1: WSWCP (9B pin 12) and FSWCP (4B pin 10) are printed with different first letters and are kept as two signals. OPEN: whether they are one wire.\nsheet 1: Circle 12 carries two names, SL with level 0 and under it SHTE with level 0. The net is called SL~.\nsheet 1: Ground column right of 11A: circles 62, 64, 66 and a fourth circle that is also printed 64. The fourth is NOT written. OPEN: its real number.\nsheet 1: 16C: the top wire is a loop from the DCL line of pin 13 up to the pin above it; that pin's number is a blot. It is written as pin 12, the only pin left in the four-input group (1, 11, 12, 13). The lowest group: the number 9 is printed with no wire visible, a short stub rises from the dot on the GND line of the pin below, whose number is smudged (read as 10). Pins 12, 9 and 10 are on the inferred line.\nsheet 1: 11B pin 12 ends at the text N.C.\nsheet 1: Circle 11 carries two names, SEL1 with level 1 and SEL2 with level 1. The net is called SEL1. The pin numbers 1 and 3 of this 11C gate are smudged.\nsheet 1: 4B_13 is printed M2 with a star and level 0 at circle 10, with the text (To 1014). It is named after its driver so that it does not join M2~ of circle 8, which is another wire.\nsheet 1: DMA~ at 4B pin 11 is printed DMA with level 0; the output of 13C is printed DMA1 with level 0. Kept as two signals as printed. OPEN: whether they are one wire.\nsheet 1: 2A_11 is printed ENCOM with level 1 at circle 5. It is the output of 2A pin 11; ENCOM is also the output of 16B pin 5 (with an open diamond). Joining them would tie two outputs together, so the wire to circle 5 is named after its driver. OPEN: which of the two feeds 9A, 9B and 16B pin 13.\nsheet 1: DWC~: circle 46 is printed DWC with level 0 and circle 20 DCS with level 0; both are on the output wire of 19C pin 8.\nsheet 1: 5A pin 6 at circle 26: the number is smudged and can be read as 5 or 6; the input of the same gate is a clear 5.\nsheet 1: Four lamps (circle with a cross), one on each of 18C pins 4, 6, 8, 10, the other ends on one rail to a ground symbol. No pin numbers printed: pin 1 = the gate end, pin 2 = the ground end.\nsheet 1: Circle 55 carries WRITE CORE with level 1 and under it the text WRITE 1022. The wires at 11B pins 11 and 10 are faded near the gate.\nsheet 1: 7C_2: circle 6 is printed MC with a small digit that can be read as 0 or 2, and has an open diamond with no name. It is NOT joined to MC~ of circle 47 because that digit is not settled. OPEN.\nsheet 1: ST0 is printed S T and a third sign that is 0 or the letter O, then level 1, at 7C pin 1 and at 13C pin 1. ST with level 1 (5A pin 4, 16B pin 1) is another signal.\nsheet 1: 2C, half with pins 1, 2, 3, 4, 15: text 200nsec at pin 4; 33K from pin 15 to the bar; no capacitor and no pin 14 drawn. Half with pins 9, 10, 11, 5, 12, 6, 7: text 10 usec in the box; 2200pF between pins 6 and 7, 15K from pin 7 to the bar; 1K from the MC line of pin 9 to a bar.\nsheet 1: 4C, half with pins 9, 10, 11, 12, 6, 7: text 3 usek, 1000pF between pins 6 and 7, 10K from pin 7 to the bar. Half with pins 1, 2, 3, 4, 14, 15: text 1 usec, 330pF between pins 14 and 15, 10K from pin 15 to the bar.\nsheet 1: 13B: one wire marked \"11, 12\" carries FBUTS to both pins. The pin joined to pin 1 by a bracket on the DA2 line has a number that reads 11 or 13; it is written 13, the only pin left in the four-input group, and is on the inferred line.\nsheet 1: On the lines of circles 57 and 59, left of 13B, a short line crosses each wire with a cup or arch sign at its ends: one cup above the line of 57, an arch and a cup facing each other between the two lines, an arch below the line of 59. They look like places for wire links, drawn open. Not written as parts. OPEN: what they are. FONLS carries the text (on line).\nsheet 1: The wire down from 7C pin 13 has dots at the line to 13C pin 4 and at 11C pin 12, then crosses the DA3 line to 11C pin 13 and the wire from 11C pin 11 to 11B pin 5 with no dot (not joined) and ends at 11C pin 9.\nsheet 1: 13C outputs: each has a small 0 or 1 inside the box edge and the pin number outside. 0 6, 1 7, 0 11, 1 10, 0 14, 1 15 are clear. The first, marked 0 and named DMA1 with level 0, has a number that cannot be read; it is written as pin 3 (the inverted output of the first flip-flop, as the other 0 outputs are) on the inferred line. Pin 2 is not on the drawing.\nsheet 1: Circle 8 carries the text (from 1013). The 4B gate at circle 9 is badly faded: the input number 3, the output number 1 and the names T2 (level 0), M3 and FRWUC are there, the wire from circle 9 and the lower input number are gone. 4B pin 2 is the only pin left of that gate and is on the inferred line.\nsheet 1: 11C pin 5 comes from the text N.C. and pin 6 ends at the text N.C.\nsheet 1: The 11B inverter from FBUTS~ (circle 61) to FBUTS: the numbers printed at it read 11 at the input (with a sign like a 4 above it) and 10 at the output, the same numbers as the 11B gate from READ~ to circle 17, where they are clear. A pin cannot be on two wires. The one gate of 11B not used elsewhere on the page is 3 to 4; its pins are left OPEN and are in no net. So FBUTS~ has no gate input and FBUTS no driver in this reading. The text 220 ohm is printed twice beside R-11B-1 (the print is doubled there).\nsheet 1: The 9C gate to 5A pin 13 is faded and its T3 name is printed twice, one above the other. The name at pin 2 reads MC or MO with level 0; it is put on MC~ as inferred (there is no other name like it on the page).\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nPins drawn as unconnected stubs: 11B.12 11C.5 11C.6\nOPEN, pins not settled from the drawing (left out of every net): 11B.3 11B.4"
  },
  "parts": [
    {
      "ref": "16B",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "74175",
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
      "ref": "16C",
      "type": "74S64",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "74S64",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11C",
      "type": "7408",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "7400",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19C",
      "type": "7410",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "7402",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11B",
      "type": "7414",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9C",
      "type": "7427",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7C",
      "type": "7402",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5A",
      "type": "7414",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "7414",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11A",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9B",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "74123",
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
      "ref": "C-2C-1",
      "type": "C",
      "value": "2200PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-4C-1",
      "type": "C",
      "value": "1000PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-4C-2",
      "type": "C",
      "value": "330PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-5A-1",
      "type": "C",
      "value": "10NF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "L-18C-1",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "L-18C-2",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "L-18C-3",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "L-18C-4",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-11A-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-11B-1",
      "type": "R",
      "value": "220OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-11B-2",
      "type": "R",
      "value": "330OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-2C-1",
      "type": "R",
      "value": "33KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-2C-2",
      "type": "R",
      "value": "15KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-2C-3",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-4C-1",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-4C-2",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-5A-1",
      "type": "R",
      "value": "220OHM",
      "confidence": "read",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "9A/5",
      "part": "9A",
      "kind": "other",
      "inputs": [
        4
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "9A/7",
      "part": "9A",
      "kind": "other",
      "inputs": [
        6
      ],
      "output": 7,
      "confidence": "read"
    },
    {
      "id": "9A/11",
      "part": "9A",
      "kind": "other",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "9A/13",
      "part": "9A",
      "kind": "other",
      "inputs": [
        14
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "9A/9",
      "part": "9A",
      "kind": "other",
      "inputs": [
        10
      ],
      "output": 9,
      "confidence": "read"
    },
    {
      "id": "9B/5",
      "part": "9B",
      "kind": "other",
      "inputs": [
        4
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "9B/3",
      "part": "9B",
      "kind": "other",
      "inputs": [
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "9B/9",
      "part": "9B",
      "kind": "other",
      "inputs": [
        10
      ],
      "output": 9,
      "confidence": "read"
    },
    {
      "id": "9B/7",
      "part": "9B",
      "kind": "other",
      "inputs": [
        6
      ],
      "output": 7,
      "confidence": "read"
    },
    {
      "id": "9B/11",
      "part": "9B",
      "kind": "other",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "9B/13",
      "part": "9B",
      "kind": "other",
      "inputs": [
        14
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "7A/5",
      "part": "7A",
      "kind": "other",
      "inputs": [
        4
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "7A/7",
      "part": "7A",
      "kind": "other",
      "inputs": [
        6
      ],
      "output": 7,
      "confidence": "read"
    },
    {
      "id": "7A/11",
      "part": "7A",
      "kind": "other",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "7A/13",
      "part": "7A",
      "kind": "other",
      "inputs": [
        14
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "7A/9",
      "part": "7A",
      "kind": "other",
      "inputs": [
        10
      ],
      "output": 9,
      "confidence": "read"
    },
    {
      "id": "7B/5",
      "part": "7B",
      "kind": "other",
      "inputs": [
        4
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "7B/3",
      "part": "7B",
      "kind": "other",
      "inputs": [
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "7B/9",
      "part": "7B",
      "kind": "other",
      "inputs": [
        10
      ],
      "output": 9,
      "confidence": "read"
    },
    {
      "id": "7B/7",
      "part": "7B",
      "kind": "other",
      "inputs": [
        6
      ],
      "output": 7,
      "confidence": "read"
    },
    {
      "id": "7B/13",
      "part": "7B",
      "kind": "other",
      "inputs": [
        14
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "7B/11",
      "part": "7B",
      "kind": "other",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "11A/5",
      "part": "11A",
      "kind": "other",
      "inputs": [
        4
      ],
      "output": 5,
      "confidence": "read"
    },
    {
      "id": "11A/3",
      "part": "11A",
      "kind": "other",
      "inputs": [
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "11A/7",
      "part": "11A",
      "kind": "other",
      "inputs": [
        6
      ],
      "output": 7,
      "confidence": "read"
    },
    {
      "id": "11A/13",
      "part": "11A",
      "kind": "other",
      "inputs": [
        14
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "11A/11",
      "part": "11A",
      "kind": "other",
      "inputs": [
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "16C/8",
      "part": "16C",
      "kind": "and-or-invert",
      "inputs": [
        12,
        13,
        11,
        1,
        3,
        2,
        5,
        6,
        4,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13B/8",
      "part": "13B",
      "kind": "and-or-invert",
      "inputs": [
        5,
        6,
        4,
        2,
        3,
        1,
        13,
        11,
        12,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11C/3",
      "part": "11C",
      "kind": "and",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "11C/11",
      "part": "11C",
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "11C/8",
      "part": "11C",
      "kind": "and",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11C/6",
      "part": "11C",
      "kind": "and",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "2A/11",
      "part": "2A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "2A/8",
      "part": "2A",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "19C/8",
      "part": "19C",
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
      "id": "4B/13",
      "part": "4B",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "4B/10",
      "part": "4B",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "4B/4",
      "part": "4B",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "4B/1",
      "part": "4B",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "7C/1",
      "part": "7C",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "7C/13",
      "part": "7C",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "9C/6",
      "part": "9C",
      "kind": "nor",
      "inputs": [
        4,
        5,
        3
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "9C/12",
      "part": "9C",
      "kind": "nor",
      "inputs": [
        1,
        2,
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "11B/8",
      "part": "11B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11B/10",
      "part": "11B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "11B/12",
      "part": "11B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "11B/2",
      "part": "11B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "11B/6",
      "part": "11B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11B/4",
      "part": "11B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "5A/8",
      "part": "5A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5A/2",
      "part": "5A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "5A/4",
      "part": "5A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "5A/6",
      "part": "5A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5A/12",
      "part": "5A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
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
      "id": "18C/10",
      "part": "18C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "DA0",
      "active": "high",
      "pins": [
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "9A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA1",
      "active": "high",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "9A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA6",
      "active": "high",
      "pins": [
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "9A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA7",
      "active": "high",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "9A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA8",
      "active": "high",
      "pins": [
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "9A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FIS00",
      "active": "low",
      "printed": "FIS00~",
      "pins": [
        {
          "at": "9A.5",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "7A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FIS01",
      "active": "low",
      "printed": "FIS01~",
      "pins": [
        {
          "at": "9A.7",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "7A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FIS06",
      "active": "low",
      "printed": "FIS06~",
      "pins": [
        {
          "at": "9A.11",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "7A.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FIS07",
      "active": "low",
      "printed": "FIS07~",
      "pins": [
        {
          "at": "9A.13",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "7A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FIS08",
      "active": "low",
      "printed": "FIS08~",
      "pins": [
        {
          "at": "9A.9",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "7A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENCOM",
      "active": "high",
      "pins": [
        {
          "at": "9A.15",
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
          "at": "16B.13",
          "confidence": "read"
        },
        {
          "at": "16B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA2",
      "active": "high",
      "pins": [
        {
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "9B.4",
          "confidence": "read"
        },
        {
          "at": "13B.1",
          "confidence": "read"
        },
        {
          "at": "13B.13",
          "confidence": "inferred"
        },
        {
          "at": "13B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA3",
      "active": "high",
      "pins": [
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "9B.2",
          "confidence": "read"
        },
        {
          "at": "13B.5",
          "confidence": "read"
        },
        {
          "at": "13B.6",
          "confidence": "read"
        },
        {
          "at": "13B.10",
          "confidence": "read"
        },
        {
          "at": "11C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA4",
      "active": "high",
      "pins": [
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "9B.10",
          "confidence": "read"
        },
        {
          "at": "7C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA5",
      "active": "high",
      "pins": [
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "9B.6",
          "confidence": "read"
        },
        {
          "at": "7C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FIS02",
      "active": "low",
      "printed": "FIS02~",
      "pins": [
        {
          "at": "9B.5",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "7B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FIS03",
      "active": "low",
      "printed": "FIS03~",
      "pins": [
        {
          "at": "9B.3",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "7B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FIS04",
      "active": "low",
      "printed": "FIS04~",
      "pins": [
        {
          "at": "9B.9",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FIS05",
      "active": "low",
      "printed": "FIS05~",
      "pins": [
        {
          "at": "9B.7",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "7B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FRWUC",
      "active": "high",
      "pins": [
        {
          "at": "7B.14",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FRWUC",
      "active": "low",
      "printed": "FRWUC~",
      "pins": [
        {
          "at": "7B.13",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FREWC",
      "active": "high",
      "pins": [
        {
          "at": "7B.12",
          "confidence": "read"
        },
        {
          "at": "4B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FREWC",
      "active": "low",
      "printed": "FREWC~",
      "pins": [
        {
          "at": "7B.11",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "7B.15",
          "confidence": "read"
        },
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "P.70",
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
        },
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "9B.15",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "11A.1",
          "confidence": "read"
        },
        {
          "at": "11A.12",
          "confidence": "read"
        },
        {
          "at": "11A.15",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "16C.10",
          "confidence": "inferred"
        },
        {
          "at": "16C.9",
          "confidence": "inferred"
        },
        {
          "at": "L-18C-1.2",
          "confidence": "read"
        },
        {
          "at": "L-18C-2.2",
          "confidence": "read"
        },
        {
          "at": "L-18C-3.2",
          "confidence": "read"
        },
        {
          "at": "L-18C-4.2",
          "confidence": "read"
        },
        {
          "at": "C-5A-1.2",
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
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "R-11B-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T3",
      "active": "low",
      "printed": "T3~",
      "pins": [
        {
          "at": "18A.1",
          "confidence": "read"
        },
        {
          "at": "16B.3",
          "confidence": "read"
        },
        {
          "at": "4C.4",
          "confidence": "read"
        },
        {
          "at": "9C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WCZ",
      "active": "high",
      "pins": [
        {
          "at": "18A.4",
          "confidence": "read"
        },
        {
          "at": "11B.2",
          "confidence": "read"
        },
        {
          "at": "4B.12",
          "confidence": "read"
        },
        {
          "at": "11C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_2",
      "active": "none",
      "pins": [
        {
          "at": "18A.2",
          "confidence": "read"
        },
        {
          "at": "18A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_7",
      "active": "none",
      "pins": [
        {
          "at": "18A.7",
          "confidence": "read"
        },
        {
          "at": "18A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LWD",
      "active": "high",
      "pins": [
        {
          "at": "18A.10",
          "confidence": "read"
        },
        {
          "at": "7A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CL",
      "active": "high",
      "pins": [
        {
          "at": "18A.9",
          "confidence": "read"
        },
        {
          "at": "16C.3",
          "confidence": "read"
        },
        {
          "at": "18C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW0",
      "active": "high",
      "pins": [
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "7A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW1",
      "active": "high",
      "pins": [
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "7A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW6",
      "active": "high",
      "pins": [
        {
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "7A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW7",
      "active": "high",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "7A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENCOM",
      "active": "low",
      "printed": "ENCOM~",
      "pins": [
        {
          "at": "7A.15",
          "confidence": "read"
        },
        {
          "at": "7A.1",
          "confidence": "read"
        },
        {
          "at": "7B.1",
          "confidence": "read"
        },
        {
          "at": "16B.6",
          "confidence": "read"
        },
        {
          "at": "2A.12",
          "confidence": "read"
        },
        {
          "at": "2A.13",
          "confidence": "read"
        },
        {
          "at": "18C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW5",
      "active": "high",
      "pins": [
        {
          "at": "P.31",
          "confidence": "read"
        },
        {
          "at": "7B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW4",
      "active": "high",
      "pins": [
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "7B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW3",
      "active": "high",
      "pins": [
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "7B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW2",
      "active": "high",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "7B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WSWCP",
      "active": "high",
      "pins": [
        {
          "at": "9B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FSWCP",
      "active": "low",
      "printed": "FSWCP~",
      "pins": [
        {
          "at": "9B.11",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FCCKP",
      "active": "high",
      "pins": [
        {
          "at": "9B.14",
          "confidence": "read"
        },
        {
          "at": "9C.6",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FCCKP",
      "active": "low",
      "printed": "FCCKP~",
      "pins": [
        {
          "at": "9B.13",
          "confidence": "read"
        },
        {
          "at": "P.89",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA12",
      "active": "high",
      "pins": [
        {
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "11A.4",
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
          "at": "11A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA14",
      "active": "high",
      "pins": [
        {
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "11A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCLP",
      "active": "high",
      "pins": [
        {
          "at": "11A.14",
          "confidence": "read"
        },
        {
          "at": "2C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FSLT0",
      "active": "low",
      "printed": "FSLT0~",
      "pins": [
        {
          "at": "11A.5",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FSLT1",
      "active": "low",
      "printed": "FSLT1~",
      "pins": [
        {
          "at": "11A.3",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FSLT2",
      "active": "low",
      "printed": "FSLT2~",
      "pins": [
        {
          "at": "11A.7",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FMCLP",
      "active": "low",
      "printed": "FMCLP~",
      "pins": [
        {
          "at": "11A.13",
          "confidence": "read"
        },
        {
          "at": "P.95",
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
          "at": "11A.11",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DCL",
      "active": "high",
      "pins": [
        {
          "at": "16C.12",
          "confidence": "inferred"
        },
        {
          "at": "16C.13",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "19C.10",
          "confidence": "read"
        },
        {
          "at": "18C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE",
      "active": "high",
      "pins": [
        {
          "at": "16C.11",
          "confidence": "read"
        },
        {
          "at": "16C.6",
          "confidence": "read"
        },
        {
          "at": "11C.1",
          "confidence": "read"
        },
        {
          "at": "13C.7",
          "confidence": "read"
        },
        {
          "at": "2A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ",
      "active": "high",
      "pins": [
        {
          "at": "16C.2",
          "confidence": "read"
        },
        {
          "at": "13C.10",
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
          "at": "16C.5",
          "confidence": "read"
        },
        {
          "at": "11C.2",
          "confidence": "read"
        },
        {
          "at": "16B.12",
          "confidence": "read"
        },
        {
          "at": "16B.8",
          "confidence": "read"
        },
        {
          "at": "19C.11",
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
          "at": "16C.8",
          "confidence": "read"
        },
        {
          "at": "P.13",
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
          "at": "5A.9",
          "confidence": "read"
        },
        {
          "at": "18C.5",
          "confidence": "read"
        },
        {
          "at": "13C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE_TA",
      "active": "high",
      "pins": [
        {
          "at": "5A.8",
          "confidence": "read"
        },
        {
          "at": "P.15",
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
          "at": "11B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SEL1",
      "active": "high",
      "pins": [
        {
          "at": "11C.3",
          "confidence": "read"
        },
        {
          "at": "P.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WCZ",
      "active": "low",
      "printed": "WCZ~",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "11B.1",
          "confidence": "read"
        },
        {
          "at": "19C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DMA",
      "active": "low",
      "printed": "DMA~",
      "pins": [
        {
          "at": "4B.11",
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
          "at": "P.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-11A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-2C-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-2C-2.2",
          "confidence": "inferred"
        },
        {
          "at": "R-2C-3.1",
          "confidence": "inferred"
        },
        {
          "at": "R-4C-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-4C-2.2",
          "confidence": "inferred"
        },
        {
          "at": "R-11B-1.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "R-11A-1.2",
          "confidence": "read"
        },
        {
          "at": "16B.10",
          "confidence": "read"
        },
        {
          "at": "16B.2",
          "confidence": "read"
        },
        {
          "at": "16B.4",
          "confidence": "read"
        },
        {
          "at": "2C.3",
          "confidence": "read"
        },
        {
          "at": "2C.10",
          "confidence": "read"
        },
        {
          "at": "2C.11",
          "confidence": "read"
        },
        {
          "at": "4C.11",
          "confidence": "read"
        },
        {
          "at": "4C.3",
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
          "at": "16B.11",
          "confidence": "read"
        },
        {
          "at": "18C.11",
          "confidence": "read"
        },
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "18C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FB",
      "active": "high",
      "pins": [
        {
          "at": "16B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ST",
      "active": "high",
      "pins": [
        {
          "at": "16B.1",
          "confidence": "read"
        },
        {
          "at": "5A.4",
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
          "at": "P.5",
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
          "at": "19C.8",
          "confidence": "read"
        },
        {
          "at": "5A.5",
          "confidence": "read"
        },
        {
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IRQ",
      "active": "high",
      "pins": [
        {
          "at": "5A.6",
          "confidence": "read"
        },
        {
          "at": "P.26",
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
          "at": "18C.9",
          "confidence": "read"
        },
        {
          "at": "11B.9",
          "confidence": "read"
        },
        {
          "at": "11B.11",
          "confidence": "read"
        },
        {
          "at": "13C.11",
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
          "at": "L-18C-1.1",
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
          "at": "L-18C-2.1",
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
          "at": "L-18C-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_10",
      "active": "none",
      "pins": [
        {
          "at": "18C.10",
          "confidence": "read"
        },
        {
          "at": "L-18C-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE_CORE",
      "active": "high",
      "pins": [
        {
          "at": "11B.8",
          "confidence": "read"
        },
        {
          "at": "P.55",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ_TA",
      "active": "high",
      "pins": [
        {
          "at": "11B.10",
          "confidence": "read"
        },
        {
          "at": "P.17",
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
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "18C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "START",
      "active": "high",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "R-5A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5A_1",
      "active": "none",
      "pins": [
        {
          "at": "R-5A-1.2",
          "confidence": "read"
        },
        {
          "at": "C-5A-1.1",
          "confidence": "read"
        },
        {
          "at": "5A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5A_2",
      "active": "none",
      "pins": [
        {
          "at": "5A.2",
          "confidence": "read"
        },
        {
          "at": "7C.3",
          "confidence": "read"
        },
        {
          "at": "5A.3",
          "confidence": "read"
        },
        {
          "at": "2C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_2",
      "active": "none",
      "pins": [
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "7C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ST0",
      "active": "high",
      "pins": [
        {
          "at": "7C.1",
          "confidence": "read"
        },
        {
          "at": "13C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCLP",
      "active": "low",
      "printed": "MCLP~",
      "pins": [
        {
          "at": "2C.2",
          "confidence": "read"
        },
        {
          "at": "2C.12",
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
          "at": "2C.4",
          "confidence": "read"
        },
        {
          "at": "4C.10",
          "confidence": "read"
        },
        {
          "at": "13C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_15",
      "active": "none",
      "pins": [
        {
          "at": "2C.15",
          "confidence": "read"
        },
        {
          "at": "R-2C-1.1",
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
          "at": "C-2C-1.1",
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
          "at": "C-2C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-2C-2.1",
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
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "2C.9",
          "confidence": "read"
        },
        {
          "at": "R-2C-3.2",
          "confidence": "read"
        },
        {
          "at": "9C.2",
          "confidence": "inferred"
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
      "name": "T2",
      "active": "low",
      "printed": "T2~",
      "pins": [
        {
          "at": "4C.12",
          "confidence": "read"
        },
        {
          "at": "4C.2",
          "confidence": "read"
        },
        {
          "at": "9C.3",
          "confidence": "read"
        },
        {
          "at": "4B.8",
          "confidence": "read"
        },
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "4B.3",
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
          "at": "C-4C-2.1",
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
          "at": "C-4C-2.2",
          "confidence": "read"
        },
        {
          "at": "R-4C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FWENS",
      "active": "low",
      "printed": "FWENS~",
      "pins": [
        {
          "at": "P.57",
          "confidence": "read"
        },
        {
          "at": "13B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FONLS",
      "active": "low",
      "printed": "FONLS~",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "13B.2",
          "confidence": "read"
        },
        {
          "at": "13B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FBUTS",
      "active": "high",
      "pins": [
        {
          "at": "13B.11",
          "confidence": "read"
        },
        {
          "at": "13B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_8",
      "active": "none",
      "pins": [
        {
          "at": "13B.8",
          "confidence": "read"
        },
        {
          "at": "13C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_13",
      "active": "none",
      "pins": [
        {
          "at": "7C.13",
          "confidence": "read"
        },
        {
          "at": "13C.4",
          "confidence": "read"
        },
        {
          "at": "11C.12",
          "confidence": "read"
        },
        {
          "at": "11C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_11",
      "active": "none",
      "pins": [
        {
          "at": "11C.11",
          "confidence": "read"
        },
        {
          "at": "13C.5",
          "confidence": "read"
        },
        {
          "at": "11B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11B_6",
      "active": "none",
      "pins": [
        {
          "at": "11B.6",
          "confidence": "read"
        },
        {
          "at": "11C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_8",
      "active": "none",
      "pins": [
        {
          "at": "11C.8",
          "confidence": "read"
        },
        {
          "at": "13C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DMA1",
      "active": "low",
      "printed": "DMA1~",
      "pins": [
        {
          "at": "13C.3",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "LEG",
      "active": "low",
      "printed": "LEG~",
      "pins": [
        {
          "at": "13C.14",
          "confidence": "read"
        },
        {
          "at": "9C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LEG",
      "active": "high",
      "pins": [
        {
          "at": "13C.15",
          "confidence": "read"
        },
        {
          "at": "9C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TEST",
      "active": "high",
      "pins": [
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "9C.4",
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
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "4B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FSWCP",
      "active": "high",
      "pins": [
        {
          "at": "4B.10",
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
          "at": "4B.5",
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
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "4B.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "FBUTS",
      "active": "low",
      "printed": "FBUTS~",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "R-11B-1.2",
          "confidence": "read"
        },
        {
          "at": "R-11B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SIMWCL",
      "active": "low",
      "printed": "SIMWCL~",
      "pins": [
        {
          "at": "2A.8",
          "confidence": "read"
        },
        {
          "at": "P.4",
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
          "at": "5A.13",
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
          "at": "5A.12",
          "confidence": "read"
        },
        {
          "at": "P.25",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1048",
    "title": "MAGTAPE CONTROL A",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "1048-magtape-control-a-files/sources/2A48-p62.png",
      "title": "2A48 MAGTAPE CONTROL A (book page 62)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 62,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "MAGTAPE CONTROL A",
      "source": 1,
      "sheetNumber": "2A48"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2127,
      "y": 913,
      "width": 94,
      "height": 188,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0.821
    },
    {
      "source": 1,
      "x": 2128,
      "y": 1213,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1801,
      "y": 1628,
      "width": 95,
      "height": 364,
      "kind": "chip",
      "ref": "13C",
      "by": "tool",
      "score": 0.851
    },
    {
      "source": 1,
      "x": 1121,
      "y": 327,
      "width": 95,
      "height": 363,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0.598
    },
    {
      "source": 1,
      "x": 2959,
      "y": 192,
      "width": 64,
      "height": 334,
      "kind": "gate",
      "ref": "16C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.835
    },
    {
      "source": 1,
      "x": 1413,
      "y": 1689,
      "width": 65,
      "height": 330,
      "kind": "gate",
      "ref": "13B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.836
    },
    {
      "source": 1,
      "x": 2398,
      "y": 2204,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "ref": "11C",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.402
    },
    {
      "source": 1,
      "x": 1653,
      "y": 1719,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "11C",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.387
    },
    {
      "source": 1,
      "x": 1654,
      "y": 1836,
      "width": 63,
      "height": 68,
      "kind": "gate",
      "ref": "11C",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.332
    },
    {
      "source": 1,
      "x": 3081,
      "y": 667,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "ref": "11C",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.514
    },
    {
      "source": 1,
      "x": 2575,
      "y": 1119,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "2A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.853
    },
    {
      "source": 1,
      "x": 1089,
      "y": 2173,
      "width": 34,
      "height": 71,
      "kind": "gate",
      "ref": "2A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.866
    },
    {
      "source": 1,
      "x": 2636,
      "y": 1296,
      "width": 33,
      "height": 91,
      "kind": "gate",
      "ref": "19C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.739
    },
    {
      "source": 1,
      "x": 2429,
      "y": 2036,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "4B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.55
    },
    {
      "source": 1,
      "x": 2427,
      "y": 1897,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "4B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.831
    },
    {
      "source": 1,
      "x": 2428,
      "y": 1743,
      "width": 33,
      "height": 70,
      "kind": "gate",
      "ref": "4B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.766
    },
    {
      "source": 1,
      "x": 3113,
      "y": 877,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "4B",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.743
    },
    {
      "source": 1,
      "x": 492,
      "y": 2180,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "ref": "11B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.308
    },
    {
      "source": 1,
      "x": 277,
      "y": 1126,
      "width": 36,
      "height": 72,
      "kind": "gate",
      "ref": "11B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.745
    },
    {
      "source": 1,
      "x": 905,
      "y": 1126,
      "width": 34,
      "height": 69,
      "kind": "gate",
      "ref": "11B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.529
    },
    {
      "source": 1,
      "x": 1565,
      "y": 1848,
      "width": 33,
      "height": 72,
      "kind": "gate",
      "ref": "11B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.546
    },
    {
      "source": 1,
      "x": 2542,
      "y": 671,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "11B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.575
    },
    {
      "source": 1,
      "x": 2873,
      "y": 889,
      "width": 36,
      "height": 71,
      "kind": "gate",
      "ref": "11B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.697
    },
    {
      "source": 1,
      "x": 2425,
      "y": 1572,
      "width": 36,
      "height": 93,
      "kind": "gate",
      "ref": "9C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.639
    },
    {
      "source": 1,
      "x": 1626,
      "y": 2125,
      "width": 31,
      "height": 114,
      "kind": "gate",
      "ref": "9C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.535
    },
    {
      "source": 1,
      "x": 547,
      "y": 1291,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "7C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.77
    },
    {
      "source": 1,
      "x": 1563,
      "y": 1600,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "7C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.753
    },
    {
      "source": 1,
      "x": 1713,
      "y": 2162,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "ref": "5A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.543
    },
    {
      "source": 1,
      "x": 456,
      "y": 1449,
      "width": 34,
      "height": 70,
      "kind": "gate",
      "ref": "5A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.558
    },
    {
      "source": 1,
      "x": 1737,
      "y": 554,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "ref": "5A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.556
    },
    {
      "source": 1,
      "x": 2725,
      "y": 1311,
      "width": 36,
      "height": 67,
      "kind": "gate",
      "ref": "5A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.554
    },
    {
      "source": 1,
      "x": 546,
      "y": 1517,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "5A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.521
    },
    {
      "source": 1,
      "x": 2908,
      "y": 1713,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "18C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.559
    },
    {
      "source": 1,
      "x": 1712,
      "y": 1329,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "18C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.591
    },
    {
      "source": 1,
      "x": 1711,
      "y": 1153,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "ref": "18C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.671
    },
    {
      "source": 1,
      "x": 2906,
      "y": 1533,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "18C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.675
    },
    {
      "source": 1,
      "x": 2906,
      "y": 1445,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "18C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.647
    },
    {
      "source": 1,
      "x": 2906,
      "y": 1622,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "18C",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.688
    },
    {
      "source": 1,
      "x": 454,
      "y": 207,
      "width": 65,
      "height": 362,
      "kind": "chip",
      "ref": "9A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1470,
      "y": 201,
      "width": 65,
      "height": 365,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2125,
      "y": 196,
      "width": 64,
      "height": 368,
      "kind": "chip",
      "ref": "11A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 455,
      "y": 684,
      "width": 64,
      "height": 241,
      "kind": "chip",
      "ref": "9B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1472,
      "y": 918,
      "width": 63,
      "height": 124,
      "kind": "chip",
      "ref": "9B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 455,
      "y": 921,
      "width": 64,
      "height": 125,
      "kind": "chip",
      "ref": "7B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1470,
      "y": 679,
      "width": 65,
      "height": 243,
      "kind": "chip",
      "ref": "7B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 757,
      "y": 1333,
      "width": 95,
      "height": 188,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1204,
      "y": 1331,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 458,
      "y": 1785,
      "width": 95,
      "height": 184,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 759,
      "y": 1783,
      "width": 93,
      "height": 183,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 62,
        "sheetNumber": "2A48",
        "revision": "1048/IV",
        "title": "MAGTAPE CONTROL A",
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
        "text": "DMA (proven from drawing notes): 1014 DMA REGISTERS is the DMA card the older controllers use: 1048/IV (MAGTAPE CONTROL A, book p62) and 1123.C (PERTEC MT CONTROL A, book p147) both show \"DMA0 -> M2 (To 1014)\", \"WRITE CORE / WRITE 1022\" and IRQ on pin 26.",
        "source": "NORD-10 drawings book or ND-06.012.01, as the text says",
        "confidence": "unknown"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 2127,
      "y": 913,
      "width": 94,
      "height": 188,
      "kind": "chip",
      "code": "16B",
      "type": "7474",
      "score": 0.821,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, 7474 written in the box",
      "found": {
        "x": 2125,
        "y": 826,
        "width": 90,
        "height": 679
      }
    },
    {
      "source": 1,
      "x": 1801,
      "y": 1628,
      "width": 95,
      "height": 364,
      "kind": "chip",
      "code": "13C",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.851,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74175 written in the box; the parts list has only 1 pk 74175 but 18A and 13C both carry it",
      "found": {
        "x": 1799,
        "y": 1570,
        "width": 96,
        "height": 488
      }
    },
    {
      "source": 1,
      "x": 1121,
      "y": 327,
      "width": 95,
      "height": 363,
      "kind": "chip",
      "code": "18A",
      "type": "74175",
      "score": 0.598,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74175 written in the box; the parts list has only 1 pk 74175 but 18A and 13C both carry it",
      "found": {
        "x": 1116,
        "y": 301,
        "width": 108,
        "height": 418
      }
    },
    {
      "source": 1,
      "x": 887,
      "y": 1335,
      "width": 141,
      "height": 189,
      "kind": "chip",
      "score": 0.596,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no symbol here: covers signal names and text between the one-shots"
    },
    {
      "source": 1,
      "x": 592,
      "y": 1786,
      "width": 131,
      "height": 177,
      "kind": "chip",
      "score": 0.855,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no symbol here: covers signal names and text between the one-shots"
    },
    {
      "source": 1,
      "x": 2131,
      "y": 1197,
      "width": 93,
      "height": 202,
      "kind": "gate",
      "gate": "other",
      "code": "16B",
      "type": "7474",
      "readBy": "carried from chip box 1 at 16B, settled by a person",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 16B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 2128,
      "y": 910,
      "width": 90,
      "height": 185,
      "kind": "gate",
      "gate": "other",
      "code": "16B",
      "type": "7474",
      "readBy": "carried from chip box 1 at 16B, settled by a person",
      "score": 0.473,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 16B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 2959,
      "y": 192,
      "width": 64,
      "height": 334,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "16C",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.835,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT, 74S64 written under the symbol",
      "found": {
        "x": 2958,
        "y": 270,
        "width": 65,
        "height": 183
      }
    },
    {
      "source": 1,
      "x": 1413,
      "y": 1689,
      "width": 65,
      "height": 330,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "13B",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.836,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT, 74S64 written under the symbol",
      "found": {
        "x": 1416,
        "y": 1763,
        "width": 61,
        "height": 189
      }
    },
    {
      "source": 1,
      "x": 466,
      "y": 431,
      "width": 61,
      "height": 78,
      "kind": "gate",
      "gate": "buffer",
      "code": "9A",
      "score": 0.63,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 9A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 2120,
      "y": 314,
      "width": 74,
      "height": 63,
      "kind": "gate",
      "gate": "buffer",
      "code": "1A",
      "score": 0.72,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 11A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 469,
      "y": 729,
      "width": 55,
      "height": 82,
      "kind": "gate",
      "gate": "buffer",
      "code": "9B",
      "score": 0.546,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 9B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 1469,
      "y": 440,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "gate": "buffer",
      "code": "7A",
      "score": 0.617,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 7A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 2398,
      "y": 2204,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "gate": "and",
      "code": "11C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 2398,
        "y": 2201,
        "width": 63,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2129,
      "y": 196,
      "width": 59,
      "height": 69,
      "kind": "gate",
      "gate": "buffer",
      "code": "1A",
      "score": 0.641,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 11A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 457,
      "y": 984,
      "width": 66,
      "height": 61,
      "kind": "gate",
      "gate": "buffer",
      "code": "7B",
      "score": 0.711,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 7B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 1653,
      "y": 1719,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "11C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.387,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 1657,
        "y": 1715,
        "width": 58,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 1654,
      "y": 1836,
      "width": 63,
      "height": 68,
      "kind": "gate",
      "gate": "and",
      "code": "11C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.332,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 1657,
        "y": 1835,
        "width": 57,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 1472,
      "y": 860,
      "width": 66,
      "height": 59,
      "kind": "gate",
      "gate": "buffer",
      "code": "9B",
      "score": 0.816,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 7B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 1488,
      "y": 732,
      "width": 50,
      "height": 75,
      "kind": "gate",
      "gate": "buffer",
      "code": "7B",
      "score": 0.465,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 7B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 1468,
      "y": 386,
      "width": 68,
      "height": 55,
      "kind": "gate",
      "gate": "buffer",
      "code": "7A",
      "score": 0.787,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 7A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 1471,
      "y": 980,
      "width": 63,
      "height": 59,
      "kind": "gate",
      "gate": "buffer",
      "code": "9B",
      "score": 0.691,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 9B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 458,
      "y": 213,
      "width": 56,
      "height": 66,
      "kind": "gate",
      "gate": "buffer",
      "code": "9A",
      "score": 0.507,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 9A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 1472,
      "y": 327,
      "width": 66,
      "height": 54,
      "kind": "gate",
      "gate": "buffer",
      "code": "7A",
      "score": 0.91,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 7A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 1476,
      "y": 919,
      "width": 59,
      "height": 60,
      "kind": "gate",
      "gate": "buffer",
      "code": "9B",
      "score": 0.684,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 9B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 461,
      "y": 919,
      "width": 57,
      "height": 61,
      "kind": "gate",
      "gate": "buffer",
      "code": "7B",
      "score": 0.598,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 7B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 2123,
      "y": 377,
      "width": 62,
      "height": 56,
      "kind": "gate",
      "gate": "buffer",
      "code": "1A",
      "score": 0.679,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 11A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 2125,
      "y": 263,
      "width": 63,
      "height": 54,
      "kind": "gate",
      "gate": "buffer",
      "code": "1A",
      "score": 0.553,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 11A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 457,
      "y": 867,
      "width": 63,
      "height": 54,
      "kind": "gate",
      "gate": "buffer",
      "code": "7B",
      "score": 0.872,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 9B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 458,
      "y": 387,
      "width": 62,
      "height": 54,
      "kind": "gate",
      "gate": "buffer",
      "code": "9A",
      "score": 0.851,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 9A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 458,
      "y": 807,
      "width": 62,
      "height": 54,
      "kind": "gate",
      "gate": "buffer",
      "code": "9B",
      "score": 0.895,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 9B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 1472,
      "y": 262,
      "width": 59,
      "height": 56,
      "kind": "gate",
      "gate": "buffer",
      "code": "7A",
      "score": 0.65,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 7A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 3081,
      "y": 667,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "gate": "and",
      "code": "11C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.514,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list",
      "found": {
        "x": 3072,
        "y": 671,
        "width": 59,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 458,
      "y": 327,
      "width": 61,
      "height": 53,
      "kind": "gate",
      "gate": "buffer",
      "code": "9A",
      "score": 0.903,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 9A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 1474,
      "y": 804,
      "width": 62,
      "height": 51,
      "kind": "gate",
      "gate": "buffer",
      "code": "7B",
      "score": 0.907,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 7B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 2575,
      "y": 1119,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.853,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2573,
        "y": 1114,
        "width": 42,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 2697,
      "y": 1306,
      "width": 43,
      "height": 71,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "score": 0.337,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number and wire beside gate 5A, not the gate; the gate has its own box"
    },
    {
      "source": 1,
      "x": 2636,
      "y": 1296,
      "width": 33,
      "height": 91,
      "kind": "gate",
      "gate": "nand",
      "code": "19C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.739,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; type from the parts list",
      "found": {
        "x": 2638,
        "y": 1303,
        "width": 34,
        "height": 85
      }
    },
    {
      "source": 1,
      "x": 2429,
      "y": 2036,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "4B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.55,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 2426,
        "y": 2037,
        "width": 41,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 1477,
      "y": 203,
      "width": 51,
      "height": 53,
      "kind": "gate",
      "gate": "buffer",
      "code": "7A",
      "score": 0.703,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 7A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 460,
      "y": 268,
      "width": 52,
      "height": 51,
      "kind": "gate",
      "gate": "buffer",
      "code": "9A",
      "score": 0.6,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 9A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 1479,
      "y": 684,
      "width": 51,
      "height": 52,
      "kind": "gate",
      "gate": "buffer",
      "code": "7B",
      "score": 0.638,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 7B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 492,
      "y": 2180,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 487,
        "y": 2177,
        "width": 39,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 2427,
      "y": 1897,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "4B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.831,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 2428,
        "y": 1895,
        "width": 36,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1089,
      "y": 2173,
      "width": 34,
      "height": 71,
      "kind": "gate",
      "gate": "nand",
      "code": "2A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.866,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1088,
        "y": 2174,
        "width": 34,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 2127,
      "y": 507,
      "width": 54,
      "height": 45,
      "kind": "gate",
      "gate": "buffer",
      "code": "1A",
      "score": 0.527,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 11A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 2425,
      "y": 1572,
      "width": 36,
      "height": 93,
      "kind": "gate",
      "gate": "nor",
      "code": "9C",
      "type": "7427",
      "readBy": "a person, 2026-12-24",
      "score": 0.639,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NOR gate; type from the parts list",
      "found": {
        "x": 2428,
        "y": 1576,
        "width": 29,
        "height": 82
      }
    },
    {
      "source": 1,
      "x": 547,
      "y": 1291,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "7C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.77,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 548,
        "y": 1291,
        "width": 35,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1713,
      "y": 2162,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.543,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 1714,
        "y": 2163,
        "width": 35,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2908,
      "y": 1713,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.559,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 2911,
        "y": 1713,
        "width": 33,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1626,
      "y": 2125,
      "width": 31,
      "height": 114,
      "kind": "gate",
      "gate": "nor",
      "code": "9C",
      "type": "7427",
      "readBy": "a person, 2026-12-24",
      "score": 0.535,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NOR gate; type from the parts list",
      "found": {
        "x": 1627,
        "y": 2159,
        "width": 31,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 468,
      "y": 694,
      "width": 45,
      "height": 48,
      "kind": "gate",
      "gate": "buffer",
      "code": "9B",
      "score": 0.515,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 9B found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 1563,
      "y": 1600,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "7C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.753,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1565,
        "y": 1603,
        "width": 34,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 456,
      "y": 1449,
      "width": 34,
      "height": 70,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.558,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 459,
        "y": 1460,
        "width": 39,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 277,
      "y": 1126,
      "width": 36,
      "height": 72,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.745,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 279,
        "y": 1135,
        "width": 38,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2428,
      "y": 1743,
      "width": 33,
      "height": 70,
      "kind": "gate",
      "gate": "nor",
      "code": "4B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.766,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 2430,
        "y": 1747,
        "width": 32,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1737,
      "y": 554,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.556,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 1738,
        "y": 560,
        "width": 39,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 3113,
      "y": 877,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "4B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.743,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 3113,
        "y": 880,
        "width": 33,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1712,
      "y": 1329,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.591,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 1715,
        "y": 1331,
        "width": 32,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 905,
      "y": 1126,
      "width": 34,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.529,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 907,
        "y": 1133,
        "width": 38,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2725,
      "y": 1311,
      "width": 36,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 2727,
        "y": 1316,
        "width": 37,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1565,
      "y": 1848,
      "width": 33,
      "height": 72,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.546,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 1565,
        "y": 1855,
        "width": 36,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 546,
      "y": 1517,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "5A",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.521,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 548,
        "y": 1521,
        "width": 36,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1711,
      "y": 1153,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.671,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 1714,
        "y": 1159,
        "width": 33,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2542,
      "y": 671,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.575,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 2545,
        "y": 676,
        "width": 34,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2906,
      "y": 1533,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.675,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 2908,
        "y": 1541,
        "width": 35,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 2873,
      "y": 889,
      "width": 36,
      "height": 71,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.697,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 2875,
        "y": 903,
        "width": 37,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 2906,
      "y": 1445,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.647,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 2910,
        "y": 1452,
        "width": 32,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2906,
      "y": 1622,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "18C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.688,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 2910,
        "y": 1629,
        "width": 33,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 454,
      "y": 207,
      "width": 65,
      "height": 362,
      "kind": "chip",
      "code": "9A",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "no type in the box; the parts list has 5 pk 8098 and no other bus driver"
    },
    {
      "source": 1,
      "x": 1470,
      "y": 201,
      "width": 65,
      "height": 365,
      "kind": "chip",
      "code": "7A",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "no type in the box; the parts list has 5 pk 8098 and no other bus driver"
    },
    {
      "source": 1,
      "x": 2125,
      "y": 196,
      "width": 64,
      "height": 368,
      "kind": "chip",
      "code": "11A",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "no type in the box; the parts list has 5 pk 8098 and no other bus driver"
    },
    {
      "source": 1,
      "x": 455,
      "y": 684,
      "width": 64,
      "height": 241,
      "kind": "chip",
      "code": "9B",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "the upper four drivers of this drawn box, marked 9B at the top; the lower two are marked 7B; no type in the box; the parts list has 5 pk 8098 and no other bus driver"
    },
    {
      "source": 1,
      "x": 455,
      "y": 921,
      "width": 64,
      "height": 125,
      "kind": "chip",
      "code": "7B",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "the lower two drivers of this drawn box, marked 7B at the bottom; the upper four are marked 9B; no type in the box; the parts list has 5 pk 8098 and no other bus driver"
    },
    {
      "source": 1,
      "x": 1470,
      "y": 679,
      "width": 65,
      "height": 243,
      "kind": "chip",
      "code": "7B",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "the upper four drivers of this drawn box, marked 7B at the top; the lower two are marked 9B; no type in the box; the parts list has 5 pk 8098 and no other bus driver"
    },
    {
      "source": 1,
      "x": 1472,
      "y": 918,
      "width": 63,
      "height": 124,
      "kind": "chip",
      "code": "9B",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "the lower two drivers of this drawn box, marked 9B at the bottom; the upper four are marked 7B; no type in the box; the parts list has 5 pk 8098 and no other bus driver"
    },
    {
      "source": 1,
      "x": 2128,
      "y": 1213,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "code": "16B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, 7474 written in the box"
    },
    {
      "source": 1,
      "x": 757,
      "y": 1333,
      "width": 95,
      "height": 188,
      "kind": "chip",
      "code": "2C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, no type in the box; type from the parts list"
    },
    {
      "source": 1,
      "x": 1204,
      "y": 1331,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "code": "2C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, no type in the box; type from the parts list"
    },
    {
      "source": 1,
      "x": 458,
      "y": 1785,
      "width": 95,
      "height": 184,
      "kind": "chip",
      "code": "4C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, no type in the box; type from the parts list"
    },
    {
      "source": 1,
      "x": 759,
      "y": 1783,
      "width": 93,
      "height": 183,
      "kind": "chip",
      "code": "4C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, no type in the box; type from the parts list"
    }
  ]
}
