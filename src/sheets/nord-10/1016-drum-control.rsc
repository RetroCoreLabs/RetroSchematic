{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 7,
    "modified": "2026-12-25T23:31:42Z"
  },
  "sheet": {
    "id": "2A16",
    "title": "DRUM CONTROL",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 20
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: OPEN 5C.9 (clock of the flip-flop half drawn as 5C): the wire carries the name SECT31 with NO level digit after it. The page has both SECT31~ (edge pin 14 and 3A.13) and SECT31 (3A.12 and 7C.10), so the drawing does not say which of the two this pin is on.\nsheet 1: INFERRED 9C.11: the wire from 7A.2 enters the bottom of the 9C box beside the corner marked 123 and has no pin number printed. The same place on both halves of 3C is the clear pin (printed 3 and 11), and every other pin drawn on 9C (5, 6, 7, 9, 10, 12) is of the second half of the 74123 in the catalogue file, whose clear pin is 11.\nsheet 1: INFERRED +5V on R1.2, R2.2, R3.2, R5.2, R6.2 and RP0.2: these resistors end in a bare bar with no text. The same bar is labelled +5V at the 270 ohm resistor (R4) and at edge pins 73 and 75.\nsheet 1: INFERRED RP1 to RP7: only one resistor, marked 1k, is drawn, from the bar to the PROT0~ line (RP0). Between each PROT line and the next there is a small Y-shaped mark with a dot on the lower line. Read here as \"the same resistor again\" on each of the seven lines below, a 1k from the line to +5V. The parts list has \"1 stk. BECKMAN 1k\", which fits one resistor pack; the pack's own pin numbers are not on the drawing, and whether R5 and R6 are in the same pack is not shown.\nsheet 1: 7C: the symbol is a box cut into four parts on the left with the crossed box on the right, one output (8). The parts hold the wire pairs 4 and 3, 2 and 13, 1 and 5, 9 and 10. No type is printed at the symbol; 7452 is the only type in the parts list that no other symbol uses. There is no catalogue file 7452. The file 74H52 has other pin groups (1,2 / 3,4,5 / 10,11 / 12,13 and pin 9 alone) and is an AND-OR without the inversion, so it does not fit the drawing as it is. The kind and-or-invert is the shape of the symbol only; the chip's real function needs its datasheet.\nsheet 1: 9B: box with a middle line and an equals-like mark; pins 12,13 to 11 and 1,2 to 3 fit the 7486 file (exclusive-OR), 1 pk 7486 in the parts list. Kind written as other because the format has no exclusive-OR kind.\nsheet 1: 3C and 9C carry 123 in a corner of the box (74123). Both halves of 3C are drawn (pins 1,2,3,13,14,15 and 5,6,7,9,10,11); of 9C only one half. 5C carries 74107, one half drawn. 17A carries 74151.\nsheet 1: Pin numbers under the 7485 boxes (2, 3, 4) and under the 8095 boxes (1, 15): each number stands to the left of its own wire. On 9A and 5A the wire of 2 runs under the box of 3 to the dot on the wire of 4 and so to ground, crossing the wire of 3 with no dot; the wire of 3 goes to the 9B gate.\nsheet 1: 17A.5 (marked 1 inside the box) is drawn as a short stub with nothing on it. 17A.6 (marked 0 inside the box) goes to 11B.13.\nsheet 1: Edge pin 25 carries the name SB6~ and is on the TIME OUT~ wire. Edge pin 26 carries the name SB7~ and is on the SYST.FAIL~ wire. Edge pin 24 carries SB5~ and (PROTECT). Edge pins 4 and 5 are both on the SYST.ERR~ wire; the name R BUSY~ stands between the two circles. Edge pin 67 carries SYST.ERR.IND~ and under it (RESET BUSY~).\nsheet 1: BIO~ and WO~: the letter O and the digit 0 look the same in this hand; the names may be BI0~ and W0~.\nsheet 1: Lamps (circle with a cross): L1 between 5B.4 and ground, with the text START (small 1) above it; L2 between 3A.4 and R4 (270 ohm to +5V), with the text SYST. ERROR under it. The parts list names no lamp.\nsheet 1: Capacitors: C1 4.7nF between 3C.14 and 3C.15 with R1 10k, text 30 us; C2 4700pF from STARTD~ to ground; C3 6.8uF between 3C.6 (marked -) and 3C.7 (marked +) with R2 33k, text 60 ms; C4 6.8uF between 9C.6 and 9C.7 with R3 33k, text 60 ms, no polarity marks; C5 220pF from SB5~ to ground. For C3 and C4 pin 1 is the end at pin 7 of the one-shot, pin 2 the end at pin 6.\nsheet 1: Parts list on the page: 1 stk. BECKMAN 1k; 1 stk. 270 ohm, 1 10k, 1 33k; 1 stk. 4,7uF, 2 6,8uF, 1 220pF; 76 term.; 1 pk. 7402, 3 7404, 1 7410, 1 7430, 1 7452, 2 7485, 1 7486, 1 74107, 2 74123, 2 DM8095; 15 pk. Differences from the drawing, none settled here: the drawing has 16 chips (17A 74151 is not in the list); two 33k are drawn, one listed; 4.7nF and 4700pF are drawn, the list has one 4,7uF and no nF or pF value but 220pF.\nsheet 1: Pins that are not on the drawing at all (no wire, no number): 7A 3,4,5,6; 3A 10,11; 3B 4,5,6; 9B 4,5,6,8,9,10; the first half of 9C (1,2,3,4,13,14,15); the first half of 5C (1,2,3,4,12,13) and 5C.6; the other outputs of the drawn one-shot halves (3C.4, 3C.12); 9A and 5A 5,7; every chip's supply pins.\nsheet 1: Title block: DRUM CONTROL 1016/III, sheet 2A16, A/S NORSK DATA-ELEKTRONIKK; drawn 9.4.73; changes 13.4.73 \"Paafoert pakkepos. og pinnenr.\", 14.5.73 \"Inntegn. 16 term.nr. tilknyttet GND\", 18.11.75 \"OPPDAT. T.O.M. ECO NR. 10-293 III\".\nPins drawn as unconnected stubs: 17A.5\nOPEN, pins not settled from the drawing (left out of every net): 5C.9"
  },
  "parts": [
    {
      "ref": "5A",
      "type": "7485",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "7485",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "8095",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11A",
      "type": "8095",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "17A",
      "type": "74151",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3C",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "74107",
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
      "ref": "7B",
      "type": "7430",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11B",
      "type": "7410",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "7402",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "7404",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "7404",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9B",
      "type": "7486",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "7404",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7C",
      "type": "7452",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C1",
      "type": "C",
      "value": "4.7NF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C2",
      "type": "C",
      "value": "4700PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C3",
      "type": "C",
      "value": "6.8UF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C4",
      "type": "C",
      "value": "6.8UF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C5",
      "type": "C",
      "value": "220PF",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "L1",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "L2",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R1",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R2",
      "type": "R",
      "value": "33KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R3",
      "type": "R",
      "value": "33KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R4",
      "type": "R",
      "value": "270OHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R5",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R6",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "RP0",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "RP1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "RP2",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "RP3",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "RP4",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "RP5",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "RP6",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "RP7",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "7A/12",
      "part": "7A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "7A/2",
      "part": "7A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "7A/8",
      "part": "7A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "7A/10",
      "part": "7A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "3A/8",
      "part": "3A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3A/6",
      "part": "3A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "3A/12",
      "part": "3A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "3A/2",
      "part": "3A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "3A/4",
      "part": "3A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "5B/2",
      "part": "5B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "5B/8",
      "part": "5B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5B/12",
      "part": "5B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "5B/4",
      "part": "5B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "5B/10",
      "part": "5B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "5B/6",
      "part": "5B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "3B/13",
      "part": "3B",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "3B/1",
      "part": "3B",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "3B/10",
      "part": "3B",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "9B/11",
      "part": "9B",
      "kind": "other",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "9B/3",
      "part": "9B",
      "kind": "other",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "11B/6",
      "part": "11B",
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
      "id": "11B/8",
      "part": "11B",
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
      "id": "11B/12",
      "part": "11B",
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
      "id": "7B/8",
      "part": "7B",
      "kind": "nand",
      "inputs": [
        1,
        2,
        3,
        4,
        5,
        6,
        11,
        12
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "7C/8",
      "part": "7C",
      "kind": "and-or-invert",
      "inputs": [
        4,
        3,
        2,
        13,
        1,
        5,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "S0",
      "active": "high",
      "pins": [
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "9A.10",
          "confidence": "read"
        },
        {
          "at": "5A.10",
          "confidence": "read"
        },
        {
          "at": "11A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S1",
      "active": "high",
      "pins": [
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "9A.12",
          "confidence": "read"
        },
        {
          "at": "5A.12",
          "confidence": "read"
        },
        {
          "at": "11A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S2",
      "active": "high",
      "pins": [
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "9A.13",
          "confidence": "read"
        },
        {
          "at": "5A.13",
          "confidence": "read"
        },
        {
          "at": "11A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S3",
      "active": "high",
      "pins": [
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "9A.15",
          "confidence": "read"
        },
        {
          "at": "5A.15",
          "confidence": "read"
        },
        {
          "at": "11A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S4",
      "active": "high",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "7A.13",
          "confidence": "read"
        },
        {
          "at": "11A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S4",
      "active": "low",
      "printed": "S4~",
      "pins": [
        {
          "at": "7A.12",
          "confidence": "read"
        },
        {
          "at": "9B.12",
          "confidence": "read"
        },
        {
          "at": "9B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA0",
      "active": "high",
      "pins": [
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "9A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA1",
      "active": "high",
      "pins": [
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "9A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA2",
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
      "name": "DA3",
      "active": "high",
      "pins": [
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "9A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DA4",
      "active": "high",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "9B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9B_11",
      "active": "none",
      "pins": [
        {
          "at": "9B.11",
          "confidence": "read"
        },
        {
          "at": "9A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EQUAL",
      "active": "high",
      "pins": [
        {
          "at": "9A.6",
          "confidence": "read"
        },
        {
          "at": "P.38",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9B_3",
      "active": "none",
      "pins": [
        {
          "at": "9B.3",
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
          "at": "3A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SECT0",
      "active": "low",
      "printed": "SECT0~",
      "pins": [
        {
          "at": "3A.8",
          "confidence": "read"
        },
        {
          "at": "7C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "START",
      "active": "high",
      "pins": [
        {
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "3C.2",
          "confidence": "read"
        },
        {
          "at": "5B.1",
          "confidence": "read"
        },
        {
          "at": "3C.10",
          "confidence": "read"
        },
        {
          "at": "5B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STARTD",
      "active": "low",
      "printed": "STARTD~",
      "pins": [
        {
          "at": "5B.2",
          "confidence": "read"
        },
        {
          "at": "C2.1",
          "confidence": "read"
        },
        {
          "at": "3B.12",
          "confidence": "read"
        },
        {
          "at": "3B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_13",
      "active": "none",
      "pins": [
        {
          "at": "3C.13",
          "confidence": "read"
        },
        {
          "at": "3B.11",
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
          "at": "3B.13",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_14",
      "active": "none",
      "pins": [
        {
          "at": "3C.14",
          "confidence": "read"
        },
        {
          "at": "C1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_15",
      "active": "none",
      "pins": [
        {
          "at": "3C.15",
          "confidence": "read"
        },
        {
          "at": "C1.2",
          "confidence": "read"
        },
        {
          "at": "R1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_6",
      "active": "none",
      "pins": [
        {
          "at": "3C.6",
          "confidence": "read"
        },
        {
          "at": "C3.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_7",
      "active": "none",
      "pins": [
        {
          "at": "3C.7",
          "confidence": "read"
        },
        {
          "at": "C3.1",
          "confidence": "read"
        },
        {
          "at": "R2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_5",
      "active": "none",
      "pins": [
        {
          "at": "3C.5",
          "confidence": "read"
        },
        {
          "at": "3B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SB4",
      "active": "high",
      "pins": [
        {
          "at": "3B.1",
          "confidence": "read"
        },
        {
          "at": "5B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TIME OUT",
      "active": "low",
      "printed": "TIME OUT~",
      "pins": [
        {
          "at": "5B.10",
          "confidence": "read"
        },
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "11B.5",
          "confidence": "read"
        },
        {
          "at": "7B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VB",
      "active": "high",
      "pins": [
        {
          "at": "3A.6",
          "confidence": "read"
        },
        {
          "at": "3C.3",
          "confidence": "read"
        },
        {
          "at": "3C.11",
          "confidence": "read"
        },
        {
          "at": "5C.11",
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
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "5B.9",
          "confidence": "read"
        },
        {
          "at": "5C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CI",
      "active": "high",
      "pins": [
        {
          "at": "5B.8",
          "confidence": "read"
        },
        {
          "at": "7C.4",
          "confidence": "read"
        },
        {
          "at": "7C.2",
          "confidence": "read"
        },
        {
          "at": "7C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BIO",
      "active": "low",
      "printed": "BIO~",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "7C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WO",
      "active": "low",
      "printed": "WO~",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "7C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STP",
      "active": "high",
      "pins": [
        {
          "at": "5C.5",
          "confidence": "read"
        },
        {
          "at": "7C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SECT31",
      "active": "low",
      "printed": "SECT31~",
      "pins": [
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "3A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SECT31",
      "active": "high",
      "pins": [
        {
          "at": "3A.12",
          "confidence": "read"
        },
        {
          "at": "7C.10",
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
          "at": "9C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TEST",
      "active": "high",
      "pins": [
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "7A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7A_2",
      "active": "none",
      "pins": [
        {
          "at": "7A.2",
          "confidence": "read"
        },
        {
          "at": "9C.11",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "9C_6",
      "active": "none",
      "pins": [
        {
          "at": "9C.6",
          "confidence": "read"
        },
        {
          "at": "C4.2",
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
          "at": "C4.1",
          "confidence": "read"
        },
        {
          "at": "R3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLOCK FAIL",
      "active": "low",
      "printed": "CLOCK FAIL~",
      "pins": [
        {
          "at": "9C.12",
          "confidence": "read"
        },
        {
          "at": "11B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9C_5",
      "active": "none",
      "pins": [
        {
          "at": "9C.5",
          "confidence": "read"
        },
        {
          "at": "7A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CL.FAIL IND",
      "active": "low",
      "printed": "CL.FAIL IND~",
      "pins": [
        {
          "at": "7A.8",
          "confidence": "read"
        },
        {
          "at": "P.61",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB0",
      "active": "high",
      "pins": [
        {
          "at": "11A.7",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB1",
      "active": "high",
      "pins": [
        {
          "at": "11A.5",
          "confidence": "read"
        },
        {
          "at": "P.52",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB2",
      "active": "high",
      "pins": [
        {
          "at": "11A.11",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB3",
      "active": "high",
      "pins": [
        {
          "at": "11A.3",
          "confidence": "read"
        },
        {
          "at": "P.54",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB4",
      "active": "high",
      "pins": [
        {
          "at": "11A.13",
          "confidence": "read"
        },
        {
          "at": "P.55",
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
          "at": "11A.1",
          "confidence": "read"
        },
        {
          "at": "11A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M0",
      "active": "low",
      "printed": "M0~",
      "pins": [
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "13A.6",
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
          "at": "13A.2",
          "confidence": "read"
        },
        {
          "at": "3B.9",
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
          "at": "13A.12",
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
          "at": "13A.10",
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
          "at": "13A.7",
          "confidence": "read"
        },
        {
          "at": "P.63",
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
          "at": "13A.3",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SYST.ERR.IND",
      "active": "low",
      "printed": "SYST.ERR.IND~",
      "pins": [
        {
          "at": "13A.5",
          "confidence": "read"
        },
        {
          "at": "P.67",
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
          "at": "13A.11",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "COMPARE IND",
      "active": "low",
      "printed": "COMPARE IND~",
      "pins": [
        {
          "at": "13A.9",
          "confidence": "read"
        },
        {
          "at": "P.71",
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
          "at": "3A.1",
          "confidence": "read"
        },
        {
          "at": "3A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SYST.ERR",
      "active": "low",
      "printed": "SYST.ERR~",
      "pins": [
        {
          "at": "3A.2",
          "confidence": "read"
        },
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "13A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_4",
      "active": "none",
      "pins": [
        {
          "at": "3A.4",
          "confidence": "read"
        },
        {
          "at": "L2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "L2_2",
      "active": "none",
      "pins": [
        {
          "at": "L2.2",
          "confidence": "read"
        },
        {
          "at": "R4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DMUV",
      "active": "high",
      "pins": [
        {
          "at": "P.31",
          "confidence": "read"
        },
        {
          "at": "11B.10",
          "confidence": "read"
        },
        {
          "at": "R5.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "POWER VALID",
      "active": "high",
      "pins": [
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "11B.9",
          "confidence": "read"
        },
        {
          "at": "R6.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11B_8",
      "active": "none",
      "pins": [
        {
          "at": "11B.8",
          "confidence": "read"
        },
        {
          "at": "5B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SYST.FAIL",
      "active": "low",
      "printed": "SYST.FAIL~",
      "pins": [
        {
          "at": "5B.6",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "11B.4",
          "confidence": "read"
        },
        {
          "at": "7B.2",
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
          "at": "11B.12",
          "confidence": "read"
        },
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "C5.1",
          "confidence": "read"
        },
        {
          "at": "11B.3",
          "confidence": "read"
        },
        {
          "at": "7B.12",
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
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "7B.1",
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
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "7B.3",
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
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "7B.4",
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
          "at": "7B.6",
          "confidence": "read"
        },
        {
          "at": "7B.5",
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
          "at": "7A.11",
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
          "at": "7A.10",
          "confidence": "read"
        },
        {
          "at": "P.37",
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
          "at": "5B.12",
          "confidence": "read"
        },
        {
          "at": "5B.3",
          "confidence": "read"
        },
        {
          "at": "P.59",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_4",
      "active": "none",
      "pins": [
        {
          "at": "5B.4",
          "confidence": "read"
        },
        {
          "at": "L1.1",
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
          "at": "17A.11",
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
          "at": "17A.10",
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
          "at": "17A.9",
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
          "at": "3B.8",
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
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "17A.4",
          "confidence": "read"
        },
        {
          "at": "RP0.1",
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
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "17A.3",
          "confidence": "read"
        },
        {
          "at": "RP1.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "PROT2",
      "active": "low",
      "printed": "PROT2~",
      "pins": [
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "17A.2",
          "confidence": "read"
        },
        {
          "at": "RP2.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "PROT3",
      "active": "low",
      "printed": "PROT3~",
      "pins": [
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "17A.1",
          "confidence": "read"
        },
        {
          "at": "RP3.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "PROT4",
      "active": "low",
      "printed": "PROT4~",
      "pins": [
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "17A.15",
          "confidence": "read"
        },
        {
          "at": "RP4.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "PROT5",
      "active": "low",
      "printed": "PROT5~",
      "pins": [
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "17A.14",
          "confidence": "read"
        },
        {
          "at": "RP5.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "PROT6",
      "active": "low",
      "printed": "PROT6~",
      "pins": [
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "17A.13",
          "confidence": "read"
        },
        {
          "at": "RP6.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "PROT7",
      "active": "low",
      "printed": "PROT7~",
      "pins": [
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "17A.12",
          "confidence": "read"
        },
        {
          "at": "RP7.1",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "17A_6",
      "active": "none",
      "pins": [
        {
          "at": "17A.6",
          "confidence": "read"
        },
        {
          "at": "11B.13",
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
          "at": "11B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PE",
      "active": "high",
      "pins": [
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "11B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "9A.2",
          "confidence": "read"
        },
        {
          "at": "9A.4",
          "confidence": "read"
        },
        {
          "at": "5A.9",
          "confidence": "read"
        },
        {
          "at": "5A.11",
          "confidence": "read"
        },
        {
          "at": "5A.14",
          "confidence": "read"
        },
        {
          "at": "5A.1",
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
          "at": "9B.1",
          "confidence": "read"
        },
        {
          "at": "3C.1",
          "confidence": "read"
        },
        {
          "at": "3C.9",
          "confidence": "read"
        },
        {
          "at": "5C.8",
          "confidence": "read"
        },
        {
          "at": "3A.5",
          "confidence": "read"
        },
        {
          "at": "9C.9",
          "confidence": "read"
        },
        {
          "at": "13A.1",
          "confidence": "read"
        },
        {
          "at": "13A.15",
          "confidence": "read"
        },
        {
          "at": "17A.7",
          "confidence": "read"
        },
        {
          "at": "C2.2",
          "confidence": "read"
        },
        {
          "at": "C5.2",
          "confidence": "read"
        },
        {
          "at": "L1.2",
          "confidence": "read"
        },
        {
          "at": "P.56",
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
          "at": "P.72",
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
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "R4.2",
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
          "at": "R3.2",
          "confidence": "inferred"
        },
        {
          "at": "R5.2",
          "confidence": "inferred"
        },
        {
          "at": "R6.2",
          "confidence": "inferred"
        },
        {
          "at": "RP0.2",
          "confidence": "inferred"
        },
        {
          "at": "RP1.2",
          "confidence": "inferred"
        },
        {
          "at": "RP2.2",
          "confidence": "inferred"
        },
        {
          "at": "RP3.2",
          "confidence": "inferred"
        },
        {
          "at": "RP4.2",
          "confidence": "inferred"
        },
        {
          "at": "RP5.2",
          "confidence": "inferred"
        },
        {
          "at": "RP6.2",
          "confidence": "inferred"
        },
        {
          "at": "RP7.2",
          "confidence": "inferred"
        }
      ]
    }
  ],
  "board": {
    "number": "1016",
    "title": "DRUM CONTROL",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "1016-drum-control-files/sources/2A16-p20.png",
      "title": "2A16 DRUM CONTROL (book page 20)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 20,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "DRUM CONTROL",
      "source": 1,
      "sheetNumber": "2A16"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1108,
      "y": 263,
      "width": 117,
      "height": 352,
      "kind": "chip",
      "ref": "5A",
      "by": "tool",
      "score": 0.822
    },
    {
      "source": 1,
      "x": 488,
      "y": 259,
      "width": 119,
      "height": 351,
      "kind": "chip",
      "ref": "9A",
      "by": "tool",
      "score": 0.889
    },
    {
      "source": 1,
      "x": 2953,
      "y": 980,
      "width": 90,
      "height": 355,
      "kind": "chip",
      "ref": "13A",
      "by": "tool",
      "score": 0.905
    },
    {
      "source": 1,
      "x": 2957,
      "y": 451,
      "width": 91,
      "height": 354,
      "kind": "chip",
      "ref": "11A",
      "by": "tool",
      "score": 0.94
    },
    {
      "source": 1,
      "x": 567,
      "y": 1800,
      "width": 118,
      "height": 268,
      "kind": "chip",
      "ref": "17A",
      "by": "tool",
      "score": 0.723
    },
    {
      "source": 1,
      "x": 482,
      "y": 933,
      "width": 91,
      "height": 177,
      "kind": "chip",
      "ref": "3C",
      "by": "tool",
      "score": 0.466
    },
    {
      "source": 1,
      "x": 1867,
      "y": 797,
      "width": 90,
      "height": 178,
      "kind": "chip",
      "ref": "3C",
      "by": "tool",
      "score": 0.441
    },
    {
      "source": 1,
      "x": 1043,
      "y": 937,
      "width": 90,
      "height": 178,
      "kind": "chip",
      "ref": "5C",
      "by": "tool",
      "score": 0.389
    },
    {
      "source": 1,
      "x": 2050,
      "y": 270,
      "width": 87,
      "height": 177,
      "kind": "chip",
      "ref": "9C",
      "by": "tool",
      "score": 0.368
    },
    {
      "source": 1,
      "x": 3010,
      "y": 1515,
      "width": 31,
      "height": 238,
      "kind": "gate",
      "ref": "7B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.688
    },
    {
      "source": 1,
      "x": 2070,
      "y": 1329,
      "width": 29,
      "height": 90,
      "kind": "gate",
      "ref": "11B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.395
    },
    {
      "source": 1,
      "x": 1070,
      "y": 1911,
      "width": 30,
      "height": 89,
      "kind": "gate",
      "ref": "11B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.304
    },
    {
      "source": 1,
      "x": 2068,
      "y": 1627,
      "width": 29,
      "height": 90,
      "kind": "gate",
      "ref": "11B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.309
    },
    {
      "source": 1,
      "x": 2073,
      "y": 807,
      "width": 30,
      "height": 63,
      "kind": "gate",
      "ref": "3B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.329
    },
    {
      "source": 1,
      "x": 660,
      "y": 949,
      "width": 30,
      "height": 59,
      "kind": "gate",
      "ref": "3B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.328
    },
    {
      "source": 1,
      "x": 952,
      "y": 1803,
      "width": 30,
      "height": 64,
      "kind": "gate",
      "ref": "3B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.367
    },
    {
      "source": 1,
      "x": 2213,
      "y": 1645,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "ref": "5B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.316
    },
    {
      "source": 1,
      "x": 1365,
      "y": 1325,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "5B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.553
    },
    {
      "source": 1,
      "x": 1365,
      "y": 1445,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "ref": "5B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.527
    },
    {
      "source": 1,
      "x": 2190,
      "y": 915,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "ref": "5B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.489
    },
    {
      "source": 1,
      "x": 1481,
      "y": 1448,
      "width": 31,
      "height": 57,
      "kind": "gate",
      "ref": "5B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.543
    },
    {
      "source": 1,
      "x": 481,
      "y": 1228,
      "width": 31,
      "height": 59,
      "kind": "gate",
      "ref": "5B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.63
    },
    {
      "source": 1,
      "x": 2255,
      "y": 388,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "ref": "7A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.499
    },
    {
      "source": 1,
      "x": 308,
      "y": 757,
      "width": 31,
      "height": 56,
      "kind": "gate",
      "ref": "7A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.534
    },
    {
      "source": 1,
      "x": 3127,
      "y": 1605,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "7A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.553
    },
    {
      "source": 1,
      "x": 2018,
      "y": 533,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "ref": "7A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.624
    },
    {
      "source": 1,
      "x": 1048,
      "y": 673,
      "width": 57,
      "height": 58,
      "kind": "gate",
      "ref": "9B",
      "gateKind": "other",
      "by": "tool",
      "score": 0.738
    },
    {
      "source": 1,
      "x": 425,
      "y": 669,
      "width": 60,
      "height": 58,
      "kind": "gate",
      "ref": "9B",
      "gateKind": "other",
      "by": "tool",
      "score": 0.817
    },
    {
      "source": 1,
      "x": 1367,
      "y": 1207,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "ref": "3A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.523
    },
    {
      "source": 1,
      "x": 1312,
      "y": 500,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "ref": "3A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.512
    },
    {
      "source": 1,
      "x": 2215,
      "y": 1452,
      "width": 32,
      "height": 57,
      "kind": "gate",
      "ref": "3A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.56
    },
    {
      "source": 1,
      "x": 2215,
      "y": 1349,
      "width": 32,
      "height": 56,
      "kind": "gate",
      "ref": "3A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.605
    },
    {
      "source": 1,
      "x": 1367,
      "y": 965,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "ref": "3A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.521
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 20,
        "sheetNumber": "2A16",
        "revision": "1016/III",
        "title": "DRUM CONTROL",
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
      "x": 1108,
      "y": 263,
      "width": 117,
      "height": 352,
      "kind": "chip",
      "code": "5A",
      "type": "7485",
      "score": 0.822,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1106,
        "y": 192,
        "width": 121,
        "height": 515
      }
    },
    {
      "source": 1,
      "x": 488,
      "y": 259,
      "width": 119,
      "height": 351,
      "kind": "chip",
      "code": "9A",
      "type": "7485",
      "readBy": "a person, 2026-12-24",
      "score": 0.889,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 495,
        "y": 183,
        "width": 110,
        "height": 519
      }
    },
    {
      "source": 1,
      "x": 2953,
      "y": 980,
      "width": 90,
      "height": 355,
      "kind": "chip",
      "code": "13A",
      "type": "8095",
      "score": 0.905,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8095",
      "found": {
        "x": 2957,
        "y": 914,
        "width": 83,
        "height": 481
      }
    },
    {
      "source": 1,
      "x": 2957,
      "y": 451,
      "width": 91,
      "height": 354,
      "kind": "chip",
      "code": "11A",
      "type": "8095",
      "readBy": "a person, 2026-12-24",
      "score": 0.94,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8095",
      "found": {
        "x": 2959,
        "y": 405,
        "width": 86,
        "height": 451
      }
    },
    {
      "source": 1,
      "x": 567,
      "y": 1800,
      "width": 118,
      "height": 268,
      "kind": "chip",
      "code": "17A",
      "type": "74151",
      "score": 0.723,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74151; the parts list (15 pk) names no 74151",
      "found": {
        "x": 569,
        "y": 1786,
        "width": 114,
        "height": 304
      }
    },
    {
      "source": 1,
      "x": 482,
      "y": 933,
      "width": 91,
      "height": 177,
      "kind": "chip",
      "code": "3C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.466,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual one-shot 74123 (written 123)",
      "found": {
        "x": 482,
        "y": 918,
        "width": 97,
        "height": 257
      }
    },
    {
      "source": 1,
      "x": 1043,
      "y": 937,
      "width": 90,
      "height": 178,
      "kind": "chip",
      "code": "5C",
      "type": "74107",
      "readBy": "a person, 2026-12-24",
      "score": 0.389,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual flip-flop 74107",
      "found": {
        "x": 1038,
        "y": 904,
        "width": 94,
        "height": 236
      }
    },
    {
      "source": 1,
      "x": 1867,
      "y": 797,
      "width": 90,
      "height": 178,
      "kind": "chip",
      "code": "3C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.441,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual one-shot 74123 (written 123)",
      "found": {
        "x": 1865,
        "y": 766,
        "width": 84,
        "height": 241
      }
    },
    {
      "source": 1,
      "x": 2050,
      "y": 270,
      "width": 87,
      "height": 177,
      "kind": "chip",
      "code": "9C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.368,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual one-shot 74123 (written 123)",
      "found": {
        "x": 2050,
        "y": 263,
        "width": 87,
        "height": 199
      }
    },
    {
      "source": 1,
      "x": 1872,
      "y": 270,
      "width": 59,
      "height": 235,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "7C",
      "readBy": "a person, 2026-12-24",
      "score": 0.369,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR gate; the parts list names 1 pk 7452 for it; 7452 has no catalogue file, type left empty",
      "found": {
        "x": 1887,
        "y": 322,
        "width": 53,
        "height": 112
      }
    },
    {
      "source": 1,
      "x": 3010,
      "y": 1515,
      "width": 31,
      "height": 238,
      "kind": "gate",
      "gate": "nand",
      "code": "7B",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.688,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8-input NAND: 7430 (1 pk in the parts list: 7B)",
      "found": {
        "x": 3004,
        "y": 1577,
        "width": 43,
        "height": 116
      }
    },
    {
      "source": 1,
      "x": 2070,
      "y": 1329,
      "width": 29,
      "height": 90,
      "kind": "gate",
      "gate": "nand",
      "code": "11B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.395,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "3-input NAND: 7410 (1 pk in the parts list: 11B)",
      "found": {
        "x": 2063,
        "y": 1337,
        "width": 44,
        "height": 81
      }
    },
    {
      "source": 1,
      "x": 2073,
      "y": 807,
      "width": 30,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "3B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 3B)",
      "found": {
        "x": 2054,
        "y": 800,
        "width": 48,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2213,
      "y": 1645,
      "width": 32,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 2188,
        "y": 1626,
        "width": 45,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 660,
      "y": 949,
      "width": 30,
      "height": 59,
      "kind": "gate",
      "gate": "nor",
      "code": "3B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 3B)",
      "found": {
        "x": 645,
        "y": 942,
        "width": 43,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1070,
      "y": 1911,
      "width": 30,
      "height": 89,
      "kind": "gate",
      "gate": "nand",
      "code": "11B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "3-input NAND: 7410 (1 pk in the parts list: 11B)",
      "found": {
        "x": 1060,
        "y": 1908,
        "width": 45,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 952,
      "y": 1803,
      "width": 30,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "3B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.367,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with a cross, 2 inputs: 7402 NOR (1 pk in the parts list: 3B)",
      "found": {
        "x": 932,
        "y": 1800,
        "width": 44,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2255,
      "y": 388,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.499,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 2254,
        "y": 386,
        "width": 34,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1365,
      "y": 1325,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.553,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 1364,
        "y": 1325,
        "width": 36,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1365,
      "y": 1445,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.527,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 1364,
        "y": 1445,
        "width": 36,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2190,
      "y": 915,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.489,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 2191,
        "y": 914,
        "width": 33,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2068,
      "y": 1627,
      "width": 29,
      "height": 90,
      "kind": "gate",
      "gate": "nand",
      "code": "11B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "3-input NAND: 7410 (1 pk in the parts list: 11B)",
      "found": {
        "x": 2056,
        "y": 1625,
        "width": 37,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 308,
      "y": 757,
      "width": 31,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.534,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 308,
        "y": 757,
        "width": 36,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1481,
      "y": 1448,
      "width": 31,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.543,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 1481,
        "y": 1447,
        "width": 34,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1048,
      "y": 673,
      "width": 57,
      "height": 58,
      "kind": "gate",
      "gate": "other",
      "code": "9B",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.738,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals sign, 2 inputs: 7486 exclusive-OR (1 pk in the parts list: 9B)",
      "found": {
        "x": 1052,
        "y": 676,
        "width": 45,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 3127,
      "y": 1605,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.553,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 3126,
        "y": 1605,
        "width": 34,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 481,
      "y": 1228,
      "width": 31,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "5B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.63,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 483,
        "y": 1227,
        "width": 32,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1367,
      "y": 1207,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.523,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 1366,
        "y": 1206,
        "width": 34,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1312,
      "y": 500,
      "width": 30,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.512,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 1312,
        "y": 502,
        "width": 35,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2215,
      "y": 1452,
      "width": 32,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.56,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 2215,
        "y": 1455,
        "width": 36,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 425,
      "y": 669,
      "width": 60,
      "height": 58,
      "kind": "gate",
      "gate": "other",
      "code": "9B",
      "type": "7486",
      "readBy": "a person, 2026-12-24",
      "score": 0.817,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "box with an equals sign, 2 inputs: 7486 exclusive-OR (1 pk in the parts list: 9B)",
      "found": {
        "x": 434,
        "y": 672,
        "width": 41,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 2215,
      "y": 1349,
      "width": 32,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.605,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 2216,
        "y": 1351,
        "width": 34,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2018,
      "y": 533,
      "width": 32,
      "height": 58,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.624,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 2019,
        "y": 534,
        "width": 32,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1367,
      "y": 965,
      "width": 30,
      "height": 60,
      "kind": "gate",
      "gate": "not",
      "code": "3A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.521,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (3 pk in the parts list: 3A, 5B, 7A)",
      "found": {
        "x": 1367,
        "y": 970,
        "width": 36,
        "height": 49
      }
    }
  ]
}
