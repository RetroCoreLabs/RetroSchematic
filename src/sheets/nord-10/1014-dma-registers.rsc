{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 9,
    "modified": "2027-01-02T01:16:44Z"
  },
  "sheet": {
    "id": "2A14",
    "title": "DMA REGISTERS",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 17
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: 9A, 9B, 9C, 9D: no type is printed at any gate symbol. 9A is drawn as two 4-input gates (pins 9, 10, 12, 13 > 8 and 1, 2, 4, 5 > 6): the parts list has one 4-input gate chip, 1 pk 7420. 9B is drawn as 2-input gates with the box edges running past the box: the title block prints \"9B forandret fra 7400 til 74132\" (9B changed from 7400 to 74132), and the list has 1 pk 74132. 9C is drawn as five plain inverters, 9D as five inverters with the edges running past the box: the list has 1 pk 7404 and 1 pk 7414, so 9C is the 7404 and 9D the 7414. The drawn pin numbers fit each chip.\nsheet 1: Parts list on the page: 1 pk 7404, 1 pk 7414, 1 pk 7420, 2 pk 7437, 4 pk 7495, 1 pk 74132, 2 pk 74157, 6 pk 74174, 4 pk 74191, 3 pk DM8097, 2 pk DM8831, total 27 pk, and \"2 stk 1K\". The drawing shows 27 chips, but FOUR boxes with 74157 printed in them (3A, 3B, 3C, 3D) and no 7437 anywhere. The four are written 74157 as printed in the boxes.\nsheet 1: No connector line: the names printed at circles 4-19, 29, 34-41, 46, 48, 54, 55 are the card's own (SL, SEL1, SR0, DCS, DW0, WCS ...), not the I/O bus names of nord10-io-card-backplane, and no supply pin is drawn at a circle.\nsheet 1: R-9A-1: the 1K resistor drawn upright under the M2 (level 0) wire at circle 5, beside 9A pin 1; pin 1 = the wire end, pin 2 = the end on the supply bar. R-9C-1: the 1K resistor drawn lying under the 9C gate (pins 13, 12), from a supply bar to a diamond with the Greek letter gamma; pin 1 = the supply end, pin 2 = the diamond end. No names and no pin numbers are printed at either.\nsheet 1: Both supply bars carry the text 5V with a filled blot before it where the sign is. Read as +5V; the sign itself cannot be seen, so the two supply ends are on the inferred line.\nsheet 1: MDB0-MDB15: each circle's wire goes to its register input and, from a dot, to a diamond with no name; the same name is printed at a diamond on the bus driver output (13B, 13C, 13D) and at a wire end on the counter input (11A, 13A, 15A, 17A). Joined by name.\nsheet 1: 15C pin 3 (MDB0): the number at the wire is blotted; it is placed as 3 because the other five inputs of 15C print 14, 4, 13, 6, 11 and the outputs 2, 15, 5, 12, 7, 10, which leaves 3 as the only data input of a 74174. On the inferred line.\nsheet 1: DATA READY (level 0), circle 62: from a dot on the wire a branch goes to a diamond with the name DR (level 0). One wire with two names; the net has the name at the circle.\nsheet 1: STR (level 1): 9D pin 10 to 15B pin 9 (dot) and a diamond; STR at 15C pin 9 and 15D pin 9 by name.\nsheet 1: XX0 and XX1 are printed with no level digit, at 15C pins 2 and 15 and at 3A pins 3 and 13. Joined by name.\nsheet 1: 15D is drawn with four inputs and four outputs only (pins 4, 13, 6, 11 and 5, 12, 7, 10); pins 3, 14, 2, 15 are not on the drawing.\nsheet 1: SEL1 (level 1): circle 6 to 3A pin 1 (dot) and a diamond with the name; at 3B pin 1 the name is printed SEL1 with no level digit. SEL2 (level 1): circle 7 to 3D pin 1 (dot) and a diamond with no name; SEL2 at 3C pin 1 by name.\nsheet 1: Pin 15 of each selector goes to a ground symbol.\nsheet 1: 5A pin 1: the name at circle 18 is blotted; it reads DRD or DR0, level 1. DR0 (level 1) is also printed at circle 76, which has no wire. OPEN: the name. The net is named after the pin.\nsheet 1: SO0-SO15 (level 1): each shift register output has a dot with a branch to a diamond with the name. SO0 and SO1 (5A pins 13, 12) end in a second diamond with no name; SO0 and SO1 reach 3C and 11C by name. SO2-SO7 go by wire to 11B, SO8-SO11 to 11C, SO12-SO15 to 11D; the selector inputs of 3C and 3D and the driver inputs of 7A and 7B carry the names.\nsheet 1: SO3: from a second dot on the 5A pin 10 wire a line goes down and round to 5B pin 1; it crosses the SHTE wire between the pin 6 of 5A and 5B with no dot: not joined. SO7 at 5C pin 1 by name. SO11: from a second dot on the wire of the fourth output of 5C a line goes down and round to 5D pin 1; it crosses the SL and PL wires between 5C and 5D with no dot: not joined.\nsheet 1: 5C fourth output (SO11): the number printed at the wire is 12, the same number as at the second output (SO9) of the same box. It is placed as pin 10: the other outputs of 5C print 13, 12, 11, and 5A, 5B and 5D print 13, 12, 11, 10 at the same four places. On the inferred line.\nsheet 1: PL (level 1): 9C pin 6 to 5A pin 8 (dot) and a diamond; PL at 5B pin 8 and at 5C pin 8 by name, and the 5C pin 8 wire runs on down to 5D pin 8. SL (level 1) the same way with 9C pin 8 and pin 9 of the four registers. The PL wire down to 5A pin 8 crosses the SL wire with no dot: not joined.\nsheet 1: SHTE (level 0): circle 9 to 5D pin 6 (dot) and a diamond with no name; SHTE at the wire that joins pin 6 of 5A and 5B (dot) and at 5C pin 6 by name.\nsheet 1: DCS (level 0): circle 19 to 11B pin 9 (dot) and a diamond with no name; DCS at 11C pin 9 and 11D pin 9 by name. EN (level 0): 9D pin 2 to 13D pins 1 and 15 (dots) and a diamond; EN at pins 1 and 15 (joined by a dot) of 13B and 13C by name.\nsheet 1: 11D and 13D are drawn with four lines only (11D pins 4, 13, 6, 11 and 5, 12, 7, 10; 13D pins 4, 12, 6, 10 and 5, 11, 7, 9).\nsheet 1: 7A and 7B: besides the eight numbered pins each box has six lines to ground symbols with NO pin number printed: two on the top edge, two on the left edge between the upper and lower pair of inputs, two on the bottom edge. The two bottom lines of 7A are the two top lines of 7B (one pair of wires between the boxes, joined to a ground symbol). No pins are written for these lines.\nsheet 1: WCS (level 0): circle 55 to 11A pin 11 (dot) and a small diamond with no name; one wire joins pin 11 of 13A and 15A with the name WCS at a dot; WCS at 17A pin 11 by name. DWC (level 0): circle 48 to 11A pin 14 (dot) and a diamond with the name; one wire joins pin 14 of 13A and 15A with the name DWC at a dot; the DWC wire there crosses the pin 11 and pin 13/4 wires with no dot.\nsheet 1: 17A: the wire named DWC (level 0) ends on the bottom edge of 17A at a pin number that is a solid blot (two digits can be made out, no more). Pin 14 is on the open line; it is not placed from the three other counters.\nsheet 1: GAMMA: the page prints the Greek letter gamma, no level digit: at the diamond after R-9C-1, at the wire that joins pin 5 of 11A and 13A (dot), and at the wire that joins pin 5 of 15A and 17A (dot). Joined by name.\nsheet 1: 11A pins 3, 2, 6, 7 are short stubs with the numbers printed. The other three counters show no such stubs.\nsheet 1: M0, M1, M2, M3: printed with no level digit at the diamonds on pin 12 of the four counters and at the four inputs of the upper 9A gate. Joined by name.\nsheet 1: M2~ is the name printed M2 with level digit 0 at circle 5 (to 9A pin 1, with the 1K resistor from a dot). It is a different name from M2 with no level digit (15A pin 12 to 9A pin 12): two nets.\nsheet 1: IRQ (level 1): circle 29 to 9A pin 5 (dot), up to pin 4 (dot) and to pin 2. 9A pin 6 to 9B pin 1 and, from a dot, up to 9C pin 3; 9C pin 4 ends in a diamond SR (level 1), a name printed nowhere else on the page.\nsheet 1: The two 9B gates right of 9A are cross-coupled: the output of the upper gate (pins 1, 2) goes to 9C pin 1, to a diamond REQ (level 1) and, from the dot, down across to pin 12 of the lower gate; pin 11 of the lower gate goes up across to pin 2 of the upper gate. The two diagonal wires cross with no dot.\nsheet 1: 9B pin 3 (upper gate, inputs 1 and 2): the number at the output is smeared and reads 3 or 7; placed as 3 from the gate's inputs. 9B pin 8 (gate with inputs 10 and 9): the number at the output is smeared and reads 8 or 3; placed as 8 from the gate's inputs. Both on the inferred line.\nsheet 1: MC (level 0): 9D pin 12 to circle 54 and, from a dot, down to 9B pin 10.\nsheet 1: Ten circles stand in two columns at the top left with a name each and no wire: 68 WRITE CORE (level 1), 72 CF (0), 76 DR0 (1), 78 DR1 (1), 80 DR2 (1), 82 DEQL (0), BERROR (0), 88 BCOMPL (0), 90 BRBUSY (0), 92 BSTART (0).\nsheet 1: BERROR circle: the second digit reads 5 or 6. 85 is the circle of MDB13 on this page (clear there), so this one is placed as 86. On the inferred line.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nPins drawn as unconnected stubs: 11A.2 11A.3 11A.6 11A.7\nOPEN, pins not settled from the drawing (left out of every net): 17A.14"
  },
  "parts": [
    {
      "ref": "13B",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15C",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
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
      "ref": "5A",
      "type": "7495",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15D",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15B",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "17A",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "7495",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11A",
      "type": "74191",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13D",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3D",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "7495",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3C",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "7495",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11B",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11C",
      "type": "74174",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "7420",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9B",
      "type": "74132",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9D",
      "type": "7414",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9C",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "R-9A-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-9C-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "9A/8",
      "part": "9A",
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
      "id": "9A/6",
      "part": "9A",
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
      "id": "9B/3",
      "part": "9B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "9B/11",
      "part": "9B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "9B/8",
      "part": "9B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "9C/4",
      "part": "9C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "9C/6",
      "part": "9C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "9C/8",
      "part": "9C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "9C/2",
      "part": "9C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "9C/12",
      "part": "9C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "9D/8",
      "part": "9D",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "9D/12",
      "part": "9D",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "9D/10",
      "part": "9D",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "9D/4",
      "part": "9D",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "9D/2",
      "part": "9D",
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
      "name": "MDB0",
      "active": "high",
      "pins": [
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "15C.3",
          "confidence": "inferred"
        },
        {
          "at": "13C.3",
          "confidence": "read"
        },
        {
          "at": "11A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB1",
      "active": "high",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "15C.14",
          "confidence": "read"
        },
        {
          "at": "13C.13",
          "confidence": "read"
        },
        {
          "at": "11A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB2",
      "active": "high",
      "pins": [
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "15B.3",
          "confidence": "read"
        },
        {
          "at": "13B.3",
          "confidence": "read"
        },
        {
          "at": "11A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB3",
      "active": "high",
      "pins": [
        {
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "15B.14",
          "confidence": "read"
        },
        {
          "at": "13B.13",
          "confidence": "read"
        },
        {
          "at": "11A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB4",
      "active": "high",
      "pins": [
        {
          "at": "P.67",
          "confidence": "read"
        },
        {
          "at": "15B.4",
          "confidence": "read"
        },
        {
          "at": "13B.5",
          "confidence": "read"
        },
        {
          "at": "13A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB5",
      "active": "high",
      "pins": [
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "15B.13",
          "confidence": "read"
        },
        {
          "at": "13B.11",
          "confidence": "read"
        },
        {
          "at": "13A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB6",
      "active": "high",
      "pins": [
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "15B.6",
          "confidence": "read"
        },
        {
          "at": "13B.7",
          "confidence": "read"
        },
        {
          "at": "13A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB7",
      "active": "high",
      "pins": [
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "15B.11",
          "confidence": "read"
        },
        {
          "at": "13B.9",
          "confidence": "read"
        },
        {
          "at": "13A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB8",
      "active": "high",
      "pins": [
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "15C.4",
          "confidence": "read"
        },
        {
          "at": "13C.5",
          "confidence": "read"
        },
        {
          "at": "15A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB9",
      "active": "high",
      "pins": [
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "15C.13",
          "confidence": "read"
        },
        {
          "at": "13C.11",
          "confidence": "read"
        },
        {
          "at": "15A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB10",
      "active": "high",
      "pins": [
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "15C.6",
          "confidence": "read"
        },
        {
          "at": "13C.7",
          "confidence": "read"
        },
        {
          "at": "15A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB11",
      "active": "high",
      "pins": [
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "15C.11",
          "confidence": "read"
        },
        {
          "at": "13C.9",
          "confidence": "read"
        },
        {
          "at": "15A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB12",
      "active": "high",
      "pins": [
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "15D.4",
          "confidence": "read"
        },
        {
          "at": "13D.5",
          "confidence": "read"
        },
        {
          "at": "17A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB13",
      "active": "high",
      "pins": [
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "15D.13",
          "confidence": "read"
        },
        {
          "at": "13D.11",
          "confidence": "read"
        },
        {
          "at": "17A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB14",
      "active": "high",
      "pins": [
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "15D.6",
          "confidence": "read"
        },
        {
          "at": "13D.7",
          "confidence": "read"
        },
        {
          "at": "17A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB15",
      "active": "high",
      "pins": [
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "15D.11",
          "confidence": "read"
        },
        {
          "at": "13D.9",
          "confidence": "read"
        },
        {
          "at": "17A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DATA READY",
      "active": "low",
      "printed": "DATA READY~",
      "pins": [
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "9D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STR",
      "active": "high",
      "pins": [
        {
          "at": "9D.10",
          "confidence": "read"
        },
        {
          "at": "15B.9",
          "confidence": "read"
        },
        {
          "at": "15C.9",
          "confidence": "read"
        },
        {
          "at": "15D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_2",
      "active": "none",
      "pins": [
        {
          "at": "15B.2",
          "confidence": "read"
        },
        {
          "at": "3A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_15",
      "active": "none",
      "pins": [
        {
          "at": "15B.15",
          "confidence": "read"
        },
        {
          "at": "3A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_5",
      "active": "none",
      "pins": [
        {
          "at": "15B.5",
          "confidence": "read"
        },
        {
          "at": "3B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_12",
      "active": "none",
      "pins": [
        {
          "at": "15B.12",
          "confidence": "read"
        },
        {
          "at": "3B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_7",
      "active": "none",
      "pins": [
        {
          "at": "15B.7",
          "confidence": "read"
        },
        {
          "at": "3B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_10",
      "active": "none",
      "pins": [
        {
          "at": "15B.10",
          "confidence": "read"
        },
        {
          "at": "3B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XX0",
      "active": "high",
      "pins": [
        {
          "at": "15C.2",
          "confidence": "read"
        },
        {
          "at": "3A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XX1",
      "active": "high",
      "pins": [
        {
          "at": "15C.15",
          "confidence": "read"
        },
        {
          "at": "3A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15C_5",
      "active": "none",
      "pins": [
        {
          "at": "15C.5",
          "confidence": "read"
        },
        {
          "at": "3C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15C_12",
      "active": "none",
      "pins": [
        {
          "at": "15C.12",
          "confidence": "read"
        },
        {
          "at": "3C.13",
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
          "at": "3C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15C_10",
      "active": "none",
      "pins": [
        {
          "at": "15C.10",
          "confidence": "read"
        },
        {
          "at": "3C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15D_5",
      "active": "none",
      "pins": [
        {
          "at": "15D.5",
          "confidence": "read"
        },
        {
          "at": "3D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15D_12",
      "active": "none",
      "pins": [
        {
          "at": "15D.12",
          "confidence": "read"
        },
        {
          "at": "3D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15D_7",
      "active": "none",
      "pins": [
        {
          "at": "15D.7",
          "confidence": "read"
        },
        {
          "at": "3D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15D_10",
      "active": "none",
      "pins": [
        {
          "at": "15D.10",
          "confidence": "read"
        },
        {
          "at": "3D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR0",
      "active": "high",
      "pins": [
        {
          "at": "P.10",
          "confidence": "read"
        },
        {
          "at": "3A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR1",
      "active": "high",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "3A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR2",
      "active": "high",
      "pins": [
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "3A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR3",
      "active": "high",
      "pins": [
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "3A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR4",
      "active": "high",
      "pins": [
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "3B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR5",
      "active": "high",
      "pins": [
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "3B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR6",
      "active": "high",
      "pins": [
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "3B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR7",
      "active": "high",
      "pins": [
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "3B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SEL1",
      "active": "high",
      "pins": [
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "3A.1",
          "confidence": "read"
        },
        {
          "at": "3B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SEL2",
      "active": "high",
      "pins": [
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "3D.1",
          "confidence": "read"
        },
        {
          "at": "3C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "3A.15",
          "confidence": "read"
        },
        {
          "at": "3B.15",
          "confidence": "read"
        },
        {
          "at": "3C.15",
          "confidence": "read"
        },
        {
          "at": "3D.15",
          "confidence": "read"
        },
        {
          "at": "11A.4",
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
          "at": "5A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_12",
      "active": "none",
      "pins": [
        {
          "at": "3A.12",
          "confidence": "read"
        },
        {
          "at": "5A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_7",
      "active": "none",
      "pins": [
        {
          "at": "3A.7",
          "confidence": "read"
        },
        {
          "at": "5A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3A_9",
      "active": "none",
      "pins": [
        {
          "at": "3A.9",
          "confidence": "read"
        },
        {
          "at": "5A.5",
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
          "at": "5B.2",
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
          "at": "5B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_7",
      "active": "none",
      "pins": [
        {
          "at": "3B.7",
          "confidence": "read"
        },
        {
          "at": "5B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_9",
      "active": "none",
      "pins": [
        {
          "at": "3B.9",
          "confidence": "read"
        },
        {
          "at": "5B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_4",
      "active": "none",
      "pins": [
        {
          "at": "3C.4",
          "confidence": "read"
        },
        {
          "at": "5C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_12",
      "active": "none",
      "pins": [
        {
          "at": "3C.12",
          "confidence": "read"
        },
        {
          "at": "5C.3",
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
          "at": "5C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_9",
      "active": "none",
      "pins": [
        {
          "at": "3C.9",
          "confidence": "read"
        },
        {
          "at": "5C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3D_4",
      "active": "none",
      "pins": [
        {
          "at": "3D.4",
          "confidence": "read"
        },
        {
          "at": "5D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3D_12",
      "active": "none",
      "pins": [
        {
          "at": "3D.12",
          "confidence": "read"
        },
        {
          "at": "5D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3D_7",
      "active": "none",
      "pins": [
        {
          "at": "3D.7",
          "confidence": "read"
        },
        {
          "at": "5D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3D_9",
      "active": "none",
      "pins": [
        {
          "at": "3D.9",
          "confidence": "read"
        },
        {
          "at": "5D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5A_1",
      "active": "none",
      "pins": [
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "5A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SO0",
      "active": "high",
      "pins": [
        {
          "at": "5A.13",
          "confidence": "read"
        },
        {
          "at": "3C.2",
          "confidence": "read"
        },
        {
          "at": "11C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SO1",
      "active": "high",
      "pins": [
        {
          "at": "5A.12",
          "confidence": "read"
        },
        {
          "at": "3C.14",
          "confidence": "read"
        },
        {
          "at": "11C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SO2",
      "active": "high",
      "pins": [
        {
          "at": "5A.11",
          "confidence": "read"
        },
        {
          "at": "11B.3",
          "confidence": "read"
        },
        {
          "at": "3C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SO3",
      "active": "high",
      "pins": [
        {
          "at": "5A.10",
          "confidence": "read"
        },
        {
          "at": "11B.14",
          "confidence": "read"
        },
        {
          "at": "5B.1",
          "confidence": "read"
        },
        {
          "at": "3C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SO4",
      "active": "high",
      "pins": [
        {
          "at": "5B.13",
          "confidence": "read"
        },
        {
          "at": "11B.4",
          "confidence": "read"
        },
        {
          "at": "3D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SO5",
      "active": "high",
      "pins": [
        {
          "at": "5B.12",
          "confidence": "read"
        },
        {
          "at": "11B.13",
          "confidence": "read"
        },
        {
          "at": "3D.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SO6",
      "active": "high",
      "pins": [
        {
          "at": "5B.11",
          "confidence": "read"
        },
        {
          "at": "11B.6",
          "confidence": "read"
        },
        {
          "at": "3D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SO7",
      "active": "high",
      "pins": [
        {
          "at": "5B.10",
          "confidence": "read"
        },
        {
          "at": "11B.11",
          "confidence": "read"
        },
        {
          "at": "3D.11",
          "confidence": "read"
        },
        {
          "at": "5C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SO8",
      "active": "high",
      "pins": [
        {
          "at": "5C.13",
          "confidence": "read"
        },
        {
          "at": "11C.4",
          "confidence": "read"
        },
        {
          "at": "7A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SO9",
      "active": "high",
      "pins": [
        {
          "at": "5C.12",
          "confidence": "read"
        },
        {
          "at": "11C.13",
          "confidence": "read"
        },
        {
          "at": "7A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SO10",
      "active": "high",
      "pins": [
        {
          "at": "5C.11",
          "confidence": "read"
        },
        {
          "at": "11C.6",
          "confidence": "read"
        },
        {
          "at": "7A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SO11",
      "active": "high",
      "pins": [
        {
          "at": "5C.10",
          "confidence": "inferred"
        },
        {
          "at": "11C.11",
          "confidence": "read"
        },
        {
          "at": "5D.1",
          "confidence": "read"
        },
        {
          "at": "7A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SO12",
      "active": "high",
      "pins": [
        {
          "at": "5D.13",
          "confidence": "read"
        },
        {
          "at": "11D.4",
          "confidence": "read"
        },
        {
          "at": "7B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SO13",
      "active": "high",
      "pins": [
        {
          "at": "5D.12",
          "confidence": "read"
        },
        {
          "at": "11D.13",
          "confidence": "read"
        },
        {
          "at": "7B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SO14",
      "active": "high",
      "pins": [
        {
          "at": "5D.11",
          "confidence": "read"
        },
        {
          "at": "11D.6",
          "confidence": "read"
        },
        {
          "at": "7B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SO15",
      "active": "high",
      "pins": [
        {
          "at": "5D.10",
          "confidence": "read"
        },
        {
          "at": "11D.11",
          "confidence": "read"
        },
        {
          "at": "7B.6",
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
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "9C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PL",
      "active": "high",
      "pins": [
        {
          "at": "9C.6",
          "confidence": "read"
        },
        {
          "at": "5A.8",
          "confidence": "read"
        },
        {
          "at": "5B.8",
          "confidence": "read"
        },
        {
          "at": "5C.8",
          "confidence": "read"
        },
        {
          "at": "5D.8",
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
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "9C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SL",
      "active": "high",
      "pins": [
        {
          "at": "9C.8",
          "confidence": "read"
        },
        {
          "at": "5A.9",
          "confidence": "read"
        },
        {
          "at": "5B.9",
          "confidence": "read"
        },
        {
          "at": "5C.9",
          "confidence": "read"
        },
        {
          "at": "5D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SHTE",
      "active": "low",
      "printed": "SHTE~",
      "pins": [
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "5D.6",
          "confidence": "read"
        },
        {
          "at": "5A.6",
          "confidence": "read"
        },
        {
          "at": "5B.6",
          "confidence": "read"
        },
        {
          "at": "5C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DCS",
      "active": "low",
      "printed": "DCS~",
      "pins": [
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "11B.9",
          "confidence": "read"
        },
        {
          "at": "11C.9",
          "confidence": "read"
        },
        {
          "at": "11D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11B_2",
      "active": "none",
      "pins": [
        {
          "at": "11B.2",
          "confidence": "read"
        },
        {
          "at": "13B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11B_15",
      "active": "none",
      "pins": [
        {
          "at": "11B.15",
          "confidence": "read"
        },
        {
          "at": "13B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11B_5",
      "active": "none",
      "pins": [
        {
          "at": "11B.5",
          "confidence": "read"
        },
        {
          "at": "13B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11B_12",
      "active": "none",
      "pins": [
        {
          "at": "11B.12",
          "confidence": "read"
        },
        {
          "at": "13B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11B_7",
      "active": "none",
      "pins": [
        {
          "at": "11B.7",
          "confidence": "read"
        },
        {
          "at": "13B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11B_10",
      "active": "none",
      "pins": [
        {
          "at": "11B.10",
          "confidence": "read"
        },
        {
          "at": "13B.10",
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
          "at": "13C.2",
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
          "at": "13C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_5",
      "active": "none",
      "pins": [
        {
          "at": "11C.5",
          "confidence": "read"
        },
        {
          "at": "13C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_12",
      "active": "none",
      "pins": [
        {
          "at": "11C.12",
          "confidence": "read"
        },
        {
          "at": "13C.12",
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
          "at": "13C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_10",
      "active": "none",
      "pins": [
        {
          "at": "11C.10",
          "confidence": "read"
        },
        {
          "at": "13C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_5",
      "active": "none",
      "pins": [
        {
          "at": "11D.5",
          "confidence": "read"
        },
        {
          "at": "13D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_12",
      "active": "none",
      "pins": [
        {
          "at": "11D.12",
          "confidence": "read"
        },
        {
          "at": "13D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_7",
      "active": "none",
      "pins": [
        {
          "at": "11D.7",
          "confidence": "read"
        },
        {
          "at": "13D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_10",
      "active": "none",
      "pins": [
        {
          "at": "11D.10",
          "confidence": "read"
        },
        {
          "at": "13D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DINPUT",
      "active": "low",
      "printed": "DINPUT~",
      "pins": [
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "9D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_4",
      "active": "none",
      "pins": [
        {
          "at": "9D.4",
          "confidence": "read"
        },
        {
          "at": "9D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EN",
      "active": "low",
      "printed": "EN~",
      "pins": [
        {
          "at": "9D.2",
          "confidence": "read"
        },
        {
          "at": "13D.1",
          "confidence": "read"
        },
        {
          "at": "13D.15",
          "confidence": "read"
        },
        {
          "at": "13B.1",
          "confidence": "read"
        },
        {
          "at": "13B.15",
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
      "name": "DW0",
      "active": "high",
      "pins": [
        {
          "at": "7A.11",
          "confidence": "read"
        },
        {
          "at": "P.34",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW1",
      "active": "high",
      "pins": [
        {
          "at": "7A.13",
          "confidence": "read"
        },
        {
          "at": "P.35",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW2",
      "active": "high",
      "pins": [
        {
          "at": "7A.3",
          "confidence": "read"
        },
        {
          "at": "P.36",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW3",
      "active": "high",
      "pins": [
        {
          "at": "7A.5",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW4",
      "active": "high",
      "pins": [
        {
          "at": "7B.11",
          "confidence": "read"
        },
        {
          "at": "P.38",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW5",
      "active": "high",
      "pins": [
        {
          "at": "7B.13",
          "confidence": "read"
        },
        {
          "at": "P.39",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW6",
      "active": "high",
      "pins": [
        {
          "at": "7B.3",
          "confidence": "read"
        },
        {
          "at": "P.40",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DW7",
      "active": "high",
      "pins": [
        {
          "at": "7B.5",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WCS",
      "active": "low",
      "printed": "WCS~",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "11A.11",
          "confidence": "read"
        },
        {
          "at": "13A.11",
          "confidence": "read"
        },
        {
          "at": "15A.11",
          "confidence": "read"
        },
        {
          "at": "17A.11",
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
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "11A.14",
          "confidence": "read"
        },
        {
          "at": "13A.14",
          "confidence": "read"
        },
        {
          "at": "15A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11A_13",
      "active": "none",
      "pins": [
        {
          "at": "11A.13",
          "confidence": "read"
        },
        {
          "at": "13A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_13",
      "active": "none",
      "pins": [
        {
          "at": "13A.13",
          "confidence": "read"
        },
        {
          "at": "15A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15A_13",
      "active": "none",
      "pins": [
        {
          "at": "15A.13",
          "confidence": "read"
        },
        {
          "at": "17A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GAMMA",
      "active": "high",
      "pins": [
        {
          "at": "R-9C-1.2",
          "confidence": "read"
        },
        {
          "at": "11A.5",
          "confidence": "read"
        },
        {
          "at": "13A.5",
          "confidence": "read"
        },
        {
          "at": "15A.5",
          "confidence": "read"
        },
        {
          "at": "17A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-9C-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-9A-1.2",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "M0",
      "active": "high",
      "pins": [
        {
          "at": "11A.12",
          "confidence": "read"
        },
        {
          "at": "9A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M1",
      "active": "high",
      "pins": [
        {
          "at": "13A.12",
          "confidence": "read"
        },
        {
          "at": "9A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M2",
      "active": "high",
      "pins": [
        {
          "at": "15A.12",
          "confidence": "read"
        },
        {
          "at": "9A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M3",
      "active": "high",
      "pins": [
        {
          "at": "17A.12",
          "confidence": "read"
        },
        {
          "at": "9A.13",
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
          "at": "9A.8",
          "confidence": "read"
        },
        {
          "at": "P.46",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IRQ",
      "active": "high",
      "pins": [
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "9A.2",
          "confidence": "read"
        },
        {
          "at": "9A.4",
          "confidence": "read"
        },
        {
          "at": "9A.5",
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
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "9A.1",
          "confidence": "read"
        },
        {
          "at": "R-9A-1.1",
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
          "at": "9B.1",
          "confidence": "read"
        },
        {
          "at": "9C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR",
      "active": "high",
      "pins": [
        {
          "at": "9C.4",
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
          "at": "9B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REQ",
      "active": "high",
      "pins": [
        {
          "at": "9B.3",
          "confidence": "inferred"
        },
        {
          "at": "9B.12",
          "confidence": "read"
        },
        {
          "at": "9C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEVICE REQUEST",
      "active": "low",
      "printed": "DEVICE REQUEST~",
      "pins": [
        {
          "at": "9C.2",
          "confidence": "read"
        },
        {
          "at": "P.66",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MCM",
      "active": "low",
      "printed": "MCM~",
      "pins": [
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "9D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_8",
      "active": "none",
      "pins": [
        {
          "at": "9D.8",
          "confidence": "read"
        },
        {
          "at": "9D.13",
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
          "at": "9D.12",
          "confidence": "read"
        },
        {
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "9B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RRQ",
      "active": "low",
      "printed": "RRQ~",
      "pins": [
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "9B.9",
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
          "confidence": "inferred"
        },
        {
          "at": "9C.13",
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
          "at": "9B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE CORE",
      "active": "high",
      "pins": [
        {
          "at": "P.68",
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
          "at": "P.72",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DR0",
      "active": "high",
      "pins": [
        {
          "at": "P.76",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DR1",
      "active": "high",
      "pins": [
        {
          "at": "P.78",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DR2",
      "active": "high",
      "pins": [
        {
          "at": "P.80",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DEQL",
      "active": "low",
      "printed": "DEQL~",
      "pins": [
        {
          "at": "P.82",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BERROR",
      "active": "low",
      "printed": "BERROR~",
      "pins": [
        {
          "at": "P.86",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "BCOMPL",
      "active": "low",
      "printed": "BCOMPL~",
      "pins": [
        {
          "at": "P.88",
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
          "at": "P.90",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BSTART",
      "active": "low",
      "printed": "BSTART~",
      "pins": [
        {
          "at": "P.92",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1014",
    "partNumber": "322013",
    "title": "DMA Registers",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "DMA registers.",
    "printVersion": "IV",
    "ecoVersion": "_",
    "printVersions": [
      {
        "print": "III",
        "eco": "1"
      },
      {
        "print": "IV",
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
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322013.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322013.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322013.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322013.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322013.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322013.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322013.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322013.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322013.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322013.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322013.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322013.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1014-dma-registers-files/sources/2A14-p17.png",
      "title": "2A14 DMA REGISTERS (book page 17)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 17,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "DMA REGISTERS",
      "source": 1,
      "sheetNumber": "2A14"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2298,
      "y": 680,
      "width": 87,
      "height": 358,
      "kind": "chip",
      "ref": "13B",
      "by": "tool",
      "score": 0.816
    },
    {
      "source": 1,
      "x": 595,
      "y": 1357,
      "width": 88,
      "height": 353,
      "kind": "chip",
      "ref": "15C",
      "by": "tool",
      "score": 0.651
    },
    {
      "source": 1,
      "x": 1943,
      "y": 1330,
      "width": 89,
      "height": 355,
      "kind": "chip",
      "ref": "13C",
      "by": "tool",
      "score": 0.812
    },
    {
      "source": 1,
      "x": 1507,
      "y": 502,
      "width": 116,
      "height": 266,
      "kind": "chip",
      "ref": "5A",
      "by": "tool",
      "score": 0.56
    },
    {
      "source": 1,
      "x": 3010,
      "y": 1238,
      "width": 120,
      "height": 264,
      "kind": "chip",
      "ref": "15A",
      "by": "tool",
      "score": 0.506
    },
    {
      "source": 1,
      "x": 2475,
      "y": 1148,
      "width": 88,
      "height": 327,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0.742
    },
    {
      "source": 1,
      "x": 593,
      "y": 1827,
      "width": 89,
      "height": 353,
      "kind": "chip",
      "ref": "15D",
      "by": "tool",
      "score": 0.747
    },
    {
      "source": 1,
      "x": 3012,
      "y": 885,
      "width": 120,
      "height": 265,
      "kind": "chip",
      "ref": "13A",
      "by": "tool",
      "score": 0.401
    },
    {
      "source": 1,
      "x": 595,
      "y": 680,
      "width": 87,
      "height": 353,
      "kind": "chip",
      "ref": "15B",
      "by": "tool",
      "score": 0.535
    },
    {
      "source": 1,
      "x": 1127,
      "y": 472,
      "width": 85,
      "height": 356,
      "kind": "chip",
      "ref": "3A",
      "by": "tool",
      "score": 0.475
    },
    {
      "source": 1,
      "x": 1123,
      "y": 915,
      "width": 87,
      "height": 353,
      "kind": "chip",
      "ref": "3B",
      "by": "tool",
      "score": 0.747
    },
    {
      "source": 1,
      "x": 2473,
      "y": 1562,
      "width": 88,
      "height": 326,
      "kind": "chip",
      "ref": "7B",
      "by": "tool",
      "score": 0.728
    },
    {
      "source": 1,
      "x": 3008,
      "y": 1590,
      "width": 119,
      "height": 268,
      "kind": "chip",
      "ref": "17A",
      "by": "tool",
      "score": 0.525
    },
    {
      "source": 1,
      "x": 1505,
      "y": 943,
      "width": 118,
      "height": 267,
      "kind": "chip",
      "ref": "5B",
      "by": "tool",
      "score": 0.466
    },
    {
      "source": 1,
      "x": 1708,
      "y": 1888,
      "width": 88,
      "height": 354,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0.819
    },
    {
      "source": 1,
      "x": 3015,
      "y": 530,
      "width": 120,
      "height": 267,
      "kind": "chip",
      "ref": "11A",
      "by": "tool",
      "score": 0.8
    },
    {
      "source": 1,
      "x": 1942,
      "y": 1888,
      "width": 88,
      "height": 355,
      "kind": "chip",
      "ref": "13D",
      "by": "tool",
      "score": 0.807
    },
    {
      "source": 1,
      "x": 1123,
      "y": 1827,
      "width": 87,
      "height": 356,
      "kind": "chip",
      "ref": "3D",
      "by": "tool",
      "score": 0.868
    },
    {
      "source": 1,
      "x": 1418,
      "y": 1417,
      "width": 117,
      "height": 265,
      "kind": "chip",
      "ref": "5C",
      "by": "tool",
      "score": 0.46
    },
    {
      "source": 1,
      "x": 1125,
      "y": 1388,
      "width": 87,
      "height": 352,
      "kind": "chip",
      "ref": "3C",
      "by": "tool",
      "score": 0.845
    },
    {
      "source": 1,
      "x": 1417,
      "y": 1858,
      "width": 116,
      "height": 267,
      "kind": "chip",
      "ref": "5D",
      "by": "tool",
      "score": 0.597
    },
    {
      "source": 1,
      "x": 2063,
      "y": 680,
      "width": 88,
      "height": 355,
      "kind": "chip",
      "ref": "11B",
      "by": "tool",
      "score": 0.749
    },
    {
      "source": 1,
      "x": 1710,
      "y": 1330,
      "width": 88,
      "height": 352,
      "kind": "chip",
      "ref": "11C",
      "by": "tool",
      "score": 0.782
    },
    {
      "source": 1,
      "x": 1305,
      "y": 148,
      "width": 30,
      "height": 117,
      "kind": "gate",
      "ref": "9A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.41
    },
    {
      "source": 1,
      "x": 2390,
      "y": 237,
      "width": 30,
      "height": 115,
      "kind": "gate",
      "ref": "9A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.633
    },
    {
      "source": 1,
      "x": 2245,
      "y": 443,
      "width": 30,
      "height": 59,
      "kind": "gate",
      "ref": "9B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.341
    },
    {
      "source": 1,
      "x": 2479,
      "y": 279,
      "width": 36,
      "height": 63,
      "kind": "gate",
      "ref": "9B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.627
    },
    {
      "source": 1,
      "x": 2481,
      "y": 400,
      "width": 32,
      "height": 53,
      "kind": "gate",
      "ref": "9B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.699
    },
    {
      "source": 1,
      "x": 2095,
      "y": 386,
      "width": 38,
      "height": 56,
      "kind": "gate",
      "ref": "9D",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.593
    },
    {
      "source": 1,
      "x": 567,
      "y": 595,
      "width": 38,
      "height": 54,
      "kind": "gate",
      "ref": "9D",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.508
    },
    {
      "source": 1,
      "x": 2007,
      "y": 386,
      "width": 38,
      "height": 49,
      "kind": "gate",
      "ref": "9D",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.627
    },
    {
      "source": 1,
      "x": 1910,
      "y": 2279,
      "width": 37,
      "height": 47,
      "kind": "gate",
      "ref": "9D",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.656
    },
    {
      "source": 1,
      "x": 1824,
      "y": 2279,
      "width": 34,
      "height": 48,
      "kind": "gate",
      "ref": "9D",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.649
    },
    {
      "source": 1,
      "x": 2480,
      "y": 149,
      "width": 35,
      "height": 57,
      "kind": "gate",
      "ref": "9C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.682
    },
    {
      "source": 1,
      "x": 1481,
      "y": 415,
      "width": 36,
      "height": 54,
      "kind": "gate",
      "ref": "9C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.789
    },
    {
      "source": 1,
      "x": 2598,
      "y": 283,
      "width": 33,
      "height": 53,
      "kind": "gate",
      "ref": "9C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.787
    },
    {
      "source": 1,
      "x": 2332,
      "y": 447,
      "width": 36,
      "height": 47,
      "kind": "gate",
      "ref": "9C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.698
    },
    {
      "source": 1,
      "x": 1481,
      "y": 330,
      "width": 34,
      "height": 49,
      "kind": "gate",
      "ref": "9C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.678
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 17,
        "sheetNumber": "2A14",
        "revision": "1014/IV",
        "title": "DMA REGISTERS",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      },
      {
        "document": "ND-06.012.01 NORD-10/S Input/Output System, May 1978 (PDF kept outside the repository)",
        "pdfPage": 85,
        "sheetNumber": "2A14",
        "revision": "DMA REGISTERS 1014/IV",
        "confidence": "proven",
        "note": "a copy of the drawing in another document; same rev as the book"
      },
      {
        "document": "ND-12.008.01 NORD-10 HP 7970 Mag Tape Interface (PDF kept outside the repository)",
        "pdfPage": 24,
        "sheetNumber": "2A14",
        "revision": "DMA REGISTERS 1014/IV",
        "confidence": "proven",
        "note": "a copy of the drawing in another document"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322013-3.jpg",
        "catalogueFile": "322013/322013-Component Side - PCB Version III.jpg",
        "side": "component",
        "version": "III",
        "caption": "Component side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322013-4.jpg",
        "catalogueFile": "322013/322013-Solder Side - PCB Version III.jpg",
        "side": "solder",
        "version": "III",
        "caption": "Solder side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322013-1.jpg",
        "catalogueFile": "322013/322013-Component Side - PCB Version IV.jpg",
        "side": "component",
        "version": "IV",
        "caption": "Component side, PCB version IV"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322013-2.jpg",
        "catalogueFile": "322013/322013-Solder Side - PCB Version IV.jpg",
        "side": "solder",
        "version": "IV",
        "caption": "Solder side, PCB version IV"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322013.html",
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
        "text": "DMA (proven from drawing notes): 1014 DMA REGISTERS is the DMA card the older controllers use: 1048/IV (MAGTAPE CONTROL A, book p62) and 1123.C (PERTEC MT CONTROL A, book p147) both show \"DMA0 -> M2 (To 1014)\", \"WRITE CORE / WRITE 1022\" and IRQ on pin 26.",
        "source": "NORD-10 drawings book or ND-06.012.01, as the text says",
        "confidence": "unknown"
      }
    ]
  },
  "reviewBoxes": [
    {
      "source": 1,
      "x": 2298,
      "y": 680,
      "width": 87,
      "height": 358,
      "kind": "chip",
      "code": "13B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.816,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8097",
      "found": {
        "x": 2302,
        "y": 615,
        "width": 80,
        "height": 479
      }
    },
    {
      "source": 1,
      "x": 595,
      "y": 1357,
      "width": 88,
      "height": 353,
      "kind": "chip",
      "code": "15C",
      "type": "74174",
      "score": 0.651,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 598,
        "y": 1317,
        "width": 88,
        "height": 435
      }
    },
    {
      "source": 1,
      "x": 1943,
      "y": 1330,
      "width": 89,
      "height": 355,
      "kind": "chip",
      "code": "13C",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.812,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8097",
      "found": {
        "x": 1946,
        "y": 1273,
        "width": 82,
        "height": 458
      }
    },
    {
      "source": 1,
      "x": 1507,
      "y": 502,
      "width": 116,
      "height": 266,
      "kind": "chip",
      "code": "5A",
      "type": "7495",
      "score": 0.56,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1509,
        "y": 472,
        "width": 106,
        "height": 340
      }
    },
    {
      "source": 1,
      "x": 3010,
      "y": 1238,
      "width": 120,
      "height": 264,
      "kind": "chip",
      "code": "15A",
      "type": "74191",
      "readBy": "a person, 2026-12-24",
      "score": 0.506,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 3013,
        "y": 1183,
        "width": 115,
        "height": 310
      }
    },
    {
      "source": 1,
      "x": 2475,
      "y": 1148,
      "width": 88,
      "height": 327,
      "kind": "chip",
      "code": "7A",
      "type": "8831",
      "score": 0.742,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8831",
      "found": {
        "x": 2474,
        "y": 1117,
        "width": 90,
        "height": 395
      }
    },
    {
      "source": 1,
      "x": 593,
      "y": 1827,
      "width": 89,
      "height": 353,
      "kind": "chip",
      "code": "15D",
      "type": "74174",
      "score": 0.747,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 594,
        "y": 1797,
        "width": 88,
        "height": 402
      }
    },
    {
      "source": 1,
      "x": 3012,
      "y": 885,
      "width": 120,
      "height": 265,
      "kind": "chip",
      "code": "13A",
      "type": "74191",
      "readBy": "a person, 2026-12-24",
      "score": 0.401,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 3014,
        "y": 844,
        "width": 120,
        "height": 284
      }
    },
    {
      "source": 1,
      "x": 595,
      "y": 680,
      "width": 87,
      "height": 353,
      "kind": "chip",
      "code": "15B",
      "type": "74174",
      "score": 0.535,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 594,
        "y": 650,
        "width": 88,
        "height": 375
      }
    },
    {
      "source": 1,
      "x": 1127,
      "y": 472,
      "width": 85,
      "height": 356,
      "kind": "chip",
      "code": "3A",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.475,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74157; the parts list names 2 pk 74157 and 2 pk 7437, the drawing shows four 74157 (3A, 3B, 3C, 3D) and no 7437",
      "found": {
        "x": 1121,
        "y": 470,
        "width": 99,
        "height": 329
      }
    },
    {
      "source": 1,
      "x": 1123,
      "y": 915,
      "width": 87,
      "height": 353,
      "kind": "chip",
      "code": "3B",
      "type": "74157",
      "score": 0.747,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74157; the parts list names 2 pk 74157 and 2 pk 7437, the drawing shows four 74157 (3A, 3B, 3C, 3D) and no 7437",
      "found": {
        "x": 1124,
        "y": 918,
        "width": 86,
        "height": 377
      }
    },
    {
      "source": 1,
      "x": 2473,
      "y": 1562,
      "width": 88,
      "height": 326,
      "kind": "chip",
      "code": "7B",
      "type": "8831",
      "score": 0.728,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8831",
      "found": {
        "x": 2475,
        "y": 1552,
        "width": 86,
        "height": 365
      }
    },
    {
      "source": 1,
      "x": 3008,
      "y": 1590,
      "width": 119,
      "height": 268,
      "kind": "chip",
      "code": "17A",
      "type": "74191",
      "readBy": "a person, 2026-12-24",
      "score": 0.525,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 3018,
        "y": 1549,
        "width": 105,
        "height": 298
      }
    },
    {
      "source": 1,
      "x": 1505,
      "y": 943,
      "width": 118,
      "height": 267,
      "kind": "chip",
      "code": "5B",
      "type": "7495",
      "score": 0.466,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1510,
        "y": 927,
        "width": 105,
        "height": 294
      }
    },
    {
      "source": 1,
      "x": 1708,
      "y": 1888,
      "width": 88,
      "height": 354,
      "kind": "chip",
      "code": "11D",
      "type": "74174",
      "score": 0.819,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1709,
        "y": 1883,
        "width": 82,
        "height": 358
      }
    },
    {
      "source": 1,
      "x": 3015,
      "y": 530,
      "width": 120,
      "height": 267,
      "kind": "chip",
      "code": "11A",
      "type": "74191",
      "score": 0.8,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 3019,
        "y": 522,
        "width": 111,
        "height": 264
      }
    },
    {
      "source": 1,
      "x": 1942,
      "y": 1888,
      "width": 88,
      "height": 355,
      "kind": "chip",
      "code": "13D",
      "type": "8097",
      "score": 0.807,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 8097",
      "found": {
        "x": 1944,
        "y": 1888,
        "width": 84,
        "height": 348
      }
    },
    {
      "source": 1,
      "x": 1123,
      "y": 1827,
      "width": 87,
      "height": 356,
      "kind": "chip",
      "code": "3D",
      "type": "74157",
      "score": 0.868,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74157; the parts list names 2 pk 74157 and 2 pk 7437, the drawing shows four 74157 (3A, 3B, 3C, 3D) and no 7437",
      "found": {
        "x": 1127,
        "y": 1850,
        "width": 86,
        "height": 338
      }
    },
    {
      "source": 1,
      "x": 1418,
      "y": 1417,
      "width": 117,
      "height": 265,
      "kind": "chip",
      "code": "5C",
      "type": "7495",
      "score": 0.46,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1421,
        "y": 1424,
        "width": 107,
        "height": 260
      }
    },
    {
      "source": 1,
      "x": 1125,
      "y": 1388,
      "width": 87,
      "height": 352,
      "kind": "chip",
      "code": "3C",
      "type": "74157",
      "score": 0.845,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 74157; the parts list names 2 pk 74157 and 2 pk 7437, the drawing shows four 74157 (3A, 3B, 3C, 3D) and no 7437",
      "found": {
        "x": 1126,
        "y": 1426,
        "width": 88,
        "height": 305
      }
    },
    {
      "source": 1,
      "x": 1417,
      "y": 1858,
      "width": 116,
      "height": 267,
      "kind": "chip",
      "code": "5D",
      "type": "7495",
      "score": 0.597,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1417,
        "y": 1878,
        "width": 106,
        "height": 248
      }
    },
    {
      "source": 1,
      "x": 2063,
      "y": 680,
      "width": 88,
      "height": 355,
      "kind": "chip",
      "code": "11B",
      "type": "74174",
      "readBy": "a person, 2026-12-24",
      "score": 0.749,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2072,
        "y": 697,
        "width": 75,
        "height": 306
      }
    },
    {
      "source": 1,
      "x": 1710,
      "y": 1330,
      "width": 88,
      "height": 352,
      "kind": "chip",
      "code": "11C",
      "type": "74174",
      "readBy": "a person, 2026-12-24",
      "score": 0.782,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1717,
        "y": 1370,
        "width": 74,
        "height": 249
      }
    },
    {
      "source": 1,
      "x": 1305,
      "y": 148,
      "width": 30,
      "height": 117,
      "kind": "gate",
      "gate": "nand",
      "code": "9A",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.41,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input NAND: 7420 (1 pk in the parts list: 9A)",
      "found": {
        "x": 1301,
        "y": 157,
        "width": 41,
        "height": 91
      }
    },
    {
      "source": 1,
      "x": 2390,
      "y": 237,
      "width": 30,
      "height": 115,
      "kind": "gate",
      "gate": "nand",
      "code": "9A",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.633,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input NAND: 7420 (1 pk in the parts list: 9A)",
      "found": {
        "x": 2389,
        "y": 248,
        "width": 40,
        "height": 91
      }
    },
    {
      "source": 1,
      "x": 2445,
      "y": 340,
      "width": 58,
      "height": 51,
      "kind": "gate",
      "gate": "not",
      "code": "19B",
      "score": 0.306,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: the crossed wires between the two 9B gates"
    },
    {
      "source": 1,
      "x": 2245,
      "y": 443,
      "width": 30,
      "height": 59,
      "kind": "gate",
      "gate": "nand",
      "code": "9B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.341,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "2-input NAND with Schmitt inputs: 74132 (1 pk in the parts list; the title block says 9B was changed from 7400 to 74132)",
      "found": {
        "x": 2234,
        "y": 420,
        "width": 39,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2479,
      "y": 279,
      "width": 36,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "9B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.627,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input NAND with Schmitt inputs: 74132 (1 pk in the parts list; the title block says 9B was changed from 7400 to 74132)"
    },
    {
      "source": 1,
      "x": 2095,
      "y": 386,
      "width": 38,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "code": "9D",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.593,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter drawn with a bar: 7414 (1 pk in the parts list: 9D)"
    },
    {
      "source": 1,
      "x": 567,
      "y": 595,
      "width": 38,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "9D",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.508,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter drawn with a bar: 7414 (1 pk in the parts list: 9D)"
    },
    {
      "source": 1,
      "x": 2480,
      "y": 149,
      "width": 35,
      "height": 57,
      "kind": "gate",
      "gate": "not",
      "code": "9C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.682,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 9C)"
    },
    {
      "source": 1,
      "x": 1481,
      "y": 415,
      "width": 36,
      "height": 54,
      "kind": "gate",
      "gate": "not",
      "code": "9C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.789,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 9C)"
    },
    {
      "source": 1,
      "x": 2007,
      "y": 386,
      "width": 38,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "code": "9D",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.627,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter drawn with a bar: 7414 (1 pk in the parts list: 9D)"
    },
    {
      "source": 1,
      "x": 2598,
      "y": 283,
      "width": 33,
      "height": 53,
      "kind": "gate",
      "gate": "not",
      "code": "9C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.787,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 9C)"
    },
    {
      "source": 1,
      "x": 1910,
      "y": 2279,
      "width": 37,
      "height": 47,
      "kind": "gate",
      "gate": "not",
      "code": "9D",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.656,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter drawn with a bar: 7414 (1 pk in the parts list: 9D)"
    },
    {
      "source": 1,
      "x": 2481,
      "y": 400,
      "width": 32,
      "height": 53,
      "kind": "gate",
      "gate": "nand",
      "code": "9B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.699,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "2-input NAND with Schmitt inputs: 74132 (1 pk in the parts list; the title block says 9B was changed from 7400 to 74132)"
    },
    {
      "source": 1,
      "x": 2332,
      "y": 447,
      "width": 36,
      "height": 47,
      "kind": "gate",
      "gate": "not",
      "code": "9C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.698,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 9C)"
    },
    {
      "source": 1,
      "x": 1481,
      "y": 330,
      "width": 34,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "code": "9C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.678,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter: 7404 (1 pk in the parts list: 9C)"
    },
    {
      "source": 1,
      "x": 1824,
      "y": 2279,
      "width": 34,
      "height": 48,
      "kind": "gate",
      "gate": "not",
      "code": "9D",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.649,
      "finder": "det-L3, 2026-11-29",
      "state": "accepted",
      "comment": "inverter drawn with a bar: 7414 (1 pk in the parts list: 9D)"
    }
  ]
}
