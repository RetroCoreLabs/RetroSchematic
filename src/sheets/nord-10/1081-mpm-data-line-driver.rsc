{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 10,
    "modified": "2027-01-02T01:17:15Z"
  },
  "sheet": {
    "id": "2A81",
    "title": "MPM DATA LINE-DRIVER",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 97
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list printed on the page: 1 pk 74S02, 1 - 7414, 1 - 7432, 1 - 7437, 1 - 74S74, 12 - 8097, 3 - 8553, 9 - 8820A, 10 - 8831, 39 pk; and 2 stk. 1k ohm. The parts written here are the same counts.\nsheet 1: Types NOT printed at the symbol, from the parts list: the line driver halves marked 15B, 15C, 15E, 19C, 19B, 19A are 8831 (drawn like 15A, 19E, 11E and 7E, where 8831 is printed above the box; pins 1-6 and 10-15 fit the catalogue file; ten positions = 10 on the list). The line receiver halves marked 13B, 13C, 13E, 17C, 17B, 17A are 8820A (drawn like 13A, 17E and 9E, where 8820A is printed; pins 1, 3, 4, 6 and 8, 10, 11, 13 fit; nine positions = 9 on the list). Their refs are on an inferred line.\nsheet 1: 7C: four boxes with a full X (NOR), pins 2,3>1, 5,6>4, 8,9>10, 11,12>13 as the 7402 has them; only the letter S is printed under each box. Written 74S02 from the parts list (the only 02 there). 5D: four boxes with an X half and a triangle half (OR), pins 1,2>3, 4,5>6, 9,10>8, 12,13>11: 7432, the only OR on the list. 2D: four pointed gates with 2 D printed inside, same pin pattern: 7437, the only NAND on the list. 3C: four inverter boxes (one diagonal, small triangle, a short bar drawn out from one corner), pins 9>8, 13>12, 3>4, 11>10: 7414, the only inverter on the list. All four refs are on an inferred line.\nsheet 1: The types are written without the makers letters: DM8553 in the box is written 8553.\nsheet 1: The hand on this page draws N with a nearly level middle stroke, so N and H look alike (GND, LIN, XBIN). The names NREQ~ and INEN~ are read with N; the single letter H at 3E pins 1 and 11 is read as H. OPEN: each of these could be the other letter.\nsheet 1: X side: 1B, 7B, 11B take XBD0-XBD17 (level 0, names only at their inputs) and drive D0-D17; 3B, 5B, 9B take D0-D17 and drive the circles 5, 7, 9, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 39, 41, 43, 37, 45 printed XBD0-XBD17 (level 0). Y side the same with 1A, 7A, 11A and 3A, 5A, 9A and the circles 4, 6, 8, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 38, 40, 42, 36, 44 printed YBD0-YBD17. Each D line is drawn from the output of the left chip, with its name on it, to the input of the right chip.\nsheet 1: Every D line has a dot before the input of 3B, 5B, 9B, 3A, 5A, 9A with a branch up to an open diamond with no name; every output line of those six chips has a dot before its circle with a branch to an open diamond with no name. 72 diamonds with no text; nothing is written for them.\nsheet 1: Dn~ (n = 0-17) joins by name the outputs of two 8097 (X side and Y side), the input of two 8097 and one pin of a DM8553: three-state outputs, joined by name as on other cards.\nsheet 1: 1C, 5C, 9C bottom side: eight lines leave the bottom edge of each box, six pin numbers are printed between the lines and six D names under them. A pin number stands just left of its line (as at the bottom pins of the 8831 boxes on this page), and each name stands under the end of its line; read that way the six named lines are the six numbered ones: 1C D5~=12, D4~=11, D3~=10, D2~=4, D1~=6, D0~=5; 5C D11~=10, D10~=11, D9~=12, D8~=6, D7~=5, D6~=4; 9C D17~=10, D16~=6, D15~=11, D14~=12, D13~=5, D12~=4. Which line a number belongs to is worked out, so these 18 pins are on an inferred line.\nsheet 1: 1C, 5C, 9C: the first line from the left (short) and the last line (long) on the bottom edge of each box have no pin number and no name. No pin is written for them. Pins 7 and 9 of the DM8553 are not printed on the page.\nsheet 1: Each line pair: the two outputs of an 8831 half go through two circles (BDnL level 1 on the upper wire, BDnL level 0 on the lower) to the two inputs of an 8820A half. The first and last symbol of each column carry a minus sign at the upper wire and a plus sign at the lower.\nsheet 1: The receiver outputs (pins 6 and 8 of 13A, 13B, 13C, 13E, 17E, 17C, 17B, 17A, 9E) each end in an open diamond printed D0-D17 with level digit 0, the same names as the D lines of the 8097 and DM8553. The catalogue file of the 8820 does not give it a three-state output (strobe low forces the output to 1), so joining by name would tie that output to the three-state outputs. They are kept apart, each named after its pin (13A_6 is printed D0~, 13A_8 D1~, 13B_6 D2~, 13B_8 D3~, 13C_6 D4~, 13C_8 D5~, 13E_6 D6~, 13E_8 D7~, 17E_6 D8~, 17E_8 D9~, 17C_6 D10~, 17C_8 D11~, 17B_6 D12~, 17B_8 D13~, 17A_6 D14~, 17A_8 D15~, 9E_6 D16~, 9E_8 D17~). OPEN: the drawing gives all these ends one name; whether the receiver outputs are on the D lines is for a person to decide.\nsheet 1: The two inputs of each 8831 half (pins 6 and 4, or 10 and 12) are joined by a drawn bracket with a dot and carry only the name D0-D17 (level 0). That name is printed at two wires kept apart here (the D line and the receiver output), so the 36 input pins are on open lines.\nsheet 1: Pin 1 or 14 of every 8831 half in the two columns goes to a rail on the left of its column that ends in the name LIN (level 0); pin 2 or 15 goes to a ground symbol. Pin 4 or 10 of every 8820A half goes to a rail on the right of its column that ends in the name LOUT (level 1). The joints on the rails have dots; the top end of each rail is a corner.\nsheet 1: Pins 7 and 9 of the 8831 are not drawn at any symbol. The page has two 1k resistors, each from a bar printed +5V to an open diamond with no name, and beside them the text \"To 9 and 7 on 8831 (Half of them)\" with an arrow pointing down. OPEN: which 8831 chips, and which resistor feeds which pins. The diamond ends are written as the nets R-9C-1_2 and R-9C-2_2 with nothing else on them.\nsheet 1: In each column of three 8097 the name (XBIN, XBOUT, YBIN, YBOUT, level 0) is printed four times: at pin 1 of the top chip, at the dotted joint of pin 15 and pin 1 between the chips (twice), and at pin 15 of the bottom chip.\nsheet 1: ALBDX~ (circle 52) and ALBDY~ (circle 34): each has a dot after the circle, one branch to an open diamond with no name and one to the 7C gate (pin 3, pin 6). At 5D the names are printed at the inputs.\nsheet 1: LREAD: the output of 3C pin 12 (input circle 55, LREAD level 0) runs on one dotted wire to 2D pins 9 and 10 (joined by a bracket), 2D pins 13 and 12 (bracket), 3C pin 3 and an open diamond printed LREAD level 1; the same name is at 5D pins 5 and 10 and 2D pin 1.\nsheet 1: 3E is drawn as two boxes. Lower left box: pin 1 on top from the letter H, pin 3 from 3C pin 8, pin 2 from the text GND, pin 4 at the bottom from DR (level 0), pin 6 to 7C pin 8, pin 5 to 2D pins 5 and 4 (dot). Upper right box: pin 13 on top round to 3C pin 10, pin 11 from the letter H, pin 8 to the diamond MDR (level 0), pin 9 through 100 ohm to 3C pin 11 with 1200 pF from that joint (dot) to a ground symbol, pin 10 at the bottom from DR (level 0). Pin 12 is not drawn.\nsheet 1: H at 3E pins 1 and 11 is a name at a wire end; nothing on the page drives it. The two ends are joined by name.\nsheet 1: R-3E-1 (100 ohm): pin 1 = the 3E pin 9 end, pin 2 = the 3C pin 11 end. C-3E-1 (1200 pF): pin 1 = the joint, pin 2 = the ground symbol. R-9C-1 (upper) and R-9C-2 (lower), 1k each, stand right of 9C: pin 1 = the +5V bar, pin 2 = the diamond.\nsheet 1: 1C, 5C, 9C: the text GND at pin 14; GND on a wire to pin 2 (dot) and on to pin 3; pins 1 and 15 joined by a bracket on the right side with a dot to the text GND; WREG (level 0) at pin 13.\nsheet 1: 3C pins 1, 2, 5, 6 are not drawn on the page.\nsheet 1: 7E upper half: pins 6 and 4 joined (dot) to the text GND, pin 1 from MDR (level 0), pin 2 to a ground symbol, outputs 5 and 3 to circles 56 (DRL level 1) and 57 (DRL level 0). Lower half: pins 10 and 12 joined to the text GND, pin 14 from circle 53 (AR level 0), pin 15 to a ground symbol, outputs 11 and 13 to circles 58 (ARL level 1) and 59 (ARL level 0).\nsheet 1: The text GND and the ground symbols are all written GND. No supply pins of the chips are drawn on this page; none are written. The circles are written as P.<n> of NORD10-CARD-EDGE with no connector file: the names at circles 4-55 are the cards own (XBD, YBD, DRX, ALBDX ...), not the I/O bus names, and no supply circles are drawn.\nOPEN, pins not settled from the drawing (left out of every net): 11E.10 11E.12 11E.4 11E.6 15A.10 15A.12 15A.4 15A.6 15B.10 15B.12 15B.4 15B.6 15C.10 15C.12 15C.4 15C.6 15E.10 15E.12 15E.4 15E.6 19A.10 19A.12 19A.4 19A.6 19B.10 19B.12 19B.4 19B.6 19C.10 19C.12 19C.4 19C.6 19E.10 19E.12 19E.4 19E.6"
  },
  "parts": [
    {
      "ref": "11B",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9B",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3E",
      "type": "74S74",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19A",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15C",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15B",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2D",
      "type": "7437",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7E",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19B",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15E",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11E",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "7C",
      "type": "74S02",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "19E",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "3C",
      "type": "7414",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19C",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1C",
      "type": "8553",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "8553",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9C",
      "type": "8553",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9E",
      "type": "8820A",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "8820A",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17C",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17B",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13E",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17A",
      "type": "8820A",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17E",
      "type": "8820A",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "C-3E-1",
      "type": "C",
      "confidence": "read",
      "value": "1200PF",
      "page": "1"
    },
    {
      "ref": "R-3E-1",
      "type": "R",
      "confidence": "read",
      "value": "100OHM",
      "page": "1"
    },
    {
      "ref": "R-9C-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-9C-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "5D/3",
      "part": "5D",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "5D/11",
      "part": "5D",
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "5D/6",
      "part": "5D",
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5D/8",
      "part": "5D",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2D/6",
      "part": "2D",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "2D/3",
      "part": "2D",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "2D/8",
      "part": "2D",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2D/11",
      "part": "2D",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "7C/10",
      "part": "7C",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "7C/1",
      "part": "7C",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "7C/4",
      "part": "7C",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "7C/13",
      "part": "7C",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "3C/8",
      "part": "3C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3C/12",
      "part": "3C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "3C/4",
      "part": "3C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "3C/10",
      "part": "3C",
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
      "name": "D0",
      "active": "low",
      "printed": "D0~",
      "pins": [
        {
          "at": "1B.7",
          "confidence": "read"
        },
        {
          "at": "3B.6",
          "confidence": "read"
        },
        {
          "at": "1A.7",
          "confidence": "read"
        },
        {
          "at": "3A.6",
          "confidence": "read"
        },
        {
          "at": "1C.5",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "D1",
      "active": "low",
      "printed": "D1~",
      "pins": [
        {
          "at": "1B.5",
          "confidence": "read"
        },
        {
          "at": "3B.4",
          "confidence": "read"
        },
        {
          "at": "1A.3",
          "confidence": "read"
        },
        {
          "at": "3A.2",
          "confidence": "read"
        },
        {
          "at": "1C.6",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "D2",
      "active": "low",
      "printed": "D2~",
      "pins": [
        {
          "at": "1B.3",
          "confidence": "read"
        },
        {
          "at": "3B.2",
          "confidence": "read"
        },
        {
          "at": "1A.5",
          "confidence": "read"
        },
        {
          "at": "3A.4",
          "confidence": "read"
        },
        {
          "at": "1C.4",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "D3",
      "active": "low",
      "printed": "D3~",
      "pins": [
        {
          "at": "1B.11",
          "confidence": "read"
        },
        {
          "at": "3B.12",
          "confidence": "read"
        },
        {
          "at": "1A.13",
          "confidence": "read"
        },
        {
          "at": "3A.14",
          "confidence": "read"
        },
        {
          "at": "1C.10",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "D4",
      "active": "low",
      "printed": "D4~",
      "pins": [
        {
          "at": "1B.13",
          "confidence": "read"
        },
        {
          "at": "3B.14",
          "confidence": "read"
        },
        {
          "at": "1A.11",
          "confidence": "read"
        },
        {
          "at": "3A.12",
          "confidence": "read"
        },
        {
          "at": "1C.11",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "D5",
      "active": "low",
      "printed": "D5~",
      "pins": [
        {
          "at": "1B.9",
          "confidence": "read"
        },
        {
          "at": "3B.10",
          "confidence": "read"
        },
        {
          "at": "1A.9",
          "confidence": "read"
        },
        {
          "at": "3A.10",
          "confidence": "read"
        },
        {
          "at": "1C.12",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "D6",
      "active": "low",
      "printed": "D6~",
      "pins": [
        {
          "at": "7B.7",
          "confidence": "read"
        },
        {
          "at": "5B.6",
          "confidence": "read"
        },
        {
          "at": "7A.3",
          "confidence": "read"
        },
        {
          "at": "5A.2",
          "confidence": "read"
        },
        {
          "at": "5C.4",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "D7",
      "active": "low",
      "printed": "D7~",
      "pins": [
        {
          "at": "7B.5",
          "confidence": "read"
        },
        {
          "at": "5B.4",
          "confidence": "read"
        },
        {
          "at": "7A.5",
          "confidence": "read"
        },
        {
          "at": "5A.4",
          "confidence": "read"
        },
        {
          "at": "5C.5",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "D8",
      "active": "low",
      "printed": "D8~",
      "pins": [
        {
          "at": "7B.3",
          "confidence": "read"
        },
        {
          "at": "5B.2",
          "confidence": "read"
        },
        {
          "at": "7A.7",
          "confidence": "read"
        },
        {
          "at": "5A.6",
          "confidence": "read"
        },
        {
          "at": "5C.6",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "D9",
      "active": "low",
      "printed": "D9~",
      "pins": [
        {
          "at": "7B.9",
          "confidence": "read"
        },
        {
          "at": "5B.10",
          "confidence": "read"
        },
        {
          "at": "7A.13",
          "confidence": "read"
        },
        {
          "at": "5A.14",
          "confidence": "read"
        },
        {
          "at": "5C.12",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "D10",
      "active": "low",
      "printed": "D10~",
      "pins": [
        {
          "at": "7B.11",
          "confidence": "read"
        },
        {
          "at": "5B.12",
          "confidence": "read"
        },
        {
          "at": "7A.11",
          "confidence": "read"
        },
        {
          "at": "5A.12",
          "confidence": "read"
        },
        {
          "at": "5C.11",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "D11",
      "active": "low",
      "printed": "D11~",
      "pins": [
        {
          "at": "7B.13",
          "confidence": "read"
        },
        {
          "at": "5B.14",
          "confidence": "read"
        },
        {
          "at": "7A.9",
          "confidence": "read"
        },
        {
          "at": "5A.10",
          "confidence": "read"
        },
        {
          "at": "5C.10",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "D12",
      "active": "low",
      "printed": "D12~",
      "pins": [
        {
          "at": "11B.7",
          "confidence": "read"
        },
        {
          "at": "9B.6",
          "confidence": "read"
        },
        {
          "at": "11A.13",
          "confidence": "read"
        },
        {
          "at": "9A.14",
          "confidence": "read"
        },
        {
          "at": "9C.4",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "D13",
      "active": "low",
      "printed": "D13~",
      "pins": [
        {
          "at": "11B.5",
          "confidence": "read"
        },
        {
          "at": "9B.4",
          "confidence": "read"
        },
        {
          "at": "11A.5",
          "confidence": "read"
        },
        {
          "at": "9A.4",
          "confidence": "read"
        },
        {
          "at": "9C.5",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "D14",
      "active": "low",
      "printed": "D14~",
      "pins": [
        {
          "at": "11B.9",
          "confidence": "read"
        },
        {
          "at": "9B.10",
          "confidence": "read"
        },
        {
          "at": "11A.3",
          "confidence": "read"
        },
        {
          "at": "9A.2",
          "confidence": "read"
        },
        {
          "at": "9C.12",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "D15",
      "active": "low",
      "printed": "D15~",
      "pins": [
        {
          "at": "11B.11",
          "confidence": "read"
        },
        {
          "at": "9B.12",
          "confidence": "read"
        },
        {
          "at": "11A.9",
          "confidence": "read"
        },
        {
          "at": "9A.10",
          "confidence": "read"
        },
        {
          "at": "9C.11",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "D16",
      "active": "low",
      "printed": "D16~",
      "pins": [
        {
          "at": "11B.3",
          "confidence": "read"
        },
        {
          "at": "9B.2",
          "confidence": "read"
        },
        {
          "at": "11A.7",
          "confidence": "read"
        },
        {
          "at": "9A.6",
          "confidence": "read"
        },
        {
          "at": "9C.6",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "D17",
      "active": "low",
      "printed": "D17~",
      "pins": [
        {
          "at": "11B.13",
          "confidence": "read"
        },
        {
          "at": "9B.14",
          "confidence": "read"
        },
        {
          "at": "11A.11",
          "confidence": "read"
        },
        {
          "at": "9A.12",
          "confidence": "read"
        },
        {
          "at": "9C.10",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "XBD0",
      "active": "low",
      "printed": "XBD0~",
      "pins": [
        {
          "at": "3B.7",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "1B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBD1",
      "active": "low",
      "printed": "XBD1~",
      "pins": [
        {
          "at": "3B.5",
          "confidence": "read"
        },
        {
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "1B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBD2",
      "active": "low",
      "printed": "XBD2~",
      "pins": [
        {
          "at": "3B.3",
          "confidence": "read"
        },
        {
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "1B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBD3",
      "active": "low",
      "printed": "XBD3~",
      "pins": [
        {
          "at": "3B.11",
          "confidence": "read"
        },
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "1B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBD4",
      "active": "low",
      "printed": "XBD4~",
      "pins": [
        {
          "at": "3B.13",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "1B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBD5",
      "active": "low",
      "printed": "XBD5~",
      "pins": [
        {
          "at": "3B.9",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "1B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBD6",
      "active": "low",
      "printed": "XBD6~",
      "pins": [
        {
          "at": "5B.7",
          "confidence": "read"
        },
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "7B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBD7",
      "active": "low",
      "printed": "XBD7~",
      "pins": [
        {
          "at": "5B.5",
          "confidence": "read"
        },
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "7B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBD8",
      "active": "low",
      "printed": "XBD8~",
      "pins": [
        {
          "at": "5B.3",
          "confidence": "read"
        },
        {
          "at": "P.23",
          "confidence": "read"
        },
        {
          "at": "7B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBD9",
      "active": "low",
      "printed": "XBD9~",
      "pins": [
        {
          "at": "5B.9",
          "confidence": "read"
        },
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "7B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBD10",
      "active": "low",
      "printed": "XBD10~",
      "pins": [
        {
          "at": "5B.11",
          "confidence": "read"
        },
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "7B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBD11",
      "active": "low",
      "printed": "XBD11~",
      "pins": [
        {
          "at": "5B.13",
          "confidence": "read"
        },
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "7B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBD12",
      "active": "low",
      "printed": "XBD12~",
      "pins": [
        {
          "at": "9B.7",
          "confidence": "read"
        },
        {
          "at": "P.31",
          "confidence": "read"
        },
        {
          "at": "11B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBD13",
      "active": "low",
      "printed": "XBD13~",
      "pins": [
        {
          "at": "9B.5",
          "confidence": "read"
        },
        {
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "11B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBD14",
      "active": "low",
      "printed": "XBD14~",
      "pins": [
        {
          "at": "9B.9",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "11B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBD15",
      "active": "low",
      "printed": "XBD15~",
      "pins": [
        {
          "at": "9B.11",
          "confidence": "read"
        },
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "11B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBD16",
      "active": "low",
      "printed": "XBD16~",
      "pins": [
        {
          "at": "9B.3",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "11B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBD17",
      "active": "low",
      "printed": "XBD17~",
      "pins": [
        {
          "at": "9B.13",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "11B.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBD0",
      "active": "low",
      "printed": "YBD0~",
      "pins": [
        {
          "at": "3A.7",
          "confidence": "read"
        },
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "1A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBD1",
      "active": "low",
      "printed": "YBD1~",
      "pins": [
        {
          "at": "3A.3",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "1A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBD2",
      "active": "low",
      "printed": "YBD2~",
      "pins": [
        {
          "at": "3A.5",
          "confidence": "read"
        },
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "1A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBD3",
      "active": "low",
      "printed": "YBD3~",
      "pins": [
        {
          "at": "3A.13",
          "confidence": "read"
        },
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "1A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBD4",
      "active": "low",
      "printed": "YBD4~",
      "pins": [
        {
          "at": "3A.11",
          "confidence": "read"
        },
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "1A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBD5",
      "active": "low",
      "printed": "YBD5~",
      "pins": [
        {
          "at": "3A.9",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "1A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBD6",
      "active": "low",
      "printed": "YBD6~",
      "pins": [
        {
          "at": "5A.3",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "7A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBD7",
      "active": "low",
      "printed": "YBD7~",
      "pins": [
        {
          "at": "5A.5",
          "confidence": "read"
        },
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "7A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBD8",
      "active": "low",
      "printed": "YBD8~",
      "pins": [
        {
          "at": "5A.7",
          "confidence": "read"
        },
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "7A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBD9",
      "active": "low",
      "printed": "YBD9~",
      "pins": [
        {
          "at": "5A.13",
          "confidence": "read"
        },
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "7A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBD10",
      "active": "low",
      "printed": "YBD10~",
      "pins": [
        {
          "at": "5A.11",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "7A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBD11",
      "active": "low",
      "printed": "YBD11~",
      "pins": [
        {
          "at": "5A.9",
          "confidence": "read"
        },
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "7A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBD12",
      "active": "low",
      "printed": "YBD12~",
      "pins": [
        {
          "at": "9A.13",
          "confidence": "read"
        },
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "11A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBD13",
      "active": "low",
      "printed": "YBD13~",
      "pins": [
        {
          "at": "9A.5",
          "confidence": "read"
        },
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "11A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBD14",
      "active": "low",
      "printed": "YBD14~",
      "pins": [
        {
          "at": "9A.3",
          "confidence": "read"
        },
        {
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "11A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBD15",
      "active": "low",
      "printed": "YBD15~",
      "pins": [
        {
          "at": "9A.9",
          "confidence": "read"
        },
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "11A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBD16",
      "active": "low",
      "printed": "YBD16~",
      "pins": [
        {
          "at": "9A.7",
          "confidence": "read"
        },
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "11A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBD17",
      "active": "low",
      "printed": "YBD17~",
      "pins": [
        {
          "at": "9A.11",
          "confidence": "read"
        },
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "11A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD0L",
      "active": "high",
      "pins": [
        {
          "at": "15A.5",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "13A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD0L",
      "active": "low",
      "printed": "BD0L~",
      "pins": [
        {
          "at": "15A.3",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "13A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_6",
      "active": "none",
      "pins": [
        {
          "at": "13A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD1L",
      "active": "high",
      "pins": [
        {
          "at": "15A.11",
          "confidence": "read"
        },
        {
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "13A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD1L",
      "active": "low",
      "printed": "BD1L~",
      "pins": [
        {
          "at": "15A.13",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        },
        {
          "at": "13A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13A_8",
      "active": "none",
      "pins": [
        {
          "at": "13A.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD2L",
      "active": "high",
      "pins": [
        {
          "at": "15B.5",
          "confidence": "read"
        },
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "13B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD2L",
      "active": "low",
      "printed": "BD2L~",
      "pins": [
        {
          "at": "15B.3",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "13B.3",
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
        }
      ]
    },
    {
      "name": "BD3L",
      "active": "high",
      "pins": [
        {
          "at": "15B.11",
          "confidence": "read"
        },
        {
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "13B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD3L",
      "active": "low",
      "printed": "BD3L~",
      "pins": [
        {
          "at": "15B.13",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "13B.11",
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
        }
      ]
    },
    {
      "name": "BD4L",
      "active": "high",
      "pins": [
        {
          "at": "15C.5",
          "confidence": "read"
        },
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "13C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD4L",
      "active": "low",
      "printed": "BD4L~",
      "pins": [
        {
          "at": "15C.3",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "13C.3",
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
        }
      ]
    },
    {
      "name": "BD5L",
      "active": "high",
      "pins": [
        {
          "at": "15C.11",
          "confidence": "read"
        },
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "13C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD5L",
      "active": "low",
      "printed": "BD5L~",
      "pins": [
        {
          "at": "15C.13",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "13C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_8",
      "active": "none",
      "pins": [
        {
          "at": "13C.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD6L",
      "active": "high",
      "pins": [
        {
          "at": "15E.5",
          "confidence": "read"
        },
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "13E.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD6L",
      "active": "low",
      "printed": "BD6L~",
      "pins": [
        {
          "at": "15E.3",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "13E.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13E_6",
      "active": "none",
      "pins": [
        {
          "at": "13E.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD7L",
      "active": "high",
      "pins": [
        {
          "at": "15E.11",
          "confidence": "read"
        },
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "13E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD7L",
      "active": "low",
      "printed": "BD7L~",
      "pins": [
        {
          "at": "15E.13",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "13E.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13E_8",
      "active": "none",
      "pins": [
        {
          "at": "13E.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD8L",
      "active": "high",
      "pins": [
        {
          "at": "19E.5",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "17E.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD8L",
      "active": "low",
      "printed": "BD8L~",
      "pins": [
        {
          "at": "19E.3",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "17E.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17E_6",
      "active": "none",
      "pins": [
        {
          "at": "17E.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD9L",
      "active": "high",
      "pins": [
        {
          "at": "19E.11",
          "confidence": "read"
        },
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "17E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD9L",
      "active": "low",
      "printed": "BD9L~",
      "pins": [
        {
          "at": "19E.13",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "17E.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17E_8",
      "active": "none",
      "pins": [
        {
          "at": "17E.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD10L",
      "active": "high",
      "pins": [
        {
          "at": "19C.5",
          "confidence": "read"
        },
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "17C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD10L",
      "active": "low",
      "printed": "BD10L~",
      "pins": [
        {
          "at": "19C.3",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "17C.3",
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
        }
      ]
    },
    {
      "name": "BD11L",
      "active": "high",
      "pins": [
        {
          "at": "19C.11",
          "confidence": "read"
        },
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "17C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD11L",
      "active": "low",
      "printed": "BD11L~",
      "pins": [
        {
          "at": "19C.13",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "17C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17C_8",
      "active": "none",
      "pins": [
        {
          "at": "17C.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD12L",
      "active": "high",
      "pins": [
        {
          "at": "19B.5",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "17B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD12L",
      "active": "low",
      "printed": "BD12L~",
      "pins": [
        {
          "at": "19B.3",
          "confidence": "read"
        },
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "17B.3",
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
        }
      ]
    },
    {
      "name": "BD13L",
      "active": "high",
      "pins": [
        {
          "at": "19B.11",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "17B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD13L",
      "active": "low",
      "printed": "BD13L~",
      "pins": [
        {
          "at": "19B.13",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "17B.11",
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
        }
      ]
    },
    {
      "name": "BD14L",
      "active": "high",
      "pins": [
        {
          "at": "19A.5",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "17A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD14L",
      "active": "low",
      "printed": "BD14L~",
      "pins": [
        {
          "at": "19A.3",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "17A.3",
          "confidence": "read"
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
        }
      ]
    },
    {
      "name": "BD15L",
      "active": "high",
      "pins": [
        {
          "at": "19A.11",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "17A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD15L",
      "active": "low",
      "printed": "BD15L~",
      "pins": [
        {
          "at": "19A.13",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "17A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17A_8",
      "active": "none",
      "pins": [
        {
          "at": "17A.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD16L",
      "active": "high",
      "pins": [
        {
          "at": "11E.5",
          "confidence": "read"
        },
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "9E.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD16L",
      "active": "low",
      "printed": "BD16L~",
      "pins": [
        {
          "at": "11E.3",
          "confidence": "read"
        },
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "9E.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9E_6",
      "active": "none",
      "pins": [
        {
          "at": "9E.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD17L",
      "active": "high",
      "pins": [
        {
          "at": "11E.11",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "9E.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD17L",
      "active": "low",
      "printed": "BD17L~",
      "pins": [
        {
          "at": "11E.13",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "9E.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9E_8",
      "active": "none",
      "pins": [
        {
          "at": "9E.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LIN",
      "active": "low",
      "printed": "LIN~",
      "pins": [
        {
          "at": "2D.8",
          "confidence": "read"
        },
        {
          "at": "15A.1",
          "confidence": "read"
        },
        {
          "at": "15A.14",
          "confidence": "read"
        },
        {
          "at": "15B.1",
          "confidence": "read"
        },
        {
          "at": "15B.14",
          "confidence": "read"
        },
        {
          "at": "15C.1",
          "confidence": "read"
        },
        {
          "at": "15C.14",
          "confidence": "read"
        },
        {
          "at": "15E.1",
          "confidence": "read"
        },
        {
          "at": "15E.14",
          "confidence": "read"
        },
        {
          "at": "19E.1",
          "confidence": "read"
        },
        {
          "at": "19E.14",
          "confidence": "read"
        },
        {
          "at": "19C.1",
          "confidence": "read"
        },
        {
          "at": "19C.14",
          "confidence": "read"
        },
        {
          "at": "19B.1",
          "confidence": "read"
        },
        {
          "at": "19B.14",
          "confidence": "read"
        },
        {
          "at": "19A.1",
          "confidence": "read"
        },
        {
          "at": "19A.14",
          "confidence": "read"
        },
        {
          "at": "11E.1",
          "confidence": "read"
        },
        {
          "at": "11E.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LOUT",
      "active": "high",
      "pins": [
        {
          "at": "2D.11",
          "confidence": "read"
        },
        {
          "at": "13A.4",
          "confidence": "read"
        },
        {
          "at": "13A.10",
          "confidence": "read"
        },
        {
          "at": "13B.4",
          "confidence": "read"
        },
        {
          "at": "13B.10",
          "confidence": "read"
        },
        {
          "at": "13C.4",
          "confidence": "read"
        },
        {
          "at": "13C.10",
          "confidence": "read"
        },
        {
          "at": "13E.4",
          "confidence": "read"
        },
        {
          "at": "13E.10",
          "confidence": "read"
        },
        {
          "at": "17E.4",
          "confidence": "read"
        },
        {
          "at": "17E.10",
          "confidence": "read"
        },
        {
          "at": "17C.4",
          "confidence": "read"
        },
        {
          "at": "17C.10",
          "confidence": "read"
        },
        {
          "at": "17B.4",
          "confidence": "read"
        },
        {
          "at": "17B.10",
          "confidence": "read"
        },
        {
          "at": "17A.4",
          "confidence": "read"
        },
        {
          "at": "17A.10",
          "confidence": "read"
        },
        {
          "at": "9E.4",
          "confidence": "read"
        },
        {
          "at": "9E.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "15A.2",
          "confidence": "read"
        },
        {
          "at": "15A.15",
          "confidence": "read"
        },
        {
          "at": "15B.2",
          "confidence": "read"
        },
        {
          "at": "15B.15",
          "confidence": "read"
        },
        {
          "at": "15C.2",
          "confidence": "read"
        },
        {
          "at": "15C.15",
          "confidence": "read"
        },
        {
          "at": "15E.2",
          "confidence": "read"
        },
        {
          "at": "15E.15",
          "confidence": "read"
        },
        {
          "at": "19E.2",
          "confidence": "read"
        },
        {
          "at": "19E.15",
          "confidence": "read"
        },
        {
          "at": "19C.2",
          "confidence": "read"
        },
        {
          "at": "19C.15",
          "confidence": "read"
        },
        {
          "at": "19B.2",
          "confidence": "read"
        },
        {
          "at": "19B.15",
          "confidence": "read"
        },
        {
          "at": "19A.2",
          "confidence": "read"
        },
        {
          "at": "19A.15",
          "confidence": "read"
        },
        {
          "at": "11E.2",
          "confidence": "read"
        },
        {
          "at": "11E.15",
          "confidence": "read"
        },
        {
          "at": "C-3E-1.2",
          "confidence": "read"
        },
        {
          "at": "3E.2",
          "confidence": "read"
        },
        {
          "at": "1C.14",
          "confidence": "read"
        },
        {
          "at": "1C.2",
          "confidence": "read"
        },
        {
          "at": "1C.3",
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
          "at": "5C.14",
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
          "at": "5C.1",
          "confidence": "read"
        },
        {
          "at": "5C.15",
          "confidence": "read"
        },
        {
          "at": "9C.14",
          "confidence": "read"
        },
        {
          "at": "9C.2",
          "confidence": "read"
        },
        {
          "at": "9C.3",
          "confidence": "read"
        },
        {
          "at": "9C.1",
          "confidence": "read"
        },
        {
          "at": "9C.15",
          "confidence": "read"
        },
        {
          "at": "7E.6",
          "confidence": "read"
        },
        {
          "at": "7E.4",
          "confidence": "read"
        },
        {
          "at": "7E.10",
          "confidence": "read"
        },
        {
          "at": "7E.12",
          "confidence": "read"
        },
        {
          "at": "7E.2",
          "confidence": "read"
        },
        {
          "at": "7E.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "XBIN",
      "active": "low",
      "printed": "XBIN~",
      "pins": [
        {
          "at": "5D.3",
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
          "at": "7B.1",
          "confidence": "read"
        },
        {
          "at": "7B.15",
          "confidence": "read"
        },
        {
          "at": "11B.1",
          "confidence": "read"
        },
        {
          "at": "11B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBIN",
      "active": "low",
      "printed": "YBIN~",
      "pins": [
        {
          "at": "5D.11",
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
          "at": "7A.1",
          "confidence": "read"
        },
        {
          "at": "7A.15",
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
      "name": "XBOUT",
      "active": "low",
      "printed": "XBOUT~",
      "pins": [
        {
          "at": "5D.6",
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
          "at": "5B.1",
          "confidence": "read"
        },
        {
          "at": "5B.15",
          "confidence": "read"
        },
        {
          "at": "9B.1",
          "confidence": "read"
        },
        {
          "at": "9B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "YBOUT",
      "active": "low",
      "printed": "YBOUT~",
      "pins": [
        {
          "at": "5D.8",
          "confidence": "read"
        },
        {
          "at": "3A.1",
          "confidence": "read"
        },
        {
          "at": "3A.15",
          "confidence": "read"
        },
        {
          "at": "5A.1",
          "confidence": "read"
        },
        {
          "at": "5A.15",
          "confidence": "read"
        },
        {
          "at": "9A.1",
          "confidence": "read"
        },
        {
          "at": "9A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALBDX",
      "active": "low",
      "printed": "ALBDX~",
      "pins": [
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "7C.3",
          "confidence": "read"
        },
        {
          "at": "5D.1",
          "confidence": "read"
        },
        {
          "at": "5D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ALBDY",
      "active": "low",
      "printed": "ALBDY~",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "7C.6",
          "confidence": "read"
        },
        {
          "at": "5D.12",
          "confidence": "read"
        },
        {
          "at": "5D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INEN",
      "active": "low",
      "printed": "INEN~",
      "pins": [
        {
          "at": "2D.3",
          "confidence": "read"
        },
        {
          "at": "5D.2",
          "confidence": "read"
        },
        {
          "at": "5D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LREAD",
      "active": "low",
      "printed": "LREAD~",
      "pins": [
        {
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "3C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LREAD",
      "active": "high",
      "pins": [
        {
          "at": "3C.12",
          "confidence": "read"
        },
        {
          "at": "2D.9",
          "confidence": "read"
        },
        {
          "at": "2D.10",
          "confidence": "read"
        },
        {
          "at": "2D.13",
          "confidence": "read"
        },
        {
          "at": "2D.12",
          "confidence": "read"
        },
        {
          "at": "3C.3",
          "confidence": "read"
        },
        {
          "at": "5D.5",
          "confidence": "read"
        },
        {
          "at": "5D.10",
          "confidence": "read"
        },
        {
          "at": "2D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LREA",
      "active": "low",
      "printed": "LREA~",
      "pins": [
        {
          "at": "3C.4",
          "confidence": "read"
        },
        {
          "at": "7C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WREG",
      "active": "low",
      "printed": "WREG~",
      "pins": [
        {
          "at": "7C.10",
          "confidence": "read"
        },
        {
          "at": "1C.13",
          "confidence": "read"
        },
        {
          "at": "5C.13",
          "confidence": "read"
        },
        {
          "at": "9C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRX",
      "active": "low",
      "printed": "DRX~",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "7C.2",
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
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "7C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_1",
      "active": "none",
      "pins": [
        {
          "at": "7C.1",
          "confidence": "read"
        },
        {
          "at": "7C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7C_4",
      "active": "none",
      "pins": [
        {
          "at": "7C.4",
          "confidence": "read"
        },
        {
          "at": "7C.11",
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
          "at": "7C.13",
          "confidence": "read"
        },
        {
          "at": "3E.10",
          "confidence": "read"
        },
        {
          "at": "3E.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "NREQ",
      "active": "low",
      "printed": "NREQ~",
      "pins": [
        {
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "3C.9",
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
          "at": "3E.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "3E.1",
          "confidence": "read"
        },
        {
          "at": "3E.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3E_6",
      "active": "none",
      "pins": [
        {
          "at": "3E.6",
          "confidence": "read"
        },
        {
          "at": "7C.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3E_5",
      "active": "none",
      "pins": [
        {
          "at": "3E.5",
          "confidence": "read"
        },
        {
          "at": "2D.5",
          "confidence": "read"
        },
        {
          "at": "2D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2D_6",
      "active": "none",
      "pins": [
        {
          "at": "2D.6",
          "confidence": "read"
        },
        {
          "at": "2D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDR",
      "active": "low",
      "printed": "MDR~",
      "pins": [
        {
          "at": "3E.8",
          "confidence": "read"
        },
        {
          "at": "7E.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3E_13",
      "active": "none",
      "pins": [
        {
          "at": "3E.13",
          "confidence": "read"
        },
        {
          "at": "3C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3E_9",
      "active": "none",
      "pins": [
        {
          "at": "3E.9",
          "confidence": "read"
        },
        {
          "at": "R-3E-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3C_11",
      "active": "none",
      "pins": [
        {
          "at": "R-3E-1.2",
          "confidence": "read"
        },
        {
          "at": "3C.11",
          "confidence": "read"
        },
        {
          "at": "C-3E-1.1",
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
          "confidence": "read"
        },
        {
          "at": "R-9C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-9C-1_2",
      "active": "none",
      "pins": [
        {
          "at": "R-9C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R-9C-2_2",
      "active": "none",
      "pins": [
        {
          "at": "R-9C-2.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRL",
      "active": "high",
      "pins": [
        {
          "at": "7E.5",
          "confidence": "read"
        },
        {
          "at": "P.56",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRL",
      "active": "low",
      "printed": "DRL~",
      "pins": [
        {
          "at": "7E.3",
          "confidence": "read"
        },
        {
          "at": "P.57",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ARL",
      "active": "high",
      "pins": [
        {
          "at": "7E.11",
          "confidence": "read"
        },
        {
          "at": "P.58",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ARL",
      "active": "low",
      "printed": "ARL~",
      "pins": [
        {
          "at": "7E.13",
          "confidence": "read"
        },
        {
          "at": "P.59",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "AR",
      "active": "low",
      "printed": "AR~",
      "pins": [
        {
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "7E.14",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1081",
    "partNumber": "322162",
    "title": "MPM Data Line Driver",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "MPM data line driver.",
    "printVersion": "III",
    "ecoVersion": "1",
    "printVersions": [
      {
        "print": "I",
        "eco": "4"
      },
      {
        "print": "II",
        "eco": "3"
      },
      {
        "print": "III",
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
    "releaseDate": "01. Jan. 1981",
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322162.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322162.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322162.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322162.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322162.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322162.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322162.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322162.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322162.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322162.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322162.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322162.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322162.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1081-mpm-data-line-driver-files/sources/2A81-p97.png",
      "title": "2A81 MPM DATA LINE-DRIVER (book page 97)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 97,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "MPM DATA LINE-DRIVER",
      "source": 1,
      "sheetNumber": "2A81"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1584,
      "y": 1183,
      "width": 63,
      "height": 355,
      "kind": "chip",
      "ref": "11B",
      "by": "tool",
      "score": 0.795
    },
    {
      "source": 1,
      "x": 1881,
      "y": 1185,
      "width": 62,
      "height": 353,
      "kind": "chip",
      "ref": "9B",
      "by": "tool",
      "score": 0.788
    },
    {
      "source": 1,
      "x": 1882,
      "y": 712,
      "width": 63,
      "height": 357,
      "kind": "chip",
      "ref": "5B",
      "by": "tool",
      "score": 0.773
    },
    {
      "source": 1,
      "x": 2475,
      "y": 243,
      "width": 63,
      "height": 356,
      "kind": "chip",
      "ref": "1A",
      "by": "tool",
      "score": 0.557
    },
    {
      "source": 1,
      "x": 1585,
      "y": 243,
      "width": 64,
      "height": 356,
      "kind": "chip",
      "ref": "1B",
      "by": "tool",
      "score": 0.512
    },
    {
      "source": 1,
      "x": 1883,
      "y": 243,
      "width": 63,
      "height": 356,
      "kind": "chip",
      "ref": "3B",
      "by": "tool",
      "score": 0.743
    },
    {
      "source": 1,
      "x": 2473,
      "y": 1183,
      "width": 63,
      "height": 355,
      "kind": "chip",
      "ref": "11A",
      "by": "tool",
      "score": 0.479
    },
    {
      "source": 1,
      "x": 2770,
      "y": 240,
      "width": 64,
      "height": 358,
      "kind": "chip",
      "ref": "3A",
      "by": "tool",
      "score": 0.754
    },
    {
      "source": 1,
      "x": 1584,
      "y": 713,
      "width": 64,
      "height": 356,
      "kind": "chip",
      "ref": "7B",
      "by": "tool",
      "score": 0.784
    },
    {
      "source": 1,
      "x": 2769,
      "y": 1184,
      "width": 62,
      "height": 354,
      "kind": "chip",
      "ref": "9A",
      "by": "tool",
      "score": 0.837
    },
    {
      "source": 1,
      "x": 1493,
      "y": 2150,
      "width": 92,
      "height": 184,
      "kind": "chip",
      "ref": "3E",
      "by": "tool",
      "score": 0.302
    },
    {
      "source": 1,
      "x": 3155,
      "y": 802,
      "width": 93,
      "height": 178,
      "kind": "chip",
      "ref": "3E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2769,
      "y": 711,
      "width": 64,
      "height": 358,
      "kind": "chip",
      "ref": "5A",
      "by": "tool",
      "score": 0.487
    },
    {
      "source": 1,
      "x": 2474,
      "y": 711,
      "width": 62,
      "height": 357,
      "kind": "chip",
      "ref": "7A",
      "by": "tool",
      "score": 0.728
    },
    {
      "source": 1,
      "x": 876,
      "y": 1652,
      "width": 63,
      "height": 121,
      "kind": "gate",
      "ref": "19A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.32
    },
    {
      "source": 1,
      "x": 878,
      "y": 1416,
      "width": 62,
      "height": 122,
      "kind": "gate",
      "ref": "19A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.355
    },
    {
      "source": 1,
      "x": 290,
      "y": 1416,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "ref": "15C",
      "gateKind": "not",
      "by": "tool",
      "score": 0.307
    },
    {
      "source": 1,
      "x": 290,
      "y": 1181,
      "width": 64,
      "height": 122,
      "kind": "gate",
      "ref": "15C",
      "gateKind": "not",
      "by": "tool",
      "score": 0.405
    },
    {
      "source": 1,
      "x": 3267,
      "y": 1212,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "ref": "5D",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.386
    },
    {
      "source": 1,
      "x": 3267,
      "y": 1330,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "5D",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.376
    },
    {
      "source": 1,
      "x": 3269,
      "y": 1096,
      "width": 61,
      "height": 61,
      "kind": "gate",
      "ref": "5D",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.389
    },
    {
      "source": 1,
      "x": 3268,
      "y": 1448,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "ref": "5D",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.379
    },
    {
      "source": 1,
      "x": 291,
      "y": 711,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "ref": "15B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.341
    },
    {
      "source": 1,
      "x": 291,
      "y": 946,
      "width": 62,
      "height": 122,
      "kind": "gate",
      "ref": "15B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.34
    },
    {
      "source": 1,
      "x": 1668,
      "y": 2284,
      "width": 54,
      "height": 62,
      "kind": "gate",
      "ref": "2D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.302
    },
    {
      "source": 1,
      "x": 2677,
      "y": 1741,
      "width": 52,
      "height": 62,
      "kind": "gate",
      "ref": "2D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.35
    },
    {
      "source": 1,
      "x": 2677,
      "y": 1653,
      "width": 50,
      "height": 60,
      "kind": "gate",
      "ref": "2D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.593
    },
    {
      "source": 1,
      "x": 1812,
      "y": 2302,
      "width": 60,
      "height": 60,
      "kind": "gate",
      "ref": "2D",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.319
    },
    {
      "source": 1,
      "x": 1524,
      "y": 1886,
      "width": 61,
      "height": 122,
      "kind": "gate",
      "ref": "7E",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.402
    },
    {
      "source": 1,
      "x": 1523,
      "y": 1652,
      "width": 63,
      "height": 121,
      "kind": "gate",
      "ref": "7E",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.323
    },
    {
      "source": 1,
      "x": 878,
      "y": 947,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "ref": "19B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.316
    },
    {
      "source": 1,
      "x": 878,
      "y": 1181,
      "width": 63,
      "height": 123,
      "kind": "gate",
      "ref": "19B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.374
    },
    {
      "source": 1,
      "x": 289,
      "y": 1651,
      "width": 63,
      "height": 121,
      "kind": "gate",
      "ref": "15E",
      "gateKind": "not",
      "by": "tool",
      "score": 0.407
    },
    {
      "source": 1,
      "x": 289,
      "y": 1884,
      "width": 62,
      "height": 123,
      "kind": "gate",
      "ref": "15E",
      "gateKind": "not",
      "by": "tool",
      "score": 0.384
    },
    {
      "source": 1,
      "x": 877,
      "y": 1885,
      "width": 62,
      "height": 122,
      "kind": "gate",
      "ref": "11E",
      "gateKind": "not",
      "by": "tool",
      "score": 0.521
    },
    {
      "source": 1,
      "x": 877,
      "y": 2121,
      "width": 61,
      "height": 122,
      "kind": "gate",
      "ref": "11E",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.343
    },
    {
      "source": 1,
      "x": 3266,
      "y": 1742,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "7C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.361
    },
    {
      "source": 1,
      "x": 1671,
      "y": 2138,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "7C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.448
    },
    {
      "source": 1,
      "x": 3149,
      "y": 1800,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "7C",
      "gate": 3,
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.312
    },
    {
      "source": 1,
      "x": 3150,
      "y": 1683,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "7C",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.624
    },
    {
      "source": 1,
      "x": 292,
      "y": 475,
      "width": 62,
      "height": 123,
      "kind": "gate",
      "ref": "15A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.567
    },
    {
      "source": 1,
      "x": 293,
      "y": 241,
      "width": 62,
      "height": 123,
      "kind": "gate",
      "ref": "15A",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.361
    },
    {
      "source": 1,
      "x": 879,
      "y": 242,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "ref": "19E",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.326
    },
    {
      "source": 1,
      "x": 289,
      "y": 2122,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "ref": "19E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2531,
      "y": 1799,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "3C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.43
    },
    {
      "source": 1,
      "x": 2679,
      "y": 1828,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "3C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.56
    },
    {
      "source": 1,
      "x": 1375,
      "y": 2212,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "3C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.564
    },
    {
      "source": 1,
      "x": 3383,
      "y": 919,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "ref": "3C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.573
    },
    {
      "source": 1,
      "x": 880,
      "y": 477,
      "width": 62,
      "height": 122,
      "kind": "gate",
      "ref": "19C",
      "gateKind": "not",
      "by": "tool",
      "score": 0.474
    },
    {
      "source": 1,
      "x": 879,
      "y": 713,
      "width": 63,
      "height": 120,
      "kind": "gate",
      "ref": "19C",
      "gateKind": "not",
      "by": "tool",
      "score": 0.436
    },
    {
      "source": 1,
      "x": 1999,
      "y": 1652,
      "width": 269,
      "height": 92,
      "kind": "chip",
      "ref": "1C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1997,
      "y": 1917,
      "width": 269,
      "height": 92,
      "kind": "chip",
      "ref": "5C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1999,
      "y": 2182,
      "width": 268,
      "height": 92,
      "kind": "chip",
      "ref": "9C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1110,
      "y": 1887,
      "width": 64,
      "height": 120,
      "kind": "gate",
      "ref": "9E",
      "gateKind": "not",
      "by": "tool",
      "score": 0.401
    },
    {
      "source": 1,
      "x": 1110,
      "y": 2122,
      "width": 63,
      "height": 121,
      "kind": "gate",
      "ref": "9E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 526,
      "y": 476,
      "width": 64,
      "height": 122,
      "kind": "gate",
      "ref": "13A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.414
    },
    {
      "source": 1,
      "x": 527,
      "y": 242,
      "width": 63,
      "height": 121,
      "kind": "gate",
      "ref": "13A",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.307
    },
    {
      "source": 1,
      "x": 526,
      "y": 1416,
      "width": 61,
      "height": 121,
      "kind": "gate",
      "ref": "13C",
      "gateKind": "not",
      "by": "tool",
      "score": 0.452
    },
    {
      "source": 1,
      "x": 526,
      "y": 1180,
      "width": 61,
      "height": 123,
      "kind": "gate",
      "ref": "13C",
      "gateKind": "not",
      "by": "tool",
      "score": 0.384
    },
    {
      "source": 1,
      "x": 1114,
      "y": 712,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "ref": "17C",
      "gateKind": "not",
      "by": "tool",
      "score": 0.522
    },
    {
      "source": 1,
      "x": 1116,
      "y": 477,
      "width": 61,
      "height": 122,
      "kind": "gate",
      "ref": "17C",
      "gateKind": "not",
      "by": "tool",
      "score": 0.441
    },
    {
      "source": 1,
      "x": 1114,
      "y": 1183,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "ref": "17B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.336
    },
    {
      "source": 1,
      "x": 1113,
      "y": 947,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "ref": "17B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.397
    },
    {
      "source": 1,
      "x": 524,
      "y": 1653,
      "width": 63,
      "height": 119,
      "kind": "gate",
      "ref": "13E",
      "gateKind": "not",
      "by": "tool",
      "score": 0.419
    },
    {
      "source": 1,
      "x": 524,
      "y": 1884,
      "width": 62,
      "height": 122,
      "kind": "gate",
      "ref": "13E",
      "gateKind": "not",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 526,
      "y": 711,
      "width": 62,
      "height": 122,
      "kind": "gate",
      "ref": "13B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.395
    },
    {
      "source": 1,
      "x": 525,
      "y": 947,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "ref": "13B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.399
    },
    {
      "source": 1,
      "x": 1113,
      "y": 1418,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "ref": "17A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.37
    },
    {
      "source": 1,
      "x": 1112,
      "y": 1653,
      "width": 62,
      "height": 120,
      "kind": "gate",
      "ref": "17A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 525,
      "y": 2121,
      "width": 61,
      "height": 122,
      "kind": "gate",
      "ref": "17E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1116,
      "y": 241,
      "width": 61,
      "height": 123,
      "kind": "gate",
      "ref": "17E",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 97,
        "sheetNumber": "2A81",
        "revision": "1081/III",
        "title": "MPM DATA LINE-DRIVER",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322162-3.jpg",
        "catalogueFile": "322162/322162-Component Side - PCB Version I.jpg",
        "side": "component",
        "version": "I",
        "caption": "Component side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322162-4.jpg",
        "catalogueFile": "322162/322162-Solder Side - PCB Version I.jpg",
        "side": "solder",
        "version": "I",
        "caption": "Solder side, PCB version I"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322162-5.jpg",
        "catalogueFile": "322162/322162-Component Side - PCB Version II.jpg",
        "side": "component",
        "version": "II",
        "caption": "Component side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322162-6.jpg",
        "catalogueFile": "322162/322162-Solder Side - PCB Version II.jpg",
        "side": "solder",
        "version": "II",
        "caption": "Solder side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322162-1.jpg",
        "catalogueFile": "322162/322162-Component Side - PCB Version III.jpg",
        "side": "component",
        "version": "III",
        "caption": "Component side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322162-2.jpg",
        "catalogueFile": "322162/322162-Solder Side - PCB Version III.jpg",
        "side": "solder",
        "version": "III",
        "caption": "Solder side, PCB version III"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322162.html",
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
      "x": 1584,
      "y": 1183,
      "width": 63,
      "height": 355,
      "kind": "chip",
      "code": "11B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.795,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8097 written at its foot",
      "found": {
        "x": 1584,
        "y": 1132,
        "width": 71,
        "height": 412
      }
    },
    {
      "source": 1,
      "x": 1881,
      "y": 1185,
      "width": 62,
      "height": 353,
      "kind": "chip",
      "code": "9B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.788,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8097 written at its foot",
      "found": {
        "x": 1878,
        "y": 1146,
        "width": 72,
        "height": 385
      }
    },
    {
      "source": 1,
      "x": 1882,
      "y": 712,
      "width": 63,
      "height": 357,
      "kind": "chip",
      "code": "5B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.773,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8097 written at its foot",
      "found": {
        "x": 1879,
        "y": 718,
        "width": 69,
        "height": 305
      }
    },
    {
      "source": 1,
      "x": 2475,
      "y": 243,
      "width": 63,
      "height": 356,
      "kind": "chip",
      "code": "1A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.557,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8097 written at its foot",
      "found": {
        "x": 2476,
        "y": 264,
        "width": 67,
        "height": 283
      }
    },
    {
      "source": 1,
      "x": 1585,
      "y": 243,
      "width": 64,
      "height": 356,
      "kind": "chip",
      "code": "1B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.512,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8097 written at its foot",
      "found": {
        "x": 1585,
        "y": 270,
        "width": 67,
        "height": 281
      }
    },
    {
      "source": 1,
      "x": 1883,
      "y": 243,
      "width": 63,
      "height": 356,
      "kind": "chip",
      "code": "3B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.743,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8097 written at its foot",
      "found": {
        "x": 1882,
        "y": 265,
        "width": 63,
        "height": 282
      }
    },
    {
      "source": 1,
      "x": 2473,
      "y": 1183,
      "width": 63,
      "height": 355,
      "kind": "chip",
      "code": "11A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.479,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8097 written at its foot",
      "found": {
        "x": 2467,
        "y": 1204,
        "width": 78,
        "height": 221
      }
    },
    {
      "source": 1,
      "x": 2770,
      "y": 240,
      "width": 64,
      "height": 358,
      "kind": "chip",
      "code": "3A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.754,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8097 written at its foot",
      "found": {
        "x": 2773,
        "y": 257,
        "width": 59,
        "height": 289
      }
    },
    {
      "source": 1,
      "x": 1584,
      "y": 713,
      "width": 64,
      "height": 356,
      "kind": "chip",
      "code": "7B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.784,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8097 written at its foot",
      "found": {
        "x": 1584,
        "y": 751,
        "width": 68,
        "height": 237
      }
    },
    {
      "source": 1,
      "x": 2769,
      "y": 1184,
      "width": 62,
      "height": 354,
      "kind": "chip",
      "code": "9A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.837,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8097 written at its foot",
      "found": {
        "x": 2775,
        "y": 1200,
        "width": 54,
        "height": 291
      }
    },
    {
      "source": 1,
      "x": 1493,
      "y": 2150,
      "width": 92,
      "height": 184,
      "kind": "chip",
      "code": "3E",
      "type": "74S74",
      "readBy": "a person, 2026-12-24",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a dual flip-flop, 74S74 written in the box",
      "found": {
        "x": 1499,
        "y": 2151,
        "width": 84,
        "height": 183
      }
    },
    {
      "source": 1,
      "x": 2769,
      "y": 711,
      "width": 64,
      "height": 358,
      "kind": "chip",
      "code": "5A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.487,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8097 written at its foot",
      "found": {
        "x": 2770,
        "y": 736,
        "width": 69,
        "height": 212
      }
    },
    {
      "source": 1,
      "x": 1109,
      "y": 680,
      "width": 74,
      "height": 195,
      "kind": "chip",
      "code": "17C",
      "type": "7417",
      "score": 0.478,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "line receiver half 17C found as a chip; the halves of line drivers and receivers are boxed as gates and it has its own gate box"
    },
    {
      "source": 1,
      "x": 2474,
      "y": 711,
      "width": 62,
      "height": 357,
      "kind": "chip",
      "code": "7A",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.728,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8097 written at its foot",
      "found": {
        "x": 2479,
        "y": 758,
        "width": 60,
        "height": 232
      }
    },
    {
      "source": 1,
      "x": 524,
      "y": 692,
      "width": 66,
      "height": 172,
      "kind": "chip",
      "code": "13B",
      "score": 0.416,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "line receiver half 13B found as a chip; the halves of line drivers and receivers are boxed as gates and it has its own gate box"
    },
    {
      "source": 1,
      "x": 1111,
      "y": 471,
      "width": 71,
      "height": 140,
      "kind": "chip",
      "code": "7C",
      "score": 0.491,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "line receiver half 17C found as a chip; the halves of line drivers and receivers are boxed as gates and it has its own gate box"
    },
    {
      "source": 1,
      "x": 522,
      "y": 1173,
      "width": 65,
      "height": 143,
      "kind": "chip",
      "code": "3C",
      "type": "7413",
      "score": 0.371,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "line receiver half 13C found as a chip; the halves of line drivers and receivers are boxed as gates and it has its own gate box"
    },
    {
      "source": 1,
      "x": 524,
      "y": 1411,
      "width": 60,
      "height": 141,
      "kind": "chip",
      "code": "13C",
      "score": 0.36,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "line receiver half 13C found as a chip; the halves of line drivers and receivers are boxed as gates and it has its own gate box"
    },
    {
      "source": 1,
      "x": 521,
      "y": 1888,
      "width": 65,
      "height": 123,
      "kind": "chip",
      "code": "3E",
      "score": 0.393,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "line receiver half 13E found as a chip; the halves of line drivers and receivers are boxed as gates and it has its own gate box"
    },
    {
      "source": 1,
      "x": 1112,
      "y": 951,
      "width": 66,
      "height": 116,
      "kind": "chip",
      "code": "17B",
      "score": 0.527,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "line receiver half 17B found as a chip; the halves of line drivers and receivers are boxed as gates and it has its own gate box"
    },
    {
      "source": 1,
      "x": 1114,
      "y": 1186,
      "width": 64,
      "height": 119,
      "kind": "chip",
      "code": "17B",
      "score": 0.571,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "line receiver half 17B found as a chip; the halves of line drivers and receivers are boxed as gates and it has its own gate box"
    },
    {
      "source": 1,
      "x": 1104,
      "y": 2140,
      "width": 75,
      "height": 101,
      "kind": "chip",
      "code": "9E",
      "type": "8820",
      "score": 0.345,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "line receiver half 9E found as a chip; the halves of line drivers and receivers are boxed as gates and it has its own gate box"
    },
    {
      "source": 1,
      "x": 524,
      "y": 2135,
      "width": 59,
      "height": 101,
      "kind": "chip",
      "code": "17E",
      "type": "8820",
      "score": 0.398,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "line receiver half 17E found as a chip; the halves of line drivers and receivers are boxed as gates and it has its own gate box"
    },
    {
      "source": 1,
      "x": 1118,
      "y": 276,
      "width": 57,
      "height": 66,
      "kind": "chip",
      "code": "7E",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "line receiver half 17E found as a chip; the halves of line drivers and receivers are boxed as gates and it has its own gate box"
    },
    {
      "source": 1,
      "x": 1116,
      "y": 1677,
      "width": 50,
      "height": 73,
      "kind": "chip",
      "code": "7A",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of line receiver 17A found as a chip; the whole half has its own gate box"
    },
    {
      "source": 1,
      "x": 533,
      "y": 976,
      "width": 49,
      "height": 66,
      "kind": "chip",
      "code": "3B",
      "score": 0.387,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of line receiver 13B found as a chip; the whole half has its own gate box"
    },
    {
      "source": 1,
      "x": 533,
      "y": 271,
      "width": 50,
      "height": 60,
      "kind": "chip",
      "code": "13A",
      "type": "7413",
      "score": 0.313,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of line receiver 13A found as a chip; the whole half has its own gate box"
    },
    {
      "source": 1,
      "x": 531,
      "y": 1684,
      "width": 46,
      "height": 57,
      "kind": "chip",
      "code": "3E",
      "type": "7413",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of line receiver 13E found as a chip; the whole half has its own gate box"
    },
    {
      "source": 1,
      "x": 1120,
      "y": 1450,
      "width": 45,
      "height": 54,
      "kind": "chip",
      "code": "17A",
      "score": 0.572,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of line receiver 17A found as a chip; the whole half has its own gate box"
    },
    {
      "source": 1,
      "x": 3156,
      "y": 803,
      "width": 93,
      "height": 191,
      "kind": "gate",
      "gate": "other",
      "code": "3E",
      "type": "74S74",
      "readBy": "carried from chip box 11 at 3E, settled by a person",
      "score": 0.565,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "flip-flop half 3E found as a gate; it has its own chip box"
    },
    {
      "source": 1,
      "x": 1495,
      "y": 2159,
      "width": 86,
      "height": 191,
      "kind": "gate",
      "gate": "other",
      "code": "3E",
      "type": "74S74",
      "readBy": "carried from chip box 11 at 3E, settled by a person",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "flip-flop half 3E found as a gate; it has its own chip box"
    },
    {
      "source": 1,
      "x": 2475,
      "y": 331,
      "width": 68,
      "height": 118,
      "kind": "gate",
      "gate": "buffer",
      "code": "1A",
      "type": "8097",
      "readBy": "carried from chip box 4 at 1A, settled by a person",
      "score": 0.333,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of bus driver 1A found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 876,
      "y": 1652,
      "width": 63,
      "height": 121,
      "kind": "gate",
      "gate": "not",
      "code": "19A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.32,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with two diagonals, plus and minus outputs); 8831 is written above the top and bottom driver of each column; type from the parts list (10 pk 8831: 15A, 15B, 15C, 15E, 19E, 19C, 19B, 19A, 11E, 7E)",
      "found": {
        "x": 865,
        "y": 1702,
        "width": 81,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 543,
      "y": 1453,
      "width": 54,
      "height": 105,
      "kind": "gate",
      "gate": "not",
      "code": "13C",
      "score": 0.354,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of line receiver 13C found as a gate; the whole half has its own gate box"
    },
    {
      "source": 1,
      "x": 290,
      "y": 1416,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "gate": "not",
      "code": "15C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with two diagonals, plus and minus outputs); 8831 is written above the top and bottom driver of each column; type from the parts list (10 pk 8831: 15A, 15B, 15C, 15E, 19E, 19C, 19B, 19A, 11E, 7E)",
      "found": {
        "x": 284,
        "y": 1474,
        "width": 67,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 3267,
      "y": 1212,
      "width": 63,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "5D",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.386,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate (box with an X half and a triangle half); type from the parts list (1 pk 7432)",
      "found": {
        "x": 3268,
        "y": 1211,
        "width": 67,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 291,
      "y": 711,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "15B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.341,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with two diagonals, plus and minus outputs); 8831 is written above the top and bottom driver of each column; type from the parts list (10 pk 8831: 15A, 15B, 15C, 15E, 19E, 19C, 19B, 19A, 11E, 7E)",
      "found": {
        "x": 285,
        "y": 771,
        "width": 66,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1110,
      "y": 1887,
      "width": 64,
      "height": 120,
      "kind": "gate",
      "gate": "not",
      "code": "9E",
      "score": 0.401,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (box with two diagonals); 8820A is written above the top and bottom receiver of each column; type from the parts list (9 pk 8820A: 13A, 13B, 13C, 13E, 17E, 17C, 17B, 17A, 9E); the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 1112,
        "y": 1886,
        "width": 67,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 526,
      "y": 476,
      "width": 64,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "13A",
      "score": 0.414,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (box with two diagonals); 8820A is written above the top and bottom receiver of each column; type from the parts list (9 pk 8820A: 13A, 13B, 13C, 13E, 17E, 17C, 17B, 17A, 9E); the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 531,
        "y": 466,
        "width": 53,
        "height": 80
      }
    },
    {
      "source": 1,
      "x": 526,
      "y": 1416,
      "width": 61,
      "height": 121,
      "kind": "gate",
      "gate": "not",
      "code": "13C",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (box with two diagonals); 8820A is written above the top and bottom receiver of each column; type from the parts list (9 pk 8820A: 13A, 13B, 13C, 13E, 17E, 17C, 17B, 17A, 9E); the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 527,
        "y": 1411,
        "width": 60,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 3267,
      "y": 1330,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "or",
      "code": "5D",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.376,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate (box with an X half and a triangle half); type from the parts list (1 pk 7432)",
      "found": {
        "x": 3269,
        "y": 1329,
        "width": 64,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1114,
      "y": 712,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "17C",
      "score": 0.522,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (box with two diagonals); 8820A is written above the top and bottom receiver of each column; type from the parts list (9 pk 8820A: 13A, 13B, 13C, 13E, 17E, 17C, 17B, 17A, 9E); the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 1116,
        "y": 708,
        "width": 59,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 1114,
      "y": 1183,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "gate": "not",
      "code": "17B",
      "score": 0.336,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (box with two diagonals); 8820A is written above the top and bottom receiver of each column; type from the parts list (9 pk 8820A: 13A, 13B, 13C, 13E, 17E, 17C, 17B, 17A, 9E); the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 1117,
        "y": 1177,
        "width": 58,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 1589,
      "y": 299,
      "width": 63,
      "height": 62,
      "kind": "gate",
      "gate": "buffer",
      "code": "1B",
      "type": "8097",
      "readBy": "carried from chip box 5 at 1B, settled by a person",
      "score": 0.41,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of bus driver 1B found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 3269,
      "y": 1096,
      "width": 61,
      "height": 61,
      "kind": "gate",
      "gate": "or",
      "code": "5D",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.389,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate (box with an X half and a triangle half); type from the parts list (1 pk 7432)",
      "found": {
        "x": 3270,
        "y": 1095,
        "width": 64,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 3268,
      "y": 1448,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "gate": "or",
      "code": "5D",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.379,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate (box with an X half and a triangle half); type from the parts list (1 pk 7432)",
      "found": {
        "x": 3271,
        "y": 1447,
        "width": 61,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2482,
      "y": 299,
      "width": 61,
      "height": 61,
      "kind": "gate",
      "gate": "buffer",
      "code": "1A",
      "type": "8097",
      "readBy": "carried from chip box 4 at 1A, settled by a person",
      "score": 0.568,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of bus driver 1A found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 1590,
      "y": 1239,
      "width": 60,
      "height": 62,
      "kind": "gate",
      "gate": "buffer",
      "code": "11B",
      "type": "8097",
      "readBy": "carried from chip box 1 at 11B, settled by a person",
      "score": 0.481,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of bus driver 11B found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 1668,
      "y": 2284,
      "width": 54,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed driver gate with the code inside; type from the parts list: 5D is drawn as the OR gate (7432), which leaves the 1 pk 7437 NAND buffer for 2D; the pins fit",
      "found": {
        "x": 1666,
        "y": 2280,
        "width": 54,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 2677,
      "y": 1741,
      "width": 52,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.35,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed driver gate with the code inside; type from the parts list: 5D is drawn as the OR gate (7432), which leaves the 1 pk 7437 NAND buffer for 2D; the pins fit",
      "found": {
        "x": 2674,
        "y": 1738,
        "width": 56,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 524,
      "y": 1653,
      "width": 63,
      "height": 119,
      "kind": "gate",
      "gate": "not",
      "code": "13E",
      "readBy": "a person, 2026-12-24",
      "score": 0.419,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (box with two diagonals); 8820A is written above the top and bottom receiver of each column; type from the parts list (9 pk 8820A: 13A, 13B, 13C, 13E, 17E, 17C, 17B, 17A, 9E); the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 527,
        "y": 1645,
        "width": 54,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1116,
      "y": 477,
      "width": 61,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "17C",
      "readBy": "a person, 2026-12-24",
      "score": 0.441,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (box with two diagonals); 8820A is written above the top and bottom receiver of each column; type from the parts list (9 pk 8820A: 13A, 13B, 13C, 13E, 17E, 17C, 17B, 17A, 9E); the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 1119,
        "y": 472,
        "width": 53,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 878,
      "y": 1416,
      "width": 62,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "19A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.355,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with two diagonals, plus and minus outputs); 8831 is written above the top and bottom driver of each column; type from the parts list (10 pk 8831: 15A, 15B, 15C, 15E, 19E, 19C, 19B, 19A, 11E, 7E)",
      "found": {
        "x": 875,
        "y": 1477,
        "width": 53,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2477,
      "y": 1241,
      "width": 63,
      "height": 56,
      "kind": "gate",
      "gate": "buffer",
      "code": "1A",
      "type": "8097",
      "readBy": "carried from chip box 4 at 1A, settled by a person",
      "score": 0.601,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of bus driver 11A found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 1113,
      "y": 947,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "17B",
      "score": 0.397,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (box with two diagonals); 8820A is written above the top and bottom receiver of each column; type from the parts list (9 pk 8820A: 13A, 13B, 13C, 13E, 17E, 17C, 17B, 17A, 9E); the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 1120,
        "y": 945,
        "width": 52,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 526,
      "y": 711,
      "width": 62,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "13B",
      "score": 0.395,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (box with two diagonals); 8820A is written above the top and bottom receiver of each column; type from the parts list (9 pk 8820A: 13A, 13B, 13C, 13E, 17E, 17C, 17B, 17A, 9E); the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 531,
        "y": 710,
        "width": 53,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1113,
      "y": 1418,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "gate": "not",
      "code": "17A",
      "score": 0.37,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (box with two diagonals); 8820A is written above the top and bottom receiver of each column; type from the parts list (9 pk 8820A: 13A, 13B, 13C, 13E, 17E, 17C, 17B, 17A, 9E); the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 1119,
        "y": 1418,
        "width": 52,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1589,
      "y": 773,
      "width": 58,
      "height": 57,
      "kind": "gate",
      "gate": "buffer",
      "code": "7B",
      "type": "8097",
      "readBy": "carried from chip box 9 at 7B, settled by a person",
      "score": 0.466,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of bus driver 7B found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 526,
      "y": 1180,
      "width": 61,
      "height": 123,
      "kind": "gate",
      "gate": "not",
      "code": "13C",
      "readBy": "a person, 2026-12-24",
      "score": 0.384,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (box with two diagonals); 8820A is written above the top and bottom receiver of each column; type from the parts list (9 pk 8820A: 13A, 13B, 13C, 13E, 17E, 17C, 17B, 17A, 9E); the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 531,
        "y": 1183,
        "width": 53,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 524,
      "y": 1884,
      "width": 62,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "13E",
      "readBy": "a person, 2026-12-24",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (box with two diagonals); 8820A is written above the top and bottom receiver of each column; type from the parts list (9 pk 8820A: 13A, 13B, 13C, 13E, 17E, 17C, 17B, 17A, 9E); the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 531,
        "y": 1887,
        "width": 52,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1524,
      "y": 1886,
      "width": 61,
      "height": 122,
      "kind": "gate",
      "gate": "buffer",
      "code": "7E",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with two diagonals, plus and minus outputs); 8831 is written above the top and bottom driver of each column; type from the parts list (10 pk 8831: 15A, 15B, 15C, 15E, 19E, 19C, 19B, 19A, 11E, 7E)",
      "found": {
        "x": 1519,
        "y": 1956,
        "width": 62,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 525,
      "y": 947,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "13B",
      "readBy": "a person, 2026-12-24",
      "score": 0.399,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (box with two diagonals); 8820A is written above the top and bottom receiver of each column; type from the parts list (9 pk 8820A: 13A, 13B, 13C, 13E, 17E, 17C, 17B, 17A, 9E); the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 534,
        "y": 945,
        "width": 46,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2477,
      "y": 776,
      "width": 58,
      "height": 51,
      "kind": "gate",
      "gate": "buffer",
      "code": "7A",
      "type": "8097",
      "readBy": "carried from chip box 14 at 7A, settled by a person",
      "score": 0.51,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of bus driver 7A found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 1112,
      "y": 1653,
      "width": 62,
      "height": 120,
      "kind": "gate",
      "gate": "not",
      "code": "17A",
      "readBy": "a person, 2026-12-24",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (box with two diagonals); 8820A is written above the top and bottom receiver of each column; type from the parts list (9 pk 8820A: 13A, 13B, 13C, 13E, 17E, 17C, 17B, 17A, 9E); the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 1120,
        "y": 1658,
        "width": 51,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1523,
      "y": 1652,
      "width": 63,
      "height": 121,
      "kind": "gate",
      "gate": "buffer",
      "code": "7E",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with two diagonals, plus and minus outputs); 8831 is written above the top and bottom driver of each column; type from the parts list (10 pk 8831: 15A, 15B, 15C, 15E, 19E, 19C, 19B, 19A, 11E, 7E); 8831 written above",
      "found": {
        "x": 1521,
        "y": 1720,
        "width": 57,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 2677,
      "y": 1653,
      "width": 50,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "2D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.593,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed driver gate with the code inside; type from the parts list: 5D is drawn as the OR gate (7432), which leaves the 1 pk 7437 NAND buffer for 2D; the pins fit",
      "found": {
        "x": 2677,
        "y": 1662,
        "width": 50,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 878,
      "y": 947,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "19B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.316,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with two diagonals, plus and minus outputs); 8831 is written above the top and bottom driver of each column; type from the parts list (10 pk 8831: 15A, 15B, 15C, 15E, 19E, 19C, 19B, 19A, 11E, 7E)",
      "found": {
        "x": 883,
        "y": 953,
        "width": 54,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 289,
      "y": 1651,
      "width": 63,
      "height": 121,
      "kind": "gate",
      "gate": "not",
      "code": "15E",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.407,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with two diagonals, plus and minus outputs); 8831 is written above the top and bottom driver of each column; type from the parts list (10 pk 8831: 15A, 15B, 15C, 15E, 19E, 19C, 19B, 19A, 11E, 7E)",
      "found": {
        "x": 288,
        "y": 1661,
        "width": 52,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1812,
      "y": 2302,
      "width": 60,
      "height": 60,
      "kind": "gate",
      "gate": "and",
      "code": "2D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.319,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed driver gate with the code inside; type from the parts list: 5D is drawn as the OR gate (7432), which leaves the 1 pk 7437 NAND buffer for 2D; the pins fit",
      "found": {
        "x": 1818,
        "y": 2306,
        "width": 54,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 877,
      "y": 1662,
      "width": 51,
      "height": 48,
      "kind": "gate",
      "gate": "not",
      "code": "19A",
      "score": 0.431,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of line driver 19A found as a gate; the whole half has its own gate box"
    },
    {
      "source": 1,
      "x": 877,
      "y": 1885,
      "width": 62,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "11E",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.521,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with two diagonals, plus and minus outputs); 8831 is written above the top and bottom driver of each column; type from the parts list (10 pk 8831: 15A, 15B, 15C, 15E, 19E, 19C, 19B, 19A, 11E, 7E)",
      "found": {
        "x": 878,
        "y": 1893,
        "width": 48,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 3266,
      "y": 1742,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "7C",
      "type": "74S02",
      "readBy": "a person, 2026-12-24",
      "score": 0.361,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate with S for Schottky drawn below; type from the parts list (1 pk 74S02)",
      "found": {
        "x": 3255,
        "y": 1736,
        "width": 40,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 292,
      "y": 475,
      "width": 62,
      "height": 123,
      "kind": "gate",
      "gate": "not",
      "code": "15A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.567,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with two diagonals, plus and minus outputs); 8831 is written above the top and bottom driver of each column; type from the parts list (10 pk 8831: 15A, 15B, 15C, 15E, 19E, 19C, 19B, 19A, 11E, 7E)",
      "found": {
        "x": 294,
        "y": 487,
        "width": 48,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 878,
      "y": 1181,
      "width": 63,
      "height": 123,
      "kind": "gate",
      "gate": "not",
      "code": "19B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.374,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with two diagonals, plus and minus outputs); 8831 is written above the top and bottom driver of each column; type from the parts list (10 pk 8831: 15A, 15B, 15C, 15E, 19E, 19C, 19B, 19A, 11E, 7E)",
      "found": {
        "x": 879,
        "y": 1190,
        "width": 46,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 1671,
      "y": 2138,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nor",
      "code": "7C",
      "type": "74S02",
      "readBy": "a person, 2026-12-24",
      "score": 0.448,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate with S for Schottky drawn below; type from the parts list (1 pk 74S02)",
      "found": {
        "x": 1670,
        "y": 2140,
        "width": 37,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 879,
      "y": 1427,
      "width": 45,
      "height": 46,
      "kind": "gate",
      "gate": "not",
      "code": "9A",
      "type": "8097",
      "readBy": "carried from chip box 10 at 9A, settled by a person",
      "score": 0.525,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of line driver 19A found as a gate; the whole half has its own gate box"
    },
    {
      "source": 1,
      "x": 879,
      "y": 242,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "gate": "buffer",
      "code": "19E",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with two diagonals, plus and minus outputs); 8831 is written above the top and bottom driver of each column; type from the parts list (10 pk 8831: 15A, 15B, 15C, 15E, 19E, 19C, 19B, 19A, 11E, 7E)",
      "found": {
        "x": 881,
        "y": 257,
        "width": 49,
        "height": 42
      }
    },
    {
      "source": 1,
      "x": 2531,
      "y": 1799,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.43,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 7414, the only inverter pack)",
      "found": {
        "x": 2533,
        "y": 1800,
        "width": 34,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 289,
      "y": 1884,
      "width": 62,
      "height": 123,
      "kind": "gate",
      "gate": "not",
      "code": "15E",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.384,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with two diagonals, plus and minus outputs); 8831 is written above the top and bottom driver of each column; type from the parts list (10 pk 8831: 15A, 15B, 15C, 15E, 19E, 19C, 19B, 19A, 11E, 7E)",
      "found": {
        "x": 292,
        "y": 1896,
        "width": 43,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 3149,
      "y": 1800,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "7C",
      "type": "74S02",
      "readBy": "a person, 2026-12-24",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate with S for Schottky drawn below; type from the parts list (1 pk 74S02)",
      "found": {
        "x": 3124,
        "y": 1815,
        "width": 43,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 2679,
      "y": 1828,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.56,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 7414, the only inverter pack)",
      "found": {
        "x": 2681,
        "y": 1833,
        "width": 34,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 877,
      "y": 2121,
      "width": 61,
      "height": 122,
      "kind": "gate",
      "gate": "buffer",
      "code": "11E",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with two diagonals, plus and minus outputs); 8831 is written above the top and bottom driver of each column; type from the parts list (10 pk 8831: 15A, 15B, 15C, 15E, 19E, 19C, 19B, 19A, 11E, 7E)",
      "found": {
        "x": 875,
        "y": 2197,
        "width": 55,
        "height": 35
      }
    },
    {
      "source": 1,
      "x": 3150,
      "y": 1683,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "7C",
      "type": "74S02",
      "readBy": "a person, 2026-12-24",
      "score": 0.624,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate with S for Schottky drawn below; type from the parts list (1 pk 74S02)",
      "found": {
        "x": 3151,
        "y": 1682,
        "width": 30,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 291,
      "y": 946,
      "width": 62,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "15B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.34,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with two diagonals, plus and minus outputs); 8831 is written above the top and bottom driver of each column; type from the parts list (10 pk 8831: 15A, 15B, 15C, 15E, 19E, 19C, 19B, 19A, 11E, 7E)",
      "found": {
        "x": 294,
        "y": 955,
        "width": 40,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 290,
      "y": 1181,
      "width": 64,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "15C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.405,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with two diagonals, plus and minus outputs); 8831 is written above the top and bottom driver of each column; type from the parts list (10 pk 8831: 15A, 15B, 15C, 15E, 19E, 19C, 19B, 19A, 11E, 7E)",
      "found": {
        "x": 293,
        "y": 1192,
        "width": 42,
        "height": 44
      }
    },
    {
      "source": 1,
      "x": 1375,
      "y": 2212,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.564,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 7414, the only inverter pack)",
      "found": {
        "x": 1378,
        "y": 2215,
        "width": 33,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 294,
      "y": 721,
      "width": 39,
      "height": 44,
      "kind": "gate",
      "gate": "not",
      "code": "15B",
      "score": 0.4,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of line driver 15B found as a gate; the whole half has its own gate box"
    },
    {
      "source": 1,
      "x": 880,
      "y": 477,
      "width": 62,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "19C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.474,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with two diagonals, plus and minus outputs); 8831 is written above the top and bottom driver of each column; type from the parts list (10 pk 8831: 15A, 15B, 15C, 15E, 19E, 19C, 19B, 19A, 11E, 7E)",
      "found": {
        "x": 883,
        "y": 489,
        "width": 39,
        "height": 42
      }
    },
    {
      "source": 1,
      "x": 879,
      "y": 713,
      "width": 63,
      "height": 120,
      "kind": "gate",
      "gate": "not",
      "code": "19C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.436,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with two diagonals, plus and minus outputs); 8831 is written above the top and bottom driver of each column; type from the parts list (10 pk 8831: 15A, 15B, 15C, 15E, 19E, 19C, 19B, 19A, 11E, 7E)",
      "found": {
        "x": 882,
        "y": 722,
        "width": 39,
        "height": 42
      }
    },
    {
      "source": 1,
      "x": 3383,
      "y": 919,
      "width": 30,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7414",
      "readBy": "a person, 2026-12-24",
      "score": 0.573,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (1 pk 7414, the only inverter pack)",
      "found": {
        "x": 3386,
        "y": 925,
        "width": 32,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 293,
      "y": 241,
      "width": 62,
      "height": 123,
      "kind": "gate",
      "gate": "buffer",
      "code": "15A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.361,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with two diagonals, plus and minus outputs); 8831 is written above the top and bottom driver of each column; type from the parts list (10 pk 8831: 15A, 15B, 15C, 15E, 19E, 19C, 19B, 19A, 11E, 7E)",
      "found": {
        "x": 294,
        "y": 250,
        "width": 40,
        "height": 38
      }
    },
    {
      "source": 1,
      "x": 527,
      "y": 242,
      "width": 63,
      "height": 121,
      "kind": "gate",
      "gate": "buffer",
      "code": "13A",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver (box with two diagonals); 8820A is written above the top and bottom receiver of each column; type from the parts list (9 pk 8820A: 13A, 13B, 13C, 13E, 17E, 17C, 17B, 17A, 9E); the catalogue has no 8820A file, type left empty",
      "found": {
        "x": 528,
        "y": 248,
        "width": 36,
        "height": 42
      }
    },
    {
      "source": 1,
      "x": 905,
      "y": 1013,
      "width": 34,
      "height": 41,
      "kind": "gate",
      "gate": "not",
      "code": "19B",
      "score": 0.375,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of line driver 19B found as a gate; the whole half has its own gate box"
    },
    {
      "source": 1,
      "x": 293,
      "y": 1428,
      "width": 34,
      "height": 37,
      "kind": "gate",
      "gate": "not",
      "score": 0.424,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of line driver 15C found as a gate; the whole half has its own gate box"
    },
    {
      "source": 1,
      "x": 878,
      "y": 2133,
      "width": 39,
      "height": 32,
      "kind": "gate",
      "gate": "not",
      "score": 0.377,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of line driver 11E found as a gate; the whole half has its own gate box"
    },
    {
      "source": 1,
      "x": 1528,
      "y": 1896,
      "width": 34,
      "height": 35,
      "kind": "gate",
      "gate": "not",
      "code": "7E",
      "score": 0.353,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of line driver 7E found as a gate; the whole half has its own gate box"
    },
    {
      "source": 1,
      "x": 1528,
      "y": 1663,
      "width": 28,
      "height": 29,
      "kind": "gate",
      "gate": "not",
      "code": "7E",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of line driver 7E found as a gate; the whole half has its own gate box"
    },
    {
      "source": 1,
      "x": 1999,
      "y": 1652,
      "width": 269,
      "height": 92,
      "kind": "chip",
      "code": "1C",
      "type": "8553",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "DM8553 written in the box"
    },
    {
      "source": 1,
      "x": 1997,
      "y": 1917,
      "width": 269,
      "height": 92,
      "kind": "chip",
      "code": "5C",
      "type": "8553",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "DM8553 written in the box"
    },
    {
      "source": 1,
      "x": 1999,
      "y": 2182,
      "width": 268,
      "height": 92,
      "kind": "chip",
      "code": "9C",
      "type": "8553",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "DM8553 written in the box"
    },
    {
      "source": 1,
      "x": 3155,
      "y": 802,
      "width": 93,
      "height": 178,
      "kind": "chip",
      "code": "3E",
      "type": "74S74",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual flip-flop, 74S74 written in the box"
    },
    {
      "source": 1,
      "x": 289,
      "y": 2122,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "code": "19E",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver (box with two diagonals, plus and minus outputs); 8831 is written above the top and bottom driver of each column; type from the parts list (10 pk 8831: 15A, 15B, 15C, 15E, 19E, 19C, 19B, 19A, 11E, 7E)"
    },
    {
      "source": 1,
      "x": 525,
      "y": 2121,
      "width": 61,
      "height": 122,
      "kind": "gate",
      "code": "17E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line receiver (box with two diagonals); 8820A is written above the top and bottom receiver of each column; type from the parts list (9 pk 8820A: 13A, 13B, 13C, 13E, 17E, 17C, 17B, 17A, 9E); the catalogue has no 8820A file, type left empty"
    },
    {
      "source": 1,
      "x": 1116,
      "y": 241,
      "width": 61,
      "height": 123,
      "kind": "gate",
      "code": "17E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line receiver (box with two diagonals); 8820A is written above the top and bottom receiver of each column; type from the parts list (9 pk 8820A: 13A, 13B, 13C, 13E, 17E, 17C, 17B, 17A, 9E); the catalogue has no 8820A file, type left empty"
    },
    {
      "source": 1,
      "x": 1110,
      "y": 2122,
      "width": 63,
      "height": 121,
      "kind": "gate",
      "code": "9E",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line receiver (box with two diagonals); 8820A is written above the top and bottom receiver of each column; type from the parts list (9 pk 8820A: 13A, 13B, 13C, 13E, 17E, 17C, 17B, 17A, 9E); the catalogue has no 8820A file, type left empty"
    }
  ]
}
