{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 12,
    "modified": "2027-01-02T01:17:01Z"
  },
  "sheet": {
    "id": "2A49",
    "title": "MAGTAPE CONTROL B",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 63
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Types: 74S158 (2A, 4A), 74191, 74175, 74161, 8098, 8097, 7474, 123 (each half of 18B, 2C, 4C, 6C) and 74S64 are printed in or under the symbol. The gates carry only their position. Their types come from the printed parts list: it has one inverter type (3 x 7414: 6A, 8B, 16C), one two-input NAND type (5 x 74132: 2B, 10C, 12B, 14C, 16B), 1 x 7413 (8A, two four-input NAND gates, pins 1,2,4,5>6 and 9,10,12,13>8), 1 x 7402 (8C, the X boxes, pins 2,3>1 5,6>4 8,9>10 11,12>13) and 1 x 7432 (10B, X box plus half box). Every drawn pin number fits the catalogue pinout of the type.\nsheet 1: Parts list on the page: 1 stk. 560 ohm, 2 1k, 1 10k, 7 33k, 2 1000pF, 1 2200pF, 1 4700pF; 1 pk. 7432, 1 7402, 1 7413, 3 7414, 1 7474, 1 74S64, 4 74123, 5 74132, 2 74S158, 1 74161, 1 74175, 1 74191, 1 8097, 1 8098, 2 220 ohm/330 ohm; 26 pk. The 26 chips and packs drawn match it. Difference, not settled here: FIVE 1k resistors are drawn (oscillator, RSECT~, H, RBUSY~, MSP), the list has two.\nsheet 1: 14A and 16A: the parts list line \"2 - 220 ohm/330 ohm\" and the texts 14A8, 16A6 ... beside the lines from the edge connector. At 14A8 the pack's inside is drawn out once: 220 ohm from the line up to a supply bar and 330 ohm from the line down to ground. At every other such line the same place carries a U mark above and an upside-down U mark below the dot, with the pack and pin beside it. Each pack pin is written on its line; the supply and ground pins of the packs are not drawn and not written. Drawn pins: 14A 1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 12, 13; 16A 4, 5, 6, 8, 9, 10, 11, 12.\nsheet 1: The edge connector: the names printed at circles 10-55 are the card's own (SR0-SR7 on 10-17, CL~ 18, WRITETA 19, MDB0-MDB8 on 43-46 and 51-55 ...), not the I/O bus names of nord10-io-card-backplane, so no connector line is written.\nsheet 1: Level digits: most are a filled dot, a few are a small open ring (FRDP3, FRDS, FCLRG, READCL at 16B pin 11, S3SIWCL at 10C pin 4, SIMWCL at circle 5). Both are read as the digit 0.\nsheet 1: Circles 78, 80, 82, 84, 86, 88, 90, 92 stand on one rail that ends in a ground symbol; the name FRDPn stands between the even and the odd circle and the signal wire leaves the odd circle (79 ... 93).\nsheet 1: 4B: the drawing puts SD0 on pin 2, SD1 on pin 3, SD2 on pin 6, SD3 on pin 7 (written as drawn). Pin 4 carries the text GND, pin 5 the text H.\nsheet 1: 14B: only pins 1, 4, 5, 2, 6, 9 are drawn; the box prints 1 at pin 2 and 0 at pin 6. The names x and y are written in small letters on the page.\nsheet 1: Oscillator: 1k between 16B pin 10 and 16B pin 8; 1000pF from 16B pin 10 to ground. The ENSIM line to 16B pin 9 CROSSES the wire from the resistor down to the capacitor with no dot (the joint at pin 10 just above has a clear dot): not joined.\nsheet 1: 10A: FWENS~ on pin 2 drives MDB1 (circle 44) and FONLS~ on pin 4 drives MDB0 (circle 43), as drawn. Pins 13, 14 of 10A and 11-14 of 12A are not drawn.\nsheet 1: 12C: four short stubs with no number and no wire are drawn on the left side of the box. The chip's four pins that are nowhere else on the drawing are 3, 4, 5, 6, but no number is printed at the stubs, so the four pins are OPEN.\nsheet 1: The name VFRES~ stands between circle 61 (the signal, with 14A4) and circle 60 (to ground); FWDS~ stands the same way between 77 and 76.\nsheet 1: A dark blot stands just above the output wire of 12B pin 3 (SB12~); nothing readable in it.\nsheet 1: 18B: the upper half (pins 9, 10, 11, 12, 6, 7) carries the text 4 us, with 1000pF between pins 6 and 7 and 10k from pin 7 to a supply bar; the lower half (pins 1, 2, 3, 13, 15) carries 200 ns, with 33k from pin 15 to a supply bar and no capacitor drawn. Pin 14 is not drawn.\nsheet 1: 18A: only the half with pins 1, 2, 3, 4, 6 is drawn.\nsheet 1: R-8B-1 and R-8B-2 stand alone on the page, between the 14B oscillator and 18B, each from a bar with the text +5V; they are named after the nearest symbol (the 8B inverter of TEST). R-8B-1 ends in a label diamond with the name H: it is the pull-up of every H input on the page. R-8B-2 ends at circle 6, RBUSY~, and nothing else is on that wire.\nsheet 1: 2C and 4C: four boxes marked 2C A, 2C B, 4C C, 4C D. 2C A (pins 1, 2, 3, 4, 14, 15) 40 us with 4700pF and 33k; 2C B (pins 9, 10, 11, 5, 7) 200 ns with 33k; 4C C (pins 1, 2, 3, 4, 14, 15) 20 us with 2200pF and 33k; 4C D (pins 9, 10, 11, 12, 7) 200 ns with 33k. The 200 ns halves have no capacitor drawn and pin 6 is not drawn. The box prints 0 at pins 4 and 12 and 1 at pin 5.\nsheet 1: The name at circle 5 looks like SINWCL, with N; at 4C pin 2 and at 12B pin 9 it is SIMWCL. The wire from circle 5 goes only to 2C pin 2 and a label diamond. They are written as one signal, SIMWCL~.\nsheet 1: 6B (74S64): the inputs are a stack of numbered places, each number above its own wire. Pin 1 carries the text GND; a wire runs from that line down the left of the places 11, 12 and 13, with a dot at 11 and at 12 and a corner into 13: pins 1, 11, 12, 13 are all on ground. Pin 9 is the wire from circle 21; pin 10 is the wire from 10C pin 8 (RCL); pin 4 SIMCL; pin 5 ENSIM with a dot and a corner into pin 6; pin 2 the wire from 10C pin 6; pin 3 the wire from circle 19.\nsheet 1: The name READTA stands above circle 21 beside the place of 6B pin 13; it is read as the name of circle 21 (the circle has a label diamond and no other name, and pin 13 is on the ground wire). WRITETA stands under circle 19.\nsheet 1: 6C: first half (pins 1, 2, 3, 4, 15) and second half (pins 9, 10, 11, 5, 7), both 200 ns with 33k to a supply bar and no capacitor drawn.\nsheet 1: Circle 29 carries SB10~ and under it the text (Underflow).\nsheet 1: The wire from circle 95 to 10B pin 5 runs along the bottom of circle 42 and touches its outline; it is not the wire of circle 42 (that one leaves the circle at its middle to 10B pin 4 and the 560 ohm resistor to ground).\nsheet 1: Supply bars: R-10A-1, R-18B-1, R-18B-2, R-2C-1, R-2C-2, R-4C-1, R-4C-2, R-6C-1, R-6C-2 and the 220 ohm drawn at 14A8 end in a bare bar with no text. The same bar carries the text +5V at R-8B-1 and R-8B-2, so they are placed on +5V as inferred.\nsheet 1: Ground: 4B pin 4 and 6B pin 1 carry the text GND; every other ground is a ground symbol. All are written as GND.\nsheet 1: No supply pins of the chips are drawn on this page; none are written. Not drawn at all: the gates 8B 9>8, 16C 9>8, 12B 12,13>11, 10B 12,13>11, the second half of 18A, two flip-flops of 14B.\nOPEN, pins not settled from the drawing (left out of every net): 12C.3 12C.4 12C.5 12C.6"
  },
  "parts": [
    {
      "ref": "4B",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "7474",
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
      "ref": "6B",
      "type": "74S64",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "74132",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "74132",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "7432",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "74132",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "7413",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "74132",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "74132",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "7414",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "7414",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "7414",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "7402",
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
      "ref": "6C",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "74S158",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "74S158",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "220OHM/330OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "220OHM/330OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-16B-1",
      "type": "C",
      "confidence": "read",
      "value": "1000PF",
      "page": "1"
    },
    {
      "ref": "C-18B-1",
      "type": "C",
      "confidence": "read",
      "value": "1000PF",
      "page": "1"
    },
    {
      "ref": "C-2C-1",
      "type": "C",
      "confidence": "read",
      "value": "4700PF",
      "page": "1"
    },
    {
      "ref": "C-4C-1",
      "type": "C",
      "confidence": "read",
      "value": "2200PF",
      "page": "1"
    },
    {
      "ref": "R-10A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-10B-1",
      "type": "R",
      "confidence": "read",
      "value": "560OHM",
      "page": "1"
    },
    {
      "ref": "R-16B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-18B-1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-18B-2",
      "type": "R",
      "confidence": "read",
      "value": "33KOHM",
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
      "ref": "R-2C-1",
      "type": "R",
      "confidence": "read",
      "value": "33KOHM",
      "page": "1"
    },
    {
      "ref": "R-2C-2",
      "type": "R",
      "confidence": "read",
      "value": "33KOHM",
      "page": "1"
    },
    {
      "ref": "R-4C-1",
      "type": "R",
      "confidence": "read",
      "value": "33KOHM",
      "page": "1"
    },
    {
      "ref": "R-4C-2",
      "type": "R",
      "confidence": "read",
      "value": "33KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-1",
      "type": "R",
      "confidence": "read",
      "value": "33KOHM",
      "page": "1"
    },
    {
      "ref": "R-6C-2",
      "type": "R",
      "confidence": "read",
      "value": "33KOHM",
      "page": "1"
    },
    {
      "ref": "R-8B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-8B-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    }
  ],
  "gates": [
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
      "id": "8B/2",
      "part": "8B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "8B/4",
      "part": "8B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "8B/6",
      "part": "8B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8B/10",
      "part": "8B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "8B/12",
      "part": "8B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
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
      "id": "2B/8",
      "part": "2B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2B/11",
      "part": "2B",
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
      "id": "14C/3",
      "part": "14C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "14C/6",
      "part": "14C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "14C/8",
      "part": "14C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14C/11",
      "part": "14C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "16B/3",
      "part": "16B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "16B/6",
      "part": "16B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16B/8",
      "part": "16B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "16B/11",
      "part": "16B",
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
    },
    {
      "id": "8C/1",
      "part": "8C",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "8C/4",
      "part": "8C",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "8C/10",
      "part": "8C",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "8C/13",
      "part": "8C",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "10B/3",
      "part": "10B",
      "kind": "or",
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
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10B/8",
      "part": "10B",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6B/8",
      "part": "6B",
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
      "name": "FRDP0",
      "active": "low",
      "printed": "FRDP0~",
      "pins": [
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "14A.8",
          "confidence": "read"
        },
        {
          "at": "2A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FRDP1",
      "active": "low",
      "printed": "FRDP1~",
      "pins": [
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "16A.6",
          "confidence": "read"
        },
        {
          "at": "2A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FRDP2",
      "active": "low",
      "printed": "FRDP2~",
      "pins": [
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "16A.5",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FRDP3",
      "active": "low",
      "printed": "FRDP3~",
      "pins": [
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "16A.4",
          "confidence": "read"
        },
        {
          "at": "2A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FRDP4",
      "active": "low",
      "printed": "FRDP4~",
      "pins": [
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "16A.12",
          "confidence": "read"
        },
        {
          "at": "4A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FRDP5",
      "active": "low",
      "printed": "FRDP5~",
      "pins": [
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "16A.11",
          "confidence": "read"
        },
        {
          "at": "4A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FRDP6",
      "active": "low",
      "printed": "FRDP6~",
      "pins": [
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "16A.10",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FRDP7",
      "active": "low",
      "printed": "FRDP7~",
      "pins": [
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "16A.9",
          "confidence": "read"
        },
        {
          "at": "4A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "P.78",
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
          "at": "2A.15",
          "confidence": "read"
        },
        {
          "at": "4A.15",
          "confidence": "read"
        },
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "C-16B-1.2",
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
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "18A.2",
          "confidence": "read"
        },
        {
          "at": "2C.1",
          "confidence": "read"
        },
        {
          "at": "2C.9",
          "confidence": "read"
        },
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        },
        {
          "at": "6B.11",
          "confidence": "read"
        },
        {
          "at": "6B.12",
          "confidence": "read"
        },
        {
          "at": "6B.13",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
        },
        {
          "at": "6C.9",
          "confidence": "read"
        },
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "R-2B-1.2",
          "confidence": "read"
        },
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "R-10B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SD0",
      "active": "low",
      "printed": "SD0~",
      "pins": [
        {
          "at": "4B.2",
          "confidence": "read"
        },
        {
          "at": "2A.2",
          "confidence": "read"
        },
        {
          "at": "4A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SD1",
      "active": "low",
      "printed": "SD1~",
      "pins": [
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "2A.5",
          "confidence": "read"
        },
        {
          "at": "4A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SD2",
      "active": "low",
      "printed": "SD2~",
      "pins": [
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "2A.11",
          "confidence": "read"
        },
        {
          "at": "4A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SD3",
      "active": "low",
      "printed": "SD3~",
      "pins": [
        {
          "at": "4B.7",
          "confidence": "read"
        },
        {
          "at": "2A.14",
          "confidence": "read"
        },
        {
          "at": "4A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR0",
      "active": "high",
      "pins": [
        {
          "at": "2A.4",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR1",
      "active": "high",
      "pins": [
        {
          "at": "2A.7",
          "confidence": "read"
        },
        {
          "at": "P.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR2",
      "active": "high",
      "pins": [
        {
          "at": "2A.9",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR3",
      "active": "high",
      "pins": [
        {
          "at": "2A.12",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR4",
      "active": "high",
      "pins": [
        {
          "at": "4A.4",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR5",
      "active": "high",
      "pins": [
        {
          "at": "4A.7",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR6",
      "active": "high",
      "pins": [
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR7",
      "active": "high",
      "pins": [
        {
          "at": "4A.12",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TEST",
      "active": "low",
      "printed": "TEST~",
      "pins": [
        {
          "at": "8B.4",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "4B.15",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        },
        {
          "at": "4B.10",
          "confidence": "read"
        },
        {
          "at": "4B.9",
          "confidence": "read"
        },
        {
          "at": "4B.5",
          "confidence": "read"
        },
        {
          "at": "12C.9",
          "confidence": "read"
        },
        {
          "at": "12C.10",
          "confidence": "read"
        },
        {
          "at": "18B.10",
          "confidence": "read"
        },
        {
          "at": "18B.11",
          "confidence": "read"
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
          "at": "18A.1",
          "confidence": "read"
        },
        {
          "at": "R-8B-1.2",
          "confidence": "read"
        },
        {
          "at": "2C.3",
          "confidence": "read"
        },
        {
          "at": "2C.11",
          "confidence": "read"
        },
        {
          "at": "4C.3",
          "confidence": "read"
        },
        {
          "at": "4C.11",
          "confidence": "read"
        },
        {
          "at": "6C.3",
          "confidence": "read"
        },
        {
          "at": "6C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENSIM",
      "active": "high",
      "pins": [
        {
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        },
        {
          "at": "16B.9",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "6B.5",
          "confidence": "read"
        },
        {
          "at": "6B.6",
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
          "at": "4B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "Y",
      "active": "low",
      "printed": "Y~",
      "pins": [
        {
          "at": "14B.6",
          "confidence": "read"
        },
        {
          "at": "14B.4",
          "confidence": "read"
        },
        {
          "at": "10C.1",
          "confidence": "read"
        },
        {
          "at": "8C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "X",
      "active": "high",
      "pins": [
        {
          "at": "14B.2",
          "confidence": "read"
        },
        {
          "at": "14B.5",
          "confidence": "read"
        },
        {
          "at": "10C.2",
          "confidence": "read"
        },
        {
          "at": "8C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SIMCL",
      "active": "high",
      "pins": [
        {
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "6B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_10",
      "active": "none",
      "pins": [
        {
          "at": "16B.10",
          "confidence": "read"
        },
        {
          "at": "R-16B-1.1",
          "confidence": "read"
        },
        {
          "at": "C-16B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_8",
      "active": "none",
      "pins": [
        {
          "at": "16B.8",
          "confidence": "read"
        },
        {
          "at": "R-16B-1.2",
          "confidence": "read"
        },
        {
          "at": "16C.5",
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
          "at": "14B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RSECT",
      "active": "low",
      "printed": "RSECT~",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "R-10A-1.2",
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
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-10A-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-18B-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-18B-2.2",
          "confidence": "inferred"
        },
        {
          "at": "R-8B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-8B-2.1",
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
          "at": "R-4C-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-4C-2.2",
          "confidence": "inferred"
        },
        {
          "at": "R-6C-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-6C-2.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "FWENS",
      "active": "low",
      "printed": "FWENS~",
      "pins": [
        {
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "10A.2",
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
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "10A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FBUTS",
      "active": "low",
      "printed": "FBUTS~",
      "pins": [
        {
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "10A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB1",
      "active": "high",
      "pins": [
        {
          "at": "10A.3",
          "confidence": "read"
        },
        {
          "at": "P.44",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB0",
      "active": "high",
      "pins": [
        {
          "at": "10A.5",
          "confidence": "read"
        },
        {
          "at": "P.43",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB2",
      "active": "high",
      "pins": [
        {
          "at": "10A.7",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB3",
      "active": "high",
      "pins": [
        {
          "at": "10A.9",
          "confidence": "read"
        },
        {
          "at": "P.46",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB4",
      "active": "high",
      "pins": [
        {
          "at": "10A.11",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VF1",
      "active": "high",
      "pins": [
        {
          "at": "12C.14",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VF2",
      "active": "high",
      "pins": [
        {
          "at": "12C.13",
          "confidence": "read"
        },
        {
          "at": "12A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VF3",
      "active": "high",
      "pins": [
        {
          "at": "12C.12",
          "confidence": "read"
        },
        {
          "at": "12A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VF4",
      "active": "high",
      "pins": [
        {
          "at": "12C.11",
          "confidence": "read"
        },
        {
          "at": "12A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB5",
      "active": "high",
      "pins": [
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "P.52",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB6",
      "active": "high",
      "pins": [
        {
          "at": "12A.5",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB7",
      "active": "high",
      "pins": [
        {
          "at": "12A.7",
          "confidence": "read"
        },
        {
          "at": "P.54",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB8",
      "active": "high",
      "pins": [
        {
          "at": "12A.9",
          "confidence": "read"
        },
        {
          "at": "P.55",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FCRES",
      "active": "low",
      "printed": "FCRES~",
      "pins": [
        {
          "at": "P.57",
          "confidence": "read"
        },
        {
          "at": "14A.6",
          "confidence": "read"
        },
        {
          "at": "14C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14C_3",
      "active": "none",
      "pins": [
        {
          "at": "14C.3",
          "confidence": "read"
        },
        {
          "at": "14C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FCRE",
      "active": "low",
      "printed": "FCRE~",
      "pins": [
        {
          "at": "14C.6",
          "confidence": "read"
        },
        {
          "at": "14C.2",
          "confidence": "read"
        },
        {
          "at": "10A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CF",
      "active": "low",
      "printed": "CF~",
      "pins": [
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "12C.1",
          "confidence": "read"
        },
        {
          "at": "14C.5",
          "confidence": "read"
        },
        {
          "at": "14C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLRES",
      "active": "low",
      "printed": "FLRES~",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "14A.5",
          "confidence": "read"
        },
        {
          "at": "14C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14C_8",
      "active": "none",
      "pins": [
        {
          "at": "14C.8",
          "confidence": "read"
        },
        {
          "at": "14C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FLRE",
      "active": "low",
      "printed": "FLRE~",
      "pins": [
        {
          "at": "14C.11",
          "confidence": "read"
        },
        {
          "at": "14C.10",
          "confidence": "read"
        },
        {
          "at": "10A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VFRES",
      "active": "low",
      "printed": "VFRES~",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "14A.4",
          "confidence": "read"
        },
        {
          "at": "12C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_15",
      "active": "none",
      "pins": [
        {
          "at": "12C.15",
          "confidence": "read"
        },
        {
          "at": "16C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_12",
      "active": "none",
      "pins": [
        {
          "at": "16C.12",
          "confidence": "read"
        },
        {
          "at": "12C.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FGDBS",
      "active": "low",
      "printed": "FGDBS~",
      "pins": [
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "14A.3",
          "confidence": "read"
        },
        {
          "at": "6A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB6",
      "active": "low",
      "printed": "SB6~",
      "pins": [
        {
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "8A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FFMDS",
      "active": "low",
      "printed": "FFMDS~",
      "pins": [
        {
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "14A.2",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_12",
      "active": "none",
      "pins": [
        {
          "at": "8B.12",
          "confidence": "read"
        },
        {
          "at": "6A.3",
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
          "at": "6A.4",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "8A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FCHDS",
      "active": "low",
      "printed": "FCHDS~",
      "pins": [
        {
          "at": "P.67",
          "confidence": "read"
        },
        {
          "at": "14A.1",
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
          "at": "6A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB8",
      "active": "low",
      "printed": "SB8~",
      "pins": [
        {
          "at": "6A.6",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "8A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FFOTS",
      "active": "low",
      "printed": "FFOTS~",
      "pins": [
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "14A.13",
          "confidence": "read"
        },
        {
          "at": "8B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_10",
      "active": "none",
      "pins": [
        {
          "at": "8B.10",
          "confidence": "read"
        },
        {
          "at": "6A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB9",
      "active": "low",
      "printed": "SB9~",
      "pins": [
        {
          "at": "6A.12",
          "confidence": "read"
        },
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "8A.10",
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
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB11",
      "active": "low",
      "printed": "SB11~",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "8A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB12",
      "active": "low",
      "printed": "SB12~",
      "pins": [
        {
          "at": "12B.3",
          "confidence": "read"
        },
        {
          "at": "P.31",
          "confidence": "read"
        },
        {
          "at": "8A.13",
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
          "at": "8C.6",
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
          "at": "8C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ERROR",
      "active": "low",
      "printed": "ERROR~",
      "pins": [
        {
          "at": "8C.4",
          "confidence": "read"
        },
        {
          "at": "P.36",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WCZ",
      "active": "high",
      "pins": [
        {
          "at": "6A.10",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "10B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RCL",
      "active": "high",
      "pins": [
        {
          "at": "10C.8",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        },
        {
          "at": "6B.10",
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
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "6A.11",
          "confidence": "read"
        },
        {
          "at": "10C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READTA",
      "active": "high",
      "pins": [
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "8C.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITETA",
      "active": "high",
      "pins": [
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "6B.3",
          "confidence": "read"
        },
        {
          "at": "8C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENSB10",
      "active": "low",
      "printed": "ENSB10~",
      "pins": [
        {
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "8C.3",
          "confidence": "read"
        },
        {
          "at": "10B.9",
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
          "at": "8B.3",
          "confidence": "read"
        },
        {
          "at": "10C.12",
          "confidence": "read"
        },
        {
          "at": "4C.9",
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
          "at": "8C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENSIM",
      "active": "low",
      "printed": "ENSIM~",
      "pins": [
        {
          "at": "16C.2",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FFBYS",
      "active": "low",
      "printed": "FFBYS~",
      "pins": [
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "14A.12",
          "confidence": "read"
        },
        {
          "at": "16B.2",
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
          "at": "18B.9",
          "confidence": "read"
        },
        {
          "at": "16C.3",
          "confidence": "read"
        },
        {
          "at": "18B.1",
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
          "at": "C-18B-1.1",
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
          "at": "C-18B-1.2",
          "confidence": "read"
        },
        {
          "at": "R-18B-1.1",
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
          "at": "18A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_4",
      "active": "none",
      "pins": [
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "18A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB14",
      "active": "low",
      "printed": "SB14~",
      "pins": [
        {
          "at": "18A.6",
          "confidence": "read"
        },
        {
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "2B.12",
          "confidence": "read"
        },
        {
          "at": "2B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB14",
      "active": "high",
      "pins": [
        {
          "at": "8B.2",
          "confidence": "read"
        },
        {
          "at": "P.33",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_15",
      "active": "none",
      "pins": [
        {
          "at": "18B.15",
          "confidence": "read"
        },
        {
          "at": "R-18B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_13",
      "active": "none",
      "pins": [
        {
          "at": "18B.13",
          "confidence": "read"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA15",
      "active": "high",
      "pins": [
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SIMRCL",
      "active": "low",
      "printed": "SIMRCL~",
      "pins": [
        {
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "10C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RBUSY",
      "active": "low",
      "printed": "RBUSY~",
      "pins": [
        {
          "at": "R-8B-2.2",
          "confidence": "read"
        },
        {
          "at": "P.6",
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
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "2C.2",
          "confidence": "read"
        },
        {
          "at": "4C.2",
          "confidence": "read"
        },
        {
          "at": "12B.9",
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
          "at": "C-2C-1.1",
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
          "at": "C-2C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-2C-1.1",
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
          "at": "2C.10",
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
          "at": "R-2C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_5",
      "active": "none",
      "pins": [
        {
          "at": "2C.5",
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
          "at": "C-4C-1.1",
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
      "name": "4C_4",
      "active": "none",
      "pins": [
        {
          "at": "4C.4",
          "confidence": "read"
        },
        {
          "at": "4C.10",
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
          "at": "R-4C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_12",
      "active": "none",
      "pins": [
        {
          "at": "4C.12",
          "confidence": "read"
        },
        {
          "at": "12B.10",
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
          "at": "16C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S3SIWCL",
      "active": "low",
      "printed": "S3SIWCL~",
      "pins": [
        {
          "at": "16C.10",
          "confidence": "read"
        },
        {
          "at": "10C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FWDS",
      "active": "low",
      "printed": "FWDS~",
      "pins": [
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "14A.9",
          "confidence": "read"
        },
        {
          "at": "10C.5",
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
          "at": "6B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READCL",
      "active": "low",
      "printed": "READCL~",
      "pins": [
        {
          "at": "16B.11",
          "confidence": "read"
        },
        {
          "at": "10C.9",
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
          "at": "6B.8",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "6C.2",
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
          "at": "R-6C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_4",
      "active": "none",
      "pins": [
        {
          "at": "6C.4",
          "confidence": "read"
        },
        {
          "at": "6C.10",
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
          "at": "R-6C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_5",
      "active": "none",
      "pins": [
        {
          "at": "6C.5",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DLC",
      "active": "low",
      "printed": "DLC~",
      "pins": [
        {
          "at": "8B.6",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FTBYS",
      "active": "low",
      "printed": "FTBYS~",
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
          "at": "2B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB13",
      "active": "high",
      "pins": [
        {
          "at": "2B.11",
          "confidence": "read"
        },
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "2B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MSP",
      "active": "high",
      "pins": [
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "R-2B-1.1",
          "confidence": "read"
        },
        {
          "at": "2B.1",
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
          "at": "2B.10",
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
          "at": "2B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENCOM",
      "active": "high",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "2B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "COMPL",
      "active": "low",
      "printed": "COMPL~",
      "pins": [
        {
          "at": "2B.6",
          "confidence": "read"
        },
        {
          "at": "P.23",
          "confidence": "read"
        },
        {
          "at": "10B.2",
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
          "at": "10B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB10",
      "active": "low",
      "printed": "SB10~",
      "pins": [
        {
          "at": "10B.3",
          "confidence": "read"
        },
        {
          "at": "P.29",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FRDS",
      "active": "low",
      "printed": "FRDS~",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "14A.10",
          "confidence": "read"
        },
        {
          "at": "16B.4",
          "confidence": "read"
        },
        {
          "at": "16B.5",
          "confidence": "read"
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
          "at": "16B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA11",
      "active": "high",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "R-10B-1.2",
          "confidence": "read"
        },
        {
          "at": "10B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FCLRG",
      "active": "low",
      "printed": "FCLRG~",
      "pins": [
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "16A.8",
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
          "at": "16B.12",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1049",
    "partNumber": "322048",
    "title": "Magtape Control B",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Magtape controller, part B.",
    "printVersion": "I",
    "ecoVersion": "3",
    "printVersions": [
      {
        "print": "I",
        "eco": "3"
      }
    ],
    "specifications": {
      "size": {
        "widthMm": 156,
        "heightMm": 149
      },
      "layers": 2
    },
    "releaseDate": "01. Jan. 1981",
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322048.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322048.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322048.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322048.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322048.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322048.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322048.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322048.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322048.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322048.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322048.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322048.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322048.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1049-magtape-control-b-files/sources/2A49-p63.png",
      "title": "2A49 MAGTAPE CONTROL B (book page 63)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 63,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "MAGTAPE CONTROL B",
      "source": 1,
      "sheetNumber": "2A49"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1080,
      "y": 174,
      "width": 96,
      "height": 364,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.804
    },
    {
      "source": 1,
      "x": 1081,
      "y": 649,
      "width": 95,
      "height": 363,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0.844
    },
    {
      "source": 1,
      "x": 1083,
      "y": 1741,
      "width": 95,
      "height": 364,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0.868
    },
    {
      "source": 1,
      "x": 2006,
      "y": 793,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0.444
    },
    {
      "source": 1,
      "x": 2007,
      "y": 1177,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 538,
      "y": 1213,
      "width": 66,
      "height": 361,
      "kind": "chip",
      "ref": "10A",
      "by": "tool",
      "score": 0.584
    },
    {
      "source": 1,
      "x": 2274,
      "y": 791,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0.53
    },
    {
      "source": 1,
      "x": 1081,
      "y": 1210,
      "width": 66,
      "height": 362,
      "kind": "chip",
      "ref": "12A",
      "by": "tool",
      "score": 0.827
    },
    {
      "source": 1,
      "x": 1860,
      "y": 1782,
      "width": 64,
      "height": 332,
      "kind": "gate",
      "ref": "6B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.764
    },
    {
      "source": 1,
      "x": 2366,
      "y": 2164,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "16B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.401
    },
    {
      "source": 1,
      "x": 1857,
      "y": 912,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "16B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.396
    },
    {
      "source": 1,
      "x": 900,
      "y": 1036,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "16B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.394
    },
    {
      "source": 1,
      "x": 2516,
      "y": 2179,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "16B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.317
    },
    {
      "source": 1,
      "x": 1858,
      "y": 1605,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "2B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.427
    },
    {
      "source": 1,
      "x": 2127,
      "y": 1603,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "2B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.329
    },
    {
      "source": 1,
      "x": 1978,
      "y": 1590,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "2B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.305
    },
    {
      "source": 1,
      "x": 1858,
      "y": 1472,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "2B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.362
    },
    {
      "source": 1,
      "x": 2304,
      "y": 1415,
      "width": 65,
      "height": 64,
      "kind": "gate",
      "ref": "10B",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.402
    },
    {
      "source": 1,
      "x": 2426,
      "y": 1483,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "ref": "10B",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.376
    },
    {
      "source": 1,
      "x": 2367,
      "y": 2269,
      "width": 63,
      "height": 62,
      "kind": "gate",
      "ref": "10B",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.314
    },
    {
      "source": 1,
      "x": 479,
      "y": 1865,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "14C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.473
    },
    {
      "source": 1,
      "x": 478,
      "y": 1746,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "14C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.31
    },
    {
      "source": 1,
      "x": 480,
      "y": 2044,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "14C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.326
    },
    {
      "source": 1,
      "x": 481,
      "y": 2163,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "14C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.426
    },
    {
      "source": 1,
      "x": 2632,
      "y": 344,
      "width": 36,
      "height": 126,
      "kind": "gate",
      "ref": "8A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.44
    },
    {
      "source": 1,
      "x": 2632,
      "y": 165,
      "width": 35,
      "height": 126,
      "kind": "gate",
      "ref": "8A",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2335,
      "y": 1277,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "12B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.327
    },
    {
      "source": 1,
      "x": 3168,
      "y": 155,
      "width": 34,
      "height": 69,
      "kind": "gate",
      "ref": "12B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.338
    },
    {
      "source": 1,
      "x": 3250,
      "y": 1026,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "ref": "12B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.304
    },
    {
      "source": 1,
      "x": 929,
      "y": 473,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "10C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.306
    },
    {
      "source": 1,
      "x": 1621,
      "y": 1917,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "10C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.499
    },
    {
      "source": 1,
      "x": 1622,
      "y": 2126,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "10C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.425
    },
    {
      "source": 1,
      "x": 2751,
      "y": 641,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "10C",
      "gate": 4,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3341,
      "y": 1070,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "16C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 1262,
      "y": 2034,
      "width": 36,
      "height": 70,
      "kind": "gate",
      "ref": "16C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.477
    },
    {
      "source": 1,
      "x": 2155,
      "y": 993,
      "width": 35,
      "height": 74,
      "kind": "gate",
      "ref": "16C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.396
    },
    {
      "source": 1,
      "x": 1019,
      "y": 1035,
      "width": 37,
      "height": 66,
      "kind": "gate",
      "ref": "16C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.491
    },
    {
      "source": 1,
      "x": 3022,
      "y": 537,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "16C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.468
    },
    {
      "source": 1,
      "x": 3171,
      "y": 699,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "6A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.452
    },
    {
      "source": 1,
      "x": 2005,
      "y": 526,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "6A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.518
    },
    {
      "source": 1,
      "x": 1856,
      "y": 171,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "6A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.53
    },
    {
      "source": 1,
      "x": 2005,
      "y": 290,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "6A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.433
    },
    {
      "source": 1,
      "x": 2005,
      "y": 408,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "6A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.55
    },
    {
      "source": 1,
      "x": 1856,
      "y": 409,
      "width": 38,
      "height": 65,
      "kind": "gate",
      "ref": "6A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.493
    },
    {
      "source": 1,
      "x": 1577,
      "y": 1354,
      "width": 37,
      "height": 70,
      "kind": "gate",
      "ref": "8B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.398
    },
    {
      "source": 1,
      "x": 2514,
      "y": 1936,
      "width": 35,
      "height": 72,
      "kind": "gate",
      "ref": "8B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.468
    },
    {
      "source": 1,
      "x": 2483,
      "y": 785,
      "width": 34,
      "height": 73,
      "kind": "gate",
      "ref": "8B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.472
    },
    {
      "source": 1,
      "x": 1857,
      "y": 521,
      "width": 35,
      "height": 71,
      "kind": "gate",
      "ref": "8B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.45
    },
    {
      "source": 1,
      "x": 1856,
      "y": 285,
      "width": 34,
      "height": 70,
      "kind": "gate",
      "ref": "8B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.469
    },
    {
      "source": 1,
      "x": 2751,
      "y": 283,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "8C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.593
    },
    {
      "source": 1,
      "x": 2751,
      "y": 524,
      "width": 37,
      "height": 63,
      "kind": "gate",
      "ref": "8C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.595
    },
    {
      "source": 1,
      "x": 1499,
      "y": 708,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "ref": "8C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.632
    },
    {
      "source": 1,
      "x": 2873,
      "y": 537,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "ref": "8C",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.421
    },
    {
      "source": 1,
      "x": 2440,
      "y": 1017,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2651,
      "y": 1015,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2860,
      "y": 1014,
      "width": 95,
      "height": 184,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3071,
      "y": 1011,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2098,
      "y": 1825,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2336,
      "y": 1824,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 536,
      "y": 177,
      "width": 96,
      "height": 363,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.956
    },
    {
      "source": 1,
      "x": 536,
      "y": 651,
      "width": 97,
      "height": 363,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.909
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 63,
        "sheetNumber": "2A49",
        "revision": "1049/II",
        "title": "MAGTAPE CONTROL B",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322048-1.jpg",
        "catalogueFile": "322048/322048-Component Side - PCB Version I.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322048-2.jpg",
        "catalogueFile": "322048/322048-Solder Side - PCB Version I.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322048.html",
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
      "x": 1080,
      "y": 174,
      "width": 96,
      "height": 364,
      "kind": "chip",
      "code": "4B",
      "type": "74191",
      "score": 0.804,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74191 written in the box",
      "found": {
        "x": 1078,
        "y": 135,
        "width": 105,
        "height": 453
      }
    },
    {
      "source": 1,
      "x": 536,
      "y": 177,
      "width": 96,
      "height": 363,
      "kind": "chip",
      "code": "2A",
      "score": 0.956,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S158 written in the box; the catalogue has no 74S158 file, type left empty",
      "found": {
        "x": 541,
        "y": 128,
        "width": 83,
        "height": 485
      }
    },
    {
      "source": 1,
      "x": 536,
      "y": 651,
      "width": 97,
      "height": 363,
      "kind": "chip",
      "code": "4A",
      "readBy": "a person, 2026-12-24",
      "score": 0.909,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S158 written in the box; the catalogue has no 74S158 file, type left empty",
      "found": {
        "x": 544,
        "y": 623,
        "width": 84,
        "height": 445
      }
    },
    {
      "source": 1,
      "x": 1081,
      "y": 649,
      "width": 95,
      "height": 363,
      "kind": "chip",
      "code": "14B",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.844,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74175 written in the box",
      "found": {
        "x": 1088,
        "y": 629,
        "width": 85,
        "height": 410
      }
    },
    {
      "source": 1,
      "x": 1083,
      "y": 1741,
      "width": 95,
      "height": 364,
      "kind": "chip",
      "code": "12C",
      "type": "74161",
      "score": 0.868,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74161 written in the box",
      "found": {
        "x": 1087,
        "y": 1721,
        "width": 87,
        "height": 395
      }
    },
    {
      "source": 1,
      "x": 2006,
      "y": 793,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "code": "18B",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.444,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74123, 123 written in the box",
      "found": {
        "x": 2011,
        "y": 717,
        "width": 86,
        "height": 352
      }
    },
    {
      "source": 1,
      "x": 2934,
      "y": 1009,
      "width": 154,
      "height": 194,
      "kind": "chip",
      "score": 0.721,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no symbol here: covers the wires and names between the two halves of one-shot 4C"
    },
    {
      "source": 1,
      "x": 2518,
      "y": 1012,
      "width": 145,
      "height": 205,
      "kind": "chip",
      "type": "7414",
      "score": 0.72,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no symbol here: covers the wires and names between the two halves of one-shot 2C"
    },
    {
      "source": 1,
      "x": 538,
      "y": 1213,
      "width": 66,
      "height": 361,
      "kind": "chip",
      "code": "10A",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.584,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8098 written in the box",
      "found": {
        "x": 537,
        "y": 1219,
        "width": 74,
        "height": 319
      }
    },
    {
      "source": 1,
      "x": 2213,
      "y": 1820,
      "width": 106,
      "height": 196,
      "kind": "chip",
      "score": 0.518,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no symbol here: covers the wires and names between the two halves of one-shot 6C"
    },
    {
      "source": 1,
      "x": 2274,
      "y": 791,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "18A",
      "type": "7474",
      "score": 0.53,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, 7474 written in the box; only this half is drawn",
      "found": {
        "x": 2281,
        "y": 764,
        "width": 82,
        "height": 251
      }
    },
    {
      "source": 1,
      "x": 1081,
      "y": 1210,
      "width": 66,
      "height": 362,
      "kind": "chip",
      "code": "12A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.827,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8097 written in the box",
      "found": {
        "x": 1085,
        "y": 1240,
        "width": 58,
        "height": 309
      }
    },
    {
      "source": 1,
      "x": 1860,
      "y": 1782,
      "width": 64,
      "height": 332,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "6B",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.764,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT, 74S64 written under the symbol",
      "found": {
        "x": 1860,
        "y": 1859,
        "width": 61,
        "height": 182
      }
    },
    {
      "source": 1,
      "x": 2366,
      "y": 2164,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "16B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.401,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input NAND gate, no type in the box; the parts list has 5 pk 74132 and no other two-input NAND",
      "found": {
        "x": 2354,
        "y": 2123,
        "width": 49,
        "height": 94
      }
    },
    {
      "source": 1,
      "x": 1858,
      "y": 1605,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "2B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.427,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input NAND gate, no type in the box; the parts list has 5 pk 74132 and no other two-input NAND",
      "found": {
        "x": 1848,
        "y": 1569,
        "width": 45,
        "height": 83
      }
    },
    {
      "source": 1,
      "x": 2304,
      "y": 1415,
      "width": 65,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "10B",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 2308,
        "y": 1416,
        "width": 60,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2426,
      "y": 1483,
      "width": 63,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "10B",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.376,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 2429,
        "y": 1487,
        "width": 58,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2367,
      "y": 2269,
      "width": 63,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "10B",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.314,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 2372,
        "y": 2272,
        "width": 60,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2127,
      "y": 1603,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "2B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input NAND gate, no type in the box; the parts list has 5 pk 74132 and no other two-input NAND",
      "found": {
        "x": 2111,
        "y": 1596,
        "width": 46,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 1978,
      "y": 1590,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "2B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.305,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input NAND gate, no type in the box; the parts list has 5 pk 74132 and no other two-input NAND",
      "found": {
        "x": 1966,
        "y": 1573,
        "width": 42,
        "height": 82
      }
    },
    {
      "source": 1,
      "x": 479,
      "y": 1865,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "14C",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.473,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input NAND gate, no type in the box; the parts list has 5 pk 74132 and no other two-input NAND",
      "found": {
        "x": 467,
        "y": 1834,
        "width": 47,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 1087,
      "y": 1269,
      "width": 60,
      "height": 56,
      "kind": "gate",
      "gate": "buffer",
      "code": "12A",
      "type": "8097",
      "readBy": "carried from chip box 12 at 12A, settled by a person",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of chip 12A found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 2994,
      "y": 531,
      "width": 42,
      "height": 77,
      "kind": "gate",
      "gate": "not",
      "code": "16C",
      "score": 0.388,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number beside gate 16C, not the gate; the gate has its own box"
    },
    {
      "source": 1,
      "x": 2632,
      "y": 344,
      "width": 36,
      "height": 126,
      "kind": "gate",
      "gate": "nand",
      "code": "8A",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0.44,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; type from the parts list (1 pk 7413)",
      "found": {
        "x": 2630,
        "y": 363,
        "width": 38,
        "height": 85
      }
    },
    {
      "source": 1,
      "x": 1832,
      "y": 395,
      "width": 37,
      "height": 86,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number beside gate 6A, not the gate; the gate has its own box"
    },
    {
      "source": 1,
      "x": 2719,
      "y": 533,
      "width": 49,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "8C",
      "score": 0.38,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number beside gate 8C, not the gate; the gate has its own box"
    },
    {
      "source": 1,
      "x": 478,
      "y": 1746,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "14C",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input NAND gate, no type in the box; the parts list has 5 pk 74132 and no other two-input NAND",
      "found": {
        "x": 457,
        "y": 1740,
        "width": 51,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 988,
      "y": 1031,
      "width": 44,
      "height": 70,
      "kind": "gate",
      "gate": "not",
      "code": "16C",
      "score": 0.482,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number beside gate 16C, not the gate; the gate has its own box"
    },
    {
      "source": 1,
      "x": 2335,
      "y": 1277,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input NAND gate, no type in the box; the parts list has 5 pk 74132 and no other two-input NAND",
      "found": {
        "x": 2325,
        "y": 1248,
        "width": 44,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 480,
      "y": 2044,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "14C",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input NAND gate, no type in the box; the parts list has 5 pk 74132 and no other two-input NAND",
      "found": {
        "x": 470,
        "y": 2018,
        "width": 40,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 3168,
      "y": 155,
      "width": 34,
      "height": 69,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.338,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input NAND gate, no type in the box; the parts list has 5 pk 74132 and no other two-input NAND",
      "found": {
        "x": 3147,
        "y": 150,
        "width": 45,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1857,
      "y": 912,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "16B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.396,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input NAND gate, no type in the box; the parts list has 5 pk 74132 and no other two-input NAND",
      "found": {
        "x": 1835,
        "y": 903,
        "width": 46,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2405,
      "y": 1429,
      "width": 49,
      "height": 57,
      "kind": "gate",
      "gate": "or",
      "score": 0.623,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number beside gate 10B, not the gate; the gate has its own box"
    },
    {
      "source": 1,
      "x": 2133,
      "y": 982,
      "width": 42,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "16C",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number beside gate 16C, not the gate; the gate has its own box"
    },
    {
      "source": 1,
      "x": 929,
      "y": 473,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input NAND gate, no type in the box; the parts list has 5 pk 74132 and no other two-input NAND",
      "found": {
        "x": 907,
        "y": 469,
        "width": 45,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1550,
      "y": 1353,
      "width": 40,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "score": 0.36,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number beside gate 8B, not the gate; the gate has its own box"
    },
    {
      "source": 1,
      "x": 1621,
      "y": 1917,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.499,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input NAND gate, no type in the box; the parts list has 5 pk 74132 and no other two-input NAND",
      "found": {
        "x": 1615,
        "y": 1898,
        "width": 40,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1858,
      "y": 1472,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "2B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.362,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input NAND gate, no type in the box; the parts list has 5 pk 74132 and no other two-input NAND",
      "found": {
        "x": 1849,
        "y": 1468,
        "width": 42,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 3341,
      "y": 1070,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "16C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 3342,
        "y": 1071,
        "width": 40,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1979,
      "y": 405,
      "width": 37,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.351,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number beside gate 6A, not the gate; the gate has its own box"
    },
    {
      "source": 1,
      "x": 1622,
      "y": 2126,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.425,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input NAND gate, no type in the box; the parts list has 5 pk 74132 and no other two-input NAND",
      "found": {
        "x": 1617,
        "y": 2109,
        "width": 42,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1835,
      "y": 164,
      "width": 31,
      "height": 75,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.318,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number beside gate 6A, not the gate; the gate has its own box"
    },
    {
      "source": 1,
      "x": 1262,
      "y": 2034,
      "width": 36,
      "height": 70,
      "kind": "gate",
      "gate": "not",
      "code": "16C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.477,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 1262,
        "y": 2042,
        "width": 40,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2459,
      "y": 787,
      "width": 32,
      "height": 71,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "score": 0.396,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number beside gate 8B, not the gate; the gate has its own box"
    },
    {
      "source": 1,
      "x": 900,
      "y": 1036,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "16B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.394,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input NAND gate, no type in the box; the parts list has 5 pk 74132 and no other two-input NAND",
      "found": {
        "x": 903,
        "y": 1034,
        "width": 31,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 1980,
      "y": 288,
      "width": 37,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.406,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number beside gate 6A, not the gate; the gate has its own box"
    },
    {
      "source": 1,
      "x": 3171,
      "y": 699,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 3173,
        "y": 699,
        "width": 35,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 3141,
      "y": 704,
      "width": 42,
      "height": 52,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number beside gate 6A, not the gate; the gate has its own box"
    },
    {
      "source": 1,
      "x": 2005,
      "y": 526,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.518,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 2007,
        "y": 530,
        "width": 38,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1577,
      "y": 1354,
      "width": 37,
      "height": 70,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.398,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 1581,
        "y": 1359,
        "width": 35,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 481,
      "y": 2163,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "14C",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.426,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input NAND gate, no type in the box; the parts list has 5 pk 74132 and no other two-input NAND",
      "found": {
        "x": 475,
        "y": 2147,
        "width": 38,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2751,
      "y": 283,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "8C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.593,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 2753,
        "y": 284,
        "width": 32,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1856,
      "y": 171,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.53,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 1858,
        "y": 171,
        "width": 34,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 3250,
      "y": 1026,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "gate": "nand",
      "code": "12B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input NAND gate, no type in the box; the parts list has 5 pk 74132 and no other two-input NAND",
      "found": {
        "x": 3249,
        "y": 1027,
        "width": 34,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2514,
      "y": 1936,
      "width": 35,
      "height": 72,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.468,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 2518,
        "y": 1948,
        "width": 40,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2155,
      "y": 1591,
      "width": 39,
      "height": 53,
      "kind": "gate",
      "gate": "nand",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number beside gate 2B, not the gate; the gate has its own box"
    },
    {
      "source": 1,
      "x": 2005,
      "y": 290,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.433,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 2008,
        "y": 294,
        "width": 36,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2483,
      "y": 785,
      "width": 34,
      "height": 73,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.472,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 2486,
        "y": 793,
        "width": 34,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2155,
      "y": 993,
      "width": 35,
      "height": 74,
      "kind": "gate",
      "gate": "not",
      "code": "16C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.396,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 2157,
        "y": 1005,
        "width": 40,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1019,
      "y": 1035,
      "width": 37,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "16C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.491,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 1021,
        "y": 1036,
        "width": 34,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1857,
      "y": 521,
      "width": 35,
      "height": 71,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.45,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 1858,
        "y": 532,
        "width": 38,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1856,
      "y": 285,
      "width": 34,
      "height": 70,
      "kind": "gate",
      "gate": "not",
      "code": "8B",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.469,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 1858,
        "y": 293,
        "width": 34,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 3022,
      "y": 537,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "16C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.468,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 3025,
        "y": 538,
        "width": 35,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2751,
      "y": 524,
      "width": 37,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "8C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.595,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 2754,
        "y": 523,
        "width": 31,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2005,
      "y": 408,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.55,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 2008,
        "y": 412,
        "width": 36,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1856,
      "y": 409,
      "width": 38,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.493,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter, no type in the box; the parts list has 3 pk 7414 and no other inverter",
      "found": {
        "x": 1859,
        "y": 414,
        "width": 38,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 2516,
      "y": 2179,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "16B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "two-input NAND gate, no type in the box; the parts list has 5 pk 74132 and no other two-input NAND",
      "found": {
        "x": 2509,
        "y": 2163,
        "width": 34,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1499,
      "y": 708,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "8C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.632,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1503,
        "y": 707,
        "width": 29,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2873,
      "y": 537,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "8C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.421,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 2875,
        "y": 540,
        "width": 30,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 511,
      "y": 1860,
      "width": 30,
      "height": 43,
      "kind": "gate",
      "gate": "nand",
      "score": 0.361,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number beside gate 14C, not the gate; the gate has its own box"
    },
    {
      "source": 1,
      "x": 2849,
      "y": 552,
      "width": 26,
      "height": 37,
      "kind": "gate",
      "gate": "nor",
      "code": "8C",
      "score": 0.511,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "covers a pin number beside gate 8C, not the gate; the gate has its own box"
    },
    {
      "source": 1,
      "x": 2007,
      "y": 1177,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "code": "18B",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 2440,
      "y": 1017,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "code": "2C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 2651,
      "y": 1015,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "code": "2C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 2860,
      "y": 1014,
      "width": 95,
      "height": 184,
      "kind": "chip",
      "code": "4C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 3071,
      "y": 1011,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "code": "4C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 2098,
      "y": 1825,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "code": "6C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 2336,
      "y": 1824,
      "width": 94,
      "height": 184,
      "kind": "chip",
      "code": "6C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 2632,
      "y": 165,
      "width": 35,
      "height": 126,
      "kind": "gate",
      "code": "8A",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; four-input NAND gate; type from the parts list (1 pk 7413)"
    },
    {
      "source": 1,
      "x": 2751,
      "y": 641,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "code": "10C",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; two-input NAND gate, no type in the box; the parts list has 5 pk 74132 and no other two-input NAND"
    }
  ]
}
