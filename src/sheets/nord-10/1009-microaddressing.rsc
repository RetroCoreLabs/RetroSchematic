{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 10,
    "modified": "2026-12-26T01:33:50Z"
  },
  "sheet": {
    "id": "2A09",
    "title": "MICROADDRESSING",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 12
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list printed on the page: 1 pk 7400, 1 pk 74S00, 1 pk 7404, 1 pk 74S10, 1 pk 74S11, 2 pk 7425, 6 pk 74S64, 5 pk 74S153, 3 pk 74161, 4 pk 74175, 3 pk DM8831; 28 pk; 71 Term. The reading has the same counts: 7400 16A; 74S00 18D; 7404 8A; 74S10 16D; 74S11 18C; 7425 16B 12C; 74S64 12B 14C 16C 14A 18A 18B; 74S153 2A 4A 2B 4B 4C; 74161 6A 6B 6C; 74175 12A 10B 10C 14B; DM8831 10A 8B 8C.\nsheet 1: Types NOT printed at the symbol, taken from the parts list by the kind of symbol and each checked against the catalogue pinout with the drawn pin numbers: plain two-input boxes 16A = 7400 (pins 13,12>11 10,9>8 4,5>6); two-input boxes with an S under the position 18D = 74S00 (2,1>3 5,4>6 9,10>8 13,12>11); boxes with a triangle half 8A = 7404 (1>2 3>4 5>6 9>8 11>10 13>12); three-input boxes with an S, 16D = 74S10 (5,4,3>6 2,13,1>12); three-input boxes with an S and a triangle half 18C = 74S11 (1,2,13>12 5,3,4>6 9,10,11>8); four-input boxes with a cross and a fifth pin below 16B and 12C = 7425 (two gates each); the boxes cut into four parts on the left with a crossed box on the right and an S = 74S64 (parts hold pins 1,13,11,12 / 2,3 / 4,5,6 / 9,10; output 8). Each of these types is the only one of its kind in the list.\nsheet 1: 16B and 12C are the 7425 NOR with strobe: four inputs on the left, the strobe drawn below the box (pins 3 and 11), written kind other with the strobe as the last input.\nsheet 1: Connector: the circles run from 4 to 95 and the names at 10-55 are the card's own (MIR, MPC, IB, MPCKL ...), not I/O bus names; no supply pin is drawn at a circle. So the plug is NORD10-CARD-EDGE with no connector line.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nsheet 1: The reading has 71 circled pins (P), the same number as the 71 Term. of the parts list.\nsheet 1: The net 1 is the signal the page prints as the digit 1 with level digit 1: a 1K resistor from a bar with the text +5V to a signal diamond with that name (top of the page), and the same name at every input tied high.\nsheet 1: R-4A-1: the 1K resistor has no name and stands at no chip; it is named after 4A, the nearest chip box on the page. Pin 1 = the +5V end, pin 2 = the diamond end.\nsheet 1: 10C pin 12 is printed IB10 with NO level digit. It is written as the net IB10 and is NOT joined to IB10~ (8C pin 13, circle 13); OPEN: whether it is the same line.\nsheet 1: Two names on one wire. 12A pins 3, 6, 11, 14 and 10B pins 3, 6: a diamond CAR0 ... CAR5 (level 1) at the pin, and the wire runs on past the name to circles 61, 63, 65, 67, 77, 79, where it is printed IR0 ... IR5 (level 1). The nets are named CAR0-CAR5 (the name at the driver, and the one the selectors use).\nsheet 1: 10B pin 11 has two diamonds, IR6 and CAR6 (level 1), and the IR6 wire runs on to circle 81 (IR6); pin 14 has two diamonds, IR7 and CAR7. The nets are IR6 and IR7; CAR6 at 4B pin 4 and CAR7 at 4B pin 12 are these nets.\nsheet 1: 10C pin 2 has two diamonds, CAR8 and IR8 (level 0); pin 7 has CAR9 and IR9 (level 0). The nets are IR8~ and IR9~; CAR8 level 0 at 14A pin 11 and CAR9 level 0 at 18A pin 11 are these nets.\nsheet 1: 10C pin 11: diamond CAR10 (level 1), the wire runs on to circle 82 printed IR10 (level 1). The net is CAR10. 10C pin 14 has two diamonds IR11 and CAR11 (level 1); the net is IR11, and CAR11 at 4C pin 12 is this net.\nsheet 1: 10C pin 3 runs straight to circle 83 (IR8, level 1) with a branch to a diamond with no name; 10C pin 6 runs straight to circle 85 (IR9, level 1).\nsheet 1: The top of circles 69, 71 and 73 touches the wire to circles 61, 63 and 65 above them (a thick spot where they meet). Read as circles drawn too close, not as joints: the wires of pins 2, 7, 10 (IR0~, IR1~, IR2~) and of pins 3, 6, 11 are kept apart.\nsheet 1: 12A pin 15, 10B pins 2 and 7 are not on the drawing. 10C pin 14 and several other pin numbers are blotted; each was read with the other pins of the same chip.\nsheet 1: The 18D gate that drives XEP0: its three pin numbers are filled with ink. What is seen: the upper input looks like a 5, the lower input like a 4, the output like a 6 or an 8. They are written 5, 4 and 6 because the other three 18D gates on the page print 2,1>3, 9,10>8 and 13,12>11, which leaves 4,5>6 as the only gate of the chip not used. The three pins are inferred, not read.\nsheet 1: The wire of 18D pin 8 crosses the wire that runs down from 18C pin 12 with no dot: not joined.\nsheet 1: 16A pin 8 (the output of the gate that drives RIR9): the printed digit has broken strokes and looks like a 3 or an 8. It is written 8 because the inputs of this gate are printed 10 and 9, and the 7400 gate with inputs 9 and 10 has output 8 (pin 3 is the output of the gate with inputs 1 and 2). The pin is inferred, not read.\nsheet 1: CJARG~: 16A pin 11 to circle 33 (CJARG, level 0), to a diamond with no name and to 16A pin 10; 16A pin 4 carries the name CJARG level 0.\nsheet 1: DBL at circle 42: the level digit is half under the circle; what shows is a round mark, read as 0. IR10 at 12C pin 9: the level digit is half under circle 42, read as 0 (the other 12C gate prints IR10 level 0 at pin 5).\nsheet 1: 16A pins 1, 2, 3 are not on the drawing.\nsheet 1: INT~ at 14A: circle 48 to pins 12 and 13 (and a diamond with no name); the name INT level 0 again at a dot that joins pins 3 and 4, which are in two different parts of the symbol (pin 3 with pin 2, pin 4 with pins 5 and 6). The same at 18A with OPINT~. Written as drawn.\nsheet 1: 18B pins 3 and 4 (joined): the name is MIR31 with a level digit that is filled with ink; read as 0 (a round mark with a stroke through it, the same place and size as the 0 at pin 11).\nsheet 1: Circle 74 is printed (GND) SM with level digit 1: the text GND in brackets before the name. It is written as the signal SM and NOT joined to GND; what the bracket stands for is for the owner to decide.\nsheet 1: 6A: the wire of the level 1 line comes down to pin 10 and a bracket joins pin 7; it crosses the MCL~ and MPCLD~ wires with no dot: not joined. 6B and 6C: the wire from pin 15 of the counter above comes down to pin 10 with a bracket to pin 7; it crosses the MPCKL wire with no dot: not joined.\nsheet 1: 6C pin 15 is not on the drawing.\nsheet 1: Circles 52 (MPCKL), 46 (MCL~) and 66 (MPCLD~) each also run to a diamond with the same name; at 6B and 6C the three names are printed at the wire ends.\nsheet 1: Only every second counter bit has an 8A inverter in front of the driver: MPC0, MPC2, MPC4, MPC6, MPC8, MPC10 go through 8A (pins 3>4, 11>10, 5>6, 9>8, 1>2, 13>12) to driver pins 4 and 12; MPC1, MPC3, MPC5, MPC7, MPC9, MPC11 go straight to driver pins 6 and 10. Written as drawn.\nsheet 1: MPCRD~: circle 32 to 10A pin 1 (and a diamond with no name); 10A pin 15 runs down to 8B pin 1, 8B pin 15 down to 8C pin 1, with the name MPCRD level 0 at a dot on each; 8C pin 15 ends at the name MPCRD level 0.\nsheet 1: Each driver output wire (to circles 7, 11, 15, 19, 6, 10, 14, 18, 5, 9, 13, 17) has a branch to a diamond with no name."
  },
  "parts": [
    {
      "ref": "6A",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "74175",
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
      "ref": "6B",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "74S64",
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
      "ref": "14C",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16D",
      "type": "74S10",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "7425",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16A",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16B",
      "type": "7425",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18D",
      "type": "74S00",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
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
      "ref": "4B",
      "type": "74S153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "74S153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "74S153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "74S153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4A",
      "type": "74S153",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "74S11",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "R-4A-1",
      "type": "R",
      "value": "1KOHM",
      "confidence": "read",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "16D/6",
      "part": "16D",
      "kind": "nand",
      "inputs": [
        5,
        4,
        3
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16D/12",
      "part": "16D",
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
      "id": "18D/3",
      "part": "18D",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "18D/6",
      "part": "18D",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "18D/8",
      "part": "18D",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "18D/11",
      "part": "18D",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "18C/12",
      "part": "18C",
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
      "id": "18C/8",
      "part": "18C",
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
      "id": "18C/6",
      "part": "18C",
      "kind": "and",
      "inputs": [
        5,
        3,
        4
      ],
      "output": 6,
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
      "id": "16B/6",
      "part": "16B",
      "kind": "other",
      "inputs": [
        1,
        5,
        2,
        4,
        3
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16B/8",
      "part": "16B",
      "kind": "other",
      "inputs": [
        13,
        10,
        12,
        9,
        11
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12C/8",
      "part": "12C",
      "kind": "other",
      "inputs": [
        13,
        12,
        10,
        9,
        11
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12C/6",
      "part": "12C",
      "kind": "other",
      "inputs": [
        1,
        4,
        5,
        2,
        3
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12B/8",
      "part": "12B",
      "kind": "and-or-invert",
      "inputs": [
        1,
        13,
        11,
        12,
        9,
        10,
        5,
        4,
        6,
        2,
        3
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14C/8",
      "part": "14C",
      "kind": "and-or-invert",
      "inputs": [
        1,
        13,
        12,
        11,
        2,
        3,
        4,
        5,
        6,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "16C/8",
      "part": "16C",
      "kind": "and-or-invert",
      "inputs": [
        1,
        13,
        12,
        11,
        2,
        3,
        4,
        5,
        6,
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14A/8",
      "part": "14A",
      "kind": "and-or-invert",
      "inputs": [
        12,
        13,
        1,
        11,
        2,
        3,
        4,
        5,
        6,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "18A/8",
      "part": "18A",
      "kind": "and-or-invert",
      "inputs": [
        12,
        13,
        1,
        11,
        2,
        3,
        4,
        5,
        6,
        9,
        10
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
        13,
        12,
        11,
        2,
        3,
        4,
        5,
        6,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8A/4",
      "part": "8A",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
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
      "id": "8A/6",
      "part": "8A",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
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
      "id": "8A/12",
      "part": "8A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-4A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "R-4A-1.2",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        },
        {
          "at": "10B.1",
          "confidence": "read"
        },
        {
          "at": "10C.1",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        },
        {
          "at": "16B.3",
          "confidence": "read"
        },
        {
          "at": "16B.11",
          "confidence": "read"
        },
        {
          "at": "4B.6",
          "confidence": "read"
        },
        {
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "6A.10",
          "confidence": "read"
        },
        {
          "at": "6A.7",
          "confidence": "read"
        },
        {
          "at": "10A.9",
          "confidence": "read"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        },
        {
          "at": "8C.9",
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
          "at": "12A.9",
          "confidence": "read"
        },
        {
          "at": "10B.9",
          "confidence": "read"
        },
        {
          "at": "10C.9",
          "confidence": "read"
        },
        {
          "at": "14B.9",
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
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "10A.3",
          "confidence": "read"
        },
        {
          "at": "P.7",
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
          "at": "12A.5",
          "confidence": "read"
        },
        {
          "at": "10A.5",
          "confidence": "read"
        },
        {
          "at": "P.11",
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
          "at": "12A.12",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        },
        {
          "at": "P.15",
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
          "at": "12A.13",
          "confidence": "read"
        },
        {
          "at": "10A.11",
          "confidence": "read"
        },
        {
          "at": "P.19",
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
          "at": "10B.4",
          "confidence": "read"
        },
        {
          "at": "8B.3",
          "confidence": "read"
        },
        {
          "at": "P.6",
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
          "at": "10B.5",
          "confidence": "read"
        },
        {
          "at": "8B.5",
          "confidence": "read"
        },
        {
          "at": "P.10",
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
          "at": "10B.12",
          "confidence": "read"
        },
        {
          "at": "8B.13",
          "confidence": "read"
        },
        {
          "at": "P.14",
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
          "at": "10B.13",
          "confidence": "read"
        },
        {
          "at": "8B.11",
          "confidence": "read"
        },
        {
          "at": "P.18",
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
          "at": "10C.4",
          "confidence": "read"
        },
        {
          "at": "8C.3",
          "confidence": "read"
        },
        {
          "at": "P.5",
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
          "at": "10C.5",
          "confidence": "read"
        },
        {
          "at": "8C.5",
          "confidence": "read"
        },
        {
          "at": "P.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IB10",
      "active": "high",
      "pins": [
        {
          "at": "10C.12",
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
          "at": "10C.13",
          "confidence": "read"
        },
        {
          "at": "8C.11",
          "confidence": "read"
        },
        {
          "at": "P.17",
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
          "at": "14B.4",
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
          "at": "14B.5",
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
          "at": "14B.12",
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
          "at": "14B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CAR0",
      "active": "high",
      "pins": [
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "2A.4",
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
          "at": "12A.2",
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
          "at": "12A.6",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "2A.12",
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
          "at": "12A.7",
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
          "at": "12A.11",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "4A.4",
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
          "at": "12A.10",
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
          "at": "12A.14",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        },
        {
          "at": "4A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CAR4",
      "active": "high",
      "pins": [
        {
          "at": "10B.3",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "2B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CAR5",
      "active": "high",
      "pins": [
        {
          "at": "10B.6",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "2B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR6",
      "active": "high",
      "pins": [
        {
          "at": "10B.11",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "18C.5",
          "confidence": "read"
        },
        {
          "at": "4B.4",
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
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "18C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR7",
      "active": "high",
      "pins": [
        {
          "at": "10B.14",
          "confidence": "read"
        },
        {
          "at": "16D.3",
          "confidence": "read"
        },
        {
          "at": "18D.2",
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
          "at": "10B.15",
          "confidence": "read"
        },
        {
          "at": "12B.13",
          "confidence": "read"
        },
        {
          "at": "18C.13",
          "confidence": "read"
        },
        {
          "at": "14C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR8",
      "active": "high",
      "pins": [
        {
          "at": "10C.3",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "16A.5",
          "confidence": "read"
        },
        {
          "at": "12C.12",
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
          "at": "10C.2",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        },
        {
          "at": "12B.3",
          "confidence": "read"
        },
        {
          "at": "16C.11",
          "confidence": "read"
        },
        {
          "at": "14A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR9",
      "active": "high",
      "pins": [
        {
          "at": "10C.6",
          "confidence": "read"
        },
        {
          "at": "P.85",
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
          "at": "10C.7",
          "confidence": "read"
        },
        {
          "at": "14C.2",
          "confidence": "read"
        },
        {
          "at": "14C.9",
          "confidence": "read"
        },
        {
          "at": "16B.9",
          "confidence": "read"
        },
        {
          "at": "16A.9",
          "confidence": "read"
        },
        {
          "at": "18A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CAR10",
      "active": "high",
      "pins": [
        {
          "at": "10C.11",
          "confidence": "read"
        },
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "4C.4",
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
          "at": "10C.10",
          "confidence": "read"
        },
        {
          "at": "16C.2",
          "confidence": "read"
        },
        {
          "at": "16C.9",
          "confidence": "read"
        },
        {
          "at": "12C.9",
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
      "active": "high",
      "pins": [
        {
          "at": "10C.14",
          "confidence": "read"
        },
        {
          "at": "16D.4",
          "confidence": "read"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        },
        {
          "at": "18D.9",
          "confidence": "read"
        },
        {
          "at": "14C.1",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "16B.4",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "read"
        },
        {
          "at": "2B.5",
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
          "at": "10C.15",
          "confidence": "read"
        },
        {
          "at": "12B.11",
          "confidence": "read"
        },
        {
          "at": "18C.2",
          "confidence": "read"
        },
        {
          "at": "18C.3",
          "confidence": "read"
        },
        {
          "at": "18D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR12",
      "active": "high",
      "pins": [
        {
          "at": "14B.3",
          "confidence": "read"
        },
        {
          "at": "12B.4",
          "confidence": "read"
        },
        {
          "at": "18D.10",
          "confidence": "read"
        },
        {
          "at": "14C.13",
          "confidence": "read"
        },
        {
          "at": "16C.13",
          "confidence": "read"
        },
        {
          "at": "18C.9",
          "confidence": "read"
        },
        {
          "at": "4A.6",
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
          "at": "14B.2",
          "confidence": "read"
        },
        {
          "at": "18D.1",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        },
        {
          "at": "14C.5",
          "confidence": "read"
        },
        {
          "at": "14C.6",
          "confidence": "read"
        },
        {
          "at": "16C.5",
          "confidence": "read"
        },
        {
          "at": "16C.6",
          "confidence": "read"
        },
        {
          "at": "16B.2",
          "confidence": "read"
        },
        {
          "at": "18C.4",
          "confidence": "read"
        },
        {
          "at": "18B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR13",
      "active": "high",
      "pins": [
        {
          "at": "14B.6",
          "confidence": "read"
        },
        {
          "at": "16D.5",
          "confidence": "read"
        },
        {
          "at": "14C.3",
          "confidence": "read"
        },
        {
          "at": "16C.3",
          "confidence": "read"
        },
        {
          "at": "18D.12",
          "confidence": "read"
        },
        {
          "at": "18B.6",
          "confidence": "read"
        },
        {
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "4B.5",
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
          "at": "14B.7",
          "confidence": "read"
        },
        {
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "14C.12",
          "confidence": "read"
        },
        {
          "at": "16C.12",
          "confidence": "read"
        },
        {
          "at": "16B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR14",
      "active": "high",
      "pins": [
        {
          "at": "14B.11",
          "confidence": "read"
        },
        {
          "at": "18C.10",
          "confidence": "read"
        },
        {
          "at": "18C.11",
          "confidence": "read"
        },
        {
          "at": "2B.6",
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
          "at": "14B.10",
          "confidence": "read"
        },
        {
          "at": "18B.1",
          "confidence": "read"
        },
        {
          "at": "18B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR15",
      "active": "high",
      "pins": [
        {
          "at": "14B.14",
          "confidence": "read"
        },
        {
          "at": "2B.10",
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
          "at": "14B.15",
          "confidence": "read"
        },
        {
          "at": "16B.1",
          "confidence": "read"
        },
        {
          "at": "18B.2",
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
          "at": "18D.5",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "18D_3",
      "active": "none",
      "pins": [
        {
          "at": "18D.3",
          "confidence": "read"
        },
        {
          "at": "18D.4",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "XEP0",
      "active": "high",
      "pins": [
        {
          "at": "18D.6",
          "confidence": "inferred"
        },
        {
          "at": "2A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "12B.9",
          "confidence": "read"
        },
        {
          "at": "12B.10",
          "confidence": "read"
        },
        {
          "at": "12C.2",
          "confidence": "read"
        },
        {
          "at": "14A.9",
          "confidence": "read"
        },
        {
          "at": "14A.10",
          "confidence": "read"
        },
        {
          "at": "18A.9",
          "confidence": "read"
        },
        {
          "at": "18A.10",
          "confidence": "read"
        },
        {
          "at": "2A.6",
          "confidence": "read"
        },
        {
          "at": "4B.10",
          "confidence": "read"
        },
        {
          "at": "4C.6",
          "confidence": "read"
        },
        {
          "at": "4C.11",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        },
        {
          "at": "10A.7",
          "confidence": "read"
        },
        {
          "at": "10A.14",
          "confidence": "read"
        },
        {
          "at": "8B.2",
          "confidence": "read"
        },
        {
          "at": "8B.7",
          "confidence": "read"
        },
        {
          "at": "8B.14",
          "confidence": "read"
        },
        {
          "at": "8C.2",
          "confidence": "read"
        },
        {
          "at": "8C.7",
          "confidence": "read"
        },
        {
          "at": "8C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XEP1",
      "active": "high",
      "pins": [
        {
          "at": "12B.8",
          "confidence": "read"
        },
        {
          "at": "2A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_12",
      "active": "none",
      "pins": [
        {
          "at": "18C.12",
          "confidence": "read"
        },
        {
          "at": "14C.4",
          "confidence": "read"
        },
        {
          "at": "16C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_8",
      "active": "none",
      "pins": [
        {
          "at": "18D.8",
          "confidence": "read"
        },
        {
          "at": "14C.10",
          "confidence": "read"
        },
        {
          "at": "16C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XEP2",
      "active": "high",
      "pins": [
        {
          "at": "14C.8",
          "confidence": "read"
        },
        {
          "at": "4A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XEP3",
      "active": "high",
      "pins": [
        {
          "at": "16C.8",
          "confidence": "read"
        },
        {
          "at": "4A.11",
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
          "at": "16A.13",
          "confidence": "read"
        },
        {
          "at": "16A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SIR9",
      "active": "high",
      "pins": [
        {
          "at": "16B.8",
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
          "at": "16A.11",
          "confidence": "read"
        },
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "16A.10",
          "confidence": "read"
        },
        {
          "at": "16A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RIR9",
      "active": "high",
      "pins": [
        {
          "at": "16A.8",
          "confidence": "inferred"
        },
        {
          "at": "12C.10",
          "confidence": "read"
        },
        {
          "at": "12C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16A_6",
      "active": "none",
      "pins": [
        {
          "at": "16A.6",
          "confidence": "read"
        },
        {
          "at": "12C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SM",
      "active": "high",
      "pins": [
        {
          "at": "12C.13",
          "confidence": "read"
        },
        {
          "at": "12C.1",
          "confidence": "read"
        },
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "4C.10",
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
          "at": "12C.11",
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
          "at": "12C.8",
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
          "at": "12C.6",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XEP5",
      "active": "high",
      "pins": [
        {
          "at": "18C.8",
          "confidence": "read"
        },
        {
          "at": "2B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XEP10",
      "active": "high",
      "pins": [
        {
          "at": "18C.6",
          "confidence": "read"
        },
        {
          "at": "4C.5",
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
          "at": "14A.12",
          "confidence": "read"
        },
        {
          "at": "14A.13",
          "confidence": "read"
        },
        {
          "at": "14A.3",
          "confidence": "read"
        },
        {
          "at": "14A.4",
          "confidence": "read"
        },
        {
          "at": "16D.2",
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
          "at": "18A.12",
          "confidence": "read"
        },
        {
          "at": "18A.13",
          "confidence": "read"
        },
        {
          "at": "18A.3",
          "confidence": "read"
        },
        {
          "at": "18A.4",
          "confidence": "read"
        },
        {
          "at": "16D.13",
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
          "at": "16D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SPEC",
      "active": "high",
      "pins": [
        {
          "at": "16D.12",
          "confidence": "read"
        },
        {
          "at": "2A.1",
          "confidence": "read"
        },
        {
          "at": "2A.15",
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
          "at": "2B.1",
          "confidence": "read"
        },
        {
          "at": "2B.15",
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
          "at": "4C.1",
          "confidence": "read"
        },
        {
          "at": "4C.15",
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
          "at": "18A.1",
          "confidence": "read"
        },
        {
          "at": "14A.1",
          "confidence": "read"
        },
        {
          "at": "18B.9",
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
          "at": "14A.5",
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
          "at": "18A.2",
          "confidence": "read"
        },
        {
          "at": "14A.2",
          "confidence": "read"
        },
        {
          "at": "18B.11",
          "confidence": "read"
        },
        {
          "at": "18B.3",
          "confidence": "read"
        },
        {
          "at": "18B.4",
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
          "at": "18B.10",
          "confidence": "read"
        },
        {
          "at": "2A.2",
          "confidence": "read"
        },
        {
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "2B.2",
          "confidence": "read"
        },
        {
          "at": "4B.2",
          "confidence": "read"
        },
        {
          "at": "4C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR8",
      "active": "low",
      "printed": "MIR8~",
      "pins": [
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "14A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MAR8",
      "active": "high",
      "pins": [
        {
          "at": "14A.8",
          "confidence": "read"
        },
        {
          "at": "6C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR9",
      "active": "low",
      "printed": "MIR9~",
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
      "name": "MAR9",
      "active": "high",
      "pins": [
        {
          "at": "18A.8",
          "confidence": "read"
        },
        {
          "at": "6C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_11",
      "active": "none",
      "pins": [
        {
          "at": "18D.11",
          "confidence": "read"
        },
        {
          "at": "18B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPAS0",
      "active": "high",
      "pins": [
        {
          "at": "18B.8",
          "confidence": "read"
        },
        {
          "at": "2A.14",
          "confidence": "read"
        },
        {
          "at": "4A.14",
          "confidence": "read"
        },
        {
          "at": "2B.14",
          "confidence": "read"
        },
        {
          "at": "4B.14",
          "confidence": "read"
        },
        {
          "at": "4C.14",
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
          "at": "2A.3",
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
          "at": "2A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_7",
      "active": "none",
      "pins": [
        {
          "at": "2A.7",
          "confidence": "read"
        },
        {
          "at": "6A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2A_9",
      "active": "none",
      "pins": [
        {
          "at": "2A.9",
          "confidence": "read"
        },
        {
          "at": "6A.4",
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
          "at": "4A.3",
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
          "at": "4A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_7",
      "active": "none",
      "pins": [
        {
          "at": "4A.7",
          "confidence": "read"
        },
        {
          "at": "6A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_9",
      "active": "none",
      "pins": [
        {
          "at": "4A.9",
          "confidence": "read"
        },
        {
          "at": "6A.6",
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
          "at": "2B.3",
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
          "at": "2B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2B_7",
      "active": "none",
      "pins": [
        {
          "at": "2B.7",
          "confidence": "read"
        },
        {
          "at": "6B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2B_9",
      "active": "none",
      "pins": [
        {
          "at": "2B.9",
          "confidence": "read"
        },
        {
          "at": "6B.4",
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
          "at": "4B.3",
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
          "at": "4B.13",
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
          "at": "6B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_9",
      "active": "none",
      "pins": [
        {
          "at": "4B.9",
          "confidence": "read"
        },
        {
          "at": "6B.6",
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
          "at": "4C.3",
          "confidence": "read"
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
          "at": "4C.13",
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
          "at": "6C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_9",
      "active": "none",
      "pins": [
        {
          "at": "4C.9",
          "confidence": "read"
        },
        {
          "at": "6C.6",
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
          "at": "6A.2",
          "confidence": "read"
        },
        {
          "at": "6B.2",
          "confidence": "read"
        },
        {
          "at": "6C.2",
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
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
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
          "at": "6A.9",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "6C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6A_15",
      "active": "none",
      "pins": [
        {
          "at": "6A.15",
          "confidence": "read"
        },
        {
          "at": "6B.10",
          "confidence": "read"
        },
        {
          "at": "6B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_15",
      "active": "none",
      "pins": [
        {
          "at": "6B.15",
          "confidence": "read"
        },
        {
          "at": "6C.10",
          "confidence": "read"
        },
        {
          "at": "6C.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC0",
      "active": "high",
      "pins": [
        {
          "at": "6A.14",
          "confidence": "read"
        },
        {
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "8A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC1",
      "active": "high",
      "pins": [
        {
          "at": "6A.13",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "10A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC2",
      "active": "high",
      "pins": [
        {
          "at": "6A.12",
          "confidence": "read"
        },
        {
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "8A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC3",
      "active": "high",
      "pins": [
        {
          "at": "6A.11",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "10A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC4",
      "active": "high",
      "pins": [
        {
          "at": "6B.14",
          "confidence": "read"
        },
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "8A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC5",
      "active": "high",
      "pins": [
        {
          "at": "6B.13",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "8B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC6",
      "active": "high",
      "pins": [
        {
          "at": "6B.12",
          "confidence": "read"
        },
        {
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC7",
      "active": "high",
      "pins": [
        {
          "at": "6B.11",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "8B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC8",
      "active": "high",
      "pins": [
        {
          "at": "6C.14",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC9",
      "active": "high",
      "pins": [
        {
          "at": "6C.13",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "8C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC10",
      "active": "high",
      "pins": [
        {
          "at": "6C.12",
          "confidence": "read"
        },
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPC11",
      "active": "high",
      "pins": [
        {
          "at": "6C.11",
          "confidence": "read"
        },
        {
          "at": "P.57",
          "confidence": "read"
        },
        {
          "at": "8C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_4",
      "active": "none",
      "pins": [
        {
          "at": "8A.4",
          "confidence": "read"
        },
        {
          "at": "10A.4",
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
          "at": "10A.12",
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
          "at": "8B.4",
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
          "at": "8B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_2",
      "active": "none",
      "pins": [
        {
          "at": "8A.2",
          "confidence": "read"
        },
        {
          "at": "8C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_12",
      "active": "none",
      "pins": [
        {
          "at": "8A.12",
          "confidence": "read"
        },
        {
          "at": "8C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MPCRD",
      "active": "low",
      "printed": "MPCRD~",
      "pins": [
        {
          "at": "P.32",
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
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "8B.15",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        },
        {
          "at": "8C.15",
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
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1009",
    "title": "MICROADDRESSING",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "1009-microaddressing-files/sources/2A09-p12.png",
      "title": "2A09 MICROADDRESSING (book page 12)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 12,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "MICROADDRESSING",
      "source": 1,
      "sheetNumber": "2A09"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2575,
      "y": 473,
      "width": 178,
      "height": 240,
      "kind": "chip",
      "ref": "6A",
      "by": "tool",
      "score": 0.492
    },
    {
      "source": 1,
      "x": 403,
      "y": 718,
      "width": 92,
      "height": 362,
      "kind": "chip",
      "ref": "10B",
      "by": "tool",
      "score": 0.941
    },
    {
      "source": 1,
      "x": 405,
      "y": 1195,
      "width": 92,
      "height": 355,
      "kind": "chip",
      "ref": "10C",
      "by": "tool",
      "score": 0.849
    },
    {
      "source": 1,
      "x": 408,
      "y": 1670,
      "width": 90,
      "height": 357,
      "kind": "chip",
      "ref": "14B",
      "by": "tool",
      "score": 0.873
    },
    {
      "source": 1,
      "x": 2578,
      "y": 980,
      "width": 177,
      "height": 235,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.377
    },
    {
      "source": 1,
      "x": 400,
      "y": 240,
      "width": 90,
      "height": 360,
      "kind": "chip",
      "ref": "12A",
      "by": "tool",
      "score": 0.875
    },
    {
      "source": 1,
      "x": 3083,
      "y": 980,
      "width": 90,
      "height": 323,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0.77
    },
    {
      "source": 1,
      "x": 3085,
      "y": 1485,
      "width": 90,
      "height": 320,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0.794
    },
    {
      "source": 1,
      "x": 3080,
      "y": 472,
      "width": 90,
      "height": 328,
      "kind": "chip",
      "ref": "10A",
      "by": "tool",
      "score": 0.58
    },
    {
      "source": 1,
      "x": 1325,
      "y": 567,
      "width": 62,
      "height": 330,
      "kind": "gate",
      "ref": "12B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.794
    },
    {
      "source": 1,
      "x": 1332,
      "y": 1338,
      "width": 60,
      "height": 327,
      "kind": "gate",
      "ref": "16C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.84
    },
    {
      "source": 1,
      "x": 1722,
      "y": 1990,
      "width": 60,
      "height": 328,
      "kind": "gate",
      "ref": "18A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.743
    },
    {
      "source": 1,
      "x": 1325,
      "y": 955,
      "width": 62,
      "height": 327,
      "kind": "gate",
      "ref": "14C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.883
    },
    {
      "source": 1,
      "x": 1332,
      "y": 1725,
      "width": 60,
      "height": 325,
      "kind": "gate",
      "ref": "14A",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.857
    },
    {
      "source": 1,
      "x": 1689,
      "y": 1632,
      "width": 31,
      "height": 92,
      "kind": "gate",
      "ref": "16D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.323
    },
    {
      "source": 1,
      "x": 1327,
      "y": 236,
      "width": 30,
      "height": 92,
      "kind": "gate",
      "ref": "16D",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 886,
      "y": 2172,
      "width": 31,
      "height": 133,
      "kind": "gate",
      "ref": "12C",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.41
    },
    {
      "source": 1,
      "x": 412,
      "y": 2175,
      "width": 31,
      "height": 118,
      "kind": "gate",
      "ref": "12C",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.41
    },
    {
      "source": 1,
      "x": 2995,
      "y": 1607,
      "width": 37,
      "height": 52,
      "kind": "gate",
      "ref": "8A",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.328
    },
    {
      "source": 1,
      "x": 2992,
      "y": 983,
      "width": 37,
      "height": 53,
      "kind": "gate",
      "ref": "8A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.559
    },
    {
      "source": 1,
      "x": 2990,
      "y": 479,
      "width": 39,
      "height": 45,
      "kind": "gate",
      "ref": "8A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.704
    },
    {
      "source": 1,
      "x": 2994,
      "y": 1101,
      "width": 34,
      "height": 51,
      "kind": "gate",
      "ref": "8A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.674
    },
    {
      "source": 1,
      "x": 2992,
      "y": 598,
      "width": 34,
      "height": 48,
      "kind": "gate",
      "ref": "8A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.753
    },
    {
      "source": 1,
      "x": 2996,
      "y": 1488,
      "width": 35,
      "height": 45,
      "kind": "gate",
      "ref": "8A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.765
    },
    {
      "source": 1,
      "x": 824,
      "y": 2305,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "ref": "16A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.336
    },
    {
      "source": 1,
      "x": 735,
      "y": 1995,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "ref": "16A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.538
    },
    {
      "source": 1,
      "x": 854,
      "y": 2066,
      "width": 31,
      "height": 64,
      "kind": "gate",
      "ref": "16A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.778
    },
    {
      "source": 1,
      "x": 794,
      "y": 1789,
      "width": 30,
      "height": 118,
      "kind": "gate",
      "ref": "16B",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.553
    },
    {
      "source": 1,
      "x": 794,
      "y": 1550,
      "width": 30,
      "height": 120,
      "kind": "gate",
      "ref": "16B",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.511
    },
    {
      "source": 1,
      "x": 1327,
      "y": 387,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "ref": "18D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.756
    },
    {
      "source": 1,
      "x": 1473,
      "y": 326,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "ref": "18D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.827
    },
    {
      "source": 1,
      "x": 2137,
      "y": 2031,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "ref": "18D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.499
    },
    {
      "source": 1,
      "x": 1091,
      "y": 1235,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "ref": "18D",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.612
    },
    {
      "source": 1,
      "x": 2580,
      "y": 1483,
      "width": 180,
      "height": 237,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2313,
      "y": 1986,
      "width": 62,
      "height": 331,
      "kind": "gate",
      "ref": "18B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1804,
      "y": 1074,
      "width": 92,
      "height": 293,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.559
    },
    {
      "source": 1,
      "x": 2255,
      "y": 1515,
      "width": 90,
      "height": 295,
      "kind": "chip",
      "ref": "4C",
      "by": "tool",
      "score": 0.643
    },
    {
      "source": 1,
      "x": 2250,
      "y": 893,
      "width": 90,
      "height": 297,
      "kind": "chip",
      "ref": "2B",
      "by": "tool",
      "score": 0.847
    },
    {
      "source": 1,
      "x": 2248,
      "y": 383,
      "width": 90,
      "height": 302,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.783
    },
    {
      "source": 1,
      "x": 1802,
      "y": 563,
      "width": 90,
      "height": 302,
      "kind": "chip",
      "ref": "4A",
      "by": "tool",
      "score": 0.756
    },
    {
      "source": 1,
      "x": 1779,
      "y": 1810,
      "width": 61,
      "height": 90,
      "kind": "gate",
      "ref": "18C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.358
    },
    {
      "source": 1,
      "x": 1807,
      "y": 1484,
      "width": 62,
      "height": 91,
      "kind": "gate",
      "ref": "18C",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.445
    },
    {
      "source": 1,
      "x": 1060,
      "y": 1103,
      "width": 62,
      "height": 90,
      "kind": "gate",
      "ref": "18C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.306
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 12,
        "sheetNumber": "2A09",
        "revision": "1009",
        "title": "MICROADDRESSING",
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
      "x": 2575,
      "y": 473,
      "width": 178,
      "height": 240,
      "kind": "chip",
      "code": "6A",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.492,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2607,
        "y": 433,
        "width": 141,
        "height": 291
      }
    },
    {
      "source": 1,
      "x": 403,
      "y": 718,
      "width": 92,
      "height": 362,
      "kind": "chip",
      "code": "10B",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.941,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 406,
        "y": 656,
        "width": 88,
        "height": 460
      }
    },
    {
      "source": 1,
      "x": 405,
      "y": 1195,
      "width": 92,
      "height": 355,
      "kind": "chip",
      "code": "10C",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.849,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 406,
        "y": 1143,
        "width": 89,
        "height": 430
      }
    },
    {
      "source": 1,
      "x": 408,
      "y": 1670,
      "width": 90,
      "height": 357,
      "kind": "chip",
      "code": "14B",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.873,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 413,
        "y": 1627,
        "width": 83,
        "height": 455
      }
    },
    {
      "source": 1,
      "x": 2578,
      "y": 980,
      "width": 177,
      "height": 235,
      "kind": "chip",
      "code": "6B",
      "type": "74161",
      "score": 0.377,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2606,
        "y": 951,
        "width": 135,
        "height": 277
      }
    },
    {
      "source": 1,
      "x": 1804,
      "y": 1074,
      "width": 92,
      "height": 293,
      "kind": "chip",
      "code": "4B",
      "score": 0.559,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S153 (5 pk in the parts list: 4A, 2A, 2B, 4B, 4C); the chip catalogue has no 74S153 file, so the type is left empty",
      "found": {
        "x": 1804,
        "y": 1030,
        "width": 94,
        "height": 392
      }
    },
    {
      "source": 1,
      "x": 400,
      "y": 240,
      "width": 90,
      "height": 360,
      "kind": "chip",
      "code": "12A",
      "type": "74175",
      "score": 0.875,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 405,
        "y": 196,
        "width": 82,
        "height": 420
      }
    },
    {
      "source": 1,
      "x": 2255,
      "y": 1515,
      "width": 90,
      "height": 295,
      "kind": "chip",
      "code": "4C",
      "readBy": "a person, 2026-12-24",
      "score": 0.643,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S153 (5 pk in the parts list: 4A, 2A, 2B, 4B, 4C); the chip catalogue has no 74S153 file, so the type is left empty",
      "found": {
        "x": 2258,
        "y": 1480,
        "width": 88,
        "height": 372
      }
    },
    {
      "source": 1,
      "x": 3083,
      "y": 980,
      "width": 90,
      "height": 323,
      "kind": "chip",
      "code": "8B",
      "type": "8831",
      "score": 0.77,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 3080,
        "y": 965,
        "width": 94,
        "height": 338
      }
    },
    {
      "source": 1,
      "x": 2250,
      "y": 893,
      "width": 90,
      "height": 297,
      "kind": "chip",
      "code": "2B",
      "score": 0.847,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S153 (5 pk in the parts list: 4A, 2A, 2B, 4B, 4C); the chip catalogue has no 74S153 file, so the type is left empty",
      "found": {
        "x": 2248,
        "y": 891,
        "width": 91,
        "height": 326
      }
    },
    {
      "source": 1,
      "x": 2248,
      "y": 383,
      "width": 90,
      "height": 302,
      "kind": "chip",
      "code": "2A",
      "score": 0.783,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S153 (5 pk in the parts list: 4A, 2A, 2B, 4B, 4C); the chip catalogue has no 74S153 file, so the type is left empty",
      "found": {
        "x": 2249,
        "y": 374,
        "width": 83,
        "height": 343
      }
    },
    {
      "source": 1,
      "x": 3085,
      "y": 1485,
      "width": 90,
      "height": 320,
      "kind": "chip",
      "code": "8C",
      "type": "8831",
      "score": 0.794,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 3087,
        "y": 1485,
        "width": 85,
        "height": 322
      }
    },
    {
      "source": 1,
      "x": 1802,
      "y": 563,
      "width": 90,
      "height": 302,
      "kind": "chip",
      "code": "4A",
      "score": 0.756,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74S153 (5 pk in the parts list: 4A, 2A, 2B, 4B, 4C); the chip catalogue has no 74S153 file, so the type is left empty",
      "found": {
        "x": 1804,
        "y": 569,
        "width": 83,
        "height": 314
      }
    },
    {
      "source": 1,
      "x": 3080,
      "y": 472,
      "width": 90,
      "height": 328,
      "kind": "chip",
      "code": "10A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.58,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 3081,
        "y": 472,
        "width": 90,
        "height": 261
      }
    },
    {
      "source": 1,
      "x": 2318,
      "y": 2021,
      "width": 65,
      "height": 251,
      "kind": "chip",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no chip: the AND-OR-INVERT gate 18B (74S64), added as a gate box"
    },
    {
      "source": 1,
      "x": 1325,
      "y": 567,
      "width": 62,
      "height": 330,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "12B",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.794,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT: 74S64 (6 pk in the parts list: 12B, 14C, 16C, 14A, 18A, 18B)",
      "found": {
        "x": 1326,
        "y": 633,
        "width": 63,
        "height": 202
      }
    },
    {
      "source": 1,
      "x": 1332,
      "y": 1338,
      "width": 60,
      "height": 327,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "16C",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.84,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT: 74S64 (6 pk in the parts list: 12B, 14C, 16C, 14A, 18A, 18B)",
      "found": {
        "x": 1330,
        "y": 1404,
        "width": 64,
        "height": 197
      }
    },
    {
      "source": 1,
      "x": 1722,
      "y": 1990,
      "width": 60,
      "height": 328,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "18A",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.743,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT: 74S64 (6 pk in the parts list: 12B, 14C, 16C, 14A, 18A, 18B)",
      "found": {
        "x": 1721,
        "y": 2057,
        "width": 58,
        "height": 202
      }
    },
    {
      "source": 1,
      "x": 1325,
      "y": 955,
      "width": 62,
      "height": 327,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "14C",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.883,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT: 74S64 (6 pk in the parts list: 12B, 14C, 16C, 14A, 18A, 18B)",
      "found": {
        "x": 1327,
        "y": 1033,
        "width": 61,
        "height": 178
      }
    },
    {
      "source": 1,
      "x": 1332,
      "y": 1725,
      "width": 60,
      "height": 325,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "14A",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.857,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT: 74S64 (6 pk in the parts list: 12B, 14C, 16C, 14A, 18A, 18B)",
      "found": {
        "x": 1332,
        "y": 1813,
        "width": 60,
        "height": 155
      }
    },
    {
      "source": 1,
      "x": 875,
      "y": 2119,
      "width": 56,
      "height": 102,
      "kind": "gate",
      "gate": "not",
      "code": "2C",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "duplicate: the right edge of the 16A gate in box 34 and the code 12C above the next gate"
    },
    {
      "source": 1,
      "x": 1779,
      "y": 1810,
      "width": 61,
      "height": 90,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "readBy": "a person, 2026-12-24",
      "score": 0.358,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "3-input AND, marked S: 74S11 (1 pk in the parts list: 18C); the chip catalogue has no 74S11 file, so the type is left empty",
      "found": {
        "x": 1775,
        "y": 1824,
        "width": 47,
        "height": 91
      }
    },
    {
      "source": 1,
      "x": 1689,
      "y": 1632,
      "width": 31,
      "height": 92,
      "kind": "gate",
      "gate": "nand",
      "code": "16D",
      "type": "74S10",
      "readBy": "a person, 2026-12-24",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "3-input NAND, marked S: 74S10 (1 pk in the parts list: 16D)",
      "found": {
        "x": 1686,
        "y": 1641,
        "width": 39,
        "height": 100
      }
    },
    {
      "source": 1,
      "x": 886,
      "y": 2172,
      "width": 31,
      "height": 133,
      "kind": "gate",
      "gate": "nor",
      "code": "12C",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.41,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input NOR with strobe: 7425 (2 pk in the parts list: 16B, 12C)",
      "found": {
        "x": 882,
        "y": 2181,
        "width": 39,
        "height": 99
      }
    },
    {
      "source": 1,
      "x": 1807,
      "y": 1484,
      "width": 62,
      "height": 91,
      "kind": "gate",
      "gate": "and",
      "code": "18C",
      "readBy": "a person, 2026-12-24",
      "score": 0.445,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "3-input AND, marked S: 74S11 (1 pk in the parts list: 18C); the chip catalogue has no 74S11 file, so the type is left empty",
      "found": {
        "x": 1808,
        "y": 1508,
        "width": 52,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 412,
      "y": 2175,
      "width": 31,
      "height": 118,
      "kind": "gate",
      "gate": "nor",
      "code": "12C",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.41,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input NOR with strobe: 7425 (2 pk in the parts list: 16B, 12C)",
      "found": {
        "x": 408,
        "y": 2193,
        "width": 36,
        "height": 89
      }
    },
    {
      "source": 1,
      "x": 2995,
      "y": 1607,
      "width": 37,
      "height": 52,
      "kind": "gate",
      "gate": "nor",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter: 7404 (1 pk in the parts list: 8A)",
      "found": {
        "x": 2989,
        "y": 1612,
        "width": 51,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 824,
      "y": 2305,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "16A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (1 pk in the parts list: 16A)",
      "found": {
        "x": 814,
        "y": 2260,
        "width": 40,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 1060,
      "y": 1103,
      "width": 62,
      "height": 90,
      "kind": "gate",
      "gate": "nand",
      "code": "18C",
      "readBy": "a person, 2026-12-24",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "3-input AND, marked S: 74S11 (1 pk in the parts list: 18C); the chip catalogue has no 74S11 file, so the type is left empty",
      "found": {
        "x": 1058,
        "y": 1109,
        "width": 41,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 794,
      "y": 1789,
      "width": 30,
      "height": 118,
      "kind": "gate",
      "gate": "nor",
      "code": "16B",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.553,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input NOR with strobe: 7425 (2 pk in the parts list: 16B, 12C)",
      "found": {
        "x": 791,
        "y": 1807,
        "width": 32,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 794,
      "y": 1550,
      "width": 30,
      "height": 120,
      "kind": "gate",
      "gate": "nor",
      "code": "16B",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.511,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input NOR with strobe: 7425 (2 pk in the parts list: 16B, 12C)",
      "found": {
        "x": 789,
        "y": 1575,
        "width": 34,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1327,
      "y": 387,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "18D",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.756,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND, marked S: 74S00 (1 pk in the parts list: 18D)",
      "found": {
        "x": 1324,
        "y": 384,
        "width": 34,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 735,
      "y": 1995,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "16A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.538,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND: 7400 (1 pk in the parts list: 16A)",
      "found": {
        "x": 733,
        "y": 1996,
        "width": 34,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 854,
      "y": 2066,
      "width": 31,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "16A",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.778,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input NAND: 7400 (1 pk in the parts list: 16A)"
    },
    {
      "source": 1,
      "x": 2992,
      "y": 983,
      "width": 37,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.559,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 8A)"
    },
    {
      "source": 1,
      "x": 1473,
      "y": 326,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "18D",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.827,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND, marked S: 74S00 (1 pk in the parts list: 18D)",
      "found": {
        "x": 1475,
        "y": 324,
        "width": 28,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2990,
      "y": 479,
      "width": 39,
      "height": 45,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.704,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 8A)"
    },
    {
      "source": 1,
      "x": 2994,
      "y": 1101,
      "width": 34,
      "height": 51,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.674,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 8A)"
    },
    {
      "source": 1,
      "x": 2992,
      "y": 598,
      "width": 34,
      "height": 48,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.753,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 8A)"
    },
    {
      "source": 1,
      "x": 2996,
      "y": 1488,
      "width": 35,
      "height": 45,
      "kind": "gate",
      "gate": "not",
      "code": "8A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.765,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 8A)"
    },
    {
      "source": 1,
      "x": 2137,
      "y": 2031,
      "width": 31,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "18D",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.499,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND, marked S: 74S00 (1 pk in the parts list: 18D)",
      "found": {
        "x": 2139,
        "y": 2040,
        "width": 29,
        "height": 37
      }
    },
    {
      "source": 1,
      "x": 1091,
      "y": 1235,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "18D",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.612,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND, marked S: 74S00 (1 pk in the parts list: 18D)",
      "found": {
        "x": 1097,
        "y": 1250,
        "width": 24,
        "height": 32
      }
    },
    {
      "source": 1,
      "x": 2580,
      "y": 1483,
      "width": 180,
      "height": 237,
      "kind": "chip",
      "code": "6C",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added"
    },
    {
      "source": 1,
      "x": 2313,
      "y": 1986,
      "width": 62,
      "height": 331,
      "kind": "gate",
      "code": "18B",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: and-or-invert; AND-OR-INVERT: 74S64 (6 pk in the parts list: 12B, 14C, 16C, 14A, 18A, 18B)"
    },
    {
      "source": 1,
      "x": 1327,
      "y": 236,
      "width": 30,
      "height": 92,
      "kind": "gate",
      "code": "16D",
      "type": "74S10",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; 3-input NAND, marked S: 74S10 (1 pk in the parts list: 16D)"
    }
  ]
}
