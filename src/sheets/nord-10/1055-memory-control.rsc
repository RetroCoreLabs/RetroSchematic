{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 11,
    "modified": "2027-01-02T01:17:04Z"
  },
  "sheet": {
    "id": "2A55",
    "title": "MEMORY CONTROL",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 69
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list as printed on the page: 3 pk. 7400, 1 74S00, 3 7402, 4 7404, 3 7410, 1 7413, 2 7420, 1 74S20, 1 7425, 2 7430, 1 7432, 1 7437, 1 74H51, 2 74S64, 2 7474, 1 74S74, 1 74123, 1 74154, 1 74157; 32 pk. Under it: 88 term. The positions on the page add up to the same 32, and the circled numbers read on the page are 88.\nsheet 1: Whole type printed in the box: 12A (74157), 15-16A (74154), 4D (7474, in the box with pins 2, 3, 4, 5, 6, 1), 11D (7474, in both boxes), 1B (74S74, in both boxes). Every other symbol carries only its position (written in the gate box as 9 over D, or above it), so the type is taken from the parts list by the kind of symbol and the drawn pin numbers against the catalogue pinout; those refs are on the inferred line.\nsheet 1: Types from the list: plain two-input boxes, pins 1,2>3 4,5>6 9,10>8 12,13>11 = 7400 at 7B, 1C, 13C (3 in the list) and 74S00 at 6D (the letter S is printed under each 6D box; 1 in the list). Two-input boxes with a cross, pins 2,3>1 5,6>4 8,9>10 11,12>13 = 7402 at 16D, 3B, 19A (3). Boxes with one diagonal and a triangle = 7404 at 16C, 4A, 3C, 19B (4). Plain three-input boxes, pins 1,2,13>12 3,4,5>6 9,10,11>8 = 7410 at 9D, 8C, 19D (3). Plain four-input boxes, pins 1,2,4,5>6 9,10,12,13>8 = 7420 at 7A, 11C (2) and 74S20 at 10A (S printed under both 10A boxes; 1). Four-input boxes with a line drawn out from the top or bottom edge = 7413 at 5B (1). Four-input boxes with a cross and a fifth pin on the short side (11, 3) = 7425 at 1A (1). Eight-input plain boxes, pins 1,2,3,4,5,6,11,12>8 = 7430 at 14D, 6C (2). Two-input box with a cross followed by a half box with a triangle = 7432 at 18C (1). Two-input boxes with a pointed right side = 7437 at 17B (1). Box of two two-input halves and a cross with the letter H in it = 74H51 at 13B (1). Box of four input groups (4, 2, 3, 2 pins) and a cross = 74S64 at 10B (S64 printed under the box) and 15B (2). One-shot boxes with 123 printed in them = 74123 at 1D (1; two boxes, both marked 1D).\nsheet 1: 1A is the 7425 NOR with strobe: four inputs on the left, the strobe on the short side (pin 11 on the bottom of the gate with output 8, pin 3 on the bottom of the gate with output 6); written kind other with the strobe as the last input.\nsheet 1: The hand writes the letter M like an H with slanted strokes (compare MIR, MEMORY in the title). Names written here with M on that reading: MIR.., MCL, MOR, MDRY, DMADRY, DMARQ, MPCRD, MIRDRY, ROMRQ, ROMDRY, OPCOM, PERM, MKL, and DMAGRANT at circle 16. OPEN for a person: whether any of these is really an H (HSEL at circle 10 is written with the same glyph and is kept as HSEL).\nsheet 1: The last sign of RCRY0 (circle 50) and CPCRY0 (circle 54) can be the letter O or the digit 0; written as the digit.\nsheet 1: P: the circled numbers are the card's own names at pins 4-95 (MIR.., TR.., TC.., IR..), not the I/O bus names of nord10-io-card-backplane, so no connector line is written.\nsheet 1: No supply pins of the chips are drawn on this page; none are written. Pins of chips that the page does not draw at all (15-16A pin 17; 4D pins 8, 11, 12; 11D pins 6, 8; 1B pin 8; 1D pin 5; 19A pins 1-3, 8-13; 17B pins 11-13) are in no net and on no line.\nsheet 1: Four resistors with no value stand in a row at the top right, each from a supply bar down to a diamond: R-19B-1 to the name 1 with subscript 1 (written 1_1), R-19B-2 to 1 with subscript 2 (written 1_2), R-19B-3 to V with subscript B1 (VB1), R-19B-4 to VB2. Pin 1 = the supply end, pin 2 = the diamond end. 1_1 and 1_2 are two different lines, not level digits.\nsheet 1: Supply text at the four bars: +5V at R-19B-1 and R-19B-4. At R-19B-2 the text reads +5 and the V is lost under a dashed scan line; at R-19B-3 it reads 5V with no plus sign visible, and the resistor body is blotted. Both are written on +5V as inferred from the part of the text that is left.\nsheet 1: 8C pin 1 and pin 11 are joined by a dot on the wire that carries the name MIR23 1. 8C pin 6 goes by dots to 8C pin 2, 8C pin 9 and 7B pin 10.\nsheet 1: 12A: on the left side each pin number stands above its own wire (2, 3, 11, 10, 5, 6, 14, 13 from the top); pin 1 enters at the top from 5B pin 8; pin 15 is drawn in a dashed frame under the box with the text GND.\nsheet 1: 15-16A: the names TR0 to TR14 stand in a column beside the outputs 1-11 and 13-16; TR1 (pin 2) and TR12 (pin 14) end in a diamond with no circle.\nsheet 1: 10A pins 10 and 12: a frame joins the two pin wires and a dot takes them down to the T123 line. 14D pins 3 and 4: the same kind of frame, to circle 46. The wire from 19B pin 10 down to 11C pin 4 crosses the wire 13C pin 3 - 11C pin 2 with no dot: not joined.\nsheet 1: GRANT~: the wire from 1B pin 6 carries the name GRANT 0 at its diamond and the name DMAGRANT 0 at circle 16; one wire, two names. The net has the diamond's name.\nsheet 1: 1B (box with pins 13, 11, 12, 9, 10): the wire from 6D pin 6 goes by a dot to pin 13 and down to pin 12; the T123 line to pin 11 crosses that wire with no dot (looked at 5 times enlarged): not joined.\nsheet 1: 10B: pin 12 goes left and down to a dot on the CONNECT 0 line (pin 4); it crosses the wire from 3C pin 8 with no dot. Pin 1 has a dot on the wire from 3C pin 8 and a dashed frame takes pin 5 to that dot. GND goes by dots and dashed frames to pins 2, 3, 9 and 10. Pin 6 is the EXT line from 1B pin 9.\nsheet 1: EDRY: the name EDRY with level digit 0 is printed at two different wires: at the diamond on 1D pin 4, and at circle 4 behind the inverter 4A pin 3 > 4 that is fed from 1D pin 13. The two are different outputs and are kept apart, each named after its pin (1D_4 and 4A_4). 1B pin 3 only carries the name EDRY 0, so it is OPEN: the drawing does not say which of the two wires it is. (The diamond is the sign this page uses for a name that goes on elsewhere on the page, and circle 4 is a plug pin; that points to 1D pin 4, but it is not drawn.)\nsheet 1: R-1A-1 (220 ohm) from 19B pin 6 to a dot; from the dot C-1A-1 (470pF) to a ground sign, and a wire to 1A pin 2. Resistor pin 1 = the 19B end; capacitor pin 1 = the dot end.\nsheet 1: R-1C-1 and R-1C-2: two resistors with no value, side by side, each from a bare supply bar with no text down to a dot: the left one (R-1C-1) to the line circle 39 - 1C pin 5, the right one (R-1C-2) to the line circle 43 - 1C pin 4. The left resistor's lead crosses the circle 43 line on its way down; the mark there is much smaller than the two dots and is read as no dot. The supply ends are OPEN: bare bars.\nsheet 1: C-1C-1 (220pF): from a dot on the line 1C pin 6 - 4D pin 3 (the same dot carries the diamond DRY 1) to a ground sign. Pin 1 = the line end.\nsheet 1: IDRY: the name IDRY with level digit 1 is printed at two different wires: at the diamond on 4D pin 5, and at circle 83 on the output 16D pin 1. They are kept apart, each named after its pin (4D_5 and 16D_1). See R-16D-1 below for the one input that carries only the name.\nsheet 1: 1D, box with pins 6, 7, 12, 10, 9, 11: a capacitor drawn with DASHED lines and no value (C-1D-1) between pin 6 and the dot above pin 7; R-1D-1 (10k) from that dot to a bare bar with no text. Box with pins 14, 15, 4, 2, 1, 3, 13: the same, C-1D-2 dashed between pin 14 and the dot above pin 15, R-1D-2 (22k) from the dot to a bare bar. The bar ends are OPEN. OPEN for a person: whether the dashed capacitors are parts on the board.\nsheet 1: STSRD: 18C pin 11 goes by a dot to circle 26 (name STSRD 0) and up to circle 52, which has no name of its own.\nsheet 1: 18C: the TR1 0 wire has a dot before pin 13 and runs under the gate to pin 2 of the next 18C gate; the TR12 0 wire does the same from pin 5 to pin 10.\nsheet 1: R-5B-1 (220 ohm) from 3C pin 12 to a dot on the wire to 5B pin 5; D-5B-1 (1N4148) across the resistor, its bar (cathode, pin 2) on the 3C pin 12 side and its triangle base (anode, pin 1) on the 5B side; C-5B-1 (820pF) from the 5B side to a ground sign.\nsheet 1: CYCL3~: the wire from 6C pin 8 goes by dots to circle 5 (name CYCL3 0), up to circle 41 (name FETCH 0) and 16D pin 9, and down to 6D pin 13. One wire, two names; the net has the name at the circle on the pin's own line.\nsheet 1: 11C (box with pins 9, 10, 12, 13): a frame joins pins 9 and 10 with a dot on the TC2 0 wire; a second frame joins pins 12 and 13 on the T23 0 wire. The two frames do not touch (looked at 5 times enlarged).\nsheet 1: 6C: pins 2, 3 and 4 are joined by a frame with dots to circle 66. 3B: pin 13 goes by dots to pins 2 and 3 and up to pin 8.\nsheet 1: R-19B-5: a resistor with no value from a bare supply bar with no text down to a dot on the line circle 89 - 19B pin 1. The bar end is OPEN.\nsheet 1: 15B: the WRITE 1 wire has a dot at pin 13 and a dashed frame takes it to pins 12 and 1; FIND 1 has a dot at pin 4 and a frame to pin 5; the wire from 19B pin 12 has a dot at pin 10 and a frame to pin 9.\nsheet 1: 4D, second box (marked 4D, no type in it): only pins 13 (top, from circle 36), 9 (right) and 10 (bottom, name T23 1) are drawn.\nsheet 1: R-16D-1 (220 ohm): its top end carries only the name IDRY 1, which is printed at two wires (see IDRY above), so that end is OPEN. Its lower end goes to a dot on the wire into 16D pin 5.\nsheet 1: C-16D-1 (270pF), lower end on a ground sign. OPEN: its upper lead. It runs solid from the capacitor up to the wire 4D pin 9 - 16D pin 6 and goes on, drawn DASHED, up to the dot on the wire into 16D pin 5. Read one way the dashed piece is the page's frame that ties two inputs together (as at 10B and 15B), and pins 5 and 6, 4D pin 9, the resistor and the capacitor are all one line; read the other way the lead crosses the pin 6 wire with no dot and the capacitor is on pin 5 only (the same resistor-capacitor form as at 19B pin 6 and at 3C pin 12). There is no dot where the lead meets the pin 6 wire. Not picked: pins 5 and 6 are written as two lines and the capacitor end is left out.\nOPEN, pins not settled from the drawing (left out of every net): 1B.3 C-16D-1.1 R-16D-1.1 R-19B-5.1 R-1C-1.1 R-1C-2.1 R-1D-1.1 R-1D-2.1"
  },
  "parts": [
    {
      "ref": "15-16A",
      "type": "74154",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "11D",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1B",
      "type": "74S74",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "15B",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "74S64",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "7432",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14D",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "17B",
      "type": "7437",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7A",
      "type": "7420",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "7B",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "7430",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "6D",
      "type": "74S00",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "1A",
      "type": "7425",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "11C",
      "type": "7420",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16D",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3B",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "9D",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "5B",
      "type": "7413",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "3C",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "16C",
      "type": "7404",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19D",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19A",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "19B",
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
      "ref": "4D",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "1D",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "13B",
      "type": "74H51",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "74S20",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-16D-1",
      "type": "C",
      "confidence": "read",
      "value": "270PF",
      "page": "1"
    },
    {
      "ref": "C-1A-1",
      "type": "C",
      "confidence": "read",
      "value": "470PF",
      "page": "1"
    },
    {
      "ref": "C-1C-1",
      "type": "C",
      "confidence": "read",
      "value": "220PF",
      "page": "1"
    },
    {
      "ref": "C-1D-1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-1D-2",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-5B-1",
      "type": "C",
      "confidence": "read",
      "value": "820PF",
      "page": "1"
    },
    {
      "ref": "D-5B-1",
      "type": "1N4148",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-16D-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-19B-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-19B-2",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-19B-3",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-19B-4",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-19B-5",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-1A-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R-1C-1",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-1C-2",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-1D-1",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R-1D-2",
      "type": "R",
      "confidence": "read",
      "value": "22KOHM",
      "page": "1"
    },
    {
      "ref": "R-5B-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "7B/3",
      "part": "7B",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "7B/6",
      "part": "7B",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "7B/8",
      "part": "7B",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "7B/11",
      "part": "7B",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "1C/3",
      "part": "1C",
      "kind": "nand",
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
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "1C/8",
      "part": "1C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "1C/11",
      "part": "1C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "13C/3",
      "part": "13C",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "13C/6",
      "part": "13C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "13C/8",
      "part": "13C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13C/11",
      "part": "13C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "6D/3",
      "part": "6D",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "6D/6",
      "part": "6D",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "6D/8",
      "part": "6D",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6D/11",
      "part": "6D",
      "kind": "nand",
      "inputs": [
        13,
        12
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "16D/1",
      "part": "16D",
      "kind": "nor",
      "inputs": [
        3,
        2
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "16D/4",
      "part": "16D",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "16D/10",
      "part": "16D",
      "kind": "nor",
      "inputs": [
        8,
        9
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "16D/13",
      "part": "16D",
      "kind": "nor",
      "inputs": [
        12,
        11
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
      "id": "3B/4",
      "part": "3B",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "3B/10",
      "part": "3B",
      "kind": "nor",
      "inputs": [
        9,
        8
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "3B/13",
      "part": "3B",
      "kind": "nor",
      "inputs": [
        12,
        11
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "19A/4",
      "part": "19A",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "16C/2",
      "part": "16C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "16C/4",
      "part": "16C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "16C/6",
      "part": "16C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "16C/8",
      "part": "16C",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "16C/10",
      "part": "16C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "16C/12",
      "part": "16C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "4A/2",
      "part": "4A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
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
      "id": "4A/8",
      "part": "4A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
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
      "id": "4A/12",
      "part": "4A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "3C/2",
      "part": "3C",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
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
      "id": "3C/6",
      "part": "3C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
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
      "id": "3C/10",
      "part": "3C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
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
      "id": "19B/2",
      "part": "19B",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "19B/4",
      "part": "19B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "19B/6",
      "part": "19B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "19B/8",
      "part": "19B",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "19B/10",
      "part": "19B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "19B/12",
      "part": "19B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "9D/12",
      "part": "9D",
      "kind": "nand",
      "inputs": [
        13,
        1,
        2
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "9D/6",
      "part": "9D",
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
      "id": "9D/8",
      "part": "9D",
      "kind": "nand",
      "inputs": [
        11,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "8C/6",
      "part": "8C",
      "kind": "nand",
      "inputs": [
        4,
        5,
        3
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "8C/12",
      "part": "8C",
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
      "id": "8C/8",
      "part": "8C",
      "kind": "nand",
      "inputs": [
        11,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "19D/8",
      "part": "19D",
      "kind": "nand",
      "inputs": [
        9,
        11,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "19D/12",
      "part": "19D",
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
      "id": "19D/6",
      "part": "19D",
      "kind": "nand",
      "inputs": [
        5,
        3,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "5B/8",
      "part": "5B",
      "kind": "nand",
      "inputs": [
        13,
        10,
        12,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "5B/6",
      "part": "5B",
      "kind": "nand",
      "inputs": [
        4,
        1,
        5,
        2
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "7A/8",
      "part": "7A",
      "kind": "nand",
      "inputs": [
        9,
        12,
        13,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "7A/6",
      "part": "7A",
      "kind": "nand",
      "inputs": [
        2,
        4,
        5,
        1
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11C/6",
      "part": "11C",
      "kind": "nand",
      "inputs": [
        2,
        4,
        1,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "11C/8",
      "part": "11C",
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
      "id": "10A/6",
      "part": "10A",
      "kind": "nand",
      "inputs": [
        1,
        5,
        4,
        2
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10A/8",
      "part": "10A",
      "kind": "nand",
      "inputs": [
        13,
        9,
        10,
        12
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "1A/8",
      "part": "1A",
      "kind": "other",
      "inputs": [
        10,
        9,
        12,
        13,
        11
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "1A/6",
      "part": "1A",
      "kind": "other",
      "inputs": [
        4,
        5,
        2,
        1,
        3
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "14D/8",
      "part": "14D",
      "kind": "nand",
      "inputs": [
        5,
        2,
        11,
        6,
        1,
        12,
        3,
        4
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "6C/8",
      "part": "6C",
      "kind": "nand",
      "inputs": [
        1,
        12,
        11,
        6,
        5,
        2,
        3,
        4
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "18C/11",
      "part": "18C",
      "kind": "or",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "18C/3",
      "part": "18C",
      "kind": "or",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "18C/6",
      "part": "18C",
      "kind": "or",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "18C/8",
      "part": "18C",
      "kind": "or",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "17B/3",
      "part": "17B",
      "kind": "nand",
      "inputs": [
        2,
        1
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "17B/6",
      "part": "17B",
      "kind": "nand",
      "inputs": [
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "17B/8",
      "part": "17B",
      "kind": "nand",
      "inputs": [
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "13B/6",
      "part": "13B",
      "kind": "and-or-invert",
      "inputs": [
        3,
        2,
        5,
        4
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "13B/8",
      "part": "13B",
      "kind": "and-or-invert",
      "inputs": [
        10,
        9,
        1,
        13
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "10B/8",
      "part": "10B",
      "kind": "and-or-invert",
      "inputs": [
        11,
        13,
        12,
        1,
        5,
        4,
        6,
        2,
        3,
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "15B/8",
      "part": "15B",
      "kind": "and-or-invert",
      "inputs": [
        11,
        12,
        13,
        1,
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
    }
  ],
  "nets": [
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "R-19B-1.1",
          "confidence": "read"
        },
        {
          "at": "R-19B-2.1",
          "confidence": "inferred"
        },
        {
          "at": "R-19B-3.1",
          "confidence": "inferred"
        },
        {
          "at": "R-19B-4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1_1",
      "active": "high",
      "pins": [
        {
          "at": "R-19B-1.2",
          "confidence": "read"
        },
        {
          "at": "4D.4",
          "confidence": "read"
        },
        {
          "at": "1D.11",
          "confidence": "read"
        },
        {
          "at": "1D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1_2",
      "active": "high",
      "pins": [
        {
          "at": "R-19B-2.2",
          "confidence": "read"
        },
        {
          "at": "11D.10",
          "confidence": "read"
        },
        {
          "at": "11D.4",
          "confidence": "read"
        },
        {
          "at": "11D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VB1",
      "active": "high",
      "pins": [
        {
          "at": "R-19B-3.2",
          "confidence": "read"
        },
        {
          "at": "1B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "VB2",
      "active": "high",
      "pins": [
        {
          "at": "R-19B-4.2",
          "confidence": "read"
        },
        {
          "at": "1A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR31",
      "active": "high",
      "pins": [
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "16C.9",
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
          "at": "16C.8",
          "confidence": "read"
        },
        {
          "at": "9D.13",
          "confidence": "read"
        },
        {
          "at": "16C.11",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        },
        {
          "at": "14D.11",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR21",
      "active": "low",
      "printed": "MIR21~",
      "pins": [
        {
          "at": "P.28",
          "confidence": "read"
        },
        {
          "at": "9D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR23",
      "active": "high",
      "pins": [
        {
          "at": "P.31",
          "confidence": "read"
        },
        {
          "at": "9D.2",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        },
        {
          "at": "8C.11",
          "confidence": "read"
        },
        {
          "at": "7B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_12",
      "active": "none",
      "pins": [
        {
          "at": "9D.12",
          "confidence": "read"
        },
        {
          "at": "16C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RCRY0",
      "active": "high",
      "pins": [
        {
          "at": "16C.6",
          "confidence": "read"
        },
        {
          "at": "P.50",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR22",
      "active": "high",
      "pins": [
        {
          "at": "P.29",
          "confidence": "read"
        },
        {
          "at": "7B.1",
          "confidence": "read"
        },
        {
          "at": "8C.10",
          "confidence": "read"
        },
        {
          "at": "6C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR23",
      "active": "low",
      "printed": "MIR23~",
      "pins": [
        {
          "at": "P.32",
          "confidence": "read"
        },
        {
          "at": "7B.2",
          "confidence": "read"
        },
        {
          "at": "6C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "7B_3",
      "active": "none",
      "pins": [
        {
          "at": "7B.3",
          "confidence": "read"
        },
        {
          "at": "7A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DDBL",
      "active": "low",
      "printed": "DDBL~",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "8C.4",
          "confidence": "read"
        },
        {
          "at": "7A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR21",
      "active": "high",
      "pins": [
        {
          "at": "P.33",
          "confidence": "read"
        },
        {
          "at": "8C.5",
          "confidence": "read"
        },
        {
          "at": "7A.13",
          "confidence": "read"
        },
        {
          "at": "6C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SIR9",
      "active": "high",
      "pins": [
        {
          "at": "P.34",
          "confidence": "read"
        },
        {
          "at": "8C.3",
          "confidence": "read"
        },
        {
          "at": "7A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IND",
      "active": "low",
      "printed": "IND~",
      "pins": [
        {
          "at": "7A.8",
          "confidence": "read"
        },
        {
          "at": "P.37",
          "confidence": "read"
        },
        {
          "at": "19D.13",
          "confidence": "read"
        },
        {
          "at": "6D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_6",
      "active": "none",
      "pins": [
        {
          "at": "8C.6",
          "confidence": "read"
        },
        {
          "at": "8C.2",
          "confidence": "read"
        },
        {
          "at": "8C.9",
          "confidence": "read"
        },
        {
          "at": "7B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR22",
      "active": "low",
      "printed": "MIR22~",
      "pins": [
        {
          "at": "P.30",
          "confidence": "read"
        },
        {
          "at": "8C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE",
      "active": "low",
      "printed": "WRITE~",
      "pins": [
        {
          "at": "8C.12",
          "confidence": "read"
        },
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "13C.2",
          "confidence": "read"
        },
        {
          "at": "16C.3",
          "confidence": "read"
        },
        {
          "at": "13B.13",
          "confidence": "read"
        },
        {
          "at": "6D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "READ",
      "active": "low",
      "printed": "READ~",
      "pins": [
        {
          "at": "8C.8",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        },
        {
          "at": "19D.1",
          "confidence": "read"
        },
        {
          "at": "19D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDWR",
      "active": "low",
      "printed": "RDWR~",
      "pins": [
        {
          "at": "7B.8",
          "confidence": "read"
        },
        {
          "at": "10A.4",
          "confidence": "read"
        },
        {
          "at": "13C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR4",
      "active": "high",
      "pins": [
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "5B.13",
          "confidence": "read"
        },
        {
          "at": "12A.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR5",
      "active": "high",
      "pins": [
        {
          "at": "P.24",
          "confidence": "read"
        },
        {
          "at": "5B.10",
          "confidence": "read"
        },
        {
          "at": "12A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR6",
      "active": "high",
      "pins": [
        {
          "at": "P.23",
          "confidence": "read"
        },
        {
          "at": "5B.12",
          "confidence": "read"
        },
        {
          "at": "12A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR7",
      "active": "high",
      "pins": [
        {
          "at": "P.25",
          "confidence": "read"
        },
        {
          "at": "5B.9",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_8",
      "active": "none",
      "pins": [
        {
          "at": "5B.8",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR0",
      "active": "high",
      "pins": [
        {
          "at": "P.58",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR1",
      "active": "high",
      "pins": [
        {
          "at": "P.61",
          "confidence": "read"
        },
        {
          "at": "12A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR2",
      "active": "high",
      "pins": [
        {
          "at": "P.60",
          "confidence": "read"
        },
        {
          "at": "12A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IR3",
      "active": "high",
      "pins": [
        {
          "at": "P.63",
          "confidence": "read"
        },
        {
          "at": "12A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "12A.15",
          "confidence": "read"
        },
        {
          "at": "10B.2",
          "confidence": "read"
        },
        {
          "at": "10B.3",
          "confidence": "read"
        },
        {
          "at": "10B.9",
          "confidence": "read"
        },
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "1B.2",
          "confidence": "read"
        },
        {
          "at": "C-1A-1.2",
          "confidence": "read"
        },
        {
          "at": "C-1C-1.2",
          "confidence": "read"
        },
        {
          "at": "1D.1",
          "confidence": "read"
        },
        {
          "at": "C-5B-1.2",
          "confidence": "read"
        },
        {
          "at": "C-16D-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_4",
      "active": "none",
      "pins": [
        {
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "15-16A.23",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_9",
      "active": "none",
      "pins": [
        {
          "at": "12A.9",
          "confidence": "read"
        },
        {
          "at": "15-16A.22",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_7",
      "active": "none",
      "pins": [
        {
          "at": "12A.7",
          "confidence": "read"
        },
        {
          "at": "15-16A.21",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_12",
      "active": "none",
      "pins": [
        {
          "at": "12A.12",
          "confidence": "read"
        },
        {
          "at": "15-16A.20",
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
          "at": "15-16A.18",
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
        },
        {
          "at": "15-16A.19",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_11",
      "active": "none",
      "pins": [
        {
          "at": "13C.11",
          "confidence": "read"
        },
        {
          "at": "13C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR0",
      "active": "low",
      "printed": "TR0~",
      "pins": [
        {
          "at": "15-16A.1",
          "confidence": "read"
        },
        {
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "19D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR1",
      "active": "low",
      "printed": "TR1~",
      "pins": [
        {
          "at": "15-16A.2",
          "confidence": "read"
        },
        {
          "at": "18C.13",
          "confidence": "read"
        },
        {
          "at": "18C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR2",
      "active": "low",
      "printed": "TR2~",
      "pins": [
        {
          "at": "15-16A.3",
          "confidence": "read"
        },
        {
          "at": "P.56",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR3",
      "active": "low",
      "printed": "TR3~",
      "pins": [
        {
          "at": "15-16A.4",
          "confidence": "read"
        },
        {
          "at": "P.94",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR4",
      "active": "low",
      "printed": "TR4~",
      "pins": [
        {
          "at": "15-16A.5",
          "confidence": "read"
        },
        {
          "at": "P.80",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR5",
      "active": "low",
      "printed": "TR5~",
      "pins": [
        {
          "at": "15-16A.6",
          "confidence": "read"
        },
        {
          "at": "P.76",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR6",
      "active": "low",
      "printed": "TR6~",
      "pins": [
        {
          "at": "15-16A.7",
          "confidence": "read"
        },
        {
          "at": "P.86",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR7",
      "active": "low",
      "printed": "TR7~",
      "pins": [
        {
          "at": "15-16A.8",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR8",
      "active": "low",
      "printed": "TR8~",
      "pins": [
        {
          "at": "15-16A.9",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR9",
      "active": "low",
      "printed": "TR9~",
      "pins": [
        {
          "at": "15-16A.10",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR10",
      "active": "low",
      "printed": "TR10~",
      "pins": [
        {
          "at": "15-16A.11",
          "confidence": "read"
        },
        {
          "at": "P.70",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR11",
      "active": "low",
      "printed": "TR11~",
      "pins": [
        {
          "at": "15-16A.13",
          "confidence": "read"
        },
        {
          "at": "P.55",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR12",
      "active": "low",
      "printed": "TR12~",
      "pins": [
        {
          "at": "15-16A.14",
          "confidence": "read"
        },
        {
          "at": "18C.5",
          "confidence": "read"
        },
        {
          "at": "18C.10",
          "confidence": "read"
        },
        {
          "at": "9D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR13",
      "active": "low",
      "printed": "TR13~",
      "pins": [
        {
          "at": "15-16A.15",
          "confidence": "read"
        },
        {
          "at": "P.68",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TR14",
      "active": "low",
      "printed": "TR14~",
      "pins": [
        {
          "at": "15-16A.16",
          "confidence": "read"
        },
        {
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "19A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR0",
      "active": "high",
      "pins": [
        {
          "at": "P.19",
          "confidence": "read"
        },
        {
          "at": "4A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR0",
      "active": "low",
      "printed": "MIR0~",
      "pins": [
        {
          "at": "4A.12",
          "confidence": "read"
        },
        {
          "at": "7A.2",
          "confidence": "read"
        },
        {
          "at": "1A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR1",
      "active": "high",
      "pins": [
        {
          "at": "P.18",
          "confidence": "read"
        },
        {
          "at": "7A.4",
          "confidence": "read"
        },
        {
          "at": "4A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR2",
      "active": "high",
      "pins": [
        {
          "at": "P.20",
          "confidence": "read"
        },
        {
          "at": "4A.11",
          "confidence": "read"
        },
        {
          "at": "1A.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_10",
      "active": "none",
      "pins": [
        {
          "at": "4A.10",
          "confidence": "read"
        },
        {
          "at": "7A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIR3",
      "active": "high",
      "pins": [
        {
          "at": "P.22",
          "confidence": "read"
        },
        {
          "at": "7A.1",
          "confidence": "read"
        },
        {
          "at": "4A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IOSOURCE",
      "active": "low",
      "printed": "IOSOURCE~",
      "pins": [
        {
          "at": "7A.6",
          "confidence": "read"
        },
        {
          "at": "10A.5",
          "confidence": "read"
        },
        {
          "at": "13C.12",
          "confidence": "read"
        },
        {
          "at": "19B.9",
          "confidence": "read"
        },
        {
          "at": "9D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_8",
      "active": "none",
      "pins": [
        {
          "at": "4A.8",
          "confidence": "read"
        },
        {
          "at": "1A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4A_2",
      "active": "none",
      "pins": [
        {
          "at": "4A.2",
          "confidence": "read"
        },
        {
          "at": "1A.13",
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
          "at": "1A.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1A_8",
      "active": "none",
      "pins": [
        {
          "at": "1A.8",
          "confidence": "read"
        },
        {
          "at": "4A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "HSEL",
      "active": "low",
      "printed": "HSEL~",
      "pins": [
        {
          "at": "4A.6",
          "confidence": "read"
        },
        {
          "at": "P.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FIND",
      "active": "low",
      "printed": "FIND~",
      "pins": [
        {
          "at": "6D.8",
          "confidence": "read"
        },
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "10A.1",
          "confidence": "read"
        },
        {
          "at": "13C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IODEST",
      "active": "low",
      "printed": "IODEST~",
      "pins": [
        {
          "at": "P.6",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        },
        {
          "at": "13C.1",
          "confidence": "read"
        },
        {
          "at": "13C.13",
          "confidence": "read"
        },
        {
          "at": "16C.13",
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
          "at": "10A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T123",
      "active": "high",
      "pins": [
        {
          "at": "7B.6",
          "confidence": "read"
        },
        {
          "at": "10A.10",
          "confidence": "read"
        },
        {
          "at": "10A.12",
          "confidence": "read"
        },
        {
          "at": "13C.9",
          "confidence": "read"
        },
        {
          "at": "1B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BERQ",
      "active": "low",
      "printed": "BERQ~",
      "pins": [
        {
          "at": "10A.8",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        },
        {
          "at": "19B.11",
          "confidence": "read"
        },
        {
          "at": "10B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TC0",
      "active": "low",
      "printed": "TC0~",
      "pins": [
        {
          "at": "P.8",
          "confidence": "read"
        },
        {
          "at": "7B.5",
          "confidence": "read"
        },
        {
          "at": "10B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T23",
      "active": "low",
      "printed": "T23~",
      "pins": [
        {
          "at": "7B.11",
          "confidence": "read"
        },
        {
          "at": "3C.3",
          "confidence": "read"
        },
        {
          "at": "7B.4",
          "confidence": "read"
        },
        {
          "at": "16D.11",
          "confidence": "read"
        },
        {
          "at": "11C.12",
          "confidence": "read"
        },
        {
          "at": "11C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TC1",
      "active": "high",
      "pins": [
        {
          "at": "P.15",
          "confidence": "read"
        },
        {
          "at": "7B.12",
          "confidence": "read"
        },
        {
          "at": "3B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TC2",
      "active": "low",
      "printed": "TC2~",
      "pins": [
        {
          "at": "P.12",
          "confidence": "read"
        },
        {
          "at": "7B.13",
          "confidence": "read"
        },
        {
          "at": "3B.12",
          "confidence": "read"
        },
        {
          "at": "3B.9",
          "confidence": "read"
        },
        {
          "at": "11C.9",
          "confidence": "read"
        },
        {
          "at": "11C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T23",
      "active": "high",
      "pins": [
        {
          "at": "3C.4",
          "confidence": "read"
        },
        {
          "at": "11C.5",
          "confidence": "read"
        },
        {
          "at": "14D.5",
          "confidence": "read"
        },
        {
          "at": "4D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BERQ",
      "active": "high",
      "pins": [
        {
          "at": "19B.10",
          "confidence": "read"
        },
        {
          "at": "11C.4",
          "confidence": "read"
        },
        {
          "at": "17B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "13C_3",
      "active": "none",
      "pins": [
        {
          "at": "13C.3",
          "confidence": "read"
        },
        {
          "at": "11C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EGRANT",
      "active": "low",
      "printed": "EGRANT~",
      "pins": [
        {
          "at": "1A.6",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        },
        {
          "at": "11C.1",
          "confidence": "read"
        },
        {
          "at": "14D.2",
          "confidence": "read"
        },
        {
          "at": "4D.2",
          "confidence": "read"
        },
        {
          "at": "17B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "AEN",
      "active": "low",
      "printed": "AEN~",
      "pins": [
        {
          "at": "11C.6",
          "confidence": "read"
        },
        {
          "at": "P.17",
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
          "at": "14D.6",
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
          "at": "P.38",
          "confidence": "read"
        },
        {
          "at": "14D.1",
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
          "at": "P.40",
          "confidence": "read"
        },
        {
          "at": "14D.12",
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
          "at": "P.46",
          "confidence": "read"
        },
        {
          "at": "14D.3",
          "confidence": "read"
        },
        {
          "at": "14D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IGRANT",
      "active": "low",
      "printed": "IGRANT~",
      "pins": [
        {
          "at": "14D.8",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        },
        {
          "at": "19D.9",
          "confidence": "read"
        },
        {
          "at": "16D.8",
          "confidence": "read"
        },
        {
          "at": "3C.5",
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
          "at": "1B.6",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        },
        {
          "at": "6D.4",
          "confidence": "read"
        },
        {
          "at": "19B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ERQ",
      "active": "low",
      "printed": "ERQ~",
      "pins": [
        {
          "at": "P.13",
          "confidence": "read"
        },
        {
          "at": "6D.5",
          "confidence": "read"
        },
        {
          "at": "3C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6D_6",
      "active": "none",
      "pins": [
        {
          "at": "6D.6",
          "confidence": "read"
        },
        {
          "at": "1B.13",
          "confidence": "read"
        },
        {
          "at": "1B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EXT",
      "active": "high",
      "pins": [
        {
          "at": "1B.9",
          "confidence": "read"
        },
        {
          "at": "10B.6",
          "confidence": "read"
        },
        {
          "at": "1A.5",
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
          "at": "10B.1",
          "confidence": "read"
        },
        {
          "at": "10B.5",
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
          "at": "P.7",
          "confidence": "read"
        },
        {
          "at": "3C.13",
          "confidence": "read"
        },
        {
          "at": "3C.1",
          "confidence": "read"
        },
        {
          "at": "10B.4",
          "confidence": "read"
        },
        {
          "at": "10B.12",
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
          "at": "1B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GRANT",
      "active": "high",
      "pins": [
        {
          "at": "1B.5",
          "confidence": "read"
        },
        {
          "at": "1A.4",
          "confidence": "read"
        },
        {
          "at": "5B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19B_6",
      "active": "none",
      "pins": [
        {
          "at": "19B.6",
          "confidence": "read"
        },
        {
          "at": "R-1A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1A_2",
      "active": "none",
      "pins": [
        {
          "at": "R-1A-1.2",
          "confidence": "read"
        },
        {
          "at": "C-1A-1.1",
          "confidence": "read"
        },
        {
          "at": "1A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DMADRY",
      "active": "low",
      "printed": "DMADRY~",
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
          "at": "1C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_8",
      "active": "none",
      "pins": [
        {
          "at": "1C.8",
          "confidence": "read"
        },
        {
          "at": "1A.1",
          "confidence": "read"
        },
        {
          "at": "1C.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CONNECT",
      "active": "high",
      "pins": [
        {
          "at": "3C.2",
          "confidence": "read"
        },
        {
          "at": "5B.2",
          "confidence": "read"
        },
        {
          "at": "1C.13",
          "confidence": "read"
        },
        {
          "at": "16D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "EFIN",
      "active": "low",
      "printed": "EFIN~",
      "pins": [
        {
          "at": "1C.11",
          "confidence": "read"
        },
        {
          "at": "1C.10",
          "confidence": "read"
        },
        {
          "at": "5B.1",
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
          "at": "P.47",
          "confidence": "read"
        },
        {
          "at": "1C.1",
          "confidence": "read"
        },
        {
          "at": "1C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1C_3",
      "active": "none",
      "pins": [
        {
          "at": "1C.3",
          "confidence": "read"
        },
        {
          "at": "3B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MOR",
      "active": "low",
      "printed": "MOR~",
      "pins": [
        {
          "at": "P.27",
          "confidence": "read"
        },
        {
          "at": "9D.3",
          "confidence": "read"
        },
        {
          "at": "9D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IOERR",
      "active": "low",
      "printed": "IOERR~",
      "pins": [
        {
          "at": "P.11",
          "confidence": "read"
        },
        {
          "at": "9D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "9D_6",
      "active": "none",
      "pins": [
        {
          "at": "9D.6",
          "confidence": "read"
        },
        {
          "at": "3B.6",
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
          "at": "1B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TDRY",
      "active": "low",
      "printed": "TDRY~",
      "pins": [
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "1C.4",
          "confidence": "read"
        },
        {
          "at": "R-1C-2.2",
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
          "at": "P.39",
          "confidence": "read"
        },
        {
          "at": "1C.5",
          "confidence": "read"
        },
        {
          "at": "R-1C-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRY",
      "active": "high",
      "pins": [
        {
          "at": "1C.6",
          "confidence": "read"
        },
        {
          "at": "4D.3",
          "confidence": "read"
        },
        {
          "at": "C-1C-1.1",
          "confidence": "read"
        },
        {
          "at": "1D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4D_5",
      "active": "none",
      "pins": [
        {
          "at": "4D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IDRY",
      "active": "low",
      "printed": "IDRY~",
      "pins": [
        {
          "at": "4D.6",
          "confidence": "read"
        },
        {
          "at": "16D.3",
          "confidence": "read"
        },
        {
          "at": "19D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_1",
      "active": "none",
      "pins": [
        {
          "at": "16D.1",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CLDRY",
      "active": "low",
      "printed": "CLDRY~",
      "pins": [
        {
          "at": "19D.8",
          "confidence": "read"
        },
        {
          "at": "4D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19A_4",
      "active": "none",
      "pins": [
        {
          "at": "19A.4",
          "confidence": "read"
        },
        {
          "at": "19B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19B_4",
      "active": "none",
      "pins": [
        {
          "at": "19B.4",
          "confidence": "read"
        },
        {
          "at": "19D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_6",
      "active": "none",
      "pins": [
        {
          "at": "5B.6",
          "confidence": "read"
        },
        {
          "at": "3C.11",
          "confidence": "read"
        },
        {
          "at": "1D.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DMARQ",
      "active": "high",
      "pins": [
        {
          "at": "3C.10",
          "confidence": "read"
        },
        {
          "at": "13B.4",
          "confidence": "read"
        },
        {
          "at": "13B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1D_6",
      "active": "none",
      "pins": [
        {
          "at": "1D.6",
          "confidence": "read"
        },
        {
          "at": "C-1D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1D_7",
      "active": "none",
      "pins": [
        {
          "at": "1D.7",
          "confidence": "read"
        },
        {
          "at": "C-1D-1.2",
          "confidence": "read"
        },
        {
          "at": "R-1D-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1D_14",
      "active": "none",
      "pins": [
        {
          "at": "1D.14",
          "confidence": "read"
        },
        {
          "at": "C-1D-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1D_15",
      "active": "none",
      "pins": [
        {
          "at": "1D.15",
          "confidence": "read"
        },
        {
          "at": "C-1D-2.2",
          "confidence": "read"
        },
        {
          "at": "R-1D-2.2",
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
        }
      ]
    },
    {
      "name": "1D_13",
      "active": "none",
      "pins": [
        {
          "at": "1D.13",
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
          "at": "P.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_12",
      "active": "none",
      "pins": [
        {
          "at": "16C.12",
          "confidence": "read"
        },
        {
          "at": "17B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "17B_3",
      "active": "none",
      "pins": [
        {
          "at": "17B.3",
          "confidence": "read"
        },
        {
          "at": "16D.12",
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
          "at": "17B.4",
          "confidence": "read"
        },
        {
          "at": "17B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19B_8",
      "active": "none",
      "pins": [
        {
          "at": "19B.8",
          "confidence": "read"
        },
        {
          "at": "17B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRR",
      "active": "low",
      "printed": "TRR~",
      "pins": [
        {
          "at": "17B.6",
          "confidence": "read"
        },
        {
          "at": "P.62",
          "confidence": "read"
        },
        {
          "at": "18C.1",
          "confidence": "read"
        },
        {
          "at": "18C.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRA",
      "active": "low",
      "printed": "TRA~",
      "pins": [
        {
          "at": "17B.8",
          "confidence": "read"
        },
        {
          "at": "P.64",
          "confidence": "read"
        },
        {
          "at": "18C.12",
          "confidence": "read"
        },
        {
          "at": "18C.4",
          "confidence": "read"
        },
        {
          "at": "19A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "STSRD",
      "active": "low",
      "printed": "STSRD~",
      "pins": [
        {
          "at": "18C.11",
          "confidence": "read"
        },
        {
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "P.26",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRRSTS",
      "active": "low",
      "printed": "TRRSTS~",
      "pins": [
        {
          "at": "18C.3",
          "confidence": "read"
        },
        {
          "at": "P.78",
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
          "at": "18C.6",
          "confidence": "read"
        },
        {
          "at": "P.35",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRRIR",
      "active": "low",
      "printed": "TRRIR~",
      "pins": [
        {
          "at": "18C.8",
          "confidence": "read"
        },
        {
          "at": "P.65",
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
          "at": "R-5B-1.1",
          "confidence": "read"
        },
        {
          "at": "D-5B-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "5B_5",
      "active": "none",
      "pins": [
        {
          "at": "R-5B-1.2",
          "confidence": "read"
        },
        {
          "at": "D-5B-1.1",
          "confidence": "read"
        },
        {
          "at": "C-5B-1.1",
          "confidence": "read"
        },
        {
          "at": "5B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_13",
      "active": "none",
      "pins": [
        {
          "at": "3B.13",
          "confidence": "read"
        },
        {
          "at": "3B.2",
          "confidence": "read"
        },
        {
          "at": "3B.3",
          "confidence": "read"
        },
        {
          "at": "3B.8",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T4",
      "active": "high",
      "pins": [
        {
          "at": "3B.10",
          "confidence": "read"
        },
        {
          "at": "11D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "3B_1",
      "active": "none",
      "pins": [
        {
          "at": "3B.1",
          "confidence": "read"
        },
        {
          "at": "6C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPLD",
      "active": "low",
      "printed": "CPLD~",
      "pins": [
        {
          "at": "P.66",
          "confidence": "read"
        },
        {
          "at": "6C.2",
          "confidence": "read"
        },
        {
          "at": "6C.3",
          "confidence": "read"
        },
        {
          "at": "6C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CYCL3",
      "active": "low",
      "printed": "CYCL3~",
      "pins": [
        {
          "at": "6C.8",
          "confidence": "read"
        },
        {
          "at": "P.5",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "16D.9",
          "confidence": "read"
        },
        {
          "at": "6D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_10",
      "active": "none",
      "pins": [
        {
          "at": "16D.10",
          "confidence": "read"
        },
        {
          "at": "11D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "CPCRY0",
      "active": "high",
      "pins": [
        {
          "at": "11D.9",
          "confidence": "read"
        },
        {
          "at": "P.54",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "11C_8",
      "active": "none",
      "pins": [
        {
          "at": "11C.8",
          "confidence": "read"
        },
        {
          "at": "11D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RDRY",
      "active": "high",
      "pins": [
        {
          "at": "19B.2",
          "confidence": "read"
        },
        {
          "at": "11D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MIRDRY",
      "active": "high",
      "pins": [
        {
          "at": "11D.5",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROMRQ",
      "active": "high",
      "pins": [
        {
          "at": "P.90",
          "confidence": "read"
        },
        {
          "at": "11D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ROMDRY",
      "active": "low",
      "printed": "ROMDRY~",
      "pins": [
        {
          "at": "P.89",
          "confidence": "read"
        },
        {
          "at": "19B.1",
          "confidence": "read"
        },
        {
          "at": "R-19B-5.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FIND",
      "active": "high",
      "pins": [
        {
          "at": "6D.11",
          "confidence": "read"
        },
        {
          "at": "6D.10",
          "confidence": "read"
        },
        {
          "at": "6D.9",
          "confidence": "read"
        },
        {
          "at": "15B.4",
          "confidence": "read"
        },
        {
          "at": "15B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "WRITE",
      "active": "high",
      "pins": [
        {
          "at": "16C.4",
          "confidence": "read"
        },
        {
          "at": "13B.3",
          "confidence": "read"
        },
        {
          "at": "P.92",
          "confidence": "read"
        },
        {
          "at": "15B.12",
          "confidence": "read"
        },
        {
          "at": "15B.13",
          "confidence": "read"
        },
        {
          "at": "15B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "IRQE",
      "active": "high",
      "pins": [
        {
          "at": "16D.4",
          "confidence": "read"
        },
        {
          "at": "13B.2",
          "confidence": "read"
        },
        {
          "at": "13B.1",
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
          "at": "P.9",
          "confidence": "read"
        },
        {
          "at": "16C.1",
          "confidence": "read"
        },
        {
          "at": "13B.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16C_2",
      "active": "none",
      "pins": [
        {
          "at": "16C.2",
          "confidence": "read"
        },
        {
          "at": "13B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SIC",
      "active": "low",
      "printed": "SIC~",
      "pins": [
        {
          "at": "13B.6",
          "confidence": "read"
        },
        {
          "at": "P.48",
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
          "at": "13B.8",
          "confidence": "read"
        },
        {
          "at": "P.49",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PT15",
      "active": "high",
      "pins": [
        {
          "at": "P.82",
          "confidence": "read"
        },
        {
          "at": "15B.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PT14",
      "active": "high",
      "pins": [
        {
          "at": "P.72",
          "confidence": "read"
        },
        {
          "at": "15B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PT13",
      "active": "high",
      "pins": [
        {
          "at": "P.74",
          "confidence": "read"
        },
        {
          "at": "15B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19D_12",
      "active": "none",
      "pins": [
        {
          "at": "19D.12",
          "confidence": "read"
        },
        {
          "at": "15B.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SHADOW",
      "active": "low",
      "printed": "SHADOW~",
      "pins": [
        {
          "at": "P.87",
          "confidence": "read"
        },
        {
          "at": "19B.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "19B_12",
      "active": "none",
      "pins": [
        {
          "at": "19B.12",
          "confidence": "read"
        },
        {
          "at": "15B.9",
          "confidence": "read"
        },
        {
          "at": "15B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PERM",
      "active": "low",
      "printed": "PERM~",
      "pins": [
        {
          "at": "15B.8",
          "confidence": "read"
        },
        {
          "at": "P.84",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RGRANT",
      "active": "low",
      "printed": "RGRANT~",
      "pins": [
        {
          "at": "P.36",
          "confidence": "read"
        },
        {
          "at": "4D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4D_9",
      "active": "none",
      "pins": [
        {
          "at": "4D.9",
          "confidence": "read"
        },
        {
          "at": "16D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "16D_5",
      "active": "none",
      "pins": [
        {
          "at": "R-16D-1.2",
          "confidence": "read"
        },
        {
          "at": "16D.5",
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
          "at": "6D.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6D_3",
      "active": "none",
      "pins": [
        {
          "at": "6D.3",
          "confidence": "read"
        },
        {
          "at": "9D.11",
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
          "at": "19D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "T3",
      "active": "high",
      "pins": [
        {
          "at": "P.14",
          "confidence": "read"
        },
        {
          "at": "19D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MKL",
      "active": "low",
      "printed": "MKL~",
      "pins": [
        {
          "at": "19D.6",
          "confidence": "read"
        },
        {
          "at": "P.88",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1055",
    "partNumber": "322054",
    "title": "Memory Control",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Memory controller.",
    "printVersion": "VI",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "III",
        "eco": "3"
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
    "chipset": [
      {
        "name": "SN74154",
        "description": "4-line to 16-line decoder/demultiplexer",
        "url": "http://sintran.com/library/libother/extern/SN74154.pdf"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322054.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322054.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322054.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322054.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322054.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322054.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322054.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322054.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322054.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322054.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322054.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322054.html",
        "confidence": "read"
      },
      "chipset": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322054.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1055-memory-control-files/sources/2A55-p69.png",
      "title": "2A55 MEMORY CONTROL (book page 69)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 69,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "MEMORY CONTROL",
      "source": 1,
      "sheetNumber": "2A55"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 657,
      "y": 672,
      "width": 96,
      "height": 508,
      "kind": "chip",
      "ref": "15-16A",
      "by": "tool",
      "score": 0.682
    },
    {
      "source": 1,
      "x": 416,
      "y": 571,
      "width": 95,
      "height": 360,
      "kind": "chip",
      "ref": "12A",
      "by": "tool",
      "score": 0.914
    },
    {
      "source": 1,
      "x": 2183,
      "y": 1687,
      "width": 93,
      "height": 187,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0.492
    },
    {
      "source": 1,
      "x": 1856,
      "y": 1688,
      "width": 94,
      "height": 188,
      "kind": "chip",
      "ref": "11D",
      "by": "tool",
      "score": 0.413
    },
    {
      "source": 1,
      "x": 2184,
      "y": 835,
      "width": 94,
      "height": 187,
      "kind": "chip",
      "ref": "1B",
      "by": "tool",
      "score": 0.321
    },
    {
      "source": 1,
      "x": 2848,
      "y": 1040,
      "width": 95,
      "height": 180,
      "kind": "chip",
      "ref": "1B",
      "by": "tool",
      "score": 0.374
    },
    {
      "source": 1,
      "x": 398,
      "y": 2000,
      "width": 64,
      "height": 333,
      "kind": "gate",
      "ref": "15B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.859
    },
    {
      "source": 1,
      "x": 2635,
      "y": 729,
      "width": 64,
      "height": 333,
      "kind": "gate",
      "ref": "10B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.46
    },
    {
      "source": 1,
      "x": 391,
      "y": 1280,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "ref": "18C",
      "gate": 1,
      "gateKind": "or",
      "by": "tool",
      "score": 0.433
    },
    {
      "source": 1,
      "x": 720,
      "y": 1277,
      "width": 65,
      "height": 66,
      "kind": "gate",
      "ref": "18C",
      "gate": 2,
      "gateKind": "or",
      "by": "tool",
      "score": 0.342
    },
    {
      "source": 1,
      "x": 396,
      "y": 1821,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "ref": "18C",
      "gate": 3,
      "gateKind": "or",
      "by": "tool",
      "score": 0.431
    },
    {
      "source": 1,
      "x": 726,
      "y": 1818,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "ref": "18C",
      "gate": 4,
      "gateKind": "or",
      "by": "tool",
      "score": 0.388
    },
    {
      "source": 1,
      "x": 3021,
      "y": 525,
      "width": 35,
      "height": 244,
      "kind": "gate",
      "ref": "14D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.377
    },
    {
      "source": 1,
      "x": 543,
      "y": 1473,
      "width": 52,
      "height": 66,
      "kind": "gate",
      "ref": "17B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.678
    },
    {
      "source": 1,
      "x": 545,
      "y": 1624,
      "width": 49,
      "height": 65,
      "kind": "gate",
      "ref": "17B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.597
    },
    {
      "source": 1,
      "x": 275,
      "y": 1537,
      "width": 49,
      "height": 62,
      "kind": "gate",
      "ref": "17B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.552
    },
    {
      "source": 1,
      "x": 2021,
      "y": 190,
      "width": 35,
      "height": 125,
      "kind": "gate",
      "ref": "7A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.463
    },
    {
      "source": 1,
      "x": 1278,
      "y": 195,
      "width": 35,
      "height": 125,
      "kind": "gate",
      "ref": "7A",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1012,
      "y": 405,
      "width": 34,
      "height": 94,
      "kind": "gate",
      "ref": "8C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.445
    },
    {
      "source": 1,
      "x": 1281,
      "y": 550,
      "width": 34,
      "height": 93,
      "kind": "gate",
      "ref": "8C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.323
    },
    {
      "source": 1,
      "x": 1280,
      "y": 431,
      "width": 34,
      "height": 95,
      "kind": "gate",
      "ref": "8C",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1069,
      "y": 182,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "7B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.322
    },
    {
      "source": 1,
      "x": 2569,
      "y": 396,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "7B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.3
    },
    {
      "source": 1,
      "x": 1282,
      "y": 669,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "ref": "7B",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.432
    },
    {
      "source": 1,
      "x": 2479,
      "y": 574,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "ref": "7B",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.456
    },
    {
      "source": 1,
      "x": 1284,
      "y": 948,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "1C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.455
    },
    {
      "source": 1,
      "x": 2668,
      "y": 1146,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "1C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.432
    },
    {
      "source": 1,
      "x": 3082,
      "y": 895,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "ref": "1C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.586
    },
    {
      "source": 1,
      "x": 3176,
      "y": 948,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "ref": "1C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.496
    },
    {
      "source": 1,
      "x": 1500,
      "y": 1767,
      "width": 35,
      "height": 246,
      "kind": "gate",
      "ref": "6C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.538
    },
    {
      "source": 1,
      "x": 2063,
      "y": 749,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "6D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.474
    },
    {
      "source": 1,
      "x": 1741,
      "y": 2092,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "ref": "6D",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.375
    },
    {
      "source": 1,
      "x": 1622,
      "y": 2079,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "6D",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.332
    },
    {
      "source": 1,
      "x": 2185,
      "y": 2045,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "6D",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.658
    },
    {
      "source": 1,
      "x": 3229,
      "y": 773,
      "width": 37,
      "height": 124,
      "kind": "gate",
      "ref": "1A",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.442
    },
    {
      "source": 1,
      "x": 1934,
      "y": 456,
      "width": 35,
      "height": 124,
      "kind": "gate",
      "ref": "1A",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.473
    },
    {
      "source": 1,
      "x": 3140,
      "y": 348,
      "width": 34,
      "height": 124,
      "kind": "gate",
      "ref": "11C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.713
    },
    {
      "source": 1,
      "x": 1798,
      "y": 1899,
      "width": 35,
      "height": 126,
      "kind": "gate",
      "ref": "11C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.532
    },
    {
      "source": 1,
      "x": 1613,
      "y": 1096,
      "width": 36,
      "height": 62,
      "kind": "gate",
      "ref": "16D",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.348
    },
    {
      "source": 1,
      "x": 1677,
      "y": 1691,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "16D",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.654
    },
    {
      "source": 1,
      "x": 996,
      "y": 2098,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "16D",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.454
    },
    {
      "source": 1,
      "x": 423,
      "y": 1551,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "16D",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.465
    },
    {
      "source": 1,
      "x": 2788,
      "y": 1231,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "3B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.308
    },
    {
      "source": 1,
      "x": 1233,
      "y": 1874,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "3B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.53
    },
    {
      "source": 1,
      "x": 1232,
      "y": 1784,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "3B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.764
    },
    {
      "source": 1,
      "x": 1116,
      "y": 1890,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "ref": "3B",
      "gate": 4,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.566
    },
    {
      "source": 1,
      "x": 381,
      "y": 188,
      "width": 34,
      "height": 96,
      "kind": "gate",
      "ref": "9D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.329
    },
    {
      "source": 1,
      "x": 2669,
      "y": 1232,
      "width": 34,
      "height": 96,
      "kind": "gate",
      "ref": "9D",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2306,
      "y": 2118,
      "width": 34,
      "height": 96,
      "kind": "gate",
      "ref": "9D",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1557,
      "y": 1481,
      "width": 35,
      "height": 127,
      "kind": "gate",
      "ref": "5B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.433
    },
    {
      "source": 1,
      "x": 384,
      "y": 424,
      "width": 35,
      "height": 124,
      "kind": "gate",
      "ref": "5B",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.351
    },
    {
      "source": 1,
      "x": 538,
      "y": 1029,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "13C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.339
    },
    {
      "source": 1,
      "x": 2780,
      "y": 602,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "ref": "13C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.312
    },
    {
      "source": 1,
      "x": 419,
      "y": 1105,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "ref": "13C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.515
    },
    {
      "source": 1,
      "x": 3019,
      "y": 334,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "13C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.647
    },
    {
      "source": 1,
      "x": 1288,
      "y": 1648,
      "width": 37,
      "height": 68,
      "kind": "gate",
      "ref": "3C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.578
    },
    {
      "source": 1,
      "x": 2484,
      "y": 805,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "3C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.49
    },
    {
      "source": 1,
      "x": 2040,
      "y": 2178,
      "width": 36,
      "height": 67,
      "kind": "gate",
      "ref": "3C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.58
    },
    {
      "source": 1,
      "x": 2569,
      "y": 513,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "3C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.484
    },
    {
      "source": 1,
      "x": 1676,
      "y": 1510,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "ref": "3C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.49
    },
    {
      "source": 1,
      "x": 1290,
      "y": 1529,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "3C",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.517
    },
    {
      "source": 1,
      "x": 422,
      "y": 1459,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "ref": "16C",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.577
    },
    {
      "source": 1,
      "x": 2763,
      "y": 1460,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "16C",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.514
    },
    {
      "source": 1,
      "x": 500,
      "y": 201,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "16C",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.585
    },
    {
      "source": 1,
      "x": 2702,
      "y": 1566,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "16C",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.666
    },
    {
      "source": 1,
      "x": 537,
      "y": 940,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "16C",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.564
    },
    {
      "source": 1,
      "x": 501,
      "y": 321,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "ref": "16C",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.591
    },
    {
      "source": 1,
      "x": 2426,
      "y": 2207,
      "width": 33,
      "height": 95,
      "kind": "gate",
      "ref": "19D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.404
    },
    {
      "source": 1,
      "x": 176,
      "y": 2122,
      "width": 34,
      "height": 95,
      "kind": "gate",
      "ref": "19D",
      "gate": 2,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1554,
      "y": 1270,
      "width": 35,
      "height": 97,
      "kind": "gate",
      "ref": "19D",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1226,
      "y": 1319,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "19A",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.617
    },
    {
      "source": 1,
      "x": 424,
      "y": 1641,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "19B",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.565
    },
    {
      "source": 1,
      "x": 190,
      "y": 2283,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "19B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.508
    },
    {
      "source": 1,
      "x": 1346,
      "y": 1317,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "ref": "19B",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.604
    },
    {
      "source": 1,
      "x": 3018,
      "y": 244,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "ref": "19B",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.607
    },
    {
      "source": 1,
      "x": 1294,
      "y": 2244,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "19B",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.577
    },
    {
      "source": 1,
      "x": 2935,
      "y": 796,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "ref": "19B",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.724
    },
    {
      "source": 1,
      "x": 1754,
      "y": 266,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "4A",
      "gate": 1,
      "gateKind": "not",
      "by": "tool",
      "score": 0.571
    },
    {
      "source": 1,
      "x": 1754,
      "y": 177,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "ref": "4A",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.586
    },
    {
      "source": 1,
      "x": 2358,
      "y": 1416,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "ref": "4A",
      "gate": 3,
      "gateKind": "not",
      "by": "tool",
      "score": 0.552
    },
    {
      "source": 1,
      "x": 2054,
      "y": 485,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "ref": "4A",
      "gate": 4,
      "gateKind": "not",
      "by": "tool",
      "score": 0.61
    },
    {
      "source": 1,
      "x": 1756,
      "y": 530,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "ref": "4A",
      "gate": 5,
      "gateKind": "not",
      "by": "tool",
      "score": 0.6
    },
    {
      "source": 1,
      "x": 1755,
      "y": 442,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "ref": "4A",
      "gate": 6,
      "gateKind": "not",
      "by": "tool",
      "score": 0.549
    },
    {
      "source": 1,
      "x": 1463,
      "y": 887,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "ref": "4D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 758,
      "y": 1998,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "ref": "4D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1852,
      "y": 1298,
      "width": 96,
      "height": 186,
      "kind": "chip",
      "ref": "1D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2180,
      "y": 1297,
      "width": 93,
      "height": 186,
      "kind": "chip",
      "ref": "1D",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 2945,
      "y": 1653,
      "width": 65,
      "height": 127,
      "kind": "gate",
      "ref": "13B",
      "gateKind": "nand",
      "by": "tool",
      "score": 0.375
    },
    {
      "source": 1,
      "x": 2943,
      "y": 1471,
      "width": 65,
      "height": 129,
      "kind": "gate",
      "ref": "13B",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.481
    },
    {
      "source": 1,
      "x": 2568,
      "y": 187,
      "width": 34,
      "height": 125,
      "kind": "gate",
      "ref": "10A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.549
    },
    {
      "source": 1,
      "x": 2717,
      "y": 201,
      "width": 34,
      "height": 127,
      "kind": "gate",
      "ref": "10A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.43
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 69,
        "sheetNumber": "2A55",
        "revision": "1055/VI",
        "title": "MEMORY CONTROL",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322054-1.jpg",
        "catalogueFile": "322054/322054-Component Side - PCB Version III.jpg",
        "side": "component",
        "version": "III",
        "caption": "Component side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322054-2.jpg",
        "catalogueFile": "322054/322054-Solder Side - PCB Version III.jpg",
        "side": "solder",
        "version": "III",
        "caption": "Solder side, PCB version III"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322054-3.jpg",
        "catalogueFile": "322054/322054-Component Side - PCB Version V.jpg",
        "side": "component",
        "version": "V",
        "caption": "Component side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322054-4.jpg",
        "catalogueFile": "322054/322054-Solder Side - PCB Version V.jpg",
        "side": "solder",
        "version": "V",
        "caption": "Solder side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322054-5.jpg",
        "catalogueFile": "322054/322054-Component Side - PCB Version VI.jpg",
        "side": "component",
        "version": "VI",
        "caption": "Component side, PCB version VI"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322054-6.jpg",
        "catalogueFile": "322054/322054-Solder Side - PCB Version VI.jpg",
        "side": "solder",
        "version": "VI",
        "caption": "Solder side, PCB version VI"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322054.html",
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
      "x": 657,
      "y": 672,
      "width": 96,
      "height": 508,
      "kind": "chip",
      "code": "15-16A",
      "type": "74154",
      "readBy": "a person, 2026-12-24",
      "score": 0.682,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74154 written in the box",
      "found": {
        "x": 655,
        "y": 677,
        "width": 102,
        "height": 538
      }
    },
    {
      "source": 1,
      "x": 416,
      "y": 571,
      "width": 95,
      "height": 360,
      "kind": "chip",
      "code": "12A",
      "type": "74157",
      "score": 0.914,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "74157 written in the box",
      "found": {
        "x": 422,
        "y": 508,
        "width": 82,
        "height": 483
      }
    },
    {
      "source": 1,
      "x": 2183,
      "y": 1687,
      "width": 93,
      "height": 187,
      "kind": "chip",
      "code": "11D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.492,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, 7474 written in the box",
      "found": {
        "x": 2185,
        "y": 1686,
        "width": 91,
        "height": 192
      }
    },
    {
      "source": 1,
      "x": 2184,
      "y": 835,
      "width": 94,
      "height": 187,
      "kind": "chip",
      "code": "1B",
      "type": "74S74",
      "readBy": "a person, 2026-12-24",
      "score": 0.321,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74S74, 74S74 written in the box",
      "found": {
        "x": 2191,
        "y": 828,
        "width": 78,
        "height": 211
      }
    },
    {
      "source": 1,
      "x": 1856,
      "y": 1688,
      "width": 94,
      "height": 188,
      "kind": "chip",
      "code": "11D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0.413,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 7474, 7474 written in the box",
      "found": {
        "x": 1860,
        "y": 1702,
        "width": 84,
        "height": 177
      }
    },
    {
      "source": 1,
      "x": 2848,
      "y": 1040,
      "width": 95,
      "height": 180,
      "kind": "chip",
      "code": "1B",
      "type": "74S74",
      "readBy": "a person, 2026-12-24",
      "score": 0.374,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "half of a 74S74, 74S74 written in the box",
      "found": {
        "x": 2861,
        "y": 1066,
        "width": 73,
        "height": 119
      }
    },
    {
      "source": 1,
      "x": 2178,
      "y": 1284,
      "width": 96,
      "height": 220,
      "kind": "gate",
      "gate": "other",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "chip 1D found as a gate; the chip has its own chip box"
    },
    {
      "source": 1,
      "x": 398,
      "y": 2000,
      "width": 64,
      "height": 333,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "15B",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.859,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT, no type at the box; type from the parts list (2 pk 74S64)",
      "found": {
        "x": 399,
        "y": 2084,
        "width": 62,
        "height": 172
      }
    },
    {
      "source": 1,
      "x": 2635,
      "y": 729,
      "width": 64,
      "height": 333,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "10B",
      "type": "74S64",
      "readBy": "a person, 2026-12-24",
      "score": 0.46,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT, S64 written under the box",
      "found": {
        "x": 2636,
        "y": 827,
        "width": 61,
        "height": 136
      }
    },
    {
      "source": 1,
      "x": 2945,
      "y": 1653,
      "width": 65,
      "height": 127,
      "kind": "gate",
      "gate": "nand",
      "code": "13B",
      "readBy": "a person, 2026-12-24",
      "score": 0.375,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with H in the box; the parts list has 1 pk 74H51, the catalogue has no 74H51 file, type left empty",
      "found": {
        "x": 2942,
        "y": 1654,
        "width": 47,
        "height": 127
      }
    },
    {
      "source": 1,
      "x": 2943,
      "y": 1471,
      "width": 65,
      "height": 129,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "13B",
      "readBy": "a person, 2026-12-24",
      "score": 0.481,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT with H in the box; the parts list has 1 pk 74H51, the catalogue has no 74H51 file, type left empty",
      "found": {
        "x": 2945,
        "y": 1485,
        "width": 50,
        "height": 105
      }
    },
    {
      "source": 1,
      "x": 391,
      "y": 1280,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "18C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.433,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 394,
        "y": 1280,
        "width": 65,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 720,
      "y": 1277,
      "width": 65,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "18C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.342,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 723,
        "y": 1279,
        "width": 61,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 396,
      "y": 1821,
      "width": 64,
      "height": 66,
      "kind": "gate",
      "gate": "or",
      "code": "18C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.431,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 401,
        "y": 1817,
        "width": 57,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 3021,
      "y": 525,
      "width": 35,
      "height": 244,
      "kind": "gate",
      "gate": "nand",
      "code": "14D",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.377,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "eight-input NAND gate; type from the parts list",
      "found": {
        "x": 3021,
        "y": 594,
        "width": 35,
        "height": 105
      }
    },
    {
      "source": 1,
      "x": 726,
      "y": 1818,
      "width": 64,
      "height": 67,
      "kind": "gate",
      "gate": "or",
      "code": "18C",
      "type": "7432",
      "readBy": "a person, 2026-12-24",
      "score": 0.388,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "OR gate; type from the parts list",
      "found": {
        "x": 729,
        "y": 1824,
        "width": 59,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 543,
      "y": 1473,
      "width": 52,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "17B",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.678,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (1 pk 7437)",
      "found": {
        "x": 541,
        "y": 1474,
        "width": 49,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 2021,
      "y": 190,
      "width": 35,
      "height": 125,
      "kind": "gate",
      "gate": "nand",
      "code": "7A",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.463,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; type from the parts list; the list has 2 pk 7420 and 1 pk 7413 for the positions 5B, 7A and 11C, 7A stored as 7420",
      "found": {
        "x": 2022,
        "y": 210,
        "width": 39,
        "height": 88
      }
    },
    {
      "source": 1,
      "x": 1012,
      "y": 405,
      "width": 34,
      "height": 94,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.445,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; type from the parts list",
      "found": {
        "x": 1008,
        "y": 424,
        "width": 51,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 545,
      "y": 1624,
      "width": 49,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "17B",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.597,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (1 pk 7437)",
      "found": {
        "x": 541,
        "y": 1628,
        "width": 51,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1281,
      "y": 550,
      "width": 34,
      "height": 93,
      "kind": "gate",
      "gate": "nand",
      "code": "8C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.323,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; type from the parts list",
      "found": {
        "x": 1257,
        "y": 541,
        "width": 50,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1069,
      "y": 182,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "7B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.322,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1048,
        "y": 169,
        "width": 44,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 2568,
      "y": 187,
      "width": 34,
      "height": 125,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "readBy": "a person, 2026-12-24",
      "score": 0.549,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate with S under the box; the parts list has 1 pk 74S20, the catalogue has no 74S20 file, type left empty",
      "found": {
        "x": 2568,
        "y": 203,
        "width": 35,
        "height": 93
      }
    },
    {
      "source": 1,
      "x": 1284,
      "y": 948,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "1C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.455,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1285,
        "y": 938,
        "width": 41,
        "height": 79
      }
    },
    {
      "source": 1,
      "x": 2717,
      "y": 201,
      "width": 34,
      "height": 127,
      "kind": "gate",
      "gate": "nand",
      "code": "10A",
      "readBy": "a person, 2026-12-24",
      "score": 0.43,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate with S under the box; the parts list has 1 pk 74S20, the catalogue has no 74S20 file, type left empty",
      "found": {
        "x": 2715,
        "y": 225,
        "width": 38,
        "height": 82
      }
    },
    {
      "source": 1,
      "x": 1500,
      "y": 1767,
      "width": 35,
      "height": 246,
      "kind": "gate",
      "gate": "nand",
      "code": "6C",
      "type": "7430",
      "readBy": "a person, 2026-12-24",
      "score": 0.538,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "eight-input NAND gate; type from the parts list",
      "found": {
        "x": 1502,
        "y": 1850,
        "width": 39,
        "height": 79
      }
    },
    {
      "source": 1,
      "x": 2063,
      "y": 749,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "6D",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.474,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate with S under the box; type from the parts list (1 pk 74S00)",
      "found": {
        "x": 2064,
        "y": 751,
        "width": 43,
        "height": 70
      }
    },
    {
      "source": 1,
      "x": 3229,
      "y": 773,
      "width": 37,
      "height": 124,
      "kind": "gate",
      "gate": "nor",
      "code": "1A",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.442,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NOR gate with strobe; type from the parts list (1 pk 7425)",
      "found": {
        "x": 3228,
        "y": 793,
        "width": 36,
        "height": 82
      }
    },
    {
      "source": 1,
      "x": 2668,
      "y": 1146,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "1C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.432,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2667,
        "y": 1140,
        "width": 44,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 3082,
      "y": 895,
      "width": 34,
      "height": 60,
      "kind": "gate",
      "gate": "nand",
      "code": "1C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.586,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 3080,
        "y": 895,
        "width": 43,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 3140,
      "y": 348,
      "width": 34,
      "height": 124,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.713,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; type from the parts list; the list has 2 pk 7420 and 1 pk 7413 for the positions 5B, 7A and 11C, 11C stored as 7420",
      "found": {
        "x": 3142,
        "y": 375,
        "width": 38,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 1613,
      "y": 1096,
      "width": 36,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "16D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.348,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1594,
        "y": 1089,
        "width": 48,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2788,
      "y": 1231,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "3B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.308,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 2771,
        "y": 1224,
        "width": 47,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 381,
      "y": 188,
      "width": 34,
      "height": 96,
      "kind": "gate",
      "gate": "nand",
      "code": "9D",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.329,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; type from the parts list",
      "found": {
        "x": 382,
        "y": 197,
        "width": 39,
        "height": 72
      }
    },
    {
      "source": 1,
      "x": 1596,
      "y": 2070,
      "width": 43,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "5C",
      "score": 0.305,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "pin numbers 13 and 12 beside gate 6D, not a symbol"
    },
    {
      "source": 1,
      "x": 2569,
      "y": 396,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "7B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.3,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2558,
        "y": 369,
        "width": 42,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1741,
      "y": 2092,
      "width": 33,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "6D",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.375,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate with S under the box; type from the parts list (1 pk 74S00)",
      "found": {
        "x": 1741,
        "y": 2093,
        "width": 41,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 1557,
      "y": 1481,
      "width": 35,
      "height": 127,
      "kind": "gate",
      "gate": "nand",
      "code": "5B",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0.433,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; type from the parts list; the list has 2 pk 7420 and 1 pk 7413 for the positions 5B, 7A and 11C, 5B stored as 7413 because one of its gates takes the signal filtered by 220 ohm and 820 pF",
      "found": {
        "x": 1560,
        "y": 1508,
        "width": 35,
        "height": 76
      }
    },
    {
      "source": 1,
      "x": 3176,
      "y": 948,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "1C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.496,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 3175,
        "y": 941,
        "width": 36,
        "height": 73
      }
    },
    {
      "source": 1,
      "x": 1282,
      "y": 669,
      "width": 34,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "7B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.432,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 1282,
        "y": 663,
        "width": 40,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 2465,
      "y": 555,
      "width": 52,
      "height": 47,
      "kind": "gate",
      "gate": "nand",
      "code": "1C",
      "score": 0.304,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "pin numbers 12 and 13 beside gate 7B, not a symbol"
    },
    {
      "source": 1,
      "x": 538,
      "y": 1029,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "13C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.339,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 535,
        "y": 1043,
        "width": 47,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 384,
      "y": 424,
      "width": 35,
      "height": 124,
      "kind": "gate",
      "gate": "nand",
      "code": "5B",
      "type": "7413",
      "readBy": "a person, 2026-12-24",
      "score": 0.351,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; type from the parts list; the list has 2 pk 7420 and 1 pk 7413 for the positions 5B, 7A and 11C, 5B stored as 7413 because one of its gates takes the signal filtered by 220 ohm and 820 pF",
      "found": {
        "x": 385,
        "y": 450,
        "width": 33,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 275,
      "y": 1537,
      "width": 49,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "17B",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.552,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "pointed NAND gate; type from the parts list (1 pk 7437)",
      "found": {
        "x": 275,
        "y": 1537,
        "width": 38,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 1934,
      "y": 456,
      "width": 35,
      "height": 124,
      "kind": "gate",
      "gate": "nor",
      "code": "1A",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.473,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NOR gate with strobe; type from the parts list (1 pk 7425)",
      "found": {
        "x": 1933,
        "y": 483,
        "width": 35,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2479,
      "y": 574,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "7B",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.456,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2482,
        "y": 569,
        "width": 32,
        "height": 74
      }
    },
    {
      "source": 1,
      "x": 1288,
      "y": 1648,
      "width": 37,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.578,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1292,
        "y": 1650,
        "width": 37,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 1622,
      "y": 2079,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "nand",
      "code": "6D",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.332,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate with S under the box; type from the parts list (1 pk 74S00)",
      "found": {
        "x": 1624,
        "y": 2078,
        "width": 35,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 1677,
      "y": 1691,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "16D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.654,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1678,
        "y": 1687,
        "width": 32,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 422,
      "y": 1459,
      "width": 35,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "16C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.577,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 424,
        "y": 1462,
        "width": 36,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1233,
      "y": 1874,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "3B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.53,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1234,
        "y": 1872,
        "width": 32,
        "height": 69
      }
    },
    {
      "source": 1,
      "x": 2426,
      "y": 2207,
      "width": 33,
      "height": 95,
      "kind": "gate",
      "gate": "nand",
      "code": "19D",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.404,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "three-input NAND gate; type from the parts list",
      "found": {
        "x": 2425,
        "y": 2227,
        "width": 35,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 1226,
      "y": 1319,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "19A",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.617,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list; only one gate of 19A is drawn",
      "found": {
        "x": 1230,
        "y": 1319,
        "width": 32,
        "height": 68
      }
    },
    {
      "source": 1,
      "x": 2484,
      "y": 805,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.49,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2486,
        "y": 805,
        "width": 33,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 424,
      "y": 1641,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "19B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.565,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 427,
        "y": 1642,
        "width": 33,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 996,
      "y": 2098,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "16D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.454,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 999,
        "y": 2095,
        "width": 30,
        "height": 71
      }
    },
    {
      "source": 1,
      "x": 190,
      "y": 2283,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "19B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.508,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 193,
        "y": 2285,
        "width": 35,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2763,
      "y": 1460,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "16C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.514,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2766,
        "y": 1460,
        "width": 34,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2040,
      "y": 2178,
      "width": 36,
      "height": 67,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.58,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2042,
        "y": 2183,
        "width": 39,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 1754,
      "y": 266,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.571,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1756,
        "y": 269,
        "width": 36,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2569,
      "y": 513,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.484,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2572,
        "y": 517,
        "width": 36,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 500,
      "y": 201,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "16C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.585,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 503,
        "y": 206,
        "width": 37,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1754,
      "y": 177,
      "width": 34,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.586,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1756,
        "y": 182,
        "width": 36,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1798,
      "y": 1899,
      "width": 35,
      "height": 126,
      "kind": "gate",
      "gate": "nand",
      "code": "11C",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0.532,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "four-input NAND gate; type from the parts list; the list has 2 pk 7420 and 1 pk 7413 for the positions 5B, 7A and 11C, 11C stored as 7420",
      "found": {
        "x": 1800,
        "y": 1929,
        "width": 30,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 1676,
      "y": 1510,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.49,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1678,
        "y": 1513,
        "width": 34,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 1346,
      "y": 1317,
      "width": 35,
      "height": 68,
      "kind": "gate",
      "gate": "not",
      "code": "19B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.604,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1348,
        "y": 1321,
        "width": 35,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2358,
      "y": 1416,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.552,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2361,
        "y": 1418,
        "width": 35,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 423,
      "y": 1551,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "nor",
      "code": "16D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.465,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 425,
        "y": 1553,
        "width": 33,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 3018,
      "y": 244,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "19B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.607,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 3021,
        "y": 249,
        "width": 34,
        "height": 58
      }
    },
    {
      "source": 1,
      "x": 1290,
      "y": 1529,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "3C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.517,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1291,
        "y": 1533,
        "width": 38,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 2185,
      "y": 2045,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "6D",
      "type": "74S00",
      "readBy": "a person, 2026-12-24",
      "score": 0.658,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate with S under the box; type from the parts list (1 pk 74S00)",
      "found": {
        "x": 2189,
        "y": 2048,
        "width": 32,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 2702,
      "y": 1566,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "16C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.666,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2705,
        "y": 1570,
        "width": 34,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 1294,
      "y": 2244,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "19B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.577,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1297,
        "y": 2249,
        "width": 34,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 537,
      "y": 940,
      "width": 36,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "16C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.564,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 541,
        "y": 943,
        "width": 34,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 1232,
      "y": 1784,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "3B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.764,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1234,
        "y": 1787,
        "width": 30,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 501,
      "y": 321,
      "width": 36,
      "height": 64,
      "kind": "gate",
      "gate": "not",
      "code": "16C",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.591,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 503,
        "y": 326,
        "width": 37,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 1116,
      "y": 1890,
      "width": 32,
      "height": 66,
      "kind": "gate",
      "gate": "nor",
      "code": "3B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.566,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NOR gate; type from the parts list",
      "found": {
        "x": 1115,
        "y": 1892,
        "width": 30,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2780,
      "y": 602,
      "width": 35,
      "height": 64,
      "kind": "gate",
      "gate": "nand",
      "code": "13C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 2776,
        "y": 585,
        "width": 36,
        "height": 50
      }
    },
    {
      "source": 1,
      "x": 2054,
      "y": 485,
      "width": 33,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.61,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2056,
        "y": 492,
        "width": 35,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 2935,
      "y": 796,
      "width": 34,
      "height": 61,
      "kind": "gate",
      "gate": "not",
      "code": "19B",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.724,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 2937,
        "y": 800,
        "width": 34,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 1756,
      "y": 530,
      "width": 35,
      "height": 66,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.6,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1759,
        "y": 538,
        "width": 36,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 1755,
      "y": 442,
      "width": 35,
      "height": 65,
      "kind": "gate",
      "gate": "not",
      "code": "4A",
      "type": "7404",
      "readBy": "a person, 2026-12-24",
      "score": 0.549,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "inverter; type from the parts list",
      "found": {
        "x": 1758,
        "y": 452,
        "width": 38,
        "height": 45
      }
    },
    {
      "source": 1,
      "x": 419,
      "y": 1105,
      "width": 34,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "13C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.515,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 421,
        "y": 1112,
        "width": 33,
        "height": 49
      }
    },
    {
      "source": 1,
      "x": 1395,
      "y": 1587,
      "width": 35,
      "height": 37,
      "kind": "gate",
      "gate": "not",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "the diode 1N4148, not a chip or gate"
    },
    {
      "source": 1,
      "x": 3019,
      "y": 334,
      "width": 34,
      "height": 66,
      "kind": "gate",
      "gate": "nand",
      "code": "13C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.647,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND gate; type from the parts list",
      "found": {
        "x": 3024,
        "y": 343,
        "width": 27,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 1715,
      "y": 2108,
      "width": 28,
      "height": 35,
      "kind": "gate",
      "gate": "nand",
      "score": 0.317,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "pin number 9 beside gate 6D, not a symbol"
    },
    {
      "source": 1,
      "x": 2077,
      "y": 2181,
      "width": 18,
      "height": 26,
      "kind": "gate",
      "gate": "nand",
      "code": "3C",
      "score": 0.337,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "pin number 6 beside inverter 3C, not a symbol"
    },
    {
      "source": 1,
      "x": 1463,
      "y": 887,
      "width": 94,
      "height": 185,
      "kind": "chip",
      "code": "4D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, 7474 written in the box"
    },
    {
      "source": 1,
      "x": 758,
      "y": 1998,
      "width": 94,
      "height": 183,
      "kind": "chip",
      "code": "4D",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 7474, no type in this box; the other half of 4D carries 7474"
    },
    {
      "source": 1,
      "x": 1852,
      "y": 1298,
      "width": 96,
      "height": 186,
      "kind": "chip",
      "code": "1D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 2180,
      "y": 1297,
      "width": 93,
      "height": 186,
      "kind": "chip",
      "code": "1D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "half of a 74123, 123 written in the box"
    },
    {
      "source": 1,
      "x": 1280,
      "y": 431,
      "width": 34,
      "height": 95,
      "kind": "gate",
      "code": "8C",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list"
    },
    {
      "source": 1,
      "x": 2669,
      "y": 1232,
      "width": 34,
      "height": 96,
      "kind": "gate",
      "code": "9D",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list"
    },
    {
      "source": 1,
      "x": 2306,
      "y": 2118,
      "width": 34,
      "height": 96,
      "kind": "gate",
      "code": "9D",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list"
    },
    {
      "source": 1,
      "x": 176,
      "y": 2122,
      "width": 34,
      "height": 95,
      "kind": "gate",
      "code": "19D",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list"
    },
    {
      "source": 1,
      "x": 1554,
      "y": 1270,
      "width": 35,
      "height": 97,
      "kind": "gate",
      "code": "19D",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; three-input NAND gate; type from the parts list"
    },
    {
      "source": 1,
      "x": 1278,
      "y": 195,
      "width": 35,
      "height": 125,
      "kind": "gate",
      "code": "7A",
      "type": "7420",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; four-input NAND gate; type from the parts list; the list has 2 pk 7420 and 1 pk 7413 for the positions 5B, 7A and 11C, 7A stored as 7420"
    }
  ]
}
