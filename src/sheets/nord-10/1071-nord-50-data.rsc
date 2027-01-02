{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 9,
    "modified": "2027-01-02T01:17:11Z"
  },
  "sheet": {
    "id": "2A71",
    "title": "NORD 50 DATA",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 84
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: 1A: 74S157 is printed in the box; the parts list prints 74157.\nsheet 1: 3C: two boxes, both marked 3C with 7474 printed in each (upper half pins 1-6, lower half pins 8-13).\nsheet 1: 9A: the type printed in the box reads 8150 or 8160, the third digit is not clear. The parts list prints 1 pk 8160 and no 8150, and the drawn pins (1-6, 9-15 as inputs in pairs, 7 on top, 9 as the output) fit the 8160 catalogue file. Written 8160, with 9A on the inferred line.\nsheet 1: 8831 is printed above the top box of 15D only, 8820 above the top box of 13D only. The other boxes are drawn the same with no type. The parts list prints 10 pk 8831 and 9 pk 8820; the boxes with pins 4,6 to 3,5 / 12,10 to 13,11 and enables 1,2 / 14,15 are ten positions (15D 15A 15B 15C 19D 19C 19B 19A 11B 11A), the boxes with pins 1,2,3 to 6 / 13,12,11 to 8 and strobes 4 / 10 are nine (13D 13A 13B 13C 17D 17C 17B 17A 11C). All of them but 15D and 13D are on the inferred line.\nsheet 1: 11A: one box only (pins 10, 12, 11, 13, 14, 15); the other half is not drawn. 11C: one box only (pins 1, 2, 3, 4, 6); the other half is not drawn.\nsheet 1: Gate types come from the parts list on the page: 1 pk RES.1K, 1 pk 7402, 4 pk 7404, 1 pk 7408, 1 pk 7432, 1 pk 7437, 1 pk 7438, 1 pk 7474, 1 pk 74132, 2 pk 74155, 1 pk 74157, 4 pk 8097, 1 pk 8160, 9 pk 8820, 10 pk 8831 = 39 pk, 75 Term. Each symbol kind fits one list line: box with an X = 7402 (1C, four gates), box with one slanted line and a point = 7404 (3B, 7D, 7C, 7B, six gates each = 4 pk), plain box followed by the inverter box = 7408 (5B, four gates), X box followed by the inverter box = 7432 (3A, two gates drawn), box with a pointed right end = 7437 (11D, four gates), the same with a double line at the left = 7438 (5A, three gates drawn), plain box with a bar above and below = 74132 (1B, four gates). The drawn pin numbers fit each catalogue file. All ten are on the inferred line.\nsheet 1: Connector: the names at circles 6-55 (OUTIDENT 6, INIDENT 7, OUTGRANT 8, INGRANT 9, BD0-BD15 at 10-30, IOXE 11, INPUT 15, CONNECT 23, BA0-BA9 at 32-44, LEV 12 at 35, MC 55) are the names connectors/nord10-io-card-backplane.json gives those pins. No supply circle is drawn on the page.\nsheet 1: 7A: four contact pairs with the texts 7A1, 7A2, 7A3, 7A4 at the left contact, each pair joined by a drawn arc. 1E: six contact pairs with the texts 1E1 ... 1E6, no arc drawn. No type, no frame and no other number is printed; the parts list has no switch line. Written SW-DIP-4 and SW-DIP-6 after the number of pairs drawn (the card file's board facts name a switch at A7 with SW1-SW4 and one at E1 with SW1-SW6, only on print F). The number in 7A1 / 1E1 is taken as the lever number; the pins are placed by the catalogue rule (lever k = pin k and pin 2n+1-k), pin k on the left end. Which end is which pin is NOT read: all pins of 7A and 1E are on the inferred line.\nsheet 1: Resistor and capacitor names are made (R-<position>-<n>): the drawing prints only values. 1K is printed at the resistors on 9A pin 15, 9A pin 9 and 3D pin 4; 220 with an ohm sign at three resistors.\nsheet 1: C-11D-1: the value at the capacitor on 11D pin 2 reads 580pF or 680pF, the first digit is not clear; written with the type C. C-1B-2: the value reads 2200pF with the two 2s run together.\nsheet 1: Resistor pack: the parts list prints 1 pk RES.1K and no position. The 1k resistor from +5V to the name H1 carries the text (1D13) = pack 1D pin 13. No type is printed, so no part is written for 1D and its pins are in no net. Whether the 1K resistors at 9A pin 15, 9A pin 9 and 3D pin 4 are also in that pack is OPEN: they carry no pack text and are written as three single resistors.\nsheet 1: Fork marks: a small U-shaped mark on a short stub stands on the switch lines of 9A pins 13, 10, 1 and of 3D pins 6, 10, 12, 14, 2, at the place where the first line of each group (9A pin 15, 3D pin 4) has a full 1K resistor. No resistor box and no supply is drawn there. No part is written for them.\nsheet 1: Each BDn line with level digit 0 goes from its circle to the inverter; a dot on it has a short hook down and to the left that ends open. The same name with level digit 0 is printed at the 8097 outputs (5D, 9C, 9B), joined by name.\nsheet 1: The circle at BD4 reads 15 or 16 (the second digit is not clear). 15 is printed clearly at INPUT, and the row runs 14 (BD3), then this one, then 17 (BD5): written P.16, on the inferred line.\nsheet 1: Each BDn with level digit 1 at the left edge goes to both inputs of one 8831 half (pins 4 and 6, or 12 and 10), joined by a bracket with a dot.\nsheet 1: Data line pairs: no name is printed at circles 64-95; the nets are named after the 8831 output pin. At each 8820 the upper input line (pin 1 or 13) has a dot and a bracket down to pin 2 or 12.\nsheet 1: The circle of 15D pin 13 reads 65 or 66 (the second digit is not clear). The circle straight above it, on the other wire (15D pin 5), prints 65 clearly, the circle above that 64 and the circle below 67; 66 is printed nowhere else on the page: written P.66, on the inferred line. The circle of 15C pin 3 reads 75 or 76. The circle straight above it, on the other wire (15B pin 11), prints 75 clearly, the circle above that 74 and the circle below 77; 76 is printed nowhere else on the page: written P.76, on the inferred line.\nsheet 1: The lines from the circles to the 8820 inputs cross the strobe rail with no dot: not joined.\nsheet 1: D0 ... D15 (level digit 0): the 8820 outputs, the 8097 inputs of 5D, 9C, 9B and the 8097 outputs of 3D (D1-D6) and 9B (pin 11 = D0, pin 13 = D3) carry the same names and are joined by name, as printed. This ties 8820 outputs to 8097 outputs.\nsheet 1: 11D_3: the output of 11D pin 3 goes up to the rail left of the 8831 column; pins 1, 2 and 14, 15 of every 8831 half hang on it, and a line along the bottom carries it to the rail of 19B and 19A. 11D_11: the output of 11D pin 11 goes up the rail left of the 8820 column (pins 4 and 10), and a second line along the bottom carries it to 17B and 17A. The two bottom lines cross the other rail with no dot: not joined.\nsheet 1: C-11D-1: the lower end of the capacitor on 11D pin 2 ends in a black blot where the other capacitors on the page have a ground symbol. Not settled: on the open line.\nsheet 1: H: 11D pins 9 and 10 are joined to a ground symbol; the output pin 8 carries the name H and the text (To 8831 and 8820). Only 11C pin 4 is drawn with the name H. No other 8831 or 8820 pin is drawn for it, so none is written.\nsheet 1: L-3A-1: a circle with a cross between 3A pin 8 and a ground symbol. No type, colour or pin numbers printed; pin 1 = the 3A end, pin 2 = the ground end.\nsheet 1: COMPL~ and REGS~: each has a branch from a dot on the line to a dot with the small text Plettering (Pletering). No part or pin is drawn there.\nsheet 1: 11B and 11A: pins 1, 2 and 14, 15 of 11B and pins 14, 15 of 11A hang on one rail that ends in a ground symbol. The CL~ and STR input lines cross this rail with no dot.\nsheet 1: RUN: the text (RFT with level digit 0) stands in brackets beside the name RUN at 5C pin 2, at 9B pin 14 and at 3C pin 9. It is a second name of the same line; the net is written RUN.\nsheet 1: 9A: pin 7 on top goes to the text GND; pins 4 and 6 go to the text GND; the left ends of the four 7A pairs hang on one rail from the text GND. The two 1K resistors go up to bars marked +5V.\nsheet 1: 9D: the line under pin 15 at the left side, joined to pin 15 by a bracket and to the text GND, has a blotted pin number that cannot be read. The numbers printed at 9D are 3, 13, 15, 11, 2, 1 and 6; of the 74155 pins left, both 14 (an input) and 8 (ground) could stand on a line to GND, so 9D own pins do not settle it. No pin is written for this line.\nsheet 1: 9D: the number at the output to IFS~ is written small; it reads 6 (the same shape as the 6 at the output of gate 11D pins 4, 5). On the inferred line because it is small and not sharp.\nsheet 1: H1: the name H1 is at 3C pin 4 and at 3C pins 12 and 10 (joined). The line from H1 to its 1k resistor (1D13) and +5V is the pack resistor not written as a part; H1 has no supply pin in this reading.\nsheet 1: 3C lower half: the line from the dot at 1C pin 10 (PDEVS) goes up and right to pin 11; a short slanted stroke and a tick stand on it, with no part and no text.\nsheet 1: 1C gate with output 10: the lower input number is blotted. The upper one is 9 and the output 10; the 7402 gate with output 10 has inputs 8 and 9: written 1C.8, on the inferred line.\nsheet 1: INGRANT~ / OUTGRANT~: circle 9 (INGRANT, level digit 0) and circle 8 (OUTGRANT, level digit 0) are joined by one line with nothing else on it. One wire with two names; written INGRANT~.\nsheet 1: TINPUT and TCONNECT: the name stands right of the diamond at 1A pin 7 / pin 12, and the line to 5A pins 1, 2 / 12, 13 starts right after the name. Joined by that name.\nsheet 1: 1A: pin 1 at the bottom has a round dot on the INIDENT~ line, which goes on to 3A pin 1. Pin 15 goes down to a ground symbol and crosses the INIDENT~ line; the vertical line is a little thicker at the crossing, about half the width of the round dot at pin 1. Written as a crossing, not joined. OPEN: whether that thickening is a joint (it would put INIDENT~ on ground). Pin 3 carries the text GND. TINT, the output pin 9, is printed as the name at inputs 2, 5, 14 and 11.\nsheet 1: 9B: the number at the top pin (IEN~) is blotted and reads 1 or 8. The pins printed at 9B itself are 2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13, 14, 15; the 8097 catalogue file leaves 1 (enable), 8 (GND) and 16 (VCC), and a supply pin cannot stand on the signal line IEN~: only pin 1 fits. Written 9B.1, on the inferred line.\nsheet 1: R-3D-1: the upper end of the 1k resistor on 3D pin 4 is a bare bar with no text. Not placed on a supply: on the open line.\nsheet 1: 1E: the left ends of the six pairs hang on one rail that ends in a ground symbol.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nOPEN, pins not settled from the drawing (left out of every net): C-11D-1.2 R-3D-1.1"
  },
  "parts": [
    {
      "ref": "1A",
      "type": "74S157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9A",
      "type": "8160",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5C",
      "type": "74155",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "5D",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9D",
      "type": "74155",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "9C",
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
      "ref": "3D",
      "type": "8097",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11B",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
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
      "ref": "19B",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "7408",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5A",
      "type": "7438",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15D",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "7437",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3A",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "15A",
      "type": "8831",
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
      "ref": "15C",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "74132",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1C",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7D",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7C",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7B",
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
      "ref": "11A",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13A",
      "type": "8820",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19D",
      "type": "8831",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11C",
      "type": "8820",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3C",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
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
      "ref": "13D",
      "type": "8820",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "8820",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "8820",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17C",
      "type": "8820",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17B",
      "type": "8820",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17A",
      "type": "8820",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17D",
      "type": "8820",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1E",
      "type": "SW-DIP-6",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "SW-DIP-4",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-11D-1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-1B-1",
      "type": "C",
      "confidence": "read",
      "value": "330PF",
      "page": "1"
    },
    {
      "ref": "C-1B-2",
      "type": "C",
      "confidence": "read",
      "value": "2200PF",
      "page": "1"
    },
    {
      "ref": "C-3C-1",
      "type": "C",
      "confidence": "read",
      "value": "470PF",
      "page": "1"
    },
    {
      "ref": "L-3A-1",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-11D-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-1B-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-1B-2",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-3D-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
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
      "ref": "R-9A-2",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "1C/13",
      "part": "1C",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "1C/4",
      "part": "1C",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "1C/1",
      "part": "1C",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "1C/10",
      "part": "1C",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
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
      "id": "7D/4",
      "part": "7D",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "7D/8",
      "part": "7D",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "7D/6",
      "part": "7D",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "7D/2",
      "part": "7D",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "7D/10",
      "part": "7D",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "7D/12",
      "part": "7D",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "7C/6",
      "part": "7C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "7C/8",
      "part": "7C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "7C/4",
      "part": "7C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "7C/12",
      "part": "7C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "7C/10",
      "part": "7C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "7C/2",
      "part": "7C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "7B/8",
      "part": "7B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "7B/4",
      "part": "7B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "7B/6",
      "part": "7B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "7B/2",
      "part": "7B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "7B/12",
      "part": "7B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "7B/10",
      "part": "7B",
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
      "kind": "and",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5B/3",
      "part": "5B",
      "kind": "and",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "5B/11",
      "part": "5B",
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "5B/8",
      "part": "5B",
      "kind": "and",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3A/8",
      "part": "3A",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "3A/3",
      "part": "3A",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "11D/3",
      "part": "11D",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "11D/11",
      "part": "11D",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "11D/8",
      "part": "11D",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "11D/6",
      "part": "11D",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5A/6",
      "part": "5A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5A/3",
      "part": "5A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "5A/11",
      "part": "5A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "1B/3",
      "part": "1B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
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
      "id": "1B/8",
      "part": "1B",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    }
  ],
  "nets": [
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
          "at": "7D.3",
          "confidence": "read"
        },
        {
          "at": "5D.3",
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
          "at": "7D.9",
          "confidence": "read"
        },
        {
          "at": "5D.5",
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
          "at": "7D.5",
          "confidence": "read"
        },
        {
          "at": "5D.7",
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
          "at": "7D.1",
          "confidence": "read"
        },
        {
          "at": "5D.9",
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
          "confidence": "inferred"
        },
        {
          "at": "7D.11",
          "confidence": "read"
        },
        {
          "at": "5D.11",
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
          "at": "P.17",
          "confidence": "read"
        },
        {
          "at": "7D.13",
          "confidence": "read"
        },
        {
          "at": "5D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD6",
      "active": "low",
      "printed": "BD6~",
      "pins": [
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "7C.5",
          "confidence": "read"
        },
        {
          "at": "9C.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD7",
      "active": "low",
      "printed": "BD7~",
      "pins": [
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "7C.9",
          "confidence": "read"
        },
        {
          "at": "9C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD8",
      "active": "low",
      "printed": "BD8~",
      "pins": [
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "7C.3",
          "confidence": "read"
        },
        {
          "at": "9C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD9",
      "active": "low",
      "printed": "BD9~",
      "pins": [
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "7C.13",
          "confidence": "read"
        },
        {
          "at": "9C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD10",
      "active": "low",
      "printed": "BD10~",
      "pins": [
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "7C.11",
          "confidence": "read"
        },
        {
          "at": "9C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD11",
      "active": "low",
      "printed": "BD11~",
      "pins": [
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "7C.1",
          "confidence": "read"
        },
        {
          "at": "9C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD12",
      "active": "low",
      "printed": "BD12~",
      "pins": [
        {
          "at": "P.26",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "read"
        },
        {
          "at": "9B.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD13",
      "active": "low",
      "printed": "BD13~",
      "pins": [
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "7B.3",
          "confidence": "read"
        },
        {
          "at": "9B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD14",
      "active": "low",
      "printed": "BD14~",
      "pins": [
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "7B.5",
          "confidence": "read"
        },
        {
          "at": "9B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD15",
      "active": "low",
      "printed": "BD15~",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "7B.1",
          "confidence": "read"
        },
        {
          "at": "9B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD0",
      "active": "high",
      "pins": [
        {
          "at": "7D.4",
          "confidence": "read"
        },
        {
          "at": "15D.4",
          "confidence": "read"
        },
        {
          "at": "15D.6",
          "confidence": "read"
        },
        {
          "at": "3C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD1",
      "active": "high",
      "pins": [
        {
          "at": "7D.8",
          "confidence": "read"
        },
        {
          "at": "15D.12",
          "confidence": "read"
        },
        {
          "at": "15D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD2",
      "active": "high",
      "pins": [
        {
          "at": "7D.6",
          "confidence": "read"
        },
        {
          "at": "15A.4",
          "confidence": "read"
        },
        {
          "at": "15A.6",
          "confidence": "read"
        },
        {
          "at": "11D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD3",
      "active": "high",
      "pins": [
        {
          "at": "7D.2",
          "confidence": "read"
        },
        {
          "at": "15A.12",
          "confidence": "read"
        },
        {
          "at": "15A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD4",
      "active": "high",
      "pins": [
        {
          "at": "7D.10",
          "confidence": "read"
        },
        {
          "at": "15B.4",
          "confidence": "read"
        },
        {
          "at": "15B.6",
          "confidence": "read"
        },
        {
          "at": "3B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD5",
      "active": "high",
      "pins": [
        {
          "at": "7D.12",
          "confidence": "read"
        },
        {
          "at": "15B.12",
          "confidence": "read"
        },
        {
          "at": "15B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD6",
      "active": "high",
      "pins": [
        {
          "at": "7C.6",
          "confidence": "read"
        },
        {
          "at": "15C.4",
          "confidence": "read"
        },
        {
          "at": "15C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD7",
      "active": "high",
      "pins": [
        {
          "at": "7C.8",
          "confidence": "read"
        },
        {
          "at": "15C.12",
          "confidence": "read"
        },
        {
          "at": "15C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD8",
      "active": "high",
      "pins": [
        {
          "at": "7C.4",
          "confidence": "read"
        },
        {
          "at": "19D.4",
          "confidence": "read"
        },
        {
          "at": "19D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD9",
      "active": "high",
      "pins": [
        {
          "at": "7C.12",
          "confidence": "read"
        },
        {
          "at": "19D.12",
          "confidence": "read"
        },
        {
          "at": "19D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD10",
      "active": "high",
      "pins": [
        {
          "at": "7C.10",
          "confidence": "read"
        },
        {
          "at": "19C.4",
          "confidence": "read"
        },
        {
          "at": "19C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD11",
      "active": "high",
      "pins": [
        {
          "at": "7C.2",
          "confidence": "read"
        },
        {
          "at": "19C.12",
          "confidence": "read"
        },
        {
          "at": "19C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD12",
      "active": "high",
      "pins": [
        {
          "at": "7B.8",
          "confidence": "read"
        },
        {
          "at": "19B.4",
          "confidence": "read"
        },
        {
          "at": "19B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD13",
      "active": "high",
      "pins": [
        {
          "at": "7B.4",
          "confidence": "read"
        },
        {
          "at": "19B.12",
          "confidence": "read"
        },
        {
          "at": "19B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD14",
      "active": "high",
      "pins": [
        {
          "at": "7B.6",
          "confidence": "read"
        },
        {
          "at": "19A.4",
          "confidence": "read"
        },
        {
          "at": "19A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BD15",
      "active": "high",
      "pins": [
        {
          "at": "7B.2",
          "confidence": "read"
        },
        {
          "at": "19A.12",
          "confidence": "read"
        },
        {
          "at": "19A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15D_3",
      "active": "none",
      "pins": [
        {
          "at": "15D.3",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "13D.1",
          "confidence": "read"
        },
        {
          "at": "13D.2",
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
          "at": "P.65",
          "confidence": "read"
        },
        {
          "at": "13D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15D_13",
      "active": "none",
      "pins": [
        {
          "at": "15D.13",
          "confidence": "read"
        },
        {
          "at": "P.66",
          "confidence": "inferred"
        },
        {
          "at": "13D.13",
          "confidence": "read"
        },
        {
          "at": "13D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15D_11",
      "active": "none",
      "pins": [
        {
          "at": "15D.11",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        },
        {
          "at": "13D.11",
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
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "13A.1",
          "confidence": "read"
        },
        {
          "at": "13A.2",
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
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "13A.3",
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
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "13A.13",
          "confidence": "read"
        },
        {
          "at": "13A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15A_11",
      "active": "none",
      "pins": [
        {
          "at": "15A.11",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "13A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_3",
      "active": "none",
      "pins": [
        {
          "at": "15B.3",
          "confidence": "read"
        },
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "13B.1",
          "confidence": "read"
        },
        {
          "at": "13B.2",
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
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "13B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_13",
      "active": "none",
      "pins": [
        {
          "at": "15B.13",
          "confidence": "read"
        },
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "13B.13",
          "confidence": "read"
        },
        {
          "at": "13B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15B_11",
      "active": "none",
      "pins": [
        {
          "at": "15B.11",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "13B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15C_3",
      "active": "none",
      "pins": [
        {
          "at": "15C.3",
          "confidence": "read"
        },
        {
          "at": "P.76",
          "confidence": "inferred"
        },
        {
          "at": "13C.1",
          "confidence": "read"
        },
        {
          "at": "13C.2",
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
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "13C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15C_13",
      "active": "none",
      "pins": [
        {
          "at": "15C.13",
          "confidence": "read"
        },
        {
          "at": "P.78",
          "confidence": "read"
        },
        {
          "at": "13C.13",
          "confidence": "read"
        },
        {
          "at": "13C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "15C_11",
      "active": "none",
      "pins": [
        {
          "at": "15C.11",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "13C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19D_3",
      "active": "none",
      "pins": [
        {
          "at": "19D.3",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "17D.1",
          "confidence": "read"
        },
        {
          "at": "17D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19D_5",
      "active": "none",
      "pins": [
        {
          "at": "19D.5",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "17D.3",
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
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "17D.13",
          "confidence": "read"
        },
        {
          "at": "17D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19D_11",
      "active": "none",
      "pins": [
        {
          "at": "19D.11",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "17D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19C_3",
      "active": "none",
      "pins": [
        {
          "at": "19C.3",
          "confidence": "read"
        },
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "17C.1",
          "confidence": "read"
        },
        {
          "at": "17C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19C_5",
      "active": "none",
      "pins": [
        {
          "at": "19C.5",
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
      "name": "19C_13",
      "active": "none",
      "pins": [
        {
          "at": "19C.13",
          "confidence": "read"
        },
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "17C.13",
          "confidence": "read"
        },
        {
          "at": "17C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19C_11",
      "active": "none",
      "pins": [
        {
          "at": "19C.11",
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
      "name": "19B_3",
      "active": "none",
      "pins": [
        {
          "at": "19B.3",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "17B.1",
          "confidence": "read"
        },
        {
          "at": "17B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19B_5",
      "active": "none",
      "pins": [
        {
          "at": "19B.5",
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
      "name": "19B_13",
      "active": "none",
      "pins": [
        {
          "at": "19B.13",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "17B.13",
          "confidence": "read"
        },
        {
          "at": "17B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19B_11",
      "active": "none",
      "pins": [
        {
          "at": "19B.11",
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
      "name": "19A_3",
      "active": "none",
      "pins": [
        {
          "at": "19A.3",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "17A.1",
          "confidence": "read"
        },
        {
          "at": "17A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_5",
      "active": "none",
      "pins": [
        {
          "at": "19A.5",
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
      "name": "19A_13",
      "active": "none",
      "pins": [
        {
          "at": "19A.13",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "17A.13",
          "confidence": "read"
        },
        {
          "at": "17A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_11",
      "active": "none",
      "pins": [
        {
          "at": "19A.11",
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
      "name": "D0",
      "active": "low",
      "printed": "D0~",
      "pins": [
        {
          "at": "13D.6",
          "confidence": "read"
        },
        {
          "at": "5D.2",
          "confidence": "read"
        },
        {
          "at": "9B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D1",
      "active": "low",
      "printed": "D1~",
      "pins": [
        {
          "at": "13D.8",
          "confidence": "read"
        },
        {
          "at": "5D.4",
          "confidence": "read"
        },
        {
          "at": "3D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D2",
      "active": "low",
      "printed": "D2~",
      "pins": [
        {
          "at": "13A.6",
          "confidence": "read"
        },
        {
          "at": "5D.6",
          "confidence": "read"
        },
        {
          "at": "3D.7",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D3",
      "active": "low",
      "printed": "D3~",
      "pins": [
        {
          "at": "13A.8",
          "confidence": "read"
        },
        {
          "at": "5D.10",
          "confidence": "read"
        },
        {
          "at": "3D.9",
          "confidence": "read"
        },
        {
          "at": "9B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D4",
      "active": "low",
      "printed": "D4~",
      "pins": [
        {
          "at": "13B.6",
          "confidence": "read"
        },
        {
          "at": "5D.12",
          "confidence": "read"
        },
        {
          "at": "3D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D5",
      "active": "low",
      "printed": "D5~",
      "pins": [
        {
          "at": "13B.8",
          "confidence": "read"
        },
        {
          "at": "5D.14",
          "confidence": "read"
        },
        {
          "at": "3D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D6",
      "active": "low",
      "printed": "D6~",
      "pins": [
        {
          "at": "13C.6",
          "confidence": "read"
        },
        {
          "at": "9C.6",
          "confidence": "read"
        },
        {
          "at": "3D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D7",
      "active": "low",
      "printed": "D7~",
      "pins": [
        {
          "at": "13C.8",
          "confidence": "read"
        },
        {
          "at": "9C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D8",
      "active": "low",
      "printed": "D8~",
      "pins": [
        {
          "at": "17D.6",
          "confidence": "read"
        },
        {
          "at": "9C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D9",
      "active": "low",
      "printed": "D9~",
      "pins": [
        {
          "at": "17D.8",
          "confidence": "read"
        },
        {
          "at": "9C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D10",
      "active": "low",
      "printed": "D10~",
      "pins": [
        {
          "at": "17C.6",
          "confidence": "read"
        },
        {
          "at": "9C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D11",
      "active": "low",
      "printed": "D11~",
      "pins": [
        {
          "at": "17C.8",
          "confidence": "read"
        },
        {
          "at": "9C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D12",
      "active": "low",
      "printed": "D12~",
      "pins": [
        {
          "at": "17B.6",
          "confidence": "read"
        },
        {
          "at": "9B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D13",
      "active": "low",
      "printed": "D13~",
      "pins": [
        {
          "at": "17B.8",
          "confidence": "read"
        },
        {
          "at": "9B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D14",
      "active": "low",
      "printed": "D14~",
      "pins": [
        {
          "at": "17A.6",
          "confidence": "read"
        },
        {
          "at": "9B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "D15",
      "active": "low",
      "printed": "D15~",
      "pins": [
        {
          "at": "17A.8",
          "confidence": "read"
        },
        {
          "at": "9B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_3",
      "active": "none",
      "pins": [
        {
          "at": "11D.3",
          "confidence": "read"
        },
        {
          "at": "15D.1",
          "confidence": "read"
        },
        {
          "at": "15D.2",
          "confidence": "read"
        },
        {
          "at": "15A.1",
          "confidence": "read"
        },
        {
          "at": "15A.2",
          "confidence": "read"
        },
        {
          "at": "15B.1",
          "confidence": "read"
        },
        {
          "at": "15B.2",
          "confidence": "read"
        },
        {
          "at": "15C.1",
          "confidence": "read"
        },
        {
          "at": "15C.2",
          "confidence": "read"
        },
        {
          "at": "19D.1",
          "confidence": "read"
        },
        {
          "at": "19D.2",
          "confidence": "read"
        },
        {
          "at": "19C.1",
          "confidence": "read"
        },
        {
          "at": "19C.2",
          "confidence": "read"
        },
        {
          "at": "19B.1",
          "confidence": "read"
        },
        {
          "at": "19B.2",
          "confidence": "read"
        },
        {
          "at": "19A.1",
          "confidence": "read"
        },
        {
          "at": "19A.2",
          "confidence": "read"
        },
        {
          "at": "15D.14",
          "confidence": "read"
        },
        {
          "at": "15D.15",
          "confidence": "read"
        },
        {
          "at": "15A.14",
          "confidence": "read"
        },
        {
          "at": "15A.15",
          "confidence": "read"
        },
        {
          "at": "15B.14",
          "confidence": "read"
        },
        {
          "at": "15B.15",
          "confidence": "read"
        },
        {
          "at": "15C.14",
          "confidence": "read"
        },
        {
          "at": "15C.15",
          "confidence": "read"
        },
        {
          "at": "19D.14",
          "confidence": "read"
        },
        {
          "at": "19D.15",
          "confidence": "read"
        },
        {
          "at": "19C.14",
          "confidence": "read"
        },
        {
          "at": "19C.15",
          "confidence": "read"
        },
        {
          "at": "19B.14",
          "confidence": "read"
        },
        {
          "at": "19B.15",
          "confidence": "read"
        },
        {
          "at": "19A.14",
          "confidence": "read"
        },
        {
          "at": "19A.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_11",
      "active": "none",
      "pins": [
        {
          "at": "11D.11",
          "confidence": "read"
        },
        {
          "at": "13D.4",
          "confidence": "read"
        },
        {
          "at": "13D.10",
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
          "at": "17D.4",
          "confidence": "read"
        },
        {
          "at": "17D.10",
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
        }
      ]
    },
    {
      "name": "DEQL",
      "active": "high",
      "pins": [
        {
          "at": "11D.1",
          "confidence": "read"
        },
        {
          "at": "3B.8",
          "confidence": "read"
        },
        {
          "at": "1B.9",
          "confidence": "read"
        },
        {
          "at": "R-1B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7B_10",
      "active": "none",
      "pins": [
        {
          "at": "7B.10",
          "confidence": "read"
        },
        {
          "at": "R-11D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_2",
      "active": "none",
      "pins": [
        {
          "at": "R-11D-1.2",
          "confidence": "read"
        },
        {
          "at": "11D.2",
          "confidence": "read"
        },
        {
          "at": "C-11D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TINPUT",
      "active": "high",
      "pins": [
        {
          "at": "7B.11",
          "confidence": "read"
        },
        {
          "at": "1A.7",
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
          "at": "1B.5",
          "confidence": "read"
        },
        {
          "at": "R-1B-1.1",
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
          "at": "11D.12",
          "confidence": "read"
        },
        {
          "at": "1B.1",
          "confidence": "read"
        },
        {
          "at": "5C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "REGS",
      "active": "low",
      "printed": "REGS~",
      "pins": [
        {
          "at": "11D.13",
          "confidence": "read"
        },
        {
          "at": "1B.12",
          "confidence": "read"
        },
        {
          "at": "9D.11",
          "confidence": "read"
        },
        {
          "at": "5B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "11D.9",
          "confidence": "read"
        },
        {
          "at": "11D.10",
          "confidence": "read"
        },
        {
          "at": "L-3A-1.2",
          "confidence": "read"
        },
        {
          "at": "11B.1",
          "confidence": "read"
        },
        {
          "at": "11B.2",
          "confidence": "read"
        },
        {
          "at": "11B.14",
          "confidence": "read"
        },
        {
          "at": "11B.15",
          "confidence": "read"
        },
        {
          "at": "11A.14",
          "confidence": "read"
        },
        {
          "at": "11A.15",
          "confidence": "read"
        },
        {
          "at": "7A.1",
          "confidence": "inferred"
        },
        {
          "at": "7A.2",
          "confidence": "inferred"
        },
        {
          "at": "7A.3",
          "confidence": "inferred"
        },
        {
          "at": "7A.4",
          "confidence": "inferred"
        },
        {
          "at": "9A.4",
          "confidence": "read"
        },
        {
          "at": "9A.6",
          "confidence": "read"
        },
        {
          "at": "9A.7",
          "confidence": "read"
        },
        {
          "at": "9D.15",
          "confidence": "read"
        },
        {
          "at": "C-3C-1.2",
          "confidence": "read"
        },
        {
          "at": "1A.3",
          "confidence": "read"
        },
        {
          "at": "1A.15",
          "confidence": "read"
        },
        {
          "at": "C-1B-2.2",
          "confidence": "read"
        },
        {
          "at": "C-1B-1.2",
          "confidence": "read"
        },
        {
          "at": "1E.1",
          "confidence": "inferred"
        },
        {
          "at": "1E.2",
          "confidence": "inferred"
        },
        {
          "at": "1E.3",
          "confidence": "inferred"
        },
        {
          "at": "1E.4",
          "confidence": "inferred"
        },
        {
          "at": "1E.5",
          "confidence": "inferred"
        },
        {
          "at": "1E.6",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "11D.8",
          "confidence": "read"
        },
        {
          "at": "11C.4",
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
          "at": "1C.11",
          "confidence": "read"
        },
        {
          "at": "5C.10",
          "confidence": "read"
        },
        {
          "at": "1C.9",
          "confidence": "read"
        },
        {
          "at": "3C.3",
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
          "at": "1C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_13",
      "active": "none",
      "pins": [
        {
          "at": "1C.13",
          "confidence": "read"
        },
        {
          "at": "1C.6",
          "confidence": "read"
        },
        {
          "at": "1C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STOP",
      "active": "low",
      "printed": "STOP~",
      "pins": [
        {
          "at": "1C.4",
          "confidence": "read"
        },
        {
          "at": "5B.5",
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
          "at": "1B.2",
          "confidence": "read"
        },
        {
          "at": "5C.12",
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
          "at": "3B.1",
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
          "at": "1B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STR",
      "active": "high",
      "pins": [
        {
          "at": "1B.11",
          "confidence": "read"
        },
        {
          "at": "11B.12",
          "confidence": "read"
        },
        {
          "at": "11B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RUN",
      "active": "high",
      "pins": [
        {
          "at": "3A.9",
          "confidence": "read"
        },
        {
          "at": "3A.10",
          "confidence": "read"
        },
        {
          "at": "5C.2",
          "confidence": "read"
        },
        {
          "at": "3C.9",
          "confidence": "read"
        },
        {
          "at": "9B.14",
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
          "at": "L-3A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LDEVC",
      "active": "high",
      "pins": [
        {
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "11C.1",
          "confidence": "read"
        },
        {
          "at": "11C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LDEVC",
      "active": "low",
      "printed": "LDEVC~",
      "pins": [
        {
          "at": "P.57",
          "confidence": "read"
        },
        {
          "at": "11C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "COMPL",
      "active": "low",
      "printed": "COMPL~",
      "pins": [
        {
          "at": "11C.6",
          "confidence": "read"
        },
        {
          "at": "5B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PDEVS",
      "active": "high",
      "pins": [
        {
          "at": "11B.4",
          "confidence": "read"
        },
        {
          "at": "11B.6",
          "confidence": "read"
        },
        {
          "at": "1C.10",
          "confidence": "read"
        },
        {
          "at": "3C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LDEVS",
      "active": "high",
      "pins": [
        {
          "at": "11B.3",
          "confidence": "read"
        },
        {
          "at": "P.58",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LDEVS",
      "active": "low",
      "printed": "LDEVS~",
      "pins": [
        {
          "at": "11B.5",
          "confidence": "read"
        },
        {
          "at": "P.59",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LSTR",
      "active": "high",
      "pins": [
        {
          "at": "11B.13",
          "confidence": "read"
        },
        {
          "at": "P.60",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LSTR",
      "active": "low",
      "printed": "LSTR~",
      "pins": [
        {
          "at": "11B.11",
          "confidence": "read"
        },
        {
          "at": "P.61",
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
          "at": "11A.10",
          "confidence": "read"
        },
        {
          "at": "11A.12",
          "confidence": "read"
        },
        {
          "at": "5B.6",
          "confidence": "read"
        },
        {
          "at": "5B.2",
          "confidence": "read"
        },
        {
          "at": "5B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LSTOP",
      "active": "high",
      "pins": [
        {
          "at": "11A.11",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LSTOP",
      "active": "low",
      "printed": "LSTOP~",
      "pins": [
        {
          "at": "11A.13",
          "confidence": "read"
        },
        {
          "at": "P.63",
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
          "at": "7B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA0",
      "active": "high",
      "pins": [
        {
          "at": "7B.12",
          "confidence": "read"
        },
        {
          "at": "5C.13",
          "confidence": "read"
        },
        {
          "at": "1C.3",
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
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "5C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IFS",
      "active": "low",
      "printed": "IFS~",
      "pins": [
        {
          "at": "9D.6",
          "confidence": "inferred"
        },
        {
          "at": "5C.14",
          "confidence": "read"
        },
        {
          "at": "5C.15",
          "confidence": "read"
        },
        {
          "at": "5B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SR",
      "active": "low",
      "printed": "SR~",
      "pins": [
        {
          "at": "5C.9",
          "confidence": "read"
        },
        {
          "at": "9B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5C_7",
      "active": "none",
      "pins": [
        {
          "at": "5C.7",
          "confidence": "read"
        },
        {
          "at": "3B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INT",
      "active": "high",
      "pins": [
        {
          "at": "3B.4",
          "confidence": "read"
        },
        {
          "at": "1A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RFTIE",
      "active": "high",
      "pins": [
        {
          "at": "5C.1",
          "confidence": "read"
        },
        {
          "at": "5A.5",
          "confidence": "read"
        },
        {
          "at": "3C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-9A-1.1",
          "confidence": "read"
        },
        {
          "at": "R-9A-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_15",
      "active": "none",
      "pins": [
        {
          "at": "9A.15",
          "confidence": "read"
        },
        {
          "at": "R-9A-1.2",
          "confidence": "read"
        },
        {
          "at": "7A.8",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "9A_13",
      "active": "none",
      "pins": [
        {
          "at": "9A.13",
          "confidence": "read"
        },
        {
          "at": "7A.7",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "9A_10",
      "active": "none",
      "pins": [
        {
          "at": "9A.10",
          "confidence": "read"
        },
        {
          "at": "7A.6",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "9A_1",
      "active": "none",
      "pins": [
        {
          "at": "9A.1",
          "confidence": "read"
        },
        {
          "at": "7A.5",
          "confidence": "inferred"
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
          "at": "9A.14",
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
          "at": "9A.12",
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
          "at": "9A.11",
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
          "at": "9A.2",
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
          "at": "9A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IOXE",
      "active": "low",
      "printed": "IOXE~",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "9A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9A_9",
      "active": "none",
      "pins": [
        {
          "at": "9A.9",
          "confidence": "read"
        },
        {
          "at": "R-9A-2.2",
          "confidence": "read"
        },
        {
          "at": "9D.3",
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
          "at": "9D.13",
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
          "at": "9D.2",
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
          "at": "9D.1",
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
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "5B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RFT",
      "active": "high",
      "pins": [
        {
          "at": "5A.4",
          "confidence": "read"
        },
        {
          "at": "3C.8",
          "confidence": "read"
        },
        {
          "at": "C-3C-1.1",
          "confidence": "read"
        },
        {
          "at": "11D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LEV12",
      "active": "low",
      "printed": "LEV12~",
      "pins": [
        {
          "at": "5A.6",
          "confidence": "read"
        },
        {
          "at": "P.35",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLIE",
      "active": "low",
      "printed": "CLIE~",
      "pins": [
        {
          "at": "5B.1",
          "confidence": "read"
        },
        {
          "at": "3B.12",
          "confidence": "read"
        },
        {
          "at": "3D.1",
          "confidence": "read"
        },
        {
          "at": "3D.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_3",
      "active": "none",
      "pins": [
        {
          "at": "5B.3",
          "confidence": "read"
        },
        {
          "at": "3C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H1",
      "active": "high",
      "pins": [
        {
          "at": "3C.4",
          "confidence": "read"
        },
        {
          "at": "3C.10",
          "confidence": "read"
        },
        {
          "at": "3C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RFTIE",
      "active": "low",
      "printed": "RFTIE~",
      "pins": [
        {
          "at": "3C.6",
          "confidence": "read"
        },
        {
          "at": "9B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_11",
      "active": "none",
      "pins": [
        {
          "at": "5B.11",
          "confidence": "read"
        },
        {
          "at": "3C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11D_6",
      "active": "none",
      "pins": [
        {
          "at": "11D.6",
          "confidence": "read"
        },
        {
          "at": "1C.8",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "TINT",
      "active": "high",
      "pins": [
        {
          "at": "1A.9",
          "confidence": "read"
        },
        {
          "at": "1A.2",
          "confidence": "read"
        },
        {
          "at": "1A.5",
          "confidence": "read"
        },
        {
          "at": "1A.14",
          "confidence": "read"
        },
        {
          "at": "1A.11",
          "confidence": "read"
        },
        {
          "at": "3A.2",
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
          "at": "3B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_1",
      "active": "none",
      "pins": [
        {
          "at": "1C.1",
          "confidence": "read"
        },
        {
          "at": "1A.6",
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
          "at": "5B.8",
          "confidence": "read"
        },
        {
          "at": "1C.2",
          "confidence": "read"
        },
        {
          "at": "3B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1B_10",
      "active": "none",
      "pins": [
        {
          "at": "R-1B-2.2",
          "confidence": "read"
        },
        {
          "at": "1B.10",
          "confidence": "read"
        },
        {
          "at": "C-1B-2.1",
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
          "at": "3B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_6",
      "active": "none",
      "pins": [
        {
          "at": "3B.6",
          "confidence": "read"
        },
        {
          "at": "1A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TCONNECT",
      "active": "high",
      "pins": [
        {
          "at": "1A.12",
          "confidence": "read"
        },
        {
          "at": "5A.12",
          "confidence": "read"
        },
        {
          "at": "5A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INPUT",
      "active": "low",
      "printed": "INPUT~",
      "pins": [
        {
          "at": "5A.3",
          "confidence": "read"
        },
        {
          "at": "P.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CONNECT",
      "active": "low",
      "printed": "CONNECT~",
      "pins": [
        {
          "at": "5A.11",
          "confidence": "read"
        },
        {
          "at": "P.23",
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
          "at": "1A.1",
          "confidence": "read"
        },
        {
          "at": "3A.1",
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
          "at": "3A.3",
          "confidence": "read"
        },
        {
          "at": "P.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INGRANT",
      "active": "low",
      "printed": "INGRANT~",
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
      "name": "1B_4",
      "active": "none",
      "pins": [
        {
          "at": "R-1B-1.2",
          "confidence": "read"
        },
        {
          "at": "1B.4",
          "confidence": "read"
        },
        {
          "at": "C-1B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IEN",
      "active": "low",
      "printed": "IEN~",
      "pins": [
        {
          "at": "1B.6",
          "confidence": "read"
        },
        {
          "at": "5D.1",
          "confidence": "read"
        },
        {
          "at": "5D.15",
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
          "at": "9B.1",
          "confidence": "inferred"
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
          "at": "R-3D-1.2",
          "confidence": "read"
        },
        {
          "at": "1E.12",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "3D_6",
      "active": "none",
      "pins": [
        {
          "at": "3D.6",
          "confidence": "read"
        },
        {
          "at": "1E.11",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "3D_10",
      "active": "none",
      "pins": [
        {
          "at": "3D.10",
          "confidence": "read"
        },
        {
          "at": "1E.10",
          "confidence": "inferred"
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
          "at": "1E.9",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "3D_14",
      "active": "none",
      "pins": [
        {
          "at": "3D.14",
          "confidence": "read"
        },
        {
          "at": "1E.8",
          "confidence": "inferred"
        }
      ]
    },
    {
      "name": "3D_2",
      "active": "none",
      "pins": [
        {
          "at": "3D.2",
          "confidence": "read"
        },
        {
          "at": "1E.7",
          "confidence": "inferred"
        }
      ]
    }
  ],
  "connectors": [
    {
      "ref": "P",
      "catalog": "nord10-io-card-backplane",
      "use": "the circled numbers: bus pins 6-55 (the names printed at them are the bus names of the catalogue file) and the card's own cable pins 56-95 (LDEVC, LDEVS, LSTR, LSTOP pairs and the 16 data line pairs)"
    }
  ],
  "board": {
    "number": "1071",
    "partNumber": "322152",
    "title": "NORD-50 Data",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "NORD-50 data interface.",
    "printVersion": "F",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "E",
        "eco": "1"
      },
      {
        "print": "F",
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
    "leds": [
      {
        "id": "LED1",
        "color": "red",
        "text": "LED1 (Red)"
      }
    ],
    "switches": [
      {
        "text": "Configuration (position A7), binary value (missing entries are illegal), only on PCB version F ConfigSW4SW3SW2SW1"
      },
      {
        "text": "Configuration (position E1), binary value (missing entries are illegal), only on PCB version F ConfigSW6SW5SW4SW3SW2SW1"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322152.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322152.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322152.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322152.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322152.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322152.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322152.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322152.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322152.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322152.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322152.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322152.html",
        "confidence": "read"
      },
      "switches": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322152.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322152.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1071-nord-50-data-files/sources/2A71-p84.png",
      "title": "2A71 NORD 50 DATA (book page 84)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 84,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "NORD 50 DATA",
      "source": 1,
      "sheetNumber": "2A71"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 2634,
      "y": 891,
      "width": 95,
      "height": 358,
      "kind": "chip",
      "ref": "1A",
      "by": "tool",
      "score": 0.852
    },
    {
      "source": 1,
      "x": 2338,
      "y": 183,
      "width": 95,
      "height": 537,
      "kind": "chip",
      "ref": "9A",
      "by": "tool",
      "score": 0.679
    },
    {
      "source": 1,
      "x": 1719,
      "y": 1917,
      "width": 92,
      "height": 301,
      "kind": "chip",
      "ref": "5C",
      "by": "tool",
      "score": 0.559
    },
    {
      "source": 1,
      "x": 2160,
      "y": 1361,
      "width": 62,
      "height": 358,
      "kind": "chip",
      "ref": "5D",
      "by": "tool",
      "score": 0.863
    },
    {
      "source": 1,
      "x": 2634,
      "y": 479,
      "width": 96,
      "height": 300,
      "kind": "chip",
      "ref": "9D",
      "by": "tool",
      "score": 0.749
    },
    {
      "source": 1,
      "x": 2158,
      "y": 1772,
      "width": 63,
      "height": 358,
      "kind": "chip",
      "ref": "9C",
      "by": "tool",
      "score": 0.703
    },
    {
      "source": 1,
      "x": 2572,
      "y": 1481,
      "width": 65,
      "height": 357,
      "kind": "chip",
      "ref": "9B",
      "by": "tool",
      "score": 0.833
    },
    {
      "source": 1,
      "x": 3051,
      "y": 1481,
      "width": 63,
      "height": 357,
      "kind": "chip",
      "ref": "3D",
      "by": "tool",
      "score": 0.832
    },
    {
      "source": 1,
      "x": 1166,
      "y": 949,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "ref": "11B",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.38
    },
    {
      "source": 1,
      "x": 1165,
      "y": 1125,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "ref": "11B",
      "gateKind": "not",
      "by": "tool",
      "score": 0.426
    },
    {
      "source": 1,
      "x": 1103,
      "y": 1888,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "ref": "19A",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.368
    },
    {
      "source": 1,
      "x": 1103,
      "y": 2064,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "ref": "19A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.302
    },
    {
      "source": 1,
      "x": 1104,
      "y": 1711,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "ref": "19B",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.309
    },
    {
      "source": 1,
      "x": 1105,
      "y": 1536,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "ref": "19B",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.384
    },
    {
      "source": 1,
      "x": 2642,
      "y": 126,
      "width": 64,
      "height": 64,
      "kind": "gate",
      "ref": "5B",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.359
    },
    {
      "source": 1,
      "x": 3029,
      "y": 98,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "5B",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.465
    },
    {
      "source": 1,
      "x": 3027,
      "y": 452,
      "width": 64,
      "height": 64,
      "kind": "gate",
      "ref": "5B",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.401
    },
    {
      "source": 1,
      "x": 2280,
      "y": 1068,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "ref": "5B",
      "gate": 4,
      "gateKind": "and",
      "by": "tool",
      "score": 0.426
    },
    {
      "source": 1,
      "x": 2700,
      "y": 244,
      "width": 51,
      "height": 63,
      "kind": "gate",
      "ref": "5A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.71
    },
    {
      "source": 1,
      "x": 3025,
      "y": 1095,
      "width": 52,
      "height": 65,
      "kind": "gate",
      "ref": "5A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.452
    },
    {
      "source": 1,
      "x": 3025,
      "y": 1008,
      "width": 52,
      "height": 65,
      "kind": "gate",
      "ref": "5A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.513
    },
    {
      "source": 1,
      "x": 454,
      "y": 122,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "ref": "15D",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.347
    },
    {
      "source": 1,
      "x": 453,
      "y": 299,
      "width": 65,
      "height": 124,
      "kind": "gate",
      "ref": "15D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.302
    },
    {
      "source": 1,
      "x": 328,
      "y": 2209,
      "width": 52,
      "height": 63,
      "kind": "gate",
      "ref": "11D",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.494
    },
    {
      "source": 1,
      "x": 915,
      "y": 2295,
      "width": 51,
      "height": 63,
      "kind": "gate",
      "ref": "11D",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.754
    },
    {
      "source": 1,
      "x": 328,
      "y": 2297,
      "width": 52,
      "height": 64,
      "kind": "gate",
      "ref": "11D",
      "gate": 3,
      "gateKind": "and",
      "by": "tool",
      "score": 0.67
    },
    {
      "source": 1,
      "x": 2792,
      "y": 790,
      "width": 52,
      "height": 63,
      "kind": "gate",
      "ref": "11D",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.719
    },
    {
      "source": 1,
      "x": 1167,
      "y": 567,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "ref": "3A",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.406
    },
    {
      "source": 1,
      "x": 2783,
      "y": 1229,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "ref": "3A",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.325
    },
    {
      "source": 1,
      "x": 452,
      "y": 476,
      "width": 65,
      "height": 123,
      "kind": "gate",
      "ref": "15A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.32
    },
    {
      "source": 1,
      "x": 452,
      "y": 654,
      "width": 65,
      "height": 123,
      "kind": "gate",
      "ref": "15A",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.318
    },
    {
      "source": 1,
      "x": 452,
      "y": 830,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "ref": "15B",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.345
    },
    {
      "source": 1,
      "x": 452,
      "y": 1007,
      "width": 64,
      "height": 122,
      "kind": "gate",
      "ref": "15B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 452,
      "y": 1358,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "ref": "15C",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.331
    },
    {
      "source": 1,
      "x": 452,
      "y": 1182,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "ref": "15C",
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.333
    },
    {
      "source": 1,
      "x": 2367,
      "y": 1185,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "1B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.307
    },
    {
      "source": 1,
      "x": 1168,
      "y": 420,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "1B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.304
    },
    {
      "source": 1,
      "x": 1372,
      "y": 360,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "1B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.332
    },
    {
      "source": 1,
      "x": 2072,
      "y": 1713,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "1B",
      "gate": 4,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2924,
      "y": 771,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "ref": "1C",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.843
    },
    {
      "source": 1,
      "x": 1257,
      "y": 184,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "1C",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.657
    },
    {
      "source": 1,
      "x": 2397,
      "y": 1010,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "ref": "1C",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.491
    },
    {
      "source": 1,
      "x": 1376,
      "y": 198,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "ref": "1C",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.505
    },
    {
      "source": 1,
      "x": 1812,
      "y": 449,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "7D",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.57
    },
    {
      "source": 1,
      "x": 1811,
      "y": 537,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "7D",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.646
    },
    {
      "source": 1,
      "x": 1813,
      "y": 184,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "7D",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.639
    },
    {
      "source": 1,
      "x": 1813,
      "y": 272,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "7D",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.554
    },
    {
      "source": 1,
      "x": 1812,
      "y": 361,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "7D",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.646
    },
    {
      "source": 1,
      "x": 1812,
      "y": 627,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "7D",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.638
    },
    {
      "source": 1,
      "x": 1811,
      "y": 714,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "7C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.667
    },
    {
      "source": 1,
      "x": 1810,
      "y": 891,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "7C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.663
    },
    {
      "source": 1,
      "x": 1810,
      "y": 1066,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "7C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.565
    },
    {
      "source": 1,
      "x": 1811,
      "y": 980,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "7C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.556
    },
    {
      "source": 1,
      "x": 1810,
      "y": 1156,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "7C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.556
    },
    {
      "source": 1,
      "x": 1810,
      "y": 804,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "7C",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.633
    },
    {
      "source": 1,
      "x": 1809,
      "y": 1333,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "7B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.389
    },
    {
      "source": 1,
      "x": 153,
      "y": 2210,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "7B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.529
    },
    {
      "source": 1,
      "x": 1721,
      "y": 1798,
      "width": 31,
      "height": 66,
      "kind": "gate",
      "ref": "7B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.554
    },
    {
      "source": 1,
      "x": 1809,
      "y": 1508,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "7B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.622
    },
    {
      "source": 1,
      "x": 1810,
      "y": 1244,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "7B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.676
    },
    {
      "source": 1,
      "x": 1809,
      "y": 1420,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "7B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.611
    },
    {
      "source": 1,
      "x": 2784,
      "y": 905,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "3B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.572
    },
    {
      "source": 1,
      "x": 1169,
      "y": 241,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "3B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.506
    },
    {
      "source": 1,
      "x": 1256,
      "y": 413,
      "width": 33,
      "height": 68,
      "kind": "gate",
      "ref": "3B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.58
    },
    {
      "source": 1,
      "x": 1866,
      "y": 2064,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "3B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.646
    },
    {
      "source": 1,
      "x": 2454,
      "y": 1186,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "ref": "3B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.662
    },
    {
      "source": 1,
      "x": 2162,
      "y": 1187,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "ref": "3B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.672
    },
    {
      "source": 1,
      "x": 1164,
      "y": 1302,
      "width": 64,
      "height": 121,
      "kind": "gate",
      "ref": "11A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.328
    },
    {
      "source": 1,
      "x": 722,
      "y": 476,
      "width": 65,
      "height": 124,
      "kind": "gate",
      "ref": "13A",
      "gateKind": "not",
      "by": "tool",
      "score": 0.301
    },
    {
      "source": 1,
      "x": 721,
      "y": 654,
      "width": 65,
      "height": 123,
      "kind": "gate",
      "ref": "13A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 451,
      "y": 1534,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "ref": "19D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.361
    },
    {
      "source": 1,
      "x": 450,
      "y": 1711,
      "width": 65,
      "height": 122,
      "kind": "gate",
      "ref": "19D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1166,
      "y": 743,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "ref": "11C",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.334
    },
    {
      "source": 1,
      "x": 3117,
      "y": 158,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "ref": "3C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 3115,
      "y": 511,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "ref": "3C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 449,
      "y": 1886,
      "width": 66,
      "height": 123,
      "kind": "gate",
      "ref": "19C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 450,
      "y": 2062,
      "width": 65,
      "height": 123,
      "kind": "gate",
      "ref": "19C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 723,
      "y": 121,
      "width": 65,
      "height": 124,
      "kind": "gate",
      "ref": "13D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 723,
      "y": 299,
      "width": 64,
      "height": 124,
      "kind": "gate",
      "ref": "13D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 721,
      "y": 830,
      "width": 64,
      "height": 122,
      "kind": "gate",
      "ref": "13B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 721,
      "y": 1007,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "ref": "13B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 719,
      "y": 1359,
      "width": 64,
      "height": 122,
      "kind": "gate",
      "ref": "13C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 721,
      "y": 1183,
      "width": 62,
      "height": 122,
      "kind": "gate",
      "ref": "13C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 717,
      "y": 1887,
      "width": 64,
      "height": 122,
      "kind": "gate",
      "ref": "17C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 717,
      "y": 2062,
      "width": 63,
      "height": 123,
      "kind": "gate",
      "ref": "17C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1368,
      "y": 1712,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "ref": "17B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1368,
      "y": 1537,
      "width": 62,
      "height": 120,
      "kind": "gate",
      "ref": "17B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1367,
      "y": 1888,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "ref": "17A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1366,
      "y": 2064,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "ref": "17A",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 719,
      "y": 1534,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "ref": "17D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 717,
      "y": 1712,
      "width": 63,
      "height": 119,
      "kind": "gate",
      "ref": "17D",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 84,
        "sheetNumber": "2A71",
        "revision": "1071.E,F",
        "title": "NORD 50 DATA",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322152-3.jpg",
        "catalogueFile": "322152/322152-Component Side - PCB Version E.jpg",
        "side": "component",
        "version": "E",
        "caption": "Component side, PCB version E"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322152-4.jpg",
        "catalogueFile": "322152/322152-Solder Side - PCB Version E.jpg",
        "side": "solder",
        "version": "E",
        "caption": "Solder side, PCB version E"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322152-5.jpg",
        "catalogueFile": "322152/322152-Component Side - PCB Version F old.jpg",
        "side": "component",
        "version": "F",
        "variant": "old",
        "caption": "Component side, PCB version F, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322152-6.jpg",
        "catalogueFile": "322152/322152-Solder Side - PCB Version F old.jpg",
        "side": "solder",
        "version": "F",
        "variant": "old",
        "caption": "Solder side, PCB version F, old"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322152-7.jpg",
        "catalogueFile": "322152/322152-Component Side - PCB Version F new (variant).jpg",
        "side": "component",
        "version": "F",
        "variant": "new (variant)",
        "caption": "Component side, PCB version F, new (variant)"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322152-8.jpg",
        "catalogueFile": "322152/322152-Solder Side - PCB Version F new (variant).jpg",
        "side": "solder",
        "version": "F",
        "variant": "new (variant)",
        "caption": "Solder side, PCB version F, new (variant)"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322152-1.jpg",
        "catalogueFile": "322152/322152-Component Side - PCB Version F new.jpg",
        "side": "component",
        "version": "F",
        "variant": "new",
        "caption": "Component side, PCB version F, new"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322152-2.jpg",
        "catalogueFile": "322152/322152-Solder Side - PCB Version F new.jpg",
        "side": "solder",
        "version": "F",
        "variant": "new",
        "caption": "Solder side, PCB version F, new"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322152.html",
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
      "x": 2634,
      "y": 891,
      "width": 95,
      "height": 358,
      "kind": "chip",
      "code": "1A",
      "type": "74S157",
      "readBy": "a person, 2026-12-24",
      "score": 0.852,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74S157 written in the box; the parts list says 74157",
      "found": {
        "x": 2632,
        "y": 867,
        "width": 92,
        "height": 422
      }
    },
    {
      "source": 1,
      "x": 2338,
      "y": 183,
      "width": 95,
      "height": 537,
      "kind": "chip",
      "code": "9A",
      "type": "8160",
      "readBy": "a person, 2026-12-24",
      "score": 0.679,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8160 written in the box",
      "found": {
        "x": 2339,
        "y": 241,
        "width": 86,
        "height": 449
      }
    },
    {
      "source": 1,
      "x": 1719,
      "y": 1917,
      "width": 92,
      "height": 301,
      "kind": "chip",
      "code": "5C",
      "type": "74155",
      "score": 0.559,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74155 written in the box",
      "found": {
        "x": 1719,
        "y": 1906,
        "width": 93,
        "height": 305
      }
    },
    {
      "source": 1,
      "x": 2160,
      "y": 1361,
      "width": 62,
      "height": 358,
      "kind": "chip",
      "code": "5D",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.863,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8097 written in the box",
      "found": {
        "x": 2155,
        "y": 1352,
        "width": 71,
        "height": 397
      }
    },
    {
      "source": 1,
      "x": 2634,
      "y": 479,
      "width": 96,
      "height": 300,
      "kind": "chip",
      "code": "9D",
      "type": "74155",
      "readBy": "a person, 2026-12-24",
      "score": 0.749,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74155 written in the box",
      "found": {
        "x": 2636,
        "y": 504,
        "width": 91,
        "height": 252
      }
    },
    {
      "source": 1,
      "x": 2158,
      "y": 1772,
      "width": 63,
      "height": 358,
      "kind": "chip",
      "code": "9C",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.703,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8097 written in the box",
      "found": {
        "x": 2158,
        "y": 1792,
        "width": 63,
        "height": 318
      }
    },
    {
      "source": 1,
      "x": 2572,
      "y": 1481,
      "width": 65,
      "height": 357,
      "kind": "chip",
      "code": "9B",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.833,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8097 written in the box",
      "found": {
        "x": 2575,
        "y": 1519,
        "width": 60,
        "height": 295
      }
    },
    {
      "source": 1,
      "x": 3051,
      "y": 1481,
      "width": 63,
      "height": 357,
      "kind": "chip",
      "code": "3D",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.832,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "8097 written in the box",
      "found": {
        "x": 3054,
        "y": 1553,
        "width": 56,
        "height": 243
      }
    },
    {
      "source": 1,
      "x": 720,
      "y": 1341,
      "width": 60,
      "height": 168,
      "kind": "chip",
      "code": "3C",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "second box on line receiver 13C, found as a chip; the receiver has its own box"
    },
    {
      "source": 1,
      "x": 1166,
      "y": 949,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "gate": "buffer",
      "code": "11B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.38,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver pack: one driver with a true and an inverted output; 8831 is written above the first one (15D); type from the parts list (10 pk 8831)",
      "found": {
        "x": 1155,
        "y": 1007,
        "width": 76,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1103,
      "y": 1888,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "gate": "buffer",
      "code": "19A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.368,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver pack: one driver with a true and an inverted output; 8831 is written above the first one (15D); type from the parts list (10 pk 8831)",
      "found": {
        "x": 1092,
        "y": 1947,
        "width": 74,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 1104,
      "y": 1711,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "gate": "buffer",
      "code": "19B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver pack: one driver with a true and an inverted output; 8831 is written above the first one (15D); type from the parts list (10 pk 8831)",
      "found": {
        "x": 1093,
        "y": 1772,
        "width": 73,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2642,
      "y": 126,
      "width": 64,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "5B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.359,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (1 pk 7408)",
      "found": {
        "x": 2638,
        "y": 124,
        "width": 72,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 3029,
      "y": 98,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "5B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.465,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (1 pk 7408)",
      "found": {
        "x": 3028,
        "y": 96,
        "width": 68,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 2700,
      "y": 244,
      "width": 51,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "5A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.71,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (1 pk 7438)",
      "found": {
        "x": 2693,
        "y": 229,
        "width": 49,
        "height": 91
      }
    },
    {
      "source": 1,
      "x": 454,
      "y": 122,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "gate": "buffer",
      "code": "15D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.347,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver pack: one driver with a true and an inverted output; 8831 is written above the first one (15D); type from the parts list (10 pk 8831)",
      "found": {
        "x": 444,
        "y": 185,
        "width": 76,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 328,
      "y": 2209,
      "width": 52,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "11D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.494,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (1 pk 7437)",
      "found": {
        "x": 322,
        "y": 2212,
        "width": 58,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 1167,
      "y": 567,
      "width": 63,
      "height": 64,
      "kind": "gate",
      "gate": "or",
      "code": "3A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.406,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list (1 pk 7432)",
      "found": {
        "x": 1169,
        "y": 566,
        "width": 65,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 453,
      "y": 299,
      "width": 65,
      "height": 124,
      "kind": "gate",
      "gate": "not",
      "code": "15D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver pack: one driver with a true and an inverted output; 8831 is written above the first one (15D); type from the parts list (10 pk 8831)",
      "found": {
        "x": 447,
        "y": 371,
        "width": 69,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 915,
      "y": 2295,
      "width": 51,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "11D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.754,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (1 pk 7437)",
      "found": {
        "x": 909,
        "y": 2302,
        "width": 58,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 3027,
      "y": 452,
      "width": 64,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "5B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.401,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (1 pk 7408)",
      "found": {
        "x": 3025,
        "y": 458,
        "width": 66,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 328,
      "y": 2297,
      "width": 52,
      "height": 64,
      "kind": "gate",
      "gate": "and",
      "code": "11D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.67,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (1 pk 7437)",
      "found": {
        "x": 323,
        "y": 2305,
        "width": 55,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 452,
      "y": 476,
      "width": 65,
      "height": 123,
      "kind": "gate",
      "gate": "not",
      "code": "15A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.32,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver pack: one driver with a true and an inverted output; 8831 is written above the first one (15D); type from the parts list (10 pk 8831)",
      "found": {
        "x": 449,
        "y": 548,
        "width": 66,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 452,
      "y": 830,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "gate": "buffer",
      "code": "15B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.345,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver pack: one driver with a true and an inverted output; 8831 is written above the first one (15D); type from the parts list (10 pk 8831)",
      "found": {
        "x": 447,
        "y": 898,
        "width": 61,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 3025,
      "y": 1095,
      "width": 52,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "5A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (1 pk 7438)",
      "found": {
        "x": 3020,
        "y": 1087,
        "width": 44,
        "height": 77
      }
    },
    {
      "source": 1,
      "x": 2280,
      "y": 1068,
      "width": 62,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "5B",
      "type": "7408",
      "readBy": "a person, 2026-12-24",
      "score": 0.426,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND gate; type from the parts list (1 pk 7408)",
      "found": {
        "x": 2282,
        "y": 1068,
        "width": 56,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 452,
      "y": 1358,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "gate": "buffer",
      "code": "15C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver pack: one driver with a true and an inverted output; 8831 is written above the first one (15D); type from the parts list (10 pk 8831)",
      "found": {
        "x": 446,
        "y": 1427,
        "width": 63,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 3025,
      "y": 1008,
      "width": 52,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "5A",
      "type": "7438",
      "readBy": "a person, 2026-12-24",
      "score": 0.513,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate with the double line of an open collector output; type from the parts list (1 pk 7438)",
      "found": {
        "x": 3020,
        "y": 996,
        "width": 43,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 2367,
      "y": 1185,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.307,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (1 pk 74132, the only NAND pack with a plain box)",
      "found": {
        "x": 2356,
        "y": 1159,
        "width": 45,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2924,
      "y": 771,
      "width": 33,
      "height": 67,
      "kind": "gate",
      "gate": "nor",
      "code": "1C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.843,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (1 pk 7402)",
      "found": {
        "x": 2922,
        "y": 768,
        "width": 39,
        "height": 75
      }
    },
    {
      "source": 1,
      "x": 1168,
      "y": 420,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (1 pk 74132, the only NAND pack with a plain box)",
      "found": {
        "x": 1149,
        "y": 411,
        "width": 42,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 457,
      "y": 130,
      "width": 49,
      "height": 48,
      "kind": "gate",
      "gate": "not",
      "code": "5D",
      "type": "8097",
      "readBy": "carried from chip box 4 at 5D, settled by a person",
      "score": 0.417,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "corner piece of line driver 15D between its edge and a slanted line, found as a gate; the driver has its own box"
    },
    {
      "source": 1,
      "x": 452,
      "y": 654,
      "width": 65,
      "height": 123,
      "kind": "gate",
      "gate": "buffer",
      "code": "15A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.318,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver pack: one driver with a true and an inverted output; 8831 is written above the first one (15D); type from the parts list (10 pk 8831)",
      "found": {
        "x": 450,
        "y": 718,
        "width": 49,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 1257,
      "y": 184,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "1C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.657,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (1 pk 7402)",
      "found": {
        "x": 1257,
        "y": 180,
        "width": 34,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2397,
      "y": 1010,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "1C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.491,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (1 pk 7402)",
      "found": {
        "x": 2397,
        "y": 1006,
        "width": 33,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 2367,
      "y": 1021,
      "width": 40,
      "height": 57,
      "kind": "gate",
      "gate": "nand",
      "code": "1C",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin numbers 3 and 2 beside NOR gate 1C; the gate has its own box"
    },
    {
      "source": 1,
      "x": 1106,
      "y": 1718,
      "width": 46,
      "height": 49,
      "kind": "gate",
      "gate": "not",
      "code": "19B",
      "score": 0.418,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "corner piece of line driver 19B between its edge and a slanted line, found as a gate; the driver has its own box"
    },
    {
      "source": 1,
      "x": 1812,
      "y": 449,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "7D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.57,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 1813,
        "y": 451,
        "width": 36,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2792,
      "y": 790,
      "width": 52,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "11D",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.719,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (1 pk 7437)",
      "found": {
        "x": 2790,
        "y": 791,
        "width": 40,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1811,
      "y": 537,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "7D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.646,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 1813,
        "y": 540,
        "width": 36,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1811,
      "y": 714,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "7C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.667,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 1811,
        "y": 718,
        "width": 39,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2783,
      "y": 1229,
      "width": 64,
      "height": 65,
      "kind": "gate",
      "gate": "and",
      "code": "3A",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.325,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list (1 pk 7432)",
      "found": {
        "x": 2769,
        "y": 1225,
        "width": 42,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1376,
      "y": 198,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "gate": "nor",
      "code": "1C",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.505,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list (1 pk 7402)",
      "found": {
        "x": 1380,
        "y": 199,
        "width": 35,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1809,
      "y": 1333,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.389,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 1804,
        "y": 1329,
        "width": 42,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 153,
      "y": 2210,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.529,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 152,
        "y": 2212,
        "width": 37,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 452,
      "y": 1182,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "gate": "buffer",
      "code": "15C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.333,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver pack: one driver with a true and an inverted output; 8831 is written above the first one (15D); type from the parts list (10 pk 8831)",
      "found": {
        "x": 454,
        "y": 1193,
        "width": 47,
        "height": 43
      }
    },
    {
      "source": 1,
      "x": 1813,
      "y": 184,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "7D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.639,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 1812,
        "y": 190,
        "width": 42,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 1810,
      "y": 891,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "7C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.663,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 1812,
        "y": 895,
        "width": 37,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1721,
      "y": 1798,
      "width": 31,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 1721,
        "y": 1803,
        "width": 37,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2784,
      "y": 905,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.572,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 2787,
        "y": 908,
        "width": 33,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1810,
      "y": 1066,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "7C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.565,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 1811,
        "y": 1072,
        "width": 38,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1169,
      "y": 241,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.506,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 1168,
        "y": 248,
        "width": 42,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 1813,
      "y": 272,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "7D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 1813,
        "y": 274,
        "width": 35,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1812,
      "y": 361,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "7D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.646,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 1813,
        "y": 363,
        "width": 35,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1812,
      "y": 627,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "7D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.638,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 1813,
        "y": 630,
        "width": 35,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1809,
      "y": 1508,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.622,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 1811,
        "y": 1509,
        "width": 32,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1256,
      "y": 413,
      "width": 33,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.58,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 1258,
        "y": 422,
        "width": 34,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1811,
      "y": 980,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "7C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.556,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 1812,
        "y": 983,
        "width": 35,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1810,
      "y": 1156,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "7C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.556,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 1813,
        "y": 1160,
        "width": 35,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 1866,
      "y": 2064,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.646,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 1866,
        "y": 2072,
        "width": 40,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 2454,
      "y": 1186,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.662,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 2456,
        "y": 1190,
        "width": 38,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 1810,
      "y": 1244,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.676,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 1811,
        "y": 1250,
        "width": 38,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 1810,
      "y": 804,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "7C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.633,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 1812,
        "y": 809,
        "width": 36,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1809,
      "y": 1420,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "7B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.611,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 1810,
        "y": 1427,
        "width": 38,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 1103,
      "y": 2064,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "gate": "not",
      "code": "19A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver pack: one driver with a true and an inverted output; 8831 is written above the first one (15D); type from the parts list (10 pk 8831)",
      "found": {
        "x": 1127,
        "y": 2128,
        "width": 38,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 2162,
      "y": 1187,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "3B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.672,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (4 pk 7404: 7D, 7C, 7B, 3B)",
      "found": {
        "x": 2162,
        "y": 1193,
        "width": 38,
        "height": 43
      }
    },
    {
      "source": 1,
      "x": 1372,
      "y": 360,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "1B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0.332,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list (1 pk 74132, the only NAND pack with a plain box)",
      "found": {
        "x": 1366,
        "y": 350,
        "width": 34,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 1100,
      "y": 1896,
      "width": 43,
      "height": 37,
      "kind": "gate",
      "gate": "not",
      "code": "19A",
      "score": 0.332,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "corner piece of line driver 19A between its edge and a slanted line, found as a gate; the driver has its own box"
    },
    {
      "source": 1,
      "x": 1164,
      "y": 1302,
      "width": 64,
      "height": 121,
      "kind": "gate",
      "gate": "not",
      "code": "11A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver pack: one driver with a true and an inverted output; 8831 is written above the first one (15D); type from the parts list (10 pk 8831)",
      "found": {
        "x": 1168,
        "y": 1317,
        "width": 44,
        "height": 35
      }
    },
    {
      "source": 1,
      "x": 722,
      "y": 476,
      "width": 65,
      "height": 124,
      "kind": "gate",
      "gate": "not",
      "code": "13A",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver pack: one receiver with a plus and a minus input; 8820 is written above the first one (13D); type from the parts list (9 pk 8820)",
      "found": {
        "x": 750,
        "y": 538,
        "width": 32,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 689,
      "y": 2076,
      "width": 35,
      "height": 43,
      "kind": "gate",
      "gate": "nand",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin numbers 13 and 12 beside line receiver 17C; no symbol"
    },
    {
      "source": 1,
      "x": 451,
      "y": 1534,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "gate": "not",
      "code": "19D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.361,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver pack: one driver with a true and an inverted output; 8831 is written above the first one (15D); type from the parts list (10 pk 8831)",
      "found": {
        "x": 448,
        "y": 1545,
        "width": 43,
        "height": 34
      }
    },
    {
      "source": 1,
      "x": 1166,
      "y": 743,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "gate": "nor",
      "code": "11C",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0.334,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line receiver pack: one receiver with a plus and a minus input; 8820 is written above the first one (13D); type from the parts list (9 pk 8820)",
      "found": {
        "x": 1166,
        "y": 754,
        "width": 33,
        "height": 40
      }
    },
    {
      "source": 1,
      "x": 1165,
      "y": 1125,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.426,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver pack: one driver with a true and an inverted output; 8831 is written above the first one (15D); type from the parts list (10 pk 8831)",
      "found": {
        "x": 1192,
        "y": 1190,
        "width": 35,
        "height": 37
      }
    },
    {
      "source": 1,
      "x": 1105,
      "y": 1536,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "gate": "buffer",
      "code": "19B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.384,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver pack: one driver with a true and an inverted output; 8831 is written above the first one (15D); type from the parts list (10 pk 8831)",
      "found": {
        "x": 1106,
        "y": 1549,
        "width": 38,
        "height": 34
      }
    },
    {
      "source": 1,
      "x": 450,
      "y": 1898,
      "width": 38,
      "height": 32,
      "kind": "gate",
      "gate": "not",
      "code": "11B",
      "score": 0.327,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "corner piece of line driver 19C between its edge and a slanted line, found as a gate; the driver has its own box"
    },
    {
      "source": 1,
      "x": 482,
      "y": 1248,
      "width": 31,
      "height": 36,
      "kind": "gate",
      "gate": "not",
      "code": "5C",
      "type": "74155",
      "readBy": "carried from chip box 3 at 5C, settled by a person",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "corner piece of line driver 15C between its edge and a slanted line, found as a gate; the driver has its own box"
    },
    {
      "source": 1,
      "x": 451,
      "y": 844,
      "width": 38,
      "height": 27,
      "kind": "gate",
      "gate": "not",
      "code": "5E",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "corner piece of line driver 15B between its edge and a slanted line, found as a gate; the driver has its own box"
    },
    {
      "source": 1,
      "x": 1167,
      "y": 961,
      "width": 31,
      "height": 32,
      "kind": "gate",
      "gate": "buffer",
      "code": "11B",
      "score": 0.43,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "corner piece of line driver 11B between its edge and a slanted line, found as a gate; the driver has its own box"
    },
    {
      "source": 1,
      "x": 454,
      "y": 1372,
      "width": 33,
      "height": 28,
      "kind": "gate",
      "gate": "not",
      "code": "15C",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "corner piece of line driver 15C between its edge and a slanted line, found as a gate; the driver has its own box"
    },
    {
      "source": 1,
      "x": 3117,
      "y": 158,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "code": "3C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, 7474 written in the box"
    },
    {
      "source": 1,
      "x": 3115,
      "y": 511,
      "width": 93,
      "height": 182,
      "kind": "chip",
      "code": "3C",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, 7474 written in the box"
    },
    {
      "source": 1,
      "x": 2072,
      "y": 1713,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "code": "1B",
      "type": "74132",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; NAND gate; type from the parts list (1 pk 74132, the only NAND pack with a plain box)"
    },
    {
      "source": 1,
      "x": 452,
      "y": 1007,
      "width": 64,
      "height": 122,
      "kind": "gate",
      "code": "15B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver pack: one driver with a true and an inverted output; 8831 is written above the first one (15D); type from the parts list (10 pk 8831)"
    },
    {
      "source": 1,
      "x": 450,
      "y": 1711,
      "width": 65,
      "height": 122,
      "kind": "gate",
      "code": "19D",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver pack: one driver with a true and an inverted output; 8831 is written above the first one (15D); type from the parts list (10 pk 8831)"
    },
    {
      "source": 1,
      "x": 449,
      "y": 1886,
      "width": 66,
      "height": 123,
      "kind": "gate",
      "code": "19C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver pack: one driver with a true and an inverted output; 8831 is written above the first one (15D); type from the parts list (10 pk 8831)"
    },
    {
      "source": 1,
      "x": 450,
      "y": 2062,
      "width": 65,
      "height": 123,
      "kind": "gate",
      "code": "19C",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver pack: one driver with a true and an inverted output; 8831 is written above the first one (15D); type from the parts list (10 pk 8831)"
    },
    {
      "source": 1,
      "x": 723,
      "y": 121,
      "width": 65,
      "height": 124,
      "kind": "gate",
      "code": "13D",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line receiver pack: one receiver with a plus and a minus input; 8820 is written above the first one (13D); type from the parts list (9 pk 8820)"
    },
    {
      "source": 1,
      "x": 723,
      "y": 299,
      "width": 64,
      "height": 124,
      "kind": "gate",
      "code": "13D",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line receiver pack: one receiver with a plus and a minus input; 8820 is written above the first one (13D); type from the parts list (9 pk 8820)"
    },
    {
      "source": 1,
      "x": 721,
      "y": 654,
      "width": 65,
      "height": 123,
      "kind": "gate",
      "code": "13A",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line receiver pack: one receiver with a plus and a minus input; 8820 is written above the first one (13D); type from the parts list (9 pk 8820)"
    },
    {
      "source": 1,
      "x": 721,
      "y": 830,
      "width": 64,
      "height": 122,
      "kind": "gate",
      "code": "13B",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line receiver pack: one receiver with a plus and a minus input; 8820 is written above the first one (13D); type from the parts list (9 pk 8820)"
    },
    {
      "source": 1,
      "x": 719,
      "y": 1359,
      "width": 64,
      "height": 122,
      "kind": "gate",
      "code": "13C",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line receiver pack: one receiver with a plus and a minus input; 8820 is written above the first one (13D); type from the parts list (9 pk 8820)"
    },
    {
      "source": 1,
      "x": 717,
      "y": 1887,
      "width": 64,
      "height": 122,
      "kind": "gate",
      "code": "17C",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line receiver pack: one receiver with a plus and a minus input; 8820 is written above the first one (13D); type from the parts list (9 pk 8820)"
    },
    {
      "source": 1,
      "x": 717,
      "y": 2062,
      "width": 63,
      "height": 123,
      "kind": "gate",
      "code": "17C",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line receiver pack: one receiver with a plus and a minus input; 8820 is written above the first one (13D); type from the parts list (9 pk 8820)"
    },
    {
      "source": 1,
      "x": 1368,
      "y": 1712,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "code": "17B",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line receiver pack: one receiver with a plus and a minus input; 8820 is written above the first one (13D); type from the parts list (9 pk 8820)"
    },
    {
      "source": 1,
      "x": 1367,
      "y": 1888,
      "width": 63,
      "height": 122,
      "kind": "gate",
      "code": "17A",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line receiver pack: one receiver with a plus and a minus input; 8820 is written above the first one (13D); type from the parts list (9 pk 8820)"
    },
    {
      "source": 1,
      "x": 1366,
      "y": 2064,
      "width": 64,
      "height": 123,
      "kind": "gate",
      "code": "17A",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line receiver pack: one receiver with a plus and a minus input; 8820 is written above the first one (13D); type from the parts list (9 pk 8820)"
    },
    {
      "source": 1,
      "x": 721,
      "y": 1007,
      "width": 61,
      "height": 120,
      "kind": "gate",
      "code": "13B",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line receiver pack: one receiver with a plus and a minus input; 8820 is written above the first one (13D); type from the parts list (9 pk 8820)"
    },
    {
      "source": 1,
      "x": 721,
      "y": 1183,
      "width": 62,
      "height": 122,
      "kind": "gate",
      "code": "13C",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line receiver pack: one receiver with a plus and a minus input; 8820 is written above the first one (13D); type from the parts list (9 pk 8820)"
    },
    {
      "source": 1,
      "x": 719,
      "y": 1534,
      "width": 62,
      "height": 121,
      "kind": "gate",
      "code": "17D",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line receiver pack: one receiver with a plus and a minus input; 8820 is written above the first one (13D); type from the parts list (9 pk 8820)"
    },
    {
      "source": 1,
      "x": 717,
      "y": 1712,
      "width": 63,
      "height": 119,
      "kind": "gate",
      "code": "17D",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line receiver pack: one receiver with a plus and a minus input; 8820 is written above the first one (13D); type from the parts list (9 pk 8820)"
    },
    {
      "source": 1,
      "x": 1368,
      "y": 1537,
      "width": 62,
      "height": 120,
      "kind": "gate",
      "code": "17B",
      "type": "8820",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line receiver pack: one receiver with a plus and a minus input; 8820 is written above the first one (13D); type from the parts list (9 pk 8820)"
    }
  ]
}
