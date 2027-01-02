{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 9,
    "modified": "2027-01-02T01:17:18Z"
  },
  "sheet": {
    "id": "4A02",
    "title": "VERSATEC CONTROL MATRIX PRINTER/PLOTTER",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 117
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list on the page: 1 pk. 7414, 5 pk. 7400, 2 7402, 2 7404, 1 7410, 5 7437, 1 7474, 4 74123; 21 pk. The page shows 21 positions and the counts fit: 7400 at 7B, 10A, 10B, 13B, 16B (plain boxes, pins 1,2>3 4,5>6 9,10>8 12,13>11); 7402 at 14C, 19B (boxes with an X, pins 2,3>1 5,6>4 8,9>10 11,12>13); 7410 at 8C (three-input boxes, pins 3,4,5>6 and 9,10,11>8); 7437 at 3A, 12A, 14A, 16A, 18A (boxes with a pointed right side, the 7400 pin groups); 7474 at 17C (two boxes, pins 1,2,3,4,6 and 8,9,10,11,12,13); 74123 at 5C, 2C, 4B, 1B (two boxes each, pins 1,2,3,4,13,14,15 and 5,6,7,9,10,11,12).\nsheet 1: Inverters 6A, 8A, 11C: all three are boxes with a diagonal and a small triangle, pins 1>2, 3>4, 5>6, 9>8, 11>10, 13>12, which fit both 7404 and 7414. The five 8A symbols, and only they, have a bar along the top to the right and a bar along the bottom to the left. The parts list has one 7414 and two 7404, so 8A is written 7414 and 6A, 11C 7404. This is worked out from the symbol and the list; no type is printed at the symbols.\nsheet 1: The edge connector is written NORD10-CARD-EDGE with no connector line: the names at the circled pins (WCZ~ on 4, FBY on 32, M0 on 27, DW0-DW7 on 51-44, MDB7 on 55) are not the I/O bus names of catalog/connectors/nord10-io-card-backplane.json (BFQ1 on 4, BA0 on 32), so that file does not describe this card's position.\nsheet 1: GAMMA: the page writes this signal as the Greek letter gamma. It is the output of gate 16B pin 6, whose two inputs are grounded, and is the name at every clear pin and unused trigger input of the one-shots and flip-flops.\nsheet 1: The level mark 0 is drawn two ways on this page, as a filled dot (START, PICKL, FBY, INIT, TEST, PBUSY, M3, DRY, PL, LCW, PICLK and the outputs at circles 79, 67, 65, 63, 61, 69, 35, 7) and as a small ring (READY at circle 75, ONLIN at circle 57, MCH, WCZ at circle 4, BRBUSY). Both are written with a tilde.\nsheet 1: 14C_10 is printed IRQ with level 1 at circle 41. It is the output of NOR gate 14C pin 10 (inputs WCZ and 5C pin 12) and is NOT the same wire as IRQ at 5C pin 5, which is also printed IRQ with level 1 and feeds 14C pin 12 and 7B pin 4. Joining them would tie two outputs together, so the wire at circle 41 is named after its driver.\nsheet 1: 14C pin 12: the name at this wire is IR?1 where the third letter looks like a 2 (IR2). No other IR2 is on the page and the Q of IRQ is written much like it at 5C pin 5 and 7B pin 4, so the pin is placed on IRQ as inferred.\nsheet 1: 5C upper box (pins 5, 7, 9, 10, 11, 12): pin 7 goes up to a 10k resistor that ends in a bare bar; the text 100 ns stands under the resistor. No capacitor is drawn and pin 6 is not on the drawing.\nsheet 1: The wire from 5C pin 7 up to the 10k resistor runs beside the WCZ wire to 14C pin 8; they do not touch.\nsheet 1: 6A_10 is printed FBY with level 1 at circle 32. It is the output of inverter 6A pin 10 (input FBY~) and not the same wire as FBY at 17C pin 9; named after its driver so the two outputs do not join.\nsheet 1: Circle 9 TEST: after the dot to 7B pin 2 the wire ends in a diamond with no name written at it. A second diamond with no name hangs on the TEST wire at 11C pin 3. Both wires are TEST by the name printed on them.\nsheet 1: 8A_11 is printed NOPAP with level 1 at circle 59. It goes through 8A (pins 11, 10) and 6A (pins 5, 6) and comes out as the diamond NOPAP level 1, a different wire with the same name. The wire at circle 59 is named after its pin. The wire between the two inverters (8A pin 10, circle 39, 6A pin 5) has no name.\nsheet 1: 8A_13 is printed ONLIN with level 0 at circle 57. It goes through 8A (pins 13, 12) to ONLIN level 1 (name at circle 38) and through 6A (pins 3, 4) to the diamond ONLIN level 0, a different wire with the same name as the one at circle 57. The wire at circle 57 is named after its pin.\nsheet 1: READY~ at circle 75: 220 ohm from the line up to a bare bar, 330 ohm from the line down to a ground symbol. The lines of circle 59 and circle 57 each have a dot with a short stroke up and a short stroke down at the same place, and no resistor drawn. OPEN: whether each dot stands for the same 220 and 330 ohm pair. No part is written for them.\nsheet 1: 6A_2 is printed PICKL with level 1 at circle 30. It is the output of inverter 6A pin 2 (input PICKL~) and not the same wire as PICKL at 2C pin 5; named after its driver so the two outputs do not join.\nsheet 1: 5C lower box (pins 1, 2, 3, 4, 13, 15): pin 15 goes up to a 10k resistor that ends in a bare bar, text 100 ns; no capacitor drawn, pin 14 is not on the drawing. Pin 4 is a short stub.\nsheet 1: The first 2C box carries the text DEL2 inside it under the position code. It is not at a wire.\nsheet 1: 8A_5 is printed START with level 1 at circle 37, with 1000 pF to ground. It goes through 8A (pins 5, 6) to START~ and through 11C (pins 9, 8) to the diamond START level 1, a different wire with the same name. The wire at circle 37 is named after its pin.\nsheet 1: 4B lower box (pins 5, 7, 9, 10, 11): pin 7 goes up to a 10k resistor that ends in a bare bar; no capacitor drawn, pin 6 is not on the drawing, and no time is written.\nsheet 1: PICLK~ at 14A pins 12 and 13 is spelled PICLK (and PICLK with level 1 at circle 77). The one-shot output at 2C pin 12 is spelled PICKL with level 0. The page shows no other end named PICLK~, so the two spellings are kept as two signals. OPEN: whether PICLK~ is the same wire as PICKL~.\nsheet 1: LCW runs down one vertical wire to 12A pins 10, 13, 5 and 2 (dots at the branches of 13 and 5 and where the LCW name comes in). The lines from circles 55, 54 and 53 cross that vertical wire with no dot: not joined.\nsheet 1: 11C_2 runs up one vertical wire with a dot at the second input of each of the eight gates. The lines from circles 50 to 44 cross that wire with no dot: not joined.\nsheet 1: IN01 to IN08: the third character is a letter O or a digit 0, the two look the same in this hand; written here as a zero.\nsheet 1: 1B second box (pins 5, 7, 9, 10, 11): pin 7 goes up to a 10k resistor that ends in a bare bar; no capacitor drawn, pin 6 is not on the drawing, and no time is written.\nsheet 1: OPEN, the far end of nine resistors (R-5C-1, R-5C-2, R-2C-1, R-2C-2, R-4B-1, R-4B-2, R-1B-1, R-1B-2 and the 220 ohm R-8A-1): each ends in a bare bar with no text. No bar on this page is labelled and the page names no supply, so the drawing does not say what the bar is. Pin 2 of each is left open.\nsheet 1: Resistor and capacitor pins: pin 1 of a resistor is the end at the chip pin or signal line, pin 2 the far end. Pin 1 of a one-shot capacitor is the end at pin 14 or 6, pin 2 the end at pin 15 or 7. C-8A-1: pin 1 on the line of circle 37, pin 2 to the ground symbol. No polarity marks are drawn.\nsheet 1: Circles tied to a ground symbol with no name: 74, 78, 76, 70, 66, 64, 62, 60, 68, 72, 94, 92, 90, 88, 86, 84, 82, 80.\nsheet 1: Circles 40 (on READY), 39 (between 8A pin 10 and 6A pin 5) carry no name of their own; the name READY with level 1 stands at the diamond on the same wire as circle 40.\nsheet 1: Pins that are not on the drawing at all: 14C has four gates drawn and none spare; 19B pins 4,5,6,8,9,10,11,12,13; 3A pins 4,5,6,8,9,10,11,12,13; 8C pins 1,2,12,13; 8A pins 3,4; 11C pins 12,13; the other output of each one-shot box except where listed (5C.6, 2C.4, 4B.12, 4B.6, 1B.4, 1B.12, 1B.6); 17C pin 5; every chip's supply pins.\nsheet 1: Title block: VERSATEC CONTROL MATRIX PRINTER/PLOTTER, 1102, sheet 4A02, A/S NORSK DATA-ELEKTRONIKK, drawn 13.6.75 (Tegn.), Kontr. J.H.; the Rettet (changes) rows are empty.\nPins drawn as unconnected stubs: 5C.4\nOPEN, pins not settled from the drawing (left out of every net): R-1B-1.2 R-1B-2.2 R-2C-1.2 R-2C-2.2 R-4B-1.2 R-4B-2.2 R-5C-1.2 R-5C-2.2 R-8A-1.2"
  },
  "parts": [
    {
      "ref": "17C",
      "type": "7474",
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
      "ref": "1B",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "7437",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "7437",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "7400",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "7400",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "7437",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "7437",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "7410",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "7437",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "7400",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "7400",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "7400",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "7402",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19B",
      "type": "7402",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11C",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "7414",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-1B-1",
      "type": "C",
      "confidence": "read",
      "value": "1000PF",
      "page": "1"
    },
    {
      "ref": "C-2C-1",
      "type": "C",
      "confidence": "read",
      "value": "10PF",
      "page": "1"
    },
    {
      "ref": "C-2C-2",
      "type": "C",
      "confidence": "read",
      "value": "33PF",
      "page": "1"
    },
    {
      "ref": "C-4B-1",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-8A-1",
      "type": "C",
      "confidence": "read",
      "value": "1000PF",
      "page": "1"
    },
    {
      "ref": "R-1B-1",
      "type": "R",
      "confidence": "read",
      "value": "56KOHM",
      "page": "1"
    },
    {
      "ref": "R-1B-2",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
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
      "value": "22KOHM",
      "page": "1"
    },
    {
      "ref": "R-4B-1",
      "type": "R",
      "confidence": "read",
      "value": "22KOHM",
      "page": "1"
    },
    {
      "ref": "R-4B-2",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-5C-1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-5C-2",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-8A-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-8A-2",
      "type": "R",
      "confidence": "read",
      "value": "330OHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "8C/6",
      "part": "8C",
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
      "id": "8C/8",
      "part": "8C",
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
      "id": "14C/10",
      "part": "14C",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "14C/13",
      "part": "14C",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "14C/4",
      "part": "14C",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "14C/1",
      "part": "14C",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "19B/1",
      "part": "19B",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "7B/8",
      "part": "7B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "7B/3",
      "part": "7B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "7B/6",
      "part": "7B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "7B/11",
      "part": "7B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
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
        13,
        12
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
      "id": "13B/3",
      "part": "13B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "13B/8",
      "part": "13B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13B/6",
      "part": "13B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "13B/11",
      "part": "13B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "10A/11",
      "part": "10A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "10A/8",
      "part": "10A",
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
        12,
        13
      ],
      "output": 11,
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
      "id": "18A/11",
      "part": "18A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "18A/8",
      "part": "18A",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "18A/3",
      "part": "18A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "18A/6",
      "part": "18A",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16A/8",
      "part": "16A",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "16A/11",
      "part": "16A",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "16A/3",
      "part": "16A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "16A/6",
      "part": "16A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "14A/8",
      "part": "14A",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14A/11",
      "part": "14A",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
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
      "id": "14A/6",
      "part": "14A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12A/8",
      "part": "12A",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12A/11",
      "part": "12A",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "12A/6",
      "part": "12A",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12A/3",
      "part": "12A",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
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
      "id": "11C/8",
      "part": "11C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11C/6",
      "part": "11C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11C/10",
      "part": "11C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "11C/4",
      "part": "11C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "11C/2",
      "part": "11C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "8A/8",
      "part": "8A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8A/10",
      "part": "8A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "8A/12",
      "part": "8A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "8A/2",
      "part": "8A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "8A/6",
      "part": "8A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "PBUSY",
      "active": "high",
      "pins": [
        {
          "at": "8C.3",
          "confidence": "read"
        },
        {
          "at": "16B.8",
          "confidence": "read"
        },
        {
          "at": "11C.5",
          "confidence": "read"
        },
        {
          "at": "1B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FBY",
      "active": "high",
      "pins": [
        {
          "at": "8C.5",
          "confidence": "read"
        },
        {
          "at": "17C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "START",
      "active": "high",
      "pins": [
        {
          "at": "8C.4",
          "confidence": "read"
        },
        {
          "at": "17C.10",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "read"
        },
        {
          "at": "8C.11",
          "confidence": "read"
        },
        {
          "at": "11C.8",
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
          "at": "5C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GAMMA",
      "active": "high",
      "pins": [
        {
          "at": "5C.10",
          "confidence": "read"
        },
        {
          "at": "5C.11",
          "confidence": "read"
        },
        {
          "at": "17C.1",
          "confidence": "read"
        },
        {
          "at": "17C.13",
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
          "at": "5C.2",
          "confidence": "read"
        },
        {
          "at": "5C.3",
          "confidence": "read"
        },
        {
          "at": "2C.2",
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
          "at": "16B.6",
          "confidence": "read"
        },
        {
          "at": "4B.10",
          "confidence": "read"
        },
        {
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "1B.3",
          "confidence": "read"
        },
        {
          "at": "1B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_7",
      "active": "none",
      "pins": [
        {
          "at": "5C.7",
          "confidence": "read"
        },
        {
          "at": "R-5C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WCZ",
      "active": "high",
      "pins": [
        {
          "at": "14C.8",
          "confidence": "read"
        },
        {
          "at": "7B.5",
          "confidence": "read"
        },
        {
          "at": "14C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_12",
      "active": "none",
      "pins": [
        {
          "at": "5C.12",
          "confidence": "read"
        },
        {
          "at": "14C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14C_10",
      "active": "none",
      "pins": [
        {
          "at": "14C.10",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IRQ",
      "active": "high",
      "pins": [
        {
          "at": "5C.5",
          "confidence": "read"
        },
        {
          "at": "14C.12",
          "confidence": "inferred"
        },
        {
          "at": "7B.4",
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
          "at": "14C.11",
          "confidence": "read"
        },
        {
          "at": "8A.6",
          "confidence": "read"
        },
        {
          "at": "11C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14C_13",
      "active": "none",
      "pins": [
        {
          "at": "14C.13",
          "confidence": "read"
        },
        {
          "at": "17C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "17C.2",
          "confidence": "read"
        },
        {
          "at": "R-8A-2.2",
          "confidence": "read"
        },
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "16B.4",
          "confidence": "read"
        },
        {
          "at": "16B.5",
          "confidence": "read"
        },
        {
          "at": "C-8A-1.2",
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
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "P.92",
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
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "1B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRY",
      "active": "low",
      "printed": "DRY~",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "17C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BYR",
      "active": "high",
      "pins": [
        {
          "at": "17C.6",
          "confidence": "read"
        },
        {
          "at": "8C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FBY",
      "active": "low",
      "printed": "FBY~",
      "pins": [
        {
          "at": "17C.12",
          "confidence": "read"
        },
        {
          "at": "17C.8",
          "confidence": "read"
        },
        {
          "at": "6A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PICKL",
      "active": "high",
      "pins": [
        {
          "at": "17C.11",
          "confidence": "read"
        },
        {
          "at": "7B.1",
          "confidence": "read"
        },
        {
          "at": "2C.5",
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
          "at": "P.32",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TEST",
      "active": "high",
      "pins": [
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "7B.2",
          "confidence": "read"
        },
        {
          "at": "11C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7B_3",
      "active": "none",
      "pins": [
        {
          "at": "7B.3",
          "confidence": "read"
        },
        {
          "at": "7B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7B_8",
      "active": "none",
      "pins": [
        {
          "at": "7B.8",
          "confidence": "read"
        },
        {
          "at": "4B.1",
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
          "at": "C-4B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_15",
      "active": "none",
      "pins": [
        {
          "at": "4B.15",
          "confidence": "read"
        },
        {
          "at": "C-4B-1.2",
          "confidence": "read"
        },
        {
          "at": "R-4B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INIT",
      "active": "low",
      "printed": "INIT~",
      "pins": [
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "16B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INIT",
      "active": "high",
      "pins": [
        {
          "at": "4B.13",
          "confidence": "read"
        },
        {
          "at": "13B.2",
          "confidence": "read"
        },
        {
          "at": "13B.10",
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
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "R-8A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-8A-2.1",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READY",
      "active": "high",
      "pins": [
        {
          "at": "8A.8",
          "confidence": "read"
        },
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        },
        {
          "at": "16B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_11",
      "active": "none",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "8A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_10",
      "active": "none",
      "pins": [
        {
          "at": "8A.10",
          "confidence": "read"
        },
        {
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "6A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "NOPAP",
      "active": "high",
      "pins": [
        {
          "at": "6A.6",
          "confidence": "read"
        },
        {
          "at": "19B.3",
          "confidence": "read"
        },
        {
          "at": "13B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_13",
      "active": "none",
      "pins": [
        {
          "at": "P.57",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ONLIN",
      "active": "high",
      "pins": [
        {
          "at": "8A.12",
          "confidence": "read"
        },
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "6A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ONLIN",
      "active": "low",
      "printed": "ONLIN~",
      "pins": [
        {
          "at": "6A.4",
          "confidence": "read"
        },
        {
          "at": "19B.2",
          "confidence": "read"
        },
        {
          "at": "13B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PBUSY",
      "active": "low",
      "printed": "PBUSY~",
      "pins": [
        {
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "11C.6",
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
          "at": "5C.1",
          "confidence": "read"
        },
        {
          "at": "2C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_15",
      "active": "none",
      "pins": [
        {
          "at": "5C.15",
          "confidence": "read"
        },
        {
          "at": "R-5C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_13",
      "active": "none",
      "pins": [
        {
          "at": "5C.13",
          "confidence": "read"
        },
        {
          "at": "6A.9",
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
          "at": "6A.8",
          "confidence": "read"
        },
        {
          "at": "P.34",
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
      "name": "2C_13",
      "active": "none",
      "pins": [
        {
          "at": "2C.13",
          "confidence": "read"
        },
        {
          "at": "2C.9",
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
          "at": "C-2C-2.1",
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
          "at": "C-2C-2.2",
          "confidence": "read"
        },
        {
          "at": "R-2C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PICKL",
      "active": "low",
      "printed": "PICKL~",
      "pins": [
        {
          "at": "2C.12",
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
          "at": "P.30",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LCW",
      "active": "low",
      "printed": "LCW~",
      "pins": [
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LCW",
      "active": "high",
      "pins": [
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "12A.10",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        },
        {
          "at": "12A.5",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_5",
      "active": "none",
      "pins": [
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "C-8A-1.1",
          "confidence": "read"
        },
        {
          "at": "8A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7B_6",
      "active": "none",
      "pins": [
        {
          "at": "7B.6",
          "confidence": "read"
        },
        {
          "at": "4B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_7",
      "active": "none",
      "pins": [
        {
          "at": "4B.7",
          "confidence": "read"
        },
        {
          "at": "R-4B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FIN",
      "active": "high",
      "pins": [
        {
          "at": "4B.5",
          "confidence": "read"
        },
        {
          "at": "14C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCH",
      "active": "low",
      "printed": "MCH~",
      "pins": [
        {
          "at": "P.36",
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
          "at": "14A.9",
          "confidence": "read"
        },
        {
          "at": "14A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLEAR",
      "active": "low",
      "printed": "CLEAR~",
      "pins": [
        {
          "at": "14A.8",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PICLK",
      "active": "low",
      "printed": "PICLK~",
      "pins": [
        {
          "at": "14A.12",
          "confidence": "read"
        },
        {
          "at": "14A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PICLK",
      "active": "high",
      "pins": [
        {
          "at": "14A.11",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PARIN",
      "active": "high",
      "pins": [
        {
          "at": "14A.3",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB7",
      "active": "high",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "12A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RESET",
      "active": "low",
      "printed": "RESET~",
      "pins": [
        {
          "at": "12A.8",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB10",
      "active": "high",
      "pins": [
        {
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "12A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RFEED",
      "active": "low",
      "printed": "RFEED~",
      "pins": [
        {
          "at": "12A.11",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB11",
      "active": "high",
      "pins": [
        {
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "12A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REOTR",
      "active": "low",
      "printed": "REOTR~",
      "pins": [
        {
          "at": "12A.6",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB12",
      "active": "high",
      "pins": [
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RLTER",
      "active": "low",
      "printed": "RLTER~",
      "pins": [
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "P.61",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW0",
      "active": "high",
      "pins": [
        {
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "10A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_11",
      "active": "none",
      "pins": [
        {
          "at": "10A.11",
          "confidence": "read"
        },
        {
          "at": "18A.12",
          "confidence": "read"
        },
        {
          "at": "18A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN01",
      "active": "high",
      "pins": [
        {
          "at": "18A.11",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW1",
      "active": "high",
      "pins": [
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "10A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_8",
      "active": "none",
      "pins": [
        {
          "at": "10A.8",
          "confidence": "read"
        },
        {
          "at": "18A.9",
          "confidence": "read"
        },
        {
          "at": "18A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN02",
      "active": "high",
      "pins": [
        {
          "at": "18A.8",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW2",
      "active": "high",
      "pins": [
        {
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "10B.12",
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
      "name": "IN03",
      "active": "high",
      "pins": [
        {
          "at": "18A.3",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW3",
      "active": "high",
      "pins": [
        {
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "10B.9",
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
      "name": "IN04",
      "active": "high",
      "pins": [
        {
          "at": "18A.6",
          "confidence": "read"
        },
        {
          "at": "P.89",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW4",
      "active": "high",
      "pins": [
        {
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "10B.4",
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
          "at": "16A.9",
          "confidence": "read"
        },
        {
          "at": "16A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN05",
      "active": "high",
      "pins": [
        {
          "at": "16A.8",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW5",
      "active": "high",
      "pins": [
        {
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_3",
      "active": "none",
      "pins": [
        {
          "at": "10B.3",
          "confidence": "read"
        },
        {
          "at": "16A.12",
          "confidence": "read"
        },
        {
          "at": "16A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN06",
      "active": "high",
      "pins": [
        {
          "at": "16A.11",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW6",
      "active": "high",
      "pins": [
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "10A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_3",
      "active": "none",
      "pins": [
        {
          "at": "10A.3",
          "confidence": "read"
        },
        {
          "at": "16A.1",
          "confidence": "read"
        },
        {
          "at": "16A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN07",
      "active": "high",
      "pins": [
        {
          "at": "16A.3",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW7",
      "active": "high",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "10A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_6",
      "active": "none",
      "pins": [
        {
          "at": "10A.6",
          "confidence": "read"
        },
        {
          "at": "16A.4",
          "confidence": "read"
        },
        {
          "at": "16A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IN08",
      "active": "high",
      "pins": [
        {
          "at": "16A.6",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DATAE",
      "active": "high",
      "pins": [
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "11C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_2",
      "active": "none",
      "pins": [
        {
          "at": "11C.2",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        },
        {
          "at": "10A.10",
          "confidence": "read"
        },
        {
          "at": "10B.13",
          "confidence": "read"
        },
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "10B.5",
          "confidence": "read"
        },
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        },
        {
          "at": "10A.5",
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
          "at": "16B.12",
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
          "at": "16B.13",
          "confidence": "read"
        },
        {
          "at": "11C.4",
          "confidence": "read"
        },
        {
          "at": "13B.13",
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
          "at": "16B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPL",
      "active": "high",
      "pins": [
        {
          "at": "14C.6",
          "confidence": "read"
        },
        {
          "at": "1B.5",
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
          "at": "14C.4",
          "confidence": "read"
        },
        {
          "at": "P.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M3",
      "active": "high",
      "pins": [
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "11C.11",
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
          "at": "11C.10",
          "confidence": "read"
        },
        {
          "at": "14C.3",
          "confidence": "read"
        },
        {
          "at": "1B.10",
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
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "14C.2",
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
          "at": "19B.1",
          "confidence": "read"
        },
        {
          "at": "P.35",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M1",
      "active": "high",
      "pins": [
        {
          "at": "P.19",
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
      "name": "SPP",
      "active": "low",
      "printed": "SPP~",
      "pins": [
        {
          "at": "3A.3",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M0",
      "active": "high",
      "pins": [
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "7B.12",
          "confidence": "read"
        },
        {
          "at": "7B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7B_11",
      "active": "none",
      "pins": [
        {
          "at": "7B.11",
          "confidence": "read"
        },
        {
          "at": "14A.4",
          "confidence": "read"
        },
        {
          "at": "14A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PRINT",
      "active": "high",
      "pins": [
        {
          "at": "14A.6",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_14",
      "active": "none",
      "pins": [
        {
          "at": "1B.14",
          "confidence": "read"
        },
        {
          "at": "C-1B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_15",
      "active": "none",
      "pins": [
        {
          "at": "1B.15",
          "confidence": "read"
        },
        {
          "at": "C-1B-1.2",
          "confidence": "read"
        },
        {
          "at": "R-1B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_13",
      "active": "none",
      "pins": [
        {
          "at": "1B.13",
          "confidence": "read"
        },
        {
          "at": "1B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_7",
      "active": "none",
      "pins": [
        {
          "at": "1B.7",
          "confidence": "read"
        },
        {
          "at": "R-1B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_3",
      "active": "none",
      "pins": [
        {
          "at": "13B.3",
          "confidence": "read"
        },
        {
          "at": "13B.4",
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
          "at": "13B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_6",
      "active": "none",
      "pins": [
        {
          "at": "13B.6",
          "confidence": "read"
        },
        {
          "at": "13B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BRBUSY",
      "active": "low",
      "printed": "BRBUSY~",
      "pins": [
        {
          "at": "13B.11",
          "confidence": "read"
        },
        {
          "at": "P.28",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1102",
    "partNumber": "322328",
    "title": "Matrix Printer/Plotter, Versatec Control",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Versatec Matrix Printer/Plotter interface/controller.",
    "printVersion": "A",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "A",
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322328.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322328.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322328.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322328.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322328.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322328.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322328.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322328.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322328.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322328.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322328.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322328.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1102-versatec-control-matrix-printer-plotter-files/sources/4A02-p117.png",
      "title": "4A02 VERSATEC CONTROL MATRIX PRINTER/PLOTTER (book page 117)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 117,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "VERSATEC CONTROL MATRIX PRINTER/PLOTTER",
      "source": 1,
      "sheetNumber": "4A02"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1198,
      "y": 297,
      "width": 93,
      "height": 179,
      "kind": "chip",
      "ref": "17C",
      "by": "tool",
      "score": 0.596
    },
    {
      "source": 1,
      "x": 1616,
      "y": 302,
      "width": 92,
      "height": 178,
      "kind": "chip",
      "ref": "17C",
      "by": "tool",
      "score": 0.425
    },
    {
      "source": 1,
      "x": 803,
      "y": 1000,
      "width": 91,
      "height": 177,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0.453
    },
    {
      "source": 1,
      "x": 537,
      "y": 996,
      "width": 92,
      "height": 179,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1506,
      "y": 2090,
      "width": 93,
      "height": 181,
      "kind": "chip",
      "ref": "1B",
      "by": "tool",
      "score": 0.32
    },
    {
      "source": 1,
      "x": 1237,
      "y": 2090,
      "width": 92,
      "height": 179,
      "kind": "chip",
      "ref": "1B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 542,
      "y": 643,
      "width": 92,
      "height": 181,
      "kind": "chip",
      "ref": "5C",
      "by": "tool",
      "score": 0.316
    },
    {
      "source": 1,
      "x": 546,
      "y": 291,
      "width": 93,
      "height": 180,
      "kind": "chip",
      "ref": "5C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2162,
      "y": 1566,
      "width": 56,
      "height": 66,
      "kind": "gate",
      "ref": "3A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.69
    },
    {
      "source": 1,
      "x": 3096,
      "y": 1092,
      "width": 56,
      "height": 62,
      "kind": "gate",
      "ref": "14A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.538
    },
    {
      "source": 1,
      "x": 3107,
      "y": 944,
      "width": 44,
      "height": 64,
      "kind": "gate",
      "ref": "14A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.685
    },
    {
      "source": 1,
      "x": 3112,
      "y": 797,
      "width": 43,
      "height": 63,
      "kind": "gate",
      "ref": "14A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.596
    },
    {
      "source": 1,
      "x": 2160,
      "y": 1775,
      "width": 46,
      "height": 61,
      "kind": "gate",
      "ref": "14A",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.607
    },
    {
      "source": 1,
      "x": 1875,
      "y": 922,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "ref": "7B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.386
    },
    {
      "source": 1,
      "x": 1791,
      "y": 582,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "ref": "7B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.4
    },
    {
      "source": 1,
      "x": 2014,
      "y": 1770,
      "width": 31,
      "height": 64,
      "kind": "gate",
      "ref": "7B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.526
    },
    {
      "source": 1,
      "x": 1912,
      "y": 509,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "ref": "7B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.614
    },
    {
      "source": 1,
      "x": 526,
      "y": 1816,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "ref": "10B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.427
    },
    {
      "source": 1,
      "x": 528,
      "y": 1699,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "10B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.36
    },
    {
      "source": 1,
      "x": 530,
      "y": 1583,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "ref": "10B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.511
    },
    {
      "source": 1,
      "x": 525,
      "y": 1936,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "ref": "10B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.63
    },
    {
      "source": 1,
      "x": 667,
      "y": 2154,
      "width": 50,
      "height": 66,
      "kind": "gate",
      "ref": "16A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.558
    },
    {
      "source": 1,
      "x": 672,
      "y": 1922,
      "width": 48,
      "height": 63,
      "kind": "gate",
      "ref": "16A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.585
    },
    {
      "source": 1,
      "x": 675,
      "y": 1805,
      "width": 44,
      "height": 63,
      "kind": "gate",
      "ref": "16A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.396
    },
    {
      "source": 1,
      "x": 674,
      "y": 2040,
      "width": 44,
      "height": 60,
      "kind": "gate",
      "ref": "16A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.469
    },
    {
      "source": 1,
      "x": 3101,
      "y": 1385,
      "width": 48,
      "height": 61,
      "kind": "gate",
      "ref": "12A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.58
    },
    {
      "source": 1,
      "x": 3104,
      "y": 1241,
      "width": 48,
      "height": 62,
      "kind": "gate",
      "ref": "12A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.429
    },
    {
      "source": 1,
      "x": 3102,
      "y": 1533,
      "width": 45,
      "height": 60,
      "kind": "gate",
      "ref": "12A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.476
    },
    {
      "source": 1,
      "x": 3101,
      "y": 1677,
      "width": 45,
      "height": 61,
      "kind": "gate",
      "ref": "12A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.514
    },
    {
      "source": 1,
      "x": 395,
      "y": 743,
      "width": 31,
      "height": 92,
      "kind": "gate",
      "ref": "8C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.325
    },
    {
      "source": 1,
      "x": 426,
      "y": 451,
      "width": 33,
      "height": 91,
      "kind": "gate",
      "ref": "8C",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 679,
      "y": 1454,
      "width": 46,
      "height": 62,
      "kind": "gate",
      "ref": "18A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.465
    },
    {
      "source": 1,
      "x": 676,
      "y": 1688,
      "width": 46,
      "height": 62,
      "kind": "gate",
      "ref": "18A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.502
    },
    {
      "source": 1,
      "x": 677,
      "y": 1571,
      "width": 47,
      "height": 62,
      "kind": "gate",
      "ref": "18A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.582
    },
    {
      "source": 1,
      "x": 681,
      "y": 1343,
      "width": 48,
      "height": 52,
      "kind": "gate",
      "ref": "18A",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.443
    },
    {
      "source": 1,
      "x": 525,
      "y": 2051,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "10A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.325
    },
    {
      "source": 1,
      "x": 525,
      "y": 2169,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "ref": "10A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.361
    },
    {
      "source": 1,
      "x": 534,
      "y": 1347,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "10A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.5
    },
    {
      "source": 1,
      "x": 532,
      "y": 1463,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "10A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.317
    },
    {
      "source": 1,
      "x": 1193,
      "y": 665,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "16B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.329
    },
    {
      "source": 1,
      "x": 1185,
      "y": 1471,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "16B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.331
    },
    {
      "source": 1,
      "x": 1305,
      "y": 1415,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "ref": "16B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.424
    },
    {
      "source": 1,
      "x": 1426,
      "y": 1357,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "ref": "16B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.595
    },
    {
      "source": 1,
      "x": 2008,
      "y": 2097,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "ref": "13B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.317
    },
    {
      "source": 1,
      "x": 2009,
      "y": 1978,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "13B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.537
    },
    {
      "source": 1,
      "x": 2302,
      "y": 2054,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "ref": "13B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.31
    },
    {
      "source": 1,
      "x": 2156,
      "y": 2037,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "ref": "13B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.594
    },
    {
      "source": 1,
      "x": 754,
      "y": 278,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "14C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.767
    },
    {
      "source": 1,
      "x": 1420,
      "y": 1707,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "14C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.602
    },
    {
      "source": 1,
      "x": 1141,
      "y": 206,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "14C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.629
    },
    {
      "source": 1,
      "x": 1422,
      "y": 1531,
      "width": 37,
      "height": 66,
      "kind": "gate",
      "ref": "14C",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.678
    },
    {
      "source": 1,
      "x": 2164,
      "y": 1362,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "19B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.682
    },
    {
      "source": 1,
      "x": 2029,
      "y": 303,
      "width": 92,
      "height": 181,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2023,
      "y": 803,
      "width": 91,
      "height": 179,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 117,
        "sheetNumber": "4A02",
        "revision": "1102",
        "title": "VERSATEC CONTROL MATRIX PRINTER/PLOTTER",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322328-1.jpg",
        "catalogueFile": "322328/322328-Component Side - PCB Version A old.jpg",
        "side": "component",
        "version": "A",
        "variant": "old",
        "caption": "Component side, PCB version A, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322328-2.jpg",
        "catalogueFile": "322328/322328-Solder Side - PCB Version A old.jpg",
        "side": "solder",
        "version": "A",
        "variant": "old",
        "caption": "Solder side, PCB version A, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322328-3.jpg",
        "catalogueFile": "322328/322328-Component Side - PCB Version A new.jpg",
        "side": "component",
        "version": "A",
        "variant": "new",
        "caption": "Component side, PCB version A, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322328-4.jpg",
        "catalogueFile": "322328/322328-Solder Side - PCB Version A new.jpg",
        "side": "solder",
        "version": "A",
        "variant": "new",
        "caption": "Solder side, PCB version A, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322328.html",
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
      "x": 1198,
      "y": 297,
      "width": 93,
      "height": 179,
      "kind": "chip",
      "code": "17C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.596,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual flip-flop; no type written, typed from the parts list (1 pk 7474)",
      "found": {
        "x": 1207,
        "y": 238,
        "width": 87,
        "height": 297
      }
    },
    {
      "source": 1,
      "x": 1616,
      "y": 302,
      "width": 92,
      "height": 178,
      "kind": "chip",
      "code": "17C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.425,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual flip-flop; no type written, typed from the parts list (1 pk 7474)",
      "found": {
        "x": 1619,
        "y": 279,
        "width": 94,
        "height": 246
      }
    },
    {
      "source": 1,
      "x": 803,
      "y": 1000,
      "width": 91,
      "height": 177,
      "kind": "chip",
      "code": "2C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.453,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual one-shot; no type written, typed from the parts list (4 pk 74123 for 5C, 2C, 4B and 1B)",
      "found": {
        "x": 808,
        "y": 966,
        "width": 84,
        "height": 249
      }
    },
    {
      "source": 1,
      "x": 1506,
      "y": 2090,
      "width": 93,
      "height": 181,
      "kind": "chip",
      "code": "1B",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.32,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual one-shot; no type written, typed from the parts list (4 pk 74123 for 5C, 2C, 4B and 1B)",
      "found": {
        "x": 1510,
        "y": 2071,
        "width": 88,
        "height": 214
      }
    },
    {
      "source": 1,
      "x": 542,
      "y": 643,
      "width": 92,
      "height": 181,
      "kind": "chip",
      "code": "5C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual one-shot; no type written, typed from the parts list (4 pk 74123 for 5C, 2C, 4B and 1B)",
      "found": {
        "x": 547,
        "y": 632,
        "width": 84,
        "height": 197
      }
    },
    {
      "source": 1,
      "x": 1508,
      "y": 2092,
      "width": 91,
      "height": 204,
      "kind": "gate",
      "gate": "other",
      "code": "1B",
      "type": "74123",
      "readBy": "carried from chip box 4 at 1B, settled by a person",
      "score": 0.353,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a half of one-shot 1B found as a gate; it has its own chip box"
    },
    {
      "source": 1,
      "x": 546,
      "y": 639,
      "width": 88,
      "height": 199,
      "kind": "gate",
      "gate": "other",
      "code": "5C",
      "type": "74123",
      "readBy": "carried from chip box 5 at 5C, settled by a person",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a half of one-shot 5C found as a gate; it has its own chip box"
    },
    {
      "source": 1,
      "x": 2162,
      "y": 1566,
      "width": 56,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.69,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (5 pk 7437 for 18A, 16A, 14A, 12A and 3A)",
      "found": {
        "x": 2158,
        "y": 1557,
        "width": 54,
        "height": 81
      }
    },
    {
      "source": 1,
      "x": 3096,
      "y": 1092,
      "width": 56,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "14A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.538,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (5 pk 7437 for 18A, 16A, 14A, 12A and 3A)",
      "found": {
        "x": 3099,
        "y": 1088,
        "width": 57,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 1875,
      "y": 922,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "7B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (5 pk 7400 for 16B, 7B, 10A, 10B and 13B)",
      "found": {
        "x": 1860,
        "y": 888,
        "width": 54,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 526,
      "y": 1816,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.427,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (5 pk 7400 for 16B, 7B, 10A, 10B and 13B)",
      "found": {
        "x": 515,
        "y": 1781,
        "width": 47,
        "height": 83
      }
    },
    {
      "source": 1,
      "x": 667,
      "y": 2154,
      "width": 50,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "16A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.558,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (5 pk 7437 for 18A, 16A, 14A, 12A and 3A)",
      "found": {
        "x": 666,
        "y": 2151,
        "width": 50,
        "height": 78
      }
    },
    {
      "source": 1,
      "x": 672,
      "y": 1922,
      "width": 48,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "16A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.585,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (5 pk 7437 for 18A, 16A, 14A, 12A and 3A)",
      "found": {
        "x": 669,
        "y": 1918,
        "width": 51,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 3101,
      "y": 1385,
      "width": 48,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.58,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (5 pk 7437 for 18A, 16A, 14A, 12A and 3A)",
      "found": {
        "x": 3097,
        "y": 1383,
        "width": 53,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 675,
      "y": 1805,
      "width": 44,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "16A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.396,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (5 pk 7437 for 18A, 16A, 14A, 12A and 3A)",
      "found": {
        "x": 671,
        "y": 1796,
        "width": 48,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 3081,
      "y": 597,
      "width": 44,
      "height": 82,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.341,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over a pin number beside inverter 6A"
    },
    {
      "source": 1,
      "x": 3107,
      "y": 944,
      "width": 44,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "14A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.685,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (5 pk 7437 for 18A, 16A, 14A, 12A and 3A)",
      "found": {
        "x": 3105,
        "y": 939,
        "width": 46,
        "height": 78
      }
    },
    {
      "source": 1,
      "x": 1989,
      "y": 1145,
      "width": 43,
      "height": 83,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "score": 0.349,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over a pin number beside inverter 8A"
    },
    {
      "source": 1,
      "x": 2936,
      "y": 303,
      "width": 45,
      "height": 79,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "score": 0.424,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over a pin number beside inverter 8A"
    },
    {
      "source": 1,
      "x": 1791,
      "y": 582,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "7B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.4,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (5 pk 7400 for 16B, 7B, 10A, 10B and 13B)",
      "found": {
        "x": 1780,
        "y": 549,
        "width": 47,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 3104,
      "y": 1241,
      "width": 48,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.429,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (5 pk 7437 for 18A, 16A, 14A, 12A and 3A)",
      "found": {
        "x": 3101,
        "y": 1241,
        "width": 52,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 3112,
      "y": 797,
      "width": 43,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "14A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.596,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (5 pk 7437 for 18A, 16A, 14A, 12A and 3A)",
      "found": {
        "x": 3109,
        "y": 792,
        "width": 44,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 395,
      "y": 743,
      "width": 31,
      "height": 92,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.325,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; no type at the symbol, typed from the parts list (1 pk 7410)",
      "found": {
        "x": 378,
        "y": 761,
        "width": 49,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 679,
      "y": 1454,
      "width": 46,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.465,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (5 pk 7437 for 18A, 16A, 14A, 12A and 3A)",
      "found": {
        "x": 679,
        "y": 1451,
        "width": 46,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 2160,
      "y": 1775,
      "width": 46,
      "height": 61,
      "kind": "gate",
      "gate": "and",
      "code": "14A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.607,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (5 pk 7437 for 18A, 16A, 14A, 12A and 3A)",
      "found": {
        "x": 2157,
        "y": 1773,
        "width": 49,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 525,
      "y": 2051,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.325,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (5 pk 7400 for 16B, 7B, 10A, 10B and 13B)",
      "found": {
        "x": 516,
        "y": 2021,
        "width": 44,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 676,
      "y": 1688,
      "width": 46,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.502,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (5 pk 7437 for 18A, 16A, 14A, 12A and 3A)",
      "found": {
        "x": 675,
        "y": 1687,
        "width": 46,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 528,
      "y": 1699,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.36,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (5 pk 7400 for 16B, 7B, 10A, 10B and 13B)",
      "found": {
        "x": 520,
        "y": 1671,
        "width": 44,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1419,
      "y": 1885,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "11C",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 2 pk 7404 and 1 pk 7414 for the three inverter packs 6A, 8A and 11C and does not say which is which, type left empty",
      "found": {
        "x": 1395,
        "y": 1866,
        "width": 47,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 3102,
      "y": 1533,
      "width": 45,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.476,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (5 pk 7437 for 18A, 16A, 14A, 12A and 3A)",
      "found": {
        "x": 3100,
        "y": 1527,
        "width": 44,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 1193,
      "y": 665,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "16B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (5 pk 7400 for 16B, 7B, 10A, 10B and 13B)",
      "found": {
        "x": 1185,
        "y": 639,
        "width": 43,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 2014,
      "y": 1770,
      "width": 31,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "7B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.526,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (5 pk 7400 for 16B, 7B, 10A, 10B and 13B)",
      "found": {
        "x": 2012,
        "y": 1762,
        "width": 37,
        "height": 81
      }
    },
    {
      "source": 1,
      "x": 677,
      "y": 1571,
      "width": 47,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "18A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.582,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (5 pk 7437 for 18A, 16A, 14A, 12A and 3A)",
      "found": {
        "x": 677,
        "y": 1566,
        "width": 42,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 525,
      "y": 2169,
      "width": 32,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.361,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (5 pk 7400 for 16B, 7B, 10A, 10B and 13B)",
      "found": {
        "x": 518,
        "y": 2143,
        "width": 42,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 674,
      "y": 2040,
      "width": 44,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "16A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.469,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (5 pk 7437 for 18A, 16A, 14A, 12A and 3A)",
      "found": {
        "x": 674,
        "y": 2034,
        "width": 41,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 2008,
      "y": 2097,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "13B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (5 pk 7400 for 16B, 7B, 10A, 10B and 13B)",
      "found": {
        "x": 1997,
        "y": 2073,
        "width": 50,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1185,
      "y": 1471,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "16B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (5 pk 7400 for 16B, 7B, 10A, 10B and 13B)",
      "found": {
        "x": 1175,
        "y": 1448,
        "width": 48,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2167,
      "y": 1157,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "11C",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 2 pk 7404 and 1 pk 7414 for the three inverter packs 6A, 8A and 11C and does not say which is which, type left empty",
      "found": {
        "x": 2165,
        "y": 1141,
        "width": 41,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 534,
      "y": 1347,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.5,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (5 pk 7400 for 16B, 7B, 10A, 10B and 13B)",
      "found": {
        "x": 532,
        "y": 1341,
        "width": 36,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 681,
      "y": 1343,
      "width": 48,
      "height": 52,
      "kind": "gate",
      "gate": "and",
      "code": "18A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.443,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (5 pk 7437 for 18A, 16A, 14A, 12A and 3A)",
      "found": {
        "x": 680,
        "y": 1345,
        "width": 50,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2941,
      "y": 453,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "score": 0.389,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over a pin number beside inverter 8A"
    },
    {
      "source": 1,
      "x": 3101,
      "y": 1677,
      "width": 45,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.514,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "driver gate drawn with a pointed output side; no type at the symbol, typed from the parts list (5 pk 7437 for 18A, 16A, 14A, 12A and 3A)",
      "found": {
        "x": 3098,
        "y": 1690,
        "width": 48,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 2963,
      "y": 606,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "score": 0.46,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 2 pk 7404 and 1 pk 7414 for the three inverter packs 6A, 8A and 11C and does not say which is which, type left empty; 8A is drawn with a bar over its code",
      "found": {
        "x": 2965,
        "y": 606,
        "width": 35,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2021,
      "y": 1157,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "score": 0.403,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 2 pk 7404 and 1 pk 7414 for the three inverter packs 6A, 8A and 11C and does not say which is which, type left empty; 8A is drawn with a bar over its code",
      "found": {
        "x": 2022,
        "y": 1161,
        "width": 39,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 532,
      "y": 1463,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (5 pk 7400 for 16B, 7B, 10A, 10B and 13B)",
      "found": {
        "x": 527,
        "y": 1445,
        "width": 38,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 956,
      "y": 1064,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.489,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 2 pk 7404 and 1 pk 7414 for the three inverter packs 6A, 8A and 11C and does not say which is which, type left empty",
      "found": {
        "x": 959,
        "y": 1069,
        "width": 38,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2968,
      "y": 312,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "score": 0.453,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 2 pk 7404 and 1 pk 7414 for the three inverter packs 6A, 8A and 11C and does not say which is which, type left empty; 8A is drawn with a bar over its code",
      "found": {
        "x": 2969,
        "y": 313,
        "width": 36,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 3113,
      "y": 461,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.606,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 2 pk 7404 and 1 pk 7414 for the three inverter packs 6A, 8A and 11C and does not say which is which, type left empty",
      "found": {
        "x": 3114,
        "y": 464,
        "width": 39,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 754,
      "y": 278,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "14C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.767,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol, typed from the parts list (2 pk 7402 for 14C and 19B)",
      "found": {
        "x": 754,
        "y": 278,
        "width": 32,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2965,
      "y": 460,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "score": 0.451,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 2 pk 7404 and 1 pk 7414 for the three inverter packs 6A, 8A and 11C and does not say which is which, type left empty; 8A is drawn with a bar over its code",
      "found": {
        "x": 2967,
        "y": 463,
        "width": 38,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1546,
      "y": 1358,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "11C",
      "score": 0.545,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 2 pk 7404 and 1 pk 7414 for the three inverter packs 6A, 8A and 11C and does not say which is which, type left empty",
      "found": {
        "x": 1548,
        "y": 1361,
        "width": 36,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 530,
      "y": 1583,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.511,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (5 pk 7400 for 16B, 7B, 10A, 10B and 13B)",
      "found": {
        "x": 533,
        "y": 1582,
        "width": 32,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1912,
      "y": 509,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "7B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.614,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (5 pk 7400 for 16B, 7B, 10A, 10B and 13B)",
      "found": {
        "x": 1914,
        "y": 508,
        "width": 31,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2009,
      "y": 1978,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "13B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.537,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (5 pk 7400 for 16B, 7B, 10A, 10B and 13B)",
      "found": {
        "x": 2012,
        "y": 1979,
        "width": 34,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 718,
      "y": 763,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.623,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 2 pk 7404 and 1 pk 7414 for the three inverter packs 6A, 8A and 11C and does not say which is which, type left empty",
      "found": {
        "x": 720,
        "y": 766,
        "width": 35,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1550,
      "y": 976,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "score": 0.531,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 2 pk 7404 and 1 pk 7414 for the three inverter packs 6A, 8A and 11C and does not say which is which, type left empty; 8A is drawn with a bar over its code",
      "found": {
        "x": 1553,
        "y": 978,
        "width": 35,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2302,
      "y": 2054,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "13B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (5 pk 7400 for 16B, 7B, 10A, 10B and 13B)",
      "found": {
        "x": 2297,
        "y": 2039,
        "width": 36,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1548,
      "y": 1152,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.521,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 2 pk 7404 and 1 pk 7414 for the three inverter packs 6A, 8A and 11C and does not say which is which, type left empty",
      "found": {
        "x": 1550,
        "y": 1157,
        "width": 38,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2164,
      "y": 1362,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "19B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.682,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol, typed from the parts list (2 pk 7402 for 14C and 19B)",
      "found": {
        "x": 2167,
        "y": 1362,
        "width": 30,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2156,
      "y": 2037,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "13B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.594,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (5 pk 7400 for 16B, 7B, 10A, 10B and 13B)",
      "found": {
        "x": 2159,
        "y": 2038,
        "width": 30,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 525,
      "y": 1936,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "10B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.63,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (5 pk 7400 for 16B, 7B, 10A, 10B and 13B)",
      "found": {
        "x": 529,
        "y": 1937,
        "width": 33,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2961,
      "y": 813,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.583,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 2 pk 7404 and 1 pk 7414 for the three inverter packs 6A, 8A and 11C and does not say which is which, type left empty",
      "found": {
        "x": 2962,
        "y": 818,
        "width": 39,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 3111,
      "y": 607,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.529,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 2 pk 7404 and 1 pk 7414 for the three inverter packs 6A, 8A and 11C and does not say which is which, type left empty",
      "found": {
        "x": 3113,
        "y": 611,
        "width": 34,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1302,
      "y": 1693,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "11C",
      "score": 0.641,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 2 pk 7404 and 1 pk 7414 for the three inverter packs 6A, 8A and 11C and does not say which is which, type left empty",
      "found": {
        "x": 1304,
        "y": 1697,
        "width": 36,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1420,
      "y": 1707,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "14C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.602,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol, typed from the parts list (2 pk 7402 for 14C and 19B)",
      "found": {
        "x": 1425,
        "y": 1712,
        "width": 31,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1141,
      "y": 206,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "14C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.629,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol, typed from the parts list (2 pk 7402 for 14C and 19B)",
      "found": {
        "x": 1144,
        "y": 210,
        "width": 29,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1422,
      "y": 1531,
      "width": 37,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "14C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.678,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; no type at the symbol, typed from the parts list (2 pk 7402 for 14C and 19B)",
      "found": {
        "x": 1427,
        "y": 1534,
        "width": 29,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 406,
      "y": 2259,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "11C",
      "score": 0.611,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; the parts list has 2 pk 7404 and 1 pk 7414 for the three inverter packs 6A, 8A and 11C and does not say which is which, type left empty",
      "found": {
        "x": 408,
        "y": 2264,
        "width": 35,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1305,
      "y": 1415,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "16B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.424,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (5 pk 7400 for 16B, 7B, 10A, 10B and 13B)",
      "found": {
        "x": 1306,
        "y": 1419,
        "width": 33,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1426,
      "y": 1357,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "16B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.595,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (5 pk 7400 for 16B, 7B, 10A, 10B and 13B)",
      "found": {
        "x": 1431,
        "y": 1360,
        "width": 29,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1398,
      "y": 1725,
      "width": 24,
      "height": 33,
      "kind": "gate",
      "gate": "nor",
      "code": "4C",
      "score": 0.578,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over a pin number beside NOR gate 14C"
    },
    {
      "source": 1,
      "x": 546,
      "y": 291,
      "width": 93,
      "height": 180,
      "kind": "chip",
      "code": "5C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of the dual one-shot; no type written, typed from the parts list (4 pk 74123 for 5C, 2C, 4B and 1B)"
    },
    {
      "source": 1,
      "x": 537,
      "y": 996,
      "width": 92,
      "height": 179,
      "kind": "chip",
      "code": "2C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of the dual one-shot; no type written, typed from the parts list (4 pk 74123 for 5C, 2C, 4B and 1B)"
    },
    {
      "source": 1,
      "x": 2029,
      "y": 303,
      "width": 92,
      "height": 181,
      "kind": "chip",
      "code": "4B",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of the dual one-shot; no type written, typed from the parts list (4 pk 74123 for 5C, 2C, 4B and 1B)"
    },
    {
      "source": 1,
      "x": 2023,
      "y": 803,
      "width": 91,
      "height": 179,
      "kind": "chip",
      "code": "4B",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of the dual one-shot; no type written, typed from the parts list (4 pk 74123 for 5C, 2C, 4B and 1B)"
    },
    {
      "source": 1,
      "x": 1237,
      "y": 2090,
      "width": 92,
      "height": 179,
      "kind": "chip",
      "code": "1B",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of the dual one-shot; no type written, typed from the parts list (4 pk 74123 for 5C, 2C, 4B and 1B)"
    },
    {
      "source": 1,
      "x": 426,
      "y": 451,
      "width": 33,
      "height": 91,
      "kind": "gate",
      "code": "8C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; no type at the symbol, typed from the parts list (1 pk 7410)"
    }
  ]
}
