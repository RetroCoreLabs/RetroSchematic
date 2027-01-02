{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 9,
    "modified": "2027-01-02T01:16:56Z"
  },
  "sheet": {
    "id": "2A38",
    "title": "DISC SEQUENCE",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 48
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list printed on the page: 4 pk 7400, 3 7402, 4 7404, 1 7413, 1 7430, 2 7474, 3 7485, 1 7486, 2 74123, 2 74161, 1 74164, 2 74165, 1 8097, 27 pk. The reading has the same 27 chips.\nsheet 1: Types not printed at the symbol are settled by the symbol, the pin numbers and the parts list: plain two-input boxes with pins 1,2>3 4,5>6 9,10>8 12,13>11 = 7400 (1B, 1C, 4D, 7C: four on the list); boxes with X and pins 2,3>1 5,6>4 8,9>10 11,12>13 = 7402 (13D, 16C, 7D: three); boxes with a triangle = 7404 (4C, 10D, 16B, 18A: four, all six inverters of each drawn); 7B two four-input boxes with pins 1,2,4,5>6 and 9,10,12,13>8 = the one 7413; 2A eight inputs 1,2,3,4,5,6,11,12>8 = the one 7430; 19C boxes with an equals sign, pins 1,2>3 and 4,5>6 = the one 7486; 16D and 19D boxes with outputs marked 0 and 1 and timing parts on pins 6,7 / 14,15 = the two 74123; 10C boxes with pins 1,2,3,4,6 and 13,12,11,10,8,9 = the second 7474 (19B has 7474 printed).\nsheet 1: No connector line: the names printed at circles 5-55 are the card's own (PH1, DA0, CL, READ GATE ...), not the I/O bus names, and ground is drawn on circles 56, 58, 64-78 (even), 80-94 (even), so the plug does not fit nord10-io-card-backplane. The pins are P.<n> of a connector not known yet.\nsheet 1: R-4B-1 and R-4B-2 are the two 1k resistors drawn alone above 4B (right of 1D): R-4B-1 from a supply bar to VB, R-4B-2 from +5V (printed) to circle 5. They stand at no chip; they are named after 4B, the nearest chip box.\nsheet 1: Resistor pin 1 = the supply-bar end, pin 2 = the signal end. Capacitor pins: C-7B-1 pin 1 = the oscillator line, pin 2 = ground; C-16D-1 pin 1 = 16D pin 6, pin 2 = 16D pin 7; C-16D-2 pin 1 = 16D pin 14, pin 2 = 16D pin 15; C-13B-1 pin 1 = 13B pin 5, pin 2 = ground. No pin numbers and no polarity are printed for them.\nsheet 1: Supply bars: the upper ends of R-16D-1 (22K), R-16D-2 (47K), R-19D-1 (18K), R-19D-2 (15k), R-18A-1 (1k at PROT0) and R-4B-1 (1k to VB) are bare bars with no text. The same bar has +5V printed over it at R-4B-2 on this page, so the six are placed on +5V as inferred.\nsheet 1: 7D: three of its four gates are drawn (outputs 1, 4, 13); the gate 8,9>10 is not on the page.\nsheet 1: Oscillator: 7B pins 10, 12 and 13 are joined (two dots) to the 2,2 uF capacitor (other end on a ground symbol) and to the 390 ohm resistor; the other end of the resistor is on the output 7B pin 8 (dot) and 10D pin 5. The fourth input, pin 9, is TEST with level digit 1. The page prints \"1,2 ms ~800Hz\" beside it.\nsheet 1: Circle 32 is printed SECT with level digit 0; it is on the same wire as SC~ (the 0 output, pin 12, of the first 16D half). The net has the name at the driver's diamond, SC~.\nsheet 1: 16D first half: pins 6 and 7 with 100 pF between them and 22K from pin 7 to a supply bar; inputs pin 9 (from 13D pin 10) and pin 10 (VB), pin 11 VB; outputs marked 0 (pin 12) and 1 (pin 5). Second half: pins 14 and 15 with 100 pF and 47K; inputs pin 1 (the SCP~ wire, dot) and pin 2 (VB), pin 3 VB; output marked 1 = pin 13 = EXT. SECT; the output marked 0 has no wire and no number (pin 4 is not on the page).\nsheet 1: EXT. SECT is printed \"EXT. SECT\" with level digit 1 at 16D pin 13 and at 19D pin 1, and \"EXT SECT\" with level digit 1 at 4B pins 1 and 2 (joined by a dot); read as one name.\nsheet 1: VB is the name on the diamond below R-4B-1 (1k from a supply bar): a high level through 1k. Every VB end on the page is joined by that name.\nsheet 1: 10B: pins 3, 4, 5, 6 on one rail (three dots) to a ground symbol. The diamond S23~ is on the wire from 16B pin 6 to 10B pin 9 (dot).\nsheet 1: 13C: five of the six buffers are drawn (2>3, 4>5, 6>7, 12>11, 10>9); pins 14 and 13 are not on the page. Pins 1 and 15 are joined (dot) to circle 35 RSECT~.\nsheet 1: The wire from the LCW~ dot up to 19B pin 3 crosses the MDB9 line with no dot: not joined.\nsheet 1: 5A bottom: three lines at pins 2, 3, 4 (each number left of its line). Pins 2 and 4 are joined by a cross line with a dot at pin 4 to a ground symbol; the line of pin 3 crosses that line with no dot and goes down to 19C pin 6.\nsheet 1: 19D first half: 18K from pin 15 to a supply bar; no capacitor and no pin 14 are drawn. Second half: 15k from pin 7 to a supply bar; no capacitor and no pin 6 are drawn.\nsheet 1: Circle 33 is printed SB14 with level digit 1; it is on the wire of 4D pin 6 (dot), which carries the diamond ON CYLINDER with level digit 1. The net has the driver's name. Circle 22 is printed \"ON CYL.\" with level digit 0 and is the input 4D pin 4: kept as its own name ON CYL~. Circle 12 has no name of its own; it is on the wire of 10D pin 8 with the diamond ON CYLINDER and level digit 0.\nsheet 1: 10C pin 2 carries the name E15 with no level digit; 1D pin 15 is E15 with level digit 1 and is the only other E15 on the page. Pin 2 is put on E15 as inferred.\nsheet 1: 8A pin 10 goes to a ground symbol drawn sideways (the same symbol as at the 220 pF capacitor). 8A pin 1 (PH1E~, dot) and pin 2 (CL~, dot) run down to 12A pins 1 and 2; the pin 1 line crosses the CL~ line with no dot. 8A pin 9 goes round to 12A pin 10.\nsheet 1: 8A, 12A and 13B: at the top and bottom edges each pin number stands left of its line.\nsheet 1: Circle 27 SB8~ has the text (ADDRESS MISMATCH); circle 25 SB5~ has the text (PROTECT VIOLATION).\nsheet 1: Circle 5 has two names printed, SEL1 and SEL2, both with level digit 1; it is one pin with a 1k resistor to +5V. The net is named SEL1.\nsheet 1: 2A inputs from the top: pins 3 and 4 (both on PH1E~, dot), 2, 1, 5, 12, 6, 11.\nsheet 1: The name at 1D pin 10 is PH2 with level digit 1 (the digit is smudged).\nsheet 1: 1k pull-ups on the PROT lines: a full 1k resistor to a supply bar is drawn only on PROT0~ (circle 81). Each of PROT1~ ... PROT7~ (circles 83, 85, 87, 89, 91, 93, 95) has a dot with a short stub upward and no resistor drawn. OPEN: whether each stub stands for a 1k pull-up of its own. No part is written for them.\nsheet 1: 15A: the cascade inputs (pins 2, 3, 4) are not on the page. Its outputs A>B pin 5, A=B pin 6, A<B pin 7 go to 13B pins 4, 3, 2 (three lines followed one by one; they do not cross).\nsheet 1: Circles 69 OP.IND, 71 ERROR IND, 79 FORMAT ON, 59 READ IND, 57 WRITE IND, 65 PARITY IND, 67 COMP IND (all level digit 0) are drawn as a list at the left with no wire to anything on the card.\nsheet 1: No supply pins of the chips are drawn on this page; none are written. Diamonds without text on DA0-DA4, DA8-DA15, CL~, READ GATE~, B15 and PH1-PH7 only mark that the signal is used elsewhere on the page."
  },
  "parts": [
    {
      "ref": "8A",
      "type": "74165",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "74164",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "74165",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "7485",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "7485",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5A",
      "type": "7485",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19B",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1D",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16D",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "7413",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19C",
      "type": "7486",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4D",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13D",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10D",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7D",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19D",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-13B-1",
      "type": "C",
      "confidence": "read",
      "value": "220PF",
      "page": "1"
    },
    {
      "ref": "C-16D-1",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-16D-2",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-7B-1",
      "type": "C",
      "confidence": "read",
      "value": "2.2UF",
      "page": "1"
    },
    {
      "ref": "R-16D-1",
      "type": "R",
      "confidence": "read",
      "value": "22KOHM",
      "page": "1"
    },
    {
      "ref": "R-16D-2",
      "type": "R",
      "confidence": "read",
      "value": "47KOHM",
      "page": "1"
    },
    {
      "ref": "R-18A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-19D-1",
      "type": "R",
      "confidence": "read",
      "value": "18KOHM",
      "page": "1"
    },
    {
      "ref": "R-19D-2",
      "type": "R",
      "confidence": "read",
      "value": "15KOHM",
      "page": "1"
    },
    {
      "ref": "R-4B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-4B-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-7B-1",
      "type": "R",
      "confidence": "read",
      "value": "390OHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "7B/8",
      "part": "7B",
      "kind": "nand",
      "inputs": [
        10,
        12,
        13,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "7B/6",
      "part": "7B",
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
      "id": "2A/8",
      "part": "2A",
      "kind": "nand",
      "inputs": [
        3,
        4,
        2,
        1,
        5,
        12,
        6,
        11
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "19C/3",
      "part": "19C",
      "kind": "other",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "19C/6",
      "part": "19C",
      "kind": "other",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "1B/11",
      "part": "1B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "1B/8",
      "part": "1B",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "1B/6",
      "part": "1B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "1B/3",
      "part": "1B",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "1C/6",
      "part": "1C",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "1C/8",
      "part": "1C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "1C/3",
      "part": "1C",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "1C/11",
      "part": "1C",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "4D/3",
      "part": "4D",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "4D/8",
      "part": "4D",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4D/11",
      "part": "4D",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "4D/6",
      "part": "4D",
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
        10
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
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "7C/3",
      "part": "7C",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "7C/11",
      "part": "7C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "13D/10",
      "part": "13D",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "13D/4",
      "part": "13D",
      "kind": "nor",
      "inputs": [
        6,
        5
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "13D/13",
      "part": "13D",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "13D/1",
      "part": "13D",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "16C/1",
      "part": "16C",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "16C/4",
      "part": "16C",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "16C/10",
      "part": "16C",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "16C/13",
      "part": "16C",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "7D/1",
      "part": "7D",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "7D/13",
      "part": "7D",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "7D/4",
      "part": "7D",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "4C/10",
      "part": "4C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "4C/6",
      "part": "4C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4C/2",
      "part": "4C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "4C/4",
      "part": "4C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "4C/12",
      "part": "4C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "4C/8",
      "part": "4C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10D/6",
      "part": "10D",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10D/4",
      "part": "10D",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "10D/2",
      "part": "10D",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "10D/12",
      "part": "10D",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "10D/8",
      "part": "10D",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10D/10",
      "part": "10D",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "16B/4",
      "part": "16B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "16B/6",
      "part": "16B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16B/8",
      "part": "16B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "16B/10",
      "part": "16B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "16B/12",
      "part": "16B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "16B/2",
      "part": "16B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "18A/8",
      "part": "18A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "18A/10",
      "part": "18A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "18A/6",
      "part": "18A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "18A/4",
      "part": "18A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "18A/12",
      "part": "18A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "18A/2",
      "part": "18A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "7B_10",
      "active": "none",
      "pins": [
        {
          "at": "7B.10",
          "confidence": "read"
        },
        {
          "at": "7B.12",
          "confidence": "read"
        },
        {
          "at": "7B.13",
          "confidence": "read"
        },
        {
          "at": "C-7B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-7B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "C-7B-1.2",
          "confidence": "read"
        },
        {
          "at": "10B.3",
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
          "at": "10B.6",
          "confidence": "read"
        },
        {
          "at": "5A.2",
          "confidence": "read"
        },
        {
          "at": "5A.4",
          "confidence": "read"
        },
        {
          "at": "8A.10",
          "confidence": "read"
        },
        {
          "at": "C-13B-1.2",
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
          "at": "P.94",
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
          "at": "R-7B-1.2",
          "confidence": "read"
        },
        {
          "at": "10D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TEST",
      "active": "high",
      "pins": [
        {
          "at": "P.23",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "read"
        },
        {
          "at": "10D.3",
          "confidence": "read"
        },
        {
          "at": "13D.5",
          "confidence": "read"
        },
        {
          "at": "16C.3",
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
          "at": "10D.4",
          "confidence": "read"
        },
        {
          "at": "4D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10D_6",
      "active": "none",
      "pins": [
        {
          "at": "10D.6",
          "confidence": "read"
        },
        {
          "at": "13D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SECTOR CLOCK",
      "active": "low",
      "printed": "SECTOR CLOCK~",
      "pins": [
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "13D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13D_4",
      "active": "none",
      "pins": [
        {
          "at": "13D.4",
          "confidence": "read"
        },
        {
          "at": "13D.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SCP",
      "active": "low",
      "printed": "SCP~",
      "pins": [
        {
          "at": "13D.10",
          "confidence": "read"
        },
        {
          "at": "16D.9",
          "confidence": "read"
        },
        {
          "at": "16D.1",
          "confidence": "read"
        },
        {
          "at": "19D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VB",
      "active": "high",
      "pins": [
        {
          "at": "16D.10",
          "confidence": "read"
        },
        {
          "at": "16D.11",
          "confidence": "read"
        },
        {
          "at": "16D.2",
          "confidence": "read"
        },
        {
          "at": "16D.3",
          "confidence": "read"
        },
        {
          "at": "10B.7",
          "confidence": "read"
        },
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "10C.10",
          "confidence": "read"
        },
        {
          "at": "19B.1",
          "confidence": "read"
        },
        {
          "at": "19B.4",
          "confidence": "read"
        },
        {
          "at": "19B.13",
          "confidence": "read"
        },
        {
          "at": "19B.10",
          "confidence": "read"
        },
        {
          "at": "19D.3",
          "confidence": "read"
        },
        {
          "at": "1D.9",
          "confidence": "read"
        },
        {
          "at": "10C.4",
          "confidence": "read"
        },
        {
          "at": "19D.10",
          "confidence": "read"
        },
        {
          "at": "19D.11",
          "confidence": "read"
        },
        {
          "at": "R-4B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_6",
      "active": "none",
      "pins": [
        {
          "at": "16D.6",
          "confidence": "read"
        },
        {
          "at": "C-16D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_7",
      "active": "none",
      "pins": [
        {
          "at": "16D.7",
          "confidence": "read"
        },
        {
          "at": "C-16D-1.2",
          "confidence": "read"
        },
        {
          "at": "R-16D-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-16D-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-16D-2.1",
          "confidence": "inferred"
        },
        {
          "at": "R-19D-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-19D-2.1",
          "confidence": "inferred"
        },
        {
          "at": "R-4B-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-4B-2.1",
          "confidence": "read"
        },
        {
          "at": "R-18A-1.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "SC",
      "active": "low",
      "printed": "SC~",
      "pins": [
        {
          "at": "16D.12",
          "confidence": "read"
        },
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "13D.11",
          "confidence": "read"
        },
        {
          "at": "10C.1",
          "confidence": "read"
        },
        {
          "at": "1D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SC",
      "active": "high",
      "pins": [
        {
          "at": "16D.5",
          "confidence": "read"
        },
        {
          "at": "16C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_14",
      "active": "none",
      "pins": [
        {
          "at": "16D.14",
          "confidence": "read"
        },
        {
          "at": "C-16D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_15",
      "active": "none",
      "pins": [
        {
          "at": "16D.15",
          "confidence": "read"
        },
        {
          "at": "C-16D-2.2",
          "confidence": "read"
        },
        {
          "at": "R-16D-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EXT. SECT",
      "active": "high",
      "pins": [
        {
          "at": "16D.13",
          "confidence": "read"
        },
        {
          "at": "19D.1",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        },
        {
          "at": "4B.2",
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
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "16C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_1",
      "active": "none",
      "pins": [
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "16B.3",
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
          "at": "16B.4",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        },
        {
          "at": "10C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SC0",
      "active": "high",
      "pins": [
        {
          "at": "10B.14",
          "confidence": "read"
        },
        {
          "at": "7B.1",
          "confidence": "read"
        },
        {
          "at": "13C.2",
          "confidence": "read"
        },
        {
          "at": "5A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SC1",
      "active": "high",
      "pins": [
        {
          "at": "10B.13",
          "confidence": "read"
        },
        {
          "at": "7B.2",
          "confidence": "read"
        },
        {
          "at": "13C.4",
          "confidence": "read"
        },
        {
          "at": "5A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SC2",
      "active": "high",
      "pins": [
        {
          "at": "10B.12",
          "confidence": "read"
        },
        {
          "at": "7B.4",
          "confidence": "read"
        },
        {
          "at": "13C.6",
          "confidence": "read"
        },
        {
          "at": "5A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SC3",
      "active": "high",
      "pins": [
        {
          "at": "10B.11",
          "confidence": "read"
        },
        {
          "at": "18A.11",
          "confidence": "read"
        },
        {
          "at": "13C.12",
          "confidence": "read"
        },
        {
          "at": "5A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_10",
      "active": "none",
      "pins": [
        {
          "at": "18A.10",
          "confidence": "read"
        },
        {
          "at": "7B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SS",
      "active": "low",
      "printed": "SS~",
      "pins": [
        {
          "at": "7B.6",
          "confidence": "read"
        },
        {
          "at": "16C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SC4",
      "active": "low",
      "printed": "SC4~",
      "pins": [
        {
          "at": "10C.8",
          "confidence": "read"
        },
        {
          "at": "10C.12",
          "confidence": "read"
        },
        {
          "at": "16C.6",
          "confidence": "read"
        },
        {
          "at": "19C.5",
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
          "at": "16B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S23",
      "active": "low",
      "printed": "S23~",
      "pins": [
        {
          "at": "16B.6",
          "confidence": "read"
        },
        {
          "at": "10B.9",
          "confidence": "read"
        },
        {
          "at": "13D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SCC",
      "active": "high",
      "pins": [
        {
          "at": "10B.15",
          "confidence": "read"
        },
        {
          "at": "13D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13D_13",
      "active": "none",
      "pins": [
        {
          "at": "13D.13",
          "confidence": "read"
        },
        {
          "at": "13D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13D_1",
      "active": "none",
      "pins": [
        {
          "at": "13D.1",
          "confidence": "read"
        },
        {
          "at": "10C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SC4",
      "active": "high",
      "pins": [
        {
          "at": "10C.9",
          "confidence": "read"
        },
        {
          "at": "13C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB0",
      "active": "high",
      "pins": [
        {
          "at": "13C.3",
          "confidence": "read"
        },
        {
          "at": "P.60",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB1",
      "active": "high",
      "pins": [
        {
          "at": "13C.5",
          "confidence": "read"
        },
        {
          "at": "P.61",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB2",
      "active": "high",
      "pins": [
        {
          "at": "13C.7",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB3",
      "active": "high",
      "pins": [
        {
          "at": "13C.11",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB4",
      "active": "high",
      "pins": [
        {
          "at": "13C.9",
          "confidence": "read"
        },
        {
          "at": "P.73",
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
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "13C.1",
          "confidence": "read"
        },
        {
          "at": "13C.15",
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
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "19B.3",
          "confidence": "read"
        },
        {
          "at": "19B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB9",
      "active": "high",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "19B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB9",
      "active": "high",
      "pins": [
        {
          "at": "19B.5",
          "confidence": "read"
        },
        {
          "at": "P.28",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB10",
      "active": "high",
      "pins": [
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "19B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MB10",
      "active": "high",
      "pins": [
        {
          "at": "19B.9",
          "confidence": "read"
        },
        {
          "at": "P.30",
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
          "at": "8A.11",
          "confidence": "read"
        },
        {
          "at": "5A.10",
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
          "at": "8A.12",
          "confidence": "read"
        },
        {
          "at": "5A.12",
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
          "at": "8A.13",
          "confidence": "read"
        },
        {
          "at": "5A.13",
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
          "at": "8A.14",
          "confidence": "read"
        },
        {
          "at": "5A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA4",
      "active": "high",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "8A.3",
          "confidence": "read"
        },
        {
          "at": "19C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA5",
      "active": "high",
      "pins": [
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "8A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA6",
      "active": "high",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "8A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA7",
      "active": "high",
      "pins": [
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "8A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19C_6",
      "active": "none",
      "pins": [
        {
          "at": "19C.6",
          "confidence": "read"
        },
        {
          "at": "5A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5A_6",
      "active": "none",
      "pins": [
        {
          "at": "5A.6",
          "confidence": "read"
        },
        {
          "at": "19D.2",
          "confidence": "read"
        },
        {
          "at": "7C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19D_15",
      "active": "none",
      "pins": [
        {
          "at": "19D.15",
          "confidence": "read"
        },
        {
          "at": "R-19D-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19D_13",
      "active": "none",
      "pins": [
        {
          "at": "19D.13",
          "confidence": "read"
        },
        {
          "at": "7C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ON CYLINDER",
      "active": "high",
      "pins": [
        {
          "at": "4D.6",
          "confidence": "read"
        },
        {
          "at": "10D.9",
          "confidence": "read"
        },
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "7C.5",
          "confidence": "read"
        },
        {
          "at": "1D.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ON CYLINDER",
      "active": "low",
      "printed": "ON CYLINDER~",
      "pins": [
        {
          "at": "10D.8",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "7D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ON CYL",
      "active": "low",
      "printed": "ON CYL~",
      "pins": [
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "4D.4",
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
          "at": "7C.6",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ GATE",
      "active": "low",
      "printed": "READ GATE~",
      "pins": [
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "4C.5",
          "confidence": "read"
        },
        {
          "at": "1C.4",
          "confidence": "read"
        },
        {
          "at": "7D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7D_4",
      "active": "none",
      "pins": [
        {
          "at": "7D.4",
          "confidence": "read"
        },
        {
          "at": "7C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "COMPA",
      "active": "low",
      "printed": "COMPA~",
      "pins": [
        {
          "at": "7C.3",
          "confidence": "read"
        },
        {
          "at": "7D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH2",
      "active": "low",
      "printed": "PH2~",
      "pins": [
        {
          "at": "18A.8",
          "confidence": "read"
        },
        {
          "at": "8A.15",
          "confidence": "read"
        },
        {
          "at": "12A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH1E",
      "active": "low",
      "printed": "PH1E~",
      "pins": [
        {
          "at": "1C.11",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        },
        {
          "at": "2A.3",
          "confidence": "read"
        },
        {
          "at": "2A.4",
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
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        },
        {
          "at": "7D.12",
          "confidence": "read"
        },
        {
          "at": "16C.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_9",
      "active": "none",
      "pins": [
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "12A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA8",
      "active": "high",
      "pins": [
        {
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "12A.11",
          "confidence": "read"
        },
        {
          "at": "15A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA9",
      "active": "high",
      "pins": [
        {
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "12A.12",
          "confidence": "read"
        },
        {
          "at": "15A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA10",
      "active": "high",
      "pins": [
        {
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        },
        {
          "at": "15A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA11",
      "active": "high",
      "pins": [
        {
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "12A.14",
          "confidence": "read"
        },
        {
          "at": "15A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA12",
      "active": "high",
      "pins": [
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "13B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA13",
      "active": "high",
      "pins": [
        {
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "13B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA14",
      "active": "high",
      "pins": [
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "12A.5",
          "confidence": "read"
        },
        {
          "at": "13B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA15",
      "active": "high",
      "pins": [
        {
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "12A.6",
          "confidence": "read"
        },
        {
          "at": "13B.1",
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
          "at": "19C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRD",
      "active": "high",
      "pins": [
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "19C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EQUAL BIT",
      "active": "low",
      "printed": "EQUAL BIT~",
      "pins": [
        {
          "at": "19C.3",
          "confidence": "read"
        },
        {
          "at": "7D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7D_13",
      "active": "none",
      "pins": [
        {
          "at": "7D.13",
          "confidence": "read"
        },
        {
          "at": "4D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLA",
      "active": "low",
      "printed": "CLA~",
      "pins": [
        {
          "at": "4D.3",
          "confidence": "read"
        },
        {
          "at": "1D.2",
          "confidence": "read"
        },
        {
          "at": "10D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "E15",
      "active": "high",
      "pins": [
        {
          "at": "1D.15",
          "confidence": "read"
        },
        {
          "at": "10C.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "10D_2",
      "active": "none",
      "pins": [
        {
          "at": "10D.2",
          "confidence": "read"
        },
        {
          "at": "10C.3",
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
          "at": "7C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7D_1",
      "active": "none",
      "pins": [
        {
          "at": "7D.1",
          "confidence": "read"
        },
        {
          "at": "7C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10D_12",
      "active": "none",
      "pins": [
        {
          "at": "10D.12",
          "confidence": "read"
        },
        {
          "at": "7D.3",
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
          "at": "7C.8",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH1",
      "active": "high",
      "pins": [
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "1C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH2",
      "active": "high",
      "pins": [
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "18A.9",
          "confidence": "read"
        },
        {
          "at": "4D.1",
          "confidence": "read"
        },
        {
          "at": "1D.10",
          "confidence": "read"
        },
        {
          "at": "1B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH3",
      "active": "high",
      "pins": [
        {
          "at": "4B.5",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "10D.13",
          "confidence": "read"
        },
        {
          "at": "1B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH4",
      "active": "high",
      "pins": [
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "1B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH5",
      "active": "high",
      "pins": [
        {
          "at": "4B.10",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "4D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH6",
      "active": "high",
      "pins": [
        {
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "1B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH7",
      "active": "high",
      "pins": [
        {
          "at": "4B.12",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "4D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH8",
      "active": "high",
      "pins": [
        {
          "at": "4B.13",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B215",
      "active": "low",
      "printed": "B215~",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "4C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_10",
      "active": "none",
      "pins": [
        {
          "at": "4C.10",
          "confidence": "read"
        },
        {
          "at": "1C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_6",
      "active": "none",
      "pins": [
        {
          "at": "1C.6",
          "confidence": "read"
        },
        {
          "at": "1C.2",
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
          "at": "1C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ONES CATCH",
      "active": "low",
      "printed": "ONES CATCH~",
      "pins": [
        {
          "at": "P.31",
          "confidence": "read"
        },
        {
          "at": "4C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_2",
      "active": "none",
      "pins": [
        {
          "at": "4C.2",
          "confidence": "read"
        },
        {
          "at": "1C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_8",
      "active": "none",
      "pins": [
        {
          "at": "1C.8",
          "confidence": "read"
        },
        {
          "at": "1C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EG",
      "active": "high",
      "pins": [
        {
          "at": "1C.3",
          "confidence": "read"
        },
        {
          "at": "1C.12",
          "confidence": "read"
        },
        {
          "at": "1B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B15",
      "active": "high",
      "pins": [
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "1B.13",
          "confidence": "read"
        },
        {
          "at": "1B.10",
          "confidence": "read"
        },
        {
          "at": "1B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_11",
      "active": "none",
      "pins": [
        {
          "at": "1B.11",
          "confidence": "read"
        },
        {
          "at": "2A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_8",
      "active": "none",
      "pins": [
        {
          "at": "1B.8",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_6",
      "active": "none",
      "pins": [
        {
          "at": "1B.6",
          "confidence": "read"
        },
        {
          "at": "2A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B2047",
      "active": "low",
      "printed": "B2047~",
      "pins": [
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "4C.3",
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
          "at": "4D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4D_8",
      "active": "none",
      "pins": [
        {
          "at": "4D.8",
          "confidence": "read"
        },
        {
          "at": "2A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_3",
      "active": "none",
      "pins": [
        {
          "at": "1B.3",
          "confidence": "read"
        },
        {
          "at": "2A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B1",
      "active": "low",
      "printed": "B1~",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "4C.13",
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
          "at": "4D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4D_11",
      "active": "none",
      "pins": [
        {
          "at": "4D.11",
          "confidence": "read"
        },
        {
          "at": "2A.11",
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
          "at": "4C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLBC",
      "active": "low",
      "printed": "CLBC~",
      "pins": [
        {
          "at": "4C.8",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "16C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_10",
      "active": "none",
      "pins": [
        {
          "at": "16C.10",
          "confidence": "read"
        },
        {
          "at": "16C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_13",
      "active": "none",
      "pins": [
        {
          "at": "16C.13",
          "confidence": "read"
        },
        {
          "at": "4B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLP",
      "active": "low",
      "printed": "CLP~",
      "pins": [
        {
          "at": "19D.12",
          "confidence": "read"
        },
        {
          "at": "4B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19D_7",
      "active": "none",
      "pins": [
        {
          "at": "19D.7",
          "confidence": "read"
        },
        {
          "at": "R-19D-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SEL1",
      "active": "high",
      "pins": [
        {
          "at": "R-4B-2.2",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PROT0",
      "active": "low",
      "printed": "PROT0~",
      "pins": [
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "18A.5",
          "confidence": "read"
        },
        {
          "at": "R-18A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_6",
      "active": "none",
      "pins": [
        {
          "at": "18A.6",
          "confidence": "read"
        },
        {
          "at": "15A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PROT1",
      "active": "low",
      "printed": "PROT1~",
      "pins": [
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "18A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_4",
      "active": "none",
      "pins": [
        {
          "at": "18A.4",
          "confidence": "read"
        },
        {
          "at": "15A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PROT2",
      "active": "low",
      "printed": "PROT2~",
      "pins": [
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "18A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_12",
      "active": "none",
      "pins": [
        {
          "at": "18A.12",
          "confidence": "read"
        },
        {
          "at": "15A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PROT3",
      "active": "low",
      "printed": "PROT3~",
      "pins": [
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "18A.1",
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
          "at": "15A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15A_5",
      "active": "none",
      "pins": [
        {
          "at": "15A.5",
          "confidence": "read"
        },
        {
          "at": "13B.4",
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
          "at": "13B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15A_7",
      "active": "none",
      "pins": [
        {
          "at": "15A.7",
          "confidence": "read"
        },
        {
          "at": "13B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PROT4",
      "active": "low",
      "printed": "PROT4~",
      "pins": [
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "16B.9",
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
          "at": "13B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PROT5",
      "active": "low",
      "printed": "PROT5~",
      "pins": [
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "16B.11",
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
          "at": "13B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PROT6",
      "active": "low",
      "printed": "PROT6~",
      "pins": [
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "16B.13",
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
          "at": "13B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PROT7",
      "active": "low",
      "printed": "PROT7~",
      "pins": [
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16B_2",
      "active": "none",
      "pins": [
        {
          "at": "16B.2",
          "confidence": "read"
        },
        {
          "at": "13B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13B_5",
      "active": "none",
      "pins": [
        {
          "at": "13B.5",
          "confidence": "read"
        },
        {
          "at": "C-13B-1.1",
          "confidence": "read"
        },
        {
          "at": "7C.12",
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
          "at": "10D.11",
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
          "at": "7C.13",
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
          "at": "7C.11",
          "confidence": "read"
        },
        {
          "at": "P.25",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OP.IND",
      "active": "low",
      "printed": "OP.IND~",
      "pins": [
        {
          "at": "P.69",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ERROR IND",
      "active": "low",
      "printed": "ERROR IND~",
      "pins": [
        {
          "at": "P.71",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FORMAT ON",
      "active": "low",
      "printed": "FORMAT ON~",
      "pins": [
        {
          "at": "P.79",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ IND",
      "active": "low",
      "printed": "READ IND~",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE IND",
      "active": "low",
      "printed": "WRITE IND~",
      "pins": [
        {
          "at": "P.57",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PARITY IND",
      "active": "low",
      "printed": "PARITY IND~",
      "pins": [
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "COMP IND",
      "active": "low",
      "printed": "COMP IND~",
      "pins": [
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1038",
    "partNumber": "322037",
    "title": "Disc Sequence",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Disc sequencer.",
    "printVersion": "IV",
    "ecoVersion": "1",
    "printVersions": [
      {
        "print": "IV",
        "eco": "1"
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322037.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322037.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322037.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322037.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322037.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322037.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322037.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322037.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322037.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322037.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322037.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322037.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1038-disc-sequence-files/sources/2A38-p48.png",
      "title": "2A38 DISC SEQUENCE (book page 48)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 48,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "DISC SEQUENCE",
      "source": 1,
      "sheetNumber": "2A38"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1777,
      "y": 207,
      "width": 123,
      "height": 481,
      "kind": "chip",
      "ref": "8A",
      "by": "tool",
      "score": 0.77
    },
    {
      "source": 1,
      "x": 3057,
      "y": 1119,
      "width": 124,
      "height": 475,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.681
    },
    {
      "source": 1,
      "x": 1778,
      "y": 829,
      "width": 123,
      "height": 478,
      "kind": "chip",
      "ref": "12A",
      "by": "tool",
      "score": 0.784
    },
    {
      "source": 1,
      "x": 1899,
      "y": 1447,
      "width": 122,
      "height": 361,
      "kind": "chip",
      "ref": "15A",
      "by": "tool",
      "score": 0.825
    },
    {
      "source": 1,
      "x": 1899,
      "y": 1948,
      "width": 123,
      "height": 360,
      "kind": "chip",
      "ref": "13B",
      "by": "tool",
      "score": 0.792
    },
    {
      "source": 1,
      "x": 580,
      "y": 1719,
      "width": 126,
      "height": 361,
      "kind": "chip",
      "ref": "5A",
      "by": "tool",
      "score": 0.909
    },
    {
      "source": 1,
      "x": 1153,
      "y": 1215,
      "width": 95,
      "height": 184,
      "kind": "chip",
      "ref": "19B",
      "by": "tool",
      "score": 0.51
    },
    {
      "source": 1,
      "x": 1154,
      "y": 1509,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "ref": "19B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 577,
      "y": 864,
      "width": 95,
      "height": 360,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0.608
    },
    {
      "source": 1,
      "x": 2578,
      "y": 530,
      "width": 94,
      "height": 360,
      "kind": "chip",
      "ref": "1D",
      "by": "tool",
      "score": 0.655
    },
    {
      "source": 1,
      "x": 1150,
      "y": 255,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "ref": "16D",
      "by": "tool",
      "score": 0.426
    },
    {
      "source": 1,
      "x": 819,
      "y": 257,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "ref": "16D",
      "by": "tool",
      "score": 0.376
    },
    {
      "source": 1,
      "x": 1181,
      "y": 596,
      "width": 66,
      "height": 360,
      "kind": "chip",
      "ref": "13C",
      "by": "tool",
      "score": 0.802
    },
    {
      "source": 1,
      "x": 424,
      "y": 333,
      "width": 35,
      "height": 125,
      "kind": "gate",
      "ref": "7B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.592
    },
    {
      "source": 1,
      "x": 942,
      "y": 1026,
      "width": 34,
      "height": 124,
      "kind": "gate",
      "ref": "7B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.423
    },
    {
      "source": 1,
      "x": 492,
      "y": 2162,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "ref": "19C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.831
    },
    {
      "source": 1,
      "x": 2104,
      "y": 931,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "ref": "19C",
      "gateKind": "other",
      "by": "tool",
      "score": 0.575
    },
    {
      "source": 1,
      "x": 2580,
      "y": 1282,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "1B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.476
    },
    {
      "source": 1,
      "x": 2580,
      "y": 1635,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "1B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.584
    },
    {
      "source": 1,
      "x": 2580,
      "y": 1458,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "1B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.455
    },
    {
      "source": 1,
      "x": 2580,
      "y": 1370,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "1B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.368
    },
    {
      "source": 1,
      "x": 1035,
      "y": 1967,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "7C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.344
    },
    {
      "source": 1,
      "x": 2458,
      "y": 218,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "7C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.41
    },
    {
      "source": 1,
      "x": 825,
      "y": 2175,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "7C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.658
    },
    {
      "source": 1,
      "x": 2345,
      "y": 2198,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "7C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.425
    },
    {
      "source": 1,
      "x": 2430,
      "y": 1181,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "1C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.602
    },
    {
      "source": 1,
      "x": 2579,
      "y": 1165,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "1C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.433
    },
    {
      "source": 1,
      "x": 2312,
      "y": 1108,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "1C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.312
    },
    {
      "source": 1,
      "x": 2312,
      "y": 1195,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "1C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.472
    },
    {
      "source": 1,
      "x": 1721,
      "y": 2034,
      "width": 33,
      "height": 69,
      "kind": "gate",
      "ref": "16B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.329
    },
    {
      "source": 1,
      "x": 519,
      "y": 771,
      "width": 32,
      "height": 71,
      "kind": "gate",
      "ref": "16B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.506
    },
    {
      "source": 1,
      "x": 1720,
      "y": 1943,
      "width": 35,
      "height": 71,
      "kind": "gate",
      "ref": "16B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.552
    },
    {
      "source": 1,
      "x": 396,
      "y": 1131,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "16B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.656
    },
    {
      "source": 1,
      "x": 1721,
      "y": 2218,
      "width": 37,
      "height": 62,
      "kind": "gate",
      "ref": "16B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.635
    },
    {
      "source": 1,
      "x": 1721,
      "y": 2127,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "16B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.447
    },
    {
      "source": 1,
      "x": 2580,
      "y": 1723,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "4D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.464
    },
    {
      "source": 1,
      "x": 2314,
      "y": 1918,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "4D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.366
    },
    {
      "source": 1,
      "x": 2580,
      "y": 1547,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "4D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.56
    },
    {
      "source": 1,
      "x": 2430,
      "y": 827,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "4D",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.514
    },
    {
      "source": 1,
      "x": 1720,
      "y": 1537,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "18A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.519
    },
    {
      "source": 1,
      "x": 1720,
      "y": 1625,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "18A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.51
    },
    {
      "source": 1,
      "x": 1720,
      "y": 1448,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "18A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.474
    },
    {
      "source": 1,
      "x": 790,
      "y": 1103,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "18A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.581
    },
    {
      "source": 1,
      "x": 1716,
      "y": 119,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "18A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.576
    },
    {
      "source": 1,
      "x": 1720,
      "y": 1714,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "18A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.585
    },
    {
      "source": 1,
      "x": 338,
      "y": 1469,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "13D",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.61
    },
    {
      "source": 1,
      "x": 458,
      "y": 1454,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "13D",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.721
    },
    {
      "source": 1,
      "x": 696,
      "y": 372,
      "width": 35,
      "height": 70,
      "kind": "gate",
      "ref": "13D",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.601
    },
    {
      "source": 1,
      "x": 576,
      "y": 481,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "13D",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.617
    },
    {
      "source": 1,
      "x": 2250,
      "y": 561,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "10D",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.524
    },
    {
      "source": 1,
      "x": 575,
      "y": 363,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "ref": "10D",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.597
    },
    {
      "source": 1,
      "x": 2161,
      "y": 266,
      "width": 36,
      "height": 63,
      "kind": "gate",
      "ref": "10D",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.61
    },
    {
      "source": 1,
      "x": 576,
      "y": 599,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "ref": "10D",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.54
    },
    {
      "source": 1,
      "x": 2225,
      "y": 2244,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "ref": "10D",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.603
    },
    {
      "source": 1,
      "x": 2433,
      "y": 1911,
      "width": 34,
      "height": 73,
      "kind": "gate",
      "ref": "10D",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.642
    },
    {
      "source": 1,
      "x": 2878,
      "y": 1471,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "4C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.571
    },
    {
      "source": 1,
      "x": 2432,
      "y": 1710,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "4C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.567
    },
    {
      "source": 1,
      "x": 2432,
      "y": 1533,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "4C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.584
    },
    {
      "source": 1,
      "x": 2194,
      "y": 1271,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "4C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.695
    },
    {
      "source": 1,
      "x": 2193,
      "y": 1183,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "4C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.609
    },
    {
      "source": 1,
      "x": 2193,
      "y": 1058,
      "width": 33,
      "height": 71,
      "kind": "gate",
      "ref": "4C",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.572
    },
    {
      "source": 1,
      "x": 277,
      "y": 1132,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "16C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.687
    },
    {
      "source": 1,
      "x": 2859,
      "y": 1595,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "16C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.492
    },
    {
      "source": 1,
      "x": 396,
      "y": 779,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "ref": "16C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.612
    },
    {
      "source": 1,
      "x": 2975,
      "y": 1609,
      "width": 36,
      "height": 67,
      "kind": "gate",
      "ref": "16C",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.564
    },
    {
      "source": 1,
      "x": 2339,
      "y": 471,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "7D",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.506
    },
    {
      "source": 1,
      "x": 2252,
      "y": 842,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "7D",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.698
    },
    {
      "source": 1,
      "x": 703,
      "y": 2251,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "7D",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.702
    },
    {
      "source": 1,
      "x": 824,
      "y": 1865,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "ref": "19D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3095,
      "y": 1697,
      "width": 95,
      "height": 184,
      "kind": "chip",
      "ref": "19D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2279,
      "y": 204,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "10C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 579,
      "y": 1394,
      "width": 96,
      "height": 183,
      "kind": "chip",
      "ref": "10C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2756,
      "y": 1356,
      "width": 37,
      "height": 241,
      "kind": "gate",
      "ref": "2A",
      "gate": 1,
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 48,
        "sheetNumber": "2A38",
        "revision": "1038/IV",
        "title": "DISC SEQUENCE",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322037-1.jpg",
        "catalogueFile": "322037/322037-Component Side - PCB Version IV old.jpg",
        "side": "component",
        "version": "IV",
        "variant": "old",
        "caption": "Component side, PCB version IV, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322037-2.jpg",
        "catalogueFile": "322037/322037-Solder Side - PCB Version IV old.jpg",
        "side": "solder",
        "version": "IV",
        "variant": "old",
        "caption": "Solder side, PCB version IV, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322037-3.jpg",
        "catalogueFile": "322037/322037-Component Side - PCB Version IV new.jpg",
        "side": "component",
        "version": "IV",
        "variant": "new",
        "caption": "Component side, PCB version IV, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322037-4.jpg",
        "catalogueFile": "322037/322037-Solder Side - PCB Version IV new.jpg",
        "side": "solder",
        "version": "IV",
        "variant": "new",
        "caption": "Solder side, PCB version IV, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322037.html",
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
      "x": 1777,
      "y": 207,
      "width": 123,
      "height": 481,
      "kind": "chip",
      "code": "8A",
      "type": "74165",
      "score": 0.77,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74165",
      "found": {
        "x": 1783,
        "y": 151,
        "width": 119,
        "height": 605
      }
    },
    {
      "source": 1,
      "x": 3057,
      "y": 1119,
      "width": 124,
      "height": 475,
      "kind": "chip",
      "code": "4B",
      "type": "74164",
      "readBy": "a person, 2026-12-24",
      "score": 0.681,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74164",
      "found": {
        "x": 3055,
        "y": 1125,
        "width": 126,
        "height": 514
      }
    },
    {
      "source": 1,
      "x": 1778,
      "y": 829,
      "width": 123,
      "height": 478,
      "kind": "chip",
      "code": "12A",
      "type": "74165",
      "score": 0.784,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74165",
      "found": {
        "x": 1790,
        "y": 795,
        "width": 112,
        "height": 558
      }
    },
    {
      "source": 1,
      "x": 1899,
      "y": 1447,
      "width": 122,
      "height": 361,
      "kind": "chip",
      "code": "15A",
      "type": "7485",
      "score": 0.825,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7485",
      "found": {
        "x": 1903,
        "y": 1379,
        "width": 118,
        "height": 509
      }
    },
    {
      "source": 1,
      "x": 1899,
      "y": 1948,
      "width": 123,
      "height": 360,
      "kind": "chip",
      "code": "13B",
      "type": "7485",
      "score": 0.792,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7485",
      "found": {
        "x": 1903,
        "y": 1902,
        "width": 118,
        "height": 471
      }
    },
    {
      "source": 1,
      "x": 580,
      "y": 1719,
      "width": 126,
      "height": 361,
      "kind": "chip",
      "code": "5A",
      "type": "7485",
      "score": 0.909,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7485",
      "found": {
        "x": 590,
        "y": 1675,
        "width": 113,
        "height": 462
      }
    },
    {
      "source": 1,
      "x": 1153,
      "y": 1215,
      "width": 95,
      "height": 184,
      "kind": "chip",
      "code": "19B",
      "type": "7474",
      "score": 0.51,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the flip-flop 19B, written 7474",
      "found": {
        "x": 1159,
        "y": 1175,
        "width": 86,
        "height": 573
      }
    },
    {
      "source": 1,
      "x": 577,
      "y": 864,
      "width": 95,
      "height": 360,
      "kind": "chip",
      "code": "10B",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.608,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74161",
      "found": {
        "x": 580,
        "y": 838,
        "width": 98,
        "height": 361
      }
    },
    {
      "source": 1,
      "x": 2578,
      "y": 530,
      "width": 94,
      "height": 360,
      "kind": "chip",
      "code": "1D",
      "type": "74161",
      "score": 0.655,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74161",
      "found": {
        "x": 2580,
        "y": 518,
        "width": 84,
        "height": 400
      }
    },
    {
      "source": 1,
      "x": 1150,
      "y": 255,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "code": "16D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.426,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the one-shot 16D; no type written in the box; the parts list has 2 pk 74123: 16D, 19D",
      "found": {
        "x": 1159,
        "y": 199,
        "width": 85,
        "height": 301
      }
    },
    {
      "source": 1,
      "x": 819,
      "y": 257,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "code": "16D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.376,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the one-shot 16D; no type written in the box; the parts list has 2 pk 74123: 16D, 19D",
      "found": {
        "x": 827,
        "y": 234,
        "width": 87,
        "height": 255
      }
    },
    {
      "source": 1,
      "x": 1181,
      "y": 596,
      "width": 66,
      "height": 360,
      "kind": "chip",
      "code": "13C",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.802,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8097",
      "found": {
        "x": 1181,
        "y": 641,
        "width": 65,
        "height": 281
      }
    },
    {
      "source": 1,
      "x": 424,
      "y": 333,
      "width": 35,
      "height": 125,
      "kind": "gate",
      "gate": "nand",
      "code": "7B",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0.592,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain four-input box (NAND); stored as 7413 because the parts list has 1 pk 7413 and no 7420, and one half is the 800 Hz oscillator with 2,2 uF and 390 ohm; no type is written at the symbol",
      "found": {
        "x": 423,
        "y": 340,
        "width": 45,
        "height": 108
      }
    },
    {
      "source": 1,
      "x": 492,
      "y": 2162,
      "width": 65,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "19C",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.831,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals sign and two inputs (exclusive OR); the parts list has 1 pk 7486",
      "found": {
        "x": 495,
        "y": 2157,
        "width": 56,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 942,
      "y": 1026,
      "width": 34,
      "height": 124,
      "kind": "gate",
      "gate": "nand",
      "code": "7B",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0.423,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain four-input box (NAND); stored as 7413 because the parts list has 1 pk 7413 and no 7420, and one half is the 800 Hz oscillator with 2,2 uF and 390 ohm; no type is written at the symbol",
      "found": {
        "x": 942,
        "y": 1038,
        "width": 38,
        "height": 95
      }
    },
    {
      "source": 1,
      "x": 2580,
      "y": 1282,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.476,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 4 pk 7400: 1C, 7C, 4D, 1B",
      "found": {
        "x": 2579,
        "y": 1264,
        "width": 38,
        "height": 91
      }
    },
    {
      "source": 1,
      "x": 1035,
      "y": 1967,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.344,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 4 pk 7400: 1C, 7C, 4D, 1B",
      "found": {
        "x": 1014,
        "y": 1954,
        "width": 48,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 2104,
      "y": 931,
      "width": 63,
      "height": 65,
      "kind": "gate",
      "gate": "other",
      "code": "19C",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.575,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals sign and two inputs (exclusive OR); the parts list has 1 pk 7486",
      "found": {
        "x": 2109,
        "y": 926,
        "width": 53,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2430,
      "y": 1181,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "1C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.602,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 4 pk 7400: 1C, 7C, 4D, 1B",
      "found": {
        "x": 2429,
        "y": 1169,
        "width": 40,
        "height": 83
      }
    },
    {
      "source": 1,
      "x": 2580,
      "y": 1635,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.584,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 4 pk 7400: 1C, 7C, 4D, 1B",
      "found": {
        "x": 2581,
        "y": 1626,
        "width": 41,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 2580,
      "y": 1458,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.455,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 4 pk 7400: 1C, 7C, 4D, 1B",
      "found": {
        "x": 2581,
        "y": 1447,
        "width": 41,
        "height": 78
      }
    },
    {
      "source": 1,
      "x": 2579,
      "y": 1165,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "1C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.433,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 4 pk 7400: 1C, 7C, 4D, 1B",
      "found": {
        "x": 2578,
        "y": 1153,
        "width": 38,
        "height": 82
      }
    },
    {
      "source": 1,
      "x": 2458,
      "y": 218,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.41,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 4 pk 7400: 1C, 7C, 4D, 1B",
      "found": {
        "x": 2454,
        "y": 226,
        "width": 49,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1721,
      "y": 2034,
      "width": 33,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 1716,
        "y": 2021,
        "width": 44,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2312,
      "y": 1108,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "1C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 4 pk 7400: 1C, 7C, 4D, 1B",
      "found": {
        "x": 2290,
        "y": 1099,
        "width": 46,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2580,
      "y": 1370,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.368,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 4 pk 7400: 1C, 7C, 4D, 1B",
      "found": {
        "x": 2577,
        "y": 1376,
        "width": 42,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 2312,
      "y": 1195,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "1C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.472,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 4 pk 7400: 1C, 7C, 4D, 1B",
      "found": {
        "x": 2311,
        "y": 1188,
        "width": 37,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 825,
      "y": 2175,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.658,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 4 pk 7400: 1C, 7C, 4D, 1B",
      "found": {
        "x": 824,
        "y": 2181,
        "width": 43,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2580,
      "y": 1723,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nand",
      "code": "4D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.464,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 4 pk 7400: 1C, 7C, 4D, 1B",
      "found": {
        "x": 2581,
        "y": 1714,
        "width": 34,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 2345,
      "y": 2198,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "7C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.425,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 4 pk 7400: 1C, 7C, 4D, 1B",
      "found": {
        "x": 2344,
        "y": 2196,
        "width": 35,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2314,
      "y": 1918,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.366,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 4 pk 7400: 1C, 7C, 4D, 1B",
      "found": {
        "x": 2315,
        "y": 1916,
        "width": 31,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 519,
      "y": 771,
      "width": 32,
      "height": 71,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.506,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 519,
        "y": 776,
        "width": 33,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1720,
      "y": 1537,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "18A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.519,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 1722,
        "y": 1538,
        "width": 34,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 338,
      "y": 1469,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "13D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.61,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 13D, 16C, 7D",
      "found": {
        "x": 340,
        "y": 1471,
        "width": 35,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1720,
      "y": 1625,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "18A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.51,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 1722,
        "y": 1626,
        "width": 34,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2250,
      "y": 561,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "10D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.524,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 2253,
        "y": 563,
        "width": 35,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 458,
      "y": 1454,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "13D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.721,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 13D, 16C, 7D",
      "found": {
        "x": 460,
        "y": 1456,
        "width": 35,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1720,
      "y": 1448,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "18A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.474,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 1720,
        "y": 1454,
        "width": 38,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2878,
      "y": 1471,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "4C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.571,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 2881,
        "y": 1473,
        "width": 36,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2580,
      "y": 1547,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "4D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.56,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 4 pk 7400: 1C, 7C, 4D, 1B",
      "found": {
        "x": 2582,
        "y": 1549,
        "width": 32,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 575,
      "y": 363,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "10D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.597,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 579,
        "y": 363,
        "width": 33,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2432,
      "y": 1710,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.567,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 2434,
        "y": 1711,
        "width": 33,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1720,
      "y": 1943,
      "width": 35,
      "height": 71,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.552,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 1722,
        "y": 1952,
        "width": 33,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 790,
      "y": 1103,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "18A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.581,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 792,
        "y": 1104,
        "width": 37,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 396,
      "y": 1131,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.656,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 399,
        "y": 1135,
        "width": 37,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2432,
      "y": 1533,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.584,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 2435,
        "y": 1535,
        "width": 32,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 277,
      "y": 1132,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "16C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.687,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 13D, 16C, 7D",
      "found": {
        "x": 280,
        "y": 1133,
        "width": 34,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2194,
      "y": 1271,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "4C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.695,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 2197,
        "y": 1273,
        "width": 34,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 2430,
      "y": 827,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4D",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.514,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "plain two-input box (NAND); the parts list has 4 pk 7400: 1C, 7C, 4D, 1B",
      "found": {
        "x": 2432,
        "y": 828,
        "width": 29,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2161,
      "y": 266,
      "width": 36,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "10D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.61,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 2163,
        "y": 269,
        "width": 37,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1721,
      "y": 2218,
      "width": 37,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.635,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 1724,
        "y": 2220,
        "width": 37,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 696,
      "y": 372,
      "width": 35,
      "height": 70,
      "kind": "gate",
      "gate": "nor",
      "code": "13D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.601,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 13D, 16C, 7D",
      "found": {
        "x": 698,
        "y": 380,
        "width": 32,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 576,
      "y": 599,
      "width": 36,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "10D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.54,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 578,
        "y": 606,
        "width": 39,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 2193,
      "y": 1183,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "4C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.609,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 2197,
        "y": 1186,
        "width": 34,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2225,
      "y": 2244,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "10D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.603,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 2228,
        "y": 2248,
        "width": 35,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2339,
      "y": 471,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "7D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.506,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 13D, 16C, 7D",
      "found": {
        "x": 2343,
        "y": 473,
        "width": 29,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1716,
      "y": 119,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "18A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.576,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 1718,
        "y": 126,
        "width": 39,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 2193,
      "y": 1058,
      "width": 33,
      "height": 71,
      "kind": "gate",
      "gate": "not",
      "code": "4C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.572,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 2196,
        "y": 1069,
        "width": 36,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1721,
      "y": 2127,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "16B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.447,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 1724,
        "y": 2133,
        "width": 36,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1720,
      "y": 1714,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "18A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.585,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 1723,
        "y": 1716,
        "width": 31,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2252,
      "y": 842,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "7D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.698,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 13D, 16C, 7D",
      "found": {
        "x": 2254,
        "y": 843,
        "width": 30,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2859,
      "y": 1595,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "16C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.492,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 13D, 16C, 7D",
      "found": {
        "x": 2863,
        "y": 1596,
        "width": 30,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2433,
      "y": 1911,
      "width": 34,
      "height": 73,
      "kind": "gate",
      "gate": "not",
      "code": "10D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.642,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a triangle (inverter); the parts list has 4 pk 7404: 10D, 16B, 18A, 4C",
      "found": {
        "x": 2436,
        "y": 1924,
        "width": 35,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 396,
      "y": 779,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "16C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.612,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 13D, 16C, 7D",
      "found": {
        "x": 400,
        "y": 779,
        "width": 29,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 703,
      "y": 2251,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "7D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.702,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 13D, 16C, 7D",
      "found": {
        "x": 706,
        "y": 2254,
        "width": 31,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2975,
      "y": 1609,
      "width": 36,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "16C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.564,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 13D, 16C, 7D",
      "found": {
        "x": 2979,
        "y": 1613,
        "width": 30,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 576,
      "y": 481,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "13D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.617,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with X (NOR); the parts list has 3 pk 7402: 13D, 16C, 7D",
      "found": {
        "x": 580,
        "y": 484,
        "width": 28,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 371,
      "y": 797,
      "width": 30,
      "height": 34,
      "kind": "gate",
      "gate": "nor",
      "code": "16C",
      "score": 0.334,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a pin number beside the NOR gate 16C found as a gate; the gate has its own box"
    },
    {
      "source": 1,
      "x": 824,
      "y": 1865,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "code": "19D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 19D; no type written in the box; the parts list has 2 pk 74123: 16D, 19D"
    },
    {
      "source": 1,
      "x": 3095,
      "y": 1697,
      "width": 95,
      "height": 184,
      "kind": "chip",
      "code": "19D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the one-shot 19D; no type written in the box; the parts list has 2 pk 74123: 16D, 19D"
    },
    {
      "source": 1,
      "x": 2279,
      "y": 204,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "10C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the flip-flop 10C; no type written in the box; the parts list has 2 pk 7474: 10C, 19B"
    },
    {
      "source": 1,
      "x": 579,
      "y": 1394,
      "width": 96,
      "height": 183,
      "kind": "chip",
      "code": "10C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the flip-flop 10C; no type written in the box; the parts list has 2 pk 7474: 10C, 19B"
    },
    {
      "source": 1,
      "x": 1154,
      "y": 1509,
      "width": 95,
      "height": 183,
      "kind": "chip",
      "code": "19B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the flip-flop 19B, written 7474"
    },
    {
      "source": 1,
      "x": 2756,
      "y": 1356,
      "width": 37,
      "height": 241,
      "kind": "gate",
      "code": "2A",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; plain tall box with eight inputs (NAND); the parts list has 1 pk 7430"
    }
  ]
}
