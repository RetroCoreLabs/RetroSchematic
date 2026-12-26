{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 7,
    "modified": "2026-12-26T00:12:59Z"
  },
  "sheet": {
    "id": "2A17",
    "title": "DRUM TIMING",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 21
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Chip types in boxes: 7476 is written in the top and the bottom box of the column of eight flip-flop boxes (CC0 at 7A, CC7 at 5A); the six boxes between carry a position only (7A, 7B, 7B, 5B, 5B, 5A) and the pin numbers of all eight fit the two halves of a 7476. 123 is written in a corner of all eight one-shot boxes (74123). 74107 is written in the boxes of 13A and 13B, 7474 in both boxes of 9B.\nsheet 1: Gate types: this page has no parts list and no type at any gate symbol. The types are worked out from the symbol shape and the printed pin numbers against the catalogue: 3A eight inputs 1,2,3,4,5,6,11,12 to 8 = 7430; 7C four inputs 9,10,12,13>8 and 1,2,4,5>6 in a box whose top edge runs on to the right and bottom edge to the left (Schmitt mark) = 7413; 17B two-input boxes with the same mark, 1,2>3 4,5>6 9,10>8 12,13>11 = 74132; 5C box with a cross and a triangle, 1,2>3 4,5>6 9,10>8 12,13>11 = 7432; 11A two AND parts and a cross, 2,3,4,5>6 and 1,13,9,10>8 = 7451; 3C, 11C, 15A plain two-input boxes 1,2>3 4,5>6 9,10>8 12,13>11 = 7400; 3B, 9A one-input boxes with a triangle, 1>2 3>4 5>6 9>8 11>10 13>12 = 7404. All ten are on the inferred line.\nsheet 1: OPEN (type): the plain boxes 3C, 11C, 15A fit every two-input NAND with this pinout (7400, 7403, 7437, 7438), the inverters 3B, 9A every inverter with this pinout (7404, 7405, 7406, 7416), and 11A fits 7450 as well as 7451. Nothing on the page tells them apart; 7400, 7404 and 7451 are the types the card file's checked boxes carry. To be settled from the board photo.\nsheet 1: 5D, 19D, 17D, 15D: each is a resistor symbol with an arrow through it and the text 0-50k, with a board position printed above it instead of an R name. Drawn with two ends only (one to the 4.7k resistor, one to the supply bar). Written as 50KOHM because the reading format has no variable resistor type; pin 1 = the end at the 4.7k resistor, pin 2 = the end at the bar.\nsheet 1: R-13A-1 (1k, Vcc to VB) and R-7C-1 (120 ohm, at circle 79) have no name printed; they are named after the nearest chip position on the page, which says nothing about where they sit on the board.\nsheet 1: Resistors and capacitors: pin 1 is the end at the signal or chip pin, pin 2 the end at the supply, ground or the next part in the chain, except R-13A-1 (pin 1 = Vcc) and R5, C1, C2, C3 (pins as in their nets). No pin numbers are printed for any of them.\nsheet 1: Test points as printed: Testpunkt 1 (TP1), Testpunkt 2 (TP2), Testpunkt 3 with (C53) under it (TP3), Testpunkt 4 with (Q53) above it (TP4), Testp.5(D53) (TP5).\nsheet 1: There is no C4 on the page (C1, C2, C3, C5 only) and no R with a number above 13.\nsheet 1: 11A: the upper AND part of the gate to pin 6 has pins 4 and 5, the lower 2 and 3; of the gate to pin 8 the upper has 10 and 9, the lower 13 and 1.\nsheet 1: VB: at the top right a 1k resistor runs from a bar marked Vcc to a diamond marked VB. Every preset, clear, J, K or B input held high on this page ends at the text VB. Vcc is written as +5V.\nsheet 1: CC column: the clear rail (CLEAR CC~ from circle 42) runs down the right side of the boxes with a dot at the branch to each top pin (8 or 3) and ends at CC7 pin 8; it crosses every output wire (10, 11, 14, 15) with no dot. The count rail (COUNT CC from circle 43) runs down the left side with a dot at each branch to pin 6 or 1 and ends at CC7 pin 6.\nsheet 1: CC column: at every box the J and K pins (12 and 9, or 16 and 4) are joined by a bracket whose lower end has a dot on the DW wire. The clock wire (pin 6 or 1) crosses that bracket; the crossing shows only the small blob of two crossing lines, much smaller than the dots on the page, so it is read as not joined. The DW wires and the PRE~ wire from circle 32 cross the count rail with no dot.\nsheet 1: PRE~: circle 32 to 7A pin 7 (CC0) with a diamond after it; the same name is printed at 7B pin 2 (CC2) and 5B pin 7 (CC5). The other five preset pins go to VB.\nsheet 1: DW7: the wire from circle 41 has a diamond; the name DW7 with digit 1 is printed again at 13B pin 1 and at 15A pin 9.\nsheet 1: SB9~ at circle 28 has the text (READ PAR.ERR.) under it.\nsheet 1: TEST / M15: circle 22 is printed TEST with digit 1; the same wire carries a diamond named M15 with digit 1, and its inverse from 9A pin 10 is named M15 with digit 0. Every pin printed M15 digit 1 on the page is written on the net TEST (the name at the circle).\nsheet 1: 9C upper box: only pin 7 is drawn at the top, with R1 15k to a bar; no capacitor and no pin 6. 9C lower box: only pin 15, with R2 10k to a bar; no capacitor and no pin 14.\nsheet 1: One-shot boxes (9C, 13C, 17C, 15C): the lower input goes to a small box inside the symbol (pins 1 and 9, the A inputs of the catalogue), the upper input to the plain edge (pins 2 and 10, B); the clear pin (3 or 11) leaves the bottom edge beside the text 123.\nsheet 1: ØA and ØB are printed with a slashed O (digit 1 after both).\nsheet 1: Oscillator: the four inputs of 7C (9, 10, 12, 13) each have a dot on one vertical wire; that wire goes up to R5 330 and down to C5 510pF to ground; the other end of R5 has a dot on the output wire of 7C pin 8.\nsheet 1: 13A lower box (TOC): pins 11 and 8 are joined by a bracket with a dot at pin 8 where the VB wire arrives. The wire from 9A pin 6 to pin 9 crosses that bracket with only the small blob of a crossing, not a dot: read as not joined. Pin 10 is printed M15 digit 1.\nsheet 1: DA rows: each row is a circle on the ground rail (72, 56, 58, 60, 62, 64, 66, 68, 70), the name with digit 1, then the circles of that name joined by a wire. No chip is on any DA wire.\nsheet 1: OPEN: the DA5 row is drawn 73 - 45 - 65, and the DA10 row 65 - 50. Both circles read 65 in close-up (compared side by side at 8x). If both are pin 65, DA5 and DA10 are one wire. They are NOT joined here: P.65 is written on DA10 only and the third circle of the DA5 row is left out. To be settled from another source (the plug list or the board).\nsheet 1: 9B left box: pin 3 leaves to the left, turns down and ends in a dot on the wire from 9A pin 12, which carries the name RC digit 0 and a diamond. Pin 1 leaves the bottom and ends in a dot on the M1~ wire from circle 6 to 3B pin 1.\nsheet 1: 17C left box: only pin 15, R10 4.7k and 19D to a bar, no capacitor. 17C right box (ARC written in it): C1 68pF between pins 6 and 7, R11 4.7k and 17D from pin 7 to a bar. 15C left box: only pin 15, R12 4.7k and 15D to a bar. 15C right box (DBC written in it): only pin 7, R13 10k to a bar.\nsheet 1: SB8~ at circle 26 has the text (BIT TRANSF.) under it.\nsheet 1: W0+W65 at circle 31 has no level digit.\nsheet 1: TP5: its wire comes down to a dot on the WRITE EN wire at 7C pin 1 and crosses the NC~ wire to pin 5 with no dot.\nsheet 1: SB10~ at circle 29 has the text (COMP.ERR.) under it.\nsheet 1: DMUV: circles 79, 30 and 95 are joined by one wire with two dots; the 120 ohm resistor goes from that wire up to a bar. Circle 30 is printed DMUV digit 1; circle 95 is printed MI digit 0 with (WRITE SYNC CLEAR 0) above it. Two names with opposite level digits on one wire; the net is written DMUV. The name at circle 95 is MI with a serifed I, not the M1 of circle 6 (compared in close-up), and it is not joined to M1~.\nsheet 1: WRITE ENABLE digit 1 stands at circle 83 with no wire drawn. WRITE EN digit 1 at circle 18 is a different name and a different pin; they are not joined.\nsheet 1: Supply bars: the timing resistors (R1, R2, R4, R13, 5D, 19D, 17D, 15D) and the 120 ohm resistor each end in a short bar across the lead with no text. The same bar at the 1k resistor is marked Vcc, so these ends are written on +5V as inferred.\nsheet 1: Ground: every ground is drawn with the ground symbol; circles 72, 56, 58, 60, 62, 64, 66, 68, 70, 74, 78, 76, 80, 82, 84, 86, 88, 90, 92, 94 go to it. The title block notes \"Inntegn. 18 term. nr. tilknyttet GND\" (14.5.73).\nsheet 1: Connector: the circles run from 4 to 95 and the names at 10-55 are the card's own (SR0, DW0, CLEAR CC ...), not bus names; no supply pin is drawn at a circle. So the plug is NORD10-CARD-EDGE with no connector line.\nsheet 1: Pins that are not on the drawing at all: 13A.3, 9B.9, the fourth gate of 15A (11, 12, 13), 9C.6 and 9C.14, 17C.14, 15C.6 and 15C.14, 7C.3 and 7C.11, 3A.9, 3A.10, 3A.13, 11A.11, 11A.12, every chip's supply pins."
  },
  "parts": [
    {
      "ref": "5B",
      "type": "7476",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "74107",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9C",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "74107",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "7476",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5A",
      "type": "7476",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "7476",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9B",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11A",
      "type": "7451",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7C",
      "type": "7413",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17B",
      "type": "74132",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17C",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15C",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15D",
      "type": "R",
      "value": "50KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "17D",
      "type": "R",
      "value": "50KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "19D",
      "type": "R",
      "value": "50KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "R",
      "value": "50KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C1",
      "type": "C",
      "value": "68PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C2",
      "type": "C",
      "value": "68PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C3",
      "type": "C",
      "value": "68PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C5",
      "type": "C",
      "value": "510PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-13A-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-7C-1",
      "type": "R",
      "value": "120OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R1",
      "type": "R",
      "value": "15KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R10",
      "type": "R",
      "value": "4.7KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R11",
      "type": "R",
      "value": "4.7KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R12",
      "type": "R",
      "value": "4.7KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R13",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R2",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R3",
      "type": "R",
      "value": "4.7KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R4",
      "type": "R",
      "value": "4.7KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R5",
      "type": "R",
      "value": "330OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R6",
      "type": "R",
      "value": "390OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R7",
      "type": "R",
      "value": "390OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R8",
      "type": "R",
      "value": "390OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R9",
      "type": "R",
      "value": "390OHM",
      "confidence": "read",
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
    },
    {
      "ref": "TP4",
      "type": "TESTPOINT",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "TP5",
      "type": "TESTPOINT",
      "confidence": "read",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "3A/8",
      "part": "3A",
      "kind": "nand",
      "inputs": [
        12,
        2,
        11,
        5,
        4,
        3,
        1,
        6
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3B/12",
      "part": "3B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "3B/10",
      "part": "3B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "3B/2",
      "part": "3B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "3B/8",
      "part": "3B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3B/6",
      "part": "3B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "3B/4",
      "part": "3B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "9A/6",
      "part": "9A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "9A/8",
      "part": "9A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "9A/12",
      "part": "9A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "9A/10",
      "part": "9A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "9A/2",
      "part": "9A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "9A/4",
      "part": "9A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "3C/3",
      "part": "3C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "3C/8",
      "part": "3C",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3C/11",
      "part": "3C",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "3C/6",
      "part": "3C",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11C/3",
      "part": "11C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "11C/6",
      "part": "11C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11C/11",
      "part": "11C",
      "kind": "nand",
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
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "15A/3",
      "part": "15A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "15A/6",
      "part": "15A",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "15A/8",
      "part": "15A",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "17B/8",
      "part": "17B",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "17B/11",
      "part": "17B",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "17B/3",
      "part": "17B",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "17B/6",
      "part": "17B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "7C/8",
      "part": "7C",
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
      "id": "7C/6",
      "part": "7C",
      "kind": "nand",
      "inputs": [
        5,
        1,
        4,
        2
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5C/3",
      "part": "5C",
      "kind": "or",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "5C/11",
      "part": "5C",
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "5C/6",
      "part": "5C",
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5C/8",
      "part": "5C",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11A/6",
      "part": "11A",
      "kind": "and-or-invert",
      "inputs": [
        4,
        5,
        2,
        3
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11A/8",
      "part": "11A",
      "kind": "and-or-invert",
      "inputs": [
        10,
        9,
        13,
        1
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
          "at": "R-13A-1.1",
          "confidence": "read"
        },
        {
          "at": "R1.2",
          "confidence": "inferred"
        },
        {
          "at": "R2.2",
          "confidence": "inferred"
        },
        {
          "at": "5D.2",
          "confidence": "inferred"
        },
        {
          "at": "R4.2",
          "confidence": "inferred"
        },
        {
          "at": "19D.2",
          "confidence": "inferred"
        },
        {
          "at": "17D.2",
          "confidence": "inferred"
        },
        {
          "at": "15D.2",
          "confidence": "inferred"
        },
        {
          "at": "R13.2",
          "confidence": "inferred"
        },
        {
          "at": "R-7C-1.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "VB",
      "active": "high",
      "pins": [
        {
          "at": "R-13A-1.2",
          "confidence": "read"
        },
        {
          "at": "7A.2",
          "confidence": "read"
        },
        {
          "at": "7B.7",
          "confidence": "read"
        },
        {
          "at": "5B.2",
          "confidence": "read"
        },
        {
          "at": "5A.2",
          "confidence": "read"
        },
        {
          "at": "5A.7",
          "confidence": "read"
        },
        {
          "at": "9C.11",
          "confidence": "read"
        },
        {
          "at": "9C.3",
          "confidence": "read"
        },
        {
          "at": "13C.2",
          "confidence": "read"
        },
        {
          "at": "13C.3",
          "confidence": "read"
        },
        {
          "at": "13C.11",
          "confidence": "read"
        },
        {
          "at": "13A.8",
          "confidence": "read"
        },
        {
          "at": "13A.11",
          "confidence": "read"
        },
        {
          "at": "17C.3",
          "confidence": "read"
        },
        {
          "at": "17C.11",
          "confidence": "read"
        },
        {
          "at": "15C.3",
          "confidence": "read"
        },
        {
          "at": "15C.11",
          "confidence": "read"
        },
        {
          "at": "13A.13",
          "confidence": "read"
        },
        {
          "at": "13B.13",
          "confidence": "read"
        },
        {
          "at": "13B.10",
          "confidence": "read"
        },
        {
          "at": "9B.4",
          "confidence": "read"
        },
        {
          "at": "9B.10",
          "confidence": "read"
        },
        {
          "at": "9B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLEAR CC",
      "active": "low",
      "printed": "CLEAR CC~",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "7A.8",
          "confidence": "read"
        },
        {
          "at": "7A.3",
          "confidence": "read"
        },
        {
          "at": "7B.3",
          "confidence": "read"
        },
        {
          "at": "7B.8",
          "confidence": "read"
        },
        {
          "at": "5B.3",
          "confidence": "read"
        },
        {
          "at": "5B.8",
          "confidence": "read"
        },
        {
          "at": "5A.3",
          "confidence": "read"
        },
        {
          "at": "5A.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "COUNT CC",
      "active": "high",
      "pins": [
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "7A.6",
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
          "at": "7B.6",
          "confidence": "read"
        },
        {
          "at": "5B.1",
          "confidence": "read"
        },
        {
          "at": "5B.6",
          "confidence": "read"
        },
        {
          "at": "5A.1",
          "confidence": "read"
        },
        {
          "at": "5A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PRE",
      "active": "low",
      "printed": "PRE~",
      "pins": [
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "7A.7",
          "confidence": "read"
        },
        {
          "at": "7B.2",
          "confidence": "read"
        },
        {
          "at": "5B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW0",
      "active": "high",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "7A.12",
          "confidence": "read"
        },
        {
          "at": "7A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW1",
      "active": "high",
      "pins": [
        {
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "7A.16",
          "confidence": "read"
        },
        {
          "at": "7A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW2",
      "active": "high",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "7B.16",
          "confidence": "read"
        },
        {
          "at": "7B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW3",
      "active": "high",
      "pins": [
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "7B.12",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW4",
      "active": "high",
      "pins": [
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "5B.16",
          "confidence": "read"
        },
        {
          "at": "5B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW5",
      "active": "high",
      "pins": [
        {
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "5B.12",
          "confidence": "read"
        },
        {
          "at": "5B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW6",
      "active": "high",
      "pins": [
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "5A.16",
          "confidence": "read"
        },
        {
          "at": "5A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW7",
      "active": "high",
      "pins": [
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "5A.12",
          "confidence": "read"
        },
        {
          "at": "5A.9",
          "confidence": "read"
        },
        {
          "at": "13B.1",
          "confidence": "read"
        },
        {
          "at": "3B.3",
          "confidence": "read"
        },
        {
          "at": "15A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CC0",
      "active": "low",
      "printed": "CC0~",
      "pins": [
        {
          "at": "7A.10",
          "confidence": "read"
        },
        {
          "at": "3A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CC1",
      "active": "low",
      "printed": "CC1~",
      "pins": [
        {
          "at": "7A.14",
          "confidence": "read"
        },
        {
          "at": "3A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CC2",
      "active": "low",
      "printed": "CC2~",
      "pins": [
        {
          "at": "7B.14",
          "confidence": "read"
        },
        {
          "at": "3A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CC3",
      "active": "low",
      "printed": "CC3~",
      "pins": [
        {
          "at": "7B.10",
          "confidence": "read"
        },
        {
          "at": "3A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CC4",
      "active": "low",
      "printed": "CC4~",
      "pins": [
        {
          "at": "5B.14",
          "confidence": "read"
        },
        {
          "at": "3A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CC5",
      "active": "low",
      "printed": "CC5~",
      "pins": [
        {
          "at": "5B.10",
          "confidence": "read"
        },
        {
          "at": "3A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CC6",
      "active": "low",
      "printed": "CC6~",
      "pins": [
        {
          "at": "5A.14",
          "confidence": "read"
        },
        {
          "at": "3A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CC7",
      "active": "low",
      "printed": "CC7~",
      "pins": [
        {
          "at": "5A.10",
          "confidence": "read"
        },
        {
          "at": "3A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR0",
      "active": "high",
      "pins": [
        {
          "at": "7A.11",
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
          "at": "7A.15",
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
          "at": "7B.15",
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
          "at": "7B.11",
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
          "at": "5B.15",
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
          "at": "5B.11",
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
          "at": "5A.15",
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
          "at": "5A.11",
          "confidence": "read"
        },
        {
          "at": "P.17",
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
          "at": "3B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_12",
      "active": "none",
      "pins": [
        {
          "at": "3B.12",
          "confidence": "read"
        },
        {
          "at": "5C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CHECK PARITY",
      "active": "low",
      "printed": "CHECK PARITY~",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "5C.2",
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
          "at": "5C.3",
          "confidence": "read"
        },
        {
          "at": "P.28",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TOC",
      "active": "low",
      "printed": "TOC~",
      "pins": [
        {
          "at": "13A.6",
          "confidence": "read"
        },
        {
          "at": "11C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TOC",
      "active": "high",
      "pins": [
        {
          "at": "13A.5",
          "confidence": "read"
        },
        {
          "at": "11C.12",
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
          "at": "9A.11",
          "confidence": "read"
        },
        {
          "at": "11C.2",
          "confidence": "read"
        },
        {
          "at": "11C.13",
          "confidence": "read"
        },
        {
          "at": "13A.10",
          "confidence": "read"
        },
        {
          "at": "11A.3",
          "confidence": "read"
        },
        {
          "at": "15A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M15",
      "active": "low",
      "printed": "M15~",
      "pins": [
        {
          "at": "9A.10",
          "confidence": "read"
        },
        {
          "at": "17B.9",
          "confidence": "read"
        },
        {
          "at": "17B.12",
          "confidence": "read"
        },
        {
          "at": "17B.2",
          "confidence": "read"
        },
        {
          "at": "17B.5",
          "confidence": "read"
        },
        {
          "at": "11A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ØB",
      "active": "high",
      "pins": [
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "R6.1",
          "confidence": "read"
        },
        {
          "at": "17B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_3",
      "active": "none",
      "pins": [
        {
          "at": "11C.3",
          "confidence": "read"
        },
        {
          "at": "11C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17B_8",
      "active": "none",
      "pins": [
        {
          "at": "17B.8",
          "confidence": "read"
        },
        {
          "at": "11C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_6",
      "active": "none",
      "pins": [
        {
          "at": "11C.6",
          "confidence": "read"
        },
        {
          "at": "9C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9C_7",
      "active": "none",
      "pins": [
        {
          "at": "9C.7",
          "confidence": "read"
        },
        {
          "at": "R1.1",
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
          "at": "9C.12",
          "confidence": "read"
        },
        {
          "at": "P.24",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CB",
      "active": "high",
      "pins": [
        {
          "at": "9C.5",
          "confidence": "read"
        },
        {
          "at": "7C.4",
          "confidence": "read"
        },
        {
          "at": "13A.12",
          "confidence": "read"
        },
        {
          "at": "13B.12",
          "confidence": "read"
        },
        {
          "at": "13B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ØA",
      "active": "high",
      "pins": [
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "R7.1",
          "confidence": "read"
        },
        {
          "at": "17B.13",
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
          "at": "11C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17B_11",
      "active": "none",
      "pins": [
        {
          "at": "17B.11",
          "confidence": "read"
        },
        {
          "at": "11C.9",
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
          "at": "9C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9C_15",
      "active": "none",
      "pins": [
        {
          "at": "9C.15",
          "confidence": "read"
        },
        {
          "at": "R2.1",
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
          "at": "5C.12",
          "confidence": "read"
        },
        {
          "at": "5C.13",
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
          "at": "5C.11",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CBD",
      "active": "high",
      "pins": [
        {
          "at": "9C.13",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "17C.2",
          "confidence": "read"
        },
        {
          "at": "15C.2",
          "confidence": "read"
        },
        {
          "at": "15A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "R6.2",
          "confidence": "read"
        },
        {
          "at": "R7.2",
          "confidence": "read"
        },
        {
          "at": "9C.9",
          "confidence": "read"
        },
        {
          "at": "9C.1",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "R8.2",
          "confidence": "read"
        },
        {
          "at": "13C.9",
          "confidence": "read"
        },
        {
          "at": "C5.2",
          "confidence": "read"
        },
        {
          "at": "P.72",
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
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "P.78",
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
          "at": "R9.2",
          "confidence": "read"
        },
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "17C.1",
          "confidence": "read"
        },
        {
          "at": "17C.9",
          "confidence": "read"
        },
        {
          "at": "15C.1",
          "confidence": "read"
        },
        {
          "at": "15C.9",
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
        }
      ]
    },
    {
      "name": "INDEX",
      "active": "high",
      "pins": [
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "R8.1",
          "confidence": "read"
        },
        {
          "at": "17B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17B_3",
      "active": "none",
      "pins": [
        {
          "at": "17B.3",
          "confidence": "read"
        },
        {
          "at": "13C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_14",
      "active": "none",
      "pins": [
        {
          "at": "13C.14",
          "confidence": "read"
        },
        {
          "at": "C3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_15",
      "active": "none",
      "pins": [
        {
          "at": "13C.15",
          "confidence": "read"
        },
        {
          "at": "C3.2",
          "confidence": "read"
        },
        {
          "at": "R3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R3_2",
      "active": "none",
      "pins": [
        {
          "at": "R3.2",
          "confidence": "read"
        },
        {
          "at": "5D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_4",
      "active": "none",
      "pins": [
        {
          "at": "13C.4",
          "confidence": "read"
        },
        {
          "at": "13C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_6",
      "active": "none",
      "pins": [
        {
          "at": "13C.6",
          "confidence": "read"
        },
        {
          "at": "C2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_7",
      "active": "none",
      "pins": [
        {
          "at": "13C.7",
          "confidence": "read"
        },
        {
          "at": "C2.2",
          "confidence": "read"
        },
        {
          "at": "R4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CI",
      "active": "low",
      "printed": "CI~",
      "pins": [
        {
          "at": "13C.12",
          "confidence": "read"
        },
        {
          "at": "P.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_9",
      "active": "none",
      "pins": [
        {
          "at": "7C.9",
          "confidence": "read"
        },
        {
          "at": "7C.10",
          "confidence": "read"
        },
        {
          "at": "7C.12",
          "confidence": "read"
        },
        {
          "at": "7C.13",
          "confidence": "read"
        },
        {
          "at": "R5.1",
          "confidence": "read"
        },
        {
          "at": "C5.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_8",
      "active": "none",
      "pins": [
        {
          "at": "7C.8",
          "confidence": "read"
        },
        {
          "at": "R5.2",
          "confidence": "read"
        },
        {
          "at": "9A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_6",
      "active": "none",
      "pins": [
        {
          "at": "9A.6",
          "confidence": "read"
        },
        {
          "at": "13A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CW0",
      "active": "high",
      "pins": [
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "3C.1",
          "confidence": "read"
        },
        {
          "at": "3C.2",
          "confidence": "read"
        },
        {
          "at": "3C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_3",
      "active": "none",
      "pins": [
        {
          "at": "3C.3",
          "confidence": "read"
        },
        {
          "at": "3C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B0",
      "active": "high",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "3B.9",
          "confidence": "read"
        },
        {
          "at": "3C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B0",
      "active": "low",
      "printed": "B0~",
      "pins": [
        {
          "at": "3B.8",
          "confidence": "read"
        },
        {
          "at": "3C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_8",
      "active": "none",
      "pins": [
        {
          "at": "3C.8",
          "confidence": "read"
        },
        {
          "at": "3C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_11",
      "active": "none",
      "pins": [
        {
          "at": "3C.11",
          "confidence": "read"
        },
        {
          "at": "3C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TD",
      "active": "high",
      "pins": [
        {
          "at": "3C.6",
          "confidence": "read"
        },
        {
          "at": "11A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA5",
      "active": "high",
      "pins": [
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA6",
      "active": "high",
      "pins": [
        {
          "at": "P.57",
          "confidence": "read"
        },
        {
          "at": "P.46",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA7",
      "active": "high",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "P.47",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA8",
      "active": "high",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "P.48",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA9",
      "active": "high",
      "pins": [
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA10",
      "active": "high",
      "pins": [
        {
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "P.50",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA11",
      "active": "high",
      "pins": [
        {
          "at": "P.67",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA12",
      "active": "high",
      "pins": [
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "P.52",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA13",
      "active": "high",
      "pins": [
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "NRZ",
      "active": "high",
      "pins": [
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "11A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11A_6",
      "active": "none",
      "pins": [
        {
          "at": "11A.6",
          "confidence": "read"
        },
        {
          "at": "9A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_8",
      "active": "none",
      "pins": [
        {
          "at": "9A.8",
          "confidence": "read"
        },
        {
          "at": "9B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ CLOCK",
      "active": "high",
      "pins": [
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "R9.1",
          "confidence": "read"
        },
        {
          "at": "17B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17B_6",
      "active": "none",
      "pins": [
        {
          "at": "17B.6",
          "confidence": "read"
        },
        {
          "at": "15A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15A_3",
      "active": "none",
      "pins": [
        {
          "at": "15A.3",
          "confidence": "read"
        },
        {
          "at": "15A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15A_6",
      "active": "none",
      "pins": [
        {
          "at": "15A.6",
          "confidence": "read"
        },
        {
          "at": "9A.13",
          "confidence": "read"
        },
        {
          "at": "TP4.1",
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
          "at": "9A.12",
          "confidence": "read"
        },
        {
          "at": "9B.3",
          "confidence": "read"
        },
        {
          "at": "5C.10",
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
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "9B.1",
          "confidence": "read"
        },
        {
          "at": "3B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DR",
      "active": "high",
      "pins": [
        {
          "at": "9B.5",
          "confidence": "read"
        },
        {
          "at": "9B.12",
          "confidence": "read"
        },
        {
          "at": "11A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DR",
      "active": "low",
      "printed": "DR~",
      "pins": [
        {
          "at": "9B.6",
          "confidence": "read"
        },
        {
          "at": "11A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DBC",
      "active": "high",
      "pins": [
        {
          "at": "15C.5",
          "confidence": "read"
        },
        {
          "at": "TP2.1",
          "confidence": "read"
        },
        {
          "at": "9B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9B_8",
      "active": "none",
      "pins": [
        {
          "at": "9B.8",
          "confidence": "read"
        },
        {
          "at": "3B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRD",
      "active": "high",
      "pins": [
        {
          "at": "3B.6",
          "confidence": "read"
        },
        {
          "at": "P.19",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_2",
      "active": "none",
      "pins": [
        {
          "at": "3B.2",
          "confidence": "read"
        },
        {
          "at": "15A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15A_8",
      "active": "none",
      "pins": [
        {
          "at": "15A.8",
          "confidence": "read"
        },
        {
          "at": "9A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DATA WRITE",
      "active": "high",
      "pins": [
        {
          "at": "9A.2",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17C_15",
      "active": "none",
      "pins": [
        {
          "at": "17C.15",
          "confidence": "read"
        },
        {
          "at": "R10.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R10_2",
      "active": "none",
      "pins": [
        {
          "at": "R10.2",
          "confidence": "read"
        },
        {
          "at": "19D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17C_4",
      "active": "none",
      "pins": [
        {
          "at": "17C.4",
          "confidence": "read"
        },
        {
          "at": "17C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17C_6",
      "active": "none",
      "pins": [
        {
          "at": "17C.6",
          "confidence": "read"
        },
        {
          "at": "C1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17C_7",
      "active": "none",
      "pins": [
        {
          "at": "17C.7",
          "confidence": "read"
        },
        {
          "at": "C1.2",
          "confidence": "read"
        },
        {
          "at": "R11.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R11_2",
      "active": "none",
      "pins": [
        {
          "at": "R11.2",
          "confidence": "read"
        },
        {
          "at": "17D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ARC",
      "active": "high",
      "pins": [
        {
          "at": "17C.5",
          "confidence": "read"
        },
        {
          "at": "TP1.1",
          "confidence": "read"
        },
        {
          "at": "5C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15C_15",
      "active": "none",
      "pins": [
        {
          "at": "15C.15",
          "confidence": "read"
        },
        {
          "at": "R12.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R12_2",
      "active": "none",
      "pins": [
        {
          "at": "R12.2",
          "confidence": "read"
        },
        {
          "at": "15D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15C_4",
      "active": "none",
      "pins": [
        {
          "at": "15C.4",
          "confidence": "read"
        },
        {
          "at": "15C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15C_7",
      "active": "none",
      "pins": [
        {
          "at": "15C.7",
          "confidence": "read"
        },
        {
          "at": "R13.1",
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
          "at": "5C.8",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "W0+W65",
      "active": "high",
      "pins": [
        {
          "at": "P.31",
          "confidence": "read"
        },
        {
          "at": "9A.3",
          "confidence": "read"
        },
        {
          "at": "13A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_4",
      "active": "none",
      "pins": [
        {
          "at": "9A.4",
          "confidence": "read"
        },
        {
          "at": "13A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "NC",
      "active": "low",
      "printed": "NC~",
      "pins": [
        {
          "at": "13A.2",
          "confidence": "read"
        },
        {
          "at": "7C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_4",
      "active": "none",
      "pins": [
        {
          "at": "3B.4",
          "confidence": "read"
        },
        {
          "at": "13B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_2",
      "active": "none",
      "pins": [
        {
          "at": "13B.2",
          "confidence": "read"
        },
        {
          "at": "13B.11",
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
          "at": "13B.8",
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
          "at": "13B.6",
          "confidence": "read"
        },
        {
          "at": "11A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WD",
      "active": "high",
      "pins": [
        {
          "at": "13B.5",
          "confidence": "read"
        },
        {
          "at": "11A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11A_8",
      "active": "none",
      "pins": [
        {
          "at": "11A.8",
          "confidence": "read"
        },
        {
          "at": "5C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE EN",
      "active": "high",
      "pins": [
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "7C.1",
          "confidence": "read"
        },
        {
          "at": "TP5.1",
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
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "3B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_10",
      "active": "none",
      "pins": [
        {
          "at": "3B.10",
          "confidence": "read"
        },
        {
          "at": "7C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_6",
      "active": "none",
      "pins": [
        {
          "at": "7C.6",
          "confidence": "read"
        },
        {
          "at": "5C.5",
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
          "at": "5C.6",
          "confidence": "read"
        },
        {
          "at": "P.29",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DMUV",
      "active": "high",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "R-7C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "POWER VALID",
      "active": "high",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE ENABLE",
      "active": "high",
      "pins": [
        {
          "at": "P.83",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ EN",
      "active": "high",
      "pins": [
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "TP3.1",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1017",
    "title": "DRUM TIMING",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "1017-drum-timing-files/sources/2A17-p21.png",
      "title": "2A17 DRUM TIMING (book page 21)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 21,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "DRUM TIMING",
      "source": 1,
      "sheetNumber": "2A17"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 459,
      "y": 1515,
      "width": 86,
      "height": 180,
      "kind": "chip",
      "ref": "5B",
      "by": "tool",
      "score": 0.357
    },
    {
      "source": 1,
      "x": 460,
      "y": 1248,
      "width": 87,
      "height": 177,
      "kind": "chip",
      "ref": "5B",
      "by": "tool",
      "score": 0.331
    },
    {
      "source": 1,
      "x": 2870,
      "y": 1140,
      "width": 91,
      "height": 177,
      "kind": "chip",
      "ref": "13B",
      "by": "tool",
      "score": 0.371
    },
    {
      "source": 1,
      "x": 3078,
      "y": 1141,
      "width": 91,
      "height": 177,
      "kind": "chip",
      "ref": "13B",
      "by": "tool",
      "score": 0.492
    },
    {
      "source": 1,
      "x": 1107,
      "y": 1338,
      "width": 88,
      "height": 179,
      "kind": "chip",
      "ref": "13C",
      "by": "tool",
      "score": 0.374
    },
    {
      "source": 1,
      "x": 1430,
      "y": 1340,
      "width": 90,
      "height": 178,
      "kind": "chip",
      "ref": "13C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1435,
      "y": 619,
      "width": 87,
      "height": 178,
      "kind": "chip",
      "ref": "9C",
      "by": "tool",
      "score": 0.322
    },
    {
      "source": 1,
      "x": 1433,
      "y": 987,
      "width": 88,
      "height": 175,
      "kind": "chip",
      "ref": "9C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3082,
      "y": 731,
      "width": 89,
      "height": 176,
      "kind": "chip",
      "ref": "13A",
      "by": "tool",
      "score": 0.312
    },
    {
      "source": 1,
      "x": 1427,
      "y": 1698,
      "width": 91,
      "height": 180,
      "kind": "chip",
      "ref": "13A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 465,
      "y": 453,
      "width": 88,
      "height": 176,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0.331
    },
    {
      "source": 1,
      "x": 467,
      "y": 187,
      "width": 88,
      "height": 178,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 458,
      "y": 1785,
      "width": 87,
      "height": 180,
      "kind": "chip",
      "ref": "5A",
      "by": "tool",
      "score": 0.52
    },
    {
      "source": 1,
      "x": 455,
      "y": 2053,
      "width": 90,
      "height": 178,
      "kind": "chip",
      "ref": "5A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 461,
      "y": 981,
      "width": 88,
      "height": 177,
      "kind": "chip",
      "ref": "7B",
      "by": "tool",
      "score": 0.38
    },
    {
      "source": 1,
      "x": 462,
      "y": 718,
      "width": 87,
      "height": 175,
      "kind": "chip",
      "ref": "7B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2255,
      "y": 1345,
      "width": 87,
      "height": 177,
      "kind": "chip",
      "ref": "9B",
      "by": "tool",
      "score": 0.361
    },
    {
      "source": 1,
      "x": 2518,
      "y": 1347,
      "width": 89,
      "height": 175,
      "kind": "chip",
      "ref": "9B",
      "by": "tool",
      "score": 0.306
    },
    {
      "source": 1,
      "x": 1989,
      "y": 1313,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "ref": "11A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.336
    },
    {
      "source": 1,
      "x": 1897,
      "y": 1760,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "ref": "11A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.542
    },
    {
      "source": 1,
      "x": 1023,
      "y": 189,
      "width": 33,
      "height": 236,
      "kind": "gate",
      "ref": "3A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.595
    },
    {
      "source": 1,
      "x": 1193,
      "y": 1725,
      "width": 29,
      "height": 122,
      "kind": "gate",
      "ref": "7C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.347
    },
    {
      "source": 1,
      "x": 1897,
      "y": 1940,
      "width": 31,
      "height": 118,
      "kind": "gate",
      "ref": "7C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.546
    },
    {
      "source": 1,
      "x": 1637,
      "y": 970,
      "width": 65,
      "height": 63,
      "kind": "gate",
      "ref": "5C",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.379
    },
    {
      "source": 1,
      "x": 2395,
      "y": 2239,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "ref": "5C",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.413
    },
    {
      "source": 1,
      "x": 2075,
      "y": 1803,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "ref": "5C",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.389
    },
    {
      "source": 1,
      "x": 1291,
      "y": 265,
      "width": 59,
      "height": 60,
      "kind": "gate",
      "ref": "5C",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.456
    },
    {
      "source": 1,
      "x": 1190,
      "y": 2115,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "ref": "3C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.337
    },
    {
      "source": 1,
      "x": 1043,
      "y": 2039,
      "width": 30,
      "height": 59,
      "kind": "gate",
      "ref": "3C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.32
    },
    {
      "source": 1,
      "x": 1190,
      "y": 2027,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "ref": "3C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.656
    },
    {
      "source": 1,
      "x": 1338,
      "y": 2100,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "3C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.605
    },
    {
      "source": 1,
      "x": 1140,
      "y": 602,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "ref": "11C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.363
    },
    {
      "source": 1,
      "x": 1138,
      "y": 970,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "ref": "11C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.448
    },
    {
      "source": 1,
      "x": 1287,
      "y": 705,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "ref": "11C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.33
    },
    {
      "source": 1,
      "x": 1285,
      "y": 1073,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "ref": "11C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.529
    },
    {
      "source": 1,
      "x": 1900,
      "y": 1580,
      "width": 30,
      "height": 57,
      "kind": "gate",
      "ref": "15A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.341
    },
    {
      "source": 1,
      "x": 2018,
      "y": 1491,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "ref": "15A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.344
    },
    {
      "source": 1,
      "x": 2458,
      "y": 1593,
      "width": 31,
      "height": 64,
      "kind": "gate",
      "ref": "15A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.635
    },
    {
      "source": 1,
      "x": 1900,
      "y": 1475,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "17B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.42
    },
    {
      "source": 1,
      "x": 1139,
      "y": 719,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "ref": "17B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.449
    },
    {
      "source": 1,
      "x": 957,
      "y": 1455,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "ref": "17B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.33
    },
    {
      "source": 1,
      "x": 1138,
      "y": 1085,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "ref": "17B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.311
    },
    {
      "source": 1,
      "x": 1309,
      "y": 1757,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "ref": "9A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.574
    },
    {
      "source": 1,
      "x": 2575,
      "y": 1601,
      "width": 32,
      "height": 56,
      "kind": "gate",
      "ref": "9A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.576
    },
    {
      "source": 1,
      "x": 2962,
      "y": 729,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "ref": "9A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.565
    },
    {
      "source": 1,
      "x": 2425,
      "y": 2122,
      "width": 33,
      "height": 56,
      "kind": "gate",
      "ref": "9A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.654
    },
    {
      "source": 1,
      "x": 2137,
      "y": 1495,
      "width": 33,
      "height": 55,
      "kind": "gate",
      "ref": "9A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.572
    },
    {
      "source": 1,
      "x": 2137,
      "y": 1345,
      "width": 33,
      "height": 56,
      "kind": "gate",
      "ref": "9A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.667
    },
    {
      "source": 1,
      "x": 2425,
      "y": 2002,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "ref": "3B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.568
    },
    {
      "source": 1,
      "x": 1142,
      "y": 280,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "ref": "3B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.478
    },
    {
      "source": 1,
      "x": 2753,
      "y": 1139,
      "width": 32,
      "height": 59,
      "kind": "gate",
      "ref": "3B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.53
    },
    {
      "source": 1,
      "x": 2693,
      "y": 1465,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "ref": "3B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.594
    },
    {
      "source": 1,
      "x": 2340,
      "y": 1583,
      "width": 31,
      "height": 54,
      "kind": "gate",
      "ref": "3B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.608
    },
    {
      "source": 1,
      "x": 1749,
      "y": 2057,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "ref": "3B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.575
    },
    {
      "source": 1,
      "x": 2258,
      "y": 431,
      "width": 89,
      "height": 178,
      "kind": "chip",
      "ref": "17C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2551,
      "y": 433,
      "width": 90,
      "height": 177,
      "kind": "chip",
      "ref": "17C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2257,
      "y": 815,
      "width": 88,
      "height": 175,
      "kind": "chip",
      "ref": "15C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2549,
      "y": 817,
      "width": 89,
      "height": 176,
      "kind": "chip",
      "ref": "15C",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 21,
        "sheetNumber": "2A17",
        "revision": "1017/III",
        "title": "DRUM TIMING",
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
      "x": 459,
      "y": 1515,
      "width": 86,
      "height": 180,
      "kind": "chip",
      "code": "5B",
      "type": "7476",
      "readBy": "a person, 2026-12-24",
      "score": 0.357,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 7476 (the type is written in the top and bottom box of the column, 7A and 5A)",
      "found": {
        "x": 460,
        "y": 1485,
        "width": 85,
        "height": 274
      }
    },
    {
      "source": 1,
      "x": 2870,
      "y": 1140,
      "width": 91,
      "height": 177,
      "kind": "chip",
      "code": "13B",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0.371,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 74107 (written in the box)",
      "found": {
        "x": 2871,
        "y": 1108,
        "width": 95,
        "height": 245
      }
    },
    {
      "source": 1,
      "x": 1107,
      "y": 1338,
      "width": 88,
      "height": 179,
      "kind": "chip",
      "code": "13C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.374,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual one-shot 74123 (written 123; no parts list on this drawing)",
      "found": {
        "x": 1105,
        "y": 1313,
        "width": 90,
        "height": 243
      }
    },
    {
      "source": 1,
      "x": 1435,
      "y": 619,
      "width": 87,
      "height": 178,
      "kind": "chip",
      "code": "9C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.322,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual one-shot 74123 (written 123; no parts list on this drawing)",
      "found": {
        "x": 1435,
        "y": 588,
        "width": 86,
        "height": 245
      }
    },
    {
      "source": 1,
      "x": 3082,
      "y": 731,
      "width": 89,
      "height": 176,
      "kind": "chip",
      "code": "13A",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 74107 (written in the box)",
      "found": {
        "x": 3084,
        "y": 715,
        "width": 83,
        "height": 246
      }
    },
    {
      "source": 1,
      "x": 3078,
      "y": 1141,
      "width": 91,
      "height": 177,
      "kind": "chip",
      "code": "13B",
      "type": "74107",
      "score": 0.492,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 74107 (written in the box)",
      "found": {
        "x": 3077,
        "y": 1131,
        "width": 91,
        "height": 223
      }
    },
    {
      "source": 1,
      "x": 2406,
      "y": 810,
      "width": 111,
      "height": 175,
      "kind": "chip",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no chip here: wires between the two halves of the one-shot 15C"
    },
    {
      "source": 1,
      "x": 465,
      "y": 453,
      "width": 88,
      "height": 176,
      "kind": "chip",
      "code": "7A",
      "type": "7476",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 7476 (the type is written in the top and bottom box of the column, 7A and 5A)",
      "found": {
        "x": 465,
        "y": 458,
        "width": 89,
        "height": 208
      }
    },
    {
      "source": 1,
      "x": 458,
      "y": 1785,
      "width": 87,
      "height": 180,
      "kind": "chip",
      "code": "5A",
      "type": "7476",
      "readBy": "a person, 2026-12-24",
      "score": 0.52,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 7476 (the type is written in the top and bottom box of the column, 7A and 5A)",
      "found": {
        "x": 461,
        "y": 1775,
        "width": 77,
        "height": 231
      }
    },
    {
      "source": 1,
      "x": 461,
      "y": 981,
      "width": 88,
      "height": 177,
      "kind": "chip",
      "code": "7B",
      "type": "7476",
      "readBy": "a person, 2026-12-24",
      "score": 0.38,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 7476 (the type is written in the top and bottom box of the column, 7A and 5A)",
      "found": {
        "x": 462,
        "y": 982,
        "width": 89,
        "height": 199
      }
    },
    {
      "source": 1,
      "x": 460,
      "y": 1248,
      "width": 87,
      "height": 177,
      "kind": "chip",
      "code": "5B",
      "type": "7476",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 7476 (the type is written in the top and bottom box of the column, 7A and 5A)",
      "found": {
        "x": 461,
        "y": 1263,
        "width": 81,
        "height": 174
      }
    },
    {
      "source": 1,
      "x": 2255,
      "y": 1345,
      "width": 87,
      "height": 177,
      "kind": "chip",
      "code": "9B",
      "type": "7474",
      "score": 0.361,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 7474 (written in the box)",
      "found": {
        "x": 2257,
        "y": 1363,
        "width": 81,
        "height": 159
      }
    },
    {
      "source": 1,
      "x": 2518,
      "y": 1347,
      "width": 89,
      "height": 175,
      "kind": "chip",
      "code": "9B",
      "type": "7474",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 7474 (written in the box)",
      "found": {
        "x": 2524,
        "y": 1373,
        "width": 77,
        "height": 147
      }
    },
    {
      "source": 1,
      "x": 2520,
      "y": 1360,
      "width": 85,
      "height": 188,
      "kind": "gate",
      "gate": "other",
      "code": "9A",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "not a gate: one half of the flip-flop 9B (7474), which has its own chip box"
    },
    {
      "source": 1,
      "x": 1989,
      "y": 1313,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "11A",
      "type": "7451",
      "readBy": "a person, 2026-12-24",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR gate, two 2-input AND parts: 7451; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1981,
        "y": 1322,
        "width": 50,
        "height": 112
      }
    },
    {
      "source": 1,
      "x": 1023,
      "y": 189,
      "width": 33,
      "height": 236,
      "kind": "gate",
      "gate": "nand",
      "code": "3A",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.595,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8-input NAND, pins 1-6, 11, 12 to 8: 7430; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1019,
        "y": 250,
        "width": 43,
        "height": 120
      }
    },
    {
      "source": 1,
      "x": 1193,
      "y": 1725,
      "width": 29,
      "height": 122,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0.347,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input box with the top edge run on to the right and the bottom edge to the left: 7413 Schmitt NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1181,
        "y": 1735,
        "width": 49,
        "height": 102
      }
    },
    {
      "source": 1,
      "x": 1637,
      "y": 970,
      "width": 65,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "5C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.379,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross and a triangle, 2 inputs: 7432 OR; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1637,
        "y": 969,
        "width": 65,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1897,
      "y": 1760,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "11A",
      "type": "7451",
      "readBy": "a person, 2026-12-24",
      "score": 0.542,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR gate, two 2-input AND parts: 7451; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1895,
        "y": 1779,
        "width": 45,
        "height": 94
      }
    },
    {
      "source": 1,
      "x": 1897,
      "y": 1940,
      "width": 31,
      "height": 118,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0.546,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input box with the top edge run on to the right and the bottom edge to the left: 7413 Schmitt NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1892,
        "y": 1951,
        "width": 44,
        "height": 94
      }
    },
    {
      "source": 1,
      "x": 2395,
      "y": 2239,
      "width": 62,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "5C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross and a triangle, 2 inputs: 7432 OR; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2395,
        "y": 2238,
        "width": 62,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1190,
      "y": 2115,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.337,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1171,
        "y": 2084,
        "width": 57,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2075,
      "y": 1803,
      "width": 62,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "5C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.389,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross and a triangle, 2 inputs: 7432 OR; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2075,
        "y": 1803,
        "width": 62,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1140,
      "y": 602,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.363,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1131,
        "y": 607,
        "width": 53,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1291,
      "y": 265,
      "width": 59,
      "height": 60,
      "kind": "gate",
      "gate": "or",
      "code": "5C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.456,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross and a triangle, 2 inputs: 7432 OR; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1292,
        "y": 264,
        "width": 59,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1043,
      "y": 2039,
      "width": 30,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.32,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1015,
        "y": 2029,
        "width": 54,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1900,
      "y": 1580,
      "width": 30,
      "height": 57,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.341,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1886,
        "y": 1550,
        "width": 49,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 1138,
      "y": 970,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.448,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1130,
        "y": 974,
        "width": 49,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2018,
      "y": 1491,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.344,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2009,
        "y": 1463,
        "width": 43,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1287,
      "y": 705,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.33,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1279,
        "y": 677,
        "width": 40,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 1900,
      "y": 1475,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "17B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.42,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input box with the top edge run on to the right and the bottom edge to the left: 74132 Schmitt NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1891,
        "y": 1449,
        "width": 40,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 1190,
      "y": 2027,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.656,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1189,
        "y": 2026,
        "width": 42,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 2014,
      "y": 1332,
      "width": 39,
      "height": 76,
      "kind": "gate",
      "gate": "nor",
      "score": 0.368,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the right half of the AND-OR gate 11A, which has its own box"
    },
    {
      "source": 1,
      "x": 1139,
      "y": 719,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "17B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.449,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input box with the top edge run on to the right and the bottom edge to the left: 74132 Schmitt NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1131,
        "y": 694,
        "width": 40,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 1285,
      "y": 1073,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.529,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1279,
        "y": 1078,
        "width": 45,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 957,
      "y": 1455,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "17B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.33,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input box with the top edge run on to the right and the bottom edge to the left: 74132 Schmitt NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 948,
        "y": 1432,
        "width": 37,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 1138,
      "y": 1085,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "17B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.311,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input box with the top edge run on to the right and the bottom edge to the left: 74132 Schmitt NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1130,
        "y": 1070,
        "width": 42,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2458,
      "y": 1593,
      "width": 31,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.635,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2457,
        "y": 1593,
        "width": 33,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1132,
      "y": 577,
      "width": 37,
      "height": 58,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the upper part of the NAND 11C, which has its own box"
    },
    {
      "source": 1,
      "x": 1309,
      "y": 1757,
      "width": 31,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.574,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1309,
        "y": 1757,
        "width": 36,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1269,
      "y": 212,
      "width": 40,
      "height": 52,
      "kind": "gate",
      "gate": "or",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: pin number 2 and a wire corner"
    },
    {
      "source": 1,
      "x": 2425,
      "y": 2002,
      "width": 33,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.568,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2426,
        "y": 2003,
        "width": 34,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1142,
      "y": 280,
      "width": 33,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.478,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1142,
        "y": 279,
        "width": 33,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2753,
      "y": 1139,
      "width": 32,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.53,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2754,
        "y": 1139,
        "width": 33,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2575,
      "y": 1601,
      "width": 32,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.576,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2575,
        "y": 1601,
        "width": 38,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2962,
      "y": 729,
      "width": 33,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.565,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2962,
        "y": 729,
        "width": 34,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2693,
      "y": 1465,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.594,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2694,
        "y": 1465,
        "width": 33,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2425,
      "y": 2122,
      "width": 33,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2426,
        "y": 2122,
        "width": 34,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2340,
      "y": 1583,
      "width": 31,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.608,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2340,
        "y": 1584,
        "width": 35,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1749,
      "y": 2057,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.575,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1750,
        "y": 2057,
        "width": 32,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2137,
      "y": 1495,
      "width": 33,
      "height": 55,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.572,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2137,
        "y": 1496,
        "width": 35,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2137,
      "y": 1345,
      "width": 33,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.667,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 2137,
        "y": 1347,
        "width": 34,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1338,
      "y": 2100,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.605,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain box, 2 inputs: 7400 NAND; this drawing has no parts list, the type is read from the symbol and the pin numbers",
      "found": {
        "x": 1338,
        "y": 2108,
        "width": 31,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2433,
      "y": 1612,
      "width": 26,
      "height": 34,
      "kind": "gate",
      "gate": "nand",
      "score": 0.371,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: pin number 9 of the NAND 15A"
    },
    {
      "source": 1,
      "x": 1165,
      "y": 1774,
      "width": 27,
      "height": 32,
      "kind": "gate",
      "gate": "nand",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: pin number 12 of the Schmitt NAND 7C"
    },
    {
      "source": 1,
      "x": 467,
      "y": 187,
      "width": 88,
      "height": 178,
      "kind": "chip",
      "code": "7A",
      "type": "7476",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 7476 (the type is written in the top and bottom box of the column, 7A and 5A)"
    },
    {
      "source": 1,
      "x": 462,
      "y": 718,
      "width": 87,
      "height": 175,
      "kind": "chip",
      "code": "7B",
      "type": "7476",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 7476 (the type is written in the top and bottom box of the column, 7A and 5A)"
    },
    {
      "source": 1,
      "x": 455,
      "y": 2053,
      "width": 90,
      "height": 178,
      "kind": "chip",
      "code": "5A",
      "type": "7476",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 7476 (the type is written in the top and bottom box of the column, 7A and 5A)"
    },
    {
      "source": 1,
      "x": 1433,
      "y": 987,
      "width": 88,
      "height": 175,
      "kind": "chip",
      "code": "9C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual one-shot 74123 (written 123; no parts list on this drawing)"
    },
    {
      "source": 1,
      "x": 1430,
      "y": 1340,
      "width": 90,
      "height": 178,
      "kind": "chip",
      "code": "13C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual one-shot 74123 (written 123; no parts list on this drawing)"
    },
    {
      "source": 1,
      "x": 2258,
      "y": 431,
      "width": 89,
      "height": 178,
      "kind": "chip",
      "code": "17C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual one-shot 74123 (written 123; no parts list on this drawing)"
    },
    {
      "source": 1,
      "x": 2551,
      "y": 433,
      "width": 90,
      "height": 177,
      "kind": "chip",
      "code": "17C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual one-shot 74123 (written 123; no parts list on this drawing)"
    },
    {
      "source": 1,
      "x": 2257,
      "y": 815,
      "width": 88,
      "height": 175,
      "kind": "chip",
      "code": "15C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual one-shot 74123 (written 123; no parts list on this drawing)"
    },
    {
      "source": 1,
      "x": 2549,
      "y": 817,
      "width": 89,
      "height": 176,
      "kind": "chip",
      "code": "15C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual one-shot 74123 (written 123; no parts list on this drawing)"
    },
    {
      "source": 1,
      "x": 1427,
      "y": 1698,
      "width": 91,
      "height": 180,
      "kind": "chip",
      "code": "13A",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual flip-flop 74107 (written in the box)"
    }
  ]
}
