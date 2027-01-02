{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 9,
    "modified": "2027-01-02T01:16:39Z"
  },
  "sheet": {
    "id": "2A10",
    "title": "I/O ADDRESS",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 13
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Types printed in the box: DM8831 at 12A, 6A, 12C, 6C, 4A; DM8820 at 10A, 10C; 74175 at 2A, 2B, 2C. They are written 8831, 8820, 74175.\nsheet 1: Types NOT printed at the symbol, taken from the printed parts list (1 pk 7404, 3 - 74175, 9 - DM8820, 14 - DM8831, 27 pk): 16A, 12B, 16B, 16C, 6B, 8A, 8B, 4B, 4C are 8831 (boxes drawn like 12A, 6A and 4A, with pins up to 15; 14 such boxes on the page = 14 on the list); 14A, 10B, 14B, 14C, 18A, 18B, 18C are 8820 (boxes drawn like 10A with pins 1-4, 6, 8, 10-13; 9 such boxes = 9 on the list); 8C is the 7404 (six inverter symbols all marked 8C, pins 1-2, 3-4, 5-6, 9-8, 11-10, 13-12; the only 7404 on the list). Their refs are on an inferred line.\nsheet 1: The circled numbers carry this card's own names (IB at 5-19, IR at 4, 8, 12, 16, CIKL 20, IREN 21, BA at 22-44 even, MR at 23-57 odd, EADR 54, EA..L at 58-93), not the I/O bus names of nord10-io-card-backplane, and no supply circle is drawn: no connector line is written.\nsheet 1: R-18C-1 to R-18C-4: four resistors drawn left of 18C, each with 220 ohm printed beside it and no reference. 1 = from the line of circle 91 (EA16L, 18C pin 3) to a ground mark; 2 = from the line of circle 90 (EA16L~, 18C pins 2 and 1) to a bar with the text +5V; 3 = from the line of circle 93 (EA17L, 18C pin 11) to a ground mark; 4 = from the line of circle 92 (EA17L~, 18C pins 13 and 12) to a bar with the text +5V. Pin 1 is the supply end, pin 2 the signal end. The title block has the line 'Tegn. 4 stk. 220 ohm' (27.9.73).\nsheet 1: The ground mark at R-18C-1 and R-18C-3 is drawn on its side with no text: a long bar on the wire, a shorter bar and a dot. It is read as the ground symbol turned a quarter; the two pins are on GND as inferred.\nsheet 1: R-16B-1: a resistor with 1k printed beside it, drawn alone in the empty space below 16B (no reference, no chip beside it). Its upper end (pin 1) is a bare T bar with no text: OPEN, not written as +5V. Its lower end (pin 2) goes to a signal diamond with the name 1 and level digit 1.\nsheet 1: R-2A-1: a resistor with no value and no reference, from a bare T bar with no text (pin 1, OPEN) down to a dot on the line of circle 7 (IB0~) to 2A pin 4 (pin 2).\nsheet 1: The other eleven IB lines (circles 11, 15, 19 to 2A; 6, 10, 14, 18 to 2B; 5, 9, 13, 17 to 2C) each have a dot with a short stem up to a small U-shaped fork, where the IB0 line has the resistor R-2A-1. No part and no text is drawn there. OPEN: whether each fork stands for a resistor like R-2A-1. No part is written for them.\nsheet 1: The 8831 and 8820 boxes have no gate lines; their pins are in the nets.\nsheet 1: 16C pins 10 and 12 are joined (dot) and the wire ends in a short stub to the left with NO name printed, where the five boxes drawn like it print the IR name (IR1, IR3, IR5, IR7, IR9). OPEN: what the stub goes to; it is not written as IR11~.\nsheet 1: Each 8831 of this group: pins 6 and 4 joined on one IR line, pins 10 and 12 joined on the next; pin 7 to the name 1 (level 1); pin 9 to a ground symbol; pins 1 and 14 on the wire with the text GND (14 in a small box beside the 1); pins 2 and 15 on the wire with the name ENABLE, level 1 (15 in a small box beside the 2). A number in a small box beside another pin number is a second pin on the same wire.\nsheet 1: Each 8820: pin 1 is joined to pin 2 by a dot and a branch, pin 12 to pin 13 the same way; pins 4 and 10 (10 in a small box) on the name 1 (level 1). 16B pin 10 is blotted but readable.\nsheet 1: 6A, 6B, 6C, 8A, 8B: pins 7 and 9 joined (a small box round the 9 under the 7) and down to a ground symbol; pins 1 and 14 on the text GND; pins 2 and 15 on the name ENAB, level 0. 8B draws only pins 12, 10 (inputs), 13, 11 (outputs), 7, 9, 1, 14, 2, 15; its pins 3, 4, 5, 6 are not on the drawing.\nsheet 1: 8B bottom: the boxed number beside the 2 is blotted and reads 13 or 15. Pin 13 is printed clearly as an output of the same box (to circle 55), and the other thirteen boxes of this kind print 2 and 15 there, so it is 15: on the inferred line.\nsheet 1: The level digit after IB, IR (at the diamonds and at the driver inputs), BA and ENAB is a small filled blob in this scan; it is read as 0. The digit 1 is clear where it is printed (IR2, IR3, IR4, IR5 at circles 8, 12, 16, 4; MR; ENABLE; CIKL; EADR; IREN), and the open 0 is clear at the EA..L names.\nsheet 1: 2A, 2B, 2C outputs to the diamonds IR0~ ... IR11~ are pins 2, 7, 15, 10; the same names are printed at the wire ends at the 8831 inputs (12A ... 16C pins 6+4 and 10+12, and 4A, 4B, 4C pins 4, 6, 12, 10). 2A pin 14 and 11, 2B pin 3 and 6 go to circles 8, 12, 16, 4 with level digit 1. Pin 1 of each 74175 is on the name 1 (level 1); pin 9 carries the name CIKL, level 1.\nsheet 1: 4A, 4B, 4C: top wire with the text GND to pins 2 and 14 (14 boxed), bottom wire with the text GND to pins 1 and 15 (15 boxed); pins 7 and 9 joined to a ground symbol.\nsheet 1: CIKL, level 1, is printed at TWO different wires: at circle 20 (the input of 8C pin 9) and at the diamond on 8C pin 4, two inverters later. The circle 20 wire is written 8C_9, the diamond wire CIKL. The clock pins 2A.9, 2B.9, 2C.9 carry only the name: they are OPEN, on neither wire. (Seen on this page: every signal made on the card ends in a diamond, and the names at circles have none.)\nsheet 1: ENABLE, level 1, is printed at TWO diamonds: on 8C pin 12 and on 8C pin 10, two inverters with their inputs (13 and 11) joined on IREN from circle 21. Joining them would tie two outputs together, so they are kept apart: ENABLE is 8C pin 12, 8C_10 is 8C pin 10. The enable pins 2 and 15 of 12A, 16A, 12B, 16B, 12C, 16C carry only the name: they are OPEN, on neither wire.\nsheet 1: The name 1 (the digit 1 with level digit 1) is at two diamonds: the output of 8C pin 6 (input pin 5 to a ground symbol) and the lower end of the 1k resistor R-16B-1. One is an output and one a resistor, and nothing on the page shows them apart, so both are in the net 1 with every input that carries the name. OPEN: whether they are one wire on the board.\nsheet 1: GND holds the wires with the text GND (pins 1 and 14 of the 8831 boxes; 2, 14, 1, 15 of 4A, 4B, 4C) and the pins drawn to a ground symbol (pin 9 of 12A ... 16C; pins 7 and 9 of 6A ... 8B and 4A ... 4C; 8C pin 5).\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nOPEN, pins not settled from the drawing (left out of every net): 12A.15 12A.2 12B.15 12B.2 12C.15 12C.2 16A.15 16A.2 16B.15 16B.2 16C.15 16C.2 2A.9 2B.9 2C.9 R-16B-1.1 R-2A-1.1"
  },
  "parts": [
    {
      "ref": "2B",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "8831",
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
      "ref": "12B",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "8820",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "8820",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "8820",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "8820",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "8820",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "8820",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "8820",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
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
      "ref": "18C",
      "type": "8820",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "8820",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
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
      "ref": "R-18C-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-18C-2",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-18C-3",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-18C-4",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-2A-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "8C/2",
      "part": "8C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "8C/8",
      "part": "8C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8C/4",
      "part": "8C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "8C/6",
      "part": "8C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8C/12",
      "part": "8C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "8C/10",
      "part": "8C",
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
      "name": "EA0L",
      "active": "high",
      "pins": [
        {
          "at": "12A.5",
          "confidence": "read"
        },
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "10A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA0L",
      "active": "low",
      "printed": "EA0L~",
      "pins": [
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        },
        {
          "at": "10A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA1L",
      "active": "high",
      "pins": [
        {
          "at": "12A.11",
          "confidence": "read"
        },
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "10A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA1L",
      "active": "low",
      "printed": "EA1L~",
      "pins": [
        {
          "at": "12A.13",
          "confidence": "read"
        },
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        },
        {
          "at": "10A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA2L",
      "active": "high",
      "pins": [
        {
          "at": "16A.5",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "14A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA2L",
      "active": "low",
      "printed": "EA2L~",
      "pins": [
        {
          "at": "16A.3",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "14A.2",
          "confidence": "read"
        },
        {
          "at": "14A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA3L",
      "active": "high",
      "pins": [
        {
          "at": "16A.11",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "14A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA3L",
      "active": "low",
      "printed": "EA3L~",
      "pins": [
        {
          "at": "16A.13",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "14A.13",
          "confidence": "read"
        },
        {
          "at": "14A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA4L",
      "active": "high",
      "pins": [
        {
          "at": "12B.5",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        },
        {
          "at": "10B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA4L",
      "active": "low",
      "printed": "EA4L~",
      "pins": [
        {
          "at": "12B.3",
          "confidence": "read"
        },
        {
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA5L",
      "active": "high",
      "pins": [
        {
          "at": "12B.11",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "10B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA5L",
      "active": "low",
      "printed": "EA5L~",
      "pins": [
        {
          "at": "12B.13",
          "confidence": "read"
        },
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "10B.13",
          "confidence": "read"
        },
        {
          "at": "10B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA6L",
      "active": "high",
      "pins": [
        {
          "at": "16B.5",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "14B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA6L",
      "active": "low",
      "printed": "EA6L~",
      "pins": [
        {
          "at": "16B.3",
          "confidence": "read"
        },
        {
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "14B.2",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA7L",
      "active": "high",
      "pins": [
        {
          "at": "16B.11",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "14B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA7L",
      "active": "low",
      "printed": "EA7L~",
      "pins": [
        {
          "at": "16B.13",
          "confidence": "read"
        },
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "14B.13",
          "confidence": "read"
        },
        {
          "at": "14B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA8L",
      "active": "high",
      "pins": [
        {
          "at": "12C.5",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "10C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA8L",
      "active": "low",
      "printed": "EA8L~",
      "pins": [
        {
          "at": "12C.3",
          "confidence": "read"
        },
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "10C.2",
          "confidence": "read"
        },
        {
          "at": "10C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA9L",
      "active": "high",
      "pins": [
        {
          "at": "12C.11",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "10C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA9L",
      "active": "low",
      "printed": "EA9L~",
      "pins": [
        {
          "at": "12C.13",
          "confidence": "read"
        },
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "10C.13",
          "confidence": "read"
        },
        {
          "at": "10C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA10L",
      "active": "high",
      "pins": [
        {
          "at": "16C.5",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "14C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA10L",
      "active": "low",
      "printed": "EA10L~",
      "pins": [
        {
          "at": "16C.3",
          "confidence": "read"
        },
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "14C.2",
          "confidence": "read"
        },
        {
          "at": "14C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA11L",
      "active": "high",
      "pins": [
        {
          "at": "16C.11",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "14C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA11L",
      "active": "low",
      "printed": "EA11L~",
      "pins": [
        {
          "at": "16C.13",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "14C.13",
          "confidence": "read"
        },
        {
          "at": "14C.12",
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
          "at": "16C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA12L",
      "active": "high",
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
      "name": "EA12L",
      "active": "low",
      "printed": "EA12L~",
      "pins": [
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "18A.2",
          "confidence": "read"
        },
        {
          "at": "18A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA13L",
      "active": "high",
      "pins": [
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "18A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA13L",
      "active": "low",
      "printed": "EA13L~",
      "pins": [
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "18A.13",
          "confidence": "read"
        },
        {
          "at": "18A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA14L",
      "active": "high",
      "pins": [
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "18B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA14L",
      "active": "low",
      "printed": "EA14L~",
      "pins": [
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "18B.2",
          "confidence": "read"
        },
        {
          "at": "18B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA15L",
      "active": "high",
      "pins": [
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "18B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA15L",
      "active": "low",
      "printed": "EA15L~",
      "pins": [
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "18B.13",
          "confidence": "read"
        },
        {
          "at": "18B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA16L",
      "active": "high",
      "pins": [
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "18C.3",
          "confidence": "read"
        },
        {
          "at": "R-18C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA16L",
      "active": "low",
      "printed": "EA16L~",
      "pins": [
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "18C.2",
          "confidence": "read"
        },
        {
          "at": "18C.1",
          "confidence": "read"
        },
        {
          "at": "R-18C-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA17L",
      "active": "high",
      "pins": [
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "18C.11",
          "confidence": "read"
        },
        {
          "at": "R-18C-3.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EA17L",
      "active": "low",
      "printed": "EA17L~",
      "pins": [
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "18C.13",
          "confidence": "read"
        },
        {
          "at": "18C.12",
          "confidence": "read"
        },
        {
          "at": "R-18C-4.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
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
      "name": "10A_6",
      "active": "none",
      "pins": [
        {
          "at": "10A.6",
          "confidence": "read"
        },
        {
          "at": "6A.4",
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
          "at": "6A.6",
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
          "at": "6A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14A_8",
      "active": "none",
      "pins": [
        {
          "at": "14A.8",
          "confidence": "read"
        },
        {
          "at": "6A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR0",
      "active": "high",
      "pins": [
        {
          "at": "6A.3",
          "confidence": "read"
        },
        {
          "at": "P.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR1",
      "active": "high",
      "pins": [
        {
          "at": "6A.5",
          "confidence": "read"
        },
        {
          "at": "P.25",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR2",
      "active": "high",
      "pins": [
        {
          "at": "6A.13",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR3",
      "active": "high",
      "pins": [
        {
          "at": "6A.11",
          "confidence": "read"
        },
        {
          "at": "P.29",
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
          "at": "6B.4",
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
          "at": "6B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14B_6",
      "active": "none",
      "pins": [
        {
          "at": "14B.6",
          "confidence": "read"
        },
        {
          "at": "6B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14B_8",
      "active": "none",
      "pins": [
        {
          "at": "14B.8",
          "confidence": "read"
        },
        {
          "at": "6B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR4",
      "active": "high",
      "pins": [
        {
          "at": "6B.3",
          "confidence": "read"
        },
        {
          "at": "P.31",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR5",
      "active": "high",
      "pins": [
        {
          "at": "6B.5",
          "confidence": "read"
        },
        {
          "at": "P.33",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR6",
      "active": "high",
      "pins": [
        {
          "at": "6B.13",
          "confidence": "read"
        },
        {
          "at": "P.35",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR7",
      "active": "high",
      "pins": [
        {
          "at": "6B.11",
          "confidence": "read"
        },
        {
          "at": "P.37",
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
          "at": "6C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10C_8",
      "active": "none",
      "pins": [
        {
          "at": "10C.8",
          "confidence": "read"
        },
        {
          "at": "6C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14C_6",
      "active": "none",
      "pins": [
        {
          "at": "14C.6",
          "confidence": "read"
        },
        {
          "at": "6C.12",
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
          "at": "6C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR8",
      "active": "high",
      "pins": [
        {
          "at": "6C.3",
          "confidence": "read"
        },
        {
          "at": "P.39",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR9",
      "active": "high",
      "pins": [
        {
          "at": "6C.5",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR10",
      "active": "high",
      "pins": [
        {
          "at": "6C.13",
          "confidence": "read"
        },
        {
          "at": "P.43",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR11",
      "active": "high",
      "pins": [
        {
          "at": "6C.11",
          "confidence": "read"
        },
        {
          "at": "P.45",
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
          "at": "8A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_8",
      "active": "none",
      "pins": [
        {
          "at": "18A.8",
          "confidence": "read"
        },
        {
          "at": "8A.6",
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
          "at": "8A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_8",
      "active": "none",
      "pins": [
        {
          "at": "18B.8",
          "confidence": "read"
        },
        {
          "at": "8A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR12",
      "active": "high",
      "pins": [
        {
          "at": "8A.3",
          "confidence": "read"
        },
        {
          "at": "P.47",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR13",
      "active": "high",
      "pins": [
        {
          "at": "8A.5",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR14",
      "active": "high",
      "pins": [
        {
          "at": "8A.13",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR15",
      "active": "high",
      "pins": [
        {
          "at": "8A.11",
          "confidence": "read"
        },
        {
          "at": "P.53",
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
          "at": "8B.12",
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
          "at": "8B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR16",
      "active": "high",
      "pins": [
        {
          "at": "8B.13",
          "confidence": "read"
        },
        {
          "at": "P.55",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR17",
      "active": "high",
      "pins": [
        {
          "at": "8B.11",
          "confidence": "read"
        },
        {
          "at": "P.57",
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
          "at": "2A.4",
          "confidence": "read"
        },
        {
          "at": "R-2A-1.2",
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
          "at": "2A.5",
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
          "at": "2A.13",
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
          "at": "2A.12",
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
          "at": "2B.4",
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
          "at": "2B.5",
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
          "at": "2B.13",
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
          "at": "2B.12",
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
          "at": "2C.4",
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
          "at": "2C.5",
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
          "at": "2C.13",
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
          "at": "2C.12",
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
          "at": "4A.3",
          "confidence": "read"
        },
        {
          "at": "P.22",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA1",
      "active": "low",
      "printed": "BA1~",
      "pins": [
        {
          "at": "4A.5",
          "confidence": "read"
        },
        {
          "at": "P.24",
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
          "at": "4A.13",
          "confidence": "read"
        },
        {
          "at": "P.26",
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
          "at": "4A.11",
          "confidence": "read"
        },
        {
          "at": "P.28",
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
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "P.30",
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
          "at": "4B.5",
          "confidence": "read"
        },
        {
          "at": "P.32",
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
          "at": "4B.13",
          "confidence": "read"
        },
        {
          "at": "P.34",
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
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "P.36",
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
          "at": "4C.3",
          "confidence": "read"
        },
        {
          "at": "P.38",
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
          "at": "4C.5",
          "confidence": "read"
        },
        {
          "at": "P.40",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA10",
      "active": "low",
      "printed": "BA10~",
      "pins": [
        {
          "at": "4C.13",
          "confidence": "read"
        },
        {
          "at": "P.42",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA11",
      "active": "low",
      "printed": "BA11~",
      "pins": [
        {
          "at": "4C.11",
          "confidence": "read"
        },
        {
          "at": "P.44",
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
          "at": "2A.2",
          "confidence": "read"
        },
        {
          "at": "12A.6",
          "confidence": "read"
        },
        {
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "4A.4",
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
          "at": "2A.7",
          "confidence": "read"
        },
        {
          "at": "12A.10",
          "confidence": "read"
        },
        {
          "at": "12A.12",
          "confidence": "read"
        },
        {
          "at": "4A.6",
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
          "at": "2A.15",
          "confidence": "read"
        },
        {
          "at": "16A.6",
          "confidence": "read"
        },
        {
          "at": "16A.4",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR3",
      "active": "low",
      "printed": "IR3~",
      "pins": [
        {
          "at": "2A.10",
          "confidence": "read"
        },
        {
          "at": "16A.10",
          "confidence": "read"
        },
        {
          "at": "16A.12",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR4",
      "active": "low",
      "printed": "IR4~",
      "pins": [
        {
          "at": "2B.2",
          "confidence": "read"
        },
        {
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        },
        {
          "at": "4B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR5",
      "active": "low",
      "printed": "IR5~",
      "pins": [
        {
          "at": "2B.7",
          "confidence": "read"
        },
        {
          "at": "12B.10",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        },
        {
          "at": "4B.6",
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
          "at": "2B.15",
          "confidence": "read"
        },
        {
          "at": "16B.6",
          "confidence": "read"
        },
        {
          "at": "16B.4",
          "confidence": "read"
        },
        {
          "at": "4B.12",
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
          "at": "2B.10",
          "confidence": "read"
        },
        {
          "at": "16B.10",
          "confidence": "read"
        },
        {
          "at": "16B.12",
          "confidence": "read"
        },
        {
          "at": "4B.10",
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
          "at": "2C.2",
          "confidence": "read"
        },
        {
          "at": "12C.6",
          "confidence": "read"
        },
        {
          "at": "12C.4",
          "confidence": "read"
        },
        {
          "at": "4C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR9",
      "active": "low",
      "printed": "IR9~",
      "pins": [
        {
          "at": "2C.7",
          "confidence": "read"
        },
        {
          "at": "12C.10",
          "confidence": "read"
        },
        {
          "at": "12C.12",
          "confidence": "read"
        },
        {
          "at": "4C.6",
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
          "at": "2C.15",
          "confidence": "read"
        },
        {
          "at": "16C.6",
          "confidence": "read"
        },
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "4C.12",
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
          "at": "2C.10",
          "confidence": "read"
        },
        {
          "at": "4C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR2",
      "active": "high",
      "pins": [
        {
          "at": "2A.14",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR3",
      "active": "high",
      "pins": [
        {
          "at": "2A.11",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR4",
      "active": "high",
      "pins": [
        {
          "at": "2B.3",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR5",
      "active": "high",
      "pins": [
        {
          "at": "2B.6",
          "confidence": "read"
        },
        {
          "at": "P.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EADR",
      "active": "high",
      "pins": [
        {
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_9",
      "active": "none",
      "pins": [
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "8C.9",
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
          "at": "8C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CIKL",
      "active": "high",
      "pins": [
        {
          "at": "8C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IREN",
      "active": "high",
      "pins": [
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "8C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENABLE",
      "active": "high",
      "pins": [
        {
          "at": "8C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_10",
      "active": "none",
      "pins": [
        {
          "at": "8C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENAB",
      "active": "low",
      "printed": "ENAB~",
      "pins": [
        {
          "at": "8C.2",
          "confidence": "read"
        },
        {
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "6A.15",
          "confidence": "read"
        },
        {
          "at": "6B.2",
          "confidence": "read"
        },
        {
          "at": "6B.15",
          "confidence": "read"
        },
        {
          "at": "6C.2",
          "confidence": "read"
        },
        {
          "at": "6C.15",
          "confidence": "read"
        },
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "8A.15",
          "confidence": "read"
        },
        {
          "at": "8B.2",
          "confidence": "read"
        },
        {
          "at": "8B.15",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "12A.1",
          "confidence": "read"
        },
        {
          "at": "12A.14",
          "confidence": "read"
        },
        {
          "at": "12A.9",
          "confidence": "read"
        },
        {
          "at": "16A.1",
          "confidence": "read"
        },
        {
          "at": "16A.14",
          "confidence": "read"
        },
        {
          "at": "16A.9",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "12B.14",
          "confidence": "read"
        },
        {
          "at": "12B.9",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        },
        {
          "at": "16B.14",
          "confidence": "read"
        },
        {
          "at": "16B.9",
          "confidence": "read"
        },
        {
          "at": "12C.1",
          "confidence": "read"
        },
        {
          "at": "12C.14",
          "confidence": "read"
        },
        {
          "at": "12C.9",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "16C.14",
          "confidence": "read"
        },
        {
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "6A.14",
          "confidence": "read"
        },
        {
          "at": "6A.7",
          "confidence": "read"
        },
        {
          "at": "6A.9",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        },
        {
          "at": "6B.14",
          "confidence": "read"
        },
        {
          "at": "6B.7",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
        },
        {
          "at": "6C.14",
          "confidence": "read"
        },
        {
          "at": "6C.7",
          "confidence": "read"
        },
        {
          "at": "6C.9",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        },
        {
          "at": "8A.14",
          "confidence": "read"
        },
        {
          "at": "8A.7",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "8B.14",
          "confidence": "read"
        },
        {
          "at": "8B.7",
          "confidence": "read"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        },
        {
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "4A.14",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        },
        {
          "at": "4A.15",
          "confidence": "read"
        },
        {
          "at": "4A.7",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "4B.2",
          "confidence": "read"
        },
        {
          "at": "4B.14",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        },
        {
          "at": "4B.15",
          "confidence": "read"
        },
        {
          "at": "4B.7",
          "confidence": "read"
        },
        {
          "at": "4B.9",
          "confidence": "read"
        },
        {
          "at": "4C.2",
          "confidence": "read"
        },
        {
          "at": "4C.14",
          "confidence": "read"
        },
        {
          "at": "4C.1",
          "confidence": "read"
        },
        {
          "at": "4C.15",
          "confidence": "read"
        },
        {
          "at": "4C.7",
          "confidence": "read"
        },
        {
          "at": "4C.9",
          "confidence": "read"
        },
        {
          "at": "8C.5",
          "confidence": "read"
        },
        {
          "at": "R-18C-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-18C-3.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "12A.7",
          "confidence": "read"
        },
        {
          "at": "10A.4",
          "confidence": "read"
        },
        {
          "at": "10A.10",
          "confidence": "read"
        },
        {
          "at": "16A.7",
          "confidence": "read"
        },
        {
          "at": "14A.4",
          "confidence": "read"
        },
        {
          "at": "14A.10",
          "confidence": "read"
        },
        {
          "at": "12B.7",
          "confidence": "read"
        },
        {
          "at": "10B.4",
          "confidence": "read"
        },
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "16B.7",
          "confidence": "read"
        },
        {
          "at": "14B.4",
          "confidence": "read"
        },
        {
          "at": "14B.10",
          "confidence": "read"
        },
        {
          "at": "12C.7",
          "confidence": "read"
        },
        {
          "at": "10C.4",
          "confidence": "read"
        },
        {
          "at": "10C.10",
          "confidence": "read"
        },
        {
          "at": "16C.7",
          "confidence": "read"
        },
        {
          "at": "14C.4",
          "confidence": "read"
        },
        {
          "at": "14C.10",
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
          "at": "18B.4",
          "confidence": "read"
        },
        {
          "at": "18B.10",
          "confidence": "read"
        },
        {
          "at": "18C.4",
          "confidence": "read"
        },
        {
          "at": "18C.10",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        },
        {
          "at": "2B.1",
          "confidence": "read"
        },
        {
          "at": "2C.1",
          "confidence": "read"
        },
        {
          "at": "8C.6",
          "confidence": "read"
        },
        {
          "at": "R-16B-1.2",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1010",
    "partNumber": "322009",
    "title": "I/O Address",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "The I/O address decoder.",
    "printVersion": "VI",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "IV",
        "eco": "A0"
      },
      {
        "print": "V",
        "eco": "_"
      },
      {
        "print": "VI",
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322009.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322009.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322009.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322009.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322009.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322009.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322009.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322009.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322009.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322009.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322009.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322009.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1010-i-o-address-files/sources/2A10-p13.png",
      "title": "2A10 I/O ADDRESS (book page 13)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 13,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "I/O ADDRESS",
      "source": 1,
      "sheetNumber": "2A10"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2718,
      "y": 643,
      "width": 92,
      "height": 360,
      "kind": "chip",
      "ref": "2B",
      "by": "tool",
      "score": 0.844
    },
    {
      "source": 1,
      "x": 3135,
      "y": 168,
      "width": 90,
      "height": 325,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.763
    },
    {
      "source": 1,
      "x": 337,
      "y": 183,
      "width": 88,
      "height": 320,
      "kind": "chip",
      "ref": "12A",
      "by": "tool",
      "score": 0.359
    },
    {
      "source": 1,
      "x": 340,
      "y": 1017,
      "width": 88,
      "height": 320,
      "kind": "chip",
      "ref": "12B",
      "by": "tool",
      "score": 0.6
    },
    {
      "source": 1,
      "x": 1857,
      "y": 590,
      "width": 90,
      "height": 328,
      "kind": "chip",
      "ref": "14C",
      "by": "tool",
      "score": 0.529
    },
    {
      "source": 1,
      "x": 722,
      "y": 183,
      "width": 93,
      "height": 320,
      "kind": "chip",
      "ref": "10A",
      "by": "tool",
      "score": 0.751
    },
    {
      "source": 1,
      "x": 1857,
      "y": 1005,
      "width": 90,
      "height": 327,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0.72
    },
    {
      "source": 1,
      "x": 3138,
      "y": 643,
      "width": 90,
      "height": 329,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.661
    },
    {
      "source": 1,
      "x": 1467,
      "y": 180,
      "width": 91,
      "height": 320,
      "kind": "chip",
      "ref": "12C",
      "by": "tool",
      "score": 0.708
    },
    {
      "source": 1,
      "x": 2152,
      "y": 178,
      "width": 90,
      "height": 319,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0.518
    },
    {
      "source": 1,
      "x": 730,
      "y": 1422,
      "width": 90,
      "height": 325,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0.678
    },
    {
      "source": 1,
      "x": 1020,
      "y": 182,
      "width": 93,
      "height": 321,
      "kind": "chip",
      "ref": "6A",
      "by": "tool",
      "score": 0.568
    },
    {
      "source": 1,
      "x": 725,
      "y": 593,
      "width": 92,
      "height": 329,
      "kind": "chip",
      "ref": "14A",
      "by": "tool",
      "score": 0.58
    },
    {
      "source": 1,
      "x": 2160,
      "y": 1830,
      "width": 90,
      "height": 320,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0.339
    },
    {
      "source": 1,
      "x": 1855,
      "y": 180,
      "width": 88,
      "height": 320,
      "kind": "chip",
      "ref": "10C",
      "by": "tool",
      "score": 0.763
    },
    {
      "source": 1,
      "x": 1860,
      "y": 1418,
      "width": 90,
      "height": 324,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0.486
    },
    {
      "source": 1,
      "x": 342,
      "y": 1425,
      "width": 90,
      "height": 325,
      "kind": "chip",
      "ref": "16B",
      "by": "tool",
      "score": 0.676
    },
    {
      "source": 1,
      "x": 2155,
      "y": 1005,
      "width": 90,
      "height": 325,
      "kind": "chip",
      "ref": "8A",
      "by": "tool",
      "score": 0.551
    },
    {
      "source": 1,
      "x": 2715,
      "y": 172,
      "width": 93,
      "height": 353,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.373
    },
    {
      "source": 1,
      "x": 339,
      "y": 597,
      "width": 88,
      "height": 328,
      "kind": "chip",
      "ref": "16A",
      "by": "tool",
      "score": 0.306
    },
    {
      "source": 1,
      "x": 2720,
      "y": 1120,
      "width": 92,
      "height": 352,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0.836
    },
    {
      "source": 1,
      "x": 1862,
      "y": 1830,
      "width": 90,
      "height": 323,
      "kind": "chip",
      "ref": "18C",
      "by": "tool",
      "score": 0.65
    },
    {
      "source": 1,
      "x": 1470,
      "y": 592,
      "width": 90,
      "height": 326,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.635
    },
    {
      "source": 1,
      "x": 3142,
      "y": 1118,
      "width": 88,
      "height": 322,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0.486
    },
    {
      "source": 1,
      "x": 1025,
      "y": 1010,
      "width": 90,
      "height": 325,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.505
    },
    {
      "source": 1,
      "x": 727,
      "y": 1017,
      "width": 90,
      "height": 318,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0.737
    },
    {
      "source": 1,
      "x": 1028,
      "y": 1805,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "ref": "8C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.384
    },
    {
      "source": 1,
      "x": 1028,
      "y": 2245,
      "width": 39,
      "height": 62,
      "kind": "gate",
      "ref": "8C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.469
    },
    {
      "source": 1,
      "x": 1147,
      "y": 1922,
      "width": 37,
      "height": 61,
      "kind": "gate",
      "ref": "8C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.528
    },
    {
      "source": 1,
      "x": 1028,
      "y": 2156,
      "width": 37,
      "height": 62,
      "kind": "gate",
      "ref": "8C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.467
    },
    {
      "source": 1,
      "x": 1029,
      "y": 2039,
      "width": 37,
      "height": 60,
      "kind": "gate",
      "ref": "8C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.537
    },
    {
      "source": 1,
      "x": 1029,
      "y": 1923,
      "width": 36,
      "height": 60,
      "kind": "gate",
      "ref": "8C",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.618
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 13,
        "sheetNumber": "2A10",
        "revision": "1010/VI",
        "title": "I/O ADDRESS",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322009-1.jpg",
        "catalogueFile": "322009/322009-Component Side - PCB Version IV.jpg",
        "side": "component",
        "version": "IV",
        "caption": "Component side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322009-2.jpg",
        "catalogueFile": "322009/322009-Solder Side - PCB Version IV.jpg",
        "side": "solder",
        "version": "IV",
        "caption": "Solder side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322009-3.jpg",
        "catalogueFile": "322009/322009-Component Side - PCB Version V.jpg",
        "side": "component",
        "version": "V",
        "caption": "Component side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322009-4.jpg",
        "catalogueFile": "322009/322009-Solder Side - PCB Version V.jpg",
        "side": "solder",
        "version": "V",
        "caption": "Solder side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322009-5.jpg",
        "catalogueFile": "322009/322009-Component Side - PCB Version VI.jpg",
        "side": "component",
        "version": "VI",
        "caption": "Component side, PCB version VI"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322009-6.jpg",
        "catalogueFile": "322009/322009-Solder Side - PCB Version VI.jpg",
        "side": "solder",
        "version": "VI",
        "caption": "Solder side, PCB version VI"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322009.html",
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
      "x": 2718,
      "y": 643,
      "width": 92,
      "height": 360,
      "kind": "chip",
      "code": "2B",
      "type": "74175",
      "score": 0.844,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2719,
        "y": 606,
        "width": 96,
        "height": 440
      }
    },
    {
      "source": 1,
      "x": 3135,
      "y": 168,
      "width": 90,
      "height": 325,
      "kind": "chip",
      "code": "4A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.763,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line driver DM8831 (14 pk in the parts list); the type is written at 12A, 6A, 6C and 4A only",
      "found": {
        "x": 3130,
        "y": 147,
        "width": 99,
        "height": 354
      }
    },
    {
      "source": 1,
      "x": 337,
      "y": 183,
      "width": 88,
      "height": 320,
      "kind": "chip",
      "code": "12A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.359,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line driver DM8831 (14 pk in the parts list); the type is written at 12A, 6A, 6C and 4A only",
      "found": {
        "x": 329,
        "y": 128,
        "width": 100,
        "height": 347
      }
    },
    {
      "source": 1,
      "x": 340,
      "y": 1017,
      "width": 88,
      "height": 320,
      "kind": "chip",
      "code": "12B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.6,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line driver DM8831 (14 pk in the parts list); the type is written at 12A, 6A, 6C and 4A only",
      "found": {
        "x": 335,
        "y": 991,
        "width": 99,
        "height": 351
      }
    },
    {
      "source": 1,
      "x": 1857,
      "y": 590,
      "width": 90,
      "height": 328,
      "kind": "chip",
      "code": "14C",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.529,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line receiver DM8820 (9 pk in the parts list); the type is written at 10A and 10C only",
      "found": {
        "x": 1854,
        "y": 567,
        "width": 90,
        "height": 370
      }
    },
    {
      "source": 1,
      "x": 722,
      "y": 183,
      "width": 93,
      "height": 320,
      "kind": "chip",
      "code": "10A",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.751,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line receiver DM8820 (9 pk in the parts list); the type is written at 10A and 10C only",
      "found": {
        "x": 722,
        "y": 172,
        "width": 94,
        "height": 342
      }
    },
    {
      "source": 1,
      "x": 1857,
      "y": 1005,
      "width": 90,
      "height": 327,
      "kind": "chip",
      "code": "18A",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.72,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line receiver DM8820 (9 pk in the parts list); the type is written at 10A and 10C only",
      "found": {
        "x": 1857,
        "y": 992,
        "width": 90,
        "height": 350
      }
    },
    {
      "source": 1,
      "x": 3138,
      "y": 643,
      "width": 90,
      "height": 329,
      "kind": "chip",
      "code": "4B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.661,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line driver DM8831 (14 pk in the parts list); the type is written at 12A, 6A, 6C and 4A only",
      "found": {
        "x": 3134,
        "y": 641,
        "width": 95,
        "height": 324
      }
    },
    {
      "source": 1,
      "x": 1467,
      "y": 180,
      "width": 91,
      "height": 320,
      "kind": "chip",
      "code": "12C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.708,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line driver DM8831 (14 pk in the parts list); the type is written at 12A, 6A, 6C and 4A only",
      "found": {
        "x": 1469,
        "y": 154,
        "width": 85,
        "height": 351
      }
    },
    {
      "source": 1,
      "x": 2152,
      "y": 178,
      "width": 90,
      "height": 319,
      "kind": "chip",
      "code": "6C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.518,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line driver DM8831 (14 pk in the parts list); the type is written at 12A, 6A, 6C and 4A only",
      "found": {
        "x": 2150,
        "y": 162,
        "width": 92,
        "height": 324
      }
    },
    {
      "source": 1,
      "x": 730,
      "y": 1422,
      "width": 90,
      "height": 325,
      "kind": "chip",
      "code": "14B",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.678,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line receiver DM8820 (9 pk in the parts list); the type is written at 10A and 10C only",
      "found": {
        "x": 733,
        "y": 1410,
        "width": 85,
        "height": 350
      }
    },
    {
      "source": 1,
      "x": 1020,
      "y": 182,
      "width": 93,
      "height": 321,
      "kind": "chip",
      "code": "6A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.568,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line driver DM8831 (14 pk in the parts list); the type is written at 12A, 6A, 6C and 4A only",
      "found": {
        "x": 1014,
        "y": 200,
        "width": 103,
        "height": 285
      }
    },
    {
      "source": 1,
      "x": 725,
      "y": 593,
      "width": 92,
      "height": 329,
      "kind": "chip",
      "code": "14A",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.58,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line receiver DM8820 (9 pk in the parts list); the type is written at 10A and 10C only",
      "found": {
        "x": 727,
        "y": 591,
        "width": 87,
        "height": 332
      }
    },
    {
      "source": 1,
      "x": 2160,
      "y": 1830,
      "width": 90,
      "height": 320,
      "kind": "chip",
      "code": "8B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line driver DM8831 (14 pk in the parts list); the type is written at 12A, 6A, 6C and 4A only",
      "found": {
        "x": 2154,
        "y": 1788,
        "width": 92,
        "height": 311
      }
    },
    {
      "source": 1,
      "x": 1855,
      "y": 180,
      "width": 88,
      "height": 320,
      "kind": "chip",
      "code": "10C",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.763,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line receiver DM8820 (9 pk in the parts list); the type is written at 10A and 10C only",
      "found": {
        "x": 1855,
        "y": 175,
        "width": 87,
        "height": 325
      }
    },
    {
      "source": 1,
      "x": 1860,
      "y": 1418,
      "width": 90,
      "height": 324,
      "kind": "chip",
      "code": "18B",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.486,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line receiver DM8820 (9 pk in the parts list); the type is written at 10A and 10C only",
      "found": {
        "x": 1860,
        "y": 1424,
        "width": 93,
        "height": 303
      }
    },
    {
      "source": 1,
      "x": 342,
      "y": 1425,
      "width": 90,
      "height": 325,
      "kind": "chip",
      "code": "16B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.676,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line driver DM8831 (14 pk in the parts list); the type is written at 12A, 6A, 6C and 4A only",
      "found": {
        "x": 339,
        "y": 1432,
        "width": 92,
        "height": 307
      }
    },
    {
      "source": 1,
      "x": 2155,
      "y": 1005,
      "width": 90,
      "height": 325,
      "kind": "chip",
      "code": "8A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.551,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line driver DM8831 (14 pk in the parts list); the type is written at 12A, 6A, 6C and 4A only",
      "found": {
        "x": 2152,
        "y": 1040,
        "width": 90,
        "height": 309
      }
    },
    {
      "source": 1,
      "x": 2715,
      "y": 172,
      "width": 93,
      "height": 353,
      "kind": "chip",
      "code": "2A",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.373,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2700,
        "y": 223,
        "width": 131,
        "height": 214
      }
    },
    {
      "source": 1,
      "x": 339,
      "y": 597,
      "width": 88,
      "height": 328,
      "kind": "chip",
      "code": "16A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line driver DM8831 (14 pk in the parts list); the type is written at 12A, 6A, 6C and 4A only",
      "found": {
        "x": 337,
        "y": 567,
        "width": 93,
        "height": 298
      }
    },
    {
      "source": 1,
      "x": 2720,
      "y": 1120,
      "width": 92,
      "height": 352,
      "kind": "chip",
      "code": "2C",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.836,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2724,
        "y": 1148,
        "width": 84,
        "height": 324
      }
    },
    {
      "source": 1,
      "x": 1862,
      "y": 1830,
      "width": 90,
      "height": 323,
      "kind": "chip",
      "code": "18C",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.65,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line receiver DM8820 (9 pk in the parts list); the type is written at 10A and 10C only",
      "found": {
        "x": 1864,
        "y": 1834,
        "width": 86,
        "height": 310
      }
    },
    {
      "source": 1,
      "x": 1470,
      "y": 592,
      "width": 90,
      "height": 326,
      "kind": "chip",
      "code": "16C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.635,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line driver DM8831 (14 pk in the parts list); the type is written at 12A, 6A, 6C and 4A only",
      "found": {
        "x": 1471,
        "y": 580,
        "width": 91,
        "height": 273
      }
    },
    {
      "source": 1,
      "x": 3142,
      "y": 1118,
      "width": 88,
      "height": 322,
      "kind": "chip",
      "code": "4C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.486,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line driver DM8831 (14 pk in the parts list); the type is written at 12A, 6A, 6C and 4A only",
      "found": {
        "x": 3141,
        "y": 1171,
        "width": 89,
        "height": 276
      }
    },
    {
      "source": 1,
      "x": 1025,
      "y": 1010,
      "width": 90,
      "height": 325,
      "kind": "chip",
      "code": "6B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.505,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line driver DM8831 (14 pk in the parts list); the type is written at 12A, 6A, 6C and 4A only",
      "found": {
        "x": 1019,
        "y": 1057,
        "width": 100,
        "height": 229
      }
    },
    {
      "source": 1,
      "x": 727,
      "y": 1017,
      "width": 90,
      "height": 318,
      "kind": "chip",
      "code": "10B",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.737,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "line receiver DM8820 (9 pk in the parts list); the type is written at 10A and 10C only",
      "found": {
        "x": 733,
        "y": 1035,
        "width": 83,
        "height": 273
      }
    },
    {
      "source": 1,
      "x": 1018,
      "y": 1057,
      "width": 102,
      "height": 237,
      "kind": "gate",
      "gate": "other",
      "code": "6B",
      "type": "8831",
      "readBy": "carried from chip box 25 at 6B, settled by a person",
      "score": 0.358,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the DM8831 chip 6B in chip box 25"
    },
    {
      "source": 1,
      "x": 991,
      "y": 2144,
      "width": 46,
      "height": 88,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "score": 0.348,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the pin number 13 and the code above the 8C inverter in box 32"
    },
    {
      "source": 1,
      "x": 1028,
      "y": 1805,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.384,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (1 pk in the parts list: 8C)",
      "found": {
        "x": 1020,
        "y": 1771,
        "width": 44,
        "height": 89
      }
    },
    {
      "source": 1,
      "x": 1028,
      "y": 2245,
      "width": 39,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.469,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 8C)"
    },
    {
      "source": 1,
      "x": 1147,
      "y": 1922,
      "width": 37,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.528,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 8C)"
    },
    {
      "source": 1,
      "x": 1028,
      "y": 2156,
      "width": 37,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.467,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 8C)"
    },
    {
      "source": 1,
      "x": 1029,
      "y": 2039,
      "width": 37,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.537,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 8C)"
    },
    {
      "source": 1,
      "x": 1029,
      "y": 1923,
      "width": 36,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "8C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.618,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 8C)"
    }
  ]
}
