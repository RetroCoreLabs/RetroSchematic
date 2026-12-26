{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 8,
    "modified": "2026-12-25T23:45:20Z"
  },
  "sheet": {
    "id": "4A05",
    "title": "CALCOMP PLOTTER/900",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 120
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list as printed: 2 pk 7408, 1 pk 7432, 1 pk 7438, 1 pk 7474, 1 pk 74123, 1 pk 74132, 1 pk 74155, 1 pk 74S157, 1 pk 74175, 2 pk 8097, 2 pk 8098, 2 pk 8160, 1 pk 8820A, 3 pk 8831, 1 pk 1K 16pins; 21 pk, 40 Term. Loose parts: 2 stk 1K, 1 stk 10K, 1 stk 22K, 1 stk 330 ohm, 1 stk 470pF, 1 stk 510pF, 2 stk 1000pF. The 20 chip positions read on the page plus the 1K pack make 21.\nsheet 1: Gate types: the AND symbols at 1B and 6C (2 pk 7408), the OR symbols at 1C (1 pk 7432), the small boxes with a bar at the top right and the bottom left at 4C (1 pk 74132, the only two-input NAND pack in the list) and the pointed symbol at 1A (1 pk 7438). All printed pin numbers fit the shared 7400-family pinout.\nsheet 1: 16D: 8820A is printed at the first half. The printed pins fit the catalogue file 8820 (1 IN-1, 3 IN+1, 4 STROBE1, 6 OUT1; 13 IN-2, 11 IN+2, 10 STROBE2, 8 OUT2). The type is written as printed.\nsheet 1: 8831 is printed at the first half of 16A only; 14A and 12A are drawn with the same symbol (parts list: 3 pk 8831).\nsheet 1: 10D: pins 9, 10 and 11 are short stubs with their numbers printed. Pins 3 and 13 enter at the top of the box.\nsheet 1: GRANT~ (circles 9 and 8): one wire with the name on it between the two circles, nothing else on the card.\nsheet 1: 1D: pin 3 carries the printed text GND; pin 15 goes to a ground symbol; pin 1 (below the box) goes down to the INIDENT~ wire at a dot.\nsheet 1: 1D pin 4 goes to 1B pins 12 and 13 (two dots) and from the upper dot up, right and down to 4C pin 4. 1B pin 11 goes to 4C pin 5, with 1000pF to ground at a dot on the way.\nsheet 1: 1B pin 3: a dot, from it up to 1B pin 5, and right, then down to a dot: from that dot right to 1A pins 1 and 2 (joined at a dot) and down through 470pF to ground.\nsheet 1: DEQL: 7A pin 9 and 10A pin 9 are joined by one wire (down the page from the dot at 7A pin 9), with one 1K to a supply bar and the name DEQL with level digit 1.\nsheet 1: 10A: pins 6, 10, 11, 12, 13, 14 and 15 all go to one rail on the left of the box, which goes down to pin 7 and a ground symbol.\nsheet 1: DEQL goes to 6C pins 4 and 5 (two dots) and from the upper dot up, right and down to 4C pin 1. 6C pin 6 goes to 4C pin 2, with 1000pF to ground at a dot on the way. 4C pin 3 is DEDEQL~.\nsheet 1: 8D: a dashed box with the position code 8D over it. Pins 16 to 9 are printed down its left side, each on a wire to the ground rail; pins 1 to 8 are printed on the wires that leave its right side to DN2~ ... DN9~. Inside, each row is two dots. The two dots are joined by a line in the rows 13-4 (DN5~) and 10-7 (DN8~); the other six rows are open. The pin pairs fit the catalogue rule of an 8-lever switch block (lever k = pin k and pin 17-k). OPEN: whether the part is a switch block or a strap field; the parts list names no part for it.\nsheet 1: The name at 8D pin 5 is smudged; it is read DN6~ from its place between DN5~ and DN7~ and from 7A pin 12, where DN6 is clear.\nsheet 1: The wire to 8D pin 14 stops a little short of the dashed box; it is read as joined, like the other seven.\nsheet 1: 1K at the switch blocks: one 1K resistor to a supply bar is drawn on the DN2~ wire (at 8D) and one on the ID0~ wire (at 4D). The text MOTSTANDS-PAKKE (resistor pack) stands under and between the two, and the parts list has \"1 pk 1K 16pins\" beside \"2 stk 1K\" (the two single 1K: at DEQL and at H). No pin number and no position of the pack is printed. OPEN: the pack's position and pins, and whether each of the other wires DN3~ ... DN9~ and ID1~ ... ID7~ has a 1K of the pack; no resistor and no stub is drawn on them. The two drawn resistors are written as R-8D-1 and R-4D-1.\nsheet 1: The supply ends of the 1K, 10K and 22K resistors are bare bars with no text. The same bar carries the text 5V at 16D pin 11, so they are placed on +5V as inferred.\nsheet 1: 9C, upper half: pin 5 carries INTEN with level digit 0 and pin 6 INTEN with level digit 1, as printed. Lower half: pin 8 RFT with 0, pin 9 RFT with 1.\nsheet 1: BMC2~: the name at circle 55 is read letter by letter as BMC2 with level digit 0; the fourth sign has the round top of a 2 and is not drawn like the L of CL or DEQL on this page. The connector catalogue names pin 55 BMCL.\nsheet 1: BD0~ ... BD4~: the wires that end in the name with an open diamond and the wires at the circles 10, 12, 13, 14, 16 carry the same name and level and are one signal each (bus receiver inputs and bus driver outputs).\nsheet 1: 4B: pin 1 to a ground symbol, pin 15 to RS~. 12D: pin 15 to a ground symbol, pin 1 to RS~. 7B: pin 1 DR~, pin 15 CON~. 4A: pins 1 and 15 joined at two dots to IDR~.\nsheet 1: 12D: only pins 2, 3, 12, 11, 15 and 1 are drawn. 12B: pins 2, 7, 10 and 15 are not drawn.\nsheet 1: 4D: a dashed box like 8D. The code over it is read 4D; its second sign has a tail like a Q. Pins 1 to 8 are printed down the left side, each on a wire to the ground rail; pins 16 to 11 are printed at the right side on the wires to ID0~ ... ID5~. The two dots are joined by a line in the rows 1-16 (ID0~) and 4-13 (ID3~); the rows 2-15, 3-14, 5-12 and 6-11 are open.\nsheet 1: 4D pins 10 and 9: the wires of ID6~ and ID7~ are joined to each other by a bracket at the right side of the box and have no dot towards pins 7 and 8. Both names end in an open diamond and go nowhere else on the page. The one wire is written ID6~; ID7~ is the second name on it.\nsheet 1: 11C, upper box (pins 15, 4, 2, 1, 3): only a 10K from pin 15 to a supply bar is drawn; no capacitor and no pin 14. Lower box (pins 6, 7, 10, 9, 5, 11): 510pF between pins 6 and 7, 22K from pin 7 to a supply bar, and the text 3 us.\nsheet 1: XC: the name at 11C pin 5 and at the inputs of 12A is XC with level digit 1. It is not the plotter line XC1 at circle 95, which is XC1 with level digit 1.\nsheet 1: H: one 1K from a supply bar to the name H with an open diamond, drawn alone at the top of the page; it is named R-16A-1 after the nearest chip that uses H. H is printed at 10D pin 1, 9C pins 1 and 13, 12B pin 1, 7B pin 14, 11C pins 3, 10 and 11, the pins 7 of 16A, 14A and 12A, and 16D pins 4 and 10.\nsheet 1: 16A, 14A, 12A: each symbol has one input wire that splits at a dot to two input pins, two output pins to two circles, and two pins under the box joined and taken to a ground symbol. Pin 7 with H is drawn at the first symbol of each chip only. Pin 9 is not drawn anywhere.\nsheet 1: 16A pin 6 is inferred: the digit at the lower input of the first 16A symbol reads like a 5, and 5 is printed at the lower output of the same symbol. The same place on 14A and 12A is a clear 6, and pin 6 is an input in the catalogue file.\nsheet 1: 14A pin 10 is inferred: at the lower input of the second 14A symbol only a 1 can be read, the second digit runs into the box line. 12 and 13 are printed at the upper input and output; the same place on the second 16A symbol is a clear 10.\nsheet 1: 16D_3 is printed XPR with level digit 1 at circle 83. It is an input of line receiver 16D (pin 3) and is NOT the same wire as the signal XPR inside the card, which is the output of 16D pin 6 to 11C pin 2. It is named after its pin so that the two do not merge by name. Circle 82 is XPR with level digit 0, to 16D pin 1.\nsheet 1: 16D second half: pin 13 through 330 ohm to circle 77 (no name printed at 77); pin 11 to a bar with the text 5V; output pin 8 is RDY~. Circles 76 and 75 each go to a ground symbol and carry no name.\nsheet 1: No supply pins of the chips are drawn on this page; none are written. No circle 0-3 or 96-99 is drawn.\nPins drawn as unconnected stubs: 10D.10 10D.11 10D.9"
  },
  "parts": [
    {
      "ref": "1D",
      "type": "74S157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "8160",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "8160",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10D",
      "type": "74155",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11C",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9C",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12D",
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
      "ref": "4B",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "7408",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "7408",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1C",
      "type": "7432",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "74132",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1A",
      "type": "7438",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16D",
      "type": "8820A",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4D",
      "type": "SW-DIP-8",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "SW-DIP-8",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-11C-1",
      "type": "C",
      "value": "510PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-1A-1",
      "type": "C",
      "value": "470PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-1B-1",
      "type": "C",
      "value": "1000PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-6C-1",
      "type": "C",
      "value": "1000PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-11C-1",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-11C-2",
      "type": "R",
      "value": "22KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16A-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16D-1",
      "type": "R",
      "value": "330OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-4D-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-7A-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-8D-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "1B/3",
      "part": "1B",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "1B/6",
      "part": "1B",
      "kind": "and",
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
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "6C/8",
      "part": "6C",
      "kind": "and",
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
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "6C/3",
      "part": "6C",
      "kind": "and",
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
      "kind": "and",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "1C/3",
      "part": "1C",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "1C/6",
      "part": "1C",
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4C/6",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4C/8",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "4C/3",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "1A/3",
      "part": "1A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "BA1",
      "active": "low",
      "printed": "BA1~",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "10D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BBA0",
      "active": "low",
      "printed": "BBA0~",
      "pins": [
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "10D.13",
          "confidence": "read"
        },
        {
          "at": "1D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "10D.15",
          "confidence": "read"
        },
        {
          "at": "10D.14",
          "confidence": "read"
        },
        {
          "at": "1D.3",
          "confidence": "read"
        },
        {
          "at": "1D.15",
          "confidence": "read"
        },
        {
          "at": "C-1B-1.2",
          "confidence": "read"
        },
        {
          "at": "C-1A-1.2",
          "confidence": "read"
        },
        {
          "at": "7A.7",
          "confidence": "read"
        },
        {
          "at": "10A.6",
          "confidence": "read"
        },
        {
          "at": "10A.10",
          "confidence": "read"
        },
        {
          "at": "10A.11",
          "confidence": "read"
        },
        {
          "at": "10A.12",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        },
        {
          "at": "10A.14",
          "confidence": "read"
        },
        {
          "at": "10A.15",
          "confidence": "read"
        },
        {
          "at": "10A.7",
          "confidence": "read"
        },
        {
          "at": "8D.16",
          "confidence": "read"
        },
        {
          "at": "8D.15",
          "confidence": "read"
        },
        {
          "at": "8D.14",
          "confidence": "read"
        },
        {
          "at": "8D.13",
          "confidence": "read"
        },
        {
          "at": "8D.12",
          "confidence": "read"
        },
        {
          "at": "8D.11",
          "confidence": "read"
        },
        {
          "at": "8D.10",
          "confidence": "read"
        },
        {
          "at": "8D.9",
          "confidence": "read"
        },
        {
          "at": "C-6C-1.2",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        },
        {
          "at": "12D.15",
          "confidence": "read"
        },
        {
          "at": "4D.1",
          "confidence": "read"
        },
        {
          "at": "4D.2",
          "confidence": "read"
        },
        {
          "at": "4D.3",
          "confidence": "read"
        },
        {
          "at": "4D.4",
          "confidence": "read"
        },
        {
          "at": "4D.5",
          "confidence": "read"
        },
        {
          "at": "4D.6",
          "confidence": "read"
        },
        {
          "at": "4D.7",
          "confidence": "read"
        },
        {
          "at": "4D.8",
          "confidence": "read"
        },
        {
          "at": "11C.1",
          "confidence": "read"
        },
        {
          "at": "16A.2",
          "confidence": "read"
        },
        {
          "at": "16A.1",
          "confidence": "read"
        },
        {
          "at": "16A.15",
          "confidence": "read"
        },
        {
          "at": "16A.14",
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
          "at": "14A.15",
          "confidence": "read"
        },
        {
          "at": "14A.14",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        },
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEDEQL",
      "active": "low",
      "printed": "DEDEQL~",
      "pins": [
        {
          "at": "4C.3",
          "confidence": "read"
        },
        {
          "at": "10D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "10D.1",
          "confidence": "read"
        },
        {
          "at": "9C.1",
          "confidence": "read"
        },
        {
          "at": "9C.13",
          "confidence": "read"
        },
        {
          "at": "7B.14",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "11C.3",
          "confidence": "read"
        },
        {
          "at": "11C.10",
          "confidence": "read"
        },
        {
          "at": "11C.11",
          "confidence": "read"
        },
        {
          "at": "R-16A-1.2",
          "confidence": "read"
        },
        {
          "at": "16A.7",
          "confidence": "read"
        },
        {
          "at": "14A.7",
          "confidence": "read"
        },
        {
          "at": "12A.7",
          "confidence": "read"
        },
        {
          "at": "16D.4",
          "confidence": "read"
        },
        {
          "at": "16D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BAINT",
      "active": "low",
      "printed": "BAINT~",
      "pins": [
        {
          "at": "10D.12",
          "confidence": "read"
        },
        {
          "at": "12D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CW",
      "active": "low",
      "printed": "CW~",
      "pins": [
        {
          "at": "10D.7",
          "confidence": "read"
        },
        {
          "at": "9C.3",
          "confidence": "read"
        },
        {
          "at": "9C.11",
          "confidence": "read"
        },
        {
          "at": "1C.4",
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
          "at": "10D.6",
          "confidence": "read"
        },
        {
          "at": "4B.15",
          "confidence": "read"
        },
        {
          "at": "12D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW",
      "active": "low",
      "printed": "DW~",
      "pins": [
        {
          "at": "10D.5",
          "confidence": "read"
        },
        {
          "at": "12B.9",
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
          "at": "10D.4",
          "confidence": "read"
        },
        {
          "at": "7B.1",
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
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TINT",
      "active": "high",
      "pins": [
        {
          "at": "1D.12",
          "confidence": "read"
        },
        {
          "at": "1D.2",
          "confidence": "read"
        },
        {
          "at": "1D.5",
          "confidence": "read"
        },
        {
          "at": "1D.11",
          "confidence": "read"
        },
        {
          "at": "1D.14",
          "confidence": "read"
        },
        {
          "at": "1C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEQL",
      "active": "high",
      "pins": [
        {
          "at": "7A.9",
          "confidence": "read"
        },
        {
          "at": "10A.9",
          "confidence": "read"
        },
        {
          "at": "R-7A-1.2",
          "confidence": "read"
        },
        {
          "at": "1D.10",
          "confidence": "read"
        },
        {
          "at": "6C.4",
          "confidence": "read"
        },
        {
          "at": "6C.5",
          "confidence": "read"
        },
        {
          "at": "4C.1",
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
          "at": "1D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1D_4",
      "active": "none",
      "pins": [
        {
          "at": "1D.4",
          "confidence": "read"
        },
        {
          "at": "1B.12",
          "confidence": "read"
        },
        {
          "at": "1B.13",
          "confidence": "read"
        },
        {
          "at": "4C.4",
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
          "at": "C-1B-1.1",
          "confidence": "read"
        },
        {
          "at": "4C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDR",
      "active": "low",
      "printed": "IDR~",
      "pins": [
        {
          "at": "4C.6",
          "confidence": "read"
        },
        {
          "at": "6C.12",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        },
        {
          "at": "4A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INPUT",
      "active": "high",
      "pins": [
        {
          "at": "1D.7",
          "confidence": "read"
        },
        {
          "at": "7B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1D_9",
      "active": "none",
      "pins": [
        {
          "at": "1D.9",
          "confidence": "read"
        },
        {
          "at": "4C.10",
          "confidence": "read"
        },
        {
          "at": "4C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CON",
      "active": "low",
      "printed": "CON~",
      "pins": [
        {
          "at": "4C.8",
          "confidence": "read"
        },
        {
          "at": "7B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INIDENT",
      "active": "low",
      "printed": "INIDENT~",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "1D.1",
          "confidence": "read"
        },
        {
          "at": "1C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OUTIDENT",
      "active": "low",
      "printed": "OUTIDENT~",
      "pins": [
        {
          "at": "1C.3",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BAINT",
      "active": "high",
      "pins": [
        {
          "at": "12D.11",
          "confidence": "read"
        },
        {
          "at": "1B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INTEN",
      "active": "high",
      "pins": [
        {
          "at": "9C.6",
          "confidence": "read"
        },
        {
          "at": "1B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RFT",
      "active": "high",
      "pins": [
        {
          "at": "9C.9",
          "confidence": "read"
        },
        {
          "at": "1B.2",
          "confidence": "read"
        },
        {
          "at": "11C.9",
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
          "at": "1B.5",
          "confidence": "read"
        },
        {
          "at": "1A.1",
          "confidence": "read"
        },
        {
          "at": "1A.2",
          "confidence": "read"
        },
        {
          "at": "C-1A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BINT10",
      "active": "low",
      "printed": "BINT10~",
      "pins": [
        {
          "at": "1A.3",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DN2",
      "active": "low",
      "printed": "DN2~",
      "pins": [
        {
          "at": "8D.1",
          "confidence": "read"
        },
        {
          "at": "7A.1",
          "confidence": "read"
        },
        {
          "at": "R-8D-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DN3",
      "active": "low",
      "printed": "DN3~",
      "pins": [
        {
          "at": "8D.2",
          "confidence": "read"
        },
        {
          "at": "7A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DN4",
      "active": "low",
      "printed": "DN4~",
      "pins": [
        {
          "at": "8D.3",
          "confidence": "read"
        },
        {
          "at": "7A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DN5",
      "active": "low",
      "printed": "DN5~",
      "pins": [
        {
          "at": "8D.4",
          "confidence": "read"
        },
        {
          "at": "7A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DN6",
      "active": "low",
      "printed": "DN6~",
      "pins": [
        {
          "at": "8D.5",
          "confidence": "read"
        },
        {
          "at": "7A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DN7",
      "active": "low",
      "printed": "DN7~",
      "pins": [
        {
          "at": "8D.6",
          "confidence": "read"
        },
        {
          "at": "7A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DN8",
      "active": "low",
      "printed": "DN8~",
      "pins": [
        {
          "at": "8D.7",
          "confidence": "read"
        },
        {
          "at": "10A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DN9",
      "active": "low",
      "printed": "DN9~",
      "pins": [
        {
          "at": "8D.8",
          "confidence": "read"
        },
        {
          "at": "10A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA2",
      "active": "low",
      "printed": "BA2~",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "7A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA3",
      "active": "low",
      "printed": "BA3~",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "7A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA4",
      "active": "low",
      "printed": "BA4~",
      "pins": [
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "7A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA5",
      "active": "low",
      "printed": "BA5~",
      "pins": [
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "7A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA6",
      "active": "low",
      "printed": "BA6~",
      "pins": [
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "7A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA7",
      "active": "low",
      "printed": "BA7~",
      "pins": [
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "7A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA8",
      "active": "low",
      "printed": "BA8~",
      "pins": [
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA9",
      "active": "low",
      "printed": "BA9~",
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
      "name": "BIOXE",
      "active": "low",
      "printed": "BIOXE~",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "10A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-7A-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-8D-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-4D-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-11C-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-11C-2.1",
          "confidence": "inferred"
        },
        {
          "at": "R-16A-1.1",
          "confidence": "inferred"
        },
        {
          "at": "16D.11",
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
        },
        {
          "at": "4C.2",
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
          "at": "6C.8",
          "confidence": "read"
        },
        {
          "at": "6C.13",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_11",
      "active": "none",
      "pins": [
        {
          "at": "6C.11",
          "confidence": "read"
        },
        {
          "at": "9C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BBD0",
      "active": "low",
      "printed": "BBD0~",
      "pins": [
        {
          "at": "4B.5",
          "confidence": "read"
        },
        {
          "at": "9C.2",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INTEN",
      "active": "low",
      "printed": "INTEN~",
      "pins": [
        {
          "at": "9C.5",
          "confidence": "read"
        },
        {
          "at": "4B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BBD2",
      "active": "low",
      "printed": "BBD2~",
      "pins": [
        {
          "at": "4B.7",
          "confidence": "read"
        },
        {
          "at": "9C.12",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RFT",
      "active": "low",
      "printed": "RFT~",
      "pins": [
        {
          "at": "9C.8",
          "confidence": "read"
        },
        {
          "at": "4B.14",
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
          "at": "9C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OPC",
      "active": "low",
      "printed": "OPC~",
      "pins": [
        {
          "at": "11C.4",
          "confidence": "read"
        },
        {
          "at": "6C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BBD4",
      "active": "low",
      "printed": "BBD4~",
      "pins": [
        {
          "at": "4B.9",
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
          "at": "6C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BMC2",
      "active": "low",
      "printed": "BMC2~",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "6C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA0",
      "active": "low",
      "printed": "BA0~",
      "pins": [
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "4B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD0",
      "active": "low",
      "printed": "BD0~",
      "pins": [
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "7B.3",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD1",
      "active": "low",
      "printed": "BD1~",
      "pins": [
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        },
        {
          "at": "7B.5",
          "confidence": "read"
        },
        {
          "at": "4A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD2",
      "active": "low",
      "printed": "BD2~",
      "pins": [
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "7B.7",
          "confidence": "read"
        },
        {
          "at": "4A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD3",
      "active": "low",
      "printed": "BD3~",
      "pins": [
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        },
        {
          "at": "4B.13",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "read"
        },
        {
          "at": "4A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD4",
      "active": "low",
      "printed": "BD4~",
      "pins": [
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "4B.10",
          "confidence": "read"
        },
        {
          "at": "12D.3",
          "confidence": "read"
        },
        {
          "at": "4A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD5",
      "active": "low",
      "printed": "BD5~",
      "pins": [
        {
          "at": "4A.7",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C1",
      "active": "high",
      "pins": [
        {
          "at": "12B.3",
          "confidence": "read"
        },
        {
          "at": "7B.2",
          "confidence": "read"
        },
        {
          "at": "16A.4",
          "confidence": "read"
        },
        {
          "at": "16A.6",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "C2",
      "active": "high",
      "pins": [
        {
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "7B.4",
          "confidence": "read"
        },
        {
          "at": "16A.12",
          "confidence": "read"
        },
        {
          "at": "16A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C3",
      "active": "high",
      "pins": [
        {
          "at": "12B.11",
          "confidence": "read"
        },
        {
          "at": "7B.6",
          "confidence": "read"
        },
        {
          "at": "14A.4",
          "confidence": "read"
        },
        {
          "at": "14A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C4",
      "active": "high",
      "pins": [
        {
          "at": "12B.14",
          "confidence": "read"
        },
        {
          "at": "7B.10",
          "confidence": "read"
        },
        {
          "at": "14A.12",
          "confidence": "read"
        },
        {
          "at": "14A.10",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "BINPUT",
      "active": "low",
      "printed": "BINPUT~",
      "pins": [
        {
          "at": "7B.11",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BCON",
      "active": "low",
      "printed": "BCON~",
      "pins": [
        {
          "at": "7B.13",
          "confidence": "read"
        },
        {
          "at": "P.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDY",
      "active": "low",
      "printed": "RDY~",
      "pins": [
        {
          "at": "16D.8",
          "confidence": "read"
        },
        {
          "at": "12D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID0",
      "active": "low",
      "printed": "ID0~",
      "pins": [
        {
          "at": "4D.16",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "R-4D-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID1",
      "active": "low",
      "printed": "ID1~",
      "pins": [
        {
          "at": "4D.15",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID2",
      "active": "low",
      "printed": "ID2~",
      "pins": [
        {
          "at": "4D.14",
          "confidence": "read"
        },
        {
          "at": "4A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID3",
      "active": "low",
      "printed": "ID3~",
      "pins": [
        {
          "at": "4D.13",
          "confidence": "read"
        },
        {
          "at": "4A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID4",
      "active": "low",
      "printed": "ID4~",
      "pins": [
        {
          "at": "4D.12",
          "confidence": "read"
        },
        {
          "at": "4A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID5",
      "active": "low",
      "printed": "ID5~",
      "pins": [
        {
          "at": "4D.11",
          "confidence": "read"
        },
        {
          "at": "4A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ID6",
      "active": "low",
      "printed": "ID6~",
      "pins": [
        {
          "at": "4D.10",
          "confidence": "read"
        },
        {
          "at": "4D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XPR",
      "active": "high",
      "pins": [
        {
          "at": "16D.6",
          "confidence": "read"
        },
        {
          "at": "11C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_15",
      "active": "none",
      "pins": [
        {
          "at": "11C.15",
          "confidence": "read"
        },
        {
          "at": "R-11C-1.2",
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
          "at": "C-11C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_7",
      "active": "none",
      "pins": [
        {
          "at": "11C.7",
          "confidence": "read"
        },
        {
          "at": "C-11C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-11C-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XC",
      "active": "high",
      "pins": [
        {
          "at": "11C.5",
          "confidence": "read"
        },
        {
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "12A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XC1",
      "active": "high",
      "pins": [
        {
          "at": "16A.3",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XC1",
      "active": "low",
      "printed": "XC1~",
      "pins": [
        {
          "at": "16A.5",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XC2",
      "active": "high",
      "pins": [
        {
          "at": "16A.13",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XC2",
      "active": "low",
      "printed": "XC2~",
      "pins": [
        {
          "at": "16A.11",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XC3",
      "active": "high",
      "pins": [
        {
          "at": "14A.3",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XC3",
      "active": "low",
      "printed": "XC3~",
      "pins": [
        {
          "at": "14A.5",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XC4",
      "active": "high",
      "pins": [
        {
          "at": "14A.13",
          "confidence": "read"
        },
        {
          "at": "P.89",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XC4",
      "active": "low",
      "printed": "XC4~",
      "pins": [
        {
          "at": "14A.11",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XCS",
      "active": "high",
      "pins": [
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XCS",
      "active": "low",
      "printed": "XCS~",
      "pins": [
        {
          "at": "12A.5",
          "confidence": "read"
        },
        {
          "at": "P.84",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_3",
      "active": "none",
      "pins": [
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "16D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XPR",
      "active": "low",
      "printed": "XPR~",
      "pins": [
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "16D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_13",
      "active": "none",
      "pins": [
        {
          "at": "16D.13",
          "confidence": "read"
        },
        {
          "at": "R-16D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-16D-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-16D-1.2",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1105",
    "title": "CALCOMP PLOTTER/900",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "1105-calcomp-plotter-900-files/sources/4A05-p120.png",
      "title": "4A05 CALCOMP PLOTTER/900 (book page 120)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 120,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "CALCOMP PLOTTER/900",
      "source": 1,
      "sheetNumber": "4A05"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1191,
      "y": 154,
      "width": 92,
      "height": 356,
      "kind": "chip",
      "ref": "1D",
      "by": "tool",
      "score": 0.747
    },
    {
      "source": 1,
      "x": 2344,
      "y": 543,
      "width": 92,
      "height": 383,
      "kind": "chip",
      "ref": "12B",
      "by": "tool",
      "score": 0.726
    },
    {
      "source": 1,
      "x": 333,
      "y": 1324,
      "width": 93,
      "height": 529,
      "kind": "chip",
      "ref": "10A",
      "by": "tool",
      "score": 0.371
    },
    {
      "source": 1,
      "x": 337,
      "y": 647,
      "width": 93,
      "height": 533,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0.322
    },
    {
      "source": 1,
      "x": 342,
      "y": 237,
      "width": 93,
      "height": 297,
      "kind": "chip",
      "ref": "10D",
      "by": "tool",
      "score": 0.579
    },
    {
      "source": 1,
      "x": 2274,
      "y": 1743,
      "width": 94,
      "height": 180,
      "kind": "chip",
      "ref": "11C",
      "by": "tool",
      "score": 0.342
    },
    {
      "source": 1,
      "x": 2309,
      "y": 1187,
      "width": 93,
      "height": 179,
      "kind": "chip",
      "ref": "11C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2604,
      "y": 1304,
      "width": 63,
      "height": 357,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.381
    },
    {
      "source": 1,
      "x": 952,
      "y": 856,
      "width": 91,
      "height": 181,
      "kind": "chip",
      "ref": "9C",
      "by": "tool",
      "score": 0.38
    },
    {
      "source": 1,
      "x": 948,
      "y": 1238,
      "width": 93,
      "height": 179,
      "kind": "chip",
      "ref": "9C",
      "by": "tool",
      "score": 0.334
    },
    {
      "source": 1,
      "x": 1795,
      "y": 1802,
      "width": 64,
      "height": 355,
      "kind": "chip",
      "ref": "12D",
      "by": "tool",
      "score": 0.383
    },
    {
      "source": 1,
      "x": 1800,
      "y": 1303,
      "width": 63,
      "height": 353,
      "kind": "chip",
      "ref": "7B",
      "by": "tool",
      "score": 0.832
    },
    {
      "source": 1,
      "x": 1804,
      "y": 803,
      "width": 63,
      "height": 355,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.376
    },
    {
      "source": 1,
      "x": 3080,
      "y": 955,
      "width": 62,
      "height": 122,
      "kind": "gate",
      "ref": "14A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.321
    },
    {
      "source": 1,
      "x": 3081,
      "y": 750,
      "width": 62,
      "height": 123,
      "kind": "gate",
      "ref": "14A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.556
    },
    {
      "source": 1,
      "x": 2287,
      "y": 290,
      "width": 63,
      "height": 62,
      "kind": "gate",
      "ref": "6C",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.432
    },
    {
      "source": 1,
      "x": 945,
      "y": 1621,
      "width": 63,
      "height": 60,
      "kind": "gate",
      "ref": "6C",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.466
    },
    {
      "source": 1,
      "x": 888,
      "y": 1474,
      "width": 63,
      "height": 60,
      "kind": "gate",
      "ref": "6C",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.462
    },
    {
      "source": 1,
      "x": 865,
      "y": 767,
      "width": 61,
      "height": 63,
      "kind": "gate",
      "ref": "6C",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.468
    },
    {
      "source": 1,
      "x": 777,
      "y": 562,
      "width": 63,
      "height": 62,
      "kind": "gate",
      "ref": "1B",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.359
    },
    {
      "source": 1,
      "x": 1369,
      "y": 155,
      "width": 60,
      "height": 62,
      "kind": "gate",
      "ref": "1B",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.573
    },
    {
      "source": 1,
      "x": 957,
      "y": 445,
      "width": 61,
      "height": 63,
      "kind": "gate",
      "ref": "1B",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.478
    },
    {
      "source": 1,
      "x": 1423,
      "y": 521,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "ref": "1C",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.352
    },
    {
      "source": 1,
      "x": 2079,
      "y": 276,
      "width": 65,
      "height": 61,
      "kind": "gate",
      "ref": "1C",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.307
    },
    {
      "source": 1,
      "x": 3084,
      "y": 338,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "ref": "16A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.402
    },
    {
      "source": 1,
      "x": 3084,
      "y": 543,
      "width": 61,
      "height": 123,
      "kind": "gate",
      "ref": "16A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.493
    },
    {
      "source": 1,
      "x": 1121,
      "y": 1606,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "4C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.526
    },
    {
      "source": 1,
      "x": 1604,
      "y": 142,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "4C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.474
    },
    {
      "source": 1,
      "x": 1366,
      "y": 345,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "4C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.327
    },
    {
      "source": 1,
      "x": 3077,
      "y": 1161,
      "width": 64,
      "height": 121,
      "kind": "gate",
      "ref": "12A",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.316
    },
    {
      "source": 1,
      "x": 1129,
      "y": 639,
      "width": 59,
      "height": 60,
      "kind": "gate",
      "ref": "1A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.686
    },
    {
      "source": 1,
      "x": 3075,
      "y": 1366,
      "width": 64,
      "height": 121,
      "kind": "gate",
      "ref": "16D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.45
    },
    {
      "source": 1,
      "x": 3074,
      "y": 1571,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "ref": "16D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.395
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 120,
        "sheetNumber": "4A05",
        "revision": "1105 B",
        "title": "CALCOMP PLOTTER/900",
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
        "text": "Cards with only interrupt signal names (level inferred from the name): the drawing shows BINT10 pin 27; the catalogue says (not in catalogue)",
        "source": "NORD-10 drawings book",
        "confidence": "inferred",
        "status": "level inferred from the interrupt signal name"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 1191,
      "y": 154,
      "width": 92,
      "height": 356,
      "kind": "chip",
      "code": "1D",
      "type": "74S157",
      "readBy": "a person, 2026-12-24",
      "score": 0.747,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "selector; the type is written in the box",
      "found": {
        "x": 1192,
        "y": 84,
        "width": 92,
        "height": 499
      }
    },
    {
      "source": 1,
      "x": 2344,
      "y": 543,
      "width": 92,
      "height": 383,
      "kind": "chip",
      "code": "12B",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.726,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "register; the type is written in the box",
      "found": {
        "x": 2343,
        "y": 489,
        "width": 95,
        "height": 465
      }
    },
    {
      "source": 1,
      "x": 333,
      "y": 1324,
      "width": 93,
      "height": 529,
      "kind": "chip",
      "code": "10A",
      "type": "8160",
      "readBy": "a person, 2026-12-24",
      "score": 0.371,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "comparator; the type is written in the box",
      "found": {
        "x": 335,
        "y": 1271,
        "width": 87,
        "height": 462
      }
    },
    {
      "source": 1,
      "x": 337,
      "y": 647,
      "width": 93,
      "height": 533,
      "kind": "chip",
      "code": "7A",
      "type": "8160",
      "readBy": "a person, 2026-12-24",
      "score": 0.322,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "comparator; the type is written in the box",
      "found": {
        "x": 340,
        "y": 690,
        "width": 84,
        "height": 440
      }
    },
    {
      "source": 1,
      "x": 342,
      "y": 237,
      "width": 93,
      "height": 297,
      "kind": "chip",
      "code": "10D",
      "type": "74155",
      "score": 0.579,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "dual decoder; the type is written in the box",
      "found": {
        "x": 342,
        "y": 185,
        "width": 95,
        "height": 361
      }
    },
    {
      "source": 1,
      "x": 2274,
      "y": 1743,
      "width": 94,
      "height": 180,
      "kind": "chip",
      "code": "11C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.342,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual one-shot; 123 is written in the box, the parts list says 1 pk 74123",
      "found": {
        "x": 2278,
        "y": 1683,
        "width": 87,
        "height": 287
      }
    },
    {
      "source": 1,
      "x": 2604,
      "y": 1304,
      "width": 63,
      "height": 357,
      "kind": "chip",
      "code": "4A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.381,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver; the type is written in the box",
      "found": {
        "x": 2600,
        "y": 1337,
        "width": 76,
        "height": 298
      }
    },
    {
      "source": 1,
      "x": 952,
      "y": 856,
      "width": 91,
      "height": 181,
      "kind": "chip",
      "code": "9C",
      "type": "7474",
      "score": 0.38,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual flip-flop; the type is written in the box",
      "found": {
        "x": 953,
        "y": 819,
        "width": 89,
        "height": 231
      }
    },
    {
      "source": 1,
      "x": 948,
      "y": 1238,
      "width": 93,
      "height": 179,
      "kind": "chip",
      "code": "9C",
      "type": "7474",
      "score": 0.334,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual flip-flop; the type is written in the box",
      "found": {
        "x": 949,
        "y": 1215,
        "width": 91,
        "height": 214
      }
    },
    {
      "source": 1,
      "x": 1795,
      "y": 1802,
      "width": 64,
      "height": 355,
      "kind": "chip",
      "code": "12D",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.383,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting bus driver; the type is written in the box",
      "found": {
        "x": 1794,
        "y": 1853,
        "width": 70,
        "height": 234
      }
    },
    {
      "source": 1,
      "x": 1800,
      "y": 1303,
      "width": 63,
      "height": 353,
      "kind": "chip",
      "code": "7B",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.832,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverting bus driver; the type is written in the box",
      "found": {
        "x": 1798,
        "y": 1382,
        "width": 70,
        "height": 217
      }
    },
    {
      "source": 1,
      "x": 1804,
      "y": 803,
      "width": 63,
      "height": 355,
      "kind": "chip",
      "code": "4B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.376,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver; the type is written in the box",
      "found": {
        "x": 1809,
        "y": 778,
        "width": 65,
        "height": 192
      }
    },
    {
      "source": 1,
      "x": 334,
      "y": 669,
      "width": 96,
      "height": 203,
      "kind": "gate",
      "gate": "other",
      "code": "7A",
      "type": "8160",
      "readBy": "carried from chip box 4 at 7A, settled by a person",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of comparator 7A found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 336,
      "y": 1340,
      "width": 90,
      "height": 188,
      "kind": "gate",
      "gate": "other",
      "code": "10A",
      "type": "8160",
      "readBy": "carried from chip box 3 at 10A, settled by a person",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of comparator 10A found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 1806,
      "y": 968,
      "width": 69,
      "height": 84,
      "kind": "gate",
      "gate": "buffer",
      "score": 0.41,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of bus driver 4B found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 3080,
      "y": 955,
      "width": 62,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line driver half; 8831 is written at the first half of 16A, the parts list says 3 pk 8831 for 16A, 14A and 12A",
      "found": {
        "x": 3083,
        "y": 1010,
        "width": 60,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 2287,
      "y": 290,
      "width": 63,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "6C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.432,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol, typed from the parts list (2 pk 7408 for 1B and 6C)",
      "found": {
        "x": 2285,
        "y": 293,
        "width": 66,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 777,
      "y": 562,
      "width": 63,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "1B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.359,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol, typed from the parts list (2 pk 7408 for 1B and 6C)",
      "found": {
        "x": 781,
        "y": 557,
        "width": 57,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 1423,
      "y": 521,
      "width": 62,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "1C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.352,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol, typed from the parts list (1 pk 7432)",
      "found": {
        "x": 1427,
        "y": 522,
        "width": 61,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 945,
      "y": 1621,
      "width": 63,
      "height": 60,
      "kind": "gate",
      "gate": "and",
      "code": "6C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.466,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol, typed from the parts list (2 pk 7408 for 1B and 6C)",
      "found": {
        "x": 946,
        "y": 1619,
        "width": 63,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1369,
      "y": 155,
      "width": 60,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "1B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.573,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol, typed from the parts list (2 pk 7408 for 1B and 6C)",
      "found": {
        "x": 1368,
        "y": 158,
        "width": 60,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 957,
      "y": 445,
      "width": 61,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "1B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.478,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol, typed from the parts list (2 pk 7408 for 1B and 6C)",
      "found": {
        "x": 961,
        "y": 444,
        "width": 57,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2079,
      "y": 276,
      "width": 65,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "1C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; no type at the symbol, typed from the parts list (1 pk 7432)",
      "found": {
        "x": 2083,
        "y": 276,
        "width": 62,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 888,
      "y": 1474,
      "width": 63,
      "height": 60,
      "kind": "gate",
      "gate": "and",
      "code": "6C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.462,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol, typed from the parts list (2 pk 7408 for 1B and 6C)",
      "found": {
        "x": 887,
        "y": 1476,
        "width": 62,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 865,
      "y": 767,
      "width": 61,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "6C",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.468,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; no type at the symbol, typed from the parts list (2 pk 7408 for 1B and 6C)",
      "found": {
        "x": 868,
        "y": 766,
        "width": 58,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 3096,
      "y": 1359,
      "width": 52,
      "height": 69,
      "kind": "gate",
      "gate": "not",
      "code": "16D",
      "score": 0.666,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of line receiver half 16D; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 1800,
      "y": 1542,
      "width": 59,
      "height": 56,
      "kind": "gate",
      "gate": "buffer",
      "code": "7B",
      "type": "8098",
      "readBy": "carried from chip box 11 at 7B, settled by a person",
      "score": 0.424,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of bus driver 7B found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 3075,
      "y": 1366,
      "width": 64,
      "height": 121,
      "kind": "gate",
      "gate": "not",
      "code": "16D",
      "score": 0.45,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual line receiver; 8820A is written at the first half, the parts list says 1 pk 8820A; the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 3086,
        "y": 1425,
        "width": 48,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 3084,
      "y": 338,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line driver half; 8831 is written at the first half of 16A, the parts list says 3 pk 8831 for 16A, 14A and 12A",
      "found": {
        "x": 3083,
        "y": 344,
        "width": 53,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1121,
      "y": 1606,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.526,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (1 pk 74132, the only two-input NAND pack in the list)",
      "found": {
        "x": 1120,
        "y": 1609,
        "width": 44,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 3077,
      "y": 1161,
      "width": 64,
      "height": 121,
      "kind": "gate",
      "gate": "buffer",
      "code": "12A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line driver half; 8831 is written at the first half of 16A, the parts list says 3 pk 8831 for 16A, 14A and 12A",
      "found": {
        "x": 3077,
        "y": 1230,
        "width": 50,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 3074,
      "y": 1571,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "16D",
      "readBy": "a person, 2026-12-24",
      "score": 0.395,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of the dual line receiver; 8820A is written at the first half, the parts list says 1 pk 8820A; the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 3089,
        "y": 1638,
        "width": 50,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1798,
      "y": 2041,
      "width": 56,
      "height": 50,
      "kind": "gate",
      "gate": "buffer",
      "code": "12D",
      "type": "8098",
      "readBy": "carried from chip box 10 at 12D, settled by a person",
      "score": 0.421,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of bus driver 12D found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 3097,
      "y": 1571,
      "width": 50,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "6D",
      "score": 0.586,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of line receiver half 16D; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 3081,
      "y": 963,
      "width": 48,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "score": 0.46,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of line driver half 14A; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 1604,
      "y": 142,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.474,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (1 pk 74132, the only two-input NAND pack in the list)",
      "found": {
        "x": 1606,
        "y": 147,
        "width": 39,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 3081,
      "y": 750,
      "width": 62,
      "height": 123,
      "kind": "gate",
      "gate": "not",
      "code": "14A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.556,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line driver half; 8831 is written at the first half of 16A, the parts list says 3 pk 8831 for 16A, 14A and 12A",
      "found": {
        "x": 3084,
        "y": 755,
        "width": 44,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 3082,
      "y": 1168,
      "width": 46,
      "height": 51,
      "kind": "gate",
      "gate": "not",
      "code": "2A",
      "score": 0.441,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of line driver half 12A; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 1129,
      "y": 639,
      "width": 59,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "1A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.686,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate drawn with a pointed output side; no type at the symbol, typed from the parts list (1 pk 7438)",
      "found": {
        "x": 1129,
        "y": 635,
        "width": 36,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1805,
      "y": 1612,
      "width": 53,
      "height": 37,
      "kind": "gate",
      "gate": "buffer",
      "code": "7B",
      "type": "8098",
      "readBy": "carried from chip box 11 at 7B, settled by a person",
      "score": 0.53,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a box over the type text 8098 in bus driver 7B"
    },
    {
      "source": 1,
      "x": 3084,
      "y": 543,
      "width": 61,
      "height": 123,
      "kind": "gate",
      "gate": "not",
      "code": "16A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.493,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line driver half; 8831 is written at the first half of 16A, the parts list says 3 pk 8831 for 16A, 14A and 12A",
      "found": {
        "x": 3087,
        "y": 550,
        "width": 37,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1366,
      "y": 345,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; no type at the symbol, typed from the parts list (1 pk 74132, the only two-input NAND pack in the list)",
      "found": {
        "x": 1366,
        "y": 348,
        "width": 33,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 3109,
      "y": 611,
      "width": 34,
      "height": 36,
      "kind": "gate",
      "gate": "not",
      "code": "6A",
      "score": 0.364,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of line driver half 16A; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 3110,
      "y": 817,
      "width": 33,
      "height": 36,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "8097",
      "readBy": "carried from chip box 7 at 4A, settled by a person",
      "score": 0.479,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a piece of line driver half 14A; the whole symbol has its own box"
    },
    {
      "source": 1,
      "x": 2309,
      "y": 1187,
      "width": 93,
      "height": 179,
      "kind": "chip",
      "code": "11C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of the dual one-shot; 123 is written in the box, the parts list says 1 pk 74123"
    }
  ],
  "connectors": [
    {
      "ref": "P",
      "catalog": "nord10-io-card-backplane",
      "use": "the circled numbers: bus pins 6-55 and the card's own plug pins 75-95 (the plotter lines)"
    }
  ]
}
