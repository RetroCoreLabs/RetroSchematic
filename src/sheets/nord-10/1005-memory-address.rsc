{
  "format": "nd-netlist",
  "formatVersion": 3,
  "file": {
    "revision": 10,
    "modified": "2027-01-02T01:16:33Z"
  },
  "sheet": {
    "id": "2A05",
    "title": "MEMORY ADDRESS",
    "machine": "NORD-10",
    "bus": "nord-10",
    "company": "A/S Norsk Data-Elektronikk",
    "source": {
      "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
      "pdfPage": 8
    },
    "note": "Parts, gates and wires read pin by pin from the original page.\nsheet 1: Parts list as printed on the page: 1 pk. 7474, 1 pk 7437, 1 7400, 2 7402, 1 7409, 1 7410, 4 7416, 1 7425, 1 7450, 4 74123, 2 74157, 6 74175, 4 DM8831; 29 pk. The reading has the same counts: 7474 4E; 7437 12A; 7400 12C; 7402 12B 12D; 7409 14D; 7410 14B; 7416 10B 10C 10D 14A; 7425 10A; 7450 14C; 74123 18A 18B 18C 18D; 74157 6C 6D; 74175 6A 6B 8A 8B 8C 8D; DM8831 2A 2B 2C 2D. The list names no resistors, capacitors or lamp.\nsheet 1: Types printed on the page: 74175 in the boxes 8D, 8C, 8B, 8A, 6B, 6A; 74157 in 6D, 6C; DM8831 in 2D, 2C, 2B, 2A (written 8831); 7474 in 4E; 7409 under the upper 14D gate; 7416 once, under the last gate (14A) of the column of sixteen drivers on the left. 10B, 10C and 10D are in that column, drawn the same way, with no type at their own symbols: they are on the inferred line.\nsheet 1: Types NOT printed at the symbol, taken from the parts list by the kind of symbol and the drawn pin numbers against the catalogue pinout: one-shot boxes with a capacitor and resistor on pins 14, 15 and 6, 7 = 74123 (18A, 18B, 18C, 18D; 4 in the list); four-input boxes with a cross and a fifth pin on the short side (3, 11) = 7425 (10A); two-input boxes with a cross, output pins 1, 4, 13 = 7402 (12B, 12D; 2 in the list); three-input plain boxes, pins 9, 10, 11 to 8 and 1, 2, 13 to 12 and 3, 4, 5 to 6 = 7410 (14B); box of two two-input halves and a cross, pins 1, 13, 10, 9 to 8 and 2, 3, 4, 5 to 6 = 7450 (14C).\nsheet 1: 12C and 12A: both are two-input NAND gates with the same pin numbers (1, 2 to 3; 4, 5 to 6; 9, 10 to 8; 12, 13 to 11), and the list has one 7400 and one 7437. 12C is drawn as a plain box, 12A as a box with a pointed output side (the driver shape, as the 7416 drivers); 12A drives plug pins 89, 91 and 92. On that the plain box 12C is written 7400 and the pointed 12A 7437. The pin numbers alone cannot tell the two apart.\nsheet 1: 10A is the 7425 NOR with strobe: the four inputs on the left, the strobe drawn on the short side between the two symbols (pin 3 of the upper gate, pin 11 of the lower gate), written kind other with the strobe as the last input.\nsheet 1: Each MR line from its circle (22 to 37) has a dot and a branch to an open diamond with no name of its own: the net label of that MR signal. The same names with level digit 1 are printed at the D inputs of 8D, 8C, 8B, 8A; MR15, MR16 and MR17 are also printed at the 10A inputs. MR16 (circle 38) and MR17 (circle 39) have a diamond at 6B pins 4 and 5.\nsheet 1: The position code over the driver of MR11 is smudged; it stands between two symbols marked 10B and 14A and its pins 3 and 4 are the pair the three other 10B gates leave free. The digits 1 (14A, MR12) and 5, 6 (10B, MR9) are faint.\nsheet 1: The signal printed as the digit 1 with level digit 1 is written as the net 1. Three 1k resistors (R18, R5, R17) each go from a bare bar to a diamond printed 1 (level 1).\nsheet 1: Bare bars: fifteen resistors end in a short bar with no text (R18, R5, R17, R15, R16, R12, R1, R2, R4, R6, R8, R9, R7, R10, R3). No bar on this page carries a supply name; the only printed supply text is +5V at the lamp, which has no bar. The bar ends are left open and not written on +5V.\nsheet 1: 6D pin 1: the name at the wire end is damaged by a mark in the scan: a T, a second letter that cannot be read, a gap, and the level digit 0. At the same place 6C pin 1 is printed TR13 (level 0). Left open.\nsheet 1: 8C upper output: the digit has its top filled in the scan and looks like a 2 at first; enlarged it has the middle stroke of a 3, like the 3 at 8D, 8B and 8A.\nsheet 1: DM8831 boxes: pins 2 and 14 are drawn together at the top (2D and 2C to a ground sign, 2B and 2A to TR13 level 0), pins 7 and 9 together at the lower left to a ground sign, pins 1 and 15 together at the bottom to TRE (level 0).\nsheet 1: Circle 20 is printed DMA GRANT (two words, level 0); written DMA_GRANT~.\nsheet 1: 6B outputs: pins 11 and 14 are short stubs. The pin with the diamond PST2 (level 0) has a smudged number that reads 10 or 12; pin 12 is printed at the FETCH input on the left side of the same box, so it is written 10 (inferred).\nsheet 1: 6A: pins 12 and 13 are joined and go to a ground sign; pin 11 is a short stub.\nsheet 1: The line of DRW (level 0) to 14D pin 10 crosses the upright wire between R15 and R14 with no dot: not joined. That upright wire has its dot on the line of circle 93 (DRM, level 0) to pin 9. R15 and R14 have no value printed.\nsheet 1: The 1 (level 1) line to 18D pin 2 crosses the wire from 14D pin 8 down to 18D pin 1 with no dot: not joined.\nsheet 1: C-18D-1: the capacitor between 18D pins 14 and 15 is printed 100 with no unit: written with type C.\nsheet 1: R13 is printed 220 with no unit; its name under it is smudged (R, then 1 and 3; no other resistor on the page is R13). L-14D-1 is drawn as a lamp (circle with a cross) with the text \"MEMORY IDLE\", between the text +5V and R13. Pin 1 = the +5V end, pin 2 = the resistor end; no pin numbers printed.\nsheet 1: Capacitors: pin 1 is the end at the one-shot's pin 14 or 6, pin 2 the end at pin 15 or 7 (the dot where the resistor joins). Resistors: pin 1 is the end on the signal line, pin 2 the other end. The drawing prints no pin numbers for them.\nsheet 1: Four capacitors are printed with the digit 0 as their value and no name: at 18A pins 14-15 (C-18A-1), 18A pins 6-7 (C-18A-2), 18B pins 6-7 (C-18B-1), 18C pins 6-7 (C-18C-1). Written with type C. C1 is printed 100pF. C2 is printed with three digits and pF; the middle digit is damaged (650pF or 680pF), so it is written with type C.\nsheet 1: R6 is printed 10k-R6 (value first). 18B pin 5 is a short stub. 18D pin 13 is a short stub.\nsheet 1: 18C pin 3 is printed RESET with an open ring as level digit (0), the same signal as the RESET (level 0) diamond at 18D pin 4.\nsheet 1: The UA (level 0) wire comes down to a dot at 12A pin 4 and on to 12A pin 10; it crosses the LSIC line and the wire to 12A pin 5 with no dot. 10A pin 6 has a dot from which one wire goes up to the diamond LSIC (level 1) and one down to 12A pin 5.\nsheet 1: 14B upper and lower gate are cross-coupled by two crossed wires: pin 8 (BLOCK level 0) to pin 13, pin 12 (BLOCK level 1) to pin 11.\nsheet 1: The wire from 12D pin 1 down to 14C pins 13 and 10 crosses the PYE1 line (circle 44 to 14C pin 1) with no dot: not joined.\nsheet 1: 4E: one half drawn (pins 12, 11, 10 at the top, 9, 8). Pin 10 goes right and down to the dot between the 220 ohm resistor and the 330pF capacitor at 12D pin 13; the capacitor's other end is a ground sign. The resistor (printed 220 with an ohm sign) and the capacitor have no printed names.\nsheet 1: 14C lower half: pins 4 and 5 are joined and go to a ground sign.\nsheet 1: Circle 95 is printed UAM (level 0) and circle 48 BMBE1 (level 0); they are on one wire (two dots on the line to 12C pin 12). The net is called UAM~. R10 (to a bar) and R11 (to a ground sign) meet on that line; R10's wire crosses the UAE line with no dot. R3 5.6k is on the UAE line. R10 and R11 have no value printed.\nsheet 1: Circle 40 is printed MDE1 (level 0) and goes straight to a ground sign; nothing else is on it.\nsheet 1: No supply pins of the chips are drawn on this page; none are written.\nsheet 1: Connector: the names printed at circles 4-55 are this card's own (IB0-IB15 on 4-19, DMA GRANT 20, MOR 21, MR0-MR17 on 22-39, MDE1 40, NDRY 41, PYE 42, FETCH 43, PYE1 44, UAE 45, BME2 46, MCL 47, BMBE1 48, SIC 49, PYE2 50, SOC 51, 16BIT 52, TR13 53, TR11 54, TRA 55), not the I/O bus names of catalog/connectors/nord10-io-card-backplane.json, so no connector line is written. Circles 57-87 (odd) are MA0-MA15, 89 SICM, 91 SOCM, 92 ELC, 93 DRM, 95 UAM.\nsheet 1: Title block as printed: MEMORY ADDRESS 1005/IV, 2A05, A/S NORSK DATA-ELEKTRONIKK. Rows: Pafort pakkepos. og term.nr. 1.6.73; Forandr. f. II t. III 18.12.74; OPPDATERT T.O.M. ECO.NO.10-149 16.10.74; above the frame Ajourf. III til IV. 10.4.75/TAA.\nPins drawn as unconnected stubs: 18B.5 18D.13 6A.11 6B.11 6B.14\nOPEN, pins not settled from the drawing (left out of every net): 6D.1 R1.2 R10.2 R12.2 R15.2 R16.2 R17.2 R18.2 R2.2 R3.2 R4.2 R5.2 R6.2 R7.2 R8.2 R9.2"
  },
  "parts": [
    {
      "ref": "2C",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18C",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "2B",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2D",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "2A",
      "type": "8831",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6A",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6B",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6D",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8A",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8B",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "6C",
      "type": "74157",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18A",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "18D",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "8D",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "8C",
      "type": "74175",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "14C",
      "type": "7450",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14D",
      "type": "7409",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12C",
      "type": "7400",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10B",
      "type": "7416",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12A",
      "type": "7437",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10C",
      "type": "7416",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10A",
      "type": "7425",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14A",
      "type": "7416",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "12B",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "14B",
      "type": "7410",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "10D",
      "type": "7416",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "12D",
      "type": "7402",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "4E",
      "type": "7474",
      "confidence": "read",
      "note": "Type and pins read on the original page.",
      "page": "1"
    },
    {
      "ref": "18B",
      "type": "74123",
      "confidence": "inferred",
      "note": "The type is worked out, not printed at the part; the card note says how.",
      "page": "1"
    },
    {
      "ref": "C-12D-1",
      "type": "C",
      "confidence": "read",
      "value": "330PF",
      "page": "1"
    },
    {
      "ref": "C-18A-1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-18A-2",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-18B-1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-18C-1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C-18D-1",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "C1",
      "type": "C",
      "confidence": "read",
      "value": "100PF",
      "page": "1"
    },
    {
      "ref": "C2",
      "type": "C",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "L-14D-1",
      "type": "LAMP",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R-12D-1",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R1",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R10",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R11",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R12",
      "type": "R",
      "confidence": "read",
      "value": "4.7KOHM",
      "page": "1"
    },
    {
      "ref": "R13",
      "type": "R",
      "confidence": "read",
      "value": "220OHM",
      "page": "1"
    },
    {
      "ref": "R14",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R15",
      "type": "R",
      "confidence": "read",
      "page": "1"
    },
    {
      "ref": "R16",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R17",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R18",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R2",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R3",
      "type": "R",
      "confidence": "read",
      "value": "5.6KOHM",
      "page": "1"
    },
    {
      "ref": "R4",
      "type": "R",
      "confidence": "read",
      "value": "3.3KOHM",
      "page": "1"
    },
    {
      "ref": "R5",
      "type": "R",
      "confidence": "read",
      "value": "1KOHM",
      "page": "1"
    },
    {
      "ref": "R6",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R7",
      "type": "R",
      "confidence": "read",
      "value": "5.6KOHM",
      "page": "1"
    },
    {
      "ref": "R8",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    },
    {
      "ref": "R9",
      "type": "R",
      "confidence": "read",
      "value": "10KOHM",
      "page": "1"
    }
  ],
  "gates": [
    {
      "id": "10D/12",
      "part": "10D",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "10D/6",
      "part": "10D",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10D/10",
      "part": "10D",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "10D/4",
      "part": "10D",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "10C/12",
      "part": "10C",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "10C/6",
      "part": "10C",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10C/10",
      "part": "10C",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "10C/4",
      "part": "10C",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "10B/12",
      "part": "10B",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "10B/6",
      "part": "10B",
      "kind": "not",
      "inputs": [
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10B/10",
      "part": "10B",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "10B/4",
      "part": "10B",
      "kind": "not",
      "inputs": [
        3
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "14A/2",
      "part": "14A",
      "kind": "not",
      "inputs": [
        1
      ],
      "output": 2,
      "confidence": "read"
    },
    {
      "id": "14A/12",
      "part": "14A",
      "kind": "not",
      "inputs": [
        13
      ],
      "output": 12,
      "confidence": "read"
    },
    {
      "id": "14A/10",
      "part": "14A",
      "kind": "not",
      "inputs": [
        11
      ],
      "output": 10,
      "confidence": "read"
    },
    {
      "id": "14A/8",
      "part": "14A",
      "kind": "not",
      "inputs": [
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14D/8",
      "part": "14D",
      "kind": "and",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14D/11",
      "part": "14D",
      "kind": "and",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "10A/6",
      "part": "10A",
      "kind": "other",
      "inputs": [
        1,
        2,
        4,
        5,
        3
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "10A/8",
      "part": "10A",
      "kind": "other",
      "inputs": [
        9,
        10,
        12,
        13,
        11
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12A/6",
      "part": "12A",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12A/8",
      "part": "12A",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12A/3",
      "part": "12A",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "12A/11",
      "part": "12A",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "12B/1",
      "part": "12B",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "12B/4",
      "part": "12B",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "12B/13",
      "part": "12B",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "12D/4",
      "part": "12D",
      "kind": "nor",
      "inputs": [
        5,
        6
      ],
      "output": 4,
      "confidence": "read"
    },
    {
      "id": "12D/1",
      "part": "12D",
      "kind": "nor",
      "inputs": [
        2,
        3
      ],
      "output": 1,
      "confidence": "read"
    },
    {
      "id": "12D/13",
      "part": "12D",
      "kind": "nor",
      "inputs": [
        11,
        12
      ],
      "output": 13,
      "confidence": "read"
    },
    {
      "id": "12C/6",
      "part": "12C",
      "kind": "nand",
      "inputs": [
        4,
        5
      ],
      "output": 6,
      "confidence": "read"
    },
    {
      "id": "12C/11",
      "part": "12C",
      "kind": "nand",
      "inputs": [
        12,
        13
      ],
      "output": 11,
      "confidence": "read"
    },
    {
      "id": "12C/8",
      "part": "12C",
      "kind": "nand",
      "inputs": [
        9,
        10
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "12C/3",
      "part": "12C",
      "kind": "nand",
      "inputs": [
        1,
        2
      ],
      "output": 3,
      "confidence": "read"
    },
    {
      "id": "14B/8",
      "part": "14B",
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
      "id": "14B/12",
      "part": "14B",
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
      "id": "14B/6",
      "part": "14B",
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
      "id": "14C/8",
      "part": "14C",
      "kind": "and-or-invert",
      "inputs": [
        1,
        13,
        10,
        9
      ],
      "output": 8,
      "confidence": "read"
    },
    {
      "id": "14C/6",
      "part": "14C",
      "kind": "and-or-invert",
      "inputs": [
        2,
        3,
        4,
        5
      ],
      "output": 6,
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
          "at": "10D.13",
          "confidence": "read"
        },
        {
          "at": "8D.4",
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
          "at": "10D.5",
          "confidence": "read"
        },
        {
          "at": "8D.5",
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
          "at": "10D.11",
          "confidence": "read"
        },
        {
          "at": "8D.12",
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
          "at": "10D.3",
          "confidence": "read"
        },
        {
          "at": "8D.13",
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
          "at": "10C.13",
          "confidence": "read"
        },
        {
          "at": "8C.4",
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
          "at": "10C.5",
          "confidence": "read"
        },
        {
          "at": "8C.5",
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
          "at": "10C.11",
          "confidence": "read"
        },
        {
          "at": "8C.12",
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
          "at": "10C.3",
          "confidence": "read"
        },
        {
          "at": "8C.13",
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
          "at": "10B.13",
          "confidence": "read"
        },
        {
          "at": "8B.4",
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
          "at": "10B.5",
          "confidence": "read"
        },
        {
          "at": "8B.5",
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
          "at": "10B.11",
          "confidence": "read"
        },
        {
          "at": "8B.12",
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
          "at": "10B.3",
          "confidence": "read"
        },
        {
          "at": "8B.13",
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
          "at": "14A.1",
          "confidence": "read"
        },
        {
          "at": "8A.4",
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
          "at": "14A.13",
          "confidence": "read"
        },
        {
          "at": "8A.5",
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
          "at": "14A.11",
          "confidence": "read"
        },
        {
          "at": "8A.12",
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
          "at": "14A.9",
          "confidence": "read"
        },
        {
          "at": "8A.13",
          "confidence": "read"
        },
        {
          "at": "10A.2",
          "confidence": "read"
        },
        {
          "at": "10A.12",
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
          "at": "6B.4",
          "confidence": "read"
        },
        {
          "at": "10A.4",
          "confidence": "read"
        },
        {
          "at": "10A.10",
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
          "at": "6B.5",
          "confidence": "read"
        },
        {
          "at": "10A.5",
          "confidence": "read"
        },
        {
          "at": "10A.9",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA0",
      "active": "low",
      "printed": "MA0~",
      "pins": [
        {
          "at": "10D.12",
          "confidence": "read"
        },
        {
          "at": "P.57",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA1",
      "active": "low",
      "printed": "MA1~",
      "pins": [
        {
          "at": "10D.6",
          "confidence": "read"
        },
        {
          "at": "P.59",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA2",
      "active": "low",
      "printed": "MA2~",
      "pins": [
        {
          "at": "10D.10",
          "confidence": "read"
        },
        {
          "at": "P.61",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA3",
      "active": "low",
      "printed": "MA3~",
      "pins": [
        {
          "at": "10D.4",
          "confidence": "read"
        },
        {
          "at": "P.63",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA4",
      "active": "low",
      "printed": "MA4~",
      "pins": [
        {
          "at": "10C.12",
          "confidence": "read"
        },
        {
          "at": "P.65",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA5",
      "active": "low",
      "printed": "MA5~",
      "pins": [
        {
          "at": "10C.6",
          "confidence": "read"
        },
        {
          "at": "P.67",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA6",
      "active": "low",
      "printed": "MA6~",
      "pins": [
        {
          "at": "10C.10",
          "confidence": "read"
        },
        {
          "at": "P.69",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA7",
      "active": "low",
      "printed": "MA7~",
      "pins": [
        {
          "at": "10C.4",
          "confidence": "read"
        },
        {
          "at": "P.71",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA8",
      "active": "low",
      "printed": "MA8~",
      "pins": [
        {
          "at": "10B.12",
          "confidence": "read"
        },
        {
          "at": "P.73",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA9",
      "active": "low",
      "printed": "MA9~",
      "pins": [
        {
          "at": "10B.6",
          "confidence": "read"
        },
        {
          "at": "P.75",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA10",
      "active": "low",
      "printed": "MA10~",
      "pins": [
        {
          "at": "10B.10",
          "confidence": "read"
        },
        {
          "at": "P.77",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA11",
      "active": "low",
      "printed": "MA11~",
      "pins": [
        {
          "at": "10B.4",
          "confidence": "read"
        },
        {
          "at": "P.79",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA12",
      "active": "low",
      "printed": "MA12~",
      "pins": [
        {
          "at": "14A.2",
          "confidence": "read"
        },
        {
          "at": "P.81",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA13",
      "active": "low",
      "printed": "MA13~",
      "pins": [
        {
          "at": "14A.12",
          "confidence": "read"
        },
        {
          "at": "P.83",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA14",
      "active": "low",
      "printed": "MA14~",
      "pins": [
        {
          "at": "14A.10",
          "confidence": "read"
        },
        {
          "at": "P.85",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "MA15",
      "active": "low",
      "printed": "MA15~",
      "pins": [
        {
          "at": "14A.8",
          "confidence": "read"
        },
        {
          "at": "P.87",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "1",
      "active": "high",
      "pins": [
        {
          "at": "R18.1",
          "confidence": "read"
        },
        {
          "at": "R5.1",
          "confidence": "read"
        },
        {
          "at": "R17.1",
          "confidence": "read"
        },
        {
          "at": "8D.1",
          "confidence": "read"
        },
        {
          "at": "8C.1",
          "confidence": "read"
        },
        {
          "at": "8B.1",
          "confidence": "read"
        },
        {
          "at": "8A.1",
          "confidence": "read"
        },
        {
          "at": "6B.1",
          "confidence": "read"
        },
        {
          "at": "6A.1",
          "confidence": "read"
        },
        {
          "at": "10A.3",
          "confidence": "read"
        },
        {
          "at": "10A.11",
          "confidence": "read"
        },
        {
          "at": "18D.2",
          "confidence": "read"
        },
        {
          "at": "18D.3",
          "confidence": "read"
        },
        {
          "at": "18A.3",
          "confidence": "read"
        },
        {
          "at": "18A.11",
          "confidence": "read"
        },
        {
          "at": "18B.3",
          "confidence": "read"
        },
        {
          "at": "18B.11",
          "confidence": "read"
        },
        {
          "at": "18C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PEAS",
      "active": "high",
      "pins": [
        {
          "at": "12D.4",
          "confidence": "read"
        },
        {
          "at": "8D.9",
          "confidence": "read"
        },
        {
          "at": "8C.9",
          "confidence": "read"
        },
        {
          "at": "8B.9",
          "confidence": "read"
        },
        {
          "at": "8A.9",
          "confidence": "read"
        },
        {
          "at": "6B.9",
          "confidence": "read"
        },
        {
          "at": "12C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_3",
      "active": "none",
      "pins": [
        {
          "at": "8D.3",
          "confidence": "read"
        },
        {
          "at": "6D.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_6",
      "active": "none",
      "pins": [
        {
          "at": "8D.6",
          "confidence": "read"
        },
        {
          "at": "6D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_11",
      "active": "none",
      "pins": [
        {
          "at": "8D.11",
          "confidence": "read"
        },
        {
          "at": "6D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8D_14",
      "active": "none",
      "pins": [
        {
          "at": "8D.14",
          "confidence": "read"
        },
        {
          "at": "6D.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PST0",
      "active": "low",
      "printed": "PST0~",
      "pins": [
        {
          "at": "6B.3",
          "confidence": "read"
        },
        {
          "at": "6D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PST1",
      "active": "low",
      "printed": "PST1~",
      "pins": [
        {
          "at": "6B.6",
          "confidence": "read"
        },
        {
          "at": "6D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PST2",
      "active": "low",
      "printed": "PST2~",
      "pins": [
        {
          "at": "6B.10",
          "confidence": "inferred"
        },
        {
          "at": "6D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PST3",
      "active": "low",
      "printed": "PST3~",
      "pins": [
        {
          "at": "6B.15",
          "confidence": "read"
        },
        {
          "at": "6D.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "GND",
      "active": "none",
      "pins": [
        {
          "at": "6D.15",
          "confidence": "read"
        },
        {
          "at": "6C.15",
          "confidence": "read"
        },
        {
          "at": "2D.2",
          "confidence": "read"
        },
        {
          "at": "2D.14",
          "confidence": "read"
        },
        {
          "at": "2D.7",
          "confidence": "read"
        },
        {
          "at": "2D.9",
          "confidence": "read"
        },
        {
          "at": "2C.2",
          "confidence": "read"
        },
        {
          "at": "2C.14",
          "confidence": "read"
        },
        {
          "at": "2C.7",
          "confidence": "read"
        },
        {
          "at": "2C.9",
          "confidence": "read"
        },
        {
          "at": "2B.7",
          "confidence": "read"
        },
        {
          "at": "2B.9",
          "confidence": "read"
        },
        {
          "at": "2A.7",
          "confidence": "read"
        },
        {
          "at": "2A.9",
          "confidence": "read"
        },
        {
          "at": "6A.12",
          "confidence": "read"
        },
        {
          "at": "6A.13",
          "confidence": "read"
        },
        {
          "at": "R14.2",
          "confidence": "read"
        },
        {
          "at": "18A.9",
          "confidence": "read"
        },
        {
          "at": "18B.9",
          "confidence": "read"
        },
        {
          "at": "18C.9",
          "confidence": "read"
        },
        {
          "at": "18C.1",
          "confidence": "read"
        },
        {
          "at": "12D.12",
          "confidence": "read"
        },
        {
          "at": "C-12D-1.2",
          "confidence": "read"
        },
        {
          "at": "14C.4",
          "confidence": "read"
        },
        {
          "at": "14C.5",
          "confidence": "read"
        },
        {
          "at": "R11.2",
          "confidence": "read"
        },
        {
          "at": "P.40",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6D_4",
      "active": "none",
      "pins": [
        {
          "at": "6D.4",
          "confidence": "read"
        },
        {
          "at": "2D.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6D_7",
      "active": "none",
      "pins": [
        {
          "at": "6D.7",
          "confidence": "read"
        },
        {
          "at": "2D.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6D_9",
      "active": "none",
      "pins": [
        {
          "at": "6D.9",
          "confidence": "read"
        },
        {
          "at": "2D.10",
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
          "at": "2D.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TRE",
      "active": "low",
      "printed": "TRE~",
      "pins": [
        {
          "at": "12B.13",
          "confidence": "read"
        },
        {
          "at": "2D.1",
          "confidence": "read"
        },
        {
          "at": "2D.15",
          "confidence": "read"
        },
        {
          "at": "2C.1",
          "confidence": "read"
        },
        {
          "at": "2C.15",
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
          "at": "2A.1",
          "confidence": "read"
        },
        {
          "at": "2A.15",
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
          "at": "2D.3",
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
          "at": "2D.5",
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
          "at": "2D.11",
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
          "at": "2D.13",
          "confidence": "read"
        },
        {
          "at": "P.19",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_3",
      "active": "none",
      "pins": [
        {
          "at": "8C.3",
          "confidence": "read"
        },
        {
          "at": "6C.2",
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
          "at": "6C.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_11",
      "active": "none",
      "pins": [
        {
          "at": "8C.11",
          "confidence": "read"
        },
        {
          "at": "6C.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8C_14",
      "active": "none",
      "pins": [
        {
          "at": "8C.14",
          "confidence": "read"
        },
        {
          "at": "6C.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PST4",
      "active": "low",
      "printed": "PST4~",
      "pins": [
        {
          "at": "6A.3",
          "confidence": "read"
        },
        {
          "at": "6C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PST5",
      "active": "low",
      "printed": "PST5~",
      "pins": [
        {
          "at": "6A.6",
          "confidence": "read"
        },
        {
          "at": "6C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BLOCK",
      "active": "low",
      "printed": "BLOCK~",
      "pins": [
        {
          "at": "14B.8",
          "confidence": "read"
        },
        {
          "at": "14B.13",
          "confidence": "read"
        },
        {
          "at": "6C.10",
          "confidence": "read"
        },
        {
          "at": "18A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PST7",
      "active": "low",
      "printed": "PST7~",
      "pins": [
        {
          "at": "6A.14",
          "confidence": "read"
        },
        {
          "at": "6C.13",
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
          "at": "P.53",
          "confidence": "read"
        },
        {
          "at": "12B.6",
          "confidence": "read"
        },
        {
          "at": "6C.1",
          "confidence": "read"
        },
        {
          "at": "14B.9",
          "confidence": "read"
        },
        {
          "at": "2B.2",
          "confidence": "read"
        },
        {
          "at": "2B.14",
          "confidence": "read"
        },
        {
          "at": "2A.2",
          "confidence": "read"
        },
        {
          "at": "2A.14",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_4",
      "active": "none",
      "pins": [
        {
          "at": "6C.4",
          "confidence": "read"
        },
        {
          "at": "2C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_7",
      "active": "none",
      "pins": [
        {
          "at": "6C.7",
          "confidence": "read"
        },
        {
          "at": "2C.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_9",
      "active": "none",
      "pins": [
        {
          "at": "6C.9",
          "confidence": "read"
        },
        {
          "at": "2C.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "6C_12",
      "active": "none",
      "pins": [
        {
          "at": "6C.12",
          "confidence": "read"
        },
        {
          "at": "2C.12",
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
          "at": "2C.3",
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
          "at": "2C.5",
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
          "at": "2C.11",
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
          "at": "2C.13",
          "confidence": "read"
        },
        {
          "at": "P.18",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_3",
      "active": "none",
      "pins": [
        {
          "at": "8B.3",
          "confidence": "read"
        },
        {
          "at": "2B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_6",
      "active": "none",
      "pins": [
        {
          "at": "8B.6",
          "confidence": "read"
        },
        {
          "at": "2B.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_11",
      "active": "none",
      "pins": [
        {
          "at": "8B.11",
          "confidence": "read"
        },
        {
          "at": "2B.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8B_14",
      "active": "none",
      "pins": [
        {
          "at": "8B.14",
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
          "at": "2B.3",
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
          "at": "2B.5",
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
      "active": "low",
      "printed": "IB10~",
      "pins": [
        {
          "at": "2B.11",
          "confidence": "read"
        },
        {
          "at": "P.13",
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
          "at": "2B.13",
          "confidence": "read"
        },
        {
          "at": "P.17",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_3",
      "active": "none",
      "pins": [
        {
          "at": "8A.3",
          "confidence": "read"
        },
        {
          "at": "2A.4",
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
          "at": "2A.6",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_11",
      "active": "none",
      "pins": [
        {
          "at": "8A.11",
          "confidence": "read"
        },
        {
          "at": "2A.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "8A_14",
      "active": "none",
      "pins": [
        {
          "at": "8A.14",
          "confidence": "read"
        },
        {
          "at": "2A.12",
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
          "at": "2A.3",
          "confidence": "read"
        },
        {
          "at": "P.4",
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
          "at": "2A.5",
          "confidence": "read"
        },
        {
          "at": "P.8",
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
      "name": "IB15",
      "active": "low",
      "printed": "IB15~",
      "pins": [
        {
          "at": "2A.13",
          "confidence": "read"
        },
        {
          "at": "P.16",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "FETCH",
      "active": "low",
      "printed": "FETCH~",
      "pins": [
        {
          "at": "P.43",
          "confidence": "read"
        },
        {
          "at": "6B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DMA_GRANT",
      "active": "low",
      "printed": "DMA_GRANT~",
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
      "name": "PYE1",
      "active": "high",
      "pins": [
        {
          "at": "P.44",
          "confidence": "read"
        },
        {
          "at": "14C.1",
          "confidence": "read"
        },
        {
          "at": "6A.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PYE2",
      "active": "high",
      "pins": [
        {
          "at": "P.50",
          "confidence": "read"
        },
        {
          "at": "14C.9",
          "confidence": "read"
        },
        {
          "at": "6A.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PYS",
      "active": "high",
      "pins": [
        {
          "at": "18A.5",
          "confidence": "read"
        },
        {
          "at": "6A.9",
          "confidence": "read"
        },
        {
          "at": "4E.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRW",
      "active": "low",
      "printed": "DRW~",
      "pins": [
        {
          "at": "18B.12",
          "confidence": "read"
        },
        {
          "at": "14D.10",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "DRM",
      "active": "low",
      "printed": "DRM~",
      "pins": [
        {
          "at": "P.93",
          "confidence": "read"
        },
        {
          "at": "14D.9",
          "confidence": "read"
        },
        {
          "at": "R15.1",
          "confidence": "read"
        },
        {
          "at": "R14.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "NDRY",
      "active": "low",
      "printed": "NDRY~",
      "pins": [
        {
          "at": "14D.8",
          "confidence": "read"
        },
        {
          "at": "R16.1",
          "confidence": "read"
        },
        {
          "at": "P.41",
          "confidence": "read"
        },
        {
          "at": "18D.1",
          "confidence": "read"
        },
        {
          "at": "18A.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_14",
      "active": "none",
      "pins": [
        {
          "at": "18D.14",
          "confidence": "read"
        },
        {
          "at": "C-18D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18D_15",
      "active": "none",
      "pins": [
        {
          "at": "18D.15",
          "confidence": "read"
        },
        {
          "at": "C-18D-1.2",
          "confidence": "read"
        },
        {
          "at": "R12.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "RESET",
      "active": "low",
      "printed": "RESET~",
      "pins": [
        {
          "at": "18D.4",
          "confidence": "read"
        },
        {
          "at": "18C.3",
          "confidence": "read"
        },
        {
          "at": "14C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UA",
      "active": "high",
      "pins": [
        {
          "at": "12C.11",
          "confidence": "read"
        },
        {
          "at": "12C.9",
          "confidence": "read"
        },
        {
          "at": "12C.10",
          "confidence": "read"
        },
        {
          "at": "14D.12",
          "confidence": "read"
        },
        {
          "at": "14D.13",
          "confidence": "read"
        },
        {
          "at": "18B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "14D_11",
      "active": "none",
      "pins": [
        {
          "at": "14D.11",
          "confidence": "read"
        },
        {
          "at": "R13.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "R13_2",
      "active": "none",
      "pins": [
        {
          "at": "R13.2",
          "confidence": "read"
        },
        {
          "at": "L-14D-1.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "+5V",
      "active": "none",
      "pins": [
        {
          "at": "L-14D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_14",
      "active": "none",
      "pins": [
        {
          "at": "18A.14",
          "confidence": "read"
        },
        {
          "at": "C-18A-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_15",
      "active": "none",
      "pins": [
        {
          "at": "18A.15",
          "confidence": "read"
        },
        {
          "at": "C-18A-1.2",
          "confidence": "read"
        },
        {
          "at": "R1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_4",
      "active": "none",
      "pins": [
        {
          "at": "18A.4",
          "confidence": "read"
        },
        {
          "at": "18A.10",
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
          "at": "C-18A-2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18A_7",
      "active": "none",
      "pins": [
        {
          "at": "18A.7",
          "confidence": "read"
        },
        {
          "at": "C-18A-2.2",
          "confidence": "read"
        },
        {
          "at": "R2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "LSIC",
      "active": "high",
      "pins": [
        {
          "at": "10A.6",
          "confidence": "read"
        },
        {
          "at": "12A.5",
          "confidence": "read"
        },
        {
          "at": "14B.3",
          "confidence": "read"
        },
        {
          "at": "14B.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UA",
      "active": "low",
      "printed": "UA~",
      "pins": [
        {
          "at": "12C.8",
          "confidence": "read"
        },
        {
          "at": "14B.5",
          "confidence": "read"
        },
        {
          "at": "12A.4",
          "confidence": "read"
        },
        {
          "at": "12A.10",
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
          "at": "18B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_14",
      "active": "none",
      "pins": [
        {
          "at": "18B.14",
          "confidence": "read"
        },
        {
          "at": "C1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_15",
      "active": "none",
      "pins": [
        {
          "at": "18B.15",
          "confidence": "read"
        },
        {
          "at": "C1.2",
          "confidence": "read"
        },
        {
          "at": "R4.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_4",
      "active": "none",
      "pins": [
        {
          "at": "18B.4",
          "confidence": "read"
        },
        {
          "at": "18B.10",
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
          "at": "C-18B-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18B_7",
      "active": "none",
      "pins": [
        {
          "at": "18B.7",
          "confidence": "read"
        },
        {
          "at": "C-18B-1.2",
          "confidence": "read"
        },
        {
          "at": "R6.1",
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
          "at": "P.49",
          "confidence": "read"
        },
        {
          "at": "10A.1",
          "confidence": "read"
        },
        {
          "at": "12C.1",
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
          "at": "P.51",
          "confidence": "read"
        },
        {
          "at": "10A.13",
          "confidence": "read"
        },
        {
          "at": "12C.2",
          "confidence": "read"
        },
        {
          "at": "12D.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_3",
      "active": "none",
      "pins": [
        {
          "at": "12C.3",
          "confidence": "read"
        },
        {
          "at": "18C.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_14",
      "active": "none",
      "pins": [
        {
          "at": "18C.14",
          "confidence": "read"
        },
        {
          "at": "C2.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_15",
      "active": "none",
      "pins": [
        {
          "at": "18C.15",
          "confidence": "read"
        },
        {
          "at": "C2.2",
          "confidence": "read"
        },
        {
          "at": "R8.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_4",
      "active": "none",
      "pins": [
        {
          "at": "18C.4",
          "confidence": "read"
        },
        {
          "at": "18C.10",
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
          "at": "C-18C-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "18C_7",
      "active": "none",
      "pins": [
        {
          "at": "18C.7",
          "confidence": "read"
        },
        {
          "at": "C-18C-1.2",
          "confidence": "read"
        },
        {
          "at": "R9.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "TIMEOUT",
      "active": "high",
      "pins": [
        {
          "at": "18C.5",
          "confidence": "read"
        },
        {
          "at": "14C.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SICM",
      "active": "low",
      "printed": "SICM~",
      "pins": [
        {
          "at": "12A.6",
          "confidence": "read"
        },
        {
          "at": "P.89",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "SOCM",
      "active": "low",
      "printed": "SOCM~",
      "pins": [
        {
          "at": "12A.8",
          "confidence": "read"
        },
        {
          "at": "P.91",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BME2",
      "active": "high",
      "pins": [
        {
          "at": "10A.8",
          "confidence": "read"
        },
        {
          "at": "12A.9",
          "confidence": "read"
        },
        {
          "at": "P.46",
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
          "at": "P.54",
          "confidence": "read"
        },
        {
          "at": "12B.3",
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
          "at": "P.55",
          "confidence": "read"
        },
        {
          "at": "12B.2",
          "confidence": "read"
        },
        {
          "at": "12B.5",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_1",
      "active": "none",
      "pins": [
        {
          "at": "12B.1",
          "confidence": "read"
        },
        {
          "at": "12B.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12B_4",
      "active": "none",
      "pins": [
        {
          "at": "12B.4",
          "confidence": "read"
        },
        {
          "at": "12B.11",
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
          "at": "14B.10",
          "confidence": "read"
        },
        {
          "at": "12A.1",
          "confidence": "read"
        },
        {
          "at": "12A.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "BLOCK",
      "active": "high",
      "pins": [
        {
          "at": "14B.12",
          "confidence": "read"
        },
        {
          "at": "14B.11",
          "confidence": "read"
        },
        {
          "at": "12D.6",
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
          "at": "14C.6",
          "confidence": "read"
        },
        {
          "at": "P.21",
          "confidence": "read"
        },
        {
          "at": "14B.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "PYE",
      "active": "low",
      "printed": "PYE~",
      "pins": [
        {
          "at": "4E.9",
          "confidence": "read"
        },
        {
          "at": "P.42",
          "confidence": "read"
        },
        {
          "at": "14B.2",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12A_3",
      "active": "none",
      "pins": [
        {
          "at": "12A.3",
          "confidence": "read"
        },
        {
          "at": "12A.12",
          "confidence": "read"
        },
        {
          "at": "12A.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "ELC",
      "active": "low",
      "printed": "ELC~",
      "pins": [
        {
          "at": "12A.11",
          "confidence": "read"
        },
        {
          "at": "P.92",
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
          "at": "P.52",
          "confidence": "read"
        },
        {
          "at": "R7.1",
          "confidence": "read"
        },
        {
          "at": "12C.4",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12C_6",
      "active": "none",
      "pins": [
        {
          "at": "12C.6",
          "confidence": "read"
        },
        {
          "at": "12D.2",
          "confidence": "read"
        },
        {
          "at": "12D.3",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_1",
      "active": "none",
      "pins": [
        {
          "at": "12D.1",
          "confidence": "read"
        },
        {
          "at": "14C.13",
          "confidence": "read"
        },
        {
          "at": "14C.10",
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
          "at": "4E.12",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4E_10",
      "active": "none",
      "pins": [
        {
          "at": "4E.10",
          "confidence": "read"
        },
        {
          "at": "R-12D-1.2",
          "confidence": "read"
        },
        {
          "at": "C-12D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "4E_8",
      "active": "none",
      "pins": [
        {
          "at": "4E.8",
          "confidence": "read"
        },
        {
          "at": "12D.11",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "12D_13",
      "active": "none",
      "pins": [
        {
          "at": "12D.13",
          "confidence": "read"
        },
        {
          "at": "R-12D-1.1",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UAE",
      "active": "low",
      "printed": "UAE~",
      "pins": [
        {
          "at": "P.45",
          "confidence": "read"
        },
        {
          "at": "R3.1",
          "confidence": "read"
        },
        {
          "at": "12C.13",
          "confidence": "read"
        }
      ]
    },
    {
      "name": "UAM",
      "active": "low",
      "printed": "UAM~",
      "pins": [
        {
          "at": "P.95",
          "confidence": "read"
        },
        {
          "at": "P.48",
          "confidence": "read"
        },
        {
          "at": "R10.1",
          "confidence": "read"
        },
        {
          "at": "R11.1",
          "confidence": "read"
        },
        {
          "at": "12C.12",
          "confidence": "read"
        }
      ]
    }
  ],
  "board": {
    "number": "1005",
    "partNumber": "322004",
    "title": "Memory Address",
    "ndSystem": "NORD-10",
    "group": "1C",
    "description": "Memory address.",
    "printVersion": "V",
    "ecoVersion": "0",
    "printVersions": [
      {
        "print": "II",
        "eco": "_"
      },
      {
        "print": "V",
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
        "id": "LD1",
        "color": "red",
        "text": "LD1 (red) -"
      }
    ],
    "connectors": [
      {
        "text": "Standard NORD-10 bus"
      }
    ],
    "sourceUrl": "http://norsk-data.com/hardware/nd-10/nd-322004.html",
    "factSources": {
      "number": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322004.html",
        "confidence": "read"
      },
      "partNumber": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322004.html",
        "confidence": "read"
      },
      "title": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322004.html",
        "confidence": "read"
      },
      "ndSystem": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322004.html",
        "confidence": "read"
      },
      "group": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322004.html",
        "confidence": "read"
      },
      "description": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322004.html",
        "confidence": "read"
      },
      "printVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322004.html",
        "confidence": "read"
      },
      "ecoVersion": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322004.html",
        "confidence": "read"
      },
      "printVersions": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322004.html",
        "confidence": "read"
      },
      "specifications": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322004.html",
        "confidence": "read"
      },
      "leds": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322004.html",
        "confidence": "read"
      },
      "connectors": {
        "kind": "catalogue",
        "document": "ND PCB catalogue (pcb.json, scraped from norsk-data.com)",
        "place": "http://norsk-data.com/hardware/nd-10/nd-322004.html",
        "confidence": "read"
      }
    }
  },
  "sources": [
    {
      "file": "1005-memory-address-files/sources/2A05-p8.png",
      "title": "2A05 MEMORY ADDRESS (book page 8)",
      "original": {
        "file": "../../docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 8,
        "dpi": 300
      }
    }
  ],
  "pages": [
    {
      "id": "1",
      "title": "MEMORY ADDRESS",
      "source": 1,
      "sheetNumber": "2A05"
    }
  ],
  "symbolBoxes": [
    {
      "source": 1,
      "x": 1590,
      "y": 517,
      "width": 120,
      "height": 296,
      "kind": "chip",
      "ref": "2C",
      "by": "tool",
      "score": 0.625
    },
    {
      "source": 1,
      "x": 2213,
      "y": 1851,
      "width": 91,
      "height": 180,
      "kind": "chip",
      "ref": "18C",
      "by": "tool",
      "score": 0.382
    },
    {
      "source": 1,
      "x": 2421,
      "y": 1851,
      "width": 89,
      "height": 180,
      "kind": "chip",
      "ref": "18C",
      "by": "tool",
      "score": 0.356
    },
    {
      "source": 1,
      "x": 1590,
      "y": 902,
      "width": 120,
      "height": 297,
      "kind": "chip",
      "ref": "2B",
      "by": "tool",
      "score": 0.56
    },
    {
      "source": 1,
      "x": 1590,
      "y": 130,
      "width": 120,
      "height": 298,
      "kind": "chip",
      "ref": "2D",
      "by": "tool",
      "score": 0.703
    },
    {
      "source": 1,
      "x": 1590,
      "y": 1289,
      "width": 120,
      "height": 295,
      "kind": "chip",
      "ref": "2A",
      "by": "tool",
      "score": 0.452
    },
    {
      "source": 1,
      "x": 1045,
      "y": 2055,
      "width": 91,
      "height": 314,
      "kind": "chip",
      "ref": "6A",
      "by": "tool",
      "score": 0.816
    },
    {
      "source": 1,
      "x": 1046,
      "y": 1672,
      "width": 91,
      "height": 297,
      "kind": "chip",
      "ref": "6B",
      "by": "tool",
      "score": 0.72
    },
    {
      "source": 1,
      "x": 1347,
      "y": 128,
      "width": 93,
      "height": 312,
      "kind": "chip",
      "ref": "6D",
      "by": "tool",
      "score": 0.744
    },
    {
      "source": 1,
      "x": 1046,
      "y": 1289,
      "width": 91,
      "height": 297,
      "kind": "chip",
      "ref": "8A",
      "by": "tool",
      "score": 0.692
    },
    {
      "source": 1,
      "x": 1047,
      "y": 902,
      "width": 91,
      "height": 297,
      "kind": "chip",
      "ref": "8B",
      "by": "tool",
      "score": 0.668
    },
    {
      "source": 1,
      "x": 1347,
      "y": 517,
      "width": 93,
      "height": 311,
      "kind": "chip",
      "ref": "6C",
      "by": "tool",
      "score": 0.554
    },
    {
      "source": 1,
      "x": 1586,
      "y": 1731,
      "width": 91,
      "height": 179,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0.31
    },
    {
      "source": 1,
      "x": 1855,
      "y": 1731,
      "width": 91,
      "height": 179,
      "kind": "chip",
      "ref": "18A",
      "by": "tool",
      "score": 0.428
    },
    {
      "source": 1,
      "x": 567,
      "y": 1907,
      "width": 90,
      "height": 181,
      "kind": "chip",
      "ref": "18D",
      "by": "tool",
      "score": 0.312
    },
    {
      "source": 1,
      "x": 1047,
      "y": 130,
      "width": 91,
      "height": 298,
      "kind": "chip",
      "ref": "8D",
      "by": "tool",
      "score": 0.762
    },
    {
      "source": 1,
      "x": 1047,
      "y": 517,
      "width": 91,
      "height": 296,
      "kind": "chip",
      "ref": "8C",
      "by": "tool",
      "score": 0.852
    },
    {
      "source": 1,
      "x": 2540,
      "y": 1347,
      "width": 60,
      "height": 120,
      "kind": "gate",
      "ref": "14C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.458
    },
    {
      "source": 1,
      "x": 2540,
      "y": 1110,
      "width": 60,
      "height": 120,
      "kind": "gate",
      "ref": "14C",
      "gateKind": "and-or-invert",
      "by": "tool",
      "score": 0.469
    },
    {
      "source": 1,
      "x": 420,
      "y": 2145,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "ref": "14D",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.416
    },
    {
      "source": 1,
      "x": 420,
      "y": 1759,
      "width": 60,
      "height": 63,
      "kind": "gate",
      "ref": "14D",
      "gate": 2,
      "gateKind": "and",
      "by": "tool",
      "score": 0.377
    },
    {
      "source": 1,
      "x": 2304,
      "y": 931,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "ref": "12C",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.326
    },
    {
      "source": 1,
      "x": 2096,
      "y": 1938,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "ref": "12C",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.36
    },
    {
      "source": 1,
      "x": 2422,
      "y": 1552,
      "width": 29,
      "height": 63,
      "kind": "gate",
      "ref": "12C",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.309
    },
    {
      "source": 1,
      "x": 2595,
      "y": 1552,
      "width": 30,
      "height": 63,
      "kind": "gate",
      "ref": "12C",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.595
    },
    {
      "source": 1,
      "x": 481,
      "y": 930,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "ref": "10B",
      "gate": 1,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.611
    },
    {
      "source": 1,
      "x": 481,
      "y": 1109,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "ref": "10B",
      "gate": 2,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.499
    },
    {
      "source": 1,
      "x": 481,
      "y": 1019,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "ref": "10B",
      "gate": 3,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.522
    },
    {
      "source": 1,
      "x": 481,
      "y": 845,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "ref": "10B",
      "gate": 4,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.524
    },
    {
      "source": 1,
      "x": 3112,
      "y": 1085,
      "width": 45,
      "height": 62,
      "kind": "gate",
      "ref": "12A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.586
    },
    {
      "source": 1,
      "x": 2545,
      "y": 190,
      "width": 47,
      "height": 62,
      "kind": "gate",
      "ref": "12A",
      "gate": 2,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.469
    },
    {
      "source": 1,
      "x": 2948,
      "y": 1085,
      "width": 44,
      "height": 62,
      "kind": "gate",
      "ref": "12A",
      "gate": 3,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.335
    },
    {
      "source": 1,
      "x": 2545,
      "y": 280,
      "width": 47,
      "height": 61,
      "kind": "gate",
      "ref": "12A",
      "gate": 4,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.483
    },
    {
      "source": 1,
      "x": 481,
      "y": 574,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "ref": "10C",
      "gate": 1,
      "gateKind": "and",
      "by": "tool",
      "score": 0.313
    },
    {
      "source": 1,
      "x": 481,
      "y": 753,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "ref": "10C",
      "gate": 2,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.601
    },
    {
      "source": 1,
      "x": 481,
      "y": 488,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "ref": "10C",
      "gate": 3,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.446
    },
    {
      "source": 1,
      "x": 481,
      "y": 664,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "ref": "10C",
      "gate": 4,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.509
    },
    {
      "source": 1,
      "x": 2426,
      "y": 160,
      "width": 33,
      "height": 121,
      "kind": "gate",
      "ref": "10A",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.399
    },
    {
      "source": 1,
      "x": 2426,
      "y": 340,
      "width": 33,
      "height": 121,
      "kind": "gate",
      "ref": "10A",
      "gateKind": "nor",
      "by": "tool",
      "score": 0.408
    },
    {
      "source": 1,
      "x": 481,
      "y": 1464,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "ref": "14A",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.358
    },
    {
      "source": 1,
      "x": 481,
      "y": 1376,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "ref": "14A",
      "gate": 2,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.561
    },
    {
      "source": 1,
      "x": 481,
      "y": 1198,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "ref": "14A",
      "gate": 3,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.557
    },
    {
      "source": 1,
      "x": 481,
      "y": 1286,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "ref": "14A",
      "gate": 4,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.381
    },
    {
      "source": 1,
      "x": 2985,
      "y": 531,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "ref": "12B",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.508
    },
    {
      "source": 1,
      "x": 2836,
      "y": 488,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "ref": "12B",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.33
    },
    {
      "source": 1,
      "x": 2836,
      "y": 576,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "ref": "12B",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.519
    },
    {
      "source": 1,
      "x": 2306,
      "y": 724,
      "width": 33,
      "height": 91,
      "kind": "gate",
      "ref": "14B",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.318
    },
    {
      "source": 1,
      "x": 2306,
      "y": 576,
      "width": 33,
      "height": 91,
      "kind": "gate",
      "ref": "14B",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.315
    },
    {
      "source": 1,
      "x": 1488,
      "y": 2192,
      "width": 31,
      "height": 90,
      "kind": "gate",
      "ref": "14B",
      "gate": 3,
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 481,
      "y": 308,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "ref": "10D",
      "gate": 1,
      "gateKind": "nand",
      "by": "tool",
      "score": 0.328
    },
    {
      "source": 1,
      "x": 481,
      "y": 130,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "ref": "10D",
      "gate": 2,
      "gateKind": "not",
      "by": "tool",
      "score": 0.467
    },
    {
      "source": 1,
      "x": 481,
      "y": 217,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "ref": "10D",
      "gate": 3,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.484
    },
    {
      "source": 1,
      "x": 481,
      "y": 398,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "ref": "10D",
      "gate": 4,
      "gateKind": "buffer",
      "by": "tool",
      "score": 0.332
    },
    {
      "source": 1,
      "x": 2423,
      "y": 1004,
      "width": 30,
      "height": 63,
      "kind": "gate",
      "ref": "12D",
      "gate": 1,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.55
    },
    {
      "source": 1,
      "x": 2853,
      "y": 1370,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "ref": "12D",
      "gate": 2,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.62
    },
    {
      "source": 1,
      "x": 2601,
      "y": 724,
      "width": 31,
      "height": 63,
      "kind": "gate",
      "ref": "12D",
      "gate": 3,
      "gateKind": "nor",
      "by": "tool",
      "score": 0.639
    },
    {
      "source": 1,
      "x": 2705,
      "y": 1183,
      "width": 89,
      "height": 177,
      "kind": "chip",
      "ref": "4E",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1586,
      "y": 2028,
      "width": 91,
      "height": 180,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0
    },
    {
      "source": 1,
      "x": 1854,
      "y": 2028,
      "width": 92,
      "height": 180,
      "kind": "chip",
      "ref": "18B",
      "by": "tool",
      "score": 0
    }
  ],
  "card": {
    "originalPages": [
      {
        "document": "docs/sources/nord-10/NORD-10-drawings.pdf",
        "pdfPage": 8,
        "sheetNumber": "2A05",
        "revision": "1005/IV",
        "title": "MEMORY ADDRESS",
        "source": 1,
        "confidence": "proven",
        "note": "title block read on the rendered page (research 2026-11-29)"
      }
    ],
    "photoLinks": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322004-1.jpg",
        "catalogueFile": "322004/322004-Component Side - PCB Version II.jpg",
        "side": "component",
        "version": "II",
        "caption": "Component side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322004-2.jpg",
        "catalogueFile": "322004/322004-Solder Side - PCB Version II.jpg",
        "side": "solder",
        "version": "II",
        "caption": "Solder side, PCB version II"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322004-3.jpg",
        "catalogueFile": "322004/322004-Component Side - PCB Version V.jpg",
        "side": "component",
        "version": "V",
        "caption": "Component side, PCB version V"
      },
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322004-4.jpg",
        "catalogueFile": "322004/322004-Solder Side - PCB Version V.jpg",
        "side": "solder",
        "version": "V",
        "caption": "Solder side, PCB version V"
      }
    ],
    "links": [
      {
        "url": "http://norsk-data.com/hardware/nd-10/nd-322004.html",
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
      "x": 1590,
      "y": 517,
      "width": 120,
      "height": 296,
      "kind": "chip",
      "code": "2C",
      "type": "8831",
      "score": 0.625,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1588,
        "y": 506,
        "width": 124,
        "height": 329
      }
    },
    {
      "source": 1,
      "x": 2213,
      "y": 1851,
      "width": 91,
      "height": 180,
      "kind": "chip",
      "code": "18C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.382,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual one-shot (4 pk 74123 in the parts list: 18A, 18B, 18C, 18D); no type written at the box; pins 14, 15, 2, 1, 3, 4",
      "found": {
        "x": 2282,
        "y": 1818,
        "width": 152,
        "height": 247
      }
    },
    {
      "source": 1,
      "x": 1590,
      "y": 902,
      "width": 120,
      "height": 297,
      "kind": "chip",
      "code": "2B",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.56,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1586,
        "y": 905,
        "width": 127,
        "height": 289
      }
    },
    {
      "source": 1,
      "x": 1590,
      "y": 130,
      "width": 120,
      "height": 298,
      "kind": "chip",
      "code": "2D",
      "type": "8831",
      "score": 0.703,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1589,
        "y": 133,
        "width": 123,
        "height": 297
      }
    },
    {
      "source": 1,
      "x": 1590,
      "y": 1289,
      "width": 120,
      "height": 295,
      "kind": "chip",
      "code": "2A",
      "type": "8831",
      "readBy": "a person, 2026-12-24",
      "score": 0.452,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written DM 8831",
      "found": {
        "x": 1592,
        "y": 1275,
        "width": 108,
        "height": 333
      }
    },
    {
      "source": 1,
      "x": 1045,
      "y": 2055,
      "width": 91,
      "height": 314,
      "kind": "chip",
      "code": "6A",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.816,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1044,
        "y": 2020,
        "width": 83,
        "height": 413
      }
    },
    {
      "source": 1,
      "x": 1046,
      "y": 1672,
      "width": 91,
      "height": 297,
      "kind": "chip",
      "code": "6B",
      "type": "74175",
      "score": 0.72,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1040,
        "y": 1673,
        "width": 93,
        "height": 314
      }
    },
    {
      "source": 1,
      "x": 1347,
      "y": 128,
      "width": 93,
      "height": 312,
      "kind": "chip",
      "code": "6D",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.744,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1348,
        "y": 125,
        "width": 91,
        "height": 314
      }
    },
    {
      "source": 1,
      "x": 2421,
      "y": 1851,
      "width": 89,
      "height": 180,
      "kind": "chip",
      "code": "18C",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.356,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual one-shot (4 pk 74123 in the parts list: 18A, 18B, 18C, 18D); no type written at the box; pins 6, 7, 10, 9, 11, 5",
      "found": {
        "x": 2419,
        "y": 1796,
        "width": 86,
        "height": 308
      }
    },
    {
      "source": 1,
      "x": 1046,
      "y": 1289,
      "width": 91,
      "height": 297,
      "kind": "chip",
      "code": "8A",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.692,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1049,
        "y": 1288,
        "width": 81,
        "height": 317
      }
    },
    {
      "source": 1,
      "x": 1047,
      "y": 902,
      "width": 91,
      "height": 297,
      "kind": "chip",
      "code": "8B",
      "type": "74175",
      "score": 0.668,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1047,
        "y": 912,
        "width": 86,
        "height": 292
      }
    },
    {
      "source": 1,
      "x": 1347,
      "y": 517,
      "width": 93,
      "height": 311,
      "kind": "chip",
      "code": "6C",
      "type": "74157",
      "readBy": "a person, 2026-12-24",
      "score": 0.554,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1346,
        "y": 528,
        "width": 88,
        "height": 284
      }
    },
    {
      "source": 1,
      "x": 1586,
      "y": 1731,
      "width": 91,
      "height": 179,
      "kind": "chip",
      "code": "18A",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.31,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual one-shot (4 pk 74123 in the parts list: 18A, 18B, 18C, 18D); no type written at the box; pins 14, 15, 2, 1, 3, 4",
      "found": {
        "x": 1587,
        "y": 1691,
        "width": 86,
        "height": 286
      }
    },
    {
      "source": 1,
      "x": 567,
      "y": 1907,
      "width": 90,
      "height": 181,
      "kind": "chip",
      "code": "18D",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.312,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual one-shot (4 pk 74123 in the parts list: 18A, 18B, 18C, 18D); no type written at the box; pins 14, 15, 2, 1, 3, 4, 13; the other half is not drawn",
      "found": {
        "x": 572,
        "y": 1855,
        "width": 83,
        "height": 286
      }
    },
    {
      "source": 1,
      "x": 1047,
      "y": 130,
      "width": 91,
      "height": 298,
      "kind": "chip",
      "code": "8D",
      "type": "74175",
      "score": 0.762,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1048,
        "y": 152,
        "width": 84,
        "height": 269
      }
    },
    {
      "source": 1,
      "x": 1047,
      "y": 517,
      "width": 91,
      "height": 296,
      "kind": "chip",
      "code": "8C",
      "type": "74175",
      "readBy": "a person, 2026-12-24",
      "score": 0.852,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 1051,
        "y": 527,
        "width": 78,
        "height": 287
      }
    },
    {
      "source": 1,
      "x": 1855,
      "y": 1731,
      "width": 91,
      "height": 179,
      "kind": "chip",
      "code": "18A",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0.428,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "one half of the dual one-shot (4 pk 74123 in the parts list: 18A, 18B, 18C, 18D); no type written at the box; pins 6, 7, 10, 9, 11, 5",
      "found": {
        "x": 1858,
        "y": 1726,
        "width": 87,
        "height": 216
      }
    },
    {
      "source": 1,
      "x": 2540,
      "y": 1347,
      "width": 60,
      "height": 120,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "14C",
      "type": "7450",
      "readBy": "a person, 2026-12-24",
      "score": 0.458,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT: 7450 (1 pk in the parts list)",
      "found": {
        "x": 2536,
        "y": 1352,
        "width": 45,
        "height": 115
      }
    },
    {
      "source": 1,
      "x": 2540,
      "y": 1110,
      "width": 60,
      "height": 120,
      "kind": "gate",
      "gate": "and-or-invert",
      "code": "14C",
      "type": "7450",
      "readBy": "a person, 2026-12-24",
      "score": 0.469,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "AND-OR-INVERT: 7450 (1 pk in the parts list)",
      "found": {
        "x": 2535,
        "y": 1123,
        "width": 46,
        "height": 101
      }
    },
    {
      "source": 1,
      "x": 420,
      "y": 2145,
      "width": 61,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "14D",
      "type": "7409",
      "readBy": "a person, 2026-12-24",
      "score": 0.416,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "7409 written at the other 14D gate",
      "found": {
        "x": 414,
        "y": 2146,
        "width": 71,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 2304,
      "y": 931,
      "width": 33,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "12C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.326,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2291,
        "y": 891,
        "width": 47,
        "height": 94
      }
    },
    {
      "source": 1,
      "x": 420,
      "y": 1759,
      "width": 60,
      "height": 63,
      "kind": "gate",
      "gate": "and",
      "code": "14D",
      "type": "7409",
      "readBy": "a person, 2026-12-24",
      "score": 0.377,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "written 7409",
      "found": {
        "x": 421,
        "y": 1757,
        "width": 57,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 481,
      "y": 930,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "buffer",
      "code": "10B",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.611,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector driver; \"7416\" written under the column, 4 pk in the parts list",
      "found": {
        "x": 470,
        "y": 928,
        "width": 54,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 3112,
      "y": 1085,
      "width": 45,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.586,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND buffer: 7437 (1 pk in the parts list)",
      "found": {
        "x": 3106,
        "y": 1088,
        "width": 51,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2545,
      "y": 190,
      "width": 47,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.469,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND buffer: 7437 (1 pk in the parts list)",
      "found": {
        "x": 2541,
        "y": 183,
        "width": 42,
        "height": 77
      }
    },
    {
      "source": 1,
      "x": 481,
      "y": 574,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "and",
      "code": "10C",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.313,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector driver; \"7416\" written under the column, 4 pk in the parts list",
      "found": {
        "x": 490,
        "y": 578,
        "width": 57,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 2426,
      "y": 160,
      "width": 33,
      "height": 121,
      "kind": "gate",
      "gate": "nor",
      "code": "10A",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.399,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input NOR: 7425 (1 pk in the parts list)",
      "found": {
        "x": 2424,
        "y": 178,
        "width": 35,
        "height": 89
      }
    },
    {
      "source": 1,
      "x": 2269,
      "y": 677,
      "width": 74,
      "height": 40,
      "kind": "gate",
      "gate": "buffer",
      "code": "13B",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "rejected",
      "comment": "no gate: the crossed wires between the two 14B gates"
    },
    {
      "source": 1,
      "x": 481,
      "y": 1464,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "14A",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.358,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector driver; \"7416\" written under the column, 4 pk in the parts list",
      "found": {
        "x": 482,
        "y": 1455,
        "width": 47,
        "height": 62
      }
    },
    {
      "source": 1,
      "x": 481,
      "y": 1109,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "buffer",
      "code": "10B",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.499,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector driver; \"7416\" written under the column, 4 pk in the parts list",
      "found": {
        "x": 476,
        "y": 1104,
        "width": 44,
        "height": 66
      }
    },
    {
      "source": 1,
      "x": 2948,
      "y": 1085,
      "width": 44,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.335,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND buffer: 7437 (1 pk in the parts list)",
      "found": {
        "x": 2932,
        "y": 1064,
        "width": 54,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 2985,
      "y": 531,
      "width": 33,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "12B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.508,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2987,
        "y": 517,
        "width": 35,
        "height": 81
      }
    },
    {
      "source": 1,
      "x": 2426,
      "y": 340,
      "width": 33,
      "height": 121,
      "kind": "gate",
      "gate": "nor",
      "code": "10A",
      "type": "7425",
      "readBy": "a person, 2026-12-24",
      "score": 0.408,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "4-input NOR: 7425 (1 pk in the parts list)",
      "found": {
        "x": 2425,
        "y": 359,
        "width": 32,
        "height": 85
      }
    },
    {
      "source": 1,
      "x": 2836,
      "y": 488,
      "width": 32,
      "height": 61,
      "kind": "gate",
      "gate": "nor",
      "code": "12B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.33,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2820,
        "y": 481,
        "width": 45,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 481,
      "y": 1376,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "buffer",
      "code": "14A",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.561,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector driver; \"7416\" written under the column, 4 pk in the parts list",
      "found": {
        "x": 475,
        "y": 1376,
        "width": 40,
        "height": 67
      }
    },
    {
      "source": 1,
      "x": 481,
      "y": 1019,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "buffer",
      "code": "10B",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.522,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector driver; \"7416\" written under the column, 4 pk in the parts list",
      "found": {
        "x": 477,
        "y": 1019,
        "width": 43,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2096,
      "y": 1938,
      "width": 31,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "12C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.36,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2078,
        "y": 1926,
        "width": 41,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 481,
      "y": 1198,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "buffer",
      "code": "14A",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.557,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector driver; \"7416\" written under the column, 4 pk in the parts list",
      "found": {
        "x": 477,
        "y": 1196,
        "width": 43,
        "height": 59
      }
    },
    {
      "source": 1,
      "x": 2306,
      "y": 724,
      "width": 33,
      "height": 91,
      "kind": "gate",
      "gate": "nand",
      "code": "14B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.318,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "3-input NAND: 7410 (1 pk in the parts list)",
      "found": {
        "x": 2303,
        "y": 738,
        "width": 37,
        "height": 65
      }
    },
    {
      "source": 1,
      "x": 2422,
      "y": 1552,
      "width": 29,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "12C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.309,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2409,
        "y": 1542,
        "width": 36,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2545,
      "y": 280,
      "width": 47,
      "height": 61,
      "kind": "gate",
      "gate": "nand",
      "code": "12A",
      "type": "7437",
      "readBy": "a person, 2026-12-24",
      "score": 0.483,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "NAND buffer: 7437 (1 pk in the parts list)",
      "found": {
        "x": 2540,
        "y": 289,
        "width": 45,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 481,
      "y": 308,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "nand",
      "code": "10D",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.328,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector driver; \"7416\" written under the column, 4 pk in the parts list",
      "found": {
        "x": 487,
        "y": 308,
        "width": 45,
        "height": 51
      }
    },
    {
      "source": 1,
      "x": 481,
      "y": 1286,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "buffer",
      "code": "14A",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.381,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector driver; \"7416\" written under the column, 4 pk in the parts list",
      "found": {
        "x": 479,
        "y": 1284,
        "width": 38,
        "height": 60
      }
    },
    {
      "source": 1,
      "x": 481,
      "y": 130,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "not",
      "code": "10D",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.467,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector driver; \"7416\" written under the column, 4 pk in the parts list",
      "found": {
        "x": 481,
        "y": 131,
        "width": 42,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 481,
      "y": 753,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "buffer",
      "code": "10C",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.601,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector driver; \"7416\" written under the column, 4 pk in the parts list",
      "found": {
        "x": 478,
        "y": 757,
        "width": 40,
        "height": 56
      }
    },
    {
      "source": 1,
      "x": 481,
      "y": 845,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "buffer",
      "code": "10B",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.524,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector driver; \"7416\" written under the column, 4 pk in the parts list",
      "found": {
        "x": 478,
        "y": 843,
        "width": 41,
        "height": 54
      }
    },
    {
      "source": 1,
      "x": 2836,
      "y": 576,
      "width": 32,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "12B",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.519,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2836,
        "y": 577,
        "width": 34,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 481,
      "y": 217,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "buffer",
      "code": "10D",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.484,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector driver; \"7416\" written under the column, 4 pk in the parts list",
      "found": {
        "x": 483,
        "y": 221,
        "width": 32,
        "height": 64
      }
    },
    {
      "source": 1,
      "x": 2423,
      "y": 1004,
      "width": 30,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "12D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.55,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2425,
        "y": 1007,
        "width": 33,
        "height": 61
      }
    },
    {
      "source": 1,
      "x": 2853,
      "y": 1370,
      "width": 35,
      "height": 62,
      "kind": "gate",
      "gate": "nor",
      "code": "12D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.62,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2853,
        "y": 1371,
        "width": 34,
        "height": 57
      }
    },
    {
      "source": 1,
      "x": 2306,
      "y": 576,
      "width": 33,
      "height": 91,
      "kind": "gate",
      "gate": "not",
      "code": "14B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0.315,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "3-input NAND: 7410 (1 pk in the parts list)",
      "found": {
        "x": 2280,
        "y": 594,
        "width": 35,
        "height": 55
      }
    },
    {
      "source": 1,
      "x": 2601,
      "y": 724,
      "width": 31,
      "height": 63,
      "kind": "gate",
      "gate": "nor",
      "code": "12D",
      "type": "7402",
      "readBy": "a person, 2026-12-24",
      "score": 0.639,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2602,
        "y": 726,
        "width": 30,
        "height": 63
      }
    },
    {
      "source": 1,
      "x": 481,
      "y": 488,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "buffer",
      "code": "10C",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.446,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector driver; \"7416\" written under the column, 4 pk in the parts list",
      "found": {
        "x": 482,
        "y": 492,
        "width": 34,
        "height": 52
      }
    },
    {
      "source": 1,
      "x": 481,
      "y": 664,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "buffer",
      "code": "10C",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.509,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector driver; \"7416\" written under the column, 4 pk in the parts list",
      "found": {
        "x": 481,
        "y": 671,
        "width": 35,
        "height": 46
      }
    },
    {
      "source": 1,
      "x": 2595,
      "y": 1552,
      "width": 30,
      "height": 63,
      "kind": "gate",
      "gate": "nand",
      "code": "12C",
      "type": "7400",
      "readBy": "a person, 2026-12-24",
      "score": 0.595,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "found": {
        "x": 2595,
        "y": 1559,
        "width": 30,
        "height": 53
      }
    },
    {
      "source": 1,
      "x": 481,
      "y": 398,
      "width": 50,
      "height": 62,
      "kind": "gate",
      "gate": "buffer",
      "code": "10D",
      "type": "7416",
      "readBy": "a person, 2026-12-24",
      "score": 0.332,
      "finder": "det-L3, 2026-11-29",
      "state": "fixed",
      "comment": "open-collector driver; \"7416\" written under the column, 4 pk in the parts list",
      "found": {
        "x": 484,
        "y": 402,
        "width": 29,
        "height": 48
      }
    },
    {
      "source": 1,
      "x": 2705,
      "y": 1183,
      "width": 89,
      "height": 177,
      "kind": "chip",
      "code": "4E",
      "type": "7474",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "written 7474; one half drawn (pins 12, 11, 10, 9, 8)"
    },
    {
      "source": 1,
      "x": 1586,
      "y": 2028,
      "width": 91,
      "height": 180,
      "kind": "chip",
      "code": "18B",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual one-shot (4 pk 74123 in the parts list: 18A, 18B, 18C, 18D); no type written at the box; pins 14, 15, 2, 1, 3, 4"
    },
    {
      "source": 1,
      "x": 1854,
      "y": 2028,
      "width": 92,
      "height": 180,
      "kind": "chip",
      "code": "18B",
      "type": "74123",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "one half of the dual one-shot (4 pk 74123 in the parts list: 18A, 18B, 18C, 18D); no type written at the box; pins 6, 7, 10, 9, 11, 5, 12"
    },
    {
      "source": 1,
      "x": 1488,
      "y": 2192,
      "width": 31,
      "height": 90,
      "kind": "gate",
      "code": "14B",
      "type": "7410",
      "readBy": "a person, 2026-12-24",
      "score": 0,
      "state": "added",
      "comment": "kind: nand; 3-input NAND: 7410 (1 pk in the parts list); first digit of the code is faint, pins 3, 4, 5 to 6 are the free third gate of 14B"
    }
  ]
}
