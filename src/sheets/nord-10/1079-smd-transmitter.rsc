{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 10,
    "modified": "2027-01-02T01:17:14Z"
  },
  "sheet": {
    "id": "2A79",
    "title": "SMD TRANSMITTER",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 95
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list printed on the page: 2 pk 7400, 1 7403, 3 7404, 2 7410, 1 7442, 1 74123, 1 74132, 1 74161, 1 74164, 2 74165, 1 8097, 3 8098, 7 75110, 26 pk. The reading has the same counts: 7400 2C 4C; 7403 6A; 7404 2B 2D 6B; 7410 6C 8C; 7442 8D; 74123 4D; 74132 5E; 74161 6D; 74164 4B; 74165 8B 11B; 8097 13D; 8098 13C 11C 11D; 75110 17D 17B 17C 15D 15C 15B 13B.\nsheet 1: Types not printed in a box are placed from the parts list and the printed pin numbers: 4D (two boxes, pins 1 2 3 4 14 15 and 9 10 11 12 6 7) is the only 16-pin part left for the 74123; 5E (two-input gates 12,13>11 and 9,10>8, drawn with a bar past the box at the top right and bottom left) is the one 74132; 6A (9,10>8, drawn as a double box, with a pull-up) is the one 7403; the three-input gates 6C and 8C are the two 7410; the two-input gates 2C and 4C the two 7400; the inverters 2B, 2D, 6B the three 7404; the seven line drivers with a minus and a plus output (pins 1,2>12,13, inhibit 3; 5,6>9,8, inhibit 4; pin 10) are the seven 75110.\nsheet 1: Connector: the circled numbers are written on the part P with the catalogue file nord10-io-card-backplane (the only NORD-10 connector file). The names at the circles 4-55 on this drawing (MSP, STRC, M7, M6, PH1, RG, MARG, TEST, WG, MS, START, CL, ONCYL, EC2, BA, DA0-DA15, MC, LCW) are the drawing's own; they are NOT the I/O bus names the catalogue file gives those pin numbers. Which wiring this card position has is not on this page.\nsheet 1: A diamond with no name on a branch of a named line (at DA4-DA15, PH1, CL, EC2, M7, WG, RG, ONCYL) is only a flag that the name is used elsewhere; it is no part and no pin.\nsheet 1: PH1~ joins with a dot the line from 8B pin 1 down to 11B pin 1. CL~ crosses that line with no dot and ends with a dot on the line from 8B pin 2 down to 11B pin 2. 8B pin 9 goes right, down and back left to 11B pin 10.\nsheet 1: Oscillator: 2200pF from the line of 5E pin 12 to a ground symbol drawn sideways; 330 ohm from that line over the gate to the output line of pin 11; that output goes on to 5E pins 9 and 10 (pin 9 by a bracket from the same line). 5E pin 8 goes to circle 10, printed STRC with level digit 1; circle 11 at 4B pin 8 has the same name and level, so they are one signal here (joined by name, not by a drawn wire).\nsheet 1: Lamps: three circles with a cross, texts READ GATE (2D pin 6), WRITE GATE (2D pin 2), ON CYLINDER (2D pin 4), each from the inverter output straight to a ground symbol, no resistor drawn. No type, colour or pin numbers printed; pin 1 = the inverter end, pin 2 = the ground end.\nsheet 1: 4D: upper box (text 1 us): 100pF between pins 14 and 15, 33k from pin 15 to a supply bar; pin 2 = H, pin 1 = MS (and on by a dot to 2D pin 13), pin 3 = H, pin 4 = TG3~. Lower box (text 1 us): 100pF between pins 6 and 7, 33k from pin 7 to a supply bar; pin 10 = TG3~, pin 9 = M7~, pin 11 = H, pin 12 = RTZ~. Pins 13 and 5 are not on the drawing.\nsheet 1: The supply bars at the two 33k resistors and at the 390 ohm resistor have no text. The same bar carries the text +5V at the two 1k resistors on this page, so the three are placed on +5V as inferred.\nsheet 1: 2B pin 12 (inverter of ONCYL~ from circle 34): a short line that ends in nothing, no name.\nsheet 1: 6D: pins 1, 14, 13, 12, 9, 2, 7, 10 are on the drawing; pins 3-6, 11 and 15 are not. 8D: outputs 1-7 and 9 (C0~-C7~); pins 10 and 11 are not on the drawing.\nsheet 1: Texts at the gates: SP (servo off+), SM (servo off+ as printed), DP (data strobe+), DM (data strobe-). A small table on the page prints C0 SP DP, C1 S DP, C2 SM DP, C3 SP D, (empty) S D, C4 SM D, C5 SP DM, C6 S DM, C7 SM DM.\nsheet 1: B0~-B9~ are each driven by several three-state outputs joined by name (13C, 11C, 11D, 13D). 11D pins 9 and 11 are both printed B2 with level digit 0.\nsheet 1: 13C and 13D: pins 1 and 15 are joined under the box (pin 15 by a bracket to a dot on the line of pin 1). 11C and 11D are each drawn as two boxes: the four drivers with pin 1 on top, the two drivers (12>11, 14>13) with pin 15 below. On 11D only 12>11 is drawn; pins 14 and 13 are not on the drawing. On 13D pins 11-14 are not on the drawing.\nsheet 1: Each line driver half: the input line goes to the upper input pin (1 or 5) and by a bracket to the lower one (2 or 6). The minus output (pin 12 or 9) goes to the odd circle with level digit 1, the plus output (pin 13 or 8) to the even circle with level digit 0. Pins 3 and 4 of a chip are joined by one line between the two halves with H on it; pin 10 goes to H below the lower half.\nsheet 1: Resistors at the line driver outputs: two at every half, both down to one ground symbol. The left one has its dot on the upper output line (pin 12 or 9) and crosses the lower output line with no dot; the right one has its dot on the lower output line (pin 13 or 8). Numbering: R-<chip>-1 on pin 12, -2 on pin 13, -3 on pin 9, -4 on pin 8 (on 13B the numbers are 2-5, R-13B-1 being the 1k).\nsheet 1: The value 56 ohm is printed only at the two resistors of the upper half of 17D and of the upper half of 15B. The other 24 are drawn the same way with no value; the type 56OHM for those is taken from the four printed ones, it is not read at each.\nsheet 1: 15D pin 3: the digit under the upper half is damaged in the scan (it reads as a broken 3). The pin is placed as 3 because the line is drawn exactly as pin 3 on the six other drivers (down from the box to the H dot and on to pin 4 of the lower half). It is on the inferred line.\nsheet 1: Texts at the circles: (strobe cyl addr) at TAG1L, (strobe heads) at TAG2L, (select control) at TAG3L.\nsheet 1: INHIBIT~ (circle 60): 1k up to a bar with the text +5V, then to 13B pins 5 and 6.\nsheet 1: H: 1k from a bar with the text +5V to the H diamond, 10uF from H to a ground symbol. The 10uF is drawn polarised (a straight plate on the H side inside a U-shaped plate on the ground side), no plus sign printed; pin 1 = the H end.\nsheet 1: C1: drawn polarised between the -5V line (circles 58 and 59) and the GND line (circles 56 and 57), no value printed; the U-shaped plate is on the -5V side, the straight plate on the GND side, no plus sign printed. Pin 1 = the GND end, pin 2 = the -5V end.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nsheet 1: Resistors, capacitors and lamps carry no pin numbers on the drawing; pin 1 and pin 2 are the two ends as the notes say (for a part with no note: pin 1 = the first end named on its net lines).\nPins drawn as unconnected stubs: 2B.12"
  },
  "parts": [
    {
      "ref": "8B",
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
      "ref": "11B",
      "type": "74165",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "7442",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "8098",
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
      "ref": "6D",
      "type": "74161",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11C",
      "type": "8098",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "7410",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "7403",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2D",
      "type": "7404",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "7404",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "7404",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "4D",
      "type": "74123",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "7410",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15D",
      "type": "75110",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "17C",
      "type": "75110",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15B",
      "type": "75110",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "17D",
      "type": "75110",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "17B",
      "type": "75110",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15C",
      "type": "75110",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "75110",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2C",
      "type": "7400",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "4C",
      "type": "7400",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "5E",
      "type": "74132",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-2D-1",
      "type": "C",
      "confidence": "read",
      "value": "220PF",
      "page": "1"
    },
    {
      "ref": "C-4D-1",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-4D-2",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C-5E-1",
      "type": "C",
      "confidence": "read",
      "value": "2200PF",
      "page": "1"
    },
    {
      "ref": "C-6B-1",
      "type": "C",
      "confidence": "read",
      "value": "4700PF",
      "page": "1"
    },
    {
      "ref": "C-H-1",
      "type": "C",
      "confidence": "read",
      "value": "10UF",
      "page": "1"
    },
    {
      "ref": "C1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "L-2D-1",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "L-2D-2",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "L-2D-3",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-13B-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R-13B-2",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-13B-3",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-13B-4",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-13B-5",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-15B-1",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-15B-2",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-15B-3",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-15B-4",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-15C-1",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-15C-2",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-15C-3",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-15C-4",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-15D-1",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-15D-2",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-15D-3",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-15D-4",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-17B-1",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-17B-2",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-17B-3",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-17B-4",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-17C-1",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-17C-2",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-17C-3",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-17C-4",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-17D-1",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-17D-2",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-17D-3",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-17D-4",
      "type": "R",
      "confidence": "read",
      "value": "56OHM",
      "page": "1"
    },
    {
      "ref": "R-4D-1",
      "type": "R",
      "confidence": "read",
      "value": "33KOHM",
      "page": "1"
    },
    {
      "ref": "R-4D-2",
      "type": "R",
      "confidence": "read",
      "value": "33KOHM",
      "page": "1"
    },
    {
      "ref": "R-5E-1",
      "type": "R",
      "confidence": "read",
      "value": "330OHM",
      "page": "1"
    },
    {
      "ref": "R-6A-1",
      "type": "R",
      "confidence": "read",
      "value": "390OHM",
      "page": "1"
    },
    {
      "ref": "R-H-1",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    }
  ],
  "gates": [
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
      "id": "4C/11",
      "part": "4C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "2C/3",
      "part": "2C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "2C/6",
      "part": "2C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "2C/11",
      "part": "2C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "5E/11",
      "part": "5E",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "5E/8",
      "part": "5E",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6A/8",
      "part": "6A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8C/8",
      "part": "8C",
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
      "id": "8C/12",
      "part": "8C",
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
      "id": "8C/6",
      "part": "8C",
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
      "id": "6C/12",
      "part": "6C",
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
      "id": "6C/6",
      "part": "6C",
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
      "id": "2B/4",
      "part": "2B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "2B/6",
      "part": "2B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "2B/10",
      "part": "2B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "2B/2",
      "part": "2B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "2B/8",
      "part": "2B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "2B/12",
      "part": "2B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "2D/10",
      "part": "2D",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "2D/6",
      "part": "2D",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "2D/2",
      "part": "2D",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "2D/4",
      "part": "2D",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "2D/12",
      "part": "2D",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "2D/8",
      "part": "2D",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6B/2",
      "part": "6B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "6B/12",
      "part": "6B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "6B/10",
      "part": "6B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "6B/8",
      "part": "6B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6B/4",
      "part": "6B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "6B/6",
      "part": "6B",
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
      "name": "DA0",
      "active": "high",
      "pins": [
        {
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "8B.11",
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
          "at": "8B.12",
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
          "at": "8B.13",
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
          "at": "8B.14",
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
          "at": "8B.3",
          "confidence": "read"
        },
        {
          "at": "11C.12",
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
          "at": "8B.4",
          "confidence": "read"
        },
        {
          "at": "11C.14",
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
          "at": "8B.5",
          "confidence": "read"
        },
        {
          "at": "11D.12",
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
          "at": "8B.6",
          "confidence": "read"
        },
        {
          "at": "13C.6",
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
          "at": "11B.11",
          "confidence": "read"
        },
        {
          "at": "13C.4",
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
          "at": "11B.12",
          "confidence": "read"
        },
        {
          "at": "13C.10",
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
          "at": "11B.13",
          "confidence": "read"
        },
        {
          "at": "13C.14",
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
          "at": "11B.14",
          "confidence": "read"
        },
        {
          "at": "13C.2",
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
          "at": "11B.3",
          "confidence": "read"
        },
        {
          "at": "13C.12",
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
          "at": "11B.4",
          "confidence": "read"
        },
        {
          "at": "11C.10",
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
          "at": "11B.5",
          "confidence": "read"
        },
        {
          "at": "11C.4",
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
          "at": "11B.6",
          "confidence": "read"
        },
        {
          "at": "11C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EC2",
      "active": "low",
      "printed": "EC2~",
      "pins": [
        {
          "at": "8B.15",
          "confidence": "read"
        },
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "11B.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PH1",
      "active": "low",
      "printed": "PH1~",
      "pins": [
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "11B.1",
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
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "8B.2",
          "confidence": "read"
        },
        {
          "at": "11B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_9",
      "active": "none",
      "pins": [
        {
          "at": "8B.9",
          "confidence": "read"
        },
        {
          "at": "11B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BA",
      "active": "high",
      "pins": [
        {
          "at": "11B.9",
          "confidence": "read"
        },
        {
          "at": "P.37",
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
          "at": "4C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "M7",
      "active": "low",
      "printed": "M7~",
      "pins": [
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "4C.1",
          "confidence": "read"
        },
        {
          "at": "4D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_3",
      "active": "none",
      "pins": [
        {
          "at": "4C.3",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_2",
      "active": "none",
      "pins": [
        {
          "at": "6B.2",
          "confidence": "read"
        },
        {
          "at": "4B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "H",
      "active": "high",
      "pins": [
        {
          "at": "4B.2",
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
          "at": "4D.11",
          "confidence": "read"
        },
        {
          "at": "6D.9",
          "confidence": "read"
        },
        {
          "at": "6D.7",
          "confidence": "read"
        },
        {
          "at": "6D.10",
          "confidence": "read"
        },
        {
          "at": "17D.3",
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
          "at": "17B.3",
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
          "at": "17C.3",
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
          "at": "15D.3",
          "confidence": "inferred"
        },
        {
          "at": "15D.4",
          "confidence": "read"
        },
        {
          "at": "15D.10",
          "confidence": "read"
        },
        {
          "at": "15C.3",
          "confidence": "read"
        },
        {
          "at": "15C.4",
          "confidence": "read"
        },
        {
          "at": "15C.10",
          "confidence": "read"
        },
        {
          "at": "15B.3",
          "confidence": "read"
        },
        {
          "at": "15B.4",
          "confidence": "read"
        },
        {
          "at": "15B.10",
          "confidence": "read"
        },
        {
          "at": "13B.3",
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
          "at": "R-H-1.2",
          "confidence": "read"
        },
        {
          "at": "C-H-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MSD",
      "active": "high",
      "pins": [
        {
          "at": "4B.9",
          "confidence": "read"
        },
        {
          "at": "5E.13",
          "confidence": "read"
        },
        {
          "at": "6B.8",
          "confidence": "read"
        },
        {
          "at": "C-6B-1.1",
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
          "at": "11D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STRC",
      "active": "high",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "4B.8",
          "confidence": "read"
        },
        {
          "at": "5E.8",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S1",
      "active": "high",
      "pins": [
        {
          "at": "4B.3",
          "confidence": "read"
        },
        {
          "at": "2C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S2",
      "active": "high",
      "pins": [
        {
          "at": "4B.4",
          "confidence": "read"
        },
        {
          "at": "2C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_5",
      "active": "none",
      "pins": [
        {
          "at": "4B.5",
          "confidence": "read"
        },
        {
          "at": "2B.3",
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
          "at": "2B.4",
          "confidence": "read"
        },
        {
          "at": "2C.4",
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
          "at": "2B.5",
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
          "at": "2B.6",
          "confidence": "read"
        },
        {
          "at": "2C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S5",
      "active": "high",
      "pins": [
        {
          "at": "4B.10",
          "confidence": "read"
        },
        {
          "at": "4C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S6",
      "active": "high",
      "pins": [
        {
          "at": "4B.11",
          "confidence": "read"
        },
        {
          "at": "2C.13",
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
          "at": "2B.11",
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
          "at": "2B.10",
          "confidence": "read"
        },
        {
          "at": "2C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4B_13",
      "active": "none",
      "pins": [
        {
          "at": "4B.13",
          "confidence": "read"
        },
        {
          "at": "2B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "S8",
      "active": "low",
      "printed": "S8~",
      "pins": [
        {
          "at": "2B.2",
          "confidence": "read"
        },
        {
          "at": "4C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5E_12",
      "active": "none",
      "pins": [
        {
          "at": "5E.12",
          "confidence": "read"
        },
        {
          "at": "R-5E-1.1",
          "confidence": "read"
        },
        {
          "at": "C-5E-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "C-5E-1.2",
          "confidence": "read"
        },
        {
          "at": "C-6B-1.2",
          "confidence": "read"
        },
        {
          "at": "L-2D-1.2",
          "confidence": "read"
        },
        {
          "at": "L-2D-2.2",
          "confidence": "read"
        },
        {
          "at": "L-2D-3.2",
          "confidence": "read"
        },
        {
          "at": "C-2D-1.2",
          "confidence": "read"
        },
        {
          "at": "R-17D-1.2",
          "confidence": "read"
        },
        {
          "at": "R-17D-2.2",
          "confidence": "read"
        },
        {
          "at": "R-17D-3.2",
          "confidence": "read"
        },
        {
          "at": "R-17D-4.2",
          "confidence": "read"
        },
        {
          "at": "R-17B-1.2",
          "confidence": "read"
        },
        {
          "at": "R-17B-2.2",
          "confidence": "read"
        },
        {
          "at": "R-17B-3.2",
          "confidence": "read"
        },
        {
          "at": "R-17B-4.2",
          "confidence": "read"
        },
        {
          "at": "R-17C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-17C-2.2",
          "confidence": "read"
        },
        {
          "at": "R-17C-3.2",
          "confidence": "read"
        },
        {
          "at": "R-17C-4.2",
          "confidence": "read"
        },
        {
          "at": "R-15D-1.2",
          "confidence": "read"
        },
        {
          "at": "R-15D-2.2",
          "confidence": "read"
        },
        {
          "at": "R-15D-3.2",
          "confidence": "read"
        },
        {
          "at": "R-15D-4.2",
          "confidence": "read"
        },
        {
          "at": "R-15C-1.2",
          "confidence": "read"
        },
        {
          "at": "R-15C-2.2",
          "confidence": "read"
        },
        {
          "at": "R-15C-3.2",
          "confidence": "read"
        },
        {
          "at": "R-15C-4.2",
          "confidence": "read"
        },
        {
          "at": "R-15B-1.2",
          "confidence": "read"
        },
        {
          "at": "R-15B-2.2",
          "confidence": "read"
        },
        {
          "at": "R-15B-3.2",
          "confidence": "read"
        },
        {
          "at": "R-15B-4.2",
          "confidence": "read"
        },
        {
          "at": "R-13B-2.2",
          "confidence": "read"
        },
        {
          "at": "R-13B-3.2",
          "confidence": "read"
        },
        {
          "at": "R-13B-4.2",
          "confidence": "read"
        },
        {
          "at": "R-13B-5.2",
          "confidence": "read"
        },
        {
          "at": "C-H-1.2",
          "confidence": "read"
        },
        {
          "at": "P.56",
          "confidence": "read"
        },
        {
          "at": "P.57",
          "confidence": "read"
        },
        {
          "at": "C1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5E_11",
      "active": "none",
      "pins": [
        {
          "at": "5E.11",
          "confidence": "read"
        },
        {
          "at": "R-5E-1.2",
          "confidence": "read"
        },
        {
          "at": "5E.9",
          "confidence": "read"
        },
        {
          "at": "5E.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MS",
      "active": "low",
      "printed": "MS~",
      "pins": [
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "2D.11",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MS",
      "active": "high",
      "pins": [
        {
          "at": "2D.10",
          "confidence": "read"
        },
        {
          "at": "4D.1",
          "confidence": "read"
        },
        {
          "at": "2D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RG",
      "active": "low",
      "printed": "RG~",
      "pins": [
        {
          "at": "2D.5",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "13D.4",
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
          "at": "L-2D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WG",
      "active": "low",
      "printed": "WG~",
      "pins": [
        {
          "at": "2D.1",
          "confidence": "read"
        },
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "13D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2D_2",
      "active": "none",
      "pins": [
        {
          "at": "2D.2",
          "confidence": "read"
        },
        {
          "at": "L-2D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ONCYL",
      "active": "low",
      "printed": "ONCYL~",
      "pins": [
        {
          "at": "2D.3",
          "confidence": "read"
        },
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "2B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2D_4",
      "active": "none",
      "pins": [
        {
          "at": "2D.4",
          "confidence": "read"
        },
        {
          "at": "L-2D-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TEST",
      "active": "high",
      "pins": [
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "6B.13",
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
          "at": "6B.12",
          "confidence": "read"
        },
        {
          "at": "8C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "START",
      "active": "low",
      "printed": "START~",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "6B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_10",
      "active": "none",
      "pins": [
        {
          "at": "6B.10",
          "confidence": "read"
        },
        {
          "at": "8C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TAG3",
      "active": "high",
      "pins": [
        {
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "2D.12",
          "confidence": "read"
        },
        {
          "at": "C-2D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TAG3",
      "active": "low",
      "printed": "TAG3~",
      "pins": [
        {
          "at": "8C.8",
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
      "name": "4D_14",
      "active": "none",
      "pins": [
        {
          "at": "4D.14",
          "confidence": "read"
        },
        {
          "at": "C-4D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4D_15",
      "active": "none",
      "pins": [
        {
          "at": "4D.15",
          "confidence": "read"
        },
        {
          "at": "C-4D-1.2",
          "confidence": "read"
        },
        {
          "at": "R-4D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-4D-1.2",
          "confidence": "inferred"
        },
        {
          "at": "R-4D-2.2",
          "confidence": "inferred"
        },
        {
          "at": "R-6A-1.1",
          "confidence": "inferred"
        },
        {
          "at": "R-13B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-H-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TG3",
      "active": "low",
      "printed": "TG3~",
      "pins": [
        {
          "at": "4D.4",
          "confidence": "read"
        },
        {
          "at": "4D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4D_6",
      "active": "none",
      "pins": [
        {
          "at": "4D.6",
          "confidence": "read"
        },
        {
          "at": "C-4D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4D_7",
      "active": "none",
      "pins": [
        {
          "at": "4D.7",
          "confidence": "read"
        },
        {
          "at": "C-4D-2.2",
          "confidence": "read"
        },
        {
          "at": "R-4D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RTZ",
      "active": "low",
      "printed": "RTZ~",
      "pins": [
        {
          "at": "4D.12",
          "confidence": "read"
        },
        {
          "at": "13D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CYLEN",
      "active": "low",
      "printed": "CYLEN~",
      "pins": [
        {
          "at": "2C.3",
          "confidence": "read"
        },
        {
          "at": "13C.1",
          "confidence": "read"
        },
        {
          "at": "13C.15",
          "confidence": "read"
        },
        {
          "at": "11C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HEADE",
      "active": "low",
      "printed": "HEADE~",
      "pins": [
        {
          "at": "4C.8",
          "confidence": "read"
        },
        {
          "at": "11C.15",
          "confidence": "read"
        },
        {
          "at": "11D.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TAG2",
      "active": "low",
      "printed": "TAG2~",
      "pins": [
        {
          "at": "2C.11",
          "confidence": "read"
        },
        {
          "at": "15B.5",
          "confidence": "read"
        },
        {
          "at": "15B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2C_6",
      "active": "none",
      "pins": [
        {
          "at": "2C.6",
          "confidence": "read"
        },
        {
          "at": "2B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2B_8",
      "active": "none",
      "pins": [
        {
          "at": "2B.8",
          "confidence": "read"
        },
        {
          "at": "6A.9",
          "confidence": "read"
        },
        {
          "at": "6A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TAG1",
      "active": "low",
      "printed": "TAG1~",
      "pins": [
        {
          "at": "6A.8",
          "confidence": "read"
        },
        {
          "at": "R-6A-1.2",
          "confidence": "read"
        },
        {
          "at": "15B.1",
          "confidence": "read"
        },
        {
          "at": "15B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MARG",
      "active": "high",
      "pins": [
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "6B.3",
          "confidence": "read"
        },
        {
          "at": "6D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MARG",
      "active": "low",
      "printed": "MARG~",
      "pins": [
        {
          "at": "6B.4",
          "confidence": "read"
        },
        {
          "at": "8D.12",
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
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "6B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6B_6",
      "active": "none",
      "pins": [
        {
          "at": "6B.6",
          "confidence": "read"
        },
        {
          "at": "4C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MDB2",
      "active": "high",
      "pins": [
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "4C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4C_11",
      "active": "none",
      "pins": [
        {
          "at": "4C.11",
          "confidence": "read"
        },
        {
          "at": "2D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "2D_8",
      "active": "none",
      "pins": [
        {
          "at": "2D.8",
          "confidence": "read"
        },
        {
          "at": "6D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6D_14",
      "active": "none",
      "pins": [
        {
          "at": "6D.14",
          "confidence": "read"
        },
        {
          "at": "8D.15",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6D_13",
      "active": "none",
      "pins": [
        {
          "at": "6D.13",
          "confidence": "read"
        },
        {
          "at": "8D.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6D_12",
      "active": "none",
      "pins": [
        {
          "at": "6D.12",
          "confidence": "read"
        },
        {
          "at": "8D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C0",
      "active": "low",
      "printed": "C0~",
      "pins": [
        {
          "at": "8D.1",
          "confidence": "read"
        },
        {
          "at": "8C.2",
          "confidence": "read"
        },
        {
          "at": "8C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C1",
      "active": "low",
      "printed": "C1~",
      "pins": [
        {
          "at": "8D.2",
          "confidence": "read"
        },
        {
          "at": "8C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C2",
      "active": "low",
      "printed": "C2~",
      "pins": [
        {
          "at": "8D.3",
          "confidence": "read"
        },
        {
          "at": "6C.13",
          "confidence": "read"
        },
        {
          "at": "8C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C3",
      "active": "low",
      "printed": "C3~",
      "pins": [
        {
          "at": "8D.4",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C4",
      "active": "low",
      "printed": "C4~",
      "pins": [
        {
          "at": "8D.5",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C5",
      "active": "low",
      "printed": "C5~",
      "pins": [
        {
          "at": "8D.6",
          "confidence": "read"
        },
        {
          "at": "8C.13",
          "confidence": "read"
        },
        {
          "at": "6C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C6",
      "active": "low",
      "printed": "C6~",
      "pins": [
        {
          "at": "8D.7",
          "confidence": "read"
        },
        {
          "at": "6C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "C7",
      "active": "low",
      "printed": "C7~",
      "pins": [
        {
          "at": "8D.9",
          "confidence": "read"
        },
        {
          "at": "6C.2",
          "confidence": "read"
        },
        {
          "at": "6C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SP",
      "active": "high",
      "pins": [
        {
          "at": "8C.12",
          "confidence": "read"
        },
        {
          "at": "11D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SM",
      "active": "high",
      "pins": [
        {
          "at": "6C.12",
          "confidence": "read"
        },
        {
          "at": "11D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DP",
      "active": "high",
      "pins": [
        {
          "at": "8C.6",
          "confidence": "read"
        },
        {
          "at": "11D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DM",
      "active": "high",
      "pins": [
        {
          "at": "6C.6",
          "confidence": "read"
        },
        {
          "at": "11D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MSP",
      "active": "high",
      "pins": [
        {
          "at": "P.4",
          "confidence": "read"
        },
        {
          "at": "11C.2",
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
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "13D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B0",
      "active": "low",
      "printed": "B0~",
      "pins": [
        {
          "at": "13C.7",
          "confidence": "read"
        },
        {
          "at": "11C.11",
          "confidence": "read"
        },
        {
          "at": "13D.3",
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
      "name": "B1",
      "active": "low",
      "printed": "B1~",
      "pins": [
        {
          "at": "13C.5",
          "confidence": "read"
        },
        {
          "at": "11C.13",
          "confidence": "read"
        },
        {
          "at": "13D.5",
          "confidence": "read"
        },
        {
          "at": "17D.5",
          "confidence": "read"
        },
        {
          "at": "17D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B2",
      "active": "low",
      "printed": "B2~",
      "pins": [
        {
          "at": "13C.9",
          "confidence": "read"
        },
        {
          "at": "11D.9",
          "confidence": "read"
        },
        {
          "at": "11D.11",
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
      "name": "B3",
      "active": "low",
      "printed": "B3~",
      "pins": [
        {
          "at": "13C.13",
          "confidence": "read"
        },
        {
          "at": "11D.3",
          "confidence": "read"
        },
        {
          "at": "17B.5",
          "confidence": "read"
        },
        {
          "at": "17B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B4",
      "active": "low",
      "printed": "B4~",
      "pins": [
        {
          "at": "13C.3",
          "confidence": "read"
        },
        {
          "at": "13D.7",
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
      "name": "B5",
      "active": "low",
      "printed": "B5~",
      "pins": [
        {
          "at": "13C.11",
          "confidence": "read"
        },
        {
          "at": "17C.5",
          "confidence": "read"
        },
        {
          "at": "17C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B6",
      "active": "low",
      "printed": "B6~",
      "pins": [
        {
          "at": "11C.9",
          "confidence": "read"
        },
        {
          "at": "13D.9",
          "confidence": "read"
        },
        {
          "at": "15D.1",
          "confidence": "read"
        },
        {
          "at": "15D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B7",
      "active": "low",
      "printed": "B7~",
      "pins": [
        {
          "at": "11C.5",
          "confidence": "read"
        },
        {
          "at": "11D.7",
          "confidence": "read"
        },
        {
          "at": "15D.5",
          "confidence": "read"
        },
        {
          "at": "15D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B8",
      "active": "low",
      "printed": "B8~",
      "pins": [
        {
          "at": "11C.7",
          "confidence": "read"
        },
        {
          "at": "11D.5",
          "confidence": "read"
        },
        {
          "at": "15C.1",
          "confidence": "read"
        },
        {
          "at": "15C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B9",
      "active": "low",
      "printed": "B9~",
      "pins": [
        {
          "at": "11C.3",
          "confidence": "read"
        },
        {
          "at": "15C.5",
          "confidence": "read"
        },
        {
          "at": "15C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "INHIBIT",
      "active": "low",
      "printed": "INHIBIT~",
      "pins": [
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "13B.5",
          "confidence": "read"
        },
        {
          "at": "13B.6",
          "confidence": "read"
        },
        {
          "at": "R-13B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B0L",
      "active": "high",
      "pins": [
        {
          "at": "17D.12",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "R-17D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B0L",
      "active": "low",
      "printed": "B0L~",
      "pins": [
        {
          "at": "17D.13",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        },
        {
          "at": "R-17D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B1L",
      "active": "high",
      "pins": [
        {
          "at": "17D.9",
          "confidence": "read"
        },
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "R-17D-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B1L",
      "active": "low",
      "printed": "B1L~",
      "pins": [
        {
          "at": "17D.8",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "R-17D-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B2L",
      "active": "high",
      "pins": [
        {
          "at": "17B.12",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "R-17B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B2L",
      "active": "low",
      "printed": "B2L~",
      "pins": [
        {
          "at": "17B.13",
          "confidence": "read"
        },
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "R-17B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B3L",
      "active": "high",
      "pins": [
        {
          "at": "17B.9",
          "confidence": "read"
        },
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "R-17B-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B3L",
      "active": "low",
      "printed": "B3L~",
      "pins": [
        {
          "at": "17B.8",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        },
        {
          "at": "R-17B-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B4L",
      "active": "high",
      "pins": [
        {
          "at": "17C.12",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "R-17C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B4L",
      "active": "low",
      "printed": "B4L~",
      "pins": [
        {
          "at": "17C.13",
          "confidence": "read"
        },
        {
          "at": "P.86",
          "confidence": "read"
        },
        {
          "at": "R-17C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B5L",
      "active": "high",
      "pins": [
        {
          "at": "17C.9",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        },
        {
          "at": "R-17C-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B5L",
      "active": "low",
      "printed": "B5L~",
      "pins": [
        {
          "at": "17C.8",
          "confidence": "read"
        },
        {
          "at": "P.84",
          "confidence": "read"
        },
        {
          "at": "R-17C-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B6L",
      "active": "high",
      "pins": [
        {
          "at": "15D.12",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        },
        {
          "at": "R-15D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B6L",
      "active": "low",
      "printed": "B6L~",
      "pins": [
        {
          "at": "15D.13",
          "confidence": "read"
        },
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "R-15D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B7L",
      "active": "high",
      "pins": [
        {
          "at": "15D.9",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        },
        {
          "at": "R-15D-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B7L",
      "active": "low",
      "printed": "B7L~",
      "pins": [
        {
          "at": "15D.8",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        },
        {
          "at": "R-15D-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B8L",
      "active": "high",
      "pins": [
        {
          "at": "15C.12",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        },
        {
          "at": "R-15C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B8L",
      "active": "low",
      "printed": "B8L~",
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
          "at": "R-15C-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B9L",
      "active": "high",
      "pins": [
        {
          "at": "15C.9",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        },
        {
          "at": "R-15C-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "B9L",
      "active": "low",
      "printed": "B9L~",
      "pins": [
        {
          "at": "15C.8",
          "confidence": "read"
        },
        {
          "at": "P.76",
          "confidence": "read"
        },
        {
          "at": "R-15C-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TAG1L",
      "active": "high",
      "pins": [
        {
          "at": "15B.12",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "R-15B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TAG1L",
      "active": "low",
      "printed": "TAG1L~",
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
          "at": "R-15B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TAG2L",
      "active": "high",
      "pins": [
        {
          "at": "15B.9",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "R-15B-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TAG2L",
      "active": "low",
      "printed": "TAG2L~",
      "pins": [
        {
          "at": "15B.8",
          "confidence": "read"
        },
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "R-15B-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TAG3L",
      "active": "high",
      "pins": [
        {
          "at": "13B.12",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        },
        {
          "at": "R-13B-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TAG3L",
      "active": "low",
      "printed": "TAG3L~",
      "pins": [
        {
          "at": "13B.13",
          "confidence": "read"
        },
        {
          "at": "P.70",
          "confidence": "read"
        },
        {
          "at": "R-13B-3.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OPENCL",
      "active": "high",
      "pins": [
        {
          "at": "13B.9",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "R-13B-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "OPENCL",
      "active": "low",
      "printed": "OPENCL~",
      "pins": [
        {
          "at": "13B.8",
          "confidence": "read"
        },
        {
          "at": "P.68",
          "confidence": "read"
        },
        {
          "at": "R-13B-5.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "-5V",
      "active": "none",
      "supply": true,
      "pins": [
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "P.59",
          "confidence": "read"
        },
        {
          "at": "C1.2",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1079",
    "partNumber": "322160",
    "title": "SMD Transmitter",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "SMD transmitter.",
    "printVersion": "V",
    "ecoVersion": "_",
    "printVersions": [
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
    "releaseDate": "01. Jan. 1981",
    "leds": [
      {
        "id": "LED1",
        "color": "red",
        "text": "LED1 (red) -"
      },
      {
        "id": "LED2",
        "color": "red",
        "text": "LED2 (red) -"
      },
      {
        "id": "LED3",
        "color": "red",
        "text": "LED3 (red) -"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "releaseDate": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1079-smd-transmitter-files/sources/2A79-p95.png",
      "title": "2A79 SMD TRANSMITTER (book page 95)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 95,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "SMD TRANSMITTER",
      "source": 1,
      "sheetNumber": "2A79"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 479,
      "y": 176,
      "width": 126,
      "height": 478,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0.723
    },
    {
      "source": 1,
      "x": 1164,
      "y": 183,
      "width": 123,
      "height": 477,
      "kind": "chip",
      "ref": "4B",
      "by": "tool",
      "score": 0.829
    },
    {
      "source": 1,
      "x": 472,
      "y": 826,
      "width": 125,
      "height": 474,
      "kind": "chip",
      "ref": "11B",
      "by": "tool",
      "score": 0.868
    },
    {
      "source": 1,
      "x": 1855,
      "y": 1867,
      "width": 93,
      "height": 330,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0.762
    },
    {
      "source": 1,
      "x": 467,
      "y": 1473,
      "width": 63,
      "height": 355,
      "kind": "chip",
      "ref": "13C",
      "by": "tool",
      "score": 0.896
    },
    {
      "source": 1,
      "x": 974,
      "y": 1476,
      "width": 63,
      "height": 356,
      "kind": "chip",
      "ref": "13D",
      "by": "tool",
      "score": 0.528
    },
    {
      "source": 1,
      "x": 1621,
      "y": 1865,
      "width": 91,
      "height": 358,
      "kind": "chip",
      "ref": "6D",
      "by": "tool",
      "score": 0.54
    },
    {
      "source": 1,
      "x": 970,
      "y": 1917,
      "width": 63,
      "height": 255,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0.736
    },
    {
      "source": 1,
      "x": 968,
      "y": 2168,
      "width": 64,
      "height": 107,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 464,
      "y": 1913,
      "width": 63,
      "height": 245,
      "kind": "chip",
      "ref": "11C",
      "by": "tool",
      "score": 0.759
    },
    {
      "source": 1,
      "x": 462,
      "y": 2159,
      "width": 64,
      "height": 109,
      "kind": "chip",
      "ref": "11C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2833,
      "y": 1198,
      "width": 34,
      "height": 93,
      "kind": "gate",
      "ref": "6C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.35
    },
    {
      "source": 1,
      "x": 2829,
      "y": 1491,
      "width": 33,
      "height": 94,
      "kind": "gate",
      "ref": "6C",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1831,
      "y": 1500,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "6A",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.484
    },
    {
      "source": 1,
      "x": 1157,
      "y": 1273,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "2D",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.62
    },
    {
      "source": 1,
      "x": 829,
      "y": 917,
      "width": 37,
      "height": 65,
      "kind": "gate",
      "ref": "2D",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.563
    },
    {
      "source": 1,
      "x": 1840,
      "y": 587,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "ref": "2D",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.57
    },
    {
      "source": 1,
      "x": 1502,
      "y": 2160,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "2D",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.514
    },
    {
      "source": 1,
      "x": 1158,
      "y": 1037,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "2D",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.694
    },
    {
      "source": 1,
      "x": 1157,
      "y": 1156,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "2D",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.655
    },
    {
      "source": 1,
      "x": 1740,
      "y": 1777,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "6B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.473
    },
    {
      "source": 1,
      "x": 832,
      "y": 1005,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "6B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.52
    },
    {
      "source": 1,
      "x": 1048,
      "y": 181,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "6B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.631
    },
    {
      "source": 1,
      "x": 1294,
      "y": 2233,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "6B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.58
    },
    {
      "source": 1,
      "x": 1425,
      "y": 879,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "6B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.606
    },
    {
      "source": 1,
      "x": 1545,
      "y": 717,
      "width": 33,
      "height": 59,
      "kind": "gate",
      "ref": "6B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.619
    },
    {
      "source": 1,
      "x": 1549,
      "y": 363,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "2B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.638
    },
    {
      "source": 1,
      "x": 1399,
      "y": 539,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "2B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.624
    },
    {
      "source": 1,
      "x": 1547,
      "y": 599,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "ref": "2B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.554
    },
    {
      "source": 1,
      "x": 1716,
      "y": 1395,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "ref": "2B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.672
    },
    {
      "source": 1,
      "x": 1402,
      "y": 302,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "2B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.674
    },
    {
      "source": 1,
      "x": 1597,
      "y": 1568,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "2B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.564
    },
    {
      "source": 1,
      "x": 1842,
      "y": 323,
      "width": 91,
      "height": 181,
      "kind": "chip",
      "ref": "4D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1838,
      "y": 779,
      "width": 92,
      "height": 183,
      "kind": "chip",
      "ref": "4D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1600,
      "y": 896,
      "width": 34,
      "height": 94,
      "kind": "gate",
      "ref": "8C",
      "gate": 1,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2833,
      "y": 1051,
      "width": 34,
      "height": 93,
      "kind": "gate",
      "ref": "8C",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2830,
      "y": 1344,
      "width": 35,
      "height": 95,
      "kind": "gate",
      "ref": "8C",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2240,
      "y": 1663,
      "width": 90,
      "height": 92,
      "kind": "gate",
      "ref": "15D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.36
    },
    {
      "source": 1,
      "x": 2242,
      "y": 1456,
      "width": 90,
      "height": 92,
      "kind": "gate",
      "ref": "15D",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.301
    },
    {
      "source": 1,
      "x": 2245,
      "y": 1252,
      "width": 89,
      "height": 90,
      "kind": "gate",
      "ref": "17C",
      "gateKind": "not",
      "by": "tool",
      "score": 0.402
    },
    {
      "source": 1,
      "x": 2247,
      "y": 1046,
      "width": 90,
      "height": 92,
      "kind": "gate",
      "ref": "17C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2959,
      "y": 431,
      "width": 92,
      "height": 92,
      "kind": "gate",
      "ref": "15B",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.301
    },
    {
      "source": 1,
      "x": 2960,
      "y": 223,
      "width": 93,
      "height": 92,
      "kind": "gate",
      "ref": "15B",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.326
    },
    {
      "source": 1,
      "x": 2254,
      "y": 219,
      "width": 92,
      "height": 93,
      "kind": "gate",
      "ref": "17D",
      "gateKind": "not",
      "by": "tool",
      "score": 0.324
    },
    {
      "source": 1,
      "x": 2252,
      "y": 426,
      "width": 91,
      "height": 92,
      "kind": "gate",
      "ref": "17D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2251,
      "y": 633,
      "width": 90,
      "height": 92,
      "kind": "gate",
      "ref": "17B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2248,
      "y": 840,
      "width": 91,
      "height": 91,
      "kind": "gate",
      "ref": "17B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2237,
      "y": 1869,
      "width": 92,
      "height": 93,
      "kind": "gate",
      "ref": "15C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2235,
      "y": 2075,
      "width": 91,
      "height": 93,
      "kind": "gate",
      "ref": "15C",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2956,
      "y": 637,
      "width": 92,
      "height": 93,
      "kind": "gate",
      "ref": "13B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2954,
      "y": 845,
      "width": 92,
      "height": 91,
      "kind": "gate",
      "ref": "13B",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 95,
        "sheetNumber": "2A79",
        "revision": "1079/V",
        "title": "SMD TRANSMITTER",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322160-1.jpg",
        "catalogueFile": "322160/322160-Component Side - PCB Version V.jpg",
        "side": "component",
        "version": "V",
        "caption": "Component side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322160-2.jpg",
        "catalogueFile": "322160/322160-Solder Side - PCB Version V.jpg",
        "side": "solder",
        "version": "V",
        "caption": "Solder side, PCB version V"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322160.html",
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
      "x": 479,
      "y": 176,
      "width": 126,
      "height": 478,
      "kind": "chip",
      "code": "8B",
      "type": "74165",
      "score": 0.723,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74165 written in the box",
      "found": {
        "x": 477,
        "y": 120,
        "width": 139,
        "height": 613
      }
    },
    {
      "source": 1,
      "x": 1164,
      "y": 183,
      "width": 123,
      "height": 477,
      "kind": "chip",
      "code": "4B",
      "type": "74164",
      "readBy": "a person, 2026-12-24",
      "score": 0.829,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74164 written in the box",
      "found": {
        "x": 1167,
        "y": 132,
        "width": 126,
        "height": 549
      }
    },
    {
      "source": 1,
      "x": 472,
      "y": 826,
      "width": 125,
      "height": 474,
      "kind": "chip",
      "code": "11B",
      "type": "74165",
      "score": 0.868,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74165 written in the box",
      "found": {
        "x": 478,
        "y": 770,
        "width": 119,
        "height": 552
      }
    },
    {
      "source": 1,
      "x": 1855,
      "y": 1867,
      "width": 93,
      "height": 330,
      "kind": "chip",
      "code": "8D",
      "type": "7442",
      "readBy": "a person, 2026-12-24",
      "score": 0.762,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7442 written in the box",
      "found": {
        "x": 1854,
        "y": 1845,
        "width": 105,
        "height": 355
      }
    },
    {
      "source": 1,
      "x": 467,
      "y": 1473,
      "width": 63,
      "height": 355,
      "kind": "chip",
      "code": "13C",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.896,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8098 written at its foot",
      "found": {
        "x": 463,
        "y": 1443,
        "width": 78,
        "height": 399
      }
    },
    {
      "source": 1,
      "x": 974,
      "y": 1476,
      "width": 63,
      "height": 356,
      "kind": "chip",
      "code": "13D",
      "type": "8097",
      "readBy": "a person, 2026-12-24",
      "score": 0.528,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "bus driver, 8097 written at its foot",
      "found": {
        "x": 965,
        "y": 1462,
        "width": 82,
        "height": 328
      }
    },
    {
      "source": 1,
      "x": 1621,
      "y": 1865,
      "width": 91,
      "height": 358,
      "kind": "chip",
      "code": "6D",
      "type": "74161",
      "readBy": "a person, 2026-12-24",
      "score": 0.54,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74161 written in the box",
      "found": {
        "x": 1619,
        "y": 1889,
        "width": 87,
        "height": 283
      }
    },
    {
      "source": 1,
      "x": 970,
      "y": 1917,
      "width": 63,
      "height": 255,
      "kind": "chip",
      "code": "11D",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.736,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "the four-driver part of bus driver 11D; the outline is split by a line and 8098 is written at the foot of the lower part",
      "found": {
        "x": 971,
        "y": 1906,
        "width": 62,
        "height": 272
      }
    },
    {
      "source": 1,
      "x": 464,
      "y": 1913,
      "width": 63,
      "height": 245,
      "kind": "chip",
      "code": "11C",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0.759,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "the four-driver part of bus driver 11C; the outline is split by a line and 8098 is written at the foot of the lower part",
      "found": {
        "x": 468,
        "y": 1900,
        "width": 60,
        "height": 267
      }
    },
    {
      "source": 1,
      "x": 1840,
      "y": 784,
      "width": 91,
      "height": 196,
      "kind": "gate",
      "gate": "other",
      "code": "4D",
      "score": 0.363,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "one-shot half 4D found as a gate; it has its own chip box"
    },
    {
      "source": 1,
      "x": 966,
      "y": 2075,
      "width": 66,
      "height": 101,
      "kind": "gate",
      "gate": "buffer",
      "code": "11D",
      "type": "8098",
      "readBy": "carried from chip box 8 at 11D, settled by a person",
      "score": 0.343,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of bus driver 11D across its dividing line, found as a gate; both parts have their own chip box"
    },
    {
      "source": 1,
      "x": 467,
      "y": 1705,
      "width": 61,
      "height": 66,
      "kind": "gate",
      "gate": "buffer",
      "code": "13C",
      "type": "8098",
      "readBy": "carried from chip box 5 at 13C, settled by a person",
      "score": 0.524,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of bus driver 13C found as a gate; the chip has its own box"
    },
    {
      "source": 1,
      "x": 2833,
      "y": 1198,
      "width": 34,
      "height": 93,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.35,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; type from the parts list (2 pk 7410: 8C, 6C)",
      "found": {
        "x": 2829,
        "y": 1191,
        "width": 50,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 2240,
      "y": 1663,
      "width": 90,
      "height": 92,
      "kind": "gate",
      "gate": "not",
      "code": "15D",
      "readBy": "a person, 2026-12-24",
      "score": 0.36,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty",
      "found": {
        "x": 2287,
        "y": 1675,
        "width": 54,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1160,
      "y": 817,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "5E",
      "readBy": "a person, 2026-12-24",
      "score": 0.378,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 5E, 2C and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1154,
        "y": 785,
        "width": 41,
        "height": 82
      }
    },
    {
      "source": 1,
      "x": 471,
      "y": 2153,
      "width": 54,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "1C",
      "score": 0.404,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of the two-driver part of bus driver 11C found as a gate; the part has its own chip box"
    },
    {
      "source": 1,
      "x": 952,
      "y": 831,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "5E",
      "readBy": "a person, 2026-12-24",
      "score": 0.451,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 5E, 2C and the drawing does not say which is which, type left empty",
      "found": {
        "x": 944,
        "y": 807,
        "width": 44,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 975,
      "y": 2154,
      "width": 54,
      "height": 56,
      "kind": "gate",
      "gate": "not",
      "score": 0.426,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of the two-driver part of bus driver 11D found as a gate; the part has its own chip box"
    },
    {
      "source": 1,
      "x": 1597,
      "y": 1395,
      "width": 35,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "readBy": "a person, 2026-12-24",
      "score": 0.508,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 5E, 2C and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1595,
        "y": 1399,
        "width": 45,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2245,
      "y": 1252,
      "width": 89,
      "height": 90,
      "kind": "gate",
      "gate": "not",
      "code": "17C",
      "readBy": "a person, 2026-12-24",
      "score": 0.402,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty",
      "found": {
        "x": 2300,
        "y": 1285,
        "width": 42,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 484,
      "y": 2203,
      "width": 44,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "1C",
      "score": 0.503,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of the two-driver part of bus driver 11C found as a gate; the part has its own chip box"
    },
    {
      "source": 1,
      "x": 1601,
      "y": 1043,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "readBy": "a person, 2026-12-24",
      "score": 0.543,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 5E, 2C and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1600,
        "y": 1050,
        "width": 43,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1831,
      "y": 1500,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "6A",
      "type": "7403",
      "readBy": "a person, 2026-12-24",
      "score": 0.484,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector NAND gate (box with a double line); type from the parts list (1 pk 7403)",
      "found": {
        "x": 1830,
        "y": 1495,
        "width": 37,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 2238,
      "y": 1674,
      "width": 35,
      "height": 73,
      "kind": "gate",
      "gate": "nand",
      "code": "5B",
      "score": 0.396,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the inner box with the code 15D of a line driver found as a gate; the whole driver half has its own box"
    },
    {
      "source": 1,
      "x": 1412,
      "y": 2248,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "readBy": "a person, 2026-12-24",
      "score": 0.408,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 5E, 2C and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1410,
        "y": 2255,
        "width": 39,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2242,
      "y": 1456,
      "width": 90,
      "height": 92,
      "kind": "gate",
      "gate": "nand",
      "code": "15D",
      "readBy": "a person, 2026-12-24",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty",
      "found": {
        "x": 2241,
        "y": 1469,
        "width": 35,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1600,
      "y": 1159,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "readBy": "a person, 2026-12-24",
      "score": 0.42,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 5E, 2C and the drawing does not say which is which, type left empty; the code is read as 4C at close-up",
      "found": {
        "x": 1601,
        "y": 1170,
        "width": 42,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1157,
      "y": 1273,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.62,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1157,
        "y": 1273,
        "width": 35,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1740,
      "y": 1777,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.473,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1741,
        "y": 1778,
        "width": 35,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1549,
      "y": 363,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.638,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1550,
        "y": 367,
        "width": 40,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 832,
      "y": 1005,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.52,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 832,
        "y": 1006,
        "width": 37,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2959,
      "y": 431,
      "width": 92,
      "height": 92,
      "kind": "gate",
      "gate": "nand",
      "code": "15B",
      "readBy": "a person, 2026-12-24",
      "score": 0.301,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty",
      "found": {
        "x": 2957,
        "y": 461,
        "width": 42,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1048,
      "y": 181,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.631,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1049,
        "y": 181,
        "width": 36,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1294,
      "y": 2233,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.58,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1298,
        "y": 2235,
        "width": 34,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 1399,
      "y": 539,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.624,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1401,
        "y": 541,
        "width": 35,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 829,
      "y": 917,
      "width": 37,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.563,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 834,
        "y": 920,
        "width": 34,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 1425,
      "y": 879,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.606,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1428,
        "y": 882,
        "width": 36,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1547,
      "y": 599,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1549,
        "y": 602,
        "width": 35,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1840,
      "y": 587,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.57,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1842,
        "y": 590,
        "width": 34,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1716,
      "y": 1395,
      "width": 32,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.672,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1717,
        "y": 1398,
        "width": 34,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 1502,
      "y": 2160,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.514,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1503,
        "y": 2165,
        "width": 38,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 3014,
      "y": 436,
      "width": 42,
      "height": 46,
      "kind": "gate",
      "gate": "not",
      "score": 0.347,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "piece of the triangle of line driver 15B found as a gate; the whole driver half has its own box"
    },
    {
      "source": 1,
      "x": 928,
      "y": 180,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "4C",
      "readBy": "a person, 2026-12-24",
      "score": 0.427,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 5E, 2C and the drawing does not say which is which, type left empty",
      "found": {
        "x": 928,
        "y": 186,
        "width": 35,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 858,
      "y": 1015,
      "width": 41,
      "height": 46,
      "kind": "gate",
      "gate": "nand",
      "code": "6B",
      "score": 0.331,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin number 8 and the output wire beside inverter 6B, not a symbol; the gate has its own box"
    },
    {
      "source": 1,
      "x": 1158,
      "y": 1037,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.694,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1160,
        "y": 1044,
        "width": 36,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1402,
      "y": 302,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.674,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1405,
        "y": 308,
        "width": 35,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 2254,
      "y": 219,
      "width": 92,
      "height": 93,
      "kind": "gate",
      "gate": "not",
      "code": "17D",
      "readBy": "a person, 2026-12-24",
      "score": 0.324,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty",
      "found": {
        "x": 2312,
        "y": 225,
        "width": 37,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 1597,
      "y": 1568,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "2B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.564,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1598,
        "y": 1575,
        "width": 38,
        "height": 47
      }
    },
    {
      "source": 1,
      "x": 3044,
      "y": 649,
      "width": 35,
      "height": 50,
      "kind": "gate",
      "gate": "nand",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin numbers 12 and 13 beside line driver 13B, not a symbol"
    },
    {
      "source": 1,
      "x": 2325,
      "y": 1673,
      "width": 34,
      "height": 51,
      "kind": "gate",
      "gate": "nand",
      "score": 0.407,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin numbers 9 and 8 beside line driver 15D, not a symbol"
    },
    {
      "source": 1,
      "x": 1545,
      "y": 717,
      "width": 33,
      "height": 59,
      "kind": "gate",
      "gate": "not",
      "code": "6B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.619,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1547,
        "y": 721,
        "width": 32,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 1157,
      "y": 1156,
      "width": 34,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "2D",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.655,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list (3 pk 7404: 6B, 2D, 2B)",
      "found": {
        "x": 1161,
        "y": 1162,
        "width": 33,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 1600,
      "y": 1277,
      "width": 33,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "2C",
      "readBy": "a person, 2026-12-24",
      "score": 0.423,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; the parts list has 2 pk 7400 and 1 pk 74132 for the packs 4C, 5E, 2C and the drawing does not say which is which, type left empty",
      "found": {
        "x": 1601,
        "y": 1285,
        "width": 32,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2960,
      "y": 223,
      "width": 93,
      "height": 92,
      "kind": "gate",
      "gate": "nand",
      "code": "15B",
      "readBy": "a person, 2026-12-24",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty",
      "found": {
        "x": 2960,
        "y": 233,
        "width": 36,
        "height": 42
      }
    },
    {
      "source": 1,
      "x": 2324,
      "y": 2089,
      "width": 28,
      "height": 51,
      "kind": "gate",
      "gate": "nand",
      "score": 0.302,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "box over the pin numbers 9 and 8 beside line driver 15C, not a symbol"
    },
    {
      "source": 1,
      "x": 1842,
      "y": 323,
      "width": 91,
      "height": 181,
      "kind": "chip",
      "code": "4D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual one-shot; no type in the box; type from the parts list (1 pk 74123)"
    },
    {
      "source": 1,
      "x": 1838,
      "y": 779,
      "width": 92,
      "height": 183,
      "kind": "chip",
      "code": "4D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a dual one-shot; no type in the box; type from the parts list (1 pk 74123)"
    },
    {
      "source": 1,
      "x": 462,
      "y": 2159,
      "width": 64,
      "height": 109,
      "kind": "chip",
      "code": "11C",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "the two-driver part of bus driver 11C (pins 12 to 11 and 14 to 13), 8098 written at its foot"
    },
    {
      "source": 1,
      "x": 968,
      "y": 2168,
      "width": 64,
      "height": 107,
      "kind": "chip",
      "code": "11D",
      "type": "8098",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "the two-driver part of bus driver 11D (pins 12 to 11 and 14 to 13), 8098 written at its foot"
    },
    {
      "source": 1,
      "x": 1600,
      "y": 896,
      "width": 34,
      "height": 94,
      "kind": "gate",
      "code": "8C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list (2 pk 7410: 8C, 6C)"
    },
    {
      "source": 1,
      "x": 2833,
      "y": 1051,
      "width": 34,
      "height": 93,
      "kind": "gate",
      "code": "8C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list (2 pk 7410: 8C, 6C)"
    },
    {
      "source": 1,
      "x": 2830,
      "y": 1344,
      "width": 35,
      "height": 95,
      "kind": "gate",
      "code": "8C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list (2 pk 7410: 8C, 6C)"
    },
    {
      "source": 1,
      "x": 2829,
      "y": 1491,
      "width": 33,
      "height": 94,
      "kind": "gate",
      "code": "6C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list (2 pk 7410: 8C, 6C)"
    },
    {
      "source": 1,
      "x": 2252,
      "y": 426,
      "width": 91,
      "height": 92,
      "kind": "gate",
      "code": "17D",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty"
    },
    {
      "source": 1,
      "x": 2251,
      "y": 633,
      "width": 90,
      "height": 92,
      "kind": "gate",
      "code": "17B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty"
    },
    {
      "source": 1,
      "x": 2248,
      "y": 840,
      "width": 91,
      "height": 91,
      "kind": "gate",
      "code": "17B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty"
    },
    {
      "source": 1,
      "x": 2247,
      "y": 1046,
      "width": 90,
      "height": 92,
      "kind": "gate",
      "code": "17C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty"
    },
    {
      "source": 1,
      "x": 2237,
      "y": 1869,
      "width": 92,
      "height": 93,
      "kind": "gate",
      "code": "15C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty"
    },
    {
      "source": 1,
      "x": 2235,
      "y": 2075,
      "width": 91,
      "height": 93,
      "kind": "gate",
      "code": "15C",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty"
    },
    {
      "source": 1,
      "x": 2956,
      "y": 637,
      "width": 92,
      "height": 93,
      "kind": "gate",
      "code": "13B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty"
    },
    {
      "source": 1,
      "x": 2954,
      "y": 845,
      "width": 92,
      "height": 91,
      "kind": "gate",
      "code": "13B",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: other; half of a line driver (box with a triangle, plus and minus outputs); type from the parts list (7 pk 75110: 17D, 17B, 17C, 15D, 15C, 15B, 13B); the catalogue has no 75110 file, type left empty"
    }
  ]
}
