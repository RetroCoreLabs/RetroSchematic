{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 10,
    "modified": "2027-01-02T01:17:10Z"
  },
  "sheet": {
    "id": "2A63",
    "title": "HP TIMING A",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 76
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list printed on the page: 2 pk 7400, 1 7402, 3 7404, 1 7454, 2 7474, 1 7496, 2 7497, 2 74123, 1 74132, 4 74161, 1 7442, 1 74174, 21 pk. The types of 7C, 16C, 7B, 13B, 1B, 4B, 10C, 16B, 10B, 4A, 7A and 10A are not printed at their symbols; they come from this list and the pin numbers drawn.\nsheet 1: 7C and 16C: two boxes each, a one-shot with its capacitor and resistor on top; pins 14, 15, 2, 1, 3, 13 and 6, 7, 10, 9, 11, 12, 5 fit the 74123, the only one-shot in the list (2 of them).\nsheet 1: 7B and 13B: flip-flop boxes with pins 13, 11, 12, 10, 9 or 8 and 1, 3, 2, 5; they fit the 7474 (2 in the list).\nsheet 1: 1B: box cut into four parts with the crossed box on the right, pin pairs 1 and 13, 2 and 3, 4 and 5, 9 and 10, output 8; fits the 7454 (1 in the list).\nsheet 1: 10B: four crossed gate boxes with pins 5,6>4, 2,3>1, 8,9>10, 11,12>13; fits the 7402 (1 in the list).\nsheet 1: 4A, 7A, 10A: inverter boxes; 3 pk 7404 in the list.\nsheet 1: 4B, 10C, 16B: plain gate boxes with NAND pin numbers. The list has 2 pk 7400 and 1 pk 74132. The four 4B gates are drawn with an extra bar at the top right and the bottom left of the box, which the 10C and 16B gates do not have, and two of them are the oscillators; 4B is written 74132 and 10C, 16B 7400 on that ground. It is not printed.\nsheet 1: The names printed at the circles (WC at 4, M1 at 9, SD8 at 21 ...) are the card's own, not the I/O bus names of nord10-io-card-backplane, and no supply pin is drawn; no connector line is written.\nsheet 1: R-4B-1 and R-4B-3 are drawn as a resistor with an arrow through it and the text 0-500 ohm (adjustable); the reading format has no adjustable resistor, so they are written 500OHM. Pin 1 = the end at the gate inputs, pin 2 = the end at the 100 ohm resistor.\nsheet 1: C-16C-1 (10 uF) and C-16C-2 (1 uF) are drawn with one plate as a bracket (polarised); the bracket plate is on the side of pin 14 (upper box) and pin 6 (lower box). Pin 1 = that side, pin 2 = the side of pin 15 or 7.\nsheet 1: R-10C-2: the 1.5k resistor drawn alone at the lower right from a bar with the text +5V to a signal diamond H. It stands at no chip; it is named after 10C, the gate drawn nearest above it.\nsheet 1: Texts beside the timing parts: 27,8 us (45 ips) at the 800 BPI oscillator, 40 us (45 ips) at the 556 BPI oscillator, (3,3 us) at 7C upper, (10 us) at 7C lower, (50 ms) at 16C upper, (3,3 ms) at 16C lower.\nsheet 1: 800BPI is printed with no level digit (diamond at 4B pin 3 and the text at pin 2 of 10D and 7D).\nsheet 1: 4B_8 has no name at the wire; the text beside the gates says 556 BPI oscillator. The wire from 4B pin 8 has a dot before 1B pin 10 and runs down and round to 5D pin 2; it crosses the H wire of 5D pins 9, 7, 10 with no dot.\nsheet 1: SD8: the wire from 10C pin 3 goes to circle 31, printed SB13 digit 1 with (800 BPI) under it, and through a dot to a diamond printed SD8 digit 1. The net takes the name used inside the card.\nsheet 1: 10D and 7D: pins 14, 13, 12 (10D) and 14, 12, 11 (7D) are drawn as short stubs with nothing on them. 5D: only pins 1, 9, 2, 7, 10 and 12 are drawn. 13D: pins 11 to 14 are not drawn.\nsheet 1: 7D pin 1 is joined by a bracket to the vertical wire of pins 3, 4, 5, 6, 9, which ends in a dot on the H wire. On 10D the same vertical wire carries pins 3, 4, 5, 6, 9 and pin 1 goes to MOVE. The 800BPI wire to pin 2 crosses that vertical wire with no dot on both chips.\nsheet 1: CF~: circle 55 is printed CFOW digit 0; the same wire has a dot and a diamond printed CF digit 0. The net takes the name used inside the card.\nsheet 1: CR~: the wire from circle 20 (CR digit 0) has a dot and a diamond with no text beside it; 7A pin 1 has the text CR digit 0.\nsheet 1: M4~ and M6~: each wire from its circle has a dot and a diamond with no text; 10C pins 9 and 10 have the texts M4 digit 0 and M6 digit 0. (WRITE EOF GAP) is printed under M4, (WRITE SKIP) under M6.\nsheet 1: 13B: EGAP is written in the box and a 0 stands inside at pin 8.\nsheet 1: ODD has (Odd no. of records) and EVEN has (Even parity) printed after the name.\nsheet 1: HP UNIT is printed once, at circle 82, followed by 0 with level digit 0; circles 84, 87 and 91 have only 1, 2, 3 with level digit 0 under it.\nsheet 1: 13A: pins 1, 13, 14, 12, 15 are not drawn. 16A: only pins 15, 14, 13, 12 and 1 to 4 are drawn.\nsheet 1: 1A: a 2 is written inside the box at pin 14. Only pins 8, 9, 14, 1 and 16 are drawn.\nsheet 1: WRITE CORE at circle 81 has no level digit.\nsheet 1: STP: circle 33 with the text STP digit 1 stands alone at the right of the page; no wire is drawn to it.\nsheet 1: Supply bars: the timing resistors of 7C and 16C, the three 1.5k resistors at SD8, SD5, SD2 and the 1k resistor at 1A pin 9 each end in a short bar across the lead with no text. The same bar at the 1.5k resistor of H is marked +5V, so these ends are written on +5V as inferred.\nsheet 1: GND: the capacitors of the oscillators, 7C pin 1, 16C pins 1 and 9 and 16A pins 13, 12 end in a ground symbol; the others end at the text GND.\nsheet 1: 4C: a vertical wire left of the box joins pins 14 (corner), 15, 2, 3 (dots), 11 and 10 (dots) and ends at the text GND. The H wire to pin 12 crosses it with no dot. Pin 4 has its own wire to H and pin 1 its own wire to CR.\nsheet 1: 13C: the same vertical wire starts at pin 4 (corner) and joins pins 14, 15, 2, 3, 11, 10 (dots) down to GND. The H wires to pin 1 and to pin 12 cross it with no dot, so pin 1 and pin 12 are written on H and pin 4 on GND. The crossing at pin 1 lies 30 pixels under the corner of pin 4; in close-up there is no dot on it.\nsheet 1: 13D: pin 3 goes by a corner down to a dot on the GND wire of pin 5; pin 4 goes by a corner down to a dot on the H wire of pin 6 and crosses the GND wire with no dot.\nsheet 1: 5D: the H wire has a dot before pin 9 and runs down and round to pins 7 and 10 (dot).\nsheet 1: Drawn but not parts: two timing sketches (CF and ENABLE WRITE with \"delay (45 ips)\"; CF and EGAP with \"~3000 800 BPI pulses, 83 ms (45 ips)\") and the text \"Delay: 9 ms for 9-tracks only 45 ips (adjust by adjusting 556 BPI oscillator), 10 ms for 7-tracks\".\nPins drawn as unconnected stubs: 10D.12 10D.13 10D.14 7D.11 7D.12 7D.14"
  },
  "parts": [
    {
      "ref": "1A",
      "type": "7496",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7D",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10D",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "7497",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "7442",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "7497",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13D",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4B",
      "type": "74132",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7C",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "7474",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "7454",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-16C-1",
      "type": "C",
      "confidence": "read",
      "value": "10UF",
      "page": "1"
    },
    {
      "ref": "C-16C-2",
      "type": "C",
      "confidence": "read",
      "value": "1UF",
      "page": "1"
    },
    {
      "ref": "C-4B-1",
      "type": "C",
      "confidence": "read",
      "value": "100NF",
      "page": "1"
    },
    {
      "ref": "C-4B-2",
      "type": "C",
      "confidence": "read",
      "value": "100NF",
      "page": "1"
    },
    {
      "ref": "C-7C-1",
      "type": "C",
      "confidence": "read",
      "value": "330PF",
      "page": "1"
    },
    {
      "ref": "C-7C-2",
      "type": "C",
      "confidence": "read",
      "value": "4700PF",
      "page": "1"
    },
    {
      "ref": "R-10C-1",
      "type": "R",
      "confidence": "read",
      "value": "1.5KOHM",
      "page": "1"
    },
    {
      "ref": "R-10C-2",
      "type": "R",
      "confidence": "read",
      "value": "1.5KOHM",
      "page": "1"
    },
    {
      "ref": "R-16C-1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-16C-2",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-1A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-4A-1",
      "type": "R",
      "confidence": "read",
      "value": "1.5KOHM",
      "page": "1"
    },
    {
      "ref": "R-4B-1",
      "type": "R",
      "confidence": "read",
      "value": "500OHM",
      "page": "1"
    },
    {
      "ref": "R-4B-2",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-4B-3",
      "type": "R",
      "confidence": "read",
      "value": "500OHM",
      "page": "1"
    },
    {
      "ref": "R-4B-4",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-7A-1",
      "type": "R",
      "confidence": "read",
      "value": "1.5KOHM",
      "page": "1"
    },
    {
      "ref": "R-7C-1",
      "type": "R",
      "confidence": "read",
      "value": "33KOHM",
      "page": "1"
    },
    {
      "ref": "R-7C-2",
      "type": "R",
      "confidence": "read",
      "value": "5.6KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "4B/6",
      "part": "4B",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4B/3",
      "part": "4B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "4B/11",
      "part": "4B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "4B/8",
      "part": "4B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "1B/8",
      "part": "1B",
      "kind": "and-or-invert",
      "inputs": [
        1,
        13,
        2,
        3,
        4,
        5,
        9,
        10
      ],
      "output": 8,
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
      "id": "10B/4",
      "part": "10B",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "10B/1",
      "part": "10B",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "10B/10",
      "part": "10B",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "10B/13",
      "part": "10B",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "4A/10",
      "part": "4A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "4A/6",
      "part": "4A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "4A/4",
      "part": "4A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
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
      "id": "7A/4",
      "part": "7A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "10A/8",
      "part": "10A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10A/12",
      "part": "10A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "10A/10",
      "part": "10A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "10A/6",
      "part": "10A",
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
      "name": "4B_4",
      "active": "none",
      "pins": [
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "4B.5",
          "confidence": "read"
        },
        {
          "at": "R-4B-1.1",
          "confidence": "read"
        },
        {
          "at": "C-4B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-4B-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-4B-1.2",
          "confidence": "read"
        },
        {
          "at": "R-4B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_6",
      "active": "none",
      "pins": [
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "R-4B-2.2",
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
      "name": "800BPI",
      "active": "high",
      "pins": [
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "1B.1",
          "confidence": "read"
        },
        {
          "at": "10D.2",
          "confidence": "read"
        },
        {
          "at": "7D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_12",
      "active": "none",
      "pins": [
        {
          "at": "4B.12",
          "confidence": "read"
        },
        {
          "at": "4B.13",
          "confidence": "read"
        },
        {
          "at": "R-4B-3.1",
          "confidence": "read"
        },
        {
          "at": "C-4B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-4B-3_2",
      "active": "none",
      "pins": [
        {
          "at": "R-4B-3.2",
          "confidence": "read"
        },
        {
          "at": "R-4B-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_11",
      "active": "none",
      "pins": [
        {
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "R-4B-4.2",
          "confidence": "read"
        },
        {
          "at": "4B.9",
          "confidence": "read"
        },
        {
          "at": "4B.10",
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
          "at": "1B.10",
          "confidence": "read"
        },
        {
          "at": "5D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SD8",
      "active": "high",
      "pins": [
        {
          "at": "10C.3",
          "confidence": "read"
        },
        {
          "at": "P.31",
          "confidence": "read"
        },
        {
          "at": "1B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2BPI",
      "active": "high",
      "pins": [
        {
          "at": "7D.13",
          "confidence": "read"
        },
        {
          "at": "1B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SD2",
      "active": "high",
      "pins": [
        {
          "at": "7A.10",
          "confidence": "read"
        },
        {
          "at": "1B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SD5",
      "active": "high",
      "pins": [
        {
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "1B.9",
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
          "at": "7C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WC",
      "active": "high",
      "pins": [
        {
          "at": "7C.13",
          "confidence": "read"
        },
        {
          "at": "P.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_14",
      "active": "none",
      "pins": [
        {
          "at": "7C.14",
          "confidence": "read"
        },
        {
          "at": "C-7C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_15",
      "active": "none",
      "pins": [
        {
          "at": "7C.15",
          "confidence": "read"
        },
        {
          "at": "C-7C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-7C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SD8",
      "active": "low",
      "printed": "SD8~",
      "pins": [
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "R-10C-1.1",
          "confidence": "read"
        },
        {
          "at": "10C.1",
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
          "at": "7A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7A_12",
      "active": "none",
      "pins": [
        {
          "at": "7A.12",
          "confidence": "read"
        },
        {
          "at": "10C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SD5",
      "active": "low",
      "printed": "SD5~",
      "pins": [
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "R-4A-1.1",
          "confidence": "read"
        },
        {
          "at": "4A.11",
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
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "R-7A-1.1",
          "confidence": "read"
        },
        {
          "at": "7A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MOVE",
      "active": "high",
      "pins": [
        {
          "at": "16B.6",
          "confidence": "read"
        },
        {
          "at": "16C.10",
          "confidence": "read"
        },
        {
          "at": "10D.1",
          "confidence": "read"
        },
        {
          "at": "5D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLK",
      "active": "high",
      "pins": [
        {
          "at": "10D.11",
          "confidence": "read"
        },
        {
          "at": "13C.9",
          "confidence": "read"
        },
        {
          "at": "13D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DCLK",
      "active": "high",
      "pins": [
        {
          "at": "5D.12",
          "confidence": "read"
        },
        {
          "at": "4C.9",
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
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "10B.5",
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
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "16B.5",
          "confidence": "read"
        },
        {
          "at": "10B.6",
          "confidence": "read"
        },
        {
          "at": "10A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_4",
      "active": "none",
      "pins": [
        {
          "at": "10B.4",
          "confidence": "read"
        },
        {
          "at": "10B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENCR",
      "active": "high",
      "pins": [
        {
          "at": "7B.5",
          "confidence": "read"
        },
        {
          "at": "10B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10B_1",
      "active": "none",
      "pins": [
        {
          "at": "10B.1",
          "confidence": "read"
        },
        {
          "at": "4C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CR",
      "active": "low",
      "printed": "CR~",
      "pins": [
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "16B.4",
          "confidence": "read"
        },
        {
          "at": "7A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CR",
      "active": "high",
      "pins": [
        {
          "at": "7A.2",
          "confidence": "read"
        },
        {
          "at": "7B.1",
          "confidence": "read"
        },
        {
          "at": "4C.1",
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
          "at": "7B.11",
          "confidence": "read"
        },
        {
          "at": "4A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CF",
      "active": "high",
      "pins": [
        {
          "at": "10A.8",
          "confidence": "read"
        },
        {
          "at": "13D.1",
          "confidence": "read"
        },
        {
          "at": "7B.13",
          "confidence": "read"
        },
        {
          "at": "10C.13",
          "confidence": "read"
        },
        {
          "at": "13B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENABLE WRITE",
      "active": "high",
      "pins": [
        {
          "at": "7B.9",
          "confidence": "read"
        },
        {
          "at": "P.54",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLCR",
      "active": "low",
      "printed": "CLCR~",
      "pins": [
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CCR",
      "active": "low",
      "printed": "CCR~",
      "pins": [
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "7A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7A_4",
      "active": "none",
      "pins": [
        {
          "at": "7A.4",
          "confidence": "read"
        },
        {
          "at": "7B.3",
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
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "10B.8",
          "confidence": "read"
        },
        {
          "at": "10C.9",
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
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "10A.5",
          "confidence": "read"
        },
        {
          "at": "10C.10",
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
          "at": "10C.12",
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
          "at": "13C.13",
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
          "at": "13D.7",
          "confidence": "read"
        },
        {
          "at": "13D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DL",
      "active": "low",
      "printed": "DL~",
      "pins": [
        {
          "at": "16C.12",
          "confidence": "read"
        },
        {
          "at": "13D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CARRY",
      "active": "high",
      "pins": [
        {
          "at": "13D.15",
          "confidence": "read"
        },
        {
          "at": "13B.11",
          "confidence": "read"
        },
        {
          "at": "10C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EGAP",
      "active": "low",
      "printed": "EGAP~",
      "pins": [
        {
          "at": "13B.8",
          "confidence": "read"
        },
        {
          "at": "10B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ENEF",
      "active": "high",
      "pins": [
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "P.52",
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
          "at": "10C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SKIPG",
      "active": "low",
      "printed": "SKIPG~",
      "pins": [
        {
          "at": "10C.6",
          "confidence": "read"
        },
        {
          "at": "P.50",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB7",
      "active": "high",
      "pins": [
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "13A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB8",
      "active": "high",
      "pins": [
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "13A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB9",
      "active": "high",
      "pins": [
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "13A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB10",
      "active": "high",
      "pins": [
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "13A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ODD",
      "active": "high",
      "pins": [
        {
          "at": "13A.2",
          "confidence": "read"
        },
        {
          "at": "P.46",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EVEN",
      "active": "high",
      "pins": [
        {
          "at": "13A.5",
          "confidence": "read"
        },
        {
          "at": "P.35",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_7",
      "active": "none",
      "pins": [
        {
          "at": "13A.7",
          "confidence": "read"
        },
        {
          "at": "16A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_10",
      "active": "none",
      "pins": [
        {
          "at": "13A.10",
          "confidence": "read"
        },
        {
          "at": "16A.14",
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
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "10A_12",
      "active": "none",
      "pins": [
        {
          "at": "10A.12",
          "confidence": "read"
        },
        {
          "at": "13A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HP UNIT 0",
      "active": "low",
      "printed": "HP UNIT 0~",
      "pins": [
        {
          "at": "16A.1",
          "confidence": "read"
        },
        {
          "at": "P.82",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HP UNIT 1",
      "active": "low",
      "printed": "HP UNIT 1~",
      "pins": [
        {
          "at": "16A.2",
          "confidence": "read"
        },
        {
          "at": "P.84",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HP UNIT 2",
      "active": "low",
      "printed": "HP UNIT 2~",
      "pins": [
        {
          "at": "16A.3",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HP UNIT 3",
      "active": "low",
      "printed": "HP UNIT 3~",
      "pins": [
        {
          "at": "16A.4",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RCT",
      "active": "high",
      "pins": [
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "7C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RCTD",
      "active": "low",
      "printed": "RCTD~",
      "pins": [
        {
          "at": "7C.12",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RCTD",
      "active": "high",
      "pins": [
        {
          "at": "7C.5",
          "confidence": "read"
        },
        {
          "at": "1A.1",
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
          "at": "C-7C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_7",
      "active": "none",
      "pins": [
        {
          "at": "7C.7",
          "confidence": "read"
        },
        {
          "at": "C-7C-2.2",
          "confidence": "read"
        },
        {
          "at": "R-7C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1A_9",
      "active": "none",
      "pins": [
        {
          "at": "1A.9",
          "confidence": "read"
        },
        {
          "at": "R-1A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CTME",
      "active": "high",
      "pins": [
        {
          "at": "1A.14",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EOB",
      "active": "high",
      "pins": [
        {
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "4A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_4",
      "active": "none",
      "pins": [
        {
          "at": "4A.4",
          "confidence": "read"
        },
        {
          "at": "1A.16",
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
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "10A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE CORE",
      "active": "high",
      "pins": [
        {
          "at": "10A.10",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CFLP",
      "active": "high",
      "pins": [
        {
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "16C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_14",
      "active": "none",
      "pins": [
        {
          "at": "16C.14",
          "confidence": "read"
        },
        {
          "at": "C-16C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_15",
      "active": "none",
      "pins": [
        {
          "at": "16C.15",
          "confidence": "read"
        },
        {
          "at": "C-16C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-16C-1.1",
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
          "at": "10B.12",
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
          "at": "C-16C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_7",
      "active": "none",
      "pins": [
        {
          "at": "16C.7",
          "confidence": "read"
        },
        {
          "at": "C-16C-2.2",
          "confidence": "read"
        },
        {
          "at": "R-16C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_5",
      "active": "none",
      "pins": [
        {
          "at": "16C.5",
          "confidence": "read"
        },
        {
          "at": "10B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DELAY",
      "active": "low",
      "printed": "DELAY~",
      "pins": [
        {
          "at": "10B.13",
          "confidence": "read"
        },
        {
          "at": "P.48",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STP",
      "active": "high",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "R-10C-2.2",
          "confidence": "read"
        },
        {
          "at": "7C.3",
          "confidence": "read"
        },
        {
          "at": "7C.10",
          "confidence": "read"
        },
        {
          "at": "7C.11",
          "confidence": "read"
        },
        {
          "at": "16C.3",
          "confidence": "read"
        },
        {
          "at": "16C.11",
          "confidence": "read"
        },
        {
          "at": "7B.2",
          "confidence": "read"
        },
        {
          "at": "7B.12",
          "confidence": "read"
        },
        {
          "at": "7B.10",
          "confidence": "read"
        },
        {
          "at": "13B.12",
          "confidence": "read"
        },
        {
          "at": "13B.10",
          "confidence": "read"
        },
        {
          "at": "10D.3",
          "confidence": "read"
        },
        {
          "at": "10D.4",
          "confidence": "read"
        },
        {
          "at": "10D.5",
          "confidence": "read"
        },
        {
          "at": "10D.6",
          "confidence": "read"
        },
        {
          "at": "10D.9",
          "confidence": "read"
        },
        {
          "at": "10D.7",
          "confidence": "read"
        },
        {
          "at": "10D.10",
          "confidence": "read"
        },
        {
          "at": "7D.1",
          "confidence": "read"
        },
        {
          "at": "7D.3",
          "confidence": "read"
        },
        {
          "at": "7D.4",
          "confidence": "read"
        },
        {
          "at": "7D.5",
          "confidence": "read"
        },
        {
          "at": "7D.6",
          "confidence": "read"
        },
        {
          "at": "7D.9",
          "confidence": "read"
        },
        {
          "at": "7D.7",
          "confidence": "read"
        },
        {
          "at": "7D.10",
          "confidence": "read"
        },
        {
          "at": "5D.9",
          "confidence": "read"
        },
        {
          "at": "5D.7",
          "confidence": "read"
        },
        {
          "at": "5D.10",
          "confidence": "read"
        },
        {
          "at": "4C.4",
          "confidence": "read"
        },
        {
          "at": "4C.12",
          "confidence": "read"
        },
        {
          "at": "13C.1",
          "confidence": "read"
        },
        {
          "at": "13C.12",
          "confidence": "read"
        },
        {
          "at": "13D.4",
          "confidence": "read"
        },
        {
          "at": "13D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-10C-2.1",
          "confidence": "read"
        },
        {
          "at": "R-7C-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-7C-2.2",
          "confidence": "inferred"
        },
        {
          "at": "R-16C-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-16C-2.2",
          "confidence": "inferred"
        },
        {
          "at": "R-10C-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-4A-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-7A-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-1A-1.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "C-4B-1.2",
          "confidence": "read"
        },
        {
          "at": "C-4B-2.2",
          "confidence": "read"
        },
        {
          "at": "7C.1",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "16A.13",
          "confidence": "read"
        },
        {
          "at": "16A.12",
          "confidence": "read"
        },
        {
          "at": "1B.2",
          "confidence": "read"
        },
        {
          "at": "1B.3",
          "confidence": "read"
        },
        {
          "at": "1A.8",
          "confidence": "read"
        },
        {
          "at": "13D.3",
          "confidence": "read"
        },
        {
          "at": "13D.5",
          "confidence": "read"
        },
        {
          "at": "4C.14",
          "confidence": "read"
        },
        {
          "at": "4C.15",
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
          "at": "4C.11",
          "confidence": "read"
        },
        {
          "at": "4C.10",
          "confidence": "read"
        },
        {
          "at": "13C.4",
          "confidence": "read"
        },
        {
          "at": "13C.14",
          "confidence": "read"
        },
        {
          "at": "13C.15",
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
          "at": "13C.10",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1063",
    "partNumber": "322144",
    "title": "HP Timing A",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "HP timing A.",
    "printVersion": "V",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "IV",
        "eco": "A"
      },
      {
        "print": "V",
        "eco": "_"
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322144.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322144.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322144.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322144.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322144.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322144.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322144.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322144.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322144.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322144.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322144.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322144.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1063-hp-timing-a-files/sources/2A63-p76.png",
      "title": "2A63 HP TIMING A (book page 76)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 76,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "HP TIMING A",
      "source": 1,
      "sheetNumber": "2A63"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 446,
      "y": 1517,
      "width": 125,
      "height": 301,
      "kind": "chip",
      "ref": "1A",
      "by": "tool",
      "score": 0.694
    },
    {
      "source": 1,
      "x": 1516,
      "y": 943,
      "width": 94,
      "height": 364,
      "kind": "chip",
      "ref": "7D",
      "by": "tool",
      "score": 0.798
    },
    {
      "source": 1,
      "x": 952,
      "y": 766,
      "width": 93,
      "height": 364,
      "kind": "chip",
      "ref": "5D",
      "by": "tool",
      "score": 0.393
    },
    {
      "source": 1,
      "x": 1512,
      "y": 342,
      "width": 94,
      "height": 366,
      "kind": "chip",
      "ref": "10D",
      "by": "tool",
      "score": 0.828
    },
    {
      "source": 1,
      "x": 2017,
      "y": 339,
      "width": 94,
      "height": 367,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0.41
    },
    {
      "source": 1,
      "x": 3058,
      "y": 536,
      "width": 95,
      "height": 338,
      "kind": "chip",
      "ref": "16A",
      "by": "tool",
      "score": 0.835
    },
    {
      "source": 1,
      "x": 2022,
      "y": 940,
      "width": 93,
      "height": 364,
      "kind": "chip",
      "ref": "13C",
      "by": "tool",
      "score": 0.612
    },
    {
      "source": 1,
      "x": 2848,
      "y": 419,
      "width": 95,
      "height": 368,
      "kind": "chip",
      "ref": "13A",
      "by": "tool",
      "score": 0.81
    },
    {
      "source": 1,
      "x": 2408,
      "y": 937,
      "width": 94,
      "height": 365,
      "kind": "chip",
      "ref": "13D",
      "by": "tool",
      "score": 0.733
    },
    {
      "source": 1,
      "x": 2256,
      "y": 577,
      "width": 93,
      "height": 187,
      "kind": "chip",
      "ref": "7B",
      "by": "tool",
      "score": 0.368
    },
    {
      "source": 1,
      "x": 2145,
      "y": 1503,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "ref": "7B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1521,
      "y": 1595,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0.34
    },
    {
      "source": 1,
      "x": 1523,
      "y": 1952,
      "width": 95,
      "height": 184,
      "kind": "chip",
      "ref": "16C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2206,
      "y": 1948,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "10C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.443
    },
    {
      "source": 1,
      "x": 1809,
      "y": 805,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "10C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.39
    },
    {
      "source": 1,
      "x": 560,
      "y": 919,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "10C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.514
    },
    {
      "source": 1,
      "x": 1990,
      "y": 821,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "10C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.639
    },
    {
      "source": 1,
      "x": 559,
      "y": 649,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "4B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.304
    },
    {
      "source": 1,
      "x": 285,
      "y": 292,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "4B",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 555,
      "y": 304,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "4B",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 287,
      "y": 636,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "4B",
      "gate": 4,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1762,
      "y": 2053,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "10B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 1984,
      "y": 223,
      "width": 36,
      "height": 63,
      "kind": "gate",
      "ref": "10B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.603
    },
    {
      "source": 1,
      "x": 2205,
      "y": 1814,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "10B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.619
    },
    {
      "source": 1,
      "x": 1804,
      "y": 205,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "10B",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.611
    },
    {
      "source": 1,
      "x": 1345,
      "y": 2042,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "16B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.465
    },
    {
      "source": 1,
      "x": 2791,
      "y": 781,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "ref": "10A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.618
    },
    {
      "source": 1,
      "x": 2377,
      "y": 848,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "10A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.51
    },
    {
      "source": 1,
      "x": 2118,
      "y": 1989,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "ref": "10A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.597
    },
    {
      "source": 1,
      "x": 453,
      "y": 2108,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "10A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.619
    },
    {
      "source": 1,
      "x": 450,
      "y": 1932,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "4A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.614
    },
    {
      "source": 1,
      "x": 441,
      "y": 1130,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "4A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.66
    },
    {
      "source": 1,
      "x": 2168,
      "y": 791,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "4A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.545
    },
    {
      "source": 1,
      "x": 2025,
      "y": 1565,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "ref": "7A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.59
    },
    {
      "source": 1,
      "x": 443,
      "y": 1249,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "7A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.606
    },
    {
      "source": 1,
      "x": 2024,
      "y": 1447,
      "width": 37,
      "height": 64,
      "kind": "gate",
      "ref": "7A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.619
    },
    {
      "source": 1,
      "x": 440,
      "y": 1010,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "7A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.527
    },
    {
      "source": 1,
      "x": 945,
      "y": 450,
      "width": 95,
      "height": 187,
      "kind": "chip",
      "ref": "7C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 953,
      "y": 1305,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "ref": "7C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2648,
      "y": 1175,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "ref": "13B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 767,
      "y": 451,
      "width": 64,
      "height": 247,
      "kind": "gate",
      "ref": "1B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.425
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 76,
        "sheetNumber": "2A63",
        "revision": "1063/V",
        "title": "HP TIMING A",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "ND-12.008.01 NORD-10 HP 7970 Mag Tape Interface (PDF kept outside the repository)",
        "pdfPage": 27,
        "sheetNumber": "2A63",
        "revision": "HP TIMING A 1063/V",
        "confidence": "proven",
        "note": "a copy of the drawing in another document"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322144-1.jpg",
        "catalogueFile": "322144/322144-Component Side - PCB Version IV.jpg",
        "side": "component",
        "version": "IV",
        "caption": "Component side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322144-2.jpg",
        "catalogueFile": "322144/322144-Solder Side - PCB Version IV.jpg",
        "side": "solder",
        "version": "IV",
        "caption": "Solder side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322144-3.jpg",
        "catalogueFile": "322144/322144-Component Side - PCB Version V.jpg",
        "side": "component",
        "version": "V",
        "caption": "Component side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322144-4.jpg",
        "catalogueFile": "322144/322144-Solder Side - PCB Version V.jpg",
        "side": "solder",
        "version": "V",
        "caption": "Solder side, PCB version V"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322144.html",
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
      "x": 446,
      "y": 1517,
      "width": 125,
      "height": 301,
      "kind": "chip",
      "code": "1A",
      "type": "7496",
      "readBy": "a person, 2026-12-24",
      "score": 0.694,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7496 written in the box",
      "found": {
        "x": 445,
        "y": 1464,
        "width": 137,
        "height": 427
      }
    },
    {
      "source": 1,
      "x": 1516,
      "y": 943,
      "width": 94,
      "height": 364,
      "kind": "chip",
      "code": "7D",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.798,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74161 written in the box",
      "found": {
        "x": 1516,
        "y": 855,
        "width": 92,
        "height": 509
      }
    },
    {
      "source": 1,
      "x": 952,
      "y": 766,
      "width": 93,
      "height": 364,
      "kind": "chip",
      "code": "5D",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.393,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74161 written in the box",
      "found": {
        "x": 951,
        "y": 669,
        "width": 86,
        "height": 521
      }
    },
    {
      "source": 1,
      "x": 1512,
      "y": 342,
      "width": 94,
      "height": 366,
      "kind": "chip",
      "code": "10D",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.828,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74161 written in the box",
      "found": {
        "x": 1517,
        "y": 291,
        "width": 83,
        "height": 438
      }
    },
    {
      "source": 1,
      "x": 2017,
      "y": 339,
      "width": 94,
      "height": 367,
      "kind": "chip",
      "code": "4C",
      "type": "7497",
      "score": 0.41,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7497 written in the box",
      "found": {
        "x": 2023,
        "y": 340,
        "width": 87,
        "height": 403
      }
    },
    {
      "source": 1,
      "x": 3058,
      "y": 536,
      "width": 95,
      "height": 338,
      "kind": "chip",
      "code": "16A",
      "type": "7442",
      "score": 0.835,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7442 written in the box",
      "found": {
        "x": 3064,
        "y": 489,
        "width": 82,
        "height": 426
      }
    },
    {
      "source": 1,
      "x": 2022,
      "y": 940,
      "width": 93,
      "height": 364,
      "kind": "chip",
      "code": "13C",
      "type": "7497",
      "score": 0.612,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7497 written in the box",
      "found": {
        "x": 2025,
        "y": 950,
        "width": 89,
        "height": 369
      }
    },
    {
      "source": 1,
      "x": 2848,
      "y": 419,
      "width": 95,
      "height": 368,
      "kind": "chip",
      "code": "13A",
      "type": "74174",
      "score": 0.81,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74174 written in the box",
      "found": {
        "x": 2856,
        "y": 400,
        "width": 83,
        "height": 387
      }
    },
    {
      "source": 1,
      "x": 2408,
      "y": 937,
      "width": 94,
      "height": 365,
      "kind": "chip",
      "code": "13D",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.733,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74161 written in the box",
      "found": {
        "x": 2417,
        "y": 928,
        "width": 83,
        "height": 356
      }
    },
    {
      "source": 1,
      "x": 2256,
      "y": 577,
      "width": 93,
      "height": 187,
      "kind": "chip",
      "code": "7B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.368,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a flip-flop with the pins of a 7474, no type in the box; type from the parts list (2 pk 7474)",
      "found": {
        "x": 2259,
        "y": 537,
        "width": 87,
        "height": 275
      }
    },
    {
      "source": 1,
      "x": 1521,
      "y": 1595,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "16C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.34,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a one-shot with its resistor and capacitor and the pins of a 74123, no type in the box; type from the parts list (2 pk 74123)",
      "found": {
        "x": 1523,
        "y": 1571,
        "width": 94,
        "height": 253
      }
    },
    {
      "source": 1,
      "x": 767,
      "y": 451,
      "width": 64,
      "height": 247,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "1B",
      "readBy": "a person, 2026-12-24",
      "score": 0.425,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with four two-input AND parts; type from the parts list (1 pk 7454); the catalogue has no 7454 file, type left empty",
      "found": {
        "x": 767,
        "y": 517,
        "width": 45,
        "height": 122
      }
    },
    {
      "source": 1,
      "x": 2206,
      "y": 1948,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.443,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (2 pk 7400)",
      "found": {
        "x": 2196,
        "y": 1918,
        "width": 45,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 559,
      "y": 649,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "4B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate, two of them wired as oscillators; type from the parts list (1 pk 74132)",
      "found": {
        "x": 531,
        "y": 637,
        "width": 46,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1809,
      "y": 805,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.39,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (2 pk 7400)",
      "found": {
        "x": 1806,
        "y": 816,
        "width": 47,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1800,
      "y": 780,
      "width": 43,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "1C",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "second box on gate 10C with its pin number; the gate has its own box"
    },
    {
      "source": 1,
      "x": 1762,
      "y": 2053,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "10B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1750,
        "y": 2049,
        "width": 43,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 560,
      "y": 919,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.514,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (2 pk 7400)",
      "found": {
        "x": 560,
        "y": 929,
        "width": 43,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1990,
      "y": 821,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "10C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.639,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (2 pk 7400)",
      "found": {
        "x": 1990,
        "y": 828,
        "width": 38,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1345,
      "y": 2042,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "16B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.465,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (2 pk 7400)",
      "found": {
        "x": 1345,
        "y": 2043,
        "width": 35,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2791,
      "y": 781,
      "width": 34,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "10A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.618,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404)",
      "found": {
        "x": 2792,
        "y": 785,
        "width": 37,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 450,
      "y": 1932,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.614,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404)",
      "found": {
        "x": 451,
        "y": 1935,
        "width": 37,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2377,
      "y": 848,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "10A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.51,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404)",
      "found": {
        "x": 2379,
        "y": 854,
        "width": 38,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2025,
      "y": 1565,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.59,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404)",
      "found": {
        "x": 2027,
        "y": 1568,
        "width": 38,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1984,
      "y": 223,
      "width": 36,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "10B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.603,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1987,
        "y": 220,
        "width": 30,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2205,
      "y": 1814,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "10B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.619,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 2208,
        "y": 1812,
        "width": 29,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 443,
      "y": 1249,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.606,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404)",
      "found": {
        "x": 445,
        "y": 1253,
        "width": 35,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1804,
      "y": 205,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "10B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.611,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1806,
        "y": 207,
        "width": 31,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 441,
      "y": 1130,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.66,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404)",
      "found": {
        "x": 443,
        "y": 1135,
        "width": 37,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2024,
      "y": 1447,
      "width": 37,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.619,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404)",
      "found": {
        "x": 2027,
        "y": 1452,
        "width": 36,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 440,
      "y": 1010,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "7A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.527,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404)",
      "found": {
        "x": 443,
        "y": 1017,
        "width": 37,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 2118,
      "y": 1989,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "10A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.597,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404)",
      "found": {
        "x": 2121,
        "y": 1996,
        "width": 34,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2168,
      "y": 791,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.545,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404)",
      "found": {
        "x": 2171,
        "y": 794,
        "width": 32,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 453,
      "y": 2108,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "10A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.619,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404)",
      "found": {
        "x": 455,
        "y": 2114,
        "width": 36,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 945,
      "y": 450,
      "width": 95,
      "height": 187,
      "kind": "chip",
      "code": "7C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a one-shot with its resistor and capacitor and the pins of a 74123, no type in the box; type from the parts list (2 pk 74123)"
    },
    {
      "source": 1,
      "x": 953,
      "y": 1305,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "code": "7C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a one-shot with its resistor and capacitor and the pins of a 74123, no type in the box; type from the parts list (2 pk 74123)"
    },
    {
      "source": 1,
      "x": 1523,
      "y": 1952,
      "width": 95,
      "height": 184,
      "kind": "chip",
      "code": "16C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a one-shot with its resistor and capacitor and the pins of a 74123, no type in the box; type from the parts list (2 pk 74123)"
    },
    {
      "source": 1,
      "x": 2145,
      "y": 1503,
      "width": 93,
      "height": 185,
      "kind": "chip",
      "code": "7B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a flip-flop with the pins of a 7474, no type in the box; type from the parts list (2 pk 7474)"
    },
    {
      "source": 1,
      "x": 2648,
      "y": 1175,
      "width": 93,
      "height": 184,
      "kind": "chip",
      "code": "13B",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a flip-flop with the pins of a 7474, no type in the box; type from the parts list (2 pk 7474)"
    },
    {
      "source": 1,
      "x": 285,
      "y": 292,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "code": "4B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; NAND gate, two of them wired as oscillators; type from the parts list (1 pk 74132)"
    },
    {
      "source": 1,
      "x": 555,
      "y": 304,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "code": "4B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; NAND gate, two of them wired as oscillators; type from the parts list (1 pk 74132)"
    },
    {
      "source": 1,
      "x": 287,
      "y": 636,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "code": "4B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; NAND gate, two of them wired as oscillators; type from the parts list (1 pk 74132)"
    }
  ]
}
