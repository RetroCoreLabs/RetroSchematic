{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 8,
    "modified": "2026-12-26T02:19:51Z"
  },
  "sheet": {
    "id": "2A67",
    "title": "4K PROM MEMORY",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 80
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: PROM type: DM6305 is printed in box 5B only, written 6305 as the catalogue file is named. The other 31 boxes are drawn the same with no type; the parts list prints \"4-32 6305\" and no other memory, so they are written 6305 with their refs on the inferred line.\nsheet 1: 13A: two boxes, both marked 13A with 74 221 printed in each; the upper one prints 80 ns, the lower one 100 ns.\nsheet 1: Gate types are not printed at the symbols; they come from the parts list on the page (1 pk 7437, 1 7438, 1 7442, 1 74221, 4 8098, 1 8160, 4 8831, 4-32 6305, 2 R-pk 15*680 ohm = 47 pk; and 5-33 stk. sokler). Box with a pointed right end = 7437 (11A, four gates drawn); the same box with a second upright line inside = 7438 (15A, four gates drawn). Each symbol kind fits one list line and the printed pin numbers 1,2>3 4,5>6 9,10>8 12,13>11 fit both catalogue files. 11A and 15A are on the inferred line.\nsheet 1: Circled pins: 4-19 (IB0-IB15), 22-39 (MR0-MR17), 41 (MDRY), 50 and 51 (SOC), 52 (16 bit). These names are not the I/O bus names that connectors/nord10-io-card-backplane gives those numbers, and circles 4 and 5 lie outside its bus pins, so no connector line is written: the pins are P.<n> of a card edge not known yet. No supply circle is drawn.\nsheet 1: 3A: six levers, no frame. The drawing prints the block pin at each contact: 3A3/3A14, 3A4/3A13, 3A5/3A12, 3A6/3A11, 3A7/3A10, 3A8/3A9 (left contact / right contact). These pairs each add up to 17, which is the SW-DIP-8 rule (lever k = pin k and pin 17-k); the type itself is not printed and the parts list has no switch line (it has 33 sockets for 32 PROMs), so 3A is on the inferred line. OPEN: whether 3A is a switch block or a socket with straps. Levers 1 and 2 (pins 1, 2, 16, 15) are not drawn. All six levers are drawn open, lifted off the right contact.\nsheet 1: R-13A-1 (5,6k) and R-13A-2 (10k) are made names: the drawing prints only the values. R-13A-1 goes from 13A pin 7 to a bar marked +5V, R-13A-2 from 13A pin 15 to a bar marked +5V.\nsheet 1: Resistor packs: the parts list prints \"2 R-pk. 15*680 ohm\" and no type. Each pull-up on the page carries a pack position and pin (5A12 = pack 5A pin 12). No type is printed, so no part is written for 1D and 5A and their pins are in no net. What the page shows, each resistor from a +5V bar to the line named: 5A12 1B_10, 5A11 1B_6, 5A10 1B_12, 5A9 1B_4; 1D15 1C_10, 1D1 1C_6, 1D14 1C_12, 1D2 1C_4; 1D12 1A_10, 1D4 1A_4, 1D13 1A_12, 1D3 1A_6; 1D11 1E_10, 1D6 1E_6, 1D10 1E_12, 1D7 1E_4; 5A2 7A_2; 5A5 DEQL; 5A6 13A_11. The value 680 ohm is printed once over each group of four and at 5A6; 5A2 and 5A5 are resistor boxes with no value at them. OPEN: the pack type and its +5V pin (no number printed at the +5V end).\nsheet 1: Fork marks: on the lines 7A_4, 7A_6, 7A_10, 7A_12 and 7A_14 a small U-shaped mark stands on a short stub, at the place where the line 7A_2 has the resistor 5A2 to +5V. No resistor box and no +5V is drawn there; the texts 5A3, 5A4, 5A13, 5A14, 5A15 stand beside them. No part is written for them. OPEN: whether each mark stands for a 680 ohm pull-up from pack 5A.\nsheet 1: 8098 drivers: each address bit uses two of the six drivers side by side: the two inputs are joined by a bracket with a dot on the line from the circle, the two outputs by a bracket with a dot on the line to the name. 3B and 3C draw two pairs, 3D three, 3E two; the other pins of 3B (2, 3, 10, 9), 3C (2, 3, 10, 9) and 3E (6, 7, 10, 9) are not drawn.\nsheet 1: 8098 enables: pins 1 and 15 of each go to the text GND (the text at 3C pin 1 is blotted and reads GRD). 3B pin 15, 3C pin 15 and 3E pin 1 are on one line with dots that starts at a GND text.\nsheet 1: Address pins of the PROMs: the names A8 ... A0 (level digit 0) and the pin numbers 14, 15, 1, 2, 3, 4, 7, 6, 5 are printed above 5B, 5C, 5D, 5E and 19B, 19C, 19D, 19E only; the same name joins them to the driver outputs. The 24 PROMs between (7 to 17) have no address line drawn at all, so no address pin is written for them (216 address pins are not in this reading).\nsheet 1: 9A: outputs 1-7 and 9 go to the names S0 ... S7 (level digit 0); the same name is printed at pin 13 of each PROM, S0 at row 5 down to S7 at row 19, in all four columns. Two more stubs stand under pin 9 on the right side with no pin number and no name: no pin is written for them.\nsheet 1: PROM output lines: in each column four upright lines run from the four inputs of the 8831 down past the eight PROMs. The line of pin 12 of every PROM ends with a dot on the first upright line, pin 11 on the second, pin 10 on the third, pin 9 on the fourth, crossing the lines before it with no dot (the end of each of the 128 lines was measured on the picture: each stops on its own upright line). At the bottom PROM (row 19) the four upright lines turn the corner into its pins. The lines carry no names; each is named after the 8831 input it reaches.\nsheet 1: 19B, 19D, 19E pin 10: the printed number 10 stands on the start of the line, which shows a short gap there; the line is read as one.\nsheet 1: 8831: pins 2 and 14 carry the name EN with level digit 0, pins 1 and 15 a ground symbol, pins 7 and 9 are joined and go to a ground symbol (1B prints 9 above 7, the other three 7 above 9). Outputs to the circles: IB names with level digit 0.\nsheet 1: 7A: the left contacts of the six levers (3A3 ... 3A8) stand on one rail that ends in a ground symbol; pin 7 goes to a ground symbol. DEQL (level digit 1) is printed at pin 9 and at 11A pin 5.\nsheet 1: SOC (level digit 0) is printed between circles 50 and 51: the line from circle 50 joins the line from circle 51 with a dot, then goes to 11A pins 1 and 2 (joined by a bracket).\nsheet 1: 16BIT~ is printed \"16 bit\" with level digit 0 at circle 52; the space is left out of the name.\nsheet 1: 13A: pins 6 and 14 are short stubs with a number and nothing on them (no capacitor is drawn). Pin 11 goes through the pack resistor 5A6 (680 ohm) to +5V; the resistor is not a part (see the resistor pack note), so 13A_11 has one pin. Pin 12 has a 0 printed inside the box at it.\nsheet 1: Three spare gates are drawn with pin numbers and short stubs, nothing on them: 15A 9,10>8, 15A 12,13>11 and 11A 12,13>11.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nsheet 1: 13B pin 10: the number in the cell is blotted (a 1 and a smeared round figure). It stands between the printed 11 and 9, where every other PROM on the page prints 10, and its line ends on the third upright line as pin 10 does elsewhere: written 10, on the inferred line.\nPins drawn as unconnected stubs: 11A.11 11A.12 11A.13 13A.14 13A.6 15A.10 15A.11 15A.12 15A.13 15A.8 15A.9"
  },
  "parts": [
    {
      "ref": "7A",
      "type": "8160",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3D",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "7442",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1E",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3E",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "7438",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11A",
      "type": "7437",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1C",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3C",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "74221",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "6305",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11B",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "11C",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "11D",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "11E",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "13B",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "13C",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "13D",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "13E",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "15B",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "15C",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "15D",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "15E",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "17B",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "17C",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "17D",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "17E",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "19B",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "19C",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "19D",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "19E",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "3A",
      "type": "SW-DIP-8",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "5C",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "5D",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "5E",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "7B",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "7C",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "7D",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "7E",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "9B",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "9C",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "9D",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "9E",
      "type": "6305",
      "confidence": "inferred",
      "page": "1",
      "note": "The type is worked out, not printed at the part; the card note says how."
    },
    {
      "ref": "R-13A-1",
      "type": "R",
      "value": "5.6KOHM",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-13A-2",
      "type": "R",
      "value": "10KOHM",
      "confidence": "read",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "11A/3",
      "part": "11A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "11A/6",
      "part": "11A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11A/8",
      "part": "11A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11A/11",
      "part": "11A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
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
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "15A/8",
      "part": "15A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "15A/11",
      "part": "15A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    }
  ],
  "nets": [
    {
      "name": "MR0",
      "active": "high",
      "pins": [
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "3B.4",
          "confidence": "read"
        },
        {
          "at": "3B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR1",
      "active": "high",
      "pins": [
        {
          "at": "P.23",
          "confidence": "read"
        },
        {
          "at": "3C.4",
          "confidence": "read"
        },
        {
          "at": "3C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR2",
      "active": "high",
      "pins": [
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "3D.6",
          "confidence": "read"
        },
        {
          "at": "3D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR3",
      "active": "high",
      "pins": [
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "3D.2",
          "confidence": "read"
        },
        {
          "at": "3D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR4",
      "active": "high",
      "pins": [
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "3E.2",
          "confidence": "read"
        },
        {
          "at": "3E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR5",
      "active": "high",
      "pins": [
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "3B.14",
          "confidence": "read"
        },
        {
          "at": "3B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR6",
      "active": "high",
      "pins": [
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "3C.14",
          "confidence": "read"
        },
        {
          "at": "3C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR7",
      "active": "high",
      "pins": [
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "3D.14",
          "confidence": "read"
        },
        {
          "at": "3D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR8",
      "active": "high",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "3E.14",
          "confidence": "read"
        },
        {
          "at": "3E.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A0",
      "active": "low",
      "printed": "A0~",
      "pins": [
        {
          "at": "3B.5",
          "confidence": "read"
        },
        {
          "at": "3B.7",
          "confidence": "read"
        },
        {
          "at": "5B.5",
          "confidence": "read"
        },
        {
          "at": "5C.5",
          "confidence": "read"
        },
        {
          "at": "5D.5",
          "confidence": "read"
        },
        {
          "at": "5E.5",
          "confidence": "read"
        },
        {
          "at": "19B.5",
          "confidence": "read"
        },
        {
          "at": "19C.5",
          "confidence": "read"
        },
        {
          "at": "19D.5",
          "confidence": "read"
        },
        {
          "at": "19E.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A1",
      "active": "low",
      "printed": "A1~",
      "pins": [
        {
          "at": "3C.5",
          "confidence": "read"
        },
        {
          "at": "3C.7",
          "confidence": "read"
        },
        {
          "at": "5B.6",
          "confidence": "read"
        },
        {
          "at": "5C.6",
          "confidence": "read"
        },
        {
          "at": "5D.6",
          "confidence": "read"
        },
        {
          "at": "5E.6",
          "confidence": "read"
        },
        {
          "at": "19B.6",
          "confidence": "read"
        },
        {
          "at": "19C.6",
          "confidence": "read"
        },
        {
          "at": "19D.6",
          "confidence": "read"
        },
        {
          "at": "19E.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A2",
      "active": "low",
      "printed": "A2~",
      "pins": [
        {
          "at": "3D.7",
          "confidence": "read"
        },
        {
          "at": "3D.9",
          "confidence": "read"
        },
        {
          "at": "5B.7",
          "confidence": "read"
        },
        {
          "at": "5C.7",
          "confidence": "read"
        },
        {
          "at": "5D.7",
          "confidence": "read"
        },
        {
          "at": "5E.7",
          "confidence": "read"
        },
        {
          "at": "19B.7",
          "confidence": "read"
        },
        {
          "at": "19C.7",
          "confidence": "read"
        },
        {
          "at": "19D.7",
          "confidence": "read"
        },
        {
          "at": "19E.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A3",
      "active": "low",
      "printed": "A3~",
      "pins": [
        {
          "at": "3D.3",
          "confidence": "read"
        },
        {
          "at": "3D.5",
          "confidence": "read"
        },
        {
          "at": "5B.4",
          "confidence": "read"
        },
        {
          "at": "5C.4",
          "confidence": "read"
        },
        {
          "at": "5D.4",
          "confidence": "read"
        },
        {
          "at": "5E.4",
          "confidence": "read"
        },
        {
          "at": "19B.4",
          "confidence": "read"
        },
        {
          "at": "19C.4",
          "confidence": "read"
        },
        {
          "at": "19D.4",
          "confidence": "read"
        },
        {
          "at": "19E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A4",
      "active": "low",
      "printed": "A4~",
      "pins": [
        {
          "at": "3E.3",
          "confidence": "read"
        },
        {
          "at": "3E.5",
          "confidence": "read"
        },
        {
          "at": "5B.3",
          "confidence": "read"
        },
        {
          "at": "5C.3",
          "confidence": "read"
        },
        {
          "at": "5D.3",
          "confidence": "read"
        },
        {
          "at": "5E.3",
          "confidence": "read"
        },
        {
          "at": "19B.3",
          "confidence": "read"
        },
        {
          "at": "19C.3",
          "confidence": "read"
        },
        {
          "at": "19D.3",
          "confidence": "read"
        },
        {
          "at": "19E.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A5",
      "active": "low",
      "printed": "A5~",
      "pins": [
        {
          "at": "3B.13",
          "confidence": "read"
        },
        {
          "at": "3B.11",
          "confidence": "read"
        },
        {
          "at": "5B.2",
          "confidence": "read"
        },
        {
          "at": "5C.2",
          "confidence": "read"
        },
        {
          "at": "5D.2",
          "confidence": "read"
        },
        {
          "at": "5E.2",
          "confidence": "read"
        },
        {
          "at": "19B.2",
          "confidence": "read"
        },
        {
          "at": "19C.2",
          "confidence": "read"
        },
        {
          "at": "19D.2",
          "confidence": "read"
        },
        {
          "at": "19E.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A6",
      "active": "low",
      "printed": "A6~",
      "pins": [
        {
          "at": "3C.13",
          "confidence": "read"
        },
        {
          "at": "3C.11",
          "confidence": "read"
        },
        {
          "at": "5B.1",
          "confidence": "read"
        },
        {
          "at": "5C.1",
          "confidence": "read"
        },
        {
          "at": "5D.1",
          "confidence": "read"
        },
        {
          "at": "5E.1",
          "confidence": "read"
        },
        {
          "at": "19B.1",
          "confidence": "read"
        },
        {
          "at": "19C.1",
          "confidence": "read"
        },
        {
          "at": "19D.1",
          "confidence": "read"
        },
        {
          "at": "19E.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A7",
      "active": "low",
      "printed": "A7~",
      "pins": [
        {
          "at": "3D.13",
          "confidence": "read"
        },
        {
          "at": "3D.11",
          "confidence": "read"
        },
        {
          "at": "5B.15",
          "confidence": "read"
        },
        {
          "at": "5C.15",
          "confidence": "read"
        },
        {
          "at": "5D.15",
          "confidence": "read"
        },
        {
          "at": "5E.15",
          "confidence": "read"
        },
        {
          "at": "19B.15",
          "confidence": "read"
        },
        {
          "at": "19C.15",
          "confidence": "read"
        },
        {
          "at": "19D.15",
          "confidence": "read"
        },
        {
          "at": "19E.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "A8",
      "active": "low",
      "printed": "A8~",
      "pins": [
        {
          "at": "3E.13",
          "confidence": "read"
        },
        {
          "at": "3E.11",
          "confidence": "read"
        },
        {
          "at": "5B.14",
          "confidence": "read"
        },
        {
          "at": "5C.14",
          "confidence": "read"
        },
        {
          "at": "5D.14",
          "confidence": "read"
        },
        {
          "at": "5E.14",
          "confidence": "read"
        },
        {
          "at": "19B.14",
          "confidence": "read"
        },
        {
          "at": "19C.14",
          "confidence": "read"
        },
        {
          "at": "19D.14",
          "confidence": "read"
        },
        {
          "at": "19E.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "3D.1",
          "confidence": "read"
        },
        {
          "at": "3D.15",
          "confidence": "read"
        },
        {
          "at": "3B.1",
          "confidence": "read"
        },
        {
          "at": "3B.15",
          "confidence": "read"
        },
        {
          "at": "3C.1",
          "confidence": "read"
        },
        {
          "at": "3C.15",
          "confidence": "read"
        },
        {
          "at": "3E.1",
          "confidence": "read"
        },
        {
          "at": "3E.15",
          "confidence": "read"
        },
        {
          "at": "9A.12",
          "confidence": "read"
        },
        {
          "at": "1B.1",
          "confidence": "read"
        },
        {
          "at": "1B.15",
          "confidence": "read"
        },
        {
          "at": "1B.7",
          "confidence": "read"
        },
        {
          "at": "1B.9",
          "confidence": "read"
        },
        {
          "at": "1C.1",
          "confidence": "read"
        },
        {
          "at": "1C.15",
          "confidence": "read"
        },
        {
          "at": "1C.7",
          "confidence": "read"
        },
        {
          "at": "1C.9",
          "confidence": "read"
        },
        {
          "at": "1A.1",
          "confidence": "read"
        },
        {
          "at": "1A.15",
          "confidence": "read"
        },
        {
          "at": "1A.7",
          "confidence": "read"
        },
        {
          "at": "1A.9",
          "confidence": "read"
        },
        {
          "at": "1E.1",
          "confidence": "read"
        },
        {
          "at": "1E.15",
          "confidence": "read"
        },
        {
          "at": "1E.7",
          "confidence": "read"
        },
        {
          "at": "1E.9",
          "confidence": "read"
        },
        {
          "at": "3A.3",
          "confidence": "read"
        },
        {
          "at": "3A.4",
          "confidence": "read"
        },
        {
          "at": "3A.5",
          "confidence": "read"
        },
        {
          "at": "3A.6",
          "confidence": "read"
        },
        {
          "at": "3A.7",
          "confidence": "read"
        },
        {
          "at": "3A.8",
          "confidence": "read"
        },
        {
          "at": "7A.7",
          "confidence": "read"
        },
        {
          "at": "13A.9",
          "confidence": "read"
        },
        {
          "at": "13A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR9",
      "active": "high",
      "pins": [
        {
          "at": "P.31",
          "confidence": "read"
        },
        {
          "at": "9A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR10",
      "active": "high",
      "pins": [
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "9A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR11",
      "active": "high",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "9A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S0",
      "active": "low",
      "printed": "S0~",
      "pins": [
        {
          "at": "9A.1",
          "confidence": "read"
        },
        {
          "at": "5B.13",
          "confidence": "read"
        },
        {
          "at": "5C.13",
          "confidence": "read"
        },
        {
          "at": "5D.13",
          "confidence": "read"
        },
        {
          "at": "5E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S1",
      "active": "low",
      "printed": "S1~",
      "pins": [
        {
          "at": "9A.2",
          "confidence": "read"
        },
        {
          "at": "7B.13",
          "confidence": "read"
        },
        {
          "at": "7C.13",
          "confidence": "read"
        },
        {
          "at": "7D.13",
          "confidence": "read"
        },
        {
          "at": "7E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S2",
      "active": "low",
      "printed": "S2~",
      "pins": [
        {
          "at": "9A.3",
          "confidence": "read"
        },
        {
          "at": "9B.13",
          "confidence": "read"
        },
        {
          "at": "9C.13",
          "confidence": "read"
        },
        {
          "at": "9D.13",
          "confidence": "read"
        },
        {
          "at": "9E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S3",
      "active": "low",
      "printed": "S3~",
      "pins": [
        {
          "at": "9A.4",
          "confidence": "read"
        },
        {
          "at": "11B.13",
          "confidence": "read"
        },
        {
          "at": "11C.13",
          "confidence": "read"
        },
        {
          "at": "11D.13",
          "confidence": "read"
        },
        {
          "at": "11E.13",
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
          "at": "9A.5",
          "confidence": "read"
        },
        {
          "at": "13B.13",
          "confidence": "read"
        },
        {
          "at": "13C.13",
          "confidence": "read"
        },
        {
          "at": "13D.13",
          "confidence": "read"
        },
        {
          "at": "13E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S5",
      "active": "low",
      "printed": "S5~",
      "pins": [
        {
          "at": "9A.6",
          "confidence": "read"
        },
        {
          "at": "15B.13",
          "confidence": "read"
        },
        {
          "at": "15C.13",
          "confidence": "read"
        },
        {
          "at": "15D.13",
          "confidence": "read"
        },
        {
          "at": "15E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S6",
      "active": "low",
      "printed": "S6~",
      "pins": [
        {
          "at": "9A.7",
          "confidence": "read"
        },
        {
          "at": "17B.13",
          "confidence": "read"
        },
        {
          "at": "17C.13",
          "confidence": "read"
        },
        {
          "at": "17D.13",
          "confidence": "read"
        },
        {
          "at": "17E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S7",
      "active": "low",
      "printed": "S7~",
      "pins": [
        {
          "at": "9A.9",
          "confidence": "read"
        },
        {
          "at": "19B.13",
          "confidence": "read"
        },
        {
          "at": "19C.13",
          "confidence": "read"
        },
        {
          "at": "19D.13",
          "confidence": "read"
        },
        {
          "at": "19E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_4",
      "active": "none",
      "pins": [
        {
          "at": "1B.4",
          "confidence": "read"
        },
        {
          "at": "5B.12",
          "confidence": "read"
        },
        {
          "at": "7B.12",
          "confidence": "read"
        },
        {
          "at": "9B.12",
          "confidence": "read"
        },
        {
          "at": "11B.12",
          "confidence": "read"
        },
        {
          "at": "13B.12",
          "confidence": "read"
        },
        {
          "at": "15B.12",
          "confidence": "read"
        },
        {
          "at": "17B.12",
          "confidence": "read"
        },
        {
          "at": "19B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_12",
      "active": "none",
      "pins": [
        {
          "at": "1B.12",
          "confidence": "read"
        },
        {
          "at": "5B.11",
          "confidence": "read"
        },
        {
          "at": "7B.11",
          "confidence": "read"
        },
        {
          "at": "9B.11",
          "confidence": "read"
        },
        {
          "at": "11B.11",
          "confidence": "read"
        },
        {
          "at": "13B.11",
          "confidence": "read"
        },
        {
          "at": "15B.11",
          "confidence": "read"
        },
        {
          "at": "17B.11",
          "confidence": "read"
        },
        {
          "at": "19B.11",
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
          "at": "5B.10",
          "confidence": "read"
        },
        {
          "at": "7B.10",
          "confidence": "read"
        },
        {
          "at": "9B.10",
          "confidence": "read"
        },
        {
          "at": "11B.10",
          "confidence": "read"
        },
        {
          "at": "13B.10",
          "confidence": "inferred"
        },
        {
          "at": "15B.10",
          "confidence": "read"
        },
        {
          "at": "17B.10",
          "confidence": "read"
        },
        {
          "at": "19B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_10",
      "active": "none",
      "pins": [
        {
          "at": "1B.10",
          "confidence": "read"
        },
        {
          "at": "5B.9",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "read"
        },
        {
          "at": "9B.9",
          "confidence": "read"
        },
        {
          "at": "11B.9",
          "confidence": "read"
        },
        {
          "at": "13B.9",
          "confidence": "read"
        },
        {
          "at": "15B.9",
          "confidence": "read"
        },
        {
          "at": "17B.9",
          "confidence": "read"
        },
        {
          "at": "19B.9",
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
          "at": "1B.3",
          "confidence": "read"
        },
        {
          "at": "P.6",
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
          "at": "1B.13",
          "confidence": "read"
        },
        {
          "at": "P.14",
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
          "at": "1B.5",
          "confidence": "read"
        },
        {
          "at": "P.7",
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
          "at": "1B.11",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_4",
      "active": "none",
      "pins": [
        {
          "at": "1C.4",
          "confidence": "read"
        },
        {
          "at": "5C.12",
          "confidence": "read"
        },
        {
          "at": "7C.12",
          "confidence": "read"
        },
        {
          "at": "9C.12",
          "confidence": "read"
        },
        {
          "at": "11C.12",
          "confidence": "read"
        },
        {
          "at": "13C.12",
          "confidence": "read"
        },
        {
          "at": "15C.12",
          "confidence": "read"
        },
        {
          "at": "17C.12",
          "confidence": "read"
        },
        {
          "at": "19C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_12",
      "active": "none",
      "pins": [
        {
          "at": "1C.12",
          "confidence": "read"
        },
        {
          "at": "5C.11",
          "confidence": "read"
        },
        {
          "at": "7C.11",
          "confidence": "read"
        },
        {
          "at": "9C.11",
          "confidence": "read"
        },
        {
          "at": "11C.11",
          "confidence": "read"
        },
        {
          "at": "13C.11",
          "confidence": "read"
        },
        {
          "at": "15C.11",
          "confidence": "read"
        },
        {
          "at": "17C.11",
          "confidence": "read"
        },
        {
          "at": "19C.11",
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
          "at": "5C.10",
          "confidence": "read"
        },
        {
          "at": "7C.10",
          "confidence": "read"
        },
        {
          "at": "9C.10",
          "confidence": "read"
        },
        {
          "at": "11C.10",
          "confidence": "read"
        },
        {
          "at": "13C.10",
          "confidence": "read"
        },
        {
          "at": "15C.10",
          "confidence": "read"
        },
        {
          "at": "17C.10",
          "confidence": "read"
        },
        {
          "at": "19C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_10",
      "active": "none",
      "pins": [
        {
          "at": "1C.10",
          "confidence": "read"
        },
        {
          "at": "5C.9",
          "confidence": "read"
        },
        {
          "at": "7C.9",
          "confidence": "read"
        },
        {
          "at": "9C.9",
          "confidence": "read"
        },
        {
          "at": "11C.9",
          "confidence": "read"
        },
        {
          "at": "13C.9",
          "confidence": "read"
        },
        {
          "at": "15C.9",
          "confidence": "read"
        },
        {
          "at": "17C.9",
          "confidence": "read"
        },
        {
          "at": "19C.9",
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
          "at": "1C.3",
          "confidence": "read"
        },
        {
          "at": "P.8",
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
          "at": "1C.13",
          "confidence": "read"
        },
        {
          "at": "P.16",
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
          "at": "1C.5",
          "confidence": "read"
        },
        {
          "at": "P.9",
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
          "at": "1C.11",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1A_6",
      "active": "none",
      "pins": [
        {
          "at": "1A.6",
          "confidence": "read"
        },
        {
          "at": "5D.12",
          "confidence": "read"
        },
        {
          "at": "7D.12",
          "confidence": "read"
        },
        {
          "at": "9D.12",
          "confidence": "read"
        },
        {
          "at": "11D.12",
          "confidence": "read"
        },
        {
          "at": "13D.12",
          "confidence": "read"
        },
        {
          "at": "15D.12",
          "confidence": "read"
        },
        {
          "at": "17D.12",
          "confidence": "read"
        },
        {
          "at": "19D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1A_12",
      "active": "none",
      "pins": [
        {
          "at": "1A.12",
          "confidence": "read"
        },
        {
          "at": "5D.11",
          "confidence": "read"
        },
        {
          "at": "7D.11",
          "confidence": "read"
        },
        {
          "at": "9D.11",
          "confidence": "read"
        },
        {
          "at": "11D.11",
          "confidence": "read"
        },
        {
          "at": "13D.11",
          "confidence": "read"
        },
        {
          "at": "15D.11",
          "confidence": "read"
        },
        {
          "at": "17D.11",
          "confidence": "read"
        },
        {
          "at": "19D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1A_4",
      "active": "none",
      "pins": [
        {
          "at": "1A.4",
          "confidence": "read"
        },
        {
          "at": "5D.10",
          "confidence": "read"
        },
        {
          "at": "7D.10",
          "confidence": "read"
        },
        {
          "at": "9D.10",
          "confidence": "read"
        },
        {
          "at": "11D.10",
          "confidence": "read"
        },
        {
          "at": "13D.10",
          "confidence": "read"
        },
        {
          "at": "15D.10",
          "confidence": "read"
        },
        {
          "at": "17D.10",
          "confidence": "read"
        },
        {
          "at": "19D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1A_10",
      "active": "none",
      "pins": [
        {
          "at": "1A.10",
          "confidence": "read"
        },
        {
          "at": "5D.9",
          "confidence": "read"
        },
        {
          "at": "7D.9",
          "confidence": "read"
        },
        {
          "at": "9D.9",
          "confidence": "read"
        },
        {
          "at": "11D.9",
          "confidence": "read"
        },
        {
          "at": "13D.9",
          "confidence": "read"
        },
        {
          "at": "15D.9",
          "confidence": "read"
        },
        {
          "at": "17D.9",
          "confidence": "read"
        },
        {
          "at": "19D.9",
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
          "at": "1A.5",
          "confidence": "read"
        },
        {
          "at": "P.4",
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
          "at": "1A.13",
          "confidence": "read"
        },
        {
          "at": "P.12",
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
          "at": "1A.3",
          "confidence": "read"
        },
        {
          "at": "P.5",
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
          "at": "1A.11",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1E_4",
      "active": "none",
      "pins": [
        {
          "at": "1E.4",
          "confidence": "read"
        },
        {
          "at": "5E.12",
          "confidence": "read"
        },
        {
          "at": "7E.12",
          "confidence": "read"
        },
        {
          "at": "9E.12",
          "confidence": "read"
        },
        {
          "at": "11E.12",
          "confidence": "read"
        },
        {
          "at": "13E.12",
          "confidence": "read"
        },
        {
          "at": "15E.12",
          "confidence": "read"
        },
        {
          "at": "17E.12",
          "confidence": "read"
        },
        {
          "at": "19E.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1E_12",
      "active": "none",
      "pins": [
        {
          "at": "1E.12",
          "confidence": "read"
        },
        {
          "at": "5E.11",
          "confidence": "read"
        },
        {
          "at": "7E.11",
          "confidence": "read"
        },
        {
          "at": "9E.11",
          "confidence": "read"
        },
        {
          "at": "11E.11",
          "confidence": "read"
        },
        {
          "at": "13E.11",
          "confidence": "read"
        },
        {
          "at": "15E.11",
          "confidence": "read"
        },
        {
          "at": "17E.11",
          "confidence": "read"
        },
        {
          "at": "19E.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1E_6",
      "active": "none",
      "pins": [
        {
          "at": "1E.6",
          "confidence": "read"
        },
        {
          "at": "5E.10",
          "confidence": "read"
        },
        {
          "at": "7E.10",
          "confidence": "read"
        },
        {
          "at": "9E.10",
          "confidence": "read"
        },
        {
          "at": "11E.10",
          "confidence": "read"
        },
        {
          "at": "13E.10",
          "confidence": "read"
        },
        {
          "at": "15E.10",
          "confidence": "read"
        },
        {
          "at": "17E.10",
          "confidence": "read"
        },
        {
          "at": "19E.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1E_10",
      "active": "none",
      "pins": [
        {
          "at": "1E.10",
          "confidence": "read"
        },
        {
          "at": "5E.9",
          "confidence": "read"
        },
        {
          "at": "7E.9",
          "confidence": "read"
        },
        {
          "at": "9E.9",
          "confidence": "read"
        },
        {
          "at": "11E.9",
          "confidence": "read"
        },
        {
          "at": "13E.9",
          "confidence": "read"
        },
        {
          "at": "15E.9",
          "confidence": "read"
        },
        {
          "at": "17E.9",
          "confidence": "read"
        },
        {
          "at": "19E.9",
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
          "at": "1E.3",
          "confidence": "read"
        },
        {
          "at": "P.10",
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
          "at": "1E.13",
          "confidence": "read"
        },
        {
          "at": "P.18",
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
          "at": "1E.5",
          "confidence": "read"
        },
        {
          "at": "P.11",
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
          "at": "1E.11",
          "confidence": "read"
        },
        {
          "at": "P.19",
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
          "at": "1B.2",
          "confidence": "read"
        },
        {
          "at": "1B.14",
          "confidence": "read"
        },
        {
          "at": "1C.2",
          "confidence": "read"
        },
        {
          "at": "1C.14",
          "confidence": "read"
        },
        {
          "at": "1A.2",
          "confidence": "read"
        },
        {
          "at": "1A.14",
          "confidence": "read"
        },
        {
          "at": "1E.2",
          "confidence": "read"
        },
        {
          "at": "1E.14",
          "confidence": "read"
        },
        {
          "at": "11A.6",
          "confidence": "read"
        },
        {
          "at": "11A.9",
          "confidence": "read"
        },
        {
          "at": "11A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR12",
      "active": "high",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "7A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR13",
      "active": "high",
      "pins": [
        {
          "at": "P.35",
          "confidence": "read"
        },
        {
          "at": "7A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR14",
      "active": "high",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "7A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR15",
      "active": "high",
      "pins": [
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "7A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR16",
      "active": "high",
      "pins": [
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "7A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MR17",
      "active": "high",
      "pins": [
        {
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "7A.15",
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
          "at": "3A.14",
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
          "at": "3A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7A_6",
      "active": "none",
      "pins": [
        {
          "at": "7A.6",
          "confidence": "read"
        },
        {
          "at": "3A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7A_10",
      "active": "none",
      "pins": [
        {
          "at": "7A.10",
          "confidence": "read"
        },
        {
          "at": "3A.11",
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
          "at": "3A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7A_14",
      "active": "none",
      "pins": [
        {
          "at": "7A.14",
          "confidence": "read"
        },
        {
          "at": "3A.9",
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
          "at": "11A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SOC",
      "active": "low",
      "printed": "SOC~",
      "pins": [
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "11A.1",
          "confidence": "read"
        },
        {
          "at": "11A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11A_3",
      "active": "none",
      "pins": [
        {
          "at": "11A.3",
          "confidence": "read"
        },
        {
          "at": "11A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EN",
      "active": "high",
      "pins": [
        {
          "at": "11A.8",
          "confidence": "read"
        },
        {
          "at": "13A.10",
          "confidence": "read"
        },
        {
          "at": "13A.3",
          "confidence": "read"
        },
        {
          "at": "15A.4",
          "confidence": "read"
        },
        {
          "at": "15A.5",
          "confidence": "read"
        },
        {
          "at": "15A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CYCL",
      "active": "low",
      "printed": "CYCL~",
      "pins": [
        {
          "at": "13A.12",
          "confidence": "read"
        },
        {
          "at": "13A.2",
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
          "at": "R-13A-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_15",
      "active": "none",
      "pins": [
        {
          "at": "13A.15",
          "confidence": "read"
        },
        {
          "at": "R-13A-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-13A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-13A-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_11",
      "active": "none",
      "pins": [
        {
          "at": "13A.11",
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
          "at": "15A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16BIT",
      "active": "low",
      "printed": "16BIT~",
      "pins": [
        {
          "at": "15A.6",
          "confidence": "read"
        },
        {
          "at": "P.52",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDRY",
      "active": "low",
      "printed": "MDRY~",
      "pins": [
        {
          "at": "15A.3",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1067",
    "title": "4K PROM MEMORY",
    "ndSystem": "NORD-10"
  },
  "sources": [
    {
      "file": "1067-4k-prom-memory-files/sources/2A67-p80.png",
      "title": "2A67 4K PROM MEMORY (book page 80)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 80,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "4K PROM MEMORY",
      "source": 1,
      "sheetNumber": "2A67"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2660,
      "y": 720,
      "width": 95,
      "height": 531,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0.628
    },
    {
      "source": 1,
      "x": 2692,
      "y": 243,
      "width": 65,
      "height": 364,
      "kind": "chip",
      "ref": "3D",
      "by": "tool",
      "score": 0.908
    },
    {
      "source": 1,
      "x": 2993,
      "y": 242,
      "width": 64,
      "height": 364,
      "kind": "chip",
      "ref": "3B",
      "by": "tool",
      "score": 0.866
    },
    {
      "source": 1,
      "x": 2872,
      "y": 1331,
      "width": 95,
      "height": 332,
      "kind": "chip",
      "ref": "9A",
      "by": "tool",
      "score": 0.832
    },
    {
      "source": 1,
      "x": 2154,
      "y": 245,
      "width": 94,
      "height": 334,
      "kind": "chip",
      "ref": "1E",
      "by": "tool",
      "score": 0.463
    },
    {
      "source": 1,
      "x": 3294,
      "y": 687,
      "width": 65,
      "height": 363,
      "kind": "chip",
      "ref": "3E",
      "by": "tool",
      "score": 0.759
    },
    {
      "source": 1,
      "x": 1648,
      "y": 247,
      "width": 95,
      "height": 333,
      "kind": "chip",
      "ref": "1A",
      "by": "tool",
      "score": 0.533
    },
    {
      "source": 1,
      "x": 627,
      "y": 249,
      "width": 94,
      "height": 335,
      "kind": "chip",
      "ref": "1B",
      "by": "tool",
      "score": 0.325
    },
    {
      "source": 1,
      "x": 2514,
      "y": 2223,
      "width": 52,
      "height": 64,
      "kind": "gate",
      "ref": "15A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.403
    },
    {
      "source": 1,
      "x": 2275,
      "y": 2224,
      "width": 51,
      "height": 65,
      "kind": "gate",
      "ref": "15A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.529
    },
    {
      "source": 1,
      "x": 2511,
      "y": 1718,
      "width": 53,
      "height": 65,
      "kind": "gate",
      "ref": "15A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.673
    },
    {
      "source": 1,
      "x": 2512,
      "y": 1822,
      "width": 53,
      "height": 64,
      "kind": "gate",
      "ref": "15A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.727
    },
    {
      "source": 1,
      "x": 2573,
      "y": 2044,
      "width": 52,
      "height": 65,
      "kind": "gate",
      "ref": "11A",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.552
    },
    {
      "source": 1,
      "x": 2277,
      "y": 2313,
      "width": 53,
      "height": 69,
      "kind": "gate",
      "ref": "11A",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.574
    },
    {
      "source": 1,
      "x": 2437,
      "y": 2059,
      "width": 53,
      "height": 65,
      "kind": "gate",
      "ref": "11A",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.442
    },
    {
      "source": 1,
      "x": 2274,
      "y": 2046,
      "width": 52,
      "height": 64,
      "kind": "gate",
      "ref": "11A",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 1140,
      "y": 248,
      "width": 96,
      "height": 334,
      "kind": "chip",
      "ref": "1C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3294,
      "y": 241,
      "width": 66,
      "height": 365,
      "kind": "chip",
      "ref": "3C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2302,
      "y": 1423,
      "width": 96,
      "height": 183,
      "kind": "chip",
      "ref": "13A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2303,
      "y": 1718,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "ref": "13A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 176,
      "y": 817,
      "width": 305,
      "height": 155,
      "kind": "chip",
      "ref": "5B",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 80,
        "sheetNumber": "2A67",
        "revision": "1067/II",
        "title": "4K PROM MEMORY",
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
      "x": 2660,
      "y": 720,
      "width": 95,
      "height": 531,
      "kind": "chip",
      "code": "7A",
      "type": "8160",
      "score": 0.628,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8160 written in the box",
      "found": {
        "x": 2662,
        "y": 804,
        "width": 89,
        "height": 467
      }
    },
    {
      "source": 1,
      "x": 2692,
      "y": 243,
      "width": 65,
      "height": 364,
      "kind": "chip",
      "code": "3D",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.908,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "the six drivers of an 8098 drawn as one box, 8098 written in the box",
      "found": {
        "x": 2684,
        "y": 166,
        "width": 76,
        "height": 521
      }
    },
    {
      "source": 1,
      "x": 2993,
      "y": 242,
      "width": 64,
      "height": 364,
      "kind": "chip",
      "code": "3B",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.866,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "the six drivers of an 8098 drawn as one box, 8098 written in the box",
      "found": {
        "x": 2986,
        "y": 188,
        "width": 80,
        "height": 476
      }
    },
    {
      "source": 1,
      "x": 2872,
      "y": 1331,
      "width": 95,
      "height": 332,
      "kind": "chip",
      "code": "9A",
      "type": "7442",
      "readBy": "a person, 2026-12-24",
      "score": 0.832,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7442 written in the box",
      "found": {
        "x": 2871,
        "y": 1310,
        "width": 94,
        "height": 394
      }
    },
    {
      "source": 1,
      "x": 2154,
      "y": 245,
      "width": 94,
      "height": 334,
      "kind": "chip",
      "code": "1E",
      "type": "8831",
      "score": 0.463,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8831 written in the box",
      "found": {
        "x": 2156,
        "y": 231,
        "width": 84,
        "height": 423
      }
    },
    {
      "source": 1,
      "x": 3294,
      "y": 687,
      "width": 65,
      "height": 363,
      "kind": "chip",
      "code": "3E",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.759,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "the six drivers of an 8098 drawn as one box, 8098 written in the box",
      "found": {
        "x": 3284,
        "y": 666,
        "width": 84,
        "height": 409
      }
    },
    {
      "source": 1,
      "x": 1648,
      "y": 247,
      "width": 95,
      "height": 333,
      "kind": "chip",
      "code": "1A",
      "type": "8831",
      "score": 0.533,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8831 written in the box",
      "found": {
        "x": 1653,
        "y": 221,
        "width": 82,
        "height": 377
      }
    },
    {
      "source": 1,
      "x": 627,
      "y": 249,
      "width": 94,
      "height": 335,
      "kind": "chip",
      "code": "1B",
      "type": "8831",
      "score": 0.325,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8831 written in the box",
      "found": {
        "x": 631,
        "y": 279,
        "width": 85,
        "height": 333
      }
    },
    {
      "source": 1,
      "x": 2257,
      "y": 815,
      "width": 106,
      "height": 70,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a lever of switch block 3A and its wire; switches are not boxed"
    },
    {
      "source": 1,
      "x": 2262,
      "y": 995,
      "width": 95,
      "height": 70,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "score": 0.344,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "a lever of switch block 3A and its wire; switches are not boxed"
    },
    {
      "source": 1,
      "x": 2690,
      "y": 304,
      "width": 70,
      "height": 61,
      "kind": "gate",
      "gate": "buffer",
      "code": "3D",
      "type": "8098",
      "readBy": "carried from chip box 2 at 3D, settled by a person",
      "score": 0.372,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece inside bus driver 3D found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 3296,
      "y": 752,
      "width": 66,
      "height": 60,
      "kind": "gate",
      "gate": "buffer",
      "code": "3E",
      "type": "8098",
      "readBy": "carried from chip box 6 at 3E, settled by a person",
      "score": 0.44,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece inside bus driver 3E found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 2514,
      "y": 2223,
      "width": 52,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.403,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (1 pk 7438)",
      "found": {
        "x": 2511,
        "y": 2205,
        "width": 45,
        "height": 83
      }
    },
    {
      "source": 1,
      "x": 3298,
      "y": 307,
      "width": 61,
      "height": 61,
      "kind": "gate",
      "gate": "buffer",
      "code": "3C",
      "score": 0.315,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece inside bus driver 3C found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 3299,
      "y": 479,
      "width": 60,
      "height": 61,
      "kind": "gate",
      "gate": "buffer",
      "code": "3C",
      "score": 0.4,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece inside bus driver 3C found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 2275,
      "y": 2224,
      "width": 51,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.529,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (1 pk 7438)",
      "found": {
        "x": 2270,
        "y": 2217,
        "width": 48,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 2992,
      "y": 308,
      "width": 67,
      "height": 52,
      "kind": "gate",
      "gate": "buffer",
      "code": "3B",
      "type": "8098",
      "readBy": "carried from chip box 3 at 3B, settled by a person",
      "score": 0.346,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece inside bus driver 3B found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 2573,
      "y": 2044,
      "width": 52,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "11A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.552,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (1 pk 7437)",
      "found": {
        "x": 2569,
        "y": 2046,
        "width": 51,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2277,
      "y": 2313,
      "width": 53,
      "height": 69,
      "kind": "gate",
      "gate": "and",
      "code": "11A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.574,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (1 pk 7437)",
      "found": {
        "x": 2274,
        "y": 2324,
        "width": 54,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2437,
      "y": 2059,
      "width": 53,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "11A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.442,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (1 pk 7437)",
      "found": {
        "x": 2435,
        "y": 2063,
        "width": 53,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2511,
      "y": 1718,
      "width": 53,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.673,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (1 pk 7438)",
      "found": {
        "x": 2506,
        "y": 1717,
        "width": 47,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2274,
      "y": 2046,
      "width": 52,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "11A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (1 pk 7437)",
      "found": {
        "x": 2282,
        "y": 2048,
        "width": 55,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2512,
      "y": 1822,
      "width": 53,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "15A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.727,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (1 pk 7438)",
      "found": {
        "x": 2511,
        "y": 1820,
        "width": 39,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 176,
      "y": 817,
      "width": 305,
      "height": 155,
      "kind": "chip",
      "code": "5B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM, DM6305 written in the box; the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 176,
      "y": 1025,
      "width": 305,
      "height": 120,
      "kind": "chip",
      "code": "7B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 176,
      "y": 1193,
      "width": 305,
      "height": 125,
      "kind": "chip",
      "code": "9B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 176,
      "y": 1371,
      "width": 305,
      "height": 124,
      "kind": "chip",
      "code": "11B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 176,
      "y": 1548,
      "width": 305,
      "height": 121,
      "kind": "chip",
      "code": "13B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 175,
      "y": 1727,
      "width": 306,
      "height": 125,
      "kind": "chip",
      "code": "15B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 176,
      "y": 1904,
      "width": 305,
      "height": 126,
      "kind": "chip",
      "code": "17B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 177,
      "y": 2173,
      "width": 305,
      "height": 154,
      "kind": "chip",
      "code": "19B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 688,
      "y": 815,
      "width": 306,
      "height": 155,
      "kind": "chip",
      "code": "5C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 688,
      "y": 1023,
      "width": 306,
      "height": 120,
      "kind": "chip",
      "code": "7C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 688,
      "y": 1191,
      "width": 305,
      "height": 127,
      "kind": "chip",
      "code": "9C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 688,
      "y": 1369,
      "width": 305,
      "height": 126,
      "kind": "chip",
      "code": "11C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 688,
      "y": 1547,
      "width": 305,
      "height": 124,
      "kind": "chip",
      "code": "13C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 688,
      "y": 1725,
      "width": 305,
      "height": 125,
      "kind": "chip",
      "code": "15C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 688,
      "y": 1902,
      "width": 305,
      "height": 128,
      "kind": "chip",
      "code": "17C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 689,
      "y": 2170,
      "width": 305,
      "height": 156,
      "kind": "chip",
      "code": "19C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 1201,
      "y": 813,
      "width": 305,
      "height": 155,
      "kind": "chip",
      "code": "5D",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 1201,
      "y": 1021,
      "width": 304,
      "height": 123,
      "kind": "chip",
      "code": "7D",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 1201,
      "y": 1190,
      "width": 304,
      "height": 124,
      "kind": "chip",
      "code": "9D",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 1201,
      "y": 1367,
      "width": 303,
      "height": 124,
      "kind": "chip",
      "code": "11D",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 1201,
      "y": 1544,
      "width": 303,
      "height": 125,
      "kind": "chip",
      "code": "13D",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 1201,
      "y": 1721,
      "width": 303,
      "height": 127,
      "kind": "chip",
      "code": "15D",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 1201,
      "y": 1900,
      "width": 304,
      "height": 126,
      "kind": "chip",
      "code": "17D",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 1200,
      "y": 2169,
      "width": 305,
      "height": 153,
      "kind": "chip",
      "code": "19D",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 1709,
      "y": 811,
      "width": 302,
      "height": 156,
      "kind": "chip",
      "code": "5E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 1709,
      "y": 1019,
      "width": 302,
      "height": 120,
      "kind": "chip",
      "code": "7E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 1708,
      "y": 1187,
      "width": 303,
      "height": 125,
      "kind": "chip",
      "code": "9E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 1708,
      "y": 1365,
      "width": 303,
      "height": 124,
      "kind": "chip",
      "code": "11E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 1708,
      "y": 1543,
      "width": 303,
      "height": 124,
      "kind": "chip",
      "code": "13E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 1707,
      "y": 1720,
      "width": 304,
      "height": 126,
      "kind": "chip",
      "code": "15E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 1708,
      "y": 1898,
      "width": 303,
      "height": 126,
      "kind": "chip",
      "code": "17E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 1708,
      "y": 2165,
      "width": 304,
      "height": 156,
      "kind": "chip",
      "code": "19E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "PROM drawn like 5B, no type in the box; type from the parts list (32 pk 6305); the catalogue has no DM6305 file, type left empty"
    },
    {
      "source": 1,
      "x": 1140,
      "y": 248,
      "width": 96,
      "height": 334,
      "kind": "chip",
      "code": "1C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "8831 written in the box"
    },
    {
      "source": 1,
      "x": 3294,
      "y": 241,
      "width": 66,
      "height": 365,
      "kind": "chip",
      "code": "3C",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "the six drivers of an 8098 drawn as one box, 8098 written in the box"
    },
    {
      "source": 1,
      "x": 2302,
      "y": 1423,
      "width": 96,
      "height": 183,
      "kind": "chip",
      "code": "13A",
      "type": "74221",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a one-shot with its resistor, 74 221 written in the box"
    },
    {
      "source": 1,
      "x": 2303,
      "y": 1718,
      "width": 95,
      "height": 185,
      "kind": "chip",
      "code": "13A",
      "type": "74221",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a one-shot with its resistor, 74 221 written in the box"
    }
  ]
}
